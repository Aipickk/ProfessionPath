local addonName, ns = ...
local L = ns.L

----------------------------------------------------------------------
-- Spells and items
----------------------------------------------------------------------

function ns.GetSpellName(spellID)
    if not spellID then
        return nil
    end
    if C_Spell and C_Spell.GetSpellName then
        return C_Spell.GetSpellName(spellID)
    elseif GetSpellInfo then
        return (GetSpellInfo(spellID))
    end
end

function ns.GetSpellIcon(spellID)
    if not spellID then
        return nil
    end
    if C_Spell and C_Spell.GetSpellTexture then
        return C_Spell.GetSpellTexture(spellID)
    elseif GetSpellTexture then
        return GetSpellTexture(spellID)
    end
end

-- Item names can be missing until the client has loaded them. In that
-- case we ask the server for the data and return nil; the window refreshes
-- when the data arrives (GET_ITEM_INFO_RECEIVED or ITEM_DATA_LOAD_RESULT,
-- depending on the client), and also retries by itself every second for a
-- while in case neither event comes.
local waiting, retries = false, 0

local function WaitForItems()
    if waiting or retries >= 30 then
        return
    end
    waiting = true
    C_Timer.After(1, function()
        waiting = false
        retries = retries + 1
        if ns.Refresh then
            ns.Refresh()
        end
    end)
end

function ns.OnItemDataReceived()
    retries = 0
end

function ns.RequestItem(itemID)
    if C_Item and C_Item.RequestLoadItemDataByID then
        C_Item.RequestLoadItemDataByID(itemID)
    end
end

-- Name without asking for a refresh (used by the search).
function ns.PeekItemName(itemID)
    local name
    if C_Item and C_Item.GetItemNameByID then
        name = C_Item.GetItemNameByID(itemID)
    end
    if not name and GetItemInfo then
        name = GetItemInfo(itemID)
    end
    return name
end

function ns.GetItemName(itemID)
    if not itemID then
        return nil
    end
    local name = ns.PeekItemName(itemID)
    if not name then
        ns.RequestItem(itemID)
        WaitForItems()
    end
    return name
end

function ns.GetItemIcon(itemID)
    if not itemID then
        return nil
    end
    if C_Item and C_Item.GetItemIconByID then
        return C_Item.GetItemIconByID(itemID)
    elseif GetItemIcon then
        return GetItemIcon(itemID)
    end
end

-- Count in bags and bank (the bank only counts once it has been opened).
function ns.GetItemCount(itemID)
    if C_Item and C_Item.GetItemCount then
        return C_Item.GetItemCount(itemID, true) or 0
    elseif GetItemCount then
        return GetItemCount(itemID, true) or 0
    end
    return 0
end

local function Faction()
    return UnitFactionGroup and UnitFactionGroup("player")
end

local function SideOK(side)
    if not side or side == "AH" then
        return true
    end
    local faction = Faction()
    if not faction then
        return true
    end
    return (side == "A" and faction == "Alliance") or (side == "H" and faction == "Horde")
end
ns.SideOK = SideOK

----------------------------------------------------------------------
-- Skills of the character (every profession at once)
----------------------------------------------------------------------

-- { [skill line] = { rank, maxRank } } for the professions the character
-- has. GetProfessions is read first; the skill list (matched by the
-- profession's name, as in the assistants) fills what it misses.
function ns.ReadSkills()
    local result = {}
    if GetProfessions and GetProfessionInfo then
        local list = { GetProfessions() }
        for i = 1, select("#", GetProfessions()) do
            local index = list[i]
            if index then
                local _, _, rank, maxRank, _, _, skillLine = GetProfessionInfo(index)
                if skillLine and ns.PROF_BY_LINE[skillLine] then
                    result[skillLine] = { rank, maxRank }
                end
            end
        end
    end
    if GetNumSkillLines and GetSkillLineInfo then
        local byName = {}
        for _, p in ipairs(ns.PROFS) do
            local name = ns.GetSpellName(p.PROFESSION_SPELL)
            if name and not result[p.SKILL_LINE] then
                byName[name] = p
            end
        end
        for i = 1, GetNumSkillLines() do
            local name, isHeader, _, rank, _, _, maxRank = GetSkillLineInfo(i)
            local p = not isHeader and name and byName[name]
            if p then
                result[p.SKILL_LINE] = { rank, maxRank }
            end
        end
    end
    return result
end

local skills = {}

function ns.UpdateSkills()
    skills = ns.ReadSkills()
    return skills
end

-- Skill and cap of one profession for the character, or nil.
function ns.SkillOf(p)
    local s = p and skills[p.SKILL_LINE]
    if s then
        return s[1], s[2]
    end
    return nil
end

-- Professions the character has, in display order.
function ns.MyProfessions()
    local list = {}
    for _, p in ipairs(ns.PROFS) do
        if skills[p.SKILL_LINE] then
            list[#list + 1] = p
        end
    end
    return list
end

----------------------------------------------------------------------
-- Route logic, taken from the assistants. It works on the profession
-- chosen with ns.UseProfession.
----------------------------------------------------------------------

-- Index of the step to work on at this skill, or nil once at 300.
function ns.FindStepIndex(skill)
    for i, step in ipairs(ns.STEPS or {}) do
        if skill < step.max then
            return i
        end
    end
    return nil
end

-- Crafts still needed to finish a step, assuming each craft gives
-- about the same number of points as the guide plans.
function ns.CraftsLeft(step, skill)
    local from = math.max(skill, step.min)
    if from >= step.max or not step.crafts then
        return 0
    end
    local share = (step.max - from) / (step.max - step.min)
    return math.ceil(step.crafts * share)
end

-- Materials still needed for the rest of a step: { { itemID, need }, ... }
function ns.MaterialsLeft(step, skill)
    local crafts = ns.CraftsLeft(step, skill)
    local result = {}
    if not step.crafts or step.crafts <= 0 then
        return result, crafts
    end
    for _, mat in ipairs(step.mats or {}) do
        local perCraft = mat[2] / step.crafts
        result[#result + 1] = { mat[1], math.ceil(perCraft * crafts) }
    end
    return result, crafts
end

-- Shopping list from the current skill to 300 (same rules as the
-- assistants: parts the route makes itself are not bought; when the route
-- uses more of a part than it makes, the extra parts are listed as
-- "craft" and their materials counted).
-- Returns { { itemID, need, kind }, ... } with kind "craft" or "buy".
function ns.ShoppingList(skill)
    local list = {}
    local first = ns.FindStepIndex(skill)
    if not first then
        return list
    end
    local needs, order, made = {}, {}, {}
    local function Add(itemID, count)
        if count <= 0 then
            return
        end
        if not needs[itemID] then
            needs[itemID] = 0
            order[#order + 1] = itemID
        end
        needs[itemID] = needs[itemID] + count
    end
    for i = first, #ns.STEPS do
        local step = ns.STEPS[i]
        local mats, crafts = ns.MaterialsLeft(step, skill)
        for _, mat in ipairs(mats) do
            Add(mat[1], mat[2])
        end
        if step.product then
            made[step.product] = (made[step.product] or 0) + crafts
        end
    end
    local isPart = {}
    for _, part in ipairs(ns.PARTS or {}) do
        isPart[part.item] = true
        local missing = (needs[part.item] or 0) - (made[part.item] or 0) - ns.GetItemCount(part.item)
        if missing > 0 then
            local makes = part.makes or 1
            local casts = math.ceil(missing / makes)
            list[#list + 1] = { part.item, missing, "craft" }
            for _, mat in ipairs(part.mats or {}) do
                Add(mat[1], mat[2] * casts)
            end
        end
    end
    local position = {}
    for i, itemID in ipairs(order) do
        position[itemID] = i
    end
    table.sort(list, function(a, b)
        return (position[a[1]] or 0) < (position[b[1]] or 0)
    end)
    for _, itemID in ipairs(order) do
        if not isPart[itemID] then
            list[#list + 1] = { itemID, needs[itemID], "buy" }
        end
    end
    return list
end

-- The rank cap a trainer must teach for a skill.
function ns.RankCapFor(skill)
    for _, rank in ipairs(ns.RANKS or {}) do
        if (skill or 0) < rank.max then
            return rank.max
        end
    end
    return ns.MAX_SKILL
end

-- "Name (Zone)" for up to "max" trainers of the player's faction who teach
-- the rank "cap" (closest rank first). Empty when the assistant lists no
-- trainers.
function ns.TrainerText(max, cap)
    -- t[4]: highest rank cap the trainer teaches (crafting assistants), or
    -- true for the junior trainers of the gathering assistants, who only
    -- teach Apprentice; the other gathering trainers teach every rank.
    local function TrainerCap(t)
        if type(t[4]) == "number" then
            return t[4]
        end
        return t[4] == true and 75 or (ns.MAX_SKILL or 300)
    end
    local list = {}
    for i, t in ipairs(ns.TRAINERS or {}) do
        if SideOK(t[3]) and (not cap or TrainerCap(t) >= cap) then
            list[#list + 1] = { t = t, i = i, cap = TrainerCap(t) }
        end
    end
    table.sort(list, function(a, b)
        if a.cap ~= b.cap then
            return a.cap < b.cap
        end
        return a.i < b.i
    end)
    local parts = {}
    for _, entry in ipairs(list) do
        if #parts >= (max or 3) then
            break
        end
        local t = entry.t
        local zone = ns.ZoneName(t[2])
        local name = ns.LocName(t[1])
        parts[#parts + 1] = zone and string.format("%s (%s)", name, zone) or name
    end
    return table.concat(parts, L["OR"])
end

-- The rank to train next, if the player is close to their cap.
function ns.NextRankHint(skill, maxSkill)
    if not maxSkill or maxSkill >= (ns.MAX_SKILL or 300) then
        return nil
    end
    for _, rank in ipairs(ns.RANKS or {}) do
        if rank.max > maxSkill then
            if skill >= (rank.learnAt or 0) then
                return rank
            end
            return nil
        end
    end
    return nil
end

-- Banner text for a rank to train, with the assistant's own wording
-- (crafting assistants give the character level needed, gathering ones
-- the new skill cap).
function ns.RankHintText(rank)
    local name = L[rank.key]
    if rank.level then
        local trainers = ns.TrainerText(2, rank.max)
        if trainers ~= "" and rawget(ns.cur.L, "RANK_HINT_AT") then
            return string.format(L["RANK_HINT_AT"], name, trainers, rank.level)
        end
        if rank.level <= 1 and rawget(ns.cur.L, "RANK_HINT_ANY") then
            return string.format(L["RANK_HINT_ANY"], name)
        end
        return string.format(L["RANK_HINT"], name, rank.level)
    end
    return string.format(L["RANK_HINT"], name, rank.max)
end

----------------------------------------------------------------------
-- Known recipes
----------------------------------------------------------------------

function ns.KnowsRecipe(spellID)
    local me = ns.Me and ns.Me()
    local line = ns.cur and ns.cur.SKILL_LINE
    if me and line and me.known and me.known[line] and me.known[line][spellID] then
        return true
    end
    if IsPlayerSpell and IsPlayerSpell(spellID) then
        return true
    end
    return IsSpellKnown and IsSpellKnown(spellID) or false
end

-- Lines saying where to learn a recipe.
function ns.RecipeHowText(recipe, maxLines)
    local source = recipe.source
    if source == "known" then
        return L["SOURCE_KNOWN_START"]
    elseif source == "trainer" then
        local trainers = ns.TrainerText(2, ns.RankCapFor(recipe.skill))
        return trainers ~= "" and string.format(L["SOURCE_TRAINER_AT"], trainers) or L["SOURCE_TRAINER"]
    elseif source == "special" and ns.SPECIAL_TRAINERS then
        return string.format(L["SOURCE_SPECIAL"], ns.VendorText(ns.SPECIAL_TRAINERS, 1))
    elseif source == "doctor" and ns.DOCTORS then
        return string.format(L["SOURCE_DOCTOR"], ns.VendorText(ns.DOCTORS, 1))
    elseif source == "smelt" then
        local text = L["SOURCE_SMELT"]
        if recipe.note and rawget(ns.cur.L, recipe.note) then
            text = text .. "\n" .. ns.cur.L[recipe.note]
        end
        return text
    elseif source == "quest" then
        local quest = ns.QuestText(recipe)
        return quest and string.format(L["FROM_QUEST"], quest) or L["SOURCE_UNKNOWN"]
    elseif source == "unknown" or not recipe.item then
        return L["SOURCE_UNKNOWN"]
    end
    local name = ns.GetItemName(recipe.item) or L["LOADING"]
    local where = ns.RecipeSourceText(recipe.item, maxLines)
    return where and (name .. "\n" .. where) or name
end

-- "Materials: 2 Linen Cloth, 1 Coarse Thread", or nil.
function ns.RecipeMatsText(recipe)
    if not recipe.mats or #recipe.mats == 0 then
        return nil
    end
    local names = {}
    for _, mat in ipairs(recipe.mats) do
        names[#names + 1] = string.format(L["MAT_COUNT"], mat[2], ns.GetItemName(mat[1]) or L["LOADING"])
    end
    return string.format(L["MATS"], table.concat(names, ", "))
end

----------------------------------------------------------------------
-- What the current step says (crafting and gathering routes)
----------------------------------------------------------------------

local function JoinOr(names)
    if #names <= 1 then
        return names[1] or ""
    end
    return table.concat(names, ", ", 1, #names - 1) .. L["OR"] .. names[#names]
end

-- Zone names of a gathering step for the player's faction.
function ns.StepZones(step)
    local names, mine = {}, Faction()
    local function Add(list)
        for _, id in ipairs(list or {}) do
            local name = ns.ZoneName(id)
            if name then
                names[#names + 1] = name
            end
        end
    end
    local zones = step.zones or {}
    if mine == "Alliance" then
        Add(zones.A)
    elseif mine == "Horde" then
        Add(zones.H)
    else
        Add(zones.A)
        Add(zones.H)
    end
    Add(zones.N)
    local text = JoinOr(names)
    if step.label and rawget(ns.cur.L, step.label) then
        text = ns.cur.L[step.label] .. (text ~= "" and (" : " .. text) or "")
    end
    return text
end

-- Monster name (Skinning data), in French on a French client.
function ns.MobName(npcID)
    local fr = ns.MOB_NAMES and ns.MOB_NAMES[npcID]
    if fr then
        return fr
    end
    local mobs = ns.PROF_BY_KEY.Skinning and ns.PROF_BY_KEY.Skinning.MOBS
    local mob = mobs and mobs[npcID]
    return mob and mob[1] or tostring(npcID)
end

-- Item shown for a step (product, herb, ore, leather or fish).
function ns.StepItem(step)
    return step.product or step.herb or step.ore or step.leather or step.fish
end

-- Title of a step: recipe name, or "Gather in: zones".
function ns.StepTitle(step)
    if step.spell then
        return ns.GetSpellName(step.spell) or L["LOADING"]
    end
    return ns.GetItemName(ns.StepItem(step)) or L["LOADING"]
end

-- Lines under a step: how to learn the recipe, or where to gather.
function ns.StepLines(step, skill)
    local lines = {}
    if step.spell then
        local item = step.recipeItem or step.pattern
        if ns.KnowsRecipe(step.spell) or step.source == "known" then
            lines[1] = L["SOURCE_KNOWN"]
        elseif step.source == "trainer" then
            local trainers = ns.TrainerText(2, ns.RankCapFor(step.min))
            lines[1] = trainers ~= "" and string.format(L["SOURCE_TRAINER_AT"], trainers) or L["SOURCE_TRAINER"]
        elseif step.source == "special" and ns.SPECIAL_TRAINERS then
            lines[1] = string.format(L["SOURCE_SPECIAL"], ns.VendorText(ns.SPECIAL_TRAINERS, 1))
        elseif step.source == "doctor" and ns.DOCTORS then
            lines[1] = string.format(L["SOURCE_DOCTOR"], ns.VendorText(ns.DOCTORS, 1))
        elseif item then
            local key = (step.pattern and rawget(ns.cur.L, "SOURCE_PATTERN")) and "SOURCE_PATTERN" or "SOURCE_RECIPE"
            lines[1] = string.format(L[key], ns.GetItemName(item) or L["LOADING"])
            local where = ns.RecipeSourceText(item, 3)
            if where then
                lines[2] = where
            end
        end
    else
        lines[1] = string.format(L["GATHER_IN"], ns.StepZones(step))
        if step.safe then
            lines[#lines + 1] = string.format(L["FISH_SAFE"], step.safe)
        end
        for _, spot in ipairs(step.spots or {}) do
            local names = {}
            for _, npcID in ipairs(spot.mobs or {}) do
                names[#names + 1] = ns.MobName(npcID)
            end
            if rawget(ns.cur.L, spot.key) then
                lines[#lines + 1] = "- " .. string.format(ns.cur.L[spot.key], ns.ZoneName(spot.zone) or "", table.concat(names, ", "))
            end
        end
    end
    if step.note and rawget(ns.cur.L, step.note) then
        lines[#lines + 1] = ns.cur.L[step.note]
    end
    return lines
end

-- One short line for the overview: "Recipe, about 12 crafts left" or the
-- zones to gather in.
function ns.StepShort(step, skill)
    if step.spell then
        return string.format(L["STEP_SHORT_CRAFT"], ns.StepTitle(step), ns.CraftsLeft(step, skill))
    end
    return string.format(L["STEP_SHORT_GATHER"], ns.StepZones(step))
end

----------------------------------------------------------------------
-- Characters (account-wide): professions, skill, known recipes,
-- cooldowns and the materials they hold
----------------------------------------------------------------------

local function CharKey()
    local name = UnitName and UnitName("player") or "?"
    local realm = GetRealmName and GetRealmName() or "?"
    return realm .. "|" .. name, name, realm
end

function ns.Me()
    if not ns.db then
        return nil
    end
    local key, name, realm = CharKey()
    local me = ns.db.chars[key]
    if not me then
        me = { name = name, realm = realm, profs = {}, known = {}, cd = {}, items = {} }
        ns.db.chars[key] = me
    end
    return me, key
end

-- Saves name, class, level and professions of the character.
function ns.SaveCharacter()
    local me = ns.Me()
    if not me then
        return
    end
    local _, class = UnitClass("player")
    me.class = class
    me.faction = Faction()
    me.level = UnitLevel and UnitLevel("player") or me.level
    me.profs = {}
    for line, s in pairs(skills) do
        me.profs[line] = { s[1], s[2] }
    end
    for line in pairs(me.known) do
        if not me.profs[line] then
            me.known[line] = nil -- profession unlearned
        end
    end
    me.time = time()
end

-- Every material used by a route, a part, a recipe or a camp object.
local materials
function ns.Materials()
    if not materials then
        materials = {}
        for _, p in ipairs(ns.PROFS) do
            for _, step in ipairs(p.STEPS) do
                for _, mat in ipairs(step.mats or {}) do
                    materials[mat[1]] = true
                end
            end
            for _, part in ipairs(p.PARTS or {}) do
                materials[part.item] = true
                for _, mat in ipairs(part.mats or {}) do
                    materials[mat[1]] = true
                end
            end
            for _, list in ipairs({ p.RECIPES or {}, p.CAMP or {} }) do
                for _, r in ipairs(list) do
                    for _, mat in ipairs(r.mats or {}) do
                        materials[mat[1]] = true
                    end
                end
            end
        end
    end
    return materials
end

function ns.IsMaterial(itemID)
    return ns.Materials()[itemID] or false
end

-- What the character holds (bags, and the bank once opened this session).
local bankSeen = false
function ns.SaveItems()
    local me = ns.Me()
    if not me then
        return
    end
    local items = {}
    for itemID in pairs(ns.Materials()) do
        local count = ns.GetItemCount(itemID)
        if count > 0 then
            items[itemID] = count
        end
    end
    -- Before the bank is opened, keep what the bank held last time.
    if not bankSeen and me.bank then
        for itemID, count in pairs(me.bank) do
            items[itemID] = math.max(items[itemID] or 0, count)
        end
    end
    me.items = items
end

function ns.SaveBank()
    bankSeen = true
    local me = ns.Me()
    if not me then
        return
    end
    -- Bank part = bags and bank minus bags.
    local bank = {}
    for itemID in pairs(ns.Materials()) do
        local all = ns.GetItemCount(itemID)
        local bags = (C_Item and C_Item.GetItemCount and C_Item.GetItemCount(itemID, false))
            or (GetItemCount and GetItemCount(itemID, false)) or all
        if all - bags > 0 then
            bank[itemID] = all - bags
        end
    end
    me.bank = bank
    ns.SaveItems()
end

-- Same realm and faction, other characters.
function ns.Alts()
    local list = {}
    local _, myKey = ns.Me()
    local realm = GetRealmName and GetRealmName()
    for key, c in pairs(ns.db.chars) do
        if key ~= myKey and c.realm == realm and (not c.faction or c.faction == Faction()) then
            list[#list + 1] = c
        end
    end
    table.sort(list, function(a, b) return (a.name or "") < (b.name or "") end)
    return list
end

-- How many the other characters of the realm hold, and who.
function ns.AltCount(itemID)
    local total, who = 0, {}
    for _, c in ipairs(ns.Alts()) do
        local n = c.items and c.items[itemID]
        if n and n > 0 then
            total = total + n
            who[#who + 1] = string.format("%s (%d)", c.name, n)
        end
    end
    return total, who
end

----------------------------------------------------------------------
-- Recipes known and cooldowns, read while a profession window is open
----------------------------------------------------------------------

local function SecondsFromNow(cd)
    if type(cd) == "number" and cd > 0 then
        return time() + math.floor(cd + 0.5)
    end
end

function ns.ScanProfessionWindow(p)
    local me = ns.Me()
    if not (me and p) then
        return
    end
    local line = p.SKILL_LINE
    local known = {}
    local found = false
    if C_TradeSkillUI and C_TradeSkillUI.GetAllRecipeIDs and C_TradeSkillUI.GetRecipeInfo then
        for _, recipeID in ipairs(C_TradeSkillUI.GetAllRecipeIDs() or {}) do
            local info = C_TradeSkillUI.GetRecipeInfo(recipeID)
            if info and info.learned then
                known[recipeID] = true
                found = true
                if C_TradeSkillUI.GetRecipeCooldown then
                    local ok, cd = pcall(C_TradeSkillUI.GetRecipeCooldown, recipeID)
                    local ready = ok and SecondsFromNow(cd)
                    if ready then
                        me.cd[recipeID] = ready
                    end
                end
            end
        end
    elseif GetNumTradeSkills and GetTradeSkillInfo and GetTradeSkillRecipeLink then
        for i = 1, GetNumTradeSkills() do
            local _, kind = GetTradeSkillInfo(i)
            if kind and kind ~= "header" then
                local link = GetTradeSkillRecipeLink(i)
                local id = link and tonumber(link:match("enchant:(%d+)") or link:match("spell:(%d+)"))
                if id then
                    known[id] = true
                    found = true
                    if GetTradeSkillCooldown then
                        local ready = SecondsFromNow(GetTradeSkillCooldown(i))
                        if ready then
                            me.cd[id] = ready
                        end
                    end
                end
            end
        end
    end
    if found then
        me.known[line] = known
    end
end

-- Cooldowns already seen also follow the spellbook (transmutes and other
-- crafts with a cooldown), so a craft done elsewhere is counted.
function ns.UpdateCooldowns()
    local me = ns.Me()
    if not (me and GetSpellCooldown) then
        return
    end
    for spellID in pairs(me.cd) do
        local ok, start, duration = pcall(GetSpellCooldown, spellID)
        if ok and type(start) == "table" then
            start, duration = start.startTime, start.duration
        end
        if ok and start and duration and start > 0 and duration > 2 and GetTime then
            me.cd[spellID] = time() + math.floor(start + duration - GetTime() + 0.5)
        end
    end
end

----------------------------------------------------------------------
-- Next to the profession window
--
-- The profession window switches profession with its own tabs without
-- closing. Profession Path never piles up with the assistants:
--   * a profession whose assistant (Tailoring Assistant...) is loaded is
--     left to that assistant: Profession Path stays hidden on its tab;
--   * for any other profession, Profession Path opens next to the window
--     (or where the player moved it) on that profession's page.
-- A window the player opened by hand is hidden on the tabs it leaves to
-- an assistant and comes back on the others. Closing the profession
-- window closes what opened with it.
----------------------------------------------------------------------

local function IsLoaded(addon)
    if C_AddOns and C_AddOns.IsAddOnLoaded then
        return C_AddOns.IsAddOnLoaded(addon)
    elseif IsAddOnLoaded then
        return IsAddOnLoaded(addon)
    end
    return false
end

-- True when the profession's own assistant is running.
function ns.AssistantLoaded(p)
    return p and p.addon and IsLoaded(p.addon) or false
end

local function ProfessionFrame()
    return _G.ProfessionsFrame or _G.TradeSkillFrame
end

-- Which profession the profession window shows: key, profession table.
local function ShownProfession()
    if C_TradeSkillUI and C_TradeSkillUI.GetBaseProfessionInfo then
        local info = C_TradeSkillUI.GetBaseProfessionInfo()
        if info then
            local id = info.professionID or info.skillLineID
            local p = id and ns.PROF_BY_LINE[id]
            if not p and info.professionName then
                for _, q in ipairs(ns.PROFS) do
                    if ns.GetSpellName(q.PROFESSION_SPELL) == info.professionName then
                        p = q
                    end
                end
            end
            return id or info.professionName, p
        end
    end
    if GetTradeSkillLine then
        local name = GetTradeSkillLine()
        if name then
            for _, q in ipairs(ns.PROFS) do
                if ns.GetSpellName(q.PROFESSION_SPELL) == name then
                    return name, q
                end
            end
            return name, nil
        end
    end
    return nil
end

local autoOpened, suspended = false, false
local watcher, seenOpen, lastKey

local function StopWatching()
    if watcher then
        watcher:Cancel()
        watcher = nil
    end
    seenOpen, lastKey = false, nil
end

function ns.OnProfessionClosed()
    if autoOpened and ns.HideAutoOpened then
        ns.HideAutoOpened()
    elseif suspended and ns.ResumeWindow then
        -- Opened by hand before the profession window: it comes back.
        ns.ResumeWindow()
    end
    autoOpened, suspended = false, false
    StopWatching()
end

local function SyncWithProfession()
    local anchor = ProfessionFrame()
    if not (anchor and anchor:IsShown()) then
        if seenOpen then
            ns.OnProfessionClosed()
        end
        return
    end
    seenOpen = true
    local key, p = ShownProfession()
    if key == nil or key == lastKey then
        return
    end
    lastKey = key
    if p then
        ns.UseProfession(p)
        ns.ScanProfessionWindow(p)
    end
    local ours = p and not ns.AssistantLoaded(p)
    if ours then
        ns.db.sel = p.key
        ns.db.detail = true
        if suspended then
            suspended = false
            ns.ResumeWindow()
        elseif ns.IsWindowShown and ns.IsWindowShown() then
            ns.Refresh()
        elseif ns.db.autoOpen and ns.ShowNextTo then
            autoOpened = ns.ShowNextTo(anchor)
        end
    elseif autoOpened then
        ns.HideAutoOpened()
        autoOpened = false
    elseif ns.SuspendWindow and ns.SuspendWindow() then
        suspended = true
    end
end

function ns.OnProfessionShown()
    SyncWithProfession()
    if not watcher and C_Timer and C_Timer.NewTicker then
        watcher = C_Timer.NewTicker(0.25, SyncWithProfession)
    end
end

-- While the profession window shows a tab left to an assistant, the
-- minimap button doesn't bring Profession Path over it.
function ns.LeftToAssistant()
    return suspended
end

----------------------------------------------------------------------
-- Saved settings
----------------------------------------------------------------------

local defaults = {
    shown = true,
    tab = "steps",
    hideDone = false,
    autoOpen = true,
    showPrices = true,
    shopFilter = "all",
}

local function InitDB()
    ProfessionPathDB = ProfessionPathDB or {}
    for key, value in pairs(defaults) do
        if ProfessionPathDB[key] == nil then
            ProfessionPathDB[key] = value
        end
    end
    ProfessionPathDB.chars = ProfessionPathDB.chars or {}
    ns.db = ProfessionPathDB
end

function ns.Print(text)
    DEFAULT_CHAT_FRAME:AddMessage("|cff7fd1c7" .. L["TITLE"] .. "|r: " .. text)
end

----------------------------------------------------------------------
-- Events
----------------------------------------------------------------------

local eventFrame = CreateFrame("Frame")
local refreshQueued, itemsQueued = false, false

-- Many events can fire at once (looting, crafting); refresh once.
function ns.QueueRefresh()
    if refreshQueued then
        return
    end
    refreshQueued = true
    C_Timer.After(0.2, function()
        refreshQueued = false
        if ns.Refresh then
            ns.Refresh()
        end
    end)
end

local function QueueItems()
    if itemsQueued then
        return
    end
    itemsQueued = true
    C_Timer.After(2, function()
        itemsQueued = false
        ns.SaveItems()
    end)
end

local function SafeRegister(event)
    pcall(eventFrame.RegisterEvent, eventFrame, event)
end

eventFrame:SetScript("OnEvent", function(_, event, arg1)
    if event == "ADDON_LOADED" then
        if arg1 == addonName then
            InitDB()
            ns.InitProfessions()
        end
        return
    end
    if not ns.db then
        return
    end
    if event == "GET_ITEM_INFO_RECEIVED" or event == "ITEM_DATA_LOAD_RESULT" then
        ns.OnItemDataReceived()
        if ns.OnSearchNameLoaded then
            ns.OnSearchNameLoaded()
        end
        ns.QueueRefresh()
    elseif event == "PLAYER_LOGIN" then
        ns.UpdateSkills()
        ns.SaveCharacter()
        ns.CreateUI()
        C_Timer.After(3, function()
            ns.UpdateSkills()
            ns.SaveCharacter()
            ns.SaveItems()
            ns.UpdateCooldowns()
        end)
        if ns.db.shown then
            ns.ShowWindow()
        end
    elseif event == "TRADE_SKILL_SHOW" then
        C_Timer.After(0, ns.OnProfessionShown)
        ns.QueueRefresh()
    elseif event == "TRADE_SKILL_CLOSE" then
        ns.OnProfessionClosed()
    elseif event == "TRADE_SKILL_LIST_UPDATE" or event == "TRADE_SKILL_UPDATE" then
        local _, p = ShownProfession()
        if p then
            ns.ScanProfessionWindow(p)
        end
        ns.QueueRefresh()
    elseif event == "BANKFRAME_OPENED" then
        C_Timer.After(0.5, function()
            ns.SaveBank()
            ns.QueueRefresh()
        end)
    elseif event == "BAG_UPDATE_DELAYED" then
        QueueItems()
        ns.QueueRefresh()
    elseif event == "SPELL_UPDATE_COOLDOWN" then
        ns.UpdateCooldowns()
    else -- skill changes, level up
        ns.UpdateSkills()
        ns.SaveCharacter()
        ns.QueueRefresh()
    end
end)

eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("PLAYER_LOGIN")
SafeRegister("SKILL_LINES_CHANGED")
SafeRegister("CHAT_MSG_SKILL")
SafeRegister("PLAYER_LEVEL_UP")
SafeRegister("BAG_UPDATE_DELAYED")
SafeRegister("BANKFRAME_OPENED")
SafeRegister("GET_ITEM_INFO_RECEIVED")
SafeRegister("ITEM_DATA_LOAD_RESULT")
SafeRegister("TRADE_SKILL_SHOW")
SafeRegister("TRADE_SKILL_CLOSE")
SafeRegister("TRADE_SKILL_LIST_UPDATE")
SafeRegister("TRADE_SKILL_UPDATE")
SafeRegister("SPELL_UPDATE_COOLDOWN")

----------------------------------------------------------------------
-- Slash commands and addon compartment
----------------------------------------------------------------------

SLASH_PROFESSIONPATH1 = "/pp"
SLASH_PROFESSIONPATH2 = "/professionpath"
SLASH_PROFESSIONPATH3 = "/metiers"
SLASH_PROFESSIONPATH4 = "/ppath"
SlashCmdList["PROFESSIONPATH"] = function(msg)
    msg = strlower(strtrim(msg or ""))
    if msg == "list" or msg == "courses" or msg == "shop" then
        ns.ShowWindow("shop")
    elseif msg == "chars" or msg == "persos" or msg == "characters" then
        ns.ShowWindow("chars")
    elseif msg == "search" or msg == "recherche" then
        ns.ShowWindow("search")
    elseif msg == "camp" then
        ns.ShowWindow("camp")
    elseif msg == "reset" then
        ns.ResetPosition()
        ns.Print(L["RESET_DONE"])
    elseif msg == "minimap" or msg == "minicarte" then
        local m = ns.db.minimap or {}
        ns.SetMinimapButtonShown(m.hide == true)
    elseif msg == "help" or msg == "aide" or msg == "?" then
        ns.Print(L["HELP"])
    else
        ns.ToggleWindow()
    end
end

function ProfessionPath_OnAddonCompartmentClick()
    ns.ToggleWindow()
end
