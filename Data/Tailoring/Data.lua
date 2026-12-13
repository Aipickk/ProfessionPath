local _, PP = ...
local ns = PP.Profession("Tailoring")
-- Copied without changes from TailoringAssistant 1.2.3 (Data.lua): do not edit here.

-- Leveling route from 1 to 300, taken from Wowhead's WoW Forever Tailoring
-- leveling guide (updated 4 November 2026). Every step uses game IDs, never
-- names, so the client shows each recipe and material in the player's own
-- language.
--   min, max   : skill range covered by the step
--   spell      : recipe spell ID (its name comes from the client)
--   product    : item the recipe makes (its icon is shown for the step)
--   crafts     : number of crafts the guide plans for the whole step
--   mats       : { itemID, total quantity for the whole step }
--   source     : "known", "trainer" or "vendor"
--   recipeItem : recipe item to buy (see ns.SOURCES)
-- A recipe the character already knows is always shown as known.
ns.STEPS = {
    { min = 1, max = 43, spell = 2963, product = 2996, crafts = 54, source = "known",
      mats = { { 2589, 108 } } }, -- Bolt of Linen Cloth
    { min = 43, max = 45, spell = 2385, product = 2568, crafts = 2, source = "trainer",
      mats = { { 2996, 2 }, { 2320, 2 } } }, -- Brown Linen Vest
    { min = 45, max = 70, spell = 8776, product = 7026, crafts = 33, source = "trainer",
      mats = { { 2996, 33 }, { 2320, 33 } } }, -- Linen Belt
    { min = 70, max = 75, spell = 2397, product = 2580, crafts = 7, source = "trainer",
      mats = { { 2996, 14 }, { 2320, 21 } } }, -- Reinforced Linen Cape
    { min = 75, max = 81, spell = 2964, product = 2997, crafts = 12, source = "trainer",
      mats = { { 2592, 36 } } }, -- Bolt of Woolen Cloth
    { min = 81, max = 100, spell = 2402, product = 2584, crafts = 27, source = "trainer",
      mats = { { 2997, 27 }, { 2321, 27 } } }, -- Woolen Cape
    { min = 100, max = 110, spell = 3839, product = 4305, crafts = 10, source = "trainer",
      mats = { { 4306, 40 } } }, -- Bolt of Silk Cloth
    { min = 110, max = 125, spell = 3848, product = 4314, crafts = 19, source = "trainer",
      mats = { { 2997, 57 }, { 2321, 38 } } }, -- Double-stitched Woolen Shoulders
    { min = 125, max = 132, spell = 8760, product = 7048, crafts = 7, source = "trainer",
      mats = { { 4305, 14 }, { 6260, 14 }, { 2321, 7 } } }, -- Azure Silk Hood
    { min = 132, max = 139, spell = 6690, product = 5766, crafts = 8, source = "trainer",
      mats = { { 4305, 16 }, { 2321, 16 }, { 3182, 16 } } }, -- Lesser Wizard's Robe
    { min = 139, max = 140, spell = 3871, product = 4334, crafts = 1, source = "trainer",
      mats = { { 4305, 3 }, { 2324, 2 }, { 2321, 1 } } }, -- Formal White Shirt
    { min = 140, max = 149, spell = 3865, product = 4339, crafts = 11, source = "trainer",
      mats = { { 4338, 55 } } }, -- Bolt of Mageweave
    { min = 149, max = 160, spell = 8764, product = 7051, crafts = 11, source = "trainer",
      mats = { { 4305, 33 }, { 7067, 11 }, { 2321, 22 } } }, -- Earthen Vest
    { min = 160, max = 170, spell = 8770, product = 7054, crafts = 10, source = "trainer",
      mats = { { 4339, 20 }, { 7067, 20 }, { 7070, 20 }, { 7068, 20 }, { 7069, 20 }, { 4291, 20 } } }, -- Robe of Power
    { min = 170, max = 180, spell = 12048, product = 9998, crafts = 10, source = "trainer",
      mats = { { 4339, 20 }, { 4291, 30 } } }, -- Black Mageweave Vest
    { min = 180, max = 190, spell = 12061, product = 10056, crafts = 11, source = "trainer",
      mats = { { 4339, 11 }, { 6261, 11 }, { 8343, 11 } } }, -- Orange Mageweave Shirt
    { min = 190, max = 205, spell = 12053, product = 10003, crafts = 17, source = "trainer",
      mats = { { 4339, 34 }, { 8343, 34 } } }, -- Black Mageweave Gloves
    { min = 205, max = 214, spell = 18401, product = 14048, crafts = 11, source = "trainer",
      mats = { { 14047, 55 } } }, -- Bolt of Runecloth
    { min = 214, max = 234, spell = 18402, product = 13856, crafts = 21, source = "trainer",
      mats = { { 14048, 63 }, { 14341, 21 } } }, -- Runecloth Belt
    { min = 234, max = 250, spell = 18409, product = 13860, crafts = 18, source = "vendor", recipeItem = 14472,
      mats = { { 14048, 72 }, { 14227, 18 }, { 14341, 18 } } }, -- Runecloth Cloak
    { min = 250, max = 260, spell = 18423, product = 13864, crafts = 12, source = "vendor", recipeItem = 14488,
      mats = { { 14048, 48 }, { 14227, 24 }, { 8170, 48 }, { 14341, 12 } } }, -- Runecloth Boots
    { min = 260, max = 280, spell = 1257487, product = 254123, crafts = 25, source = "vendor", recipeItem = 254124,
      mats = { { 14048, 125 }, { 14227, 25 }, { 14341, 25 } } }, -- Runecloth Cuffs
    { min = 280, max = 285, spell = 23662, product = 19047, crafts = 8, source = "vendor", recipeItem = 19215,
      mats = { { 14048, 64 }, { 7076, 24 }, { 12803, 24 }, { 14227, 16 } } }, -- Wisdom of the Timbermaw
    { min = 285, max = 292, spell = 1297120, product = 275604, crafts = 7, source = "vendor", recipeItem = 275580,
      mats = { { 14048, 28 }, { 14343, 7 }, { 7082, 21 }, { 14341, 42 } } }, -- Venomspew Gloves
    { min = 292, max = 299, spell = 1297121, product = 275605, crafts = 9, source = "vendor", recipeItem = 275581,
      mats = { { 14048, 54 }, { 14343, 9 }, { 7082, 27 }, { 14341, 54 } } }, -- Venomspew Cord
    { min = 299, max = 300, spell = 1297122, product = 275606, crafts = 4, source = "vendor", recipeItem = 275582,
      mats = { { 14048, 20 }, { 14343, 4 }, { 7082, 12 }, { 14341, 24 } } }, -- Venomspew Footpads
}

-- Bolts the route uses more of than it makes: the shopping list adds the
-- extra bolts to make and counts their cloth.
ns.PARTS = {
    { item = 2996, mats = { { 2589, 2 } } }, -- Bolt of Linen Cloth
    { item = 2997, mats = { { 2592, 3 } } }, -- Bolt of Woolen Cloth
    { item = 4305, mats = { { 4306, 4 } } }, -- Bolt of Silk Cloth
    { item = 4339, mats = { { 4338, 5 } } }, -- Bolt of Mageweave
    { item = 14048, mats = { { 14047, 5 } } }, -- Bolt of Runecloth
}

-- Every Tailoring recipe of WoW Forever (Wowhead, 1 December 2026), in skill
-- order. "skill" is the skill needed to learn it (the pattern's
-- requirement when it is learned from a pattern).
--   source : "known" (from the start), "trainer", "item" (see ns.SOURCES) or
--            "quest" (quests: learned when the quest is done)
--   mats   : { itemID, quantity per craft }
--   makes  : items made by one craft, when more than one
ns.RECIPES = {
    { spell = 2393, product = 2576, skill = 1, source = "trainer", mats = { { 2996, 1 }, { 2320, 1 }, { 2324, 1 } } }, -- White Linen Shirt
    { spell = 3755, product = 4238, skill = 5, source = "trainer", mats = { { 2996, 3 }, { 2320, 3 } } }, -- Linen Bag
    { spell = 1257013, product = 253664, skill = 5, source = "item", item = 253665, mats = { { 2996, 6 }, { 2320, 6 } } }, -- Linen Reagent Bag
    { spell = 2385, product = 2568, skill = 10, source = "trainer", mats = { { 2996, 1 }, { 2320, 1 } } }, -- Brown Linen Vest
    { spell = 8776, product = 7026, skill = 15, source = "trainer", mats = { { 2996, 1 }, { 2320, 1 } } }, -- Linen Belt
    { spell = 1229504, product = 279972, skill = 20, source = "trainer", mats = { { 2996, 1 }, { 2320, 1 } }, side = "H" }, -- Faction Banner
    { spell = 1263425, product = 279973, skill = 20, source = "trainer", mats = { { 2996, 1 }, { 2320, 1 } }, side = "A" }, -- Faction Banner
    { spell = 12045, product = 10046, skill = 20, source = "trainer", mats = { { 2996, 2 }, { 2318, 1 }, { 2320, 1 } } }, -- Simple Linen Boots
    { spell = 2394, product = 2577, skill = 25, source = "trainer", mats = { { 2996, 2 }, { 2320, 1 }, { 6260, 1 } } }, -- Blue Linen Shirt
    { spell = 2963, product = 2996, skill = 25, source = "known", mats = { { 2589, 2 } } }, -- Bolt of Linen Cloth
    { spell = 3914, product = 4343, skill = 25, source = "trainer", mats = { { 2996, 2 }, { 2320, 1 } } }, -- Brown Linen Pants
    { spell = 7623, product = 6238, skill = 25, source = "trainer", mats = { { 2996, 3 }, { 2320, 1 } } }, -- Brown Linen Robe
    { spell = 3840, product = 4307, skill = 25, source = "trainer", mats = { { 2996, 2 }, { 2320, 1 } } }, -- Heavy Linen Gloves
    { spell = 2389, product = 2572, skill = 25, source = "item", item = 2598, mats = { { 2996, 3 }, { 2320, 2 }, { 2604, 2 } } }, -- Red Linen Robe
    { spell = 2392, product = 2575, skill = 25, source = "trainer", mats = { { 2996, 2 }, { 2320, 1 }, { 2604, 1 } } }, -- Red Linen Shirt
    { spell = 8465, product = 6786, skill = 25, source = "trainer", mats = { { 2996, 2 }, { 2320, 1 }, { 6260, 1 }, { 2324, 1 } } }, -- Simple Dress
    { spell = 7624, product = 6241, skill = 25, source = "trainer", mats = { { 2996, 3 }, { 2320, 1 }, { 2324, 1 } } }, -- White Linen Robe
    { spell = 7630, product = 6240, skill = 35, source = "item", item = 6270, mats = { { 2996, 3 }, { 2320, 1 }, { 6260, 1 } } }, -- Blue Linen Vest
    { spell = 3915, product = 4344, skill = 35, source = "known", mats = { { 2996, 1 }, { 2320, 1 } } }, -- Brown Linen Shirt
    { spell = 3841, product = 4308, skill = 35, source = "trainer", mats = { { 2996, 3 }, { 2320, 2 }, { 2605, 1 } } }, -- Green Linen Bracers
    { spell = 2387, product = 2570, skill = 35, source = "known", mats = { { 2996, 1 }, { 2320, 1 } } }, -- Linen Cloak
    { spell = 1257368, product = 253885, skill = 35, source = "trainer", mats = { { 2996, 8 }, { 2321, 2 }, { 2455, 2 } } }, -- Novice Arcanist's Sash
    { spell = 1257369, product = 253887, skill = 35, source = "trainer", mats = { { 2996, 12 }, { 2321, 2 }, { 118, 2 } } }, -- Novice Ardent's Sash
    { spell = 7629, product = 6239, skill = 35, source = "item", item = 6271, mats = { { 2996, 3 }, { 2320, 1 }, { 2604, 1 } } }, -- Red Linen Vest
    { spell = 2397, product = 2580, skill = 35, source = "trainer", mats = { { 2996, 2 }, { 2320, 3 } } }, -- Reinforced Linen Cape
    { spell = 2395, product = 2578, skill = 40, source = "trainer", mats = { { 2996, 4 }, { 2318, 1 }, { 2321, 1 } } }, -- Barbaric Linen Vest
    { spell = 2396, product = 2579, skill = 40, source = "trainer", mats = { { 2996, 3 }, { 2321, 1 }, { 2605, 1 } } }, -- Green Linen Shirt
    { spell = 2386, product = 2569, skill = 40, source = "trainer", mats = { { 2996, 3 }, { 2320, 1 }, { 2318, 1 } } }, -- Linen Boots
    { spell = 12044, product = 10045, skill = 40, source = "known", mats = { { 2996, 1 }, { 2320, 1 } } }, -- Simple Linen Pants
    { spell = 7633, product = 6242, skill = 45, source = "item", item = 6272, mats = { { 2996, 4 }, { 2320, 2 }, { 6260, 2 } } }, -- Blue Linen Robe
    { spell = 3842, product = 4309, skill = 45, source = "trainer", mats = { { 2996, 4 }, { 2321, 2 } } }, -- Handstitched Linen Britches
    { spell = 1301466, product = 277037, skill = 50, source = "item", item = 276973, mats = { { 2996, 3 }, { 2320, 3 } } }, -- Azure Stormsewn Cord
    { spell = 1301464, product = 277035, skill = 50, source = "item", item = 276971, mats = { { 2996, 3 }, { 2320, 3 } } }, -- Azure Stormsewn Cuffs
    { spell = 1301442, product = 277013, skill = 50, source = "item", item = 276949, mats = { { 2996, 3 }, { 2320, 3 } } }, -- Cloudy Stormsewn Cord
    { spell = 1301440, product = 277011, skill = 50, source = "item", item = 276947, mats = { { 2996, 3 }, { 2320, 3 } } }, -- Cloudy Stormsewn Cuffs
    { spell = 6686, product = 5762, skill = 50, source = "item", item = 5771, mats = { { 2996, 4 }, { 2321, 1 }, { 2604, 1 } } }, -- Red Linen Bag
    { spell = 12046, product = 10047, skill = 50, source = "trainer", mats = { { 2996, 4 }, { 2321, 1 } } }, -- Simple Kilt
    { spell = 3757, product = 4240, skill = 50, source = "trainer", mats = { { 2997, 3 }, { 2321, 1 } } }, -- Woolen Bag
    { spell = 1301465, product = 277036, skill = 55, source = "item", item = 276972, mats = { { 2996, 4 }, { 2320, 4 } } }, -- Azure Stormsewn Handwraps
    { spell = 1301469, product = 277039, skill = 55, source = "item", item = 276975, mats = { { 2996, 4 }, { 2320, 3 } } }, -- Azure Stormsewn Shoes
    { spell = 2964, product = 2997, skill = 55, source = "trainer", mats = { { 2592, 3 } } }, -- Bolt of Woolen Cloth
    { spell = 1301441, product = 277012, skill = 55, source = "item", item = 276948, mats = { { 2996, 4 }, { 2320, 4 } } }, -- Cloudy Stormsewn Handwraps
    { spell = 1301444, product = 277015, skill = 55, source = "item", item = 276951, mats = { { 2996, 4 }, { 2320, 3 } } }, -- Cloudy Stormsewn Shoes
    { spell = 3845, product = 4312, skill = 55, source = "trainer", mats = { { 2996, 5 }, { 2318, 2 }, { 2321, 1 } } }, -- Soft-soled Linen Boots
    { spell = 2402, product = 2584, skill = 55, source = "trainer", mats = { { 2997, 1 }, { 2321, 1 } } }, -- Woolen Cape
    { spell = 1301468, product = 277038, skill = 60, source = "item", item = 276974, mats = { { 2996, 5 }, { 2320, 2 } } }, -- Azure Stormsewn Leggings
    { spell = 1301463, product = 277034, skill = 60, source = "item", item = 276970, mats = { { 2996, 5 }, { 2320, 2 } } }, -- Azure Stormsewn Vest
    { spell = 1301443, product = 277014, skill = 60, source = "item", item = 276950, mats = { { 2996, 5 }, { 2320, 2 } } }, -- Cloudy Stormsewn Leggings
    { spell = 1301439, product = 277010, skill = 60, source = "item", item = 276946, mats = { { 2996, 5 }, { 2320, 2 } } }, -- Cloudy Stormsewn Vest
    { spell = 1257372, product = 253893, skill = 60, source = "item", item = 253894, mats = { { 2997, 8 }, { 2321, 2 }, { 249409, 2 }, { 6371, 1 } } }, -- Flame Boots
    { spell = 2399, product = 2582, skill = 60, source = "trainer", mats = { { 2997, 2 }, { 2321, 2 }, { 2605, 1 } } }, -- Green Woolen Vest
    { spell = 3843, product = 4310, skill = 60, source = "trainer", mats = { { 2997, 3 }, { 2321, 1 } } }, -- Heavy Woolen Gloves
    { spell = 1257374, product = 253897, skill = 60, source = "item", item = 253898, mats = { { 2997, 8 }, { 2321, 2 }, { 249409, 2 }, { 5498, 1 } } }, -- Pearly Boots
    { spell = 1257370, product = 253889, skill = 60, source = "item", item = 253890, mats = { { 2997, 8 }, { 2321, 2 }, { 249409, 2 }, { 249427, 1 } } }, -- Pristine Boots
    { spell = 1257373, product = 253895, skill = 60, source = "item", item = 253896, mats = { { 2997, 8 }, { 2321, 2 }, { 249409, 2 }, { 1210, 1 } } }, -- Shadow Boots
    { spell = 1257375, product = 253899, skill = 60, source = "item", item = 253900, mats = { { 2997, 8 }, { 2321, 2 }, { 249409, 2 }, { 249391, 1 } } }, -- Shining Boots
    { spell = 1257371, product = 253891, skill = 60, source = "item", item = 253892, mats = { { 2997, 8 }, { 2321, 2 }, { 249409, 2 }, { 3182, 1 } } }, -- Silky Boots
    { spell = 12047, product = 10048, skill = 70, source = "item", item = 10316, mats = { { 2997, 5 }, { 2604, 3 }, { 2321, 1 } } }, -- Colorful Kilt
    { spell = 6521, product = 5542, skill = 70, source = "trainer", mats = { { 2997, 3 }, { 2321, 2 }, { 5498, 1 } } }, -- Pearl-clasped Cloak
    { spell = 2401, product = 2583, skill = 70, source = "trainer", mats = { { 2997, 4 }, { 2321, 2 }, { 2318, 2 } } }, -- Woolen Boots
    { spell = 1257017, product = 253667, skill = 70, source = "item", item = 253668, mats = { { 2997, 3 }, { 2321, 1 }, { 249409, 1 } } }, -- Woolen Reagent Bag
    { spell = 7639, product = 6263, skill = 75, source = "item", item = 6274, mats = { { 2997, 4 }, { 2321, 2 }, { 6260, 2 } } }, -- Blue Overalls
    { spell = 1257378, product = 253905, skill = 75, source = "item", item = 253906, mats = { { 2997, 8 }, { 2321, 4 }, { 249409, 2 }, { 6371, 2 } } }, -- Filigreed Flame Gown
    { spell = 1257380, product = 253909, skill = 75, source = "item", item = 253910, mats = { { 2997, 8 }, { 2321, 4 }, { 249409, 2 }, { 5498, 2 } } }, -- Filigreed Pearly Gown
    { spell = 1257376, product = 253901, skill = 75, source = "item", item = 253902, mats = { { 2997, 8 }, { 2321, 4 }, { 249409, 2 }, { 249427, 2 } } }, -- Filigreed Pristine Gown
    { spell = 1257379, product = 253907, skill = 75, source = "item", item = 253908, mats = { { 2997, 8 }, { 2321, 4 }, { 249409, 2 }, { 1210, 2 } } }, -- Filigreed Shadow Gown
    { spell = 1257381, product = 253911, skill = 75, source = "item", item = 253912, mats = { { 2997, 8 }, { 2321, 4 }, { 249409, 2 }, { 249391, 2 } } }, -- Filigreed Shining Gown
    { spell = 1257377, product = 253903, skill = 75, source = "item", item = 253904, mats = { { 2997, 8 }, { 2321, 4 }, { 249409, 2 }, { 3182, 2 } } }, -- Filigreed Silky Gown
    { spell = 1257384, product = 253917, skill = 75, source = "item", item = 253918, mats = { { 2997, 6 }, { 2321, 4 }, { 249409, 3 }, { 6371, 2 } } }, -- Flame Gloves
    { spell = 3758, product = 4241, skill = 75, source = "item", item = 4292, mats = { { 2997, 5 }, { 2605, 1 }, { 2321, 1 } } }, -- Green Woolen Bag
    { spell = 1257386, product = 253921, skill = 75, source = "item", item = 253922, mats = { { 2997, 6 }, { 2321, 4 }, { 249409, 3 }, { 5498, 2 } } }, -- Pearly Gloves
    { spell = 1257382, product = 253913, skill = 75, source = "item", item = 253914, mats = { { 2997, 6 }, { 2321, 4 }, { 249409, 3 }, { 249427, 2 } } }, -- Pristine Gloves
    { spell = 3847, product = 4313, skill = 75, source = "item", item = 4345, mats = { { 2997, 4 }, { 2318, 2 }, { 2321, 1 }, { 2604, 2 } } }, -- Red Woolen Boots
    { spell = 1257385, product = 253919, skill = 75, source = "item", item = 253920, mats = { { 2997, 6 }, { 2321, 4 }, { 249409, 3 }, { 1210, 2 } } }, -- Shadow Gloves
    { spell = 1257387, product = 253923, skill = 75, source = "item", item = 253924, mats = { { 2997, 6 }, { 2321, 4 }, { 249409, 3 }, { 249391, 2 } } }, -- Shining Gloves
    { spell = 1257383, product = 253915, skill = 75, source = "item", item = 253916, mats = { { 2997, 6 }, { 2321, 4 }, { 249409, 3 }, { 3182, 2 } } }, -- Silky Gloves
    { spell = 2403, product = 2585, skill = 80, source = "item", item = 2601, mats = { { 2997, 4 }, { 2321, 3 }, { 4340, 1 } } }, -- Gray Woolen Robe
    { spell = 2406, product = 2587, skill = 80, source = "trainer", mats = { { 2997, 2 }, { 2321, 1 }, { 4340, 1 } } }, -- Gray Woolen Shirt
    { spell = 3844, product = 4311, skill = 80, source = "item", item = 4346, mats = { { 2997, 3 }, { 2321, 2 }, { 5498, 2 } } }, -- Heavy Woolen Cloak
    { spell = 3848, product = 4314, skill = 85, source = "trainer", mats = { { 2997, 3 }, { 2321, 2 } } }, -- Double-stitched Woolen Shoulders
    { spell = 1257390, product = 253929, skill = 85, source = "item", item = 253930, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 3 }, { 6371, 3 } } }, -- Flame Sash
    { spell = 3850, product = 4316, skill = 85, source = "trainer", mats = { { 2997, 5 }, { 2321, 4 } } }, -- Heavy Woolen Pants
    { spell = 1257392, product = 253933, skill = 85, source = "item", item = 253934, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 3 }, { 5498, 3 } } }, -- Pearly Sash
    { spell = 1257388, product = 253925, skill = 85, source = "item", item = 253926, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 3 }, { 249427, 3 } } }, -- Pristine Sash
    { spell = 1257391, product = 253931, skill = 85, source = "item", item = 253932, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 3 }, { 1210, 3 } } }, -- Shadow Sash
    { spell = 1257393, product = 253935, skill = 85, source = "item", item = 253936, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 3 }, { 249391, 3 } } }, -- Shining Sash
    { spell = 1257389, product = 253927, skill = 85, source = "item", item = 253928, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 3 }, { 3182, 3 } } }, -- Silky Sash
    { spell = 3866, product = 4330, skill = 85, source = "trainer", mats = { { 2997, 3 }, { 2604, 2 }, { 2321, 1 } } }, -- Stylish Red Shirt
    { spell = 8467, product = 6787, skill = 85, source = "trainer", mats = { { 2997, 3 }, { 2324, 4 }, { 2321, 1 } } }, -- White Woolen Dress
    { spell = 7643, product = 6264, skill = 90, source = "item", item = 6275, mats = { { 2997, 5 }, { 2321, 3 }, { 2604, 3 } } }, -- Greater Adept's Robe
    { spell = 6688, product = 5763, skill = 90, source = "item", item = 5772, mats = { { 2997, 5 }, { 2604, 1 }, { 2321, 1 } } }, -- Red Woolen Bag
    { spell = 3849, product = 4315, skill = 95, source = "item", item = 4347, mats = { { 2997, 6 }, { 2319, 2 }, { 2321, 2 } } }, -- Reinforced Woolen Shoulders
    { spell = 7892, product = 6384, skill = 95, source = "item", item = 6390, mats = { { 2997, 4 }, { 6260, 2 }, { 4340, 1 }, { 2321, 1 } } }, -- Stylish Blue Shirt
    { spell = 7893, product = 6385, skill = 95, source = "item", item = 6391, mats = { { 2997, 4 }, { 2605, 2 }, { 4340, 1 }, { 2321, 1 } } }, -- Stylish Green Shirt
    { spell = 3839, product = 4305, skill = 100, source = "trainer", mats = { { 4306, 4 } } }, -- Bolt of Silk Cloth
    { spell = 1257396, product = 253941, skill = 100, source = "item", item = 253942, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 2 }, { 6371, 4 } } }, -- Filigreed Flame Leggings
    { spell = 1257398, product = 253945, skill = 100, source = "item", item = 253946, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 2 }, { 5498, 4 } } }, -- Filigreed Pearly Leggings
    { spell = 1257394, product = 253937, skill = 100, source = "item", item = 253938, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 2 }, { 249427, 4 } } }, -- Filigreed Pristine Leggings
    { spell = 1257397, product = 253943, skill = 100, source = "item", item = 253944, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 2 }, { 1210, 4 } } }, -- Filigreed Shadow Leggings
    { spell = 1257399, product = 253947, skill = 100, source = "item", item = 253948, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 2 }, { 249391, 4 } } }, -- Filigreed Shining Leggings
    { spell = 1257395, product = 253939, skill = 100, source = "item", item = 253940, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 2 }, { 3182, 4 } } }, -- Filigreed Silky Leggings
    { spell = 1257402, product = 253953, skill = 100, source = "item", item = 253954, mats = { { 4305, 10 }, { 4291, 2 }, { 249409, 4 }, { 6371, 4 }, { 2842, 1 }, { 11082, 2 } } }, -- Flame Circlet
    { spell = 1257404, product = 253957, skill = 100, source = "item", item = 253958, mats = { { 4305, 10 }, { 4291, 2 }, { 249409, 4 }, { 5498, 4 }, { 2842, 1 }, { 11082, 2 } } }, -- Pearly Circlet
    { spell = 3868, product = 4331, skill = 100, source = "item", item = 4348, mats = { { 2997, 4 }, { 5500, 1 }, { 2321, 4 }, { 2324, 2 } } }, -- Phoenix Gloves
    { spell = 3851, product = 4317, skill = 100, source = "item", item = 4349, mats = { { 2997, 6 }, { 5500, 1 }, { 2321, 3 } } }, -- Phoenix Pants
    { spell = 1257400, product = 253949, skill = 100, source = "item", item = 253950, mats = { { 4305, 10 }, { 4291, 2 }, { 249409, 4 }, { 249427, 4 }, { 2842, 1 }, { 11082, 2 } } }, -- Pristine Circlet
    { spell = 1257403, product = 253955, skill = 100, source = "item", item = 253956, mats = { { 4305, 10 }, { 4291, 2 }, { 249409, 4 }, { 1210, 4 }, { 2842, 1 }, { 11082, 2 } } }, -- Shadow Circlet
    { spell = 1257405, product = 253959, skill = 100, source = "item", item = 253960, mats = { { 4305, 10 }, { 4291, 2 }, { 249409, 4 }, { 249391, 4 }, { 2842, 1 }, { 11082, 2 } } }, -- Shining Circlet
    { spell = 1257401, product = 253951, skill = 100, source = "item", item = 253952, mats = { { 4305, 10 }, { 4291, 2 }, { 249409, 4 }, { 3182, 4 }, { 2842, 1 }, { 11082, 2 } } }, -- Silky Circlet
    { spell = 3855, product = 4320, skill = 100, source = "trainer", mats = { { 4305, 2 }, { 2319, 4 }, { 3182, 4 }, { 5500, 1 } } }, -- Spidersilk Boots
    { spell = 3852, product = 4318, skill = 105, source = "trainer", mats = { { 2997, 4 }, { 2321, 3 }, { 3383, 1 } } }, -- Gloves of Meditation
    { spell = 3869, product = 4332, skill = 110, source = "item", item = 14627, mats = { { 4305, 1 }, { 4341, 1 }, { 2321, 1 } } }, -- Bright Yellow Shirt
    { spell = 1257408, product = 253965, skill = 110, source = "item", item = 253966, mats = { { 4305, 12 }, { 4291, 2 }, { 249409, 6 }, { 6371, 6 }, { 2842, 2 }, { 11082, 2 } } }, -- Flame Gown
    { spell = 6690, product = 5766, skill = 110, source = "trainer", mats = { { 4305, 2 }, { 2321, 2 }, { 3182, 2 } } }, -- Lesser Wizard's Robe
    { spell = 1257410, product = 253969, skill = 110, source = "item", item = 253970, mats = { { 4305, 12 }, { 4291, 2 }, { 249409, 6 }, { 5498, 6 }, { 2842, 2 }, { 11082, 2 } } }, -- Pearly Gown
    { spell = 1257406, product = 253961, skill = 110, source = "item", item = 253962, mats = { { 4305, 12 }, { 4291, 2 }, { 249409, 6 }, { 249427, 6 }, { 2842, 2 }, { 11082, 2 } } }, -- Pristine Gown
    { spell = 1257409, product = 253967, skill = 110, source = "item", item = 253968, mats = { { 4305, 12 }, { 4291, 2 }, { 249409, 6 }, { 1210, 6 }, { 2842, 2 }, { 11082, 2 } } }, -- Shadow Gown
    { spell = 1257411, product = 253971, skill = 110, source = "item", item = 253972, mats = { { 4305, 12 }, { 4291, 2 }, { 249409, 6 }, { 249391, 6 }, { 2842, 2 }, { 11082, 2 } } }, -- Shining Gown
    { spell = 1257407, product = 253963, skill = 110, source = "item", item = 253964, mats = { { 4305, 12 }, { 4291, 2 }, { 249409, 6 }, { 3182, 6 }, { 2842, 2 }, { 11082, 2 } } }, -- Silky Gown
    { spell = 8758, product = 7046, skill = 115, source = "trainer", mats = { { 4305, 4 }, { 6260, 2 }, { 2321, 3 } } }, -- Azure Silk Pants
    { spell = 3856, product = 4321, skill = 115, source = "item", item = 4350, mats = { { 4305, 3 }, { 3182, 1 }, { 2321, 2 } } }, -- Spider Silk Slippers
    { spell = 3854, product = 4319, skill = 120, source = "item", item = 7114, mats = { { 4305, 3 }, { 4234, 2 }, { 6260, 2 }, { 2321, 2 } } }, -- Azure Silk Gloves
    { spell = 8760, product = 7048, skill = 120, source = "trainer", mats = { { 4305, 2 }, { 6260, 2 }, { 2321, 1 } } }, -- Azure Silk Hood
    { spell = 3870, product = 4333, skill = 120, source = "item", item = 6401, mats = { { 4305, 2 }, { 4340, 2 }, { 2321, 1 } } }, -- Dark Silk Shirt
    { spell = 8780, product = 7047, skill = 120, source = "item", item = 7092, mats = { { 4305, 3 }, { 4234, 2 }, { 6048, 2 }, { 2321, 2 } } }, -- Hands of Darkness
    { spell = 3859, product = 4324, skill = 125, source = "trainer", mats = { { 4305, 5 }, { 6260, 4 } } }, -- Azure Silk Vest
    { spell = 1257415, product = 253979, skill = 125, source = "item", item = 253980, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 2 }, { 6371, 6 } } }, -- Filigreed Flame Circlet
    { spell = 1257417, product = 253983, skill = 125, source = "item", item = 253984, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 2 }, { 5498, 6 } } }, -- Filigreed Pearly Circlet
    { spell = 1257413, product = 253975, skill = 125, source = "item", item = 253976, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 2 }, { 249427, 6 } } }, -- Filigreed Pristine Circlet
    { spell = 1257416, product = 253981, skill = 125, source = "item", item = 253982, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 2 }, { 1210, 6 } } }, -- Filigreed Shadow Circlet
    { spell = 1257418, product = 253985, skill = 125, source = "item", item = 253986, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 2 }, { 249391, 6 } } }, -- Filigreed Shining Circlet
    { spell = 1257414, product = 253977, skill = 125, source = "item", item = 253978, mats = { { 4305, 8 }, { 2321, 4 }, { 249409, 2 }, { 3182, 6 } } }, -- Filigreed Silky Circlet
    { spell = 1257421, product = 253991, skill = 125, source = "item", item = 253992, mats = { { 4305, 14 }, { 2321, 3 }, { 249409, 8 }, { 6371, 8 }, { 2842, 2 }, { 11082, 3 } } }, -- Flame Leggings
    { spell = 1257423, product = 253995, skill = 125, source = "item", item = 253996, mats = { { 4305, 14 }, { 2321, 3 }, { 249409, 8 }, { 5498, 8 }, { 2842, 2 }, { 11082, 3 } } }, -- Pearly Leggings
    { spell = 1257419, product = 253987, skill = 125, source = "item", item = 253988, mats = { { 4305, 14 }, { 2321, 3 }, { 249409, 8 }, { 249427, 8 }, { 2842, 2 }, { 11082, 3 } } }, -- Pristine Leggings
    { spell = 6692, product = 5770, skill = 125, source = "item", item = 5773, mats = { { 4305, 4 }, { 2321, 2 }, { 3182, 2 } } }, -- Robes of Arcana
    { spell = 1257422, product = 253993, skill = 125, source = "item", item = 253994, mats = { { 4305, 14 }, { 2321, 3 }, { 249409, 8 }, { 1210, 8 }, { 2842, 2 }, { 11082, 3 } } }, -- Shadow Leggings
    { spell = 1257424, product = 253997, skill = 125, source = "item", item = 253998, mats = { { 4305, 14 }, { 2321, 3 }, { 249409, 8 }, { 249391, 8 }, { 2842, 2 }, { 11082, 3 } } }, -- Shining Leggings
    { spell = 8762, product = 7050, skill = 125, source = "trainer", mats = { { 4305, 3 }, { 2321, 2 } } }, -- Silk Headband
    { spell = 1257412, product = 253973, skill = 125, source = "item", item = 253974, mats = { { 4305, 3 }, { 4234, 2 }, { 2321, 3 }, { 249409, 3 } } }, -- Silk Reagent Bag
    { spell = 1257420, product = 253989, skill = 125, source = "item", item = 253990, mats = { { 4305, 14 }, { 2321, 3 }, { 249409, 8 }, { 3182, 8 }, { 2842, 2 }, { 11082, 3 } } }, -- Silky Leggings
    { spell = 3813, product = 4245, skill = 125, source = "trainer", mats = { { 4305, 3 }, { 4234, 2 }, { 2321, 3 } } }, -- Small Silk Pack
    { spell = 8782, product = 7049, skill = 125, source = "item", item = 7091, mats = { { 4305, 3 }, { 4234, 2 }, { 929, 4 }, { 2321, 1 } } }, -- Truefaith Gloves
    { spell = 8483, product = 6795, skill = 125, source = "trainer", mats = { { 4305, 3 }, { 2324, 2 }, { 4291, 1 } } }, -- White Swashbuckler's Shirt
    { spell = 3857, product = 4322, skill = 130, source = "item", item = 14630, mats = { { 4305, 3 }, { 2321, 2 }, { 4337, 2 } } }, -- Enchanter's Cowl
    { spell = 8784, product = 7065, skill = 130, source = "item", item = 7090, mats = { { 4305, 5 }, { 2605, 2 }, { 4291, 1 } } }, -- Green Silk Armor
    { spell = 8764, product = 7051, skill = 135, source = "trainer", mats = { { 4305, 3 }, { 7067, 1 }, { 2321, 2 } } }, -- Earthen Vest
    { spell = 3871, product = 4334, skill = 135, source = "trainer", mats = { { 4305, 3 }, { 2324, 2 }, { 2321, 1 } } }, -- Formal White Shirt
    { spell = 3858, product = 4323, skill = 135, source = "item", item = 4351, mats = { { 4305, 4 }, { 4291, 1 }, { 3824, 1 } } }, -- Shadow Hood
    { spell = 8766, product = 7052, skill = 140, source = "trainer", mats = { { 4305, 4 }, { 7070, 1 }, { 6260, 2 }, { 2321, 2 }, { 7071, 1 } } }, -- Azure Silk Belt
    { spell = 8786, product = 7053, skill = 140, source = "item", item = 7089, mats = { { 4305, 3 }, { 6260, 2 }, { 2321, 2 } } }, -- Azure Silk Cloak
    { spell = 3865, product = 4339, skill = 140, source = "trainer", mats = { { 4338, 5 } } }, -- Bolt of Mageweave
    { spell = 3860, product = 4325, skill = 140, source = "item", item = 4352, mats = { { 4305, 4 }, { 4291, 1 }, { 4337, 2 } } }, -- Boots of the Enchanter
    { spell = 8772, product = 7055, skill = 140, source = "trainer", mats = { { 4305, 4 }, { 7071, 1 }, { 2604, 2 }, { 4291, 1 } } }, -- Crimson Silk Belt
    { spell = 1257425, product = 253999, skill = 140, source = "item", item = 254000, mats = { { 4305, 4 }, { 7067, 1 }, { 2321, 2 } } }, -- Earthen Leggings
    { spell = 6693, product = 5764, skill = 140, source = "item", item = 5774, mats = { { 4305, 5 }, { 4234, 3 }, { 2321, 3 }, { 2605, 1 } } }, -- Green Silk Pack
    { spell = 8489, product = 6796, skill = 140, source = "trainer", mats = { { 4305, 3 }, { 2604, 2 }, { 4291, 1 } } }, -- Red Swashbuckler's Shirt
    { spell = 1263032, product = 279943, skill = 140, source = "item", item = 273099, mats = { { 4470, 2 }, { 4305, 5 }, { 2321, 3 } } }, -- Spinning Wheel
    { spell = 12093, product = 10036, skill = 140, source = "item", item = 10326, mats = { { 4339, 5 }, { 8343, 3 } } }, -- Tuxedo Jacket
    { spell = 12089, product = 10035, skill = 140, source = "item", item = 10323, mats = { { 4339, 4 }, { 8343, 3 } } }, -- Tuxedo Pants
    { spell = 12091, product = 10040, skill = 140, source = "item", item = 10325, mats = { { 4339, 5 }, { 8343, 3 }, { 2324, 1 } } }, -- White Wedding Dress
    { spell = 8789, product = 7056, skill = 145, source = "item", item = 7087, mats = { { 4305, 5 }, { 2604, 2 }, { 6371, 2 }, { 4291, 1 } } }, -- Crimson Silk Cloak
    { spell = 1257432, product = 254013, skill = 145, source = "item", item = 254014, mats = { { 4305, 4 }, { 7067, 1 }, { 2321, 2 }, { 4234, 2 } } }, -- Earthen Silk Slippers
    { spell = 8774, product = 7057, skill = 145, source = "trainer", mats = { { 4305, 5 }, { 4291, 2 } } }, -- Green Silken Shoulders
    { spell = 3863, product = 4328, skill = 145, source = "item", item = 4353, mats = { { 4305, 4 }, { 4337, 2 }, { 7071, 1 } } }, -- Spider Belt
    { spell = 6695, product = 5765, skill = 150, source = "item", item = 5775, mats = { { 4305, 6 }, { 2325, 1 }, { 2321, 4 } } }, -- Black Silk Pack
    { spell = 1257429, product = 254007, skill = 150, source = "trainer", mats = { { 4339, 8 }, { 8343, 4 }, { 249430, 2 }, { 249409, 2 }, { 7971, 2 } } }, -- Black Slippers
    { spell = 8791, product = 7058, skill = 150, source = "trainer", mats = { { 4305, 4 }, { 2604, 2 }, { 2321, 2 } } }, -- Crimson Silk Vest
    { spell = 1257433, product = 254015, skill = 150, source = "item", item = 254016, mats = { { 4305, 4 }, { 7067, 2 }, { 2321, 2 } } }, -- Earthen Silk Hood
    { spell = 1257428, product = 254005, skill = 150, source = "trainer", mats = { { 4339, 8 }, { 8343, 4 }, { 249430, 2 }, { 249409, 2 }, { 7077, 2 } } }, -- Fiery Slippers
    { spell = 1257427, product = 254003, skill = 150, source = "trainer", mats = { { 4339, 8 }, { 8343, 4 }, { 249430, 2 }, { 249409, 2 }, { 7079, 2 } } }, -- Frothing Slippers
    { spell = 1257426, product = 254001, skill = 150, source = "trainer", mats = { { 4339, 8 }, { 8343, 4 }, { 249430, 2 }, { 249409, 2 }, { 3577, 2 } } }, -- Gilded Slippers
    { spell = 1257430, product = 254009, skill = 150, source = "trainer", mats = { { 4339, 8 }, { 8343, 4 }, { 249430, 2 }, { 249409, 2 }, { 13926, 2 } } }, -- Golden Slippers
    { spell = 3861, product = 4326, skill = 150, source = "trainer", mats = { { 4305, 4 }, { 3827, 1 }, { 4291, 1 } } }, -- Long Silken Cloak
    { spell = 1257431, product = 254011, skill = 150, source = "trainer", mats = { { 4339, 8 }, { 8343, 4 }, { 249430, 2 }, { 249409, 2 }, { 11178, 2 } } }, -- Radiant Slippers
    { spell = 3872, product = 4335, skill = 150, source = "item", item = 4354, mats = { { 4305, 4 }, { 4342, 1 }, { 4291, 1 } } }, -- Rich Purple Silk Shirt
    { spell = 8795, product = 7060, skill = 155, source = "item", item = 7085, mats = { { 4305, 6 }, { 7072, 2 }, { 6260, 2 }, { 4291, 2 } } }, -- Azure Shoulders
    { spell = 8793, product = 7059, skill = 155, source = "item", item = 7084, mats = { { 4305, 5 }, { 6371, 2 }, { 2604, 2 }, { 4291, 2 } } }, -- Crimson Silk Shoulders
    { spell = 21945, product = 17723, skill = 155, source = "item", item = 17724, mats = { { 4305, 5 }, { 2605, 4 }, { 4291, 1 } } }, -- Green Holiday Shirt
    { spell = 8770, product = 7054, skill = 155, source = "trainer", mats = { { 4339, 2 }, { 7067, 2 }, { 7070, 2 }, { 7068, 2 }, { 7069, 2 }, { 4291, 2 } } }, -- Robe of Power
    { spell = 8799, product = 7062, skill = 160, source = "trainer", mats = { { 4305, 4 }, { 2604, 2 }, { 4291, 2 } } }, -- Crimson Silk Pantaloons
    { spell = 8797, product = 7061, skill = 160, source = "item", item = 7086, mats = { { 4305, 5 }, { 7067, 4 }, { 4234, 4 }, { 7071, 1 }, { 4291, 2 } } }, -- Earthen Silk Belt
    { spell = 1257434, product = 254017, skill = 160, source = "item", item = 254018, mats = { { 4305, 5 }, { 7067, 2 }, { 4291, 2 } } }, -- Earthen Silk Gloves
    { spell = 1257439, product = 254027, skill = 165, source = "item", item = 254028, mats = { { 4339, 12 }, { 8343, 4 }, { 249430, 2 }, { 249409, 1 }, { 7971, 4 } } }, -- Black Handwraps
    { spell = 3873, product = 4336, skill = 165, source = "item", item = 10728, mats = { { 4305, 5 }, { 2325, 1 }, { 4291, 1 } } }, -- Black Swashbuckler's Shirt
    { spell = 1257435, product = 254019, skill = 165, source = "item", item = 254020, mats = { { 4305, 4 }, { 7067, 1 }, { 4291, 1 } } }, -- Earthen Silk Cuffs
    { spell = 1257438, product = 254025, skill = 165, source = "item", item = 254026, mats = { { 4339, 12 }, { 8343, 4 }, { 249430, 2 }, { 249409, 1 }, { 7077, 4 } } }, -- Fiery Handwraps
    { spell = 1257437, product = 254023, skill = 165, source = "item", item = 254024, mats = { { 4339, 12 }, { 8343, 4 }, { 249430, 2 }, { 249409, 1 }, { 7079, 4 } } }, -- Frothing Handwraps
    { spell = 1257436, product = 254021, skill = 165, source = "item", item = 254022, mats = { { 4339, 12 }, { 8343, 4 }, { 249430, 2 }, { 249409, 1 }, { 3577, 4 } } }, -- Gilded Handwraps
    { spell = 1257440, product = 254029, skill = 165, source = "item", item = 254030, mats = { { 4339, 12 }, { 8343, 4 }, { 249430, 2 }, { 249409, 1 }, { 13926, 4 } } }, -- Golden Handwraps
    { spell = 3862, product = 4327, skill = 165, source = "item", item = 4355, mats = { { 4339, 3 }, { 4291, 2 }, { 3829, 1 }, { 4337, 2 } } }, -- Icy Cloak
    { spell = 1257441, product = 254031, skill = 165, source = "item", item = 254032, mats = { { 4339, 12 }, { 8343, 4 }, { 249430, 2 }, { 249409, 1 }, { 11178, 4 } } }, -- Radiant Handwraps
    { spell = 3864, product = 4329, skill = 165, source = "item", item = 4356, mats = { { 4339, 4 }, { 4234, 4 }, { 3864, 1 }, { 7071, 1 }, { 4291, 1 } } }, -- Star Belt
    { spell = 12049, product = 9999, skill = 170, source = "trainer", mats = { { 4339, 2 }, { 4291, 3 } } }, -- Black Mageweave Leggings
    { spell = 12048, product = 9998, skill = 170, source = "trainer", mats = { { 4339, 2 }, { 4291, 3 } } }, -- Black Mageweave Vest
    { spell = 8802, product = 7063, skill = 170, source = "item", item = 7088, mats = { { 4305, 8 }, { 7068, 4 }, { 3827, 2 }, { 2604, 4 }, { 4291, 1 } } }, -- Crimson Silk Robe
    { spell = 1257442, product = 254033, skill = 170, source = "item", item = 254034, mats = { { 4305, 6 }, { 7067, 2 }, { 4291, 3 } } }, -- Earthen Silk Shoulders
    { spell = 1301540, product = 277054, skill = 175, source = "item", item = 276990, mats = { { 4305, 7 }, { 11134, 2 }, { 8343, 1 }, { 6260, 4 } } }, -- Azure Stormsewn Cowl
    { spell = 1301541, product = 277055, skill = 175, source = "item", item = 276991, mats = { { 4305, 5 }, { 11134, 1 }, { 8343, 1 }, { 6260, 3 } } }, -- Azure Stormsewn Epaulets
    { spell = 12050, product = 10001, skill = 175, source = "trainer", mats = { { 4339, 3 }, { 8343, 1 } } }, -- Black Mageweave Robe
    { spell = 1301532, product = 277046, skill = 175, source = "item", item = 276982, mats = { { 4305, 7 }, { 11134, 2 }, { 8343, 1 }, { 2324, 8 } } }, -- Cloudy Stormsewn Cowl
    { spell = 1301533, product = 277047, skill = 175, source = "item", item = 276983, mats = { { 4305, 5 }, { 11134, 1 }, { 8343, 1 }, { 2324, 6 } } }, -- Cloudy Stormsewn Epaulets
    { spell = 8804, product = 7064, skill = 175, source = "trainer", mats = { { 4305, 6 }, { 7068, 2 }, { 6371, 2 }, { 4304, 2 }, { 2604, 4 }, { 4291, 2 } } }, -- Crimson Silk Gloves
    { spell = 12052, product = 10002, skill = 175, source = "trainer", mats = { { 4339, 3 }, { 10285, 2 }, { 8343, 1 } } }, -- Shadoweave Pants
    { spell = 12053, product = 10003, skill = 180, source = "trainer", mats = { { 4339, 2 }, { 8343, 2 } } }, -- Black Mageweave Gloves
    { spell = 12061, product = 10056, skill = 180, source = "trainer", mats = { { 4339, 1 }, { 6261, 1 }, { 8343, 1 } } }, -- Orange Mageweave Shirt
    { spell = 12060, product = 10009, skill = 180, source = "item", item = 10302, mats = { { 4339, 3 }, { 2604, 2 }, { 8343, 1 } } }, -- Red Mageweave Pants
    { spell = 12056, product = 10007, skill = 180, source = "item", item = 10300, mats = { { 4339, 3 }, { 2604, 2 }, { 8343, 1 } } }, -- Red Mageweave Vest
    { spell = 12055, product = 10004, skill = 180, source = "trainer", mats = { { 4339, 3 }, { 10285, 2 }, { 8343, 1 } } }, -- Shadoweave Robe
    { spell = 12059, product = 10008, skill = 180, source = "item", item = 10301, mats = { { 4339, 1 }, { 2324, 1 }, { 8343, 1 } } }, -- White Bandit Mask
    { spell = 12064, product = 10052, skill = 185, source = "item", item = 10311, mats = { { 4339, 2 }, { 6261, 2 }, { 8343, 1 } } }, -- Orange Martial Shirt
    { spell = 1257447, product = 254043, skill = 190, source = "item", item = 254044, mats = { { 4339, 28 }, { 8343, 4 }, { 249430, 6 }, { 249409, 4 }, { 7971, 12 } } }, -- Black Cord
    { spell = 12073, product = 10026, skill = 190, source = "trainer", mats = { { 4339, 3 }, { 8343, 2 }, { 4304, 2 } } }, -- Black Mageweave Boots
    { spell = 12072, product = 10024, skill = 190, source = "trainer", mats = { { 4339, 3 }, { 8343, 2 } } }, -- Black Mageweave Headband
    { spell = 12074, product = 10027, skill = 190, source = "trainer", mats = { { 4339, 3 }, { 8343, 2 } } }, -- Black Mageweave Shoulders
    { spell = 12069, product = 10042, skill = 190, source = "trainer", mats = { { 4339, 5 }, { 7077, 2 }, { 8343, 2 } } }, -- Cindercloth Robe
    { spell = 12067, product = 10019, skill = 190, source = "trainer", mats = { { 4339, 4 }, { 8153, 4 }, { 10286, 2 }, { 8343, 2 } } }, -- Dreamweave Gloves
    { spell = 12070, product = 10021, skill = 190, source = "trainer", mats = { { 4339, 6 }, { 8153, 6 }, { 10286, 2 }, { 8343, 2 } } }, -- Dreamweave Vest
    { spell = 27658, product = 22246, skill = 190, source = "item", item = 22307, mats = { { 4339, 4 }, { 11137, 4 }, { 8343, 2 } } }, -- Enchanted Mageweave Pouch
    { spell = 1257446, product = 254041, skill = 190, source = "item", item = 254042, mats = { { 4339, 28 }, { 8343, 4 }, { 249430, 6 }, { 249409, 4 }, { 7077, 12 } } }, -- Fiery Cord
    { spell = 1257445, product = 254039, skill = 190, source = "item", item = 254040, mats = { { 4339, 28 }, { 8343, 4 }, { 249430, 6 }, { 249409, 4 }, { 7079, 12 } } }, -- Frothing Cord
    { spell = 1257444, product = 254037, skill = 190, source = "item", item = 254038, mats = { { 4339, 28 }, { 8343, 4 }, { 249430, 6 }, { 249409, 4 }, { 3577, 12 } } }, -- Gilded Cord
    { spell = 1257448, product = 254045, skill = 190, source = "item", item = 254046, mats = { { 4339, 28 }, { 8343, 4 }, { 249430, 6 }, { 249409, 4 }, { 13926, 12 } } }, -- Golden Cord
    { spell = 12075, product = 10054, skill = 190, source = "item", item = 10314, mats = { { 4339, 2 }, { 4342, 2 }, { 8343, 2 } } }, -- Lavender Mageweave Shirt
    { spell = 12065, product = 10050, skill = 190, source = "trainer", mats = { { 4339, 4 }, { 4291, 2 } } }, -- Mageweave Bag
    { spell = 1257443, product = 254035, skill = 190, source = "item", item = 254036, mats = { { 4339, 4 }, { 8343, 2 }, { 249430, 1 }, { 249409, 1 } } }, -- Mageweave Reagent Bag
    { spell = 1257449, product = 254047, skill = 190, source = "item", item = 254048, mats = { { 4339, 28 }, { 8343, 4 }, { 249430, 6 }, { 249409, 4 }, { 11178, 12 } } }, -- Radiant Cord
    { spell = 12066, product = 10018, skill = 190, source = "item", item = 10312, mats = { { 4339, 3 }, { 2604, 2 }, { 8343, 2 } } }, -- Red Mageweave Gloves
    { spell = 12071, product = 10023, skill = 190, source = "trainer", mats = { { 4339, 5 }, { 10285, 5 }, { 8343, 2 } } }, -- Shadoweave Gloves
    { spell = 1257452, product = 254053, skill = 195, source = "item", item = 254054, mats = { { 4339, 16 }, { 8343, 3 }, { 249430, 4 }, { 249409, 3 }, { 7077, 8 }, { 11175, 2 } } }, -- Netherflame Shoulders
    { spell = 1257451, product = 254051, skill = 195, source = "item", item = 254052, mats = { { 4339, 16 }, { 8343, 3 }, { 249430, 4 }, { 249409, 3 }, { 7079, 8 }, { 11175, 2 } } }, -- Netherfroth Shoulders
    { spell = 1257450, product = 254049, skill = 195, source = "item", item = 254050, mats = { { 4339, 16 }, { 8343, 3 }, { 249430, 4 }, { 249409, 3 }, { 3577, 8 }, { 11175, 2 } } }, -- Nethergeld Shoulders
    { spell = 1257455, product = 254059, skill = 195, source = "item", item = 254060, mats = { { 4339, 16 }, { 8343, 3 }, { 249430, 4 }, { 249409, 3 }, { 11178, 8 }, { 11175, 2 } } }, -- Netherlight Shoulders
    { spell = 1257453, product = 254055, skill = 195, source = "item", item = 254056, mats = { { 4339, 16 }, { 8343, 3 }, { 249430, 4 }, { 249409, 3 }, { 7971, 8 }, { 11175, 2 } } }, -- Netherpearl Shoulders
    { spell = 1257454, product = 254057, skill = 195, source = "item", item = 254058, mats = { { 4339, 16 }, { 8343, 3 }, { 249430, 4 }, { 249409, 3 }, { 13926, 8 }, { 11175, 2 } } }, -- Nethershine Shoulders
    { spell = 12080, product = 10055, skill = 195, source = "item", item = 10317, mats = { { 4339, 3 }, { 10290, 1 }, { 8343, 1 } } }, -- Pink Mageweave Shirt
    { spell = 12079, product = 10051, skill = 195, source = "trainer", mats = { { 4339, 5 }, { 2604, 2 }, { 8343, 2 } } }, -- Red Mageweave Bag
    { spell = 12078, product = 10029, skill = 195, source = "item", item = 10315, mats = { { 4339, 4 }, { 2604, 2 }, { 8343, 3 } } }, -- Red Mageweave Shoulders
    { spell = 12076, product = 10028, skill = 195, source = "trainer", mats = { { 4339, 5 }, { 10285, 4 }, { 8343, 2 } } }, -- Shadoweave Shoulders
    { spell = 12077, product = 10053, skill = 195, source = "trainer", mats = { { 4339, 3 }, { 2325, 1 }, { 8343, 1 }, { 2324, 1 } } }, -- Simple Black Dress
    { spell = 12081, product = 10030, skill = 200, source = "item", item = 10318, mats = { { 4339, 3 }, { 4589, 6 }, { 8343, 2 } } }, -- Admiral's Hat
    { spell = 12088, product = 10044, skill = 200, source = "trainer", mats = { { 4339, 5 }, { 7077, 1 }, { 8343, 3 }, { 4304, 2 } } }, -- Cindercloth Boots
    { spell = 435827, product = 213379, skill = 200, source = "item", item = 215368, mats = { { 4339, 2 }, { 213378, 5 }, { 8343, 5 } } }, -- Hyperconductive Arcano-Filament
    { spell = 12084, product = 10033, skill = 200, source = "item", item = 10320, mats = { { 4339, 4 }, { 2604, 2 }, { 8343, 2 } } }, -- Red Mageweave Headband
    { spell = 12082, product = 10031, skill = 200, source = "trainer", mats = { { 4339, 6 }, { 10285, 6 }, { 8343, 3 }, { 4304, 2 } } }, -- Shadoweave Boots
    { spell = 12086, product = 10025, skill = 200, source = "item", item = 10463, mats = { { 4339, 2 }, { 10285, 8 }, { 8343, 2 } } }, -- Shadoweave Mask
    { spell = 12085, product = 10034, skill = 200, source = "item", item = 10321, mats = { { 4339, 4 }, { 8343, 2 } } }, -- Tuxedo Shirt
    { spell = 18401, product = 14048, skill = 205, source = "trainer", mats = { { 14047, 5 } } }, -- Bolt of Runecloth
    { spell = 12092, product = 10041, skill = 205, source = "trainer", mats = { { 4339, 8 }, { 8153, 4 }, { 10286, 2 }, { 8343, 3 }, { 6037, 1 }, { 1529, 1 } } }, -- Dreamweave Circlet
    { spell = 26403, product = 21154, skill = 205, source = "item", item = 21722, mats = { { 14048, 4 }, { 4625, 2 }, { 2604, 2 }, { 14341, 1 } } }, -- Festival Dress
    { spell = 26407, product = 21542, skill = 205, source = "item", item = 21723, mats = { { 14048, 4 }, { 4625, 2 }, { 2604, 2 }, { 14341, 1 } } }, -- Festival Suit
    { spell = 1257458, product = 254065, skill = 205, source = "item", item = 254066, mats = { { 4339, 18 }, { 8343, 3 }, { 249430, 6 }, { 249409, 4 }, { 7077, 10 }, { 11175, 4 } } }, -- Netherflame Cuffs
    { spell = 1257457, product = 254063, skill = 205, source = "item", item = 254064, mats = { { 4339, 18 }, { 8343, 3 }, { 249430, 6 }, { 249409, 4 }, { 7079, 10 }, { 11175, 4 } } }, -- Netherfroth Cuffs
    { spell = 1257456, product = 254061, skill = 205, source = "item", item = 254062, mats = { { 4339, 18 }, { 8343, 3 }, { 249430, 6 }, { 249409, 4 }, { 3577, 10 }, { 11175, 4 } } }, -- Nethergeld Cuffs
    { spell = 1257461, product = 254071, skill = 205, source = "item", item = 254072, mats = { { 4339, 18 }, { 8343, 3 }, { 249430, 6 }, { 249409, 4 }, { 11178, 10 }, { 11175, 4 } } }, -- Netherlight Cuffs
    { spell = 1257459, product = 254067, skill = 205, source = "item", item = 254068, mats = { { 4339, 18 }, { 8343, 3 }, { 249430, 6 }, { 249409, 4 }, { 7971, 10 }, { 11175, 4 } } }, -- Netherpearl Cuffs
    { spell = 1257460, product = 254069, skill = 205, source = "item", item = 254070, mats = { { 4339, 18 }, { 8343, 3 }, { 249430, 6 }, { 249409, 4 }, { 13926, 10 }, { 11175, 4 } } }, -- Nethershine Cuffs
    { spell = 18404, product = 13868, skill = 210, source = "item", item = 14467, mats = { { 14048, 5 }, { 7079, 2 }, { 14341, 1 } } }, -- Frostweave Robe
    { spell = 18403, product = 13869, skill = 210, source = "item", item = 14466, mats = { { 14048, 5 }, { 7079, 2 }, { 14341, 1 } } }, -- Frostweave Tunic
    { spell = 18402, product = 13856, skill = 210, source = "trainer", mats = { { 14048, 3 }, { 14341, 1 } } }, -- Runecloth Belt
    { spell = 1257469, product = 254087, skill = 215, source = "item", item = 254088, mats = { { 14048, 8 }, { 8343, 4 }, { 249430, 8 }, { 249409, 5 }, { 7971, 12 } } }, -- Black Waistcord
    { spell = 18408, product = 14042, skill = 215, source = "item", item = 14471, mats = { { 14048, 5 }, { 7077, 3 }, { 14341, 1 } } }, -- Cindercloth Vest
    { spell = 1257464, product = 254077, skill = 215, source = "item", item = 254078, mats = { { 14048, 4 }, { 7076, 2 }, { 14341, 1 } } }, -- Earthenweave Cord
    { spell = 1257463, product = 254075, skill = 215, source = "item", item = 254076, mats = { { 14048, 6 }, { 7076, 1 }, { 14341, 1 } } }, -- Earthenweave Gloves
    { spell = 1257468, product = 254085, skill = 215, source = "item", item = 254086, mats = { { 14048, 8 }, { 8343, 4 }, { 249430, 8 }, { 249409, 5 }, { 7077, 12 } } }, -- Fiery Waistcord
    { spell = 18411, product = 13870, skill = 215, source = "item", item = 14474, mats = { { 14048, 3 }, { 7080, 1 }, { 14341, 1 } } }, -- Frostweave Gloves
    { spell = 1257467, product = 254083, skill = 215, source = "item", item = 254084, mats = { { 14048, 8 }, { 8343, 4 }, { 249430, 8 }, { 249409, 5 }, { 7079, 12 } } }, -- Frothing Waistcord
    { spell = 1257462, product = 254073, skill = 215, source = "item", item = 254074, mats = { { 14048, 4 }, { 9210, 1 }, { 14227, 1 }, { 14341, 1 } } }, -- Ghostweave Cord
    { spell = 1257466, product = 254081, skill = 215, source = "item", item = 254082, mats = { { 14048, 8 }, { 8343, 4 }, { 249430, 8 }, { 249409, 5 }, { 3577, 12 } } }, -- Gilded Waistcord
    { spell = 1257470, product = 254089, skill = 215, source = "item", item = 254090, mats = { { 14048, 8 }, { 8343, 4 }, { 249430, 8 }, { 249409, 5 }, { 13926, 12 } } }, -- Golden Waistcord
    { spell = 1257471, product = 254091, skill = 215, source = "item", item = 254092, mats = { { 14048, 8 }, { 8343, 4 }, { 249430, 8 }, { 249409, 5 }, { 11178, 12 } } }, -- Radiant Waistcord
    { spell = 18405, product = 14046, skill = 215, source = "item", item = 14468, mats = { { 14048, 5 }, { 8170, 2 }, { 14341, 1 }, { 249430, 4 }, { 249409, 2 } } }, -- Runecloth Bag
    { spell = 1257465, product = 254079, skill = 215, source = "item", item = 254080, mats = { { 14048, 5 }, { 8170, 2 }, { 14341, 1 }, { 249431, 1 } } }, -- Runecloth Reagent Bag
    { spell = 18406, product = 13858, skill = 215, source = "item", item = 14469, mats = { { 14048, 5 }, { 14227, 1 }, { 14341, 1 } } }, -- Runecloth Robe
    { spell = 18407, product = 13857, skill = 215, source = "item", item = 14470, mats = { { 14048, 5 }, { 14227, 1 }, { 14341, 1 } } }, -- Runecloth Tunic
    { spell = 26085, product = 21340, skill = 215, source = "item", item = 21358, mats = { { 14048, 6 }, { 8170, 4 }, { 7972, 2 }, { 14341, 1 } } }, -- Soul Pouch
    { spell = 18410, product = 14143, skill = 220, source = "item", item = 14473, mats = { { 14048, 3 }, { 9210, 2 }, { 14227, 1 }, { 14341, 1 } } }, -- Ghostweave Belt
    { spell = 18409, product = 13860, skill = 220, source = "item", item = 14472, mats = { { 14048, 4 }, { 14227, 1 }, { 14341, 1 } } }, -- Runecloth Cloak
    { spell = 18415, product = 14101, skill = 225, source = "item", item = 14479, mats = { { 14048, 4 }, { 3577, 2 }, { 14341, 1 } } }, -- Brightcloth Gloves
    { spell = 18414, product = 14100, skill = 225, source = "item", item = 14478, mats = { { 14048, 5 }, { 3577, 2 }, { 14341, 1 } } }, -- Brightcloth Robe
    { spell = 18412, product = 14043, skill = 225, source = "item", item = 14476, mats = { { 14048, 4 }, { 7077, 3 }, { 14341, 1 } } }, -- Cindercloth Gloves
    { spell = 1257472, product = 254093, skill = 225, source = "item", item = 254094, mats = { { 14048, 4 }, { 7076, 2 }, { 8170, 2 }, { 14341, 1 } } }, -- Earthenweave Boots
    { spell = 18413, product = 14142, skill = 225, source = "item", item = 14477, mats = { { 14048, 4 }, { 9210, 2 }, { 14227, 1 }, { 14341, 1 } } }, -- Ghostweave Gloves
    { spell = 18416, product = 14141, skill = 225, source = "item", item = 14480, mats = { { 14048, 6 }, { 9210, 4 }, { 14227, 1 }, { 14341, 1 } } }, -- Ghostweave Vest
    { spell = 435610, product = 0, skill = 225, source = "item", item = 215149, mats = { { 213379, 5 }, { 213369, 1 }, { 213372, 1 }, { 11137, 10 }, { 4339, 10 } } }, -- Gneuro-Linked Arcano-Filament Monocle
    { spell = 18420, product = 14103, skill = 230, source = "item", item = 14484, mats = { { 14048, 4 }, { 3577, 2 }, { 14341, 1 } } }, -- Brightcloth Cloak
    { spell = 27724, product = 22251, skill = 230, source = "item", item = 22310, mats = { { 14048, 5 }, { 8831, 10 }, { 11040, 8 }, { 14341, 2 } } }, -- Cenarion Herb Bag
    { spell = 18418, product = 14044, skill = 230, source = "item", item = 14482, mats = { { 14048, 5 }, { 7078, 1 }, { 14341, 1 } } }, -- Cindercloth Cloak
    { spell = 27659, product = 22248, skill = 230, source = "item", item = 22308, mats = { { 14048, 5 }, { 16203, 2 }, { 14341, 2 } } }, -- Enchanted Runecloth Bag
    { spell = 18419, product = 14107, skill = 230, source = "item", item = 14483, mats = { { 14048, 5 }, { 14256, 4 }, { 14341, 1 } } }, -- Felcloth Pants
    { spell = 18560, product = 14342, skill = 230, source = "item", item = 14526, mats = { { 14256, 2 } } }, -- Mooncloth
    { spell = 18417, product = 13863, skill = 230, source = "item", item = 14481, mats = { { 14048, 4 }, { 8170, 4 }, { 14341, 1 } } }, -- Runecloth Gloves
    { spell = 18421, product = 14132, skill = 230, source = "item", item = 14485, mats = { { 14048, 6 }, { 11176, 1 }, { 14341, 1 } } }, -- Wizardweave Leggings
    { spell = 1257476, product = 254101, skill = 235, source = "item", item = 254102, mats = { { 14048, 8 }, { 8343, 4 }, { 249430, 4 }, { 249409, 4 }, { 7971, 4 } } }, -- Black Gloves
    { spell = 1257482, product = 254113, skill = 235, source = "item", item = 254114, mats = { { 14048, 10 }, { 8343, 4 }, { 249430, 10 }, { 249409, 6 }, { 7971, 14 }, { 249427, 4 } } }, -- Black Sandals
    { spell = 18434, product = 14045, skill = 235, source = "item", item = 14490, mats = { { 14048, 6 }, { 7078, 1 }, { 14341, 1 } } }, -- Cindercloth Pants
    { spell = 18422, product = 14134, skill = 235, source = "item", item = 14486, mats = { { 14048, 6 }, { 7078, 4 }, { 7077, 4 }, { 7068, 4 }, { 14341, 1 } } }, -- Cloak of Fire
    { spell = 1257475, product = 254099, skill = 235, source = "item", item = 254100, mats = { { 14048, 8 }, { 8343, 4 }, { 249430, 4 }, { 249409, 4 }, { 7077, 4 } } }, -- Fiery Gloves
    { spell = 1257481, product = 254111, skill = 235, source = "item", item = 254112, mats = { { 14048, 10 }, { 8343, 4 }, { 249430, 10 }, { 249409, 6 }, { 7077, 14 }, { 249427, 4 } } }, -- Fiery Sandals
    { spell = 18424, product = 13871, skill = 235, source = "item", item = 14489, mats = { { 14048, 6 }, { 7080, 1 }, { 14341, 1 } } }, -- Frostweave Pants
    { spell = 1257474, product = 254097, skill = 235, source = "item", item = 254098, mats = { { 14048, 8 }, { 8343, 4 }, { 249430, 4 }, { 249409, 4 }, { 7079, 4 } } }, -- Frothing Gloves
    { spell = 1257480, product = 254109, skill = 235, source = "item", item = 254110, mats = { { 14048, 10 }, { 8343, 4 }, { 249430, 10 }, { 249409, 6 }, { 7079, 14 }, { 249427, 4 } } }, -- Frothing Sandals
    { spell = 1257473, product = 254095, skill = 235, source = "item", item = 254096, mats = { { 14048, 8 }, { 8343, 4 }, { 249430, 4 }, { 249409, 4 }, { 3577, 4 } } }, -- Gilded Gloves
    { spell = 1257479, product = 254107, skill = 235, source = "item", item = 254108, mats = { { 14048, 10 }, { 8343, 4 }, { 249430, 10 }, { 249409, 6 }, { 3577, 14 }, { 249427, 4 } } }, -- Gilded Sandals
    { spell = 1257477, product = 254103, skill = 235, source = "item", item = 254104, mats = { { 14048, 8 }, { 8343, 4 }, { 249430, 4 }, { 249409, 4 }, { 13926, 4 } } }, -- Golden Gloves
    { spell = 1257483, product = 254115, skill = 235, source = "item", item = 254116, mats = { { 14048, 10 }, { 8343, 4 }, { 249430, 10 }, { 249409, 6 }, { 13926, 14 }, { 249427, 4 } } }, -- Golden Sandals
    { spell = 1257478, product = 254105, skill = 235, source = "item", item = 254106, mats = { { 14048, 8 }, { 8343, 4 }, { 249430, 4 }, { 249409, 4 }, { 11178, 4 } } }, -- Radiant Gloves
    { spell = 1257484, product = 254117, skill = 235, source = "item", item = 254118, mats = { { 14048, 10 }, { 8343, 4 }, { 249430, 10 }, { 249409, 6 }, { 11178, 14 }, { 249427, 4 } } }, -- Radiant Sandals
    { spell = 18423, product = 13864, skill = 235, source = "item", item = 14488, mats = { { 14048, 4 }, { 14227, 2 }, { 8170, 4 }, { 14341, 1 } } }, -- Runecloth Boots
    { spell = 1257485, product = 254119, skill = 240, source = "item", item = 254120, mats = { { 14048, 6 }, { 7076, 1 }, { 14341, 1 } } }, -- Earthenweave Mantle
    { spell = 18437, product = 14108, skill = 240, source = "item", item = 14492, mats = { { 14048, 6 }, { 14256, 4 }, { 8170, 4 }, { 14341, 1 } } }, -- Felcloth Boots
    { spell = 18438, product = 13865, skill = 240, source = "item", item = 14491, mats = { { 14048, 6 }, { 14227, 2 }, { 14341, 1 } } }, -- Runecloth Pants
    { spell = 18439, product = 14104, skill = 245, source = "item", item = 14494, mats = { { 14048, 6 }, { 3577, 4 }, { 14227, 1 }, { 14341, 1 } } }, -- Brightcloth Pants
    { spell = 1257488, product = 254125, skill = 245, source = "item", item = 254126, mats = { { 14048, 6 }, { 7076, 2 }, { 14341, 1 } } }, -- Earthenweave Leggings
    { spell = 18442, product = 14111, skill = 245, source = "item", item = 14496, mats = { { 14048, 5 }, { 14256, 4 }, { 14341, 1 } } }, -- Felcloth Hood
    { spell = 18441, product = 14144, skill = 245, source = "item", item = 14495, mats = { { 14048, 6 }, { 9210, 4 }, { 14341, 1 } } }, -- Ghostweave Pants
    { spell = 18440, product = 14137, skill = 245, source = "item", item = 14497, mats = { { 14048, 6 }, { 14342, 4 }, { 14341, 1 } } }, -- Mooncloth Leggings
    { spell = 18436, product = 14136, skill = 245, source = "item", item = 14493, mats = { { 14048, 10 }, { 14256, 12 }, { 12808, 4 }, { 7080, 4 }, { 14341, 1 } } }, -- Robe of Winter Night
    { spell = 1257486, product = 254121, skill = 250, source = "item", item = 254122, mats = { { 14048, 8 }, { 7076, 1 }, { 14341, 1 } } }, -- Earthenweave Vest
    { spell = 1257487, product = 254123, skill = 250, source = "item", item = 254124, mats = { { 14048, 5 }, { 14227, 1 }, { 14341, 1 } } }, -- Runecloth Cuffs
    { spell = 18444, product = 13866, skill = 250, source = "item", item = 14498, mats = { { 14048, 4 }, { 14227, 2 }, { 14341, 1 } } }, -- Runecloth Headband
    { spell = 23664, product = 19056, skill = 255, source = "item", item = 19216, mats = { { 14048, 6 }, { 12810, 4 }, { 13926, 2 }, { 12809, 2 }, { 14227, 2 } } }, -- Argent Boots
    { spell = 27660, product = 22249, skill = 255, source = "item", item = 22309, mats = { { 14048, 6 }, { 14344, 4 }, { 12810, 4 }, { 14227, 4 } } }, -- Big Bag of Enchantment
    { spell = 1257491, product = 254131, skill = 255, source = "item", item = 254132, mats = { { 14048, 5 }, { 7076, 1 }, { 14341, 1 } } }, -- Earthenweave Cuffs
    { spell = 18445, product = 14155, skill = 255, source = "item", item = 14499, mats = { { 14048, 4 }, { 14342, 1 }, { 14341, 1 }, { 249431, 10 }, { 249430, 2 }, { 249409, 4 } } }, -- Mooncloth Bag
    { spell = 1257492, product = 254133, skill = 255, source = "item", item = 254134, mats = { { 14048, 4 }, { 14342, 1 }, { 14341, 1 }, { 249431, 10 }, { 249430, 1 }, { 249409, 1 } } }, -- Mooncloth Reagent Bag
    { spell = 27725, product = 22252, skill = 255, source = "item", item = 22312, mats = { { 14048, 6 }, { 14342, 2 }, { 13468, 1 }, { 14227, 4 } } }, -- Satchel of Cenarius
    { spell = 23662, product = 19047, skill = 255, source = "item", item = 19215, mats = { { 14048, 8 }, { 7076, 3 }, { 12803, 3 }, { 14227, 2 } } }, -- Wisdom of the Timbermaw
    { spell = 18446, product = 14128, skill = 255, source = "item", item = 14500, mats = { { 14048, 8 }, { 11176, 2 }, { 14341, 1 } } }, -- Wizardweave Robe
    { spell = 1257494, product = 254137, skill = 260, source = "item", item = 254138, mats = { { 14048, 6 }, { 7076, 3 }, { 14341, 1 } } }, -- Earthenweave Crown
    { spell = 18451, product = 14106, skill = 260, source = "item", item = 14506, mats = { { 14048, 8 }, { 14256, 8 }, { 12662, 4 }, { 14341, 2 } } }, -- Felcloth Robe
    { spell = 1257493, product = 254135, skill = 260, source = "item", item = 254136, mats = { { 14048, 6 }, { 9210, 3 }, { 14227, 2 }, { 14341, 1 } } }, -- Ghostweave Hood
    { spell = 18449, product = 13867, skill = 260, source = "item", item = 14504, mats = { { 14048, 7 }, { 14227, 2 }, { 8170, 4 }, { 14341, 1 } } }, -- Runecloth Shoulders
    { spell = 18450, product = 14130, skill = 260, source = "item", item = 14505, mats = { { 14048, 6 }, { 11176, 4 }, { 7910, 1 }, { 14341, 1 } } }, -- Wizardweave Turban
    { spell = 18453, product = 14112, skill = 265, source = "item", item = 14508, mats = { { 14048, 7 }, { 14256, 6 }, { 12662, 4 }, { 8170, 4 }, { 14341, 2 } } }, -- Felcloth Shoulders
    { spell = 18447, product = 14138, skill = 270, source = "item", item = 14501, mats = { { 14048, 6 }, { 14342, 4 }, { 14341, 1 } } }, -- Mooncloth Vest
    { spell = 22902, product = 18486, skill = 275, source = "item", item = 18487, mats = { { 14048, 6 }, { 14342, 4 }, { 13926, 2 }, { 14341, 2 } } }, -- Mooncloth Robe
    { spell = 18448, product = 14139, skill = 275, source = "item", item = 14507, mats = { { 14048, 5 }, { 14342, 5 }, { 14341, 1 } } }, -- Mooncloth Shoulders
    { spell = 22870, product = 18413, skill = 280, source = "item", item = 18418, mats = { { 14048, 12 }, { 12809, 4 }, { 12360, 1 }, { 14341, 2 } } }, -- Cloak of Warding
    { spell = 22867, product = 18407, skill = 280, source = "item", item = 18415, mats = { { 14048, 12 }, { 14256, 20 }, { 12662, 6 }, { 12808, 8 }, { 14341, 2 } } }, -- Felcloth Gloves
    { spell = 22868, product = 18408, skill = 280, source = "item", item = 18416, mats = { { 14048, 12 }, { 7078, 10 }, { 7910, 2 }, { 14341, 2 } } }, -- Inferno Gloves
    { spell = 18452, product = 14140, skill = 280, source = "item", item = 14509, mats = { { 14048, 4 }, { 14342, 6 }, { 12800, 1 }, { 12810, 2 }, { 14341, 2 } } }, -- Mooncloth Circlet
    { spell = 22869, product = 18409, skill = 280, source = "item", item = 18417, mats = { { 14048, 12 }, { 14342, 6 }, { 13926, 2 }, { 14341, 2 } } }, -- Mooncloth Gloves
    { spell = 1224609, product = 0, skill = 280, source = "item", item = 238300, mats = { { 12938, 1 }, { 12811, 1 }, { 14048, 12 } } }, -- Scarlet Augur's Vestments
    { spell = 19435, product = 15802, skill = 285, source = "quest", quests = { { "Sacred Cloth", 6032, 1216, 55, 3 } }, note = "NOTE_MOONCLOTH_BOOTS", mats = { { 14048, 6 }, { 14342, 4 }, { 7971, 2 }, { 14341, 1 } } }, -- Mooncloth Boots
    { spell = 24902, product = 20539, skill = 285, source = "item", item = 20548, mats = { { 14048, 2 }, { 20520, 6 }, { 14256, 2 }, { 12810, 2 }, { 14227, 2 } } }, -- Runed Stygian Belt
    { spell = 24903, product = 20537, skill = 285, source = "item", item = 20547, mats = { { 14048, 4 }, { 20520, 6 }, { 14256, 4 }, { 12810, 2 }, { 14227, 2 } } }, -- Runed Stygian Boots
    { spell = 24901, product = 20538, skill = 285, source = "item", item = 20546, mats = { { 14048, 6 }, { 20520, 8 }, { 14256, 6 }, { 14227, 2 } } }, -- Runed Stygian Leggings
    { spell = 1297123, product = 275607, skill = 285, source = "item", item = 275583, mats = { { 14048, 4 }, { 14343, 1 }, { 7080, 3 }, { 14341, 6 } } }, -- Swarmtender's Gloves
    { spell = 1297120, product = 275604, skill = 285, source = "item", item = 275580, mats = { { 14048, 4 }, { 14343, 1 }, { 7082, 3 }, { 14341, 6 } } }, -- Venomspew Gloves
    { spell = 23665, product = 19059, skill = 290, source = "item", item = 19217, mats = { { 14342, 5 }, { 12809, 2 }, { 14227, 2 } } }, -- Argent Shoulders
    { spell = 23663, product = 19050, skill = 290, source = "item", item = 19218, mats = { { 14342, 5 }, { 7076, 5 }, { 12803, 5 }, { 14227, 2 } } }, -- Mantle of the Timbermaw
    { spell = 1297124, product = 275608, skill = 290, source = "item", item = 275584, mats = { { 14048, 6 }, { 14343, 1 }, { 7080, 3 }, { 14341, 6 } } }, -- Swarmtender's Cord
    { spell = 1297121, product = 275605, skill = 290, source = "item", item = 275581, mats = { { 14048, 6 }, { 14343, 1 }, { 7082, 3 }, { 14341, 6 } } }, -- Venomspew Cord
    { spell = 22866, product = 18405, skill = 295, source = "item", item = 18414, mats = { { 14048, 16 }, { 9210, 8 }, { 14342, 8 }, { 7080, 10 }, { 7078, 10 }, { 14344, 4 }, { 14341, 6 }, { 249431, 10 } } }, -- Belt of the Archmage
    { spell = 18454, product = 14146, skill = 295, source = "item", item = 14511, mats = { { 14048, 10 }, { 14342, 8 }, { 9210, 8 }, { 13926, 4 }, { 12364, 4 }, { 12810, 6 }, { 14341, 2 }, { 249431, 10 } } }, -- Gloves of Spell Mastery
    { spell = 18457, product = 14152, skill = 295, source = "item", item = 14513, mats = { { 14048, 12 }, { 7078, 8 }, { 7082, 8 }, { 7076, 8 }, { 7080, 8 }, { 14341, 2 }, { 249431, 10 } } }, -- Robe of the Archmage
    { spell = 18458, product = 14153, skill = 295, source = "item", item = 14514, mats = { { 14048, 12 }, { 12662, 20 }, { 14256, 40 }, { 7078, 8 }, { 12808, 8 }, { 14341, 2 }, { 249431, 10 } } }, -- Robe of the Void
    { spell = 1297125, product = 275609, skill = 295, source = "item", item = 275585, mats = { { 14048, 5 }, { 14343, 1 }, { 7080, 3 }, { 14341, 6 } } }, -- Swarmtender's Footpads
    { spell = 18456, product = 14154, skill = 295, source = "item", item = 14512, mats = { { 14048, 12 }, { 14342, 8 }, { 12811, 2 }, { 13926, 2 }, { 9210, 8 }, { 14341, 2 }, { 249431, 10 } } }, -- Truefaith Vestments
    { spell = 1297122, product = 275606, skill = 295, source = "item", item = 275582, mats = { { 14048, 5 }, { 14343, 1 }, { 7082, 3 }, { 14341, 6 } } }, -- Venomspew Footpads
    { spell = 24093, product = 19684, skill = 300, source = "item", item = 19766, mats = { { 14342, 3 }, { 19726, 3 }, { 12810, 4 }, { 14048, 4 }, { 14227, 4 } } }, -- Bloodvine Boots
    { spell = 24092, product = 19683, skill = 300, source = "item", item = 19765, mats = { { 14342, 4 }, { 19726, 4 }, { 12804, 4 }, { 14048, 4 }, { 14227, 2 } } }, -- Bloodvine Leggings
    { spell = 24091, product = 19682, skill = 300, source = "item", item = 19764, mats = { { 14342, 3 }, { 19726, 5 }, { 12804, 4 }, { 14048, 4 }, { 14227, 2 } } }, -- Bloodvine Vest
    { spell = 1292964, product = 273927, skill = 300, source = "item", item = 273995, mats = { { 274030, 3 }, { 14342, 2 }, { 14048, 16 }, { 14341, 8 } } }, -- Boots of Conviction
    { spell = 18455, product = 14156, skill = 300, source = "item", item = 14510, mats = { { 14048, 8 }, { 14342, 12 }, { 14344, 2 }, { 249429, 5 }, { 249428, 5 }, { 249431, 8 }, { 14341, 2 } } }, -- Bottomless Bag
    { spell = 1257495, product = 254139, skill = 300, source = "item", item = 254140, mats = { { 14048, 8 }, { 14342, 12 }, { 14344, 2 }, { 249427, 5 }, { 14341, 2 }, { 249428, 5 }, { 249429, 5 } } }, -- Bottomless Reagent Bag
    { spell = 26087, product = 21342, skill = 300, source = "item", item = 21371, mats = { { 14256, 20 }, { 17012, 16 }, { 19726, 8 }, { 7078, 4 }, { 14227, 4 } } }, -- Core Felcloth Bag
    { spell = 1292980, product = 273943, skill = 300, source = "item", item = 274011, mats = { { 274030, 3 }, { 14342, 2 }, { 14048, 16 }, { 14341, 8 } } }, -- Demonheart Boots
    { spell = 1292978, product = 273941, skill = 300, source = "item", item = 274009, mats = { { 274030, 3 }, { 14342, 2 }, { 14048, 16 }, { 14341, 8 } } }, -- Demonheart Gloves
    { spell = 1292977, product = 273940, skill = 300, source = "item", item = 274008, mats = { { 274030, 5 }, { 14342, 3 }, { 14048, 22 }, { 14341, 8 } } }, -- Demonheart Leggings
    { spell = 1292979, product = 273942, skill = 300, source = "item", item = 274010, mats = { { 274030, 3 }, { 14342, 2 }, { 14048, 16 }, { 14341, 8 } } }, -- Demonheart Spaulders
    { spell = 20849, product = 16979, skill = 300, source = "item", item = 17018, mats = { { 14048, 8 }, { 17010, 6 }, { 7078, 4 }, { 12810, 2 }, { 14341, 2 } } }, -- Flarecore Gloves
    { spell = 23667, product = 19165, skill = 300, source = "item", item = 19220, mats = { { 14342, 8 }, { 17010, 5 }, { 17011, 3 }, { 7078, 10 }, { 14227, 4 } } }, -- Flarecore Leggings
    { spell = 20848, product = 16980, skill = 300, source = "item", item = 17017, mats = { { 14048, 12 }, { 17010, 4 }, { 17011, 4 }, { 12810, 6 }, { 14341, 2 } } }, -- Flarecore Mantle
    { spell = 23666, product = 19156, skill = 300, source = "item", item = 19219, mats = { { 14342, 10 }, { 17010, 2 }, { 17011, 3 }, { 7078, 6 }, { 14227, 4 } } }, -- Flarecore Robe
    { spell = 22759, product = 18263, skill = 300, source = "item", item = 18265, mats = { { 14342, 6 }, { 17010, 8 }, { 7078, 2 }, { 12810, 6 }, { 14341, 4 } } }, -- Flarecore Wraps
    { spell = 28210, product = 22660, skill = 300, source = "item", item = 22683, mats = { { 19726, 1 }, { 14342, 2 }, { 12803, 4 }, { 14227, 4 } } }, -- Gaea's Embrace
    { spell = 1292958, product = 273921, skill = 300, source = "item", item = 273989, mats = { { 274030, 3 }, { 14342, 2 }, { 14048, 16 }, { 14341, 8 } } }, -- Gloves of Conviction
    { spell = 1292962, product = 273925, skill = 300, source = "item", item = 273993, mats = { { 274030, 3 }, { 14342, 2 }, { 14048, 16 }, { 14341, 8 } } }, -- Handguards of Conviction
    { spell = 1292961, product = 273924, skill = 300, source = "item", item = 273992, mats = { { 274030, 5 }, { 14342, 3 }, { 14048, 22 }, { 14341, 8 } } }, -- Leggings of Conviction
    { spell = 1263080, product = 279959, skill = 300, source = "item", item = 273124, mats = { { 273131, 1 }, { 14048, 4 }, { 4470, 4 } } }, -- Loom
    { spell = 1292944, product = 273907, skill = 300, source = "item", item = 273975, mats = { { 274030, 3 }, { 14342, 2 }, { 14048, 16 }, { 14341, 8 } } }, -- Manaflare Boots
    { spell = 1292942, product = 273905, skill = 300, source = "item", item = 273973, mats = { { 274030, 3 }, { 14342, 2 }, { 14048, 16 }, { 14341, 8 } } }, -- Manaflare Gloves
    { spell = 1292943, product = 273906, skill = 300, source = "item", item = 273974, mats = { { 274030, 3 }, { 14342, 2 }, { 14048, 16 }, { 14341, 8 } } }, -- Manaflare Mantle
    { spell = 1292941, product = 273904, skill = 300, source = "item", item = 273972, mats = { { 274030, 5 }, { 14342, 3 }, { 14048, 22 }, { 14341, 8 } } }, -- Manaflare Pants
    { spell = 1292959, product = 273922, skill = 300, source = "item", item = 273990, mats = { { 274030, 3 }, { 14342, 2 }, { 14048, 16 }, { 14341, 8 } } }, -- Mantle of Conviction
    { spell = 1292957, product = 273920, skill = 300, source = "item", item = 273988, mats = { { 274030, 5 }, { 14342, 3 }, { 14048, 22 }, { 14341, 8 } } }, -- Pants of Conviction
    { spell = 1292963, product = 273926, skill = 300, source = "item", item = 273994, mats = { { 274030, 3 }, { 14342, 2 }, { 14048, 16 }, { 14341, 8 } } }, -- Pauldrons of Conviction
    { spell = 28481, product = 22757, skill = 300, source = "item", item = 22773, mats = { { 14048, 4 }, { 14342, 2 }, { 12803, 2 }, { 14227, 2 } } }, -- Sylvan Crown
    { spell = 28482, product = 22758, skill = 300, source = "item", item = 22772, mats = { { 14048, 2 }, { 12803, 4 }, { 14227, 2 } } }, -- Sylvan Shoulders
    { spell = 28480, product = 22756, skill = 300, source = "item", item = 22774, mats = { { 14048, 4 }, { 19726, 2 }, { 12803, 2 }, { 14227, 2 } } }, -- Sylvan Vest
    { spell = 1292960, product = 273923, skill = 300, source = "item", item = 273991, mats = { { 274030, 3 }, { 14342, 2 }, { 14048, 16 }, { 14341, 8 } } }, -- Treads of Conviction
}

-- Where to get patterns and materials, from Wowhead's WoW Forever database
-- (1 December 2026). Zones are area IDs: the client gives their name in the
-- player's language. Sides: "A" Alliance, "H" Horde, "AH" both.
--   vendors : { name, { zones }, side }
--   favor   : { Merchant's Favor cost, reputation needed with the camp
--             ("F" Friendly, "H" Honored, none) } for the camp vendors
--   drops   : { monster, { zones }, "min-max level" }, dropCount = monsters in total
--   world   : dropped by many monsters (the drops are examples)
--   quests  : { name, questID, zone, character level, side 1 Alliance / 2 Horde / 3 both }
--   objects : { container, { zones } }
--   note    : text key for a general hint
ns.SOURCES = {
    -- Patterns
    [2598] = { spell = 2389, drops = { { "Councilman Smithers", { 130 }, "12" }, { "Oakenscowl", { 141 }, "9" }, { "Morgaine the Sly", { 12 }, "10" } }, dropCount = 290, world = true, objects = { { "Battered Chest", { 40, 17 } }, { "Dented Chest", { 16593 } } } },  -- Pattern: Red Linen Robe
    [2601] = { spell = 2403, drops = { { "Young Chimaera", { 406 }, "23-25" }, { "Pyrewood Leatherworker", { 130 }, "14-15" }, { "Sludge Beast", { 17 }, "19" } }, dropCount = 284, world = true, objects = { { "Kolkar's Booty", { 17 } }, { "Large Iron Bound Chest", {  } } } },  -- Pattern: Gray Woolen Robe
    [4292] = { spell = 3758, drops = { { "Moonrage Leatherworker", { 130 }, "14-15" }, { "Captain Flat Tusk", { 14 }, "11" }, { "Felweaver Scornn", { 14 }, "11" } }, dropCount = 322, world = true, objects = { { "Kolkar's Booty", { 17 } }, { "Kolkar's Booty", { 17 } } } },  -- Pattern: Green Woolen Bag
    [4345] = { spell = 3847, drops = { { "Moonrage Armorer", { 130 }, "14-15" }, { "Spiteful Phantom", { 16611 }, "" }, { "Lordaeron Captain", { 16611 }, "" } }, dropCount = 324, world = true, objects = { { "Kolkar's Booty", { 17 } }, { "Kolkars' Booty", { 17 } } } },  -- Pattern: Red Woolen Boots
    [4346] = { spell = 3844, drops = { { "Dalaran Brewmaster", { 130 }, "15-16" }, { "Apothecary Berard", { 130 }, "16" }, { "Councilman Cooper", { 130 }, "13" } }, dropCount = 339, world = true, objects = { { "Kolkar's Booty", { 17 } }, { "Kolkar's Booty", { 17 } } } },  -- Pattern: Heavy Woolen Cloak
    [4347] = { spell = 3849, drops = { { "Foreman Rigger", { 406 }, "24" }, { "Gatekeeper Kordurus", { 406 }, "25" }, { "Shrieking Banshee", { 16611 }, "" } }, dropCount = 291, world = true, objects = { { "Kolkars' Booty", { 17 } }, { "Kolkar's Booty", { 17 } } } },  -- Pattern: Reinforced Woolen Shoulders
    [4348] = { spell = 3868, drops = { { "Takk the Leaper", { 17 }, "19" }, { "Gravelflint Geomancer", { 148 }, "20-21" }, { "Coastal Frenzy", { 148 }, "14-16" } }, dropCount = 274, world = true, objects = { { "Kolkar's Booty", { 17 } }, { "Kolkars' Booty", { 17 } } } },  -- Pattern: Phoenix Gloves
    [4349] = { spell = 3851, drops = { { "Snarlflare", { 44 }, "18" }, { "Delmanis the Hated", { 148 }, "17" }, { "Wailing Banshee", { 16611 }, "" } }, dropCount = 292, world = true, objects = { { "Alliance Strongbox", { 17 } }, { "Kolkar's Booty", { 17 } } } },  -- Pattern: Phoenix Pants
    [4350] = { spell = 3856, drops = { { "Deathstalker Adamant", { 209 }, "18" }, { "Snapping Crustacean", { 719 }, "23-25" }, { "Dust Devil", { 40 }, "18-19" } }, dropCount = 279, world = true, objects = { { "Large Iron Bound Chest", {  } }, { "Large Iron Bound Chest", {  } } } },  -- Pattern: Spider Silk Slippers
    [4351] = { spell = 3858, drops = { { "Irradiated Horror", { 721 }, "28-40" }, { "Bladetooth Frenzy", { 16550 }, "" }, { "Cenarion Caretaker", { 406 }, "25-26" } }, dropCount = 44, world = true, objects = { { "Large Solid Chest", {  } } } },  -- Pattern: Shadow Hood
    [4352] = { spell = 3860, drops = { { "Mad Marrius", { 16591 }, "41" }, { "Prince Raze", { 331 }, "32" }, { "Aku'mai Fisher", { 719 }, "23-24" } }, dropCount = 304, world = true, objects = { { "Large Iron Bound Chest", {  } }, { "Large Iron Bound Chest", { 796 } } } },  -- Pattern: Boots of the Enchanter
    [4353] = { spell = 3863, drops = { { "Reginald Holmsby", { 16591 }, "38" }, { "Kargra the Blind", { 16591 }, "46" }, { "Stonevault Basher", { 3 }, "39-40" } }, dropCount = 304, world = true, objects = { { "Large Iron Bound Chest", { 796 } }, { "Large Iron Bound Chest", {  } } } },  -- Pattern: Spider Belt
    [4354] = { spell = 3872, drops = { { "Peacekeeper Security Suit", { 721 }, "30-41" }, { "Razorfen Stalker", { 491 }, "28-29" }, { "Hulking Mountain Lion", { 36, 267 }, "33-34" } }, dropCount = 21, objects = { { "Large Solid Chest", {  } }, { "Large Solid Chest", {  } } } },  -- Pattern: Rich Purple Silk Shirt
    [4355] = { spell = 3862, vendors = { { "Micha Yance", { 267 }, "A" }, { "Ghok'kah", { 15 }, "H" } }, drops = { { "Shadowforge Surveyor", { 3, 38 }, "35-36" } } },  -- Pattern: Icy Cloak
    [4356] = { spell = 3864, drops = { { "Bound Elemental", { 16550 }, "" }, { "Swampwalker", { 8 }, "38-39" }, { "Burning Blade Seer", { 405 }, "33" } }, dropCount = 10, objects = { { "Large Iron Bound Chest", { 796 } } } },  -- Pattern: Star Belt
    [5771] = { spell = 6686, vendors = { { "Gina MacGregor", { 40 }, "A" }, { "Mahu", { 1638 }, "H" }, { "Andrew Hilbert", { 130 }, "H" }, { "Valdaron", { 148 }, "A" } }, drops = { { "Defias Looter", { 40 }, "13-14" }, { "Pyrewood Tailor", { 130 }, "14-15" }, { "Moonrage Tailor", { 130 }, "14-15" } } },  -- Pattern: Red Linen Bag
    [5772] = { spell = 6688, vendors = { { "Amy Davenport", { 44 }, "A" }, { "Jennabink Powerseam", { 11 }, "A" }, { "Rann Flamespinner", { 38 }, "A" }, { "Mahu", { 1638 }, "H" } }, drops = { { "Hillsbrad Tailor", { 267 }, "24-25" }, { "Defias Renegade Mage", { 40 }, "18-19" } } },  -- Pattern: Red Woolen Bag
    [5773] = { spell = 6692, drops = { { "Dark Strand Voidcaller", { 148 }, "28-29" }, { "Defias Enchanter", { 10 }, "26-27" } } },  -- Pattern: Robes of Arcana
    [5774] = { spell = 6693, drops = { { "Arcane Manaling", { 16544 }, "" }, { "Mana Fiend", { 16544 }, "" }, { "Wooly Kodo", { 17 }, "25-26" } }, dropCount = 293, world = true, objects = { { "Large Iron Bound Chest", {  } }, { "Large Solid Chest", {  } } } },  -- Pattern: Green Silk Pack
    [5775] = { spell = 6695, drops = { { "Shadowy Assassin", { 267 }, "37-38" }, { "Theramore Infiltrator", { 15 }, "35-36" }, { "Syndicate Spy", { 36 }, "35-36" } } },  -- Pattern: Black Silk Pack
    [6270] = { spell = 7630, vendors = { { "Tharynn Bouden", { 12 }, "A" }, { "Borya", { 1637 }, "H" }, { "Wrahk", { 17 }, "H" }, { "Constance Brisboise", { 85 }, "H" } } },  -- Pattern: Blue Linen Vest
    [6271] = { spell = 7629, drops = { { "Moonrage Leatherworker", { 130 }, "14-15" }, { "Coastal Frenzy", { 148 }, "14-16" }, { "Decrepit Harvester", { 85 }, "8" } }, dropCount = 327, world = true, objects = { { "Large Battered Chest", {  } }, { "Kolkars' Booty", { 17 } } } },  -- Pattern: Red Linen Vest
    [6272] = { spell = 7633, vendors = { { "Drake Lindgren", { 12 }, "A" }, { "Wrahk", { 17 }, "H" }, { "Ranik", { 17 }, "H" }, { "Andrew Hilbert", { 130 }, "H" } } },  -- Pattern: Blue Linen Robe
    [6274] = { spell = 7639, vendors = { { "Gina MacGregor", { 40 }, "A" }, { "Alexandra Bolero", { 1519 }, "A" }, { "Mallen Swain", { 267 }, "H" }, { "Borya", { 1637 }, "H" } } },  -- Pattern: Blue Overalls
    [6275] = { spell = 7643, vendors = { { "Jennabink Powerseam", { 11 }, "A" }, { "Rann Flamespinner", { 38 }, "A" }, { "Sheri Zipstitch", { 10 }, "A" }, { "Ranik", { 17 }, "H" } } },  -- Pattern: Greater Adept's Robe
    [6390] = { spell = 7892, drops = { { "Wandering Barrens Giraffe", { 17 }, "18-19" }, { "Mystlash Hydra", { 331 }, "19-20" }, { "Stone Watcher", { 16611 }, "" } }, dropCount = 287, world = true, objects = { { "Large Iron Bound Chest", {  } }, { "Large Iron Bound Chest", {  } } } },  -- Pattern: Stylish Blue Shirt
    [6391] = { spell = 7893, drops = { { "Engineer Whirleygig", { 17 }, "19" }, { "Marcus Bel", { 17 }, "24" }, { "Singe", { 44 }, "24" } }, dropCount = 293, world = true, objects = { { "Large Iron Bound Chest", {  } }, { "Large Solid Chest", {  } } } },  -- Pattern: Stylish Green Shirt
    [6401] = { spell = 3870, vendors = { { "Mallen Swain", { 267 }, "H" }, { "Sheri Zipstitch", { 10 }, "A" }, { "Super-Seller 680", { 405 }, "AH" } } },  -- Pattern: Dark Silk Shirt
    [7084] = { spell = 8793, drops = { { "Barnabus", { 3 }, "38" }, { "Otto", { 45 }, "38" }, { "Mad Marrius", { 16591 }, "41" } }, dropCount = 313, world = true, objects = { { "Large Iron Bound Chest", {  } }, { "Ancient Treasure", {  } } } },  -- Pattern: Crimson Silk Shoulders
    [7085] = { spell = 8795, drops = { { "Reginald Holmsby", { 16591 }, "38" }, { "Scaldaron", { 16591 }, "43" }, { "Athrikus Narassin", { 148 }, "31" } }, dropCount = 309, world = true, objects = { { "Large Mithril Bound Chest", { 28 } }, { "Large Iron Bound Chest", {  } } } },  -- Pattern: Azure Shoulders
    [7086] = { spell = 8797, drops = { { "Mana-Rich Frenzy", { 16550 }, "" }, { "Witherbark Goliath", { 45 }, "35" }, { "Stromgarde Cavalryman", { 45 }, "36-37" } }, dropCount = 306, world = true, objects = { { "Large Iron Bound Chest", {  } }, { "Captain's Chest", { 440 } } } },  -- Pattern: Earthen Silk Belt
    [7087] = { spell = 8789, vendors = { { "Xizk Goodstitch", { 33 }, "A" }, { "Super-Seller 680", { 405 }, "AH" }, { "Norvin Alderman", { 16544 }, "A" } } },  -- Pattern: Crimson Silk Cloak
    [7088] = { spell = 8802, vendors = { { "Vizzklick", { 440 }, "AH" }, { "Stitch Pinwizzle", { 16591 }, "AH" } } },  -- Pattern: Crimson Silk Robe
    [7089] = { spell = 8786, vendors = { { "Jun'ha", { 45 }, "H" }, { "Brienna Starglow", { 357 }, "A" }, { "Norvin Alderman", { 16544 }, "A" } } },  -- Pattern: Azure Silk Cloak
    [7090] = { spell = 8784, drops = { { "Ruul Onestone", { 45 }, "39" }, { "Balizar the Umbrage", { 331, 148 }, "24" }, { "Ran Bloodtooth", { 331 }, "30" } }, dropCount = 298, world = true, objects = { { "Large Iron Bound Chest", {  } }, { "Large Iron Bound Chest", { 796 } } } },  -- Pattern: Green Silk Armor
    [7091] = { spell = 8782, drops = { { "Princess Tempestria", { 618 }, "60" }, { "Summoned Guardian", { 45 }, "38" }, { "Irradiated Horror", { 721 }, "28-40" } }, dropCount = 283, world = true, objects = { { "Large Iron Bound Chest", {  } }, { "Large Solid Chest", {  } } } },  -- Pattern: Truefaith Gloves
    [7092] = { spell = 8780, drops = { { "Avelina Lilly", { 130 }, "22" }, { "Gelkis Marauder", { 405 }, "35-36" }, { "Greater Barrens Kodo", { 17 }, "24-25" } }, dropCount = 265, world = true, objects = { { "Large Iron Bound Chest", {  } }, { "Large Iron Bound Chest", {  } } } },  -- Pattern: Hands of Darkness
    [7114] = { spell = 3854, vendors = { { "Wenna Silkbeard", { 11 }, "A" }, { "Kireena", { 405 }, "H" } } },  -- Pattern: Azure Silk Gloves
    [10300] = { spell = 12056, drops = { { "Bloodsnout", { 16591 }, "38" }, { "Granistad", { 267 }, "40" }, { "Mad Marrius", { 16591 }, "41" } }, dropCount = 312, world = true, objects = { { "Large Mithril Bound Chest", { 28 } }, { "Ancient Treasure", {  } } } },  -- Pattern: Red Mageweave Vest
    [10301] = { spell = 12059, drops = { { "Bloodsnout", { 16591 }, "38" }, { "Reginald Holmsby", { 16591 }, "38" }, { "Mana-Rich Frenzy", { 16550 }, "" } }, dropCount = 320, world = true, objects = { { "Large Iron Bound Chest", {  } }, { "Large Darkwood Chest", { 1337 } } } },  -- Pattern: White Bandit Mask
    [10302] = { spell = 12060, drops = { { "Zopilote", { 440 }, "43" }, { "Reginald Holmsby", { 16591 }, "38" }, { "Ambershard Destroyer", { 405 }, "42-43" } }, dropCount = 318, world = true, objects = { { "Captain's Chest", { 440 } }, { "Large Darkwood Chest", { 1337 } } } },  -- Pattern: Red Mageweave Pants
    [10311] = { spell = 12064, vendors = { { "Mahu", { 1638 }, "H" }, { "Elynna", { 1657 }, "A" } } },  -- Pattern: Orange Martial Shirt
    [10312] = { spell = 12066, drops = { { "Hurley", { 16591 }, "36" }, { "Maraudine Khan Advisor", { 405 }, "38-39" }, { "Mosh'Ogg Lord", { 33 }, "45" } }, dropCount = 309, world = true, objects = { { "Captain's Chest", { 440 } }, { "Large Mithril Bound Chest", { 28 } } } },  -- Pattern: Red Mageweave Gloves
    [10314] = { spell = 12075, vendors = { { "Borya", { 1637 }, "H" }, { "Outfitter Eric", { 1537 }, "A" } } },  -- Pattern: Lavender Mageweave Shirt
    [10315] = { spell = 12078, drops = { { "Kargra the Blind", { 16591 }, "46" }, { "Stromgarde Cavalryman", { 45 }, "36-37" }, { "Ambereye Reaver", { 405 }, "41-42" } }, dropCount = 363, world = true, objects = { { "Large Solid Chest", { 28 } }, { "Large Mithril Bound Chest", {  } } } },  -- Pattern: Red Mageweave Shoulders
    [10316] = { spell = 12047, drops = { { "Haren Swifthoof", { 38 }, "19-21" }, { "Caedakar the Vicious", { 331, 148 }, "24" }, { "Gravelflint Geomancer", { 148 }, "20-21" } }, dropCount = 300, world = true, objects = { { "Alliance Strongbox", { 17 } }, { "Large Iron Bound Chest", {  } } } },  -- Pattern: Colorful Kilt
    [10317] = { spell = 12080, vendors = { { "Borya", { 1637 }, "H" }, { "Outfitter Eric", { 1537 }, "A" } } },  -- Pattern: Pink Mageweave Shirt
    [10318] = { spell = 12081, vendors = { { "Cowardly Crosby", { 33 }, "AH" } }, drops = { { "Bloodsail Swabby", { 33 }, "43-44" } } },  -- Pattern: Admiral's Hat
    [10320] = { spell = 12084, drops = { { "Twilight Idolater", { 51 }, "49-51" }, { "Emerald Ooze", { 47 }, "46-47" }, { "Kargra the Blind", { 16591 }, "46" } }, dropCount = 346, world = true, objects = { { "Captain's Chest", { 440 } }, { "Ancient Treasure", {  } } } },  -- Pattern: Red Mageweave Headband
    [10321] = { spell = 12085, vendors = { { "Millie Gregorian", { 1497 }, "H" }, { "Outfitter Eric", { 1537 }, "A" } } },  -- Pattern: Tuxedo Shirt
    [10323] = { spell = 12089, vendors = { { "Millie Gregorian", { 1497 }, "H" }, { "Outfitter Eric", { 1537 }, "A" } } },  -- Pattern: Tuxedo Pants
    [10325] = { spell = 12091, vendors = { { "Alexandra Bolero", { 1519 }, "A" }, { "Mahu", { 1638 }, "H" } } },  -- Pattern: White Wedding Dress
    [10326] = { spell = 12093, vendors = { { "Millie Gregorian", { 1497 }, "H" }, { "Outfitter Eric", { 1537 }, "A" } } },  -- Pattern: Tuxedo Jacket
    [10463] = { spell = 12086, quests = { { "The Undermarket", 3402, 0, 50, 3 } } },  -- Pattern: Shadoweave Mask
    [10728] = { spell = 3873, vendors = { { "Narkk", { 33 }, "AH" } } },  -- Pattern: Black Swashbuckler's Shirt
    [14466] = { spell = 18403, drops = { { "Ysondre", { 10, 47 }, "9999" }, { "Lethon", { 10, 47 }, "9999" }, { "Lord Kazzak", { 4 }, "9999" } }, dropCount = 153, world = true, objects = { { "Dark Coffer", { 1584 } }, { "Arena Treasure Chest", { 33 } } } },  -- Pattern: Frostweave Tunic
    [14467] = { spell = 18404, drops = { { "Lethon", { 10, 47 }, "9999" }, { "Taerar", { 10, 47 }, "9999" }, { "Ysondre", { 10, 47 }, "9999" } }, dropCount = 279, world = true, objects = { { "Solid Chest", { 46, 16 } }, { "Solid Chest", { 47, 16 } } } },  -- Pattern: Frostweave Robe
    [14468] = { spell = 18405, vendors = { { "Qia", { 618 }, "AH" } }, drops = { { "Ice Thistle Yeti", { 618 }, "55-56" } } },  -- Pattern: Runecloth Bag
    [14469] = { spell = 18406, vendors = { { "Darnall", { 493 }, "AH" } } },  -- Pattern: Runecloth Robe
    [14470] = { spell = 18407, drops = { { "Ysondre", { 10, 47 }, "9999" }, { "Emeriss", { 10, 47 }, "9999" }, { "Lethon", { 10, 47 }, "9999" } }, dropCount = 270, world = true, objects = { { "Arena Treasure Chest", { 33 } }, { "Large Solid Chest", { 2597 } } } },  -- Pattern: Runecloth Tunic
    [14471] = { spell = 18408, drops = { { "Twilight Fire Guard", { 51 }, "48-49" } } },  -- Pattern: Cindercloth Vest
    [14472] = { spell = 18409, vendors = { { "Darnall", { 493 }, "AH" } } },  -- Pattern: Runecloth Cloak
    [14473] = { spell = 18410, drops = { { "Lingering Highborne", { 16 }, "48-50" } } },  -- Pattern: Ghostweave Belt
    [14474] = { spell = 18411, drops = { { "Ysondre", { 10, 47 }, "9999" }, { "Taerar", { 10, 47 }, "9999" }, { "Lord Kazzak", { 4 }, "9999" } }, dropCount = 270, world = true, objects = { { "Dark Coffer", { 1584 } }, { "Solid Chest", { 46, 16 } } } },  -- Pattern: Frostweave Gloves
    [14476] = { spell = 18412, drops = { { "Twilight Fire Guard", { 51 }, "48-49" } } },  -- Pattern: Cindercloth Gloves
    [14477] = { spell = 18413, drops = { { "Lingering Highborne", { 16 }, "48-50" }, { "Unseen Servant", { 139 }, "55-56" } } },  -- Pattern: Ghostweave Gloves
    [14478] = { spell = 18414, drops = { { "Emeriss", { 10, 47 }, "9999" }, { "Taerar", { 10, 47 }, "9999" }, { "Azuregos", { 16, 15532 }, "9999" } }, dropCount = 258, world = true, objects = { { "Dark Coffer", { 1584 } }, { "Large Solid Chest", { 2597 } } } },  -- Pattern: Brightcloth Robe
    [14479] = { spell = 18415, drops = { { "Taerar", { 10, 47 }, "9999" }, { "Lord Kazzak", { 4 }, "9999" }, { "Azuregos", { 16, 15532 }, "9999" } }, dropCount = 275, world = true, objects = { { "Large Solid Chest", { 28 } }, { "Large Solid Chest", { 2597 } } } },  -- Pattern: Brightcloth Gloves
    [14480] = { spell = 18416, drops = { { "Unseen Servant", { 139 }, "55-56" } } },  -- Pattern: Ghostweave Vest
    [14481] = { spell = 18417, vendors = { { "Qia", { 618 }, "AH" } } },  -- Pattern: Runecloth Gloves
    [14482] = { spell = 18418, drops = { { "Thaurissan Firewalker", { 46 }, "53-55" } } },  -- Pattern: Cindercloth Cloak
    [14483] = { spell = 18419, vendors = { { "Lorelae Wintersong", { 493 }, "AH" } } },  -- Pattern: Felcloth Pants
    [14484] = { spell = 18420, drops = { { "Zin'aka", { 16550 }, "" }, { "Emeriss", { 10, 47 }, "9999" }, { "Ysondre", { 10, 47 }, "9999" } }, dropCount = 260, world = true, objects = { { "Large Solid Chest", { 28 } }, { "Large Solid Chest", { 2597 } } } },  -- Pattern: Brightcloth Cloak
    [14485] = { spell = 18421, drops = { { "Dark Summoner", { 139 }, "55-56" } } },  -- Pattern: Wizardweave Leggings
    [14486] = { spell = 18422, drops = { { "Overmaster Pyron", { 51 }, "52" } } },  -- Pattern: Cloak of Fire
    [14488] = { spell = 18423, vendors = { { "Darnall", { 493 }, "AH" } } },  -- Pattern: Runecloth Boots
    [14489] = { spell = 18424, drops = { { "Ysondre", { 10, 47 }, "9999" }, { "Azuregos", { 16, 15532 }, "9999" }, { "Taerar", { 10, 47 }, "9999" } }, dropCount = 263, world = true, objects = { { "Dark Coffer", { 1584 } }, { "Large Solid Chest", { 2597 } } } },  -- Pattern: Frostweave Pants
    [14490] = { spell = 18434, drops = { { "Thaurissan Firewalker", { 46 }, "53-55" } } },  -- Pattern: Cindercloth Pants
    [14491] = { spell = 18438, drops = { { "Lord Kazzak", { 4 }, "9999" }, { "Lethon", { 10, 47 }, "9999" }, { "Emeriss", { 10, 47 }, "9999" } }, dropCount = 257, world = true, objects = { { "Large Solid Chest", { 2597 } }, { "Dark Coffer", { 1584 } } } },  -- Pattern: Runecloth Pants
    [14492] = { spell = 18437, drops = { { "Azuregos", { 16, 15532 }, "9999" }, { "Emeriss", { 10, 47 }, "9999" }, { "Ysondre", { 10, 47 }, "9999" } }, dropCount = 269, world = true, objects = { { "Large Mithril Bound Chest", { 1583 } }, { "Dark Coffer", { 1584 } } } },  -- Pattern: Felcloth Boots
    [14493] = { spell = 18436, drops = { { "Cobalt Mageweaver", { 618 }, "57-58" } } },  -- Pattern: Robe of Winter Night
    [14494] = { spell = 18439, drops = { { "Highlord Mastrogonde", { 51 }, "51" }, { "Emeriss", { 10, 47 }, "9999" }, { "Ysondre", { 10, 47 }, "9999" } }, dropCount = 290, world = true, objects = { { "Large Solid Chest", { 2597 } }, { "Large Mithril Bound Chest", { 1583 } } } },  -- Pattern: Brightcloth Pants
    [14495] = { spell = 18441, drops = { { "Spectral Citizen", { 2017 }, "55-56" } } },  -- Pattern: Ghostweave Pants
    [14496] = { spell = 18442, drops = { { "Commander Mulfort", { 2597 }, "61" }, { "Condemned Monk", { 267 }, "58-59" }, { "Emeriss", { 10, 47 }, "9999" } }, dropCount = 260, world = true, objects = { { "Large Mithril Bound Chest", { 1583 } }, { "Dark Coffer", { 1584 } } } },  -- Pattern: Felcloth Hood
    [14497] = { spell = 18440, drops = { { "Taerar", { 10, 47 }, "9999" }, { "Azuregos", { 16, 15532 }, "9999" }, { "Emeriss", { 10, 47 }, "9999" } }, dropCount = 46, world = true, objects = { { "Large Solid Chest", { 2597 } }, { "Large Mithril Bound Chest", { 1583 } } } },  -- Pattern: Mooncloth Leggings
    [14498] = { spell = 18444, drops = { { "Lethon", { 10, 47 }, "9999" }, { "Azuregos", { 16, 15532 }, "9999" }, { "Emeriss", { 10, 47 }, "9999" } }, dropCount = 250, world = true, objects = { { "Large Solid Chest", { 2597 } }, { "Solid Chest", { 139, 616 } } } },  -- Pattern: Runecloth Headband
    [14499] = { spell = 18445, drops = { { "Hive'Ashi Defender", { 1377 }, "58-59" }, { "Blackhand Thug", { 1583 }, "60" }, { "Lethon", { 10, 47 }, "9999" } }, dropCount = 272, world = true, objects = { { "Large Mithril Bound Chest", { 1583 } }, { "Large Solid Chest", { 2597 } } } },  -- Pattern: Mooncloth Bag
    [14500] = { spell = 18446, drops = { { "Dark Caster", { 139 }, "56-57" } } },  -- Pattern: Wizardweave Robe
    [14501] = { spell = 18447, drops = { { "Ysondre", { 10, 47 }, "9999" }, { "Azuregos", { 16, 15532 }, "9999" }, { "Lethon", { 10, 47 }, "9999" } }, dropCount = 47, world = true },  -- Pattern: Mooncloth Vest
    [14504] = { spell = 18449, drops = { { "Wing Commander Mulverick", { 2597 }, "60" }, { "Crimson Courier", { 139 }, "60" }, { "Captain Galvangar", { 2597 }, "61" } }, dropCount = 312, world = true, objects = { { "Large Mithril Bound Chest", { 1583 } }, { "Dark Coffer", { 1584 } } } },  -- Pattern: Runecloth Shoulders
    [14505] = { spell = 18450, drops = { { "Dark Caster", { 139 }, "56-57" } } },  -- Pattern: Wizardweave Turban
    [14506] = { spell = 18451, drops = { { "Shade of Ambermoon", { 1377 }, "58" }, { "Frostwolf Legionnaire", { 2597 }, "57" }, { "Ysondre", { 10, 47 }, "9999" } }, dropCount = 312, world = true, objects = { { "Large Solid Chest", { 2597 } }, { "Dark Coffer", { 1584 } } } },  -- Pattern: Felcloth Robe
    [14507] = { spell = 18448, drops = { { "Lethon", { 10, 47 }, "9999" }, { "Taerar", { 10, 47 }, "9999" }, { "Azuregos", { 16, 15532 }, "9999" } }, dropCount = 44, world = true, objects = { { "Large Mithril Bound Chest", { 1583 } }, { "Large Solid Chest", { 2597 } } } },  -- Pattern: Mooncloth Shoulders
    [14508] = { spell = 18453, drops = { { "Lieutenant Vol'talar", { 2597 }, "59" }, { "Lethon", { 10, 47 }, "9999" }, { "Ysondre", { 10, 47 }, "9999" } }, dropCount = 314, world = true, objects = { { "Large Mithril Bound Chest", { 1583 } }, { "Dark Coffer", { 1584 } } } },  -- Pattern: Felcloth Shoulders
    [14509] = { spell = 18452, drops = { { "Ysondre", { 10, 47 }, "9999" }, { "Azuregos", { 16, 15532 }, "9999" }, { "Taerar", { 10, 47 }, "9999" } }, dropCount = 26 },  -- Pattern: Mooncloth Circlet
    [14510] = { spell = 18455, drops = { { "Taerar", { 10, 47 }, "9999" }, { "Ysondre", { 10, 47 }, "9999" }, { "Emeriss", { 10, 47 }, "9999" } }, dropCount = 35, world = true },  -- Pattern: Bottomless Bag
    [14511] = { spell = 18454, drops = { { "Lethon", { 10, 47 }, "9999" }, { "Taerar", { 10, 47 }, "9999" }, { "Azuregos", { 16, 15532 }, "9999" } }, dropCount = 24 },  -- Pattern: Gloves of Spell Mastery
    [14512] = { spell = 18456, drops = { { "Grand Crusader Dathrohan", { 2017 }, "62" }, { "Balnazzar", { 2017 }, "" } } },  -- Pattern: Truefaith Vestments
    [14513] = { spell = 18457, drops = { { "Firebrand Pyromancer", { 1583 }, "57-58" } } },  -- Pattern: Robe of the Archmage
    [14514] = { spell = 18458, drops = { { "Darkmaster Gandling", { 2057 }, "61" } } },  -- Pattern: Robe of the Void
    [14526] = { spell = 18560, vendors = { { "Qia", { 618 }, "AH" } } },  -- Pattern: Mooncloth
    [14627] = { spell = 3869, vendors = { { "Danielle Zipstitch", { 10 }, "A" } } },  -- Pattern: Bright Yellow Shirt
    [14630] = { spell = 3857, vendors = { { "Xizk Goodstitch", { 33 }, "A" }, { "Super-Seller 680", { 405 }, "AH" } } },  -- Pattern: Enchanter's Cowl
    [17017] = { spell = 20848, rep = { "Thorium Brotherhood", "H" }, vendors = { { "Lokhtos Darkbargainer", { 1584 }, "AH" } } },  -- Pattern: Flarecore Mantle
    [17018] = { spell = 20849, rep = { "Thorium Brotherhood", "F" }, vendors = { { "Lokhtos Darkbargainer", { 1584 }, "AH" } } },  -- Pattern: Flarecore Gloves
    [17724] = { spell = 21945, objects = { { "Smokywood Pastures Special Gift", {  } }, { "Ticking Present", {  } } } },  -- Pattern: Green Holiday Shirt
    [18265] = { spell = 22759, drops = { { "Golemagg the Incinerator", { 2717 }, "9999" }, { "Garr", { 2717 }, "9999" }, { "Baron Geddon", { 2717 }, "9999" } }, dropCount = 7 },  -- Pattern: Flarecore Wraps
    [18414] = { spell = 22866, objects = { { "Knot Thimblejack's Cache", { 2557 } } } },  -- Pattern: Belt of the Archmage
    [18415] = { spell = 22867, objects = { { "Knot Thimblejack's Cache", { 2557 } } } },  -- Pattern: Felcloth Gloves
    [18416] = { spell = 22868, objects = { { "Knot Thimblejack's Cache", { 2557 } } } },  -- Pattern: Inferno Gloves
    [18417] = { spell = 22869, objects = { { "Knot Thimblejack's Cache", { 2557 } } } },  -- Pattern: Mooncloth Gloves
    [18418] = { spell = 22870, objects = { { "Knot Thimblejack's Cache", { 2557 } } } },  -- Pattern: Cloak of Warding
    [18487] = { spell = 22902, vendors = { { "Shen'dralar Provisioner", { 2557 }, "AH" } }, drops = { { "Wildspawn Hellcaller", { 2557 }, "56-57" } } },  -- Pattern: Mooncloth Robe
    [19215] = { spell = 23662, rep = { "Timbermaw Hold", "H" }, vendors = { { "Meilosh", { 361 }, "AH" } } },  -- Pattern: Wisdom of the Timbermaw
    [19216] = { spell = 23664, rep = { "Argent Dawn", "H" }, vendors = { { "Argent Quartermaster Hasana", { 85 }, "AH" }, { "Argent Quartermaster Lightspark", { 28 }, "AH" }, { "Quartermaster Miranda Breechlock", { 139 }, "AH" } } },  -- Pattern: Argent Boots
    [19217] = { spell = 23665, rep = { "Argent Dawn", "R" }, vendors = { { "Argent Quartermaster Hasana", { 85 }, "AH" }, { "Argent Quartermaster Lightspark", { 28 }, "AH" }, { "Quartermaster Miranda Breechlock", { 139 }, "AH" } } },  -- Pattern: Argent Shoulders
    [19218] = { spell = 23663, rep = { "Timbermaw Hold", "R" }, vendors = { { "Meilosh", { 361 }, "AH" } } },  -- Pattern: Mantle of the Timbermaw
    [19219] = { spell = 23666, rep = { "Thorium Brotherhood", "H" }, vendors = { { "Lokhtos Darkbargainer", { 1584 }, "AH" } } },  -- Pattern: Flarecore Robe
    [19220] = { spell = 23667, rep = { "Thorium Brotherhood", "R" }, vendors = { { "Lokhtos Darkbargainer", { 1584 }, "AH" } } },  -- Pattern: Flarecore Leggings
    [19764] = { spell = 24091, rep = { "Zandalar Tribe", "R" }, vendors = { { "Rin'wosho the Trader", { 33 }, "AH" } } },  -- Pattern: Bloodvine Vest
    [19765] = { spell = 24092, rep = { "Zandalar Tribe", "H" }, vendors = { { "Rin'wosho the Trader", { 33 }, "AH" } } },  -- Pattern: Bloodvine Leggings
    [19766] = { spell = 24093, rep = { "Zandalar Tribe", "F" }, vendors = { { "Rin'wosho the Trader", { 33 }, "AH" } } },  -- Pattern: Bloodvine Boots
    [20546] = { spell = 24901, objects = { { "Decoded True Believer Clippings", {  } } } },  -- Pattern: Runed Stygian Leggings
    [20547] = { spell = 24903, objects = { { "Decoded True Believer Clippings", {  } } } },  -- Pattern: Runed Stygian Boots
    [20548] = { spell = 24902, objects = { { "Decoded True Believer Clippings", {  } } } },  -- Pattern: Runed Stygian Belt
    [21358] = { spell = 26085, vendors = { { "Vizzklick", { 440 }, "AH" }, { "Stitch Pinwizzle", { 16591 }, "AH" } } },  -- Pattern: Soul Pouch
    [21371] = { spell = 26087, drops = { { "Lord Kazzak", { 4 }, "9999" }, { "Garr", { 2717 }, "9999" }, { "Baron Geddon", { 2717 }, "9999" } }, dropCount = 8 },  -- Pattern: Core Felcloth Bag
    [21722] = { spell = 26403, quests = { { "Festive Recipes", 8878, 0, 60, 3 } } },  -- Pattern: Festival Dress
    [21723] = { spell = 26407, quests = { { "Festive Recipes", 8878, 0, 60, 3 } } },  -- Pattern: Festival Suit
    [22307] = { spell = 27658, vendors = { { "Jessara Cordell", { 1519 }, "A" }, { "Nata Dawnstrider", { 1638 }, "H" }, { "Kithas", { 1637 }, "H" }, { "Vaean", { 1657 }, "A" } } },  -- Pattern: Enchanted Mageweave Pouch
    [22308] = { spell = 27659, vendors = { { "Lokhtos Darkbargainer", { 1584 }, "AH" }, { "Kania", { 1377 }, "AH" } } },  -- Pattern: Enchanted Runecloth Bag
    [22309] = { spell = 27660, drops = { { "Magister Kalendris", { 2557 }, "60" } } },  -- Pattern: Big Bag of Enchantment
    [22310] = { spell = 27724, rep = { "Cenarion Circle", "F" }, vendors = { { "Mishta", { 1377 }, "AH" } } },  -- Pattern: Cenarion Herb Bag
    [22312] = { spell = 27725, rep = { "Cenarion Circle", "R" }, vendors = { { "Mishta", { 1377 }, "AH" } } },  -- Pattern: Satchel of Cenarius
    [22683] = { spell = 28210, rep = { "Cenarion Circle", "R" }, vendors = { { "Mishta", { 1377 }, "AH" } } },  -- Pattern: Gaea's Embrace
    [22772] = { spell = 28482, rep = { "Cenarion Circle", "F" }, vendors = { { "Mishta", { 1377 }, "AH" } } },  -- Pattern: Sylvan Shoulders
    [22773] = { spell = 28481, rep = { "Cenarion Circle", "H" }, vendors = { { "Mishta", { 1377 }, "AH" } } },  -- Pattern: Sylvan Crown
    [22774] = { spell = 28480, rep = { "Cenarion Circle", "R" }, vendors = { { "Mishta", { 1377 }, "AH" } } },  -- Pattern: Sylvan Vest
    [215149] = { spell = 435610, vendors = { { "Ziri \"The Wrench\" Littlesprocket", { 721 }, "AH" } } },  -- Pattern: Gneuro-Linked Arcano-Filament Monocle
    [215368] = { spell = 435827, vendors = { { "Ziri \"The Wrench\" Littlesprocket", { 721 }, "AH" } } },  -- Pattern: Hyperconductive Arcano-Filament
    [238300] = { spell = 1224609, note = "SCARLET_ENCLAVE" },  -- Pattern: Scarlet Augur's Vestments
    [253665] = { spell = 1257013, vendors = { { "Alexandra Bolero", { 1519 }, "A" }, { "Jennabink Powerseam", { 11 }, "A" }, { "Rann Flamespinner", { 38 }, "A" }, { "Lohgan Eva", { 10 }, "A" } } },  -- Pattern: Linen Reagent Bag
    [253668] = { spell = 1257017, vendors = { { "Alexandra Bolero", { 1519 }, "A" }, { "Jennabink Powerseam", { 11 }, "A" }, { "Rann Flamespinner", { 38 }, "A" }, { "Lohgan Eva", { 10 }, "A" } } },  -- Pattern: Woolen Reagent Bag
    [253890] = { spell = 1257370, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Pristine Boots
    [253892] = { spell = 1257371, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Silky Boots
    [253894] = { spell = 1257372, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Flame Boots
    [253896] = { spell = 1257373, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Shadow Boots
    [253898] = { spell = 1257374, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Pearly Boots
    [253900] = { spell = 1257375, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Shining Boots
    [253902] = { spell = 1257376, drops = { { "Fel Steed", { 209 }, "19-20" }, { "Shadow Charger", { 209 }, "20-21" }, { "Miner Johnson", { 1581 }, "19" } }, dropCount = 18 },  -- Pattern: Filigreed Pristine Gown
    [253904] = { spell = 1257377, drops = { { "Fel Steed", { 209 }, "19-20" }, { "Shadow Charger", { 209 }, "20-21" }, { "Jergosh the Invoker", { 2437 }, "16" } }, dropCount = 19 },  -- Pattern: Filigreed Silky Gown
    [253906] = { spell = 1257378, drops = { { "Fel Steed", { 209 }, "19-20" }, { "Shadow Charger", { 209 }, "20-21" }, { "Deviate Faerie Dragon", { 718 }, "20" } }, dropCount = 19 },  -- Pattern: Filigreed Flame Gown
    [253908] = { spell = 1257379, drops = { { "Fel Steed", { 209 }, "19-20" }, { "Miner Johnson", { 1581 }, "19" }, { "Shadow Charger", { 209 }, "20-21" } }, dropCount = 19 },  -- Pattern: Filigreed Shadow Gown
    [253910] = { spell = 1257380, drops = { { "Deviate Faerie Dragon", { 718 }, "20" }, { "Fel Steed", { 209 }, "19-20" }, { "Miner Johnson", { 1581 }, "19" } }, dropCount = 19 },  -- Pattern: Filigreed Pearly Gown
    [253912] = { spell = 1257381, drops = { { "Fel Steed", { 209 }, "19-20" }, { "Oggleflint", { 2437 }, "16" }, { "Lord Cobrahn", { 718 }, "20" } }, dropCount = 18 },  -- Pattern: Filigreed Shining Gown
    [253914] = { spell = 1257382, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Pristine Gloves
    [253916] = { spell = 1257383, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Silky Gloves
    [253918] = { spell = 1257384, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Flame Gloves
    [253920] = { spell = 1257385, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Shadow Gloves
    [253922] = { spell = 1257386, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Pearly Gloves
    [253924] = { spell = 1257387, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Shining Gloves
    [253926] = { spell = 1257388, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Pristine Sash
    [253928] = { spell = 1257389, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Silky Sash
    [253930] = { spell = 1257390, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Flame Sash
    [253932] = { spell = 1257391, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Shadow Sash
    [253934] = { spell = 1257392, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Pearly Sash
    [253936] = { spell = 1257393, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Shining Sash
    [253938] = { spell = 1257394, drops = { { "Shadow Charger", { 209 }, "20-21" }, { "Wolf Master Nandos", { 209 }, "25" }, { "Lord Pythas", { 718 }, "21" } }, dropCount = 18 },  -- Pattern: Filigreed Pristine Leggings
    [253940] = { spell = 1257395, drops = { { "Shadow Charger", { 209 }, "20-21" }, { "Deathsworn Captain", { 209 }, "25" }, { "Verdan the Everliving", { 718 }, "21" } }, dropCount = 18 },  -- Pattern: Filigreed Silky Leggings
    [253942] = { spell = 1257396, drops = { { "Shadow Charger", { 209 }, "20-21" }, { "Odo the Blindwatcher", { 209 }, "24" }, { "Skum", { 718 }, "21" } }, dropCount = 18 },  -- Pattern: Filigreed Flame Leggings
    [253944] = { spell = 1257397, drops = { { "Shadow Charger", { 209 }, "20-21" }, { "Commander Springvale", { 209 }, "24" }, { "Fenrus the Devourer", { 209 }, "25" } }, dropCount = 18 },  -- Pattern: Filigreed Shadow Leggings
    [253946] = { spell = 1257398, drops = { { "Shadow Charger", { 209 }, "20-21" }, { "Commander Springvale", { 209 }, "24" }, { "Baron Silverlaine", { 209 }, "24" } }, dropCount = 19 },  -- Pattern: Filigreed Pearly Leggings
    [253948] = { spell = 1257399, drops = { { "Shadow Charger", { 209 }, "20-21" }, { "Lady Sarevess", { 719 }, "25" }, { "Deathsworn Captain", { 209 }, "25" } }, dropCount = 18 },  -- Pattern: Filigreed Shining Leggings
    [253950] = { spell = 1257400, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Pristine Circlet
    [253952] = { spell = 1257401, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Silky Circlet
    [253954] = { spell = 1257402, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Flame Circlet
    [253956] = { spell = 1257403, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Shadow Circlet
    [253958] = { spell = 1257404, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Pearly Circlet
    [253960] = { spell = 1257405, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Shining Circlet
    [253962] = { spell = 1257406, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Pristine Gown
    [253964] = { spell = 1257407, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Silky Gown
    [253966] = { spell = 1257408, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Flame Gown
    [253968] = { spell = 1257409, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Shadow Gown
    [253970] = { spell = 1257410, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Pearly Gown
    [253972] = { spell = 1257411, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Shining Gown
    [253974] = { spell = 1257412, vendors = { { "Molkar", { 405 }, "AH" }, { "Gorhak", { 405 }, "AH" } }, quests = { { "I Need a Tailor", 92814, 405, 35, 3 } } },  -- Pattern: Silk Reagent Bag
    [253976] = { spell = 1257413, drops = { { "Ironspine", { 796 }, "33" }, { "Fallen Champion", { 796 }, "33" }, { "Old Serra'kis", { 719 }, "26" } }, dropCount = 30, world = true },  -- Pattern: Filigreed Pristine Circlet
    [253978] = { spell = 1257414, drops = { { "Azshir the Sleepless", { 796 }, "33" }, { "Crowd Pummeler 9-60", { 721 }, "32" }, { "Dark Iron Ambassador", { 721 }, "33-41" } }, dropCount = 31, world = true },  -- Pattern: Filigreed Silky Circlet
    [253980] = { spell = 1257415, drops = { { "Bruegal Ironknuckle", { 717 }, "26" }, { "Blind Hunter", { 491 }, "32" }, { "Kam Deepfury", { 717 }, "27" } }, dropCount = 29 },  -- Pattern: Filigreed Flame Circlet
    [253982] = { spell = 1257416, drops = { { "Blind Hunter", { 491 }, "32" }, { "Ironspine", { 796 }, "33" }, { "Overlord Ramtusk", { 491 }, "32" } }, dropCount = 31, world = true },  -- Pattern: Filigreed Shadow Circlet
    [253984] = { spell = 1257417, drops = { { "Crowd Pummeler 9-60", { 721 }, "32" }, { "Ironspine", { 796 }, "33" }, { "Blind Hunter", { 491 }, "32" } }, dropCount = 30, world = true },  -- Pattern: Filigreed Pearly Circlet
    [253986] = { spell = 1257418, drops = { { "Fallen Champion", { 796 }, "33" }, { "Ironspine", { 796 }, "33" }, { "Hamhock", { 717 }, "28" } }, dropCount = 31, world = true },  -- Pattern: Filigreed Shining Circlet
    [253988] = { spell = 1257419, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Pristine Leggings
    [253990] = { spell = 1257420, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Silky Leggings
    [253992] = { spell = 1257421, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Flame Leggings
    [253994] = { spell = 1257422, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Shadow Leggings
    [253996] = { spell = 1257423, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Pearly Leggings
    [253998] = { spell = 1257424, favor = { 30 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Shining Leggings
    [254000] = { spell = 1257425, drops = { { "Gravelsnout Surveyor", { 400 }, "29-30" } } },  -- Pattern: Earthen Leggings
    [254014] = { spell = 1257432, drops = { { "Witherbark Troll", { 45 }, "30-31" } } },  -- Pattern: Earthen Silk Slippers
    [254016] = { spell = 1257433, drops = { { "Slitherblade Sea Witch", { 405 }, "35-36" } } },  -- Pattern: Earthen Silk Hood
    [254018] = { spell = 1257434, drops = { { "Bloodscalp Mystic", { 33 }, "34-35" } } },  -- Pattern: Earthen Silk Gloves
    [254020] = { spell = 1257435, drops = { { "Mirefin Murloc", { 15 }, "35-36" } } },  -- Pattern: Earthen Silk Cuffs
    [254022] = { spell = 1257436, drops = { { "Saltscale Oracle", { 33 }, "36-37" } } },  -- Pattern: Gilded Handwraps
    [254024] = { spell = 1257437, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Frothing Handwraps
    [254026] = { spell = 1257438, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Fiery Handwraps
    [254028] = { spell = 1257439, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Black Handwraps
    [254030] = { spell = 1257440, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Golden Handwraps
    [254032] = { spell = 1257441, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Radiant Handwraps
    [254034] = { spell = 1257442, drops = { { "Dustbelcher Mystic", { 3 }, "36-37" } } },  -- Pattern: Earthen Silk Shoulders
    [254036] = { spell = 1257443, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Mageweave Reagent Bag
    [254038] = { spell = 1257444, drops = { { "Ragglesnout", { 722 }, "40" }, { "Amnennar the Coldbringer", { 722 }, "41" }, { "Revelosh", { 1337 }, "40" } }, dropCount = 25 },  -- Pattern: Gilded Cord
    [254040] = { spell = 1257445, drops = { { "Dustwraith", { 1176 }, "45" }, { "Sandarr Dunereaver", { 1176 }, "45" }, { "Herod", { 796 }, "40" } }, dropCount = 24 },  -- Pattern: Frothing Cord
    [254042] = { spell = 1257446, drops = { { "Grimlok", { 1337 }, "45" }, { "Baelog", { 1337 }, "41" }, { "Eric \"The Swift\"", { 1337 }, "40" } }, dropCount = 24 },  -- Pattern: Fiery Cord
    [254044] = { spell = 1257447, drops = { { "Herod", { 796 }, "40" }, { "Glutton", { 722 }, "40" }, { "High Inquisitor Fairbanks", { 796 }, "40" } }, dropCount = 25 },  -- Pattern: Black Cord
    [254046] = { spell = 1257448, drops = { { "Mordresh Fire Eye", { 722 }, "39" }, { "Baelog", { 1337 }, "41" }, { "Plaguemaw the Rotting", { 722 }, "40" } }, dropCount = 24 },  -- Pattern: Golden Cord
    [254048] = { spell = 1257449, drops = { { "Sandarr Dunereaver", { 1176 }, "45" }, { "Zerillis", { 1176 }, "45" }, { "Scarlet Commander Mograine", { 796 }, "42" } }, dropCount = 24 },  -- Pattern: Radiant Cord
    [254050] = { spell = 1257450, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Nethergeld Shoulders
    [254052] = { spell = 1257451, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Netherfroth Shoulders
    [254054] = { spell = 1257452, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Netherflame Shoulders
    [254056] = { spell = 1257453, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Netherpearl Shoulders
    [254058] = { spell = 1257454, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Nethershine Shoulders
    [254060] = { spell = 1257455, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Netherlight Shoulders
    [254062] = { spell = 1257456, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Nethergeld Cuffs
    [254064] = { spell = 1257457, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Netherfroth Cuffs
    [254066] = { spell = 1257458, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Netherflame Cuffs
    [254068] = { spell = 1257459, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Netherpearl Cuffs
    [254070] = { spell = 1257460, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Nethershine Cuffs
    [254072] = { spell = 1257461, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Netherlight Cuffs
    [254074] = { spell = 1257462, drops = { { "Haldarr Trickster", { 16 }, "45-47" } } },  -- Pattern: Ghostweave Cord
    [254076] = { spell = 1257463, drops = { { "Inferno Elemental", { 51 }, "47-49" } } },  -- Pattern: Earthenweave Gloves
    [254078] = { spell = 1257464, drops = { { "Vilebranch Soothsayer", { 47 }, "46-47" } } },  -- Pattern: Earthenweave Cord
    [254080] = { spell = 1257465, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Runecloth Reagent Bag
    [254082] = { spell = 1257466, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Gilded Waistcord
    [254084] = { spell = 1257467, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Frothing Waistcord
    [254086] = { spell = 1257468, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Fiery Waistcord
    [254088] = { spell = 1257469, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Black Waistcord
    [254090] = { spell = 1257470, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Golden Waistcord
    [254092] = { spell = 1257471, favor = { 60 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Radiant Waistcord
    [254094] = { spell = 1257472, drops = { { "Elder Rage Scar", { 357 }, "48-49" } } },  -- Pattern: Earthenweave Boots
    [254096] = { spell = 1257473, drops = { { "Hukku", { 1477 }, "52" }, { "Noxxion", { 2100 }, "48" }, { "Dreamscythe", { 1477 }, "53" } }, dropCount = 34, world = true },  -- Pattern: Gilded Gloves
    [254098] = { spell = 1257474, drops = { { "Hukku", { 1477 }, "52" }, { "Morphaz", { 1477 }, "52" }, { "Gahz'rilla", { 1176 }, "46" } }, dropCount = 33, world = true },  -- Pattern: Frothing Gloves
    [254100] = { spell = 1257475, drops = { { "Hukku", { 1477 }, "52" }, { "Landslide", { 2100 }, "50" }, { "Shade of Eranikus", { 1477 }, "55" } }, dropCount = 33, world = true },  -- Pattern: Fiery Gloves
    [254102] = { spell = 1257476, drops = { { "Plugger Spazzring", { 1584 }, "55" }, { "Dreamscythe", { 1477 }, "53" }, { "Hukku", { 1477 }, "52" } }, dropCount = 33, world = true },  -- Pattern: Black Gloves
    [254104] = { spell = 1257477, drops = { { "Hukku", { 1477 }, "52" }, { "Meshlok the Harvester", { 2100 }, "48" }, { "Dreamscythe", { 1477 }, "53" } }, dropCount = 34, world = true },  -- Pattern: Golden Gloves
    [254106] = { spell = 1257478, drops = { { "Hukku", { 1477 }, "52" }, { "Rotgrip", { 2100 }, "50" }, { "Hurley Blackbreath", { 1584 }, "55" } }, dropCount = 32, world = true },  -- Pattern: Radiant Gloves
    [254108] = { spell = 1257479, favor = { 90 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Gilded Sandals
    [254110] = { spell = 1257480, favor = { 90 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Frothing Sandals
    [254112] = { spell = 1257481, favor = { 90 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Fiery Sandals
    [254114] = { spell = 1257482, favor = { 90 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Black Sandals
    [254116] = { spell = 1257483, favor = { 90 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Golden Sandals
    [254118] = { spell = 1257484, favor = { 90 }, vendors = { { "Jim'bek", { 17 }, "H" }, { "Mivin Shadowweave", { 44 }, "A" } } },  -- Pattern: Radiant Sandals
    [254120] = { spell = 1257485, drops = { { "Skeletal Terror", { 28 }, "52-54" } } },  -- Pattern: Earthenweave Mantle
    [254122] = { spell = 1257486, drops = { { "Suffering Highborne", { 618 }, "54-55" } } },  -- Pattern: Earthenweave Vest
    [254124] = { spell = 1257487, vendors = { { "Pexmit", { 616 }, "AH" } }, quests = { { "Threading a Solution", 95769, 616, 57, 2 } } },  -- Pattern: Runecloth Cuffs
    [254126] = { spell = 1257488, drops = { { "Irontree Stomper", { 361 }, "52-53" } } },  -- Pattern: Earthenweave Leggings
    [254132] = { spell = 1257491, drops = { { "Tortured Druid", { 1377 }, "55-56" } } },  -- Pattern: Earthenweave Cuffs
    [254134] = { spell = 1257492, rep = { "Barkskin Burrow", "H" }, vendors = { { "Dala Fairmaw", { 616 }, "AH" } } },  -- Pattern: Mooncloth Reagent Bag
    [254136] = { spell = 1257493, drops = { { "Withered Protector", { 361 }, "55-56" } } },  -- Pattern: Ghostweave Hood
    [254138] = { spell = 1257494, drops = { { "Searing Ghoul", { 28 }, "55-56" } } },  -- Pattern: Earthenweave Crown
    [254140] = { spell = 1257495, drops = { { "Venom Belcher", { 2017 }, "60-61" } } },  -- Pattern: Bottomless Reagent Bag
    [273099] = { spell = 1263032, drops = { { "Unstable Sentinel", { 16544 }, "" } } },  -- Blueprint: Spinning Wheel
    [273124] = { spell = 1263080, drops = { { "Baroness Anastari", { 2017 }, "59" } } },  -- Blueprint: Loom
    [273972] = { spell = 1292941, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Manaflare Pants
    [273973] = { spell = 1292942, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Manaflare Gloves
    [273974] = { spell = 1292943, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Manaflare Mantle
    [273975] = { spell = 1292944, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Manaflare Boots
    [273988] = { spell = 1292957, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Pants of Conviction
    [273989] = { spell = 1292958, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Gloves of Conviction
    [273990] = { spell = 1292959, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Mantle of Conviction
    [273991] = { spell = 1292960, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Treads of Conviction
    [273992] = { spell = 1292961, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Leggings of Conviction
    [273993] = { spell = 1292962, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Handguards of Conviction
    [273994] = { spell = 1292963, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Pauldrons of Conviction
    [273995] = { spell = 1292964, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Boots of Conviction
    [274008] = { spell = 1292977, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Demonheart Leggings
    [274009] = { spell = 1292978, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Demonheart Gloves
    [274010] = { spell = 1292979, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Demonheart Spaulders
    [274011] = { spell = 1292980, vendors = { { "Aisarra Nightmeadow", { 616 }, "AH" } } },  -- Pattern: Demonheart Boots
    [275580] = { spell = 1297120, rep = { "Cenarion Circle", "F" }, vendors = { { "Mishta", { 1377 }, "AH" } } },  -- Pattern: Venomspew Gloves
    [275581] = { spell = 1297121, rep = { "Cenarion Circle", "H" }, vendors = { { "Mishta", { 1377 }, "AH" } } },  -- Pattern: Venomspew Cord
    [275582] = { spell = 1297122, rep = { "Cenarion Circle", "H" }, vendors = { { "Mishta", { 1377 }, "AH" } } },  -- Pattern: Venomspew Footpads
    [275583] = { spell = 1297123, rep = { "Cenarion Circle", "F" }, vendors = { { "Mishta", { 1377 }, "AH" } } },  -- Pattern: Swarmtender's Gloves
    [275584] = { spell = 1297124, rep = { "Cenarion Circle", "H" }, vendors = { { "Mishta", { 1377 }, "AH" } } },  -- Pattern: Swarmtender's Cord
    [275585] = { spell = 1297125, rep = { "Cenarion Circle", "H" }, vendors = { { "Mishta", { 1377 }, "AH" } } },  -- Pattern: Swarmtender's Footpads
    [276946] = { spell = 1301439, rep = { "Nightclaw Druids", "H" }, vendors = { { "Vayn Moongaze", { 16593 }, "AH" } } },  -- Pattern: Cloudy Stormsewn Vest
    [276947] = { spell = 1301440, rep = { "Nightclaw Druids", "F" }, vendors = { { "Vayn Moongaze", { 16593 }, "AH" } } },  -- Pattern: Cloudy Stormsewn Cuffs
    [276948] = { spell = 1301441, rep = { "Nightclaw Druids", "F" }, vendors = { { "Vayn Moongaze", { 16593 }, "AH" } } },  -- Pattern: Cloudy Stormsewn Handwraps
    [276949] = { spell = 1301442, rep = { "Nightclaw Druids", "F" }, vendors = { { "Vayn Moongaze", { 16593 }, "AH" } } },  -- Pattern: Cloudy Stormsewn Cord
    [276950] = { spell = 1301443, rep = { "Nightclaw Druids", "H" }, vendors = { { "Vayn Moongaze", { 16593 }, "AH" } } },  -- Pattern: Cloudy Stormsewn Leggings
    [276951] = { spell = 1301444, rep = { "Nightclaw Druids", "F" }, vendors = { { "Vayn Moongaze", { 16593 }, "AH" } } },  -- Pattern: Cloudy Stormsewn Shoes
    [276970] = { spell = 1301463, rep = { "Nightclaw Druids", "H" }, vendors = { { "Vayn Moongaze", { 16593 }, "AH" } } },  -- Pattern: Azure Stormsewn Vest
    [276971] = { spell = 1301464, rep = { "Nightclaw Druids", "F" }, vendors = { { "Vayn Moongaze", { 16593 }, "AH" } } },  -- Pattern: Azure Stormsewn Cuffs
    [276972] = { spell = 1301465, rep = { "Nightclaw Druids", "F" }, vendors = { { "Vayn Moongaze", { 16593 }, "AH" } } },  -- Pattern: Azure Stormsewn Handwraps
    [276973] = { spell = 1301466, rep = { "Nightclaw Druids", "F" }, vendors = { { "Vayn Moongaze", { 16593 }, "AH" } } },  -- Pattern: Azure Stormsewn Cord
    [276974] = { spell = 1301468, rep = { "Nightclaw Druids", "H" }, vendors = { { "Vayn Moongaze", { 16593 }, "AH" } } },  -- Pattern: Azure Stormsewn Leggings
    [276975] = { spell = 1301469, rep = { "Nightclaw Druids", "F" }, vendors = { { "Vayn Moongaze", { 16593 }, "AH" } } },  -- Pattern: Azure Stormsewn Shoes
    [276982] = { spell = 1301532, rep = { "Earthen Ring", "F" }, vendors = { { "Sutara Plainstalker", { 215 }, "H" } } },  -- Pattern: Cloudy Stormsewn Cowl
    [276983] = { spell = 1301533, rep = { "Earthen Ring", "F" }, vendors = { { "Sutara Plainstalker", { 215 }, "H" } } },  -- Pattern: Cloudy Stormsewn Epaulets
    [276990] = { spell = 1301540, rep = { "Kirin Tor", "F" }, vendors = { { "Archmage Alvareaux", { 16544 }, "A" } } },  -- Pattern: Azure Stormsewn Cowl
    [276991] = { spell = 1301541, rep = { "Kirin Tor", "F" }, vendors = { { "Archmage Alvareaux", { 16544 }, "A" } } },  -- Pattern: Azure Stormsewn Epaulets
    -- Materials
    [118] = { note = "MADE_ALCHEMY" },
    [929] = { note = "MADE_ALCHEMY" },
    [1210] = { note = "MINING" },
    [1529] = { note = "MINING" },
    [2318] = { note = "SKINNED" },
    [2319] = { note = "SKINNED" },
    [2320] = { note = "TRADE_SUPPLIER" },
    [2321] = { note = "TRADE_SUPPLIER" },
    [2324] = { note = "TRADE_SUPPLIER" },
    [2325] = { note = "TRADE_SUPPLIER" },
    [2455] = { note = "MADE_ALCHEMY" },
    [2589] = { note = "CLOTH_LINEN" },
    [2592] = { note = "CLOTH_WOOL" },
    [2604] = { note = "TRADE_SUPPLIER" },
    [2605] = { note = "TRADE_SUPPLIER" },
    [2842] = { note = "MINING" },
    [2996] = { note = "MADE_HERE" },
    [2997] = { note = "MADE_HERE" },
    [3182] = { note = "SPIDER" },
    [3383] = { note = "MADE_ALCHEMY" },
    [3577] = { note = "MINING" },
    [3824] = { note = "MADE_ALCHEMY" },
    [3827] = { note = "MADE_ALCHEMY" },
    [3829] = { note = "MADE_ALCHEMY" },
    [3864] = { note = "MINING" },
    [4234] = { note = "SKINNED" },
    [4291] = { note = "TRADE_SUPPLIER" },
    [4304] = { note = "SKINNED" },
    [4305] = { note = "MADE_HERE" },
    [4306] = { note = "CLOTH_SILK" },
    [4337] = { note = "SPIDER" },
    [4338] = { note = "CLOTH_MAGEWEAVE" },
    [4339] = { note = "MADE_HERE" },
    [4340] = { note = "TRADE_SUPPLIER" },
    [4341] = { note = "TRADE_SUPPLIER" },
    [4342] = { note = "TRADE_SUPPLIER" },
    [4470] = { note = "GENERAL_SUPPLIER" },
    [4589] = { note = "MOB_DROP" },
    [4625] = { note = "HERB" },
    [5498] = { note = "PEARL" },
    [5500] = { note = "PEARL" },
    [6037] = { note = "MINING" },
    [6048] = { note = "MADE_ALCHEMY" },
    [6260] = { note = "TRADE_SUPPLIER" },
    [6261] = { note = "TRADE_SUPPLIER" },
    [6371] = { note = "MADE_ALCHEMY" },
    [7067] = { note = "ELEMENTAL" },
    [7068] = { note = "ELEMENTAL" },
    [7069] = { note = "ELEMENTAL" },
    [7070] = { note = "ELEMENTAL" },
    [7071] = { note = "BLACKSMITH" },
    [7072] = { note = "MOB_DROP" },
    [7076] = { note = "ELEMENTAL" },
    [7077] = { note = "ELEMENTAL" },
    [7078] = { note = "ELEMENTAL" },
    [7079] = { note = "ELEMENTAL" },
    [7080] = { note = "ELEMENTAL" },
    [7082] = { note = "ELEMENTAL" },
    [7910] = { note = "MINING" },
    [7971] = { note = "PEARL" },
    [7972] = { note = "ELEMENTAL" },
    [8153] = { note = "HERB" },
    [8170] = { note = "SKINNED" },
    [8343] = { note = "TRADE_SUPPLIER" },
    [8831] = { note = "HERB" },
    [9210] = { note = "MADE_ALCHEMY" },
    [10285] = { note = "SPIDER" },
    [10286] = { note = "SPIDER" },
    [10290] = { note = "TRADE_SUPPLIER" },
    [11040] = { note = "HERB" },
    [11082] = { note = "ENCHANTING" },
    [11134] = { note = "ENCHANTING" },
    [11137] = { note = "ENCHANTING" },
    [11175] = { note = "ENCHANTING" },
    [11176] = { note = "ENCHANTING" },
    [11178] = { note = "ENCHANTING" },
    [12360] = { note = "MINING" },
    [12364] = { note = "MINING" },
    [12662] = { note = "MOB_DROP" },
    [12800] = { note = "MINING" },
    [12803] = { note = "ELEMENTAL" },
    [12804] = { note = "MOB_DROP" },
    [12808] = { note = "ELEMENTAL" },
    [12809] = { note = "MOB_DROP" },
    [12810] = { note = "LEATHER" },
    [12811] = { note = "MOB_DROP" },
    [12938] = { note = "MOB_DROP" },
    [13468] = { note = "HERB" },
    [13926] = { note = "PEARL" },
    [14047] = { note = "CLOTH_RUNECLOTH" },
    [14048] = { note = "MADE_HERE" },
    [14227] = { note = "SPIDER" },
    [14256] = { note = "FELCLOTH" },
    [14341] = { note = "TRADE_SUPPLIER" },
    [14342] = { note = "MADE_HERE" },
    [14343] = { note = "ENCHANTING" },
    [14344] = { note = "ENCHANTING" },
    [16203] = { note = "ENCHANTING" },
    [17010] = { note = "MOB_DROP" },
    [17011] = { note = "MOB_DROP" },
    [17012] = { note = "MOB_DROP" },
    [19726] = { note = "MOB_DROP" },
    [20520] = { note = "MOB_DROP" },
    [213369] = { note = "MOB_DROP" },
    [213372] = { note = "MOB_DROP" },
    [213378] = { note = "MOB_DROP" },
    [213379] = { note = "MADE_HERE" },
    [249391] = { note = "MINING" },
    [249409] = { note = "MADE_ALCHEMY" },
    [249427] = { note = "SKINNED" },
    [249428] = { note = "SKINNED" },
    [249429] = { note = "SKINNED" },
    [249430] = { note = "MADE_ALCHEMY" },
    [249431] = { note = "MADE_ALCHEMY" },
    [273131] = { note = "CAMP_REAGENT" },
    [274030] = { note = "CAMP_REAGENT" },
}

-- Tailoring trainers (Wowhead "Tailoring Overview" guide for Forever, 21
-- November 2026): name, area ID, side, and the highest skill cap they teach.
-- In Forever a trainer teaches every rank below its own: Journeyman trainers
-- teach Apprentice (75), Expert trainers up to Journeyman (150), Artisan
-- trainers up to Expert (225) and Master trainers up to Artisan (300).
ns.TRAINERS = {
    { "Eldrin", 12, "A", 75 },
    { "Grondal Moonbreeze", 148, "A", 75 },
    { "Lawrence Schneider", 1519, "A", 75 },
    { "Trianna", 1657, "A", 75 },
    { "Uthrar Threx", 1537, "A", 75 },
    { "Othesia Evengale", 16593, "AH", 75 },
    { "Taleen Shimmerthread", 16593, "AH", 75 },
    { "Bowen Brisboise", 85, "H", 75 },
    { "Kil'hala", 17, "H", 75 },
    { "Snang", 1637, "H", 75 },
    { "Vhan", 1638, "H", 75 },
    { "Victor Ward", 1497, "H", 75 },
    { "Charles Worth", 16544, "A", 150 },
    { "Jormund Stonebrow", 1537, "A", 150 },
    { "Me'lynn", 1657, "A", 150 },
    { "Sellandus", 1519, "A", 150 },
    { "Grarnik Goodstitch", 33, "AH", 150 },
    { "Magar", 1637, "H", 150 },
    { "Mahani", 17, "H", 150 },
    { "Rhiannon Davis", 1497, "H", 150 },
    { "Tepa", 1638, "H", 150 },
    { "Georgio Bolero", 1519, "A", 225 },
    { "Josef Gregorian", 1497, "H", 225 },
    { "Timothy Worthington", 15, "A", 300 },
    { "Daryl Stack", 267, "H", 300 },
}

-- Ranks: the skill cap of each rank, the skill at which the next rank can
-- be learned and the character level it needs.
ns.RANKS = {
    { key = "RANK_APPRENTICE", max = 75,  learnAt = 1,   level = 5 },
    { key = "RANK_JOURNEYMAN", max = 150, learnAt = 50,  level = 10 },
    { key = "RANK_EXPERT",     max = 225, learnAt = 125, level = 20 },
    { key = "RANK_ARTISAN",    max = 300, learnAt = 200, level = 35 },
}

ns.TOOLS = {}
ns.MAX_SKILL = 300
ns.SKILL_LINE = 197
ns.PROFESSION_SPELL = 3908
