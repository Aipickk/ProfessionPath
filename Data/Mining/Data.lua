local _, PP = ...
local ns = PP.Profession("Mining")
-- Copied without changes from MiningAssistant 1.2.3 (Data.lua): do not edit here.

local FR = GetLocale() == "frFR"

-- English name, or the French one on a French client.
local function N(en, fr)
    return (FR and fr) or en
end
ns.N = N

-- Leveling route from 1 to 300 by mining. Steps 1 to 225 follow Wowhead's
-- Mining guide for WoW Forever (updated 8 December 2026); the zones from
-- 225 to 300 come from the number of veins on Wowhead's maps.
--   min, max : skill range of the step
--   zones    : area IDs where to mine, by faction (A, H) and for everyone (N)
--   label    : text key used before the zone list
--   ore      : main ore of the step (used for the step icon)
ns.STEPS = {
    { min = 1,   max = 65,  label = "ZONES_STARTER", ore = 2770,
      zones = { A = { 12, 1, 141 }, H = { 14, 215, 85 }, N = { 16593 } } },
    { min = 65,  max = 125, ore = 2775,
      zones = { A = { 44 }, H = { 17 }, N = { 331, 400 } } },
    { min = 125, max = 175, ore = 2772,
      zones = { N = { 45, 405, 33, 400 } } },
    { min = 175, max = 225, ore = 3858,
      zones = { N = { 16, 440, 47 } } },
    { min = 225, max = 275, ore = 7911,
      zones = { N = { 490, 1377, 46, 361 } } },
    { min = 275, max = 300, ore = 10620,
      zones = { N = { 1377, 618, 139, 616 } } },
}

-- Leveling by smelting at a forge, up to 185 (Wowhead's Mining guide).
-- Between 140 and 155 no smelting gives points: mine instead.
--   spell : smelting recipe, makes : bar made, count : how many to smelt
--   mats  : { item, quantity } for the whole step
ns.SMELT_STEPS = {
    { min = 1,   max = 65,  spell = 2657, makes = 2840, count = 130, mats = { { 2770, 130 } } },
    { min = 65,  max = 75,  spell = 3304, makes = 3576, count = 60,  mats = { { 2771, 60 } } },
    { min = 75,  max = 100, spell = 2659, makes = 2841, count = 60,  mats = { { 2840, 60 }, { 3576, 60 } } },
    { min = 100, max = 125, spell = 2658, makes = 2842, count = 70,  mats = { { 2775, 70 } } },
    { min = 125, max = 140, spell = 3307, makes = 3575, count = 35,  mats = { { 2772, 35 } } },
    { min = 155, max = 185, spell = 3308, makes = 3577, count = 60,  mats = { { 2776, 60 } } },
}

-- What each ore becomes at a forge: { ore, quantity, bar, smelting spell,
-- Mining skill needed, note key }.
ns.SMELTS = {
    { 2770, 1, 2840, 2657, 1 },              -- Copper
    { 2771, 1, 3576, 3304, 65 },             -- Tin
    { 2775, 1, 2842, 2658, 75 },             -- Silver
    { 2772, 1, 3575, 3307, 125 },            -- Iron
    { 2776, 1, 3577, 3308, 155 },            -- Gold
    { 3858, 1, 3860, 10097, 175 },           -- Mithril
    { 7911, 1, 6037, 10098, 230 },           -- Truesilver
    { 11370, 8, 11371, 14891, 230, "SMELT_BLACK_FORGE" }, -- Dark Iron
    { 10620, 1, 12359, 16153, 250 },         -- Thorium
    { 249426, 2, 249726, 1249637, 275, "SMELT_COAL" }, -- Azerothium (from Pitchblende)
    { 248815, 1, 251291, 1306126, 300, "SMELT_FOUNDRY" }, -- Heavy Thorium
}

-- Ranks, all taught by every Mining trainer except the junior ones
-- (Apprentice only).
ns.RANKS = {
    { key = "RANK_APPRENTICE", max = 75,  learnAt = 1,   spell = 2575 },
    { key = "RANK_JOURNEYMAN", max = 150, learnAt = 50,  spell = 2576 },
    { key = "RANK_EXPERT",     max = 225, learnAt = 125, spell = 3564 },
    { key = "RANK_ARTISAN",    max = 300, learnAt = 200, spell = 10248 },
}

-- Mining trainers: name, area ID, faction ("A", "H" or "AH"), true for the
-- junior trainers who only teach Apprentice.
ns.TRAINERS = {
    { "Gelman Stonehand", 1519, "A" },
    { "Geofram Bouldertoe", 1537, "A" },
    { "Yarr Hammerstone", 1, "A" },
    { "Dank Drizzlecut", 1, "A" },
    { "Brock Stoneseeker", 38, "A" },
    { "Kurdram Stonehammer", 148, "A" },
    { "Matt Johnson", 10, "A" },
    { "Makaru", 1637, "H" },
    { "Brek Stonehoof", 1638, "H" },
    { "Brom Killian", 1497, "H" },
    { "Krunn", 14, "H" },
    { "Johan Focht", 130, "H" },
    { N("Messana Crestwind", "Messana Vent-de-Crête"), 16593, "AH" },
    { N("Halavuul Cragwind", "Halavuul Combevent"), 16593, "AH" },
    { "Pikkle", 440, "AH" },
    { "Grungle", 16591, "AH" },
    { N("Kelsey Fargo", "Kelsey Fond"), 12, "A", true },
    { N("Sally Swiftwrench", "Sally Vivevrille"), 1, "A", true },
    { N("Fanorran Stilloak", "Fanorran Calmechêne"), 141, "A", true },
    { "Norzsh", 14, "H", true },
    { N("Vartha Rockmane", "Vartha Rochecrin"), 215, "H", true },
    { "Walter Mason", 85, "H", true },
}

-- Mining gear: kind, Mining bonus, character level needed, faction when
-- only one faction can get it.
--   tool    : the Mining Pick, needed in the bags to mine
--   gear    : gives a Mining bonus when equipped (slot: back or head)
--   enchant : formula of a gloves enchantment (Enchanting skill in "enchanting")
--   other   : useful item without a Mining bonus
--   camp    : camp object of Forever, or its blueprint (Mining skill in "min")
ns.MINE_ITEMS = {
    { item = 2901,   kind = "tool",    boost = 0, level = 1 },                       -- Mining Pick
    { item = 5444,   kind = "gear",    boost = 2, level = 17, slot = "back" },       -- Miner's Cape
    { item = 275028, kind = "gear",    boost = 4, level = 38, slot = "head", side = "A" }, -- Twilight Mine Light
    { item = 10542,  kind = "gear",    boost = 5, level = 1,  slot = "head", engineering = 205 }, -- Goblin Mining Helmet
    { item = 11150,  kind = "enchant", boost = 2, level = 1,  enchanting = 145 },   -- Formula: Enchant Gloves - Mining
    { item = 11203,  kind = "enchant", boost = 5, level = 1,  enchanting = 215 },   -- Formula: Enchant Gloves - Advanced Mining
    { item = 5199,   kind = "other",   level = 16, note = "NOTE_SMELTING_PANTS" },   -- Smelting Pants
    { item = 872,    kind = "other",   level = 18, note = "NOTE_ROCKSLICER" },       -- Rockslicer
    { item = 247840, kind = "other",   level = 1,  note = "NOTE_DUMMIES" },          -- Mining for Dummies
    { item = 279960, kind = "camp",    min = 20 },                                  -- Lodestone
    { item = 273097, kind = "camp",    min = 140 },                                 -- Blueprint: Rock Garden
    { item = 273122, kind = "camp",    min = 300 },                                 -- Blueprint: Molten Foundry
}

ns.MAX_SKILL = 300
ns.SKILL_LINE = 186
ns.PROFESSION_SPELL = 2575
ns.ENGINEERING_LINE, ns.ENGINEERING_SPELL = 202, 4036
