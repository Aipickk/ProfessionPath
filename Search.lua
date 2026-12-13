local _, ns = ...
local L = ns.L

----------------------------------------------------------------------
-- What the 12 assistants know about an item, and the search over the
-- recipes and materials of every profession.
----------------------------------------------------------------------

local SHARE_MIN = 50 -- gathering: keep loot of at least 5 %

local raw          -- [itemID] = { { kind, ... }, ... } gathering sources
local madeBy       -- [itemID] = { { p, recipe }, ... }
local usedBy       -- [itemID] = { [profession key] = true }

local function Sorted(map)
    local list = {}
    for id, count in pairs(map) do
        list[#list + 1] = { id, count }
    end
    table.sort(list, function(a, b) return a[2] > b[2] end)
    return list
end

local function AddRaw(itemID, entry)
    raw[itemID] = raw[itemID] or {}
    table.insert(raw[itemID], entry)
end

local function BuildRaw()
    raw = {}
    local herb = ns.PROF_BY_KEY.Herbalism
    local mining = ns.PROF_BY_KEY.Mining
    local skinning = ns.PROF_BY_KEY.Skinning
    local fishing = ns.PROF_BY_KEY.Fishing

    -- Herbs and veins: zones with the most nodes giving the item.
    local function Nodes(list, kind, prof)
        local byItem = {}
        for _, node in ipairs(list or {}) do
            for _, loot in ipairs(node.loot or {}) do
                if loot[2] >= SHARE_MIN then
                    local e = byItem[loot[1]]
                    if not e then
                        e = { zones = {}, skill = node.skill }
                        byItem[loot[1]] = e
                    end
                    e.skill = math.min(e.skill or node.skill, node.skill)
                    for _, z in ipairs(node.zones or {}) do
                        e.zones[z[1]] = (e.zones[z[1]] or 0) + z[2]
                    end
                end
            end
        end
        for itemID, e in pairs(byItem) do
            AddRaw(itemID, { kind = kind, p = prof, skill = e.skill, zones = Sorted(e.zones) })
        end
    end
    if herb then Nodes(herb.HERBS, "herb", herb) end
    if mining then Nodes(mining.VEINS, "ore", mining) end

    -- Skinning: the monsters that give it most often.
    if skinning and skinning.MATERIALS then
        for _, m in ipairs(skinning.MATERIALS) do
            local mobs = {}
            for _, mob in ipairs(m.mobs or {}) do
                if mob[2] >= SHARE_MIN then
                    mobs[#mobs + 1] = mob[1]
                end
            end
            if #mobs > 0 then
                AddRaw(m.item, { kind = "skin", p = skinning, mobs = mobs })
            end
        end
    end

    -- Fishing: the zones where it is caught most often.
    if fishing and fishing.ZONE_CATCHES then
        local byItem = {}
        for zone, catches in pairs(fishing.ZONE_CATCHES) do
            for _, c in ipairs(catches) do
                if c[2] >= SHARE_MIN then
                    byItem[c[1]] = byItem[c[1]] or {}
                    byItem[c[1]][zone] = c[2]
                end
            end
        end
        for itemID, zones in pairs(byItem) do
            AddRaw(itemID, { kind = "fish", p = fishing, zones = Sorted(zones) })
        end
    end
end

local function BuildMadeUsed()
    madeBy, usedBy = {}, {}
    for _, p in ipairs(ns.PROFS) do
        for _, r in ipairs(p.RECIPES or {}) do
            if r.product then
                madeBy[r.product] = madeBy[r.product] or {}
                table.insert(madeBy[r.product], { p = p, recipe = r })
            end
            for _, mat in ipairs(r.mats or {}) do
                usedBy[mat[1]] = usedBy[mat[1]] or {}
                usedBy[mat[1]][p.key] = true
            end
        end
        for _, step in ipairs(p.STEPS) do
            for _, mat in ipairs(step.mats or {}) do
                usedBy[mat[1]] = usedBy[mat[1]] or {}
                usedBy[mat[1]][p.key] = true
            end
        end
    end
end

local function Ensure()
    if not raw then
        BuildRaw()
        BuildMadeUsed()
    end
end

-- Zone names: "Zone, Zone, Zone".
local function Zones(list, max)
    local names = {}
    for _, z in ipairs(list or {}) do
        local name = ns.ZoneName(z[1])
        if name and #names < (max or 3) then
            names[#names + 1] = name
        end
    end
    return table.concat(names, ", ")
end

local function MobText(npcID)
    local mobs = ns.PROF_BY_KEY.Skinning and ns.PROF_BY_KEY.Skinning.MOBS
    local mob = mobs and mobs[npcID]
    if not mob then
        return ns.MobName(npcID)
    end
    local details = {}
    local zone = ns.ZoneName(mob[2])
    if zone then
        details[#details + 1] = zone
    end
    if mob[3] and mob[3] > 0 then
        local level = (mob[4] and mob[4] > mob[3]) and (mob[3] .. "-" .. mob[4]) or tostring(mob[3])
        details[#details + 1] = string.format(L["LEVEL_RANGE"], level)
    end
    return #details > 0 and string.format("%s (%s)", ns.MobName(npcID), table.concat(details, ", ")) or ns.MobName(npcID)
end

-- Lines saying where to get an item, from every assistant that knows it:
-- vendors, monsters, quests, containers, gathering and crafting.
function ns.ItemWhereLines(itemID, max)
    Ensure()
    local lines, seen = {}, {}
    local function Add(text)
        if text and text ~= "" and not seen[text] then
            seen[text] = true
            lines[#lines + 1] = text
        end
    end
    local saved = ns.cur
    for _, p in ipairs(ns.PROFS) do
        if p.SOURCES[itemID] then
            ns.UseProfession(p)
            local text = ns.RecipeSourceText(itemID, 3)
            if text then
                for line in text:gmatch("[^\n]+") do
                    Add(line)
                end
            end
        end
    end
    ns.UseProfession(saved)
    for _, r in ipairs(raw[itemID] or {}) do
        local prof = ns.ProfName(r.p)
        if r.kind == "skin" then
            local mobs = {}
            for i = 1, math.min(3, #r.mobs) do
                mobs[#mobs + 1] = MobText(r.mobs[i])
            end
            Add(string.format(L["WHERE_GATHER_MOBS"], prof, table.concat(mobs, L["OR"])))
        elseif r.skill then
            Add(string.format(L["WHERE_GATHER_SKILL"], prof, r.skill, Zones(r.zones, 3)))
        else
            Add(string.format(L["WHERE_GATHER"], prof, Zones(r.zones, 3)))
        end
    end
    for _, m in ipairs(madeBy[itemID] or {}) do
        local skill = m.recipe.skill and string.format(L["SKILL_SHORT"], m.recipe.skill) or nil
        local recipe = ns.GetSpellName(m.recipe.spell) or L["LOADING"]
        Add(string.format(L["WHERE_MADE"], ns.ProfName(m.p), recipe) .. (skill and (" (" .. skill .. ")") or ""))
    end
    while max and #lines > max do
        table.remove(lines)
    end
    return lines
end

-- Short text for a shopping row.
function ns.ItemWhereShort(itemID)
    local lines = ns.ItemWhereLines(itemID, 1)
    return lines[1]
end

-- Professions (names) that use an item in a route or a recipe.
function ns.ItemUsedBy(itemID)
    Ensure()
    local names = {}
    for _, p in ipairs(ns.PROFS) do
        if usedBy[itemID] and usedBy[itemID][p.key] then
            names[#names + 1] = ns.ProfName(p)
        end
    end
    return names
end

----------------------------------------------------------------------
-- Search
----------------------------------------------------------------------

-- Lower case without accents, so "epee" finds "Épée".
local FOLD = {
    ["à"] = "a", ["â"] = "a", ["ä"] = "a", ["á"] = "a", ["À"] = "a", ["Â"] = "a", ["Ä"] = "a",
    ["é"] = "e", ["è"] = "e", ["ê"] = "e", ["ë"] = "e", ["É"] = "e", ["È"] = "e", ["Ê"] = "e", ["Ë"] = "e",
    ["î"] = "i", ["ï"] = "i", ["Î"] = "i", ["Ï"] = "i",
    ["ô"] = "o", ["ö"] = "o", ["Ô"] = "o", ["Ö"] = "o",
    ["ù"] = "u", ["û"] = "u", ["ü"] = "u", ["Ù"] = "u", ["Û"] = "u", ["Ü"] = "u",
    ["ç"] = "c", ["Ç"] = "c", ["œ"] = "oe", ["Œ"] = "oe", ["’"] = "'",
}

function ns.Fold(text)
    text = string.lower(text or "")
    return (text:gsub("[\195\197\226][\128-\191][\128-\191]?", function(ch)
        if FOLD[ch] then
            return FOLD[ch]
        end
        -- 2-byte characters: try the first two bytes alone.
        local two = ch:sub(1, 2)
        if FOLD[two] then
            return FOLD[two] .. ch:sub(3)
        end
        return ch
    end))
end

local entries   -- { kind = "recipe" | "item", ... }
local pending   -- item IDs whose name is not loaded yet

local function BuildEntries()
    Ensure()
    entries, pending = {}, {}
    local items = {}
    local function Item(itemID)
        if itemID and not items[itemID] then
            items[itemID] = true
            entries[#entries + 1] = { kind = "item", item = itemID }
        end
    end
    for _, p in ipairs(ns.PROFS) do
        for _, r in ipairs(p.RECIPES or {}) do
            entries[#entries + 1] = { kind = "recipe", p = p, recipe = r }
        end
        for _, c in ipairs(p.CAMP or {}) do
            entries[#entries + 1] = { kind = "recipe", p = p, recipe = c, camp = true }
        end
    end
    for itemID in pairs(ns.Materials()) do
        Item(itemID)
    end
    for itemID in pairs(raw) do
        Item(itemID)
    end
    for itemID in pairs(madeBy) do
        Item(itemID)
    end
    for _, e in ipairs(entries) do
        if e.kind == "item" then
            pending[#pending + 1] = e.item
        end
    end
end

-- Asks the server for the item names a few at a time, so the search can
-- find materials by name in the player's language.
local loading = false
local function LoadNames()
    if loading or not pending or #pending == 0 then
        return
    end
    loading = true
    local function Batch()
        local n = 0
        while #pending > 0 and n < 40 do
            local itemID = table.remove(pending)
            if not ns.PeekItemName(itemID) then
                ns.RequestItem(itemID)
                n = n + 1
            end
        end
        if #pending > 0 then
            C_Timer.After(0.25, Batch)
        else
            loading = false
        end
    end
    Batch()
end

function ns.PrepareSearch()
    if not entries then
        BuildEntries()
    end
    LoadNames()
end

local searchDirty = false
function ns.OnSearchNameLoaded()
    searchDirty = true
end

function ns.SearchNeedsRefresh()
    local dirty = searchDirty
    searchDirty = false
    return dirty
end

local folds = {}

local function EntryName(e)
    if e.kind == "recipe" then
        return ns.GetSpellName(e.recipe.spell) or (e.recipe.product and ns.PeekItemName(e.recipe.product))
    end
    return ns.PeekItemName(e.item)
end

-- Returns up to "max" entries whose name contains the query, names
-- starting with it first, then shorter names.
function ns.Search(query, max)
    ns.PrepareSearch()
    local q = ns.Fold(strtrim and strtrim(query or "") or (query or ""))
    if #q < 2 then
        return {}, 0
    end
    local found = {}
    for _, e in ipairs(entries) do
        local name = EntryName(e)
        if name then
            local folded = folds[name]
            if not folded then
                folded = ns.Fold(name)
                folds[name] = folded
            end
            local at = folded:find(q, 1, true)
            if at then
                found[#found + 1] = { e = e, name = name, rank = (at == 1 and 0 or 1), len = #folded }
            end
        end
    end
    table.sort(found, function(a, b)
        if a.rank ~= b.rank then
            return a.rank < b.rank
        end
        if a.e.kind ~= b.e.kind then
            return a.e.kind == "recipe"
        end
        if a.len ~= b.len then
            return a.len < b.len
        end
        return a.name < b.name
    end)
    local total = #found
    while #found > (max or 30) do
        table.remove(found)
    end
    return found, total
end

----------------------------------------------------------------------
-- Who can make a recipe among the player's characters
----------------------------------------------------------------------

-- { known = { names }, can = { "Name (skill)" }, learnable = true/false }
function ns.WhoCanCraft(p, recipe)
    local known, can = {}, {}
    local line = p.SKILL_LINE
    for _, c in pairs(ns.db.chars) do
        local s = c.profs and c.profs[line]
        if s then
            if c.known and c.known[line] and c.known[line][recipe.spell] then
                known[#known + 1] = c.name
            elseif recipe.skill and s[1] >= recipe.skill then
                can[#can + 1] = string.format("%s (%d)", c.name, s[1])
            end
        end
    end
    -- The character playing now: the spellbook also says it.
    local me = ns.Me()
    if me and me.profs[line] and not (me.known[line] and me.known[line][recipe.spell]) then
        if IsPlayerSpell and IsPlayerSpell(recipe.spell) then
            known[#known + 1] = me.name
            for i, text in ipairs(can) do
                if text:sub(1, #me.name + 2) == me.name .. " (" then
                    table.remove(can, i)
                    break
                end
            end
        end
    end
    table.sort(known)
    table.sort(can)
    return known, can
end
