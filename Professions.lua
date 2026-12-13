local _, ns = ...

----------------------------------------------------------------------
-- Puts the 12 professions in order and gives each the same shape:
--   STEPS    : route from 1 to 300 (crafting steps or gathering zones)
--   RECIPES  : recipes with how to learn them (when the assistant has them)
--   SOURCES  : where to get recipe items and materials
--   TRAINERS, RANKS, PARTS, TOOLS, CAMP, L (texts of the assistant)
-- Nothing is added to the data: only lists already in the assistants are
-- reused (Cooking's dishes, Mining's smelting, the Leatherworking and
-- Engineering patterns and schematics).
----------------------------------------------------------------------

local function AddRecipe(list, seen, recipe)
    if recipe.spell and not seen[recipe.spell] then
        seen[recipe.spell] = true
        list[#list + 1] = recipe
    end
end

-- Leatherworking and Engineering have no recipe list: their route and
-- their patterns or schematics (with the recipe they teach) make one.
local function RecipesFromRouteAndPatterns(p)
    local list, seen = {}, {}
    for _, step in ipairs(p.STEPS or {}) do
        if step.spell then
            local item = step.pattern or step.recipeItem
            AddRecipe(list, seen, {
                spell = step.spell, product = step.product, skill = step.min,
                source = item and "item" or step.source, item = item,
            })
        end
    end
    local ids = {}
    for itemID, src in pairs(p.SOURCES or {}) do
        if src.spell then
            ids[#ids + 1] = itemID
        end
    end
    table.sort(ids)
    for _, itemID in ipairs(ids) do
        AddRecipe(list, seen, { spell = p.SOURCES[itemID].spell, source = "item", item = itemID })
    end
    return list
end

-- Mining: smelting { ore, quantity, bar, spell, skill, note }.
local function RecipesFromSmelting(p)
    local list = {}
    for _, s in ipairs(p.SMELTS or {}) do
        list[#list + 1] = { spell = s[4], product = s[3], skill = s[5], source = "smelt",
            mats = { { s[1], s[2] } }, note = s[6] }
    end
    return list
end

local function Normalize(p, meta)
    p.addon, p.kind, p.secondary = meta.addon, meta.kind, meta.secondary
    p.STEPS = p.STEPS or {}
    p.SOURCES = p.SOURCES or {}
    p.L = p.L or {}
    if p.DISH_SOURCES then
        for itemID, src in pairs(p.DISH_SOURCES) do
            if not p.SOURCES[itemID] then
                p.SOURCES[itemID] = src
            end
        end
    end
    if not p.RECIPES then
        if p.DISHES then
            p.RECIPES = p.DISHES
        elseif p.SMELTS then
            p.RECIPES = RecipesFromSmelting(p)
        elseif p.kind == "craft" then
            p.RECIPES = RecipesFromRouteAndPatterns(p)
        else
            p.RECIPES = {}
        end
    end
    p.craftRoute = p.STEPS[1] ~= nil and p.STEPS[1].spell ~= nil
end

function ns.InitProfessions()
    if #ns.PROFS > 0 then
        return
    end
    ns.NAMES_FR = {}
    ns.MOB_NAMES = {}
    for _, meta in ipairs(ns.PROF_ORDER) do
        local p = ns.PROF_BY_KEY[meta.key]
        if p then
            Normalize(p, meta)
            ns.PROFS[#ns.PROFS + 1] = p
            for en, fr in pairs(p.NAMES_FR or {}) do
                ns.NAMES_FR[en] = ns.NAMES_FR[en] or fr
            end
            for id, fr in pairs(p.MOB_NAMES or {}) do
                ns.MOB_NAMES[id] = fr
            end
        end
    end
    ns.PROF_BY_LINE = {}
    for _, p in ipairs(ns.PROFS) do
        ns.PROF_BY_LINE[p.SKILL_LINE] = p
    end
end

----------------------------------------------------------------------
-- The code taken from the assistants reads ns.STEPS, ns.SOURCES... of
-- one profession. UseProfession points them at the profession being
-- shown or computed; texts the window doesn't define come from that
-- profession's own texts (see Locales\enUS.lua).
----------------------------------------------------------------------

local FIELDS = { "STEPS", "RECIPES", "SOURCES", "TRAINERS", "RANKS", "PARTS", "TOOLS", "CAMP",
    "MAX_SKILL", "SKILL_LINE", "PROFESSION_SPELL", "SPECIAL_TRAINERS", "DOCTORS" }

function ns.UseProfession(p)
    ns.cur = p
    for _, field in ipairs(FIELDS) do
        ns[field] = p and p[field] or nil
    end
    ns.MAX_SKILL = ns.MAX_SKILL or 300
    return p
end

-- Profession name in the player's language: taken from the assistant's
-- own skill text ("Couture : %d / %d" -> "Couture"), else from the game.
function ns.ProfName(p)
    if not p.name then
        local skill = rawget(p.L, "SKILL")
        p.name = skill and skill:match("^(.-)%s*:") or nil
        if not p.name or p.name == "" then
            p.name = nil
            return ns.GetSpellName(p.PROFESSION_SPELL) or p.key
        end
    end
    return p.name
end

function ns.ProfIcon(p)
    return ns.GetSpellIcon(p.PROFESSION_SPELL)
end
