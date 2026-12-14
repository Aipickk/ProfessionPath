local _, PP = ...
local ns = PP.Profession("Herbalism")
-- Copied without changes from HerbalismAssistant 1.2.0 (Items.lua): do not edit here.

-- Where to get each Herbalism item, from Wowhead's WoW Forever database
-- (1 December 2026; Lotus Claw and Death Lotus: 15 December 2026). Same format as the other Aipickk profession addons
-- (see Sources.lua):
--   vendors : { name, { area IDs }, faction }
--   drops   : { name, { area IDs }, "level" }
--   quests  : { name, quest ID, area ID, level, faction (1 A, 2 H, 3 both) }
--   note    : text key shown instead of a source
ns.SOURCES = ns.SOURCES or {}
local data = {
    -- Apothecary Gloves (+2): Horde quests of The Barrens.
    [10919] = { quests = {
        { "Serpentbloom", 962, 17, 18, 2 },
        { "Dig Rat Stew", 862, 17, 23, 2 },
    } },
    -- Herbalist's Gloves (+5): made by leatherworkers (Leatherworking 110).
    [7349] = { note = "MADE_BY_LEATHERWORKERS" },
    -- Bog Pickers (+5): Mirelow, rare in the Wetlands (17%).
    [282655] = { drops = { { "Mirelow", { 11 }, "25" } } },
    -- Formula: Enchant Gloves - Herbalism (Enchanting 145).
    [11151] = { drops = {
        { "Withered Ancient", { 331 }, "26-27" },
        { "Crazed Ancient", { 331 }, "27-28" },
        { "Charred Ancient", { 406 }, "25-26" },
        { "Blackened Ancient", { 406 }, "27-28" },
    }, dropCount = 5 },
    -- Formula: Enchant Gloves - Advanced Herbalism (Enchanting 225).
    [11205] = { drops = {
        { "Tangled Horror", { 8 }, "40-41" },
        { "Swampwalker", { 8 }, "38-39" },
        { "Swampwalker Elder", { 8 }, "39-40" },
        { "Mire Lord", { 8 }, "42" },
    }, dropCount = 5 },
    -- Formula: Enchant Gloves - Lotus Claw (Enchanting 295).
    -- Needs Honored with Barkskin Burrow, costs 10 Deadwood Tribal Beads
    -- (item 263439). Wowhead, 15 December 2026.
    [274424] = { vendors = { { "Dala Fairmaw", { 616 }, "AH" } },
        note = "LOTUS_CLAW_COST", noteItems = { 263439 } },
    -- Death Lotus: no node of its own. Gathered from Demonsage (6.8%) and
    -- Marefoil (6.3%) in Mount Hyjal; Mister Graphed (Agent of the Black
    -- Market, Riverglades 78.2 51.8) sells it for 47 g 50 s; also in the
    -- Undermine Satchel (271994) and the Damaged Undermine Supply Crate
    -- (293714). Wowhead, 15 December 2026.
    [248822] = { vendors = { { "Mister Graphed", { 16591 }, "AH" } },
        note = "DEATH_LOTUS_SOURCE", noteItems = { 271994, 293714 } },
    -- Goldthorn Tea (+15): Cooking 215; Wowhead does not give the source of
    -- the recipe yet.
    [10841] = { note = "TEA_SOURCE" },
    -- Wild Harvest: reward of an early quest in each starting zone.
    [247841] = { note = "FROM_STARTING_QUEST" },
    -- Incense Candle (Herbalism 20): taught by Herbalism trainers.
    [279962] = { note = "FROM_TRAINER" },
    -- Blueprint: Greenhouse (Herbalism 140).
    [273106] = { drops = { { "Shadetooth", { 16732 }, "" } } },
    -- Blueprint: Seed Hybridizer (Herbalism 300).
    [273120] = { drops = { { "Tendris Warpwood", { 2557 }, "" } } },
}
for id, src in pairs(data) do
    ns.SOURCES[id] = src
end
