local _, PP = ...
local ns = PP.Profession("Leatherworking")
-- Copied without changes from LeatherworkingAssistant 1.7.2 (Data.lua): do not edit here.

-- Leveling route from 1 to 300, taken from Wowhead's WoW Forever
-- Leatherworking leveling guide (updated 23 November 2026).
--
-- Every step uses game IDs, never names, so the client shows each recipe
-- and material in the player's own language.
--   min, max : skill range covered by the step
--   spell    : recipe spell ID (its name and icon come from the client)
--   product  : item the recipe makes, when later steps use it again
--   crafts   : number of crafts the guide plans for the whole step
--   mats     : { itemID, total quantity for the whole step }
--   source   : "known", "trainer" or "vendor"
--   pattern  : pattern item ID, for vendor recipes
--   npcs     : vendors that sell the pattern
ns.STEPS = {
    { min = 1,   max = 30,  spell = 2881,  product = 2318, crafts = 32, source = "known",
      mats = { { 2934, 96 } } },                                   -- Light Leather
    { min = 30,  max = 45,  spell = 2152,  product = 2304, crafts = 20, source = "known",
      mats = { { 2318, 20 } } },                                   -- Light Armor Kit
    { min = 45,  max = 55,  spell = 3816,  product = 4231, crafts = 10, source = "trainer",
      mats = { { 783, 10 }, { 4289, 10 } } },                      -- Cured Light Hide
    { min = 55,  max = 85,  spell = 3756,  product = 4239, crafts = 35, source = "trainer",
      mats = { { 2318, 105 }, { 2320, 70 } } },                    -- Embossed Leather Gloves
    { min = 85,  max = 100, spell = 3763,  product = 4246, crafts = 20, source = "trainer",
      mats = { { 2318, 120 }, { 2320, 40 } } },                    -- Fine Leather Belt
    { min = 100, max = 115, spell = 7135,  product = 5961, crafts = 15, source = "trainer",
      mats = { { 2319, 180 }, { 4340, 15 }, { 2321, 15 } } },      -- Dark Leather Pants
    { min = 115, max = 118, spell = 2167,  product = 2315, crafts = 7,  source = "trainer",
      mats = { { 2319, 28 }, { 2321, 14 }, { 4340, 7 } } },        -- Gray Leather Boots
    { min = 118, max = 125, spell = 3766,  product = 4249, crafts = 7,  source = "trainer",
      mats = { { 4246, 7 }, { 4233, 7 }, { 2321, 14 }, { 4340, 7 } } }, -- Dark Leather Belt
    { min = 125, max = 135, spell = 3818,  product = 4236, crafts = 10, source = "trainer",
      mats = { { 4235, 10 }, { 4289, 30 } } },                     -- Cured Heavy Hide
    { min = 135, max = 143, spell = 3766,  product = 4249, crafts = 18, source = "trainer",
      mats = { { 4246, 18 }, { 4233, 18 }, { 2321, 36 }, { 4340, 18 } } }, -- Dark Leather Belt
    { min = 143, max = 145, spell = 3818,  product = 4236, crafts = 12, source = "trainer",
      mats = { { 4235, 12 }, { 4289, 36 } } },                     -- Cured Heavy Hide
    { min = 145, max = 155, spell = 3770,  product = 4253, crafts = 25, source = "trainer",
      mats = { { 2319, 100 }, { 4233, 50 }, { 3389, 50 }, { 3182, 50 }, { 2321, 50 } } }, -- Toughened Leather Gloves
    { min = 155, max = 160, spell = 7151,  product = 5964, crafts = 5,  source = "trainer",
      mats = { { 4234, 40 }, { 4236, 5 }, { 2321, 10 } } },        -- Barbaric Shoulders
    { min = 160, max = 180, spell = 3778,  product = 4262, crafts = 20, source = "vendor",
      pattern = 14635, npcs = { "Rikqiz" },
      mats = { { 4236, 80 }, { 5500, 40 }, { 1529, 40 }, { 3864, 20 }, { 2321, 20 } } }, -- Gem-studded Leather Belt
    { min = 180, max = 185, spell = 7151,  product = 5964, crafts = 12, source = "trainer",
      mats = { { 4234, 96 }, { 4236, 12 }, { 2321, 24 } } },       -- Barbaric Shoulders
    { min = 185, max = 190, spell = 3778,  product = 4262, crafts = 7,  source = "vendor",
      pattern = 14635, npcs = { "Rikqiz" },
      mats = { { 4236, 28 }, { 5500, 14 }, { 1529, 14 }, { 3864, 7 }, { 2321, 7 } } }, -- Gem-studded Leather Belt
    { min = 190, max = 200, spell = 7156,  product = 5966, crafts = 20, source = "trainer",
      mats = { { 4234, 80 }, { 4236, 20 }, { 4291, 20 } } },       -- Guardian Gloves
    { min = 200, max = 210, spell = 10487, product = 8173, crafts = 20, source = "trainer",
      mats = { { 4304, 100 }, { 4291, 20 } } },                    -- Thick Armor Kit
    { min = 210, max = 225, spell = 10548, product = 8193, crafts = 15, source = "trainer",
      mats = { { 4304, 210 }, { 4291, 60 } } },                    -- Nightscape Pants
    { min = 225, max = 230, spell = 19058, product = 15564, crafts = 5,  source = "trainer",
      mats = { { 8170, 25 } } },                                   -- Rugged Armor Kit
    { min = 230, max = 240, spell = 10548, product = 8193, crafts = 20, source = "trainer",
      mats = { { 4304, 280 }, { 4291, 80 } } },                    -- Nightscape Pants
    { min = 240, max = 255, spell = 19049, product = 15083, crafts = 15, source = "vendor",
      pattern = 15725, npcs = { "Werg Thickblade", "Leonard Porter" },
      mats = { { 8170, 120 }, { 2325, 15 }, { 14341, 15 } } },     -- Wicked Leather Gauntlets
    { min = 255, max = 260, spell = 19048, product = 15077, crafts = 6,  source = "vendor",
      pattern = 15724, npcs = { "Zannok Hidepiercer" },
      mats = { { 8170, 24 }, { 15408, 24 }, { 14341, 6 } } },      -- Heavy Scorpid Bracers
    { min = 260, max = 270, spell = 19049, product = 15083, crafts = 20, source = "vendor",
      pattern = 15725, npcs = { "Werg Thickblade", "Leonard Porter" },
      mats = { { 8170, 160 }, { 2325, 20 }, { 14341, 20 } } },     -- Wicked Leather Gauntlets
    { min = 270, max = 300, spell = 19088, product = 15080, crafts = 33, source = "vendor",
      pattern = 15762, npcs = { "Zannok Hidepiercer" },
      mats = { { 8170, 264 }, { 15408, 396 }, { 15407, 33 }, { 14341, 33 } } }, -- Heavy Scorpid Helm
}

-- Items the route makes and uses again later. The shopping list counts
-- what the route makes. When more are needed than the route makes:
-- "craft" parts tell you to make the rest (and add their materials),
-- "buy" parts are simply left on the list to buy or farm.
ns.PARTS = {
    { item = 4236, mats = { { 4235, 1 }, { 4289, 3 } } }, -- Cured Heavy Hide
    { item = 4246, mats = { { 2318, 6 }, { 2320, 2 } } }, -- Fine Leather Belt
    { item = 2318, buy = true },                           -- Light Leather
}

-- Profession ranks: highest skill each rank allows, the skill at which the
-- next rank can be trained, and the character level it needs.
ns.RANKS = {
    { key = "RANK_APPRENTICE", max = 75,  learnAt = 1,   level = 5 },
    { key = "RANK_JOURNEYMAN", max = 150, learnAt = 50,  level = 10 },
    { key = "RANK_EXPERT",     max = 225, learnAt = 125, level = 20 },
    { key = "RANK_ARTISAN",    max = 300, learnAt = 200, level = 35 },
}

ns.MAX_SKILL = 300
ns.LEATHERWORKING_SKILL_LINE = 165
ns.LEATHERWORKING_SPELL = 2108
ns.SKILL_LINE = ns.LEATHERWORKING_SKILL_LINE
ns.PROFESSION_SPELL = ns.LEATHERWORKING_SPELL
