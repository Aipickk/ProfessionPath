local _, PP = ...
local ns = PP.Profession("Mining")
-- Copied without changes from MiningAssistant 1.2.3 (Items.lua): do not edit here.

local N = ns.N

-- Where to get each Mining item, from Wowhead's WoW Forever database
-- (30 November 2026). Same format as the other Aipickk profession addons
-- (see Sources.lua):
--   vendors : { name, { area IDs }, faction }
--   drops   : { name, { area IDs }, "level" }
--   quests  : { name, quest ID, area ID, level, faction (1 A, 2 H, 3 both) }
ns.SOURCES = ns.SOURCES or {}
local data = {
    -- Mining Pick: Mining suppliers and trade goods vendors (about 140
    -- vendors). Capitals and starting zones first.
    [2901] = { vendors = {
        { "Brooke Stonebraid", { 1519 }, "A" }, { "Golnir Bouldertoe", { 1537 }, "A" },
        { "Tharynn Bouden", { 12 }, "A" }, { "Golorn Frostbeard", { 1 }, "A" },
        { "Narret Shadowgrove", { 141 }, "A" },
        { "Gorina", { 1637 }, "H" }, { "Kurm Stonehoof", { 1638 }, "H" },
        { "Sarah Killian", { 1497 }, "H" }, { "Tai'tasi", { 14 }, "H" },
        { "Wunna Darkmane", { 215 }, "H" }, { "Abigail Shiel", { 85 }, "H" },
        { N("Iallion Featherfall", "Iallion Pluie-de-Plumes"), { 16593 }, "AH" },
    } },
    -- Miner's Cape (+2): Miner Johnson, The Deadmines, 50%.
    [5444] = { drops = { { N("Miner Johnson", "Mineur Johnson"), { 1581 }, "19" } } },
    -- Twilight Mine Light (+4): Alliance quest in Riverglades.
    [275028] = { quests = { { N("A Miner Problem", "Un problème mineur"), 96015, 16591, 43, 1 } } },
    -- Goblin Mining Helmet (+5): made by Goblin engineers.
    [10542] = { note = "MADE_BY_GOBLIN" },
    -- Formula: Enchant Gloves - Mining (Enchanting 145).
    [11150] = { drops = {
        { N("Dark Iron Dwarf", "Nain Sombrefer"), { 11 }, "27-28" },
        { N("Dark Iron Saboteur", "Saboteur Sombrefer"), { 11, 45 }, "28-29" },
    }, dropCount = 6 },
    -- Formula: Enchant Gloves - Advanced Mining (Enchanting 215).
    [11203] = { drops = { { N("Venture Co. Strip Miner", "Carrier de la KapitalRisk"), { 33 }, "40-41" } } },
    -- Smelting Pants: Gilnid, The Deadmines.
    [5199] = { drops = { { "Gilnid", { 1581 }, "20" } } },
    -- Rockslicer: Rhahk'Zor, The Deadmines.
    [872] = { drops = { { "Rhahk'Zor", { 1581 }, "19" } } },
    -- Mining for Dummies: reward of an early quest in each starting zone.
    [247840] = { note = "FROM_STARTING_QUEST" },
    -- Lodestone (Mining 20): taught by every Mining trainer except the
    -- junior ones, and by the quest Camping 101: Mining of each starting
    -- zone (Wowhead, 9 December 2026).
    [279960] = { note = "FROM_TRAINER" },
    -- Blueprint: Rock Garden (Mining 140), 6.5%.
    [273097] = { drops = { { N("Relic Guardian", "Gardien des reliques"), { 16732 }, "" } } },
    -- Blueprint: Molten Foundry (Mining 300).
    [273122] = { drops = { { N("Ambassador Flamelash", "Ambassadeur Cinglefouet"), { 1584 }, "57" } } },
}
for id, src in pairs(data) do
    ns.SOURCES[id] = src
end
