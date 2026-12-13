local _, ns = ...

----------------------------------------------------------------------
-- Profession Path gathers the data of the 12 Aipickk profession
-- assistants. Each assistant's data files are copied without changes in
-- Data\<Profession>\ and fill their own table here, so the 12 professions
-- never mix their routes, recipes, sources or texts.
----------------------------------------------------------------------

ns.PROFS = {}        -- profession tables in display order
ns.PROF_BY_KEY = {}

-- Display order and the assistant that already covers each profession.
ns.PROF_ORDER = {
    { key = "Alchemy",        addon = "AlchemyAssistant",        kind = "craft" },
    { key = "Blacksmithing",  addon = "BlacksmithingAssistant",  kind = "craft" },
    { key = "Enchanting",     addon = "EnchantingAssistant",     kind = "craft" },
    { key = "Engineering",    addon = "EngineeringAssistant",    kind = "craft" },
    { key = "Leatherworking", addon = "LeatherworkingAssistant", kind = "craft" },
    { key = "Tailoring",      addon = "TailoringAssistant",      kind = "craft" },
    { key = "Herbalism",      addon = "HerbalismAssistant",      kind = "gather" },
    { key = "Mining",         addon = "MiningAssistant",         kind = "gather" },
    { key = "Skinning",       addon = "SkinningAssistant",       kind = "gather" },
    { key = "Cooking",        addon = "CookingAssistant",        kind = "craft", secondary = true },
    { key = "FirstAid",       addon = "FirstAidAssistant",       kind = "craft", secondary = true },
    { key = "Fishing",        addon = "FishingAssistant",        kind = "gather", secondary = true },
}

-- Returns the table of a profession, created on first use. Data files
-- call it instead of using the addon's namespace.
function ns.Profession(key)
    local p = ns.PROF_BY_KEY[key]
    if not p then
        p = { key = key }
        ns.PROF_BY_KEY[key] = p
    end
    return p
end
