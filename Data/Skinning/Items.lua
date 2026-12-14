local _, PP = ...
local ns = PP.Profession("Skinning")
-- Copied without changes from SkinningAssistant 1.1.10 (Items.lua): do not edit here.

local N = ns.N

-- Where to get each Skinning item, from Wowhead's WoW Forever database
-- (29 November 2026). Same format as the other Aipickk profession addons
-- (see Sources.lua):
--   vendors : { name, { area IDs }, faction }
--   drops   : { name, { area IDs }, "level" }
--   quests  : { name, quest ID, area ID, level, faction (1 A, 2 H, 3 both) }
ns.SOURCES = ns.SOURCES or {}
local data = {
    -- Skinning Knife: trade and general goods suppliers, junior Skinning
    -- trainers and Leatherworking suppliers (98 vendors). Starting zones
    -- and capitals first.
    [7005] = { vendors = {
        { "Tharynn Bouden", { 12 }, "A" }, { "Golorn Frostbeard", { 1 }, "A" },
        { "Narret Shadowgrove", { 141 }, "A" }, { "Edna Mullby", { 1519 }, "A" },
        { "Tai'tasi", { 14 }, "H" }, { "Wunna Darkmane", { 215 }, "H" },
        { "Abigail Shiel", { 85 }, "H" }, { "Felika", { 1637 }, "H" },
        { N("Iallion Featherfall", "Iallion Pluie-de-Plumes"), { 16593 }, "AH" },
    } },
    -- Keen Skinning Knife (+3): Horde quest in the Barrens.
    [269716] = { quests = { { N("Unwelcome Guests", "Des invités indésirables"), 95508, 17, 18, 2 } } },
    -- Yeti Skinner (+2): Alliance quest in Hillsbrad Foothills.
    [287069] = { quests = { { N("Bartolo's Yeti Fur Cloak", "La cape en fourrure de yéti de Bartolo"), 565, 267, 34, 1 } } },
    -- Cartilage Shapers (+4): rare elite, 32% drop chance.
    [273054] = { drops = { { N("Lyn the Ignored", "Lyn l'Ignoré"), { 16544 }, "" } } },
    -- Pip's Skinner (+10): The Beast, Upper Blackrock Spire, 20%.
    [12709] = { drops = { { N("The Beast", "La Bête"), { 1583 }, "" } } },
    -- Formula: Enchant Gloves - Skinning (Enchanting 200).
    [11166] = { drops = {
        { N("Witherbark Headhunter", "Chasseur de têtes Witherbark"), { 45 }, "34-35" },
        { N("Witherbark Shadow Hunter", "Chasseur des ombres Witherbark"), { 45 }, "35-36" },
    }, dropCount = 6 },
    -- Formula: Enchant Gloves - Advanced Skinning (Enchanting 250).
    [249516] = { drops = { { N("Spitelash Myrmidon", "Myrmidon Fouette-bile"), { 16 }, "50-51" } } },
    -- Camp Chair (Skinning 20): taught by every Skinning trainer except the
    -- junior ones, and by the quest Camping 101: Skinning of each starting
    -- zone (Wowhead, 9 December 2026).
    [279979] = { note = "FROM_TRAINER" },
    -- Blueprint: Field Guide (Skinning 140), 5.9%.
    [273098] = { drops = { { N("Lady Anacondra", "Dame Anacondra"), { 718 }, "20" } } },
    -- Blueprint: Trapper's Workbench (Skinning 300).
    [273109] = { drops = {
        { N("Houndmaster Loksey", "Maître-chien Loksey"), { 796 }, "34" },
        { N("The Beast", "La Bête"), { 1583 }, "" },
    } },
}
for id, src in pairs(data) do
    ns.SOURCES[id] = src
end
