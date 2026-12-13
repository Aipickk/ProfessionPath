local _, ns = ...

----------------------------------------------------------------------
-- Reputation progress, shared by the Aipickk profession addons.
--
-- For the recipes sold against a reputation (src.rep = { faction, "F" /
-- "H" / "R" / "E" }) and the Merchant's Favor camps (src.favor), this
-- file tells how far the player is from the standing asked, and how to
-- gain that reputation. Faction IDs, quests, items and reputation values
-- come from Wowhead's WoW Forever database (10 December 2026).
-- Item names come from the game, so they show in the player's language.
----------------------------------------------------------------------

local EN = {
    MISSING = ", %s to go",
    REACHED = ", reached",
    STANDING = "%s (%s / %s)",
    NOT_MET = "not met yet",
    NEED = "Recipes ask up to %s (%d recipes): %s more reputation.",
    NEED_ONE = "Recipes ask up to %s (1 recipe): %s more reputation.",
    NEED_DONE = "You have the standing every recipe asks (%s).",
    REPEAT = "repeatable",
    ONCE = "once",
    TURN_IN = "%s: %s reputation (%s, %s)",
    KILL_TM = "Kill Deadwood (%s) and Winterfall (%s) furbolgs: 5 reputation each, up to Honored.",
    QUESTS = "Quests in %s (one time).",
    AD_COMMISSION = "Wear the Argent Dawn Commission: Scourge then drop Scourgestones.",
    AD_CAULDRON = "Plague cauldrons of %s: 25 reputation each time.",
    TB_FLUX = "Thorium Point (%s): Incendosaur Scales, Kingsblood, Iron Bars or Heavy Leather, and Coal: 25 reputation.",
    ZG_COINS = "Zul'Gurub: three coins of the same set: 25 reputation; a Hakkari Bijou: 150 reputation (Yojamba Isle, %s).",
    NC_CONSTRUCT = "Quest \"The Malfunctioning Construct\" (Riaani Nightwind, then the Strange Hermit): 12,000 reputation.",
    DUNGEON_ITEMS = "One-time quests for dungeon items: 300 reputation each.",
    BARKSKIN_QUESTS = "Quests at Barkskin Burrow (%s): 200 to 500 reputation each, one time.",
    CAMP_FAVOR = "Camp reputation: Waylaid Crates and the camp quests.",
}

local FR = {
    MISSING = ", il te manque %s",
    REACHED = ", atteint",
    STANDING = "%s (%s / %s)",
    NOT_MET = "pas encore rencontrée",
    NEED = "Les recettes demandent jusqu'à %s (%d recettes) : il te manque %s de réputation.",
    NEED_ONE = "Les recettes demandent jusqu'à %s (1 recette) : il te manque %s de réputation.",
    NEED_DONE = "Tu as la réputation que demandent toutes les recettes (%s).",
    REPEAT = "à répéter",
    ONCE = "une fois",
    TURN_IN = "%s : %s de réputation (%s, %s)",
    KILL_TM = "Tuer les furbolgs Mort-bois (%s) et Tombe-hiver (%s) : 5 de réputation chacun, jusqu'à Honoré.",
    QUESTS = "Quêtes dans : %s (une fois).",
    AD_COMMISSION = "Porte la Commission de l'Aube d'argent : le Fléau laisse alors des pierres du Fléau.",
    AD_CAULDRON = "Chaudrons de peste de %s : 25 de réputation à chaque fois.",
    TB_FLUX = "Thorium Point (%s) : écailles d'incendosaure, Sang-royal, barres de fer ou cuir épais, et charbon : 25 de réputation.",
    ZG_COINS = "Zul'Gurub : trois pièces d'une même série : 25 de réputation ; un bijou hakkari : 150 de réputation (île de Yojamba, %s).",
    NC_CONSTRUCT = "Quête « The Malfunctioning Construct » (Riaani Nightwind, puis l'ermite étrange) : 12 000 de réputation.",
    DUNGEON_ITEMS = "Quêtes uniques pour des objets de donjon : 300 de réputation chacune.",
    BARKSKIN_QUESTS = "Quêtes au Terrier des Peau-d'écorce (%s) : de 200 à 500 de réputation chacune, une fois.",
    CAMP_FAVOR = "Réputation du camp : Caisses égarées et quêtes du camp.",
}

local T = (GetLocale and GetLocale() == "frFR") and FR or EN
ns.REP_TEXT = T

-- English name used in the data -> faction ID and French fallback name.
ns.REP_FACTIONS = {
    ["Timbermaw Hold"] = { id = 576, fr = "Les Grumegueules" },
    ["Argent Dawn"] = { id = 529, fr = "L'Aube d'argent" },
    ["Thorium Brotherhood"] = { id = 59, fr = "Confrérie du thorium" },
    ["Zandalar Tribe"] = { id = 270, fr = "Tribu Zandalar" },
    ["Cenarion Circle"] = { id = 609, fr = "Cercle cénarien" },
    ["Nightclaw Druids"] = { id = 2758, fr = "Druides et druidesses de la Noctegriffe" },
    ["Earthen Ring"] = { id = 2787, fr = "Le Cercle terrestre", side = "H" },
    ["Kirin Tor"] = { id = 2740, fr = "Kirin Tor", side = "A" },
    ["Barkskin Burrow"] = { id = 2747, fr = "Terrier des Peau-d'écorce" },
    ["Azeroth Commerce Authority"] = { id = 2586, fr = "Autorité commerciale d'Azeroth", side = "A" },
    ["Durotar Supply and Logistics"] = { id = 2587, fr = "Transports logistiques Durotar", side = "H" },
}

-- How to gain each reputation. items = { { itemID, count }, ... } handed in
-- for "rep" reputation; zone = area ID of the quest giver; once = one-time.
-- text = sentence key, zones = area IDs put into it.
ns.REP_HOW = {
    [576] = {
        { text = "KILL_TM", zones = { 361, 618 } },
        { items = { { 21377, 5 } }, rep = 50, zone = 361 },
        { items = { { 21383, 5 } }, rep = 50, zone = 361 },
        { items = { { 273050, 5 } }, rep = 100, zone = 16 },
        { text = "QUESTS", zones = { 361, 618, 16 } },
    },
    [529] = {
        { text = "AD_COMMISSION" },
        { items = { { 12840, 20 } }, rep = 25, zone = 139 },
        { items = { { 12841, 10 } }, rep = 25, zone = 139 },
        { items = { { 12843, 1 } }, rep = 25, zone = 139 },
        { text = "AD_CAULDRON", zones = { 28 } },
        { text = "QUESTS", zones = { 28, 139 } },
    },
    [59] = {
        { text = "TB_FLUX", zones = { 51 } },
        { items = { { 18945, 4 } }, rep = 25, zone = 51 },
        { items = { { 11370, 10 } }, rep = 50, zone = 1584 },
        { items = { { 17012, 2 } }, rep = 150, zone = 1584 },
        { items = { { 17010, 1 } }, rep = 200, zone = 1584 },
        { items = { { 17011, 1 } }, rep = 200, zone = 1584 },
        { items = { { 11382, 1 } }, rep = 200, zone = 1584 },
    },
    [270] = {
        { text = "ZG_COINS", zones = { 33 } },
    },
    [609] = {
        { items = { { 20404, 10 } }, rep = 100, zone = 1377 },
        { items = { { 20513, 3 } }, rep = 50, zone = 1377 },
        { items = { { 20514, 3 } }, rep = 100, zone = 1377 },
        { items = { { 20515, 3 } }, rep = 150, zone = 1377 },
        { text = "QUESTS", zones = { 1377 } },
    },
    [2758] = {
        { items = { { 258771, 5 } }, rep = 1000, zone = 16593, once = true },
        { items = { { 258771, 5 } }, rep = 200, zone = 16593 },
        { text = "NC_CONSTRUCT" },
        { text = "QUESTS", zones = { 16593 } },
    },
    [2787] = {
        { items = { { 274964, 5 } }, rep = 150, zone = 215 },
        { text = "DUNGEON_ITEMS" },
    },
    [2740] = {
        { items = { { 274964, 5 } }, rep = 150, zone = 16560 },
        { text = "DUNGEON_ITEMS" },
    },
    [2747] = {
        { text = "BARKSKIN_QUESTS", zones = { 616 } },
        { items = { { 263439, 8 } }, rep = 150, zone = 361 },
    },
    [2586] = { { favor = "A" } },
    [2587] = { { favor = "H" } },
}

-- Lowest value of each standing (reputation counted from Neutral = 0).
local LETTER = { N = 4, F = 5, H = 6, R = 7, E = 8 }
local FLOOR = { [1] = -42000, [2] = -6000, [3] = -3000, [4] = 0, [5] = 3000, [6] = 9000, [7] = 21000, [8] = 42000 }
local CEIL = { [1] = -6000, [2] = -3000, [3] = 0, [4] = 3000, [5] = 9000, [6] = 21000, [7] = 42000, [8] = 42999 }

local function Num(n)
    if BreakUpLargeNumbers then
        return BreakUpLargeNumbers(n)
    end
    return tostring(n)
end

local function StandingName(standing)
    local label = _G["FACTION_STANDING_LABEL" .. tostring(standing)]
    return label or tostring(standing)
end

-- Localized faction name, standing (1-8) and value, or nil when unknown.
function ns.RepState(faction)
    local info = ns.REP_FACTIONS[faction]
    if not info then
        return nil
    end
    local name, standing, value
    if C_Reputation and C_Reputation.GetFactionDataByID then
        local ok, data = pcall(C_Reputation.GetFactionDataByID, info.id)
        if ok and type(data) == "table" and data.name and data.name ~= "" then
            name, standing, value = data.name, data.reaction, data.currentStanding
        end
    end
    if not name and GetFactionInfoByID then
        local ok, n, _, s, _, _, v = pcall(GetFactionInfoByID, info.id)
        if ok and n and n ~= "" then
            name, standing, value = n, s, v
        end
    end
    return name, standing, value
end

function ns.RepName(faction)
    local name = ns.RepState(faction)
    if name then
        return name
    end
    local info = ns.REP_FACTIONS[faction]
    if info and GetLocale and GetLocale() == "frFR" then
        return info.fr
    end
    return faction
end

-- Reputation still needed for the standing letter ("F", "H", "R", "E"),
-- 0 when reached. Unknown faction: counted from Neutral.
function ns.RepMissing(faction, letter)
    local target = LETTER[letter]
    if not target then
        return nil
    end
    local _, standing, value = ns.RepState(faction)
    if not standing or not value then
        return FLOOR[target]
    end
    if standing >= target then
        return 0
    end
    return math.max(0, FLOOR[target] - value)
end

-- ", 2 300 to go" / ", reached" for the source lines of a recipe.
function ns.RepShort(faction, letter)
    local missing = ns.RepMissing(faction, letter)
    if not missing then
        return ""
    end
    if missing == 0 then
        return T.REACHED
    end
    return string.format(T.MISSING, Num(missing))
end

-- "Friendly (1 200 / 6 000)" or "not met yet".
function ns.RepStandingText(faction)
    local _, standing, value = ns.RepState(faction)
    if not standing or not value then
        return T.NOT_MET
    end
    if standing >= 8 then
        return StandingName(standing)
    end
    local floor, ceil = FLOOR[standing] or 0, CEIL[standing] or 0
    return string.format(T.STANDING, StandingName(standing), Num(value - floor), Num(ceil - floor))
end

local function ZoneName(id)
    return (ns.ZoneName and ns.ZoneName(id)) or tostring(id)
end

local function ItemName(id)
    local name = ns.GetItemName and ns.GetItemName(id)
    if not name and C_Item and C_Item.GetItemNameByID then
        name = C_Item.GetItemNameByID(id)
    end
    if not name and C_Item and C_Item.RequestLoadItemDataByID then
        C_Item.RequestLoadItemDataByID(id)
    end
    return name or (ns.L and ns.L["LOADING"]) or "..."
end

-- Lines telling how to gain the reputation of "faction".
function ns.RepHowLines(faction)
    local info = ns.REP_FACTIONS[faction]
    local lines = {}
    for _, how in ipairs(info and ns.REP_HOW[info.id] or {}) do
        if how.items then
            local parts = {}
            for _, it in ipairs(how.items) do
                parts[#parts + 1] = string.format("%d x %s", it[2], ItemName(it[1]))
            end
            lines[#lines + 1] = string.format(T.TURN_IN, table.concat(parts, ", "), Num(how.rep),
                ZoneName(how.zone), how.once and T.ONCE or T.REPEAT)
        elseif how.favor then
            local key = how.favor == "H" and "FAVOR_HOW_H" or "FAVOR_HOW_A"
            lines[#lines + 1] = (ns.L and ns.L[key]) or T.CAMP_FAVOR
        elseif how.text then
            local names = {}
            for i, z in ipairs(how.zones or {}) do
                names[i] = ZoneName(z)
            end
            local text = T[how.text]
            if how.text == "QUESTS" then
                text = string.format(text, table.concat(names, ", "))
            elseif #names > 0 then
                text = string.format(text, unpack(names))
            end
            lines[#lines + 1] = text
        end
    end
    return lines
end

local function SideOK(side)
    if not side then
        return true
    end
    local faction = UnitFactionGroup and UnitFactionGroup("player")
    if not faction then
        return true
    end
    return (side == "A") == (faction == "Alliance")
end

-- Every reputation asked by this addon's recipes, highest standing first:
-- { { faction = "Timbermaw Hold", letter = "R", count = 3 }, ... }
function ns.RepNeeds()
    local need = {}
    local function Add(faction, letter)
        local info = ns.REP_FACTIONS[faction]
        if not info or not LETTER[letter] or not SideOK(info.side) then
            return
        end
        local entry = need[faction]
        if not entry then
            entry = { faction = faction, letter = letter, count = 0 }
            need[faction] = entry
        end
        entry.count = entry.count + 1
        if LETTER[letter] > LETTER[entry.letter] then
            entry.letter = letter
        end
    end
    local seen = {}
    for _, list in ipairs({ ns.SOURCES or {}, ns.DISH_SOURCES or {} }) do
        for itemID, src in pairs(list) do
            if seen[itemID] then
                -- already counted (Cooking copies its dish sources)
            elseif src.rep then
                seen[itemID] = true
                Add(src.rep[1], src.rep[2])
            elseif src.favor and src.favor[2] then
                seen[itemID] = true
                local horde = UnitFactionGroup and UnitFactionGroup("player") == "Horde"
                Add(horde and "Durotar Supply and Logistics" or "Azeroth Commerce Authority", src.favor[2])
            end
        end
    end
    local out = {}
    for _, entry in pairs(need) do
        out[#out + 1] = entry
    end
    table.sort(out, function(a, b)
        local ma, mb = ns.RepMissing(a.faction, a.letter) or 0, ns.RepMissing(b.faction, b.letter) or 0
        if (ma == 0) ~= (mb == 0) then
            return mb == 0
        end
        return ns.RepName(a.faction) < ns.RepName(b.faction)
    end)
    return out
end

-- "Recipes ask up to Revered (3 recipes): 12 000 more reputation."
function ns.RepNeedText(entry)
    local missing = ns.RepMissing(entry.faction, entry.letter) or 0
    local standing = StandingName(LETTER[entry.letter])
    if missing == 0 then
        return string.format(T.NEED_DONE, standing)
    end
    if entry.count == 1 then
        return string.format(T.NEED_ONE, standing, Num(missing))
    end
    return string.format(T.NEED, standing, entry.count, Num(missing))
end

-- Redraw when the player's reputation changes.
local watcher = CreateFrame("Frame")
watcher:RegisterEvent("UPDATE_FACTION")
watcher:SetScript("OnEvent", function()
    if ns.QueueRefresh then
        ns.QueueRefresh()
    elseif ns.Refresh then
        ns.Refresh()
    end
end)
