local _, ns = ...

-- Shared by the Aipickk profession addons (copied from Tailoring Assistant
-- 1.2.3; Profession Path keeps one recipe index per profession): turns ns.SOURCES entries into
-- short lines telling where to get a recipe item (vendor and zone,
-- monster, zone and level, quest and zone, container).
-- Locale keys used: OR, SOLD_BY, DROPPED_BY, FROM_QUEST, IN_OBJECT,
-- DROPS_IN, WORLD_DROP, WORLD_DROP_EX, LEVEL_RANGE, AND_MORE.

ns.SOURCES = ns.SOURCES or {}

-- Some zone names come from the game as "Name (English name)", or in
-- English on a French client: keep the player's language only.
local ZONE_FIX = {
    frFR = { ["Thunder Bluff"] = "Les Pitons-du-Tonnerre" },
}

function ns.CleanZoneName(name)
    if type(name) ~= "string" then
        return name
    end
    local locale = GetLocale and GetLocale() or "enUS"
    if locale ~= "enUS" and locale ~= "enGB" then
        local base, inner = name:match("^(.-)%s*%(([%a%s'%-]+)%)$")
        if base and base ~= "" and inner and not inner:find("[\128-\255]") then
            name = base
        end
    end
    local fix = ZONE_FIX[locale]
    return fix and fix[name] or name
end

function ns.ZoneName(areaID)
    if not areaID or areaID <= 0 then
        return nil
    end
    local info = C_Map and C_Map.GetAreaInfo and C_Map.GetAreaInfo(areaID)
    if type(info) == "table" then
        info = info.name
    end
    return ns.CleanZoneName(info)
end

local function Faction()
    return UnitFactionGroup and UnitFactionGroup("player")
end

local function SideOK(side)
    if not side or side == "AH" or side == 3 or side == 0 then
        return true
    end
    local faction = Faction()
    if not faction then
        return true
    end
    if side == "A" or side == 1 then
        return faction == "Alliance"
    end
    return faction == "Horde"
end

local function ZoneList(zones, max)
    local names = {}
    for _, id in ipairs(zones or {}) do
        local name = ns.ZoneName(id)
        if name and #names < (max or 3) then
            names[#names + 1] = name
        end
    end
    return table.concat(names, ", ")
end

-- Name of a vendor, trainer, monster, quest or container in the player's
-- language (Locales/NamesFR.lua on a French client), English otherwise.
function ns.LocName(name)
    local names = ns.NAMES_FR
    return (names and name and names[name]) or name
end

local function WithDetails(name, details)
    name = ns.LocName(name)
    local list = {}
    for _, d in ipairs(details) do
        if d and d ~= "" then
            list[#list + 1] = d
        end
    end
    return #list > 0 and string.format("%s (%s)", name, table.concat(list, ", ")) or name
end

-- "Name (Zone)" for up to "max" vendors of the player's faction.
function ns.VendorText(vendors, max)
    local parts = {}
    for _, v in ipairs(vendors or {}) do
        if SideOK(v[3]) and #parts < (max or 2) then
            parts[#parts + 1] = WithDetails(v[1], { ZoneList(v[2], 1) })
        end
    end
    return table.concat(parts, ns.L["OR"])
end

-- "Monster (Zone, level 20-21)" for up to "max" monsters.
function ns.DropText(source, max, noMore)
    local parts = {}
    for _, d in ipairs(source.drops or {}) do
        if #parts < (max or 2) then
            local level = (d[3] and d[3] ~= "") and string.format(ns.L["LEVEL_RANGE"], d[3]) or nil
            parts[#parts + 1] = WithDetails(d[1], { ZoneList(d[2], 1), level })
        end
    end
    local text = table.concat(parts, ns.L["OR"])
    if not noMore and (source.dropCount or 0) > #parts then
        text = text .. string.format(ns.L["AND_MORE"], source.dropCount - #parts)
    end
    return text
end

-- "Quest (Zone, level 35)" for the first quest the player's faction can do.
function ns.QuestText(source)
    for _, q in ipairs(source.quests or {}) do
        if SideOK(q[5]) then
            local level = (q[4] and q[4] > 0) and string.format(ns.L["LEVEL_RANGE"], q[4]) or nil
            return WithDetails(q[1], { ZoneList({ q[3] }, 1), level })
        end
    end
    return nil
end

-- "Sold by X (Zone) for 60 Merchant's Favor, Friendly required (camp)"
-- for the recipes of the Azeroth Commerce Authority and Durotar Supply and
-- Logistics camps. favor = { cost, "F" (Friendly) or "H" (Honored) or nil }.
function ns.FavorText(vendors, favor)
    local L = ns.L
    local text = string.format(L["SOLD_FOR_FAVOR"], vendors, favor[1])
    local rank = favor[2] and L["REP_" .. favor[2]]
    if rank then
        local camp = Faction() == "Horde" and L["FAVOR_CAMP_H"] or L["FAVOR_CAMP_A"]
        local short = ""
        if ns.RepShort then
            short = ns.RepShort(Faction() == "Horde" and "Durotar Supply and Logistics" or "Azeroth Commerce Authority", favor[2])
        end
        text = text .. string.format(L["FAVOR_REP"], rank, camp) .. short
    end
    return text
end

-- Item name in the player's language, or nil while the game has not
-- loaded it yet (it is then asked to the server).
local function ItemName(itemID)
    local get = (C_Item and C_Item.GetItemNameByID) or GetItemInfo
    local name = get and get(itemID)
    if not name and C_Item and C_Item.RequestLoadItemDataByID then
        C_Item.RequestLoadItemDataByID(itemID)
    end
    return name
end

-- Lines describing where to get a recipe item, or nil.
-- "max" limits the number of lines (default: all).
function ns.RecipeSourceText(itemID, max)
    local src = ns.SOURCES[itemID]
    if not src then
        return nil
    end
    local L = ns.L
    local lines = {}
    local vendors = ns.VendorText(src.vendors, 2)
    if vendors ~= "" then
        if src.favor then
            lines[#lines + 1] = ns.FavorText(vendors, src.favor)
        else
            local line = string.format(L["SOLD_BY"], vendors)
            if src.rep and L["REP_" .. src.rep[2]] then
                -- reputation the vendor asks for, e.g. Timbermaw Hold - Friendly,
                -- and how much the player still needs (Reputation.lua)
                local short = ns.RepShort and ns.RepShort(src.rep[1], src.rep[2]) or ""
                local name = ns.RepName and ns.RepName(src.rep[1]) or ns.LocName(src.rep[1])
                line = line .. string.format(L["REP_NEEDED"], name, L["REP_" .. src.rep[2]] .. short)
            end
            lines[#lines + 1] = line
        end
    end
    if src.drops and src.world then
        -- dropped by many monsters: give two examples
        lines[#lines + 1] = string.format(L["WORLD_DROP_EX"], ns.DropText(src, 2, true))
    elseif src.drops then
        lines[#lines + 1] = string.format(L["DROPPED_BY"], ns.DropText(src, 2))
    end
    local quest = ns.QuestText(src)
    if quest then
        lines[#lines + 1] = string.format(L["FROM_QUEST"], quest)
    end
    if src.objects then
        local parts = {}
        for _, o in ipairs(src.objects) do
            if #parts < 2 then
                parts[#parts + 1] = WithDetails(o[1], { ZoneList(o[2], 1) })
            end
        end
        lines[#lines + 1] = string.format(L["IN_OBJECT"], table.concat(parts, L["OR"]))
    end
    if src.zoneDrop then
        local zones = ZoneList(src.zoneDrop, 2)
        if zones ~= "" then
            lines[#lines + 1] = string.format(L["DROPS_IN"], zones)
        end
    end
    if src.note then
        local text = L[src.note]
        if src.noteItems then
            -- the note names items (Herbalism Assistant 1.2.0): their names
            -- come from the game, in the player's language
            local names = {}
            for i, id in ipairs(src.noteItems) do
                names[i] = (ns.GetItemName and ns.GetItemName(id)) or ItemName(id) or L["LOADING"]
            end
            text = string.format(text, unpack(names))
        end
        lines[#lines + 1] = text
    end
    if src.world and #lines == 0 then
        lines[#lines + 1] = L["WORLD_DROP"]
    end
    if src.favor and vendors ~= "" then
        -- last, so a short list drops it first
        lines[#lines + 1] = Faction() == "Horde" and L["FAVOR_HOW_H"] or L["FAVOR_HOW_A"]
    end
    if #lines == 0 then
        return nil
    end
    while max and #lines > max do
        table.remove(lines)
    end
    return table.concat(lines, "\n")
end

----------------------------------------------------------------------
-- Which recipe item teaches a spell
----------------------------------------------------------------------

-- One index per profession (ns.SOURCES changes with ns.UseProfession).
local indexes = setmetatable({}, { __mode = "k" })
local bySpell, unmatched

local function BuildIndex()
    local index = indexes[ns.SOURCES]
    if index then
        bySpell, unmatched = index[1], index[2]
        return
    end
    bySpell, unmatched = {}, {}
    indexes[ns.SOURCES] = { bySpell, unmatched }
    for id, src in pairs(ns.SOURCES) do
        if src.spell then
            bySpell[src.spell] = id
        elseif src.vendors or src.drops or src.quests or src.objects or src.zoneDrop or src.world then
            unmatched[#unmatched + 1] = id
        end
    end
end

-- Returns the recipe item that teaches "spellID", or nil. When Wowhead did
-- not give the spell, the recipe is matched by name: "Pattern: Dark Leather
-- Boots" teaches the recipe that makes "Dark Leather Boots" (works in every
-- language once the names are loaded).
function ns.FindRecipeItem(spellID, productID)
    BuildIndex()
    if bySpell[spellID] then
        return bySpell[spellID]
    end
    local product = productID and ItemName(productID)
    if not product then
        return nil
    end
    local suffix = ": " .. product
    local suffix2 = " : " .. product
    for i, id in ipairs(unmatched) do
        local name = ItemName(id)
        if name and (name:sub(-#suffix) == suffix or name:sub(-#suffix2) == suffix2) then
            bySpell[spellID] = id
            table.remove(unmatched, i)
            return id
        end
    end
    return nil
end
