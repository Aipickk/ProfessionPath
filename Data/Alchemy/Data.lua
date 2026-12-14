local _, PP = ...
local ns = PP.Profession("Alchemy")
-- Copied without changes from AlchemyAssistant 1.1.3 (Data.lua): do not edit here.

-- Leveling route from 1 to 300, taken from Wowhead's WoW Forever Alchemy
-- leveling guide ("Tried & Tested in Forever", updated 3 November 2026).
-- The 260-270 step uses the Superior Mana Potion reagents of the
-- 11 December 2026 hotfixes (1 Sungrass and 1 Blindweed per potion).
-- Every step uses game IDs, never names, so the client shows each recipe
-- and material in the player's own language.
--   min, max   : skill range covered by the step
--   spell      : recipe spell ID (its name comes from the client)
--   product    : item the recipe makes (its icon is shown for the step)
--   crafts     : number of crafts the guide plans for the whole step
--   mats       : { itemID, total quantity for the whole step }
--   source     : "known", "trainer", "vendor" or "special"
--   recipeItem : recipe item to buy (see ns.SOURCES)
--   note       : text key shown under the step
-- A recipe the character already knows is always shown as known.
ns.STEPS = {
    { min = 1,   max = 12,  spell = 1245250, product = 247755, crafts = 11, source = "known",
      mats = { { 765, 11 }, { 3371, 11 } } },                       -- Elixir of Minor Force
    { min = 12,  max = 55,  spell = 7183,    product = 5997,   crafts = 43, source = "known",
      mats = { { 765, 43 }, { 2447, 43 }, { 3371, 43 } } },         -- Elixir of Minor Defense
    { min = 55,  max = 65,  spell = 2331,    product = 2455,   crafts = 10, source = "trainer",
      mats = { { 785, 10 }, { 2447, 10 }, { 3371, 10 } } },         -- Minor Mana Potion
    { min = 65,  max = 90,  spell = 2334,    product = 2458,   crafts = 26, source = "trainer",
      mats = { { 2449, 52 }, { 2447, 26 }, { 3371, 26 } } },        -- Elixir of Minor Fortitude
    { min = 90,  max = 120, spell = 3171,    product = 3383,   crafts = 30, source = "trainer",
      mats = { { 785, 30 }, { 2450, 60 }, { 3371, 30 } } },         -- Elixir of Wisdom
    { min = 120, max = 160, spell = 3173,    product = 3385,   crafts = 43, source = "trainer",
      mats = { { 785, 43 }, { 3820, 43 }, { 3371, 43 } } },         -- Lesser Mana Potion
    { min = 160, max = 195, spell = 3452,    product = 3827,   crafts = 38, source = "trainer",
      mats = { { 3820, 38 }, { 3356, 38 }, { 3372, 38 } } },        -- Mana Potion
    { min = 195, max = 205, spell = 11449,   product = 8949,   crafts = 10, source = "trainer",
      mats = { { 3820, 10 }, { 3821, 10 }, { 3372, 10 } } },        -- Elixir of Agility
    { min = 205, max = 225, spell = 11448,   product = 6149,   crafts = 20, source = "trainer",
      mats = { { 3358, 20 }, { 3821, 20 }, { 3372, 20 } } },        -- Greater Mana Potion
    { min = 225, max = 226, spell = 11459,   product = 9149,   crafts = 1,  source = "vendor", recipeItem = 9303, note = "PHILO_NOTE",
      mats = { { 3575, 4 }, { 9262, 1 }, { 8831, 4 }, { 4625, 4 } } }, -- Philosopher's Stone
    { min = 226, max = 240, spell = 11448,   product = 6149,   crafts = 20, source = "trainer",
      mats = { { 3358, 20 }, { 3821, 20 }, { 3372, 20 } } },        -- Greater Mana Potion
    { min = 240, max = 260, spell = 11460,   product = 9154,   crafts = 23, source = "trainer",
      mats = { { 8836, 23 }, { 8925, 23 } } },                      -- Draught of Detect Undead
    { min = 260, max = 270, spell = 17553,   product = 13443,  crafts = 10, source = "vendor", recipeItem = 13477,
      mats = { { 8838, 10 }, { 8839, 10 }, { 8925, 10 } } },        -- Superior Mana Potion
    { min = 270, max = 300, spell = 1231583, product = 241650, crafts = 31, source = "special", note = "SPECIAL_NOTE",
      mats = { { 8925, 31 }, { 13466, 31 }, { 730, 31 } } },        -- Major Discolored Healing Potion
}

-- Every Alchemy recipe in WoW Forever (Wowhead, 1 December 2026, with the
-- reagent changes of Blizzard's 11 December 2026 hotfixes), in skill order. "skill" is the skill needed to learn it (the recipe item's
-- requirement when it is learned from an item).
--   source : "known" (from the start), "trainer", "item" (see ns.SOURCES),
--            "special" (Odd Child / Apothecary Renferrel) or "unknown"
--   mats   : { itemID, quantity per craft }
--   makes  : items made by one craft, when more than one
ns.RECIPES = {
    { spell = 1245250, product = 247755, skill = 10, source = "known", mats = { { 765, 1 }, { 3371, 1 } } }, -- Elixir of Minor Force
    { spell = 1245246, product = 247754, skill = 10, source = "known", mats = { { 2447, 1 }, { 3371, 1 } } }, -- Minor Arcane Elixir
    { spell = 1250793, product = 250344, skill = 15, source = "item", item = 250380, mats = { { 2449, 2 }, { 2447, 1 }, { 3371, 1 } } }, -- Elixir of Minor Spirit
    { spell = 2329, product = 2454, skill = 15, source = "trainer", mats = { { 2449, 1 }, { 765, 1 }, { 3371, 1 } } }, -- Elixir of Minor Strength
    { spell = 3170, product = 3382, skill = 15, source = "trainer", mats = { { 2447, 1 }, { 2449, 2 }, { 3371, 1 } } }, -- Minor Troll's Blood Elixir
    { spell = 1230564, product = 279956, skill = 20, source = "trainer", mats = { { 2447, 1 }, { 3371, 1 } } }, -- Mana Well
    { spell = 1250788, product = 250339, skill = 25, source = "item", item = 250375, mats = { { 785, 2 }, { 3371, 1 } } }, -- Minor Mageblood Elixir
    { spell = 2331, product = 2455, skill = 25, source = "trainer", mats = { { 785, 1 }, { 2447, 1 }, { 3371, 1 } } }, -- Minor Mana Potion
    { spell = 1251741, product = 250944, skill = 30, source = "item", item = 250988, mats = { { 785, 2 }, { 2453, 1 }, { 3371, 1 } } }, -- Minor Mender's Potion
    { spell = 1251729, product = 250932, skill = 35, source = "item", item = 250976, mats = { { 765, 1 }, { 2447, 1 }, { 3371, 1 } } }, -- Minor Spellblasting Potion
    { spell = 1249630, product = 249409, skill = 40, source = "trainer", mats = { { 249399, 2 }, { 3371, 1 } } }, -- Cerulean Dye
    { spell = 1251735, product = 250938, skill = 40, source = "item", item = 250982, mats = { { 2449, 1 }, { 765, 1 }, { 3371, 1 } } }, -- Minor Frenzy Potion
    { spell = 2332, product = 2456, skill = 40, source = "trainer", mats = { { 785, 2 }, { 2447, 1 }, { 3371, 1 } } }, -- Minor Rejuvenation Potion
    { spell = 1249633, product = 249410, skill = 40, source = "trainer", mats = { { 249391, 2 }, { 3371, 1 } } }, -- Sulfuric Acid
    { spell = 1250779, product = 250330, skill = 45, source = "item", item = 250366, mats = { { 785, 2 }, { 2453, 1 }, { 3371, 1 } } }, -- Minor Cleric's Elixir
    { spell = 3230, product = 2457, skill = 50, source = "item", item = 2553, mats = { { 2452, 1 }, { 765, 1 }, { 3371, 1 } } }, -- Elixir of Minor Agility
    { spell = 2334, product = 2458, skill = 50, source = "trainer", mats = { { 2449, 2 }, { 2447, 1 }, { 3371, 1 } } }, -- Elixir of Minor Fortitude
    { spell = 4508, product = 4596, skill = 50, source = "trainer", mats = { { 3371, 1 }, { 2447, 1 }, { 730, 1 } } }, -- Minor Discolored Healing Potion
    { spell = 7183, product = 5997, skill = 55, source = "known", mats = { { 765, 1 }, { 2447, 1 }, { 3371, 1 } } }, -- Elixir of Minor Defense
    { spell = 6617, product = 5631, skill = 60, source = "item", item = 5640, mats = { { 5635, 1 }, { 2450, 1 }, { 3371, 1 } } }, -- Rage Potion
    { spell = 2335, product = 2459, skill = 60, source = "item", item = 2555, mats = { { 2452, 1 }, { 2450, 1 }, { 3371, 1 } } }, -- Swiftness Potion
    { spell = 1250794, product = 250345, skill = 65, source = "item", item = 250381, mats = { { 3355, 2 }, { 785, 1 }, { 3371, 1 } } }, -- Elixir of Lesser Spirit
    { spell = 1250789, product = 250340, skill = 75, source = "item", item = 250376, mats = { { 3356, 3 }, { 3371, 1 } } }, -- Lesser Mageblood Elixir
    { spell = 7836, product = 6370, skill = 80, source = "trainer", mats = { { 6358, 2 }, { 3371, 1 } } }, -- Blackmouth Oil
    { spell = 1251742, product = 250945, skill = 80, source = "item", item = 250989, mats = { { 3356, 2 }, { 3357, 2 }, { 3372, 1 } } }, -- Lesser Mender's Potion
    { spell = 1244645, product = 247239, skill = 85, source = "special", mats = { { 3371, 1 }, { 2450, 1 }, { 730, 1 } } }, -- Lesser Discolored Healing Potion
    { spell = 1251730, product = 250933, skill = 85, source = "item", item = 250977, mats = { { 785, 1 }, { 765, 2 }, { 3371, 1 } } }, -- Lesser Spellblasting Potion
    { spell = 7179, product = 5996, skill = 90, source = "trainer", mats = { { 3820, 1 }, { 6370, 2 }, { 3371, 1 } } }, -- Draught of Water Breathing
    { spell = 8240, product = 6662, skill = 90, source = "item", item = 6663, mats = { { 6522, 1 }, { 2449, 1 }, { 3371, 1 } } }, -- Elixir of Giant Growth
    { spell = 3171, product = 3383, skill = 90, source = "trainer", mats = { { 785, 1 }, { 2450, 2 }, { 3371, 1 } } }, -- Elixir of Wisdom
    { spell = 1251736, product = 250939, skill = 90, source = "item", item = 250983, mats = { { 2450, 1 }, { 2449, 2 }, { 3371, 1 } } }, -- Lesser Frenzy Potion
    { spell = 1250801, product = 250353, skill = 95, source = "item", item = 250388, mats = { { 3356, 3 }, { 3372, 1 } } }, -- Elixir of Lesser Intellect
    { spell = 1250780, product = 250331, skill = 95, source = "item", item = 250367, mats = { { 3356, 2 }, { 3357, 2 }, { 3372, 1 } } }, -- Lesser Cleric's Elixir
    { spell = 7255, product = 6051, skill = 100, source = "item", item = 6053, mats = { { 2453, 1 }, { 2452, 1 }, { 3371, 1 } } }, -- Holy Protection Potion
    { spell = 7841, product = 6372, skill = 100, source = "trainer", mats = { { 2452, 1 }, { 6370, 1 }, { 3371, 1 } } }, -- Swim Speed Potion
    { spell = 3172, product = 3384, skill = 110, source = "item", item = 3393, mats = { { 785, 3 }, { 3355, 1 }, { 3371, 1 } } }, -- Minor Magic Resistance Potion
    { spell = 1250795, product = 250346, skill = 115, source = "item", item = 250382, mats = { { 3358, 3 }, { 3356, 1 }, { 3372, 1 } } }, -- Elixir of Spirit
    { spell = 1250791, product = 250342, skill = 120, source = "item", item = 250378, mats = { { 3356, 4 }, { 3372, 1 } } }, -- Lesser Arcane Elixir
    { spell = 3173, product = 3385, skill = 120, source = "trainer", mats = { { 785, 1 }, { 3820, 1 }, { 3371, 1 } } }, -- Lesser Mana Potion
    { spell = 1249631, product = 249430, skill = 120, source = "trainer", mats = { { 249424, 2 }, { 3372, 1 } } }, -- Magenta Dye
    { spell = 3174, product = 3386, skill = 120, source = "item", item = 3394, mats = { { 1288, 1 }, { 2453, 1 }, { 3372, 1 } } }, -- Potion of Poison Cleansing
    { spell = 3176, product = 3388, skill = 125, source = "trainer", mats = { { 2453, 2 }, { 2450, 2 }, { 3372, 1 } } }, -- Lesser Troll's Blood Elixir
    { spell = 3177, product = 3389, skill = 130, source = "trainer", mats = { { 3355, 1 }, { 3820, 1 }, { 3372, 1 } } }, -- Elixir of Lesser Defense
    { spell = 7837, product = 6371, skill = 130, source = "trainer", mats = { { 6359, 2 }, { 3371, 1 } }, makes = 2 }, -- Fire Oil
    { spell = 1251743, product = 250946, skill = 130, source = "item", item = 250990, mats = { { 3819, 2 }, { 4625, 2 }, { 3372, 1 } } }, -- Mender's Potion
    { spell = 1244646, product = 247240, skill = 135, source = "special", mats = { { 3372, 1 }, { 2453, 1 }, { 730, 1 } } }, -- Discolored Healing Potion
    { spell = 1250802, product = 250354, skill = 135, source = "item", item = 250389, mats = { { 3358, 3 }, { 3372, 1 } } }, -- Elixir of Intellect
    { spell = 7256, product = 6048, skill = 135, source = "item", item = 6054, mats = { { 3369, 1 }, { 3356, 1 }, { 3372, 1 } } }, -- Shadow Protection Potion
    { spell = 1251731, product = 250934, skill = 135, source = "item", item = 250978, mats = { { 3355, 1 }, { 3369, 1 }, { 3371, 1 } } }, -- Spellblasting Potion
    { spell = 7845, product = 6373, skill = 140, source = "trainer", mats = { { 6371, 2 }, { 3356, 1 }, { 3372, 1 } } }, -- Elixir of Fire Power
    { spell = 2333, product = 3390, skill = 140, source = "item", item = 3396, mats = { { 3355, 1 }, { 2452, 1 }, { 3372, 1 } } }, -- Elixir of Lesser Agility
    { spell = 1263005, product = 279970, skill = 140, source = "item", item = 273085, mats = { { 3372, 1 }, { 3356, 1 }, { 2452, 1 } } }, -- Fermenter
    { spell = 1251737, product = 250940, skill = 140, source = "item", item = 250984, mats = { { 3818, 2 }, { 2450, 2 }, { 3372, 1 } } }, -- Frenzy Potion
    { spell = 1250781, product = 250332, skill = 145, source = "item", item = 250368, mats = { { 3819, 2 }, { 4625, 2 }, { 3372, 1 } } }, -- Cleric's Elixir
    { spell = 1250783, product = 250334, skill = 150, source = "item", item = 250370, mats = { { 3821, 4 }, { 3372, 1 } } }, -- Elixir of Fortitude
    { spell = 3188, product = 3391, skill = 150, source = "item", item = 6211, mats = { { 2449, 1 }, { 3356, 1 }, { 3372, 1 } } }, -- Elixir of Ogre Strength
    { spell = 1250798, product = 250349, skill = 150, source = "item", item = 250385, mats = { { 3355, 3 }, { 3821, 1 }, { 3372, 1 } } }, -- Elixir of Strength
    { spell = 6624, product = 5634, skill = 150, source = "item", item = 5642, mats = { { 6370, 2 }, { 3820, 1 }, { 3372, 1 } } }, -- Free Action Potion
    { spell = 3452, product = 3827, skill = 160, source = "trainer", mats = { { 3820, 1 }, { 3356, 1 }, { 3372, 1 } } }, -- Mana Potion
    { spell = 1250796, product = 250347, skill = 165, source = "item", item = 250383, mats = { { 8836, 2 }, { 8831, 2 }, { 8925, 1 } } }, -- Elixir of Greater Spirit
    { spell = 7257, product = 6049, skill = 165, source = "item", item = 6055, mats = { { 4402, 1 }, { 6371, 1 }, { 3372, 1 } } }, -- Fire Protection Potion
    { spell = 3448, product = 3823, skill = 165, source = "trainer", mats = { { 3818, 1 }, { 3355, 1 }, { 3372, 1 } } }, -- Lesser Invisibility Potion
    { spell = 3449, product = 3824, skill = 165, source = "item", item = 6068, mats = { { 3818, 4 }, { 3369, 4 }, { 3372, 1 } }, makes = 2 }, -- Shadow Oil
    { spell = 3450, product = 3825, skill = 175, source = "trainer", mats = { { 3355, 1 }, { 3821, 1 }, { 3372, 1 } } }, -- Elixir of Lesser Fortitude
    { spell = 6618, product = 5633, skill = 175, source = "item", item = 5643, mats = { { 5637, 1 }, { 3356, 1 }, { 3372, 1 } } }, -- Great Rage Potion
    { spell = 1244647, product = 247241, skill = 175, source = "special", mats = { { 3372, 1 }, { 3356, 1 }, { 730, 1 } } }, -- Greater Discolored Healing Potion
    { spell = 1250790, product = 250341, skill = 175, source = "item", item = 250377, mats = { { 8839, 2 }, { 8836, 1 }, { 8925, 1 } } }, -- Greater Mageblood Elixir
    { spell = 1251744, product = 250947, skill = 180, source = "item", item = 250991, mats = { { 8836, 2 }, { 8831, 1 }, { 8925, 1 } } }, -- Greater Mender's Potion
    { spell = 3451, product = 3826, skill = 180, source = "item", item = 3831, mats = { { 3357, 1 }, { 2453, 1 }, { 3372, 1 } } }, -- Troll's Blood Elixir
    { spell = 11449, product = 8949, skill = 185, source = "trainer", mats = { { 3820, 1 }, { 3821, 1 }, { 3372, 1 } } }, -- Elixir of Agility
    { spell = 1251732, product = 250935, skill = 185, source = "item", item = 250979, mats = { { 3356, 2 }, { 3818, 1 }, { 3372, 1 } } }, -- Greater Spellblasting Potion
    { spell = 21923, product = 17708, skill = 190, source = "item", item = 17709, mats = { { 3819, 2 }, { 3358, 1 }, { 3372, 1 } } }, -- Elixir of Frost Power
    { spell = 7258, product = 6050, skill = 190, source = "item", item = 6056, mats = { { 3819, 1 }, { 3821, 1 }, { 3372, 1 } } }, -- Frost Protection Potion
    { spell = 1251738, product = 250941, skill = 190, source = "item", item = 250985, mats = { { 4625, 3 }, { 3818, 2 }, { 3372, 1 } } }, -- Greater Frenzy Potion
    { spell = 7259, product = 6052, skill = 190, source = "item", item = 6057, mats = { { 3357, 1 }, { 3820, 1 }, { 3372, 1 } } }, -- Nature Protection Potion
    { spell = 3453, product = 3828, skill = 195, source = "item", item = 3832, mats = { { 3358, 1 }, { 3818, 1 }, { 3372, 1 } } }, -- Draught of Detect Lesser Invisibility
    { spell = 11450, product = 8951, skill = 195, source = "trainer", mats = { { 3355, 1 }, { 3821, 1 }, { 3372, 1 } } }, -- Elixir of Defense
    { spell = 1250782, product = 250333, skill = 195, source = "item", item = 250369, mats = { { 8836, 2 }, { 8831, 1 }, { 8925, 1 } } }, -- Greater Cleric's Elixir
    { spell = 1250776, product = 250327, skill = 195, source = "item", item = 250363, mats = { { 3818, 2 }, { 3821, 2 }, { 3372, 1 } } }, -- Potion of Predatory Senses
    { spell = 12609, product = 10592, skill = 200, source = "trainer", mats = { { 3821, 1 }, { 3818, 1 }, { 3372, 1 } } }, -- Catseye Draught
    { spell = 1250784, product = 250335, skill = 200, source = "item", item = 250371, mats = { { 8838, 3 }, { 8925, 1 } } }, -- Elixir of Greater Fortitude
    { spell = 3454, product = 3829, skill = 200, source = "item", item = 14634, mats = { { 3358, 4 }, { 3819, 2 }, { 3372, 1 } }, makes = 2 }, -- Frost Oil
    { spell = 11448, product = 6149, skill = 205, source = "trainer", mats = { { 3358, 1 }, { 3821, 1 }, { 3372, 1 } } }, -- Greater Mana Potion
    { spell = 11451, product = 8956, skill = 205, source = "trainer", mats = { { 4625, 1 }, { 3821, 1 }, { 8925, 1 } } }, -- Oil of Immolation
    { spell = 11456, product = 9061, skill = 210, source = "item", item = 10644, mats = { { 4625, 1 }, { 9260, 1 }, { 3372, 1 } }, makes = 2 }, -- Goblin Rocket Fuel
    { spell = 11453, product = 9036, skill = 210, source = "item", item = 9293, mats = { { 3358, 1 }, { 8831, 1 }, { 8925, 1 } } }, -- Magic Resistance Potion
    { spell = 22808, product = 18294, skill = 215, source = "trainer", mats = { { 7972, 1 }, { 8831, 2 }, { 8925, 1 } } }, -- Draught of Greater Water Breathing
    { spell = 4942, product = 4623, skill = 215, source = "item", item = 4624, mats = { { 3858, 1 }, { 3821, 1 }, { 3372, 1 } } }, -- Lesser Stoneshield Potion
    { spell = 1249632, product = 249431, skill = 215, source = "trainer", mats = { { 249274, 2 }, { 8925, 1 } } }, -- Viridian Dye
    { spell = 11459, product = 9149, skill = 225, source = "item", item = 9303, mats = { { 3575, 4 }, { 9262, 1 }, { 8831, 4 }, { 4625, 4 } } }, -- Philosopher's Stone
    { spell = 11452, product = 9030, skill = 225, source = "unknown", mats = { { 7067, 1 }, { 3821, 1 }, { 8925, 1 } } }, -- Restorative Potion
    { spell = 11479, product = 3577, skill = 225, source = "trainer", mats = { { 3575, 1 } } }, -- Transmute: Iron to Gold
    { spell = 11480, product = 6037, skill = 225, source = "trainer", mats = { { 3860, 1 } } }, -- Transmute: Mithril to Truesilver
    { spell = 11458, product = 9144, skill = 225, source = "item", item = 9294, mats = { { 8153, 1 }, { 8831, 1 }, { 8925, 1 } } }, -- Wildvine Potion
    { spell = 11460, product = 9154, skill = 230, source = "trainer", mats = { { 8836, 1 }, { 8925, 1 } } }, -- Draught of Detect Undead
    { spell = 15833, product = 12190, skill = 230, source = "trainer", mats = { { 8831, 3 }, { 8925, 1 } } }, -- Dreamless Sleep Potion
    { spell = 1244648, product = 247242, skill = 230, source = "special", mats = { { 8925, 1 }, { 8838, 1 }, { 730, 1 } } }, -- Superior Discolored Healing Potion
    { spell = 1251745, product = 250948, skill = 230, source = "item", item = 250992, mats = { { 8838, 2 }, { 8836, 1 }, { 8925, 1 } } }, -- Superior Mender's Potion
    { spell = 11461, product = 9155, skill = 235, source = "trainer", mats = { { 8839, 1 }, { 3821, 1 }, { 8925, 1 } } }, -- Arcane Elixir
    { spell = 11465, product = 9179, skill = 235, source = "trainer", mats = { { 8839, 1 }, { 3358, 1 }, { 8925, 1 } } }, -- Elixir of Greater Intellect
    { spell = 11464, product = 9172, skill = 235, source = "item", item = 9295, mats = { { 8845, 1 }, { 8838, 1 }, { 8925, 1 } } }, -- Invisibility Potion
    { spell = 1251733, product = 250936, skill = 235, source = "item", item = 250980, mats = { { 3819, 2 }, { 3358, 2 }, { 3372, 1 } } }, -- Superior Spellblasting Potion
    { spell = 11468, product = 9197, skill = 240, source = "item", item = 9297, mats = { { 8831, 3 }, { 8925, 1 } } }, -- Draught of Dream Vision
    { spell = 11467, product = 9187, skill = 240, source = "trainer", mats = { { 8838, 1 }, { 3821, 1 }, { 8925, 1 } } }, -- Elixir of Greater Agility
    { spell = 11466, product = 9088, skill = 240, source = "item", item = 9296, mats = { { 8836, 1 }, { 8839, 1 }, { 8925, 1 } } }, -- Gift of Arthas
    { spell = 1251739, product = 250942, skill = 240, source = "item", item = 250986, mats = { { 8839, 3 }, { 4625, 2 }, { 8925, 1 } } }, -- Superior Frenzy Potion
    { spell = 1251751, product = 250953, skill = 245, source = "item", item = 250997, mats = { { 13465, 2 }, { 4625, 2 }, { 8925, 1 } } }, -- Dragonfire Potion
    { spell = 11472, product = 9206, skill = 245, source = "item", item = 9298, mats = { { 8838, 1 }, { 8846, 1 }, { 8925, 1 } } }, -- Elixir of Greater Strength
    { spell = 11473, product = 9210, skill = 245, source = "item", item = 9302, mats = { { 8845, 2 }, { 4342, 1 }, { 8925, 1 } }, makes = 2 }, -- Ghost Dye
    { spell = 1244421, product = 246948, skill = 250, source = "item", item = 236754, mats = { { 3819, 4 }, { 8846, 1 }, { 3372, 1 } } }, -- Distilled Firewater
    { spell = 11478, product = 9233, skill = 250, source = "trainer", mats = { { 8846, 2 }, { 8925, 1 } } }, -- Draught of Detect Demon
    { spell = 26277, product = 21546, skill = 250, source = "item", item = 21547, mats = { { 6371, 3 }, { 4625, 3 }, { 8925, 1 } } }, -- Elixir of Holy Power
    { spell = 11476, product = 9264, skill = 250, source = "item", item = 9301, mats = { { 8845, 2 }, { 8925, 1 } } }, -- Elixir of Shadow Power
    { spell = 1250778, product = 250329, skill = 250, source = "item", item = 250365, mats = { { 13464, 2 }, { 8838, 2 }, { 8925, 1 } } }, -- Elixir of the Phalanx
    { spell = 3175, product = 3387, skill = 250, source = "item", item = 3395, mats = { { 8839, 2 }, { 8845, 1 }, { 8925, 1 } } }, -- Limited Invulnerability Potion
    { spell = 1231583, product = 241650, skill = 250, source = "special", mats = { { 8925, 1 }, { 13466, 1 }, { 730, 1 } } }, -- Major Discolored Healing Potion
    { spell = 11477, product = 9224, skill = 250, source = "item", item = 9300, mats = { { 8846, 1 }, { 8845, 1 }, { 8925, 1 } } }, -- Potion of Demon Slaying
    { spell = 17551, product = 13423, skill = 250, source = "trainer", mats = { { 13422, 1 }, { 3372, 1 } }, makes = 2 }, -- Stonescale Oil
    { spell = 17552, product = 13442, skill = 255, source = "item", item = 13476, mats = { { 8846, 2 }, { 8925, 1 } } }, -- Mighty Rage Potion
    { spell = 17553, product = 13443, skill = 260, source = "item", item = 13477, mats = { { 8838, 1 }, { 8839, 1 }, { 8925, 1 } } }, -- Superior Mana Potion
    { spell = 1251749, product = 250951, skill = 265, source = "item", item = 250995, mats = { { 8845, 2 }, { 3369, 2 }, { 8925, 1 } } }, -- Caustic Smog Potion
    { spell = 17554, product = 13445, skill = 265, source = "item", item = 13478, mats = { { 13423, 2 }, { 8838, 1 }, { 8925, 1 } } }, -- Elixir of Greater Defense
    { spell = 17555, product = 13447, skill = 270, source = "item", item = 13479, mats = { { 13463, 1 }, { 13466, 2 }, { 8925, 1 } } }, -- Elixir of the Sages
    { spell = 17557, product = 13453, skill = 275, source = "item", item = 13481, mats = { { 8846, 2 }, { 13466, 2 }, { 8925, 1 } } }, -- Elixir of Brute Force
    { spell = 1250777, product = 250328, skill = 275, source = "item", item = 250364, mats = { { 13463, 3 }, { 8846, 1 }, { 8925, 1 } } }, -- Elixir of Cunning
    { spell = 1250799, product = 250350, skill = 275, source = "item", item = 250386, mats = { { 8846, 2 }, { 8845, 1 }, { 8925, 1 } } }, -- Elixir of Ferocity
    { spell = 1250787, product = 250338, skill = 275, source = "item", item = 250374, mats = { { 13463, 3 }, { 13464, 2 }, { 8925, 1 } } }, -- Elixir of Sages
    { spell = 1250797, product = 250348, skill = 275, source = "item", item = 250384, mats = { { 13463, 2 }, { 8846, 1 }, { 8925, 1 } } }, -- Elixir of the Whale
    { spell = 24366, product = 20002, skill = 275, source = "item", item = 20012, mats = { { 13463, 2 }, { 13464, 1 }, { 8925, 1 } } }, -- Greater Dreamless Sleep Potion
    { spell = 24365, product = 20007, skill = 275, source = "item", item = 20011, mats = { { 13463, 1 }, { 13466, 2 }, { 8925, 1 } } }, -- Mageblood Elixir
    { spell = 1251748, product = 250950, skill = 275, source = "item", item = 250994, mats = { { 8846, 3 }, { 13466, 2 }, { 8925, 1 } } }, -- Potion of Venomous Blood
    { spell = 17559, product = 7078, skill = 275, source = "item", item = 13482, mats = { { 7082, 1 } } }, -- Transmute: Air to Fire
    { spell = 17187, product = 12360, skill = 275, source = "item", item = 12958, mats = { { 12359, 1 }, { 12363, 1 } } }, -- Transmute: Arcanite
    { spell = 17566, product = 12803, skill = 275, source = "item", item = 13489, mats = { { 7076, 1 } } }, -- Transmute: Earth to Life
    { spell = 17561, product = 7080, skill = 275, source = "item", item = 13484, mats = { { 7076, 1 } } }, -- Transmute: Earth to Water
    { spell = 17560, product = 7076, skill = 275, source = "item", item = 13483, mats = { { 7078, 1 } } }, -- Transmute: Fire to Earth
    { spell = 1317279, product = 251290, skill = 275, source = "item", item = 284871, mats = { { 251291, 1 }, { 248819, 1 } } }, -- Transmute: Legionite
    { spell = 17565, product = 7076, skill = 275, source = "item", item = 13488, mats = { { 12803, 1 } } }, -- Transmute: Life to Earth
    { spell = 17563, product = 7080, skill = 275, source = "item", item = 13486, mats = { { 12808, 1 } } }, -- Transmute: Undeath to Water
    { spell = 17562, product = 7082, skill = 275, source = "item", item = 13485, mats = { { 7080, 1 } } }, -- Transmute: Water to Air
    { spell = 17564, product = 12808, skill = 275, source = "item", item = 13487, mats = { { 7080, 1 } } }, -- Transmute: Water to Undeath
    { spell = 17571, product = 13452, skill = 280, source = "item", item = 13491, mats = { { 13465, 2 }, { 13466, 2 }, { 8925, 1 } } }, -- Elixir of the Mongoose
    { spell = 1250786, product = 250337, skill = 280, source = "item", item = 250373, mats = { { 13463, 3 }, { 13465, 2 }, { 8925, 1 } } }, -- Elixir of the Owl
    { spell = 17570, product = 13455, skill = 280, source = "item", item = 13490, mats = { { 13423, 3 }, { 10620, 1 }, { 8925, 1 } } }, -- Greater Stoneshield Potion
    { spell = 1251747, product = 250949, skill = 280, source = "item", item = 250993, mats = { { 13463, 2 }, { 8838, 1 }, { 8925, 1 } } }, -- Major Mender's Potion
    { spell = 1251753, product = 250955, skill = 280, source = "item", item = 250999, mats = { { 8846, 2 }, { 13466, 2 }, { 18256, 1 } } }, -- Potion of Beast Slaying
    { spell = 1251752, product = 250954, skill = 280, source = "item", item = 250998, mats = { { 4625, 2 }, { 3819, 2 }, { 8925, 1 } } }, -- Potion of Elemental Purging
    { spell = 1250792, product = 250343, skill = 285, source = "item", item = 250379, mats = { { 13464, 3 }, { 8838, 1 }, { 8925, 1 } } }, -- Elixir of Nature Power
    { spell = 1250785, product = 250336, skill = 285, source = "item", item = 250372, mats = { { 13464, 3 }, { 13463, 1 }, { 8925, 1 } } }, -- Elixir of Wicked Regeneration
    { spell = 17573, product = 13454, skill = 285, source = "item", item = 13493, mats = { { 13463, 2 }, { 13465, 1 }, { 8925, 1 } } }, -- Greater Arcane Elixir
    { spell = 24367, product = 20008, skill = 285, source = "item", item = 20013, mats = { { 13467, 2 }, { 13465, 2 }, { 10286, 2 }, { 8925, 1 } } }, -- Living Action Potion
    { spell = 1251734, product = 250937, skill = 285, source = "item", item = 250981, mats = { { 13463, 2 }, { 13465, 1 }, { 8925, 1 } } }, -- Major Spellblasting Potion
    { spell = 17572, product = 13462, skill = 285, source = "item", item = 13492, mats = { { 13467, 2 }, { 13466, 2 }, { 8925, 1 } } }, -- Purification Potion
    { spell = 17577, product = 13461, skill = 290, source = "item", item = 13497, mats = { { 11176, 1 }, { 13463, 1 }, { 8925, 1 } } }, -- Greater Arcane Protection Potion
    { spell = 17574, product = 13457, skill = 290, source = "item", item = 13494, mats = { { 7068, 1 }, { 13463, 1 }, { 8925, 1 } } }, -- Greater Fire Protection Potion
    { spell = 17575, product = 13456, skill = 290, source = "item", item = 13495, mats = { { 7070, 1 }, { 13463, 1 }, { 8925, 1 } } }, -- Greater Frost Protection Potion
    { spell = 17576, product = 13458, skill = 290, source = "item", item = 13496, mats = { { 7067, 1 }, { 13463, 1 }, { 8925, 1 } } }, -- Greater Nature Protection Potion
    { spell = 17578, product = 13459, skill = 290, source = "item", item = 13499, mats = { { 3824, 1 }, { 13463, 1 }, { 8925, 1 } } }, -- Greater Shadow Protection Potion
    { spell = 1251740, product = 250943, skill = 290, source = "item", item = 250987, mats = { { 13466, 2 }, { 8839, 2 }, { 8925, 1 } } }, -- Major Frenzy Potion
    { spell = 24368, product = 20004, skill = 290, source = "item", item = 20014, mats = { { 8846, 1 }, { 13466, 2 }, { 8925, 1 } } }, -- Major Troll's Blood Elixir
    { spell = 17580, product = 13444, skill = 295, source = "item", item = 13501, mats = { { 13463, 2 }, { 13467, 1 }, { 8925, 1 } } }, -- Major Mana Potion
    { spell = 17632, product = 13503, skill = 275, source = "item", item = 13517, mats = { { 7078, 8 }, { 7076, 8 }, { 7082, 8 }, { 7080, 8 }, { 12803, 8 }, { 9262, 2 }, { 13468, 4 } } }, -- Alchemist's Stone
    { spell = 1263078, product = 279990, skill = 300, source = "item", item = 273112, mats = { { 273125, 1 }, { 8925, 1 }, { 13463, 2 } } }, -- Alchemy Laboratory
    { spell = 1250800, product = 250351, skill = 300, source = "item", item = 250387, mats = { { 8846, 2 }, { 8839, 1 }, { 8925, 1 } } }, -- Elixir of the Grizzly
    { spell = 17638, product = 13513, skill = 300, source = "item", item = 13522, mats = { { 13467, 20 }, { 13465, 6 }, { 13468, 1 }, { 8925, 1 } } }, -- Flask of Chromatic Resistance
    { spell = 17636, product = 13511, skill = 300, source = "item", item = 13520, mats = { { 13463, 20 }, { 13467, 6 }, { 13468, 1 }, { 8925, 1 } } }, -- Flask of Distilled Wisdom
    { spell = 1293559, product = 274273, skill = 300, source = "item", item = 274277, mats = { { 248822, 1 }, { 248821, 12 }, { 13464, 9 }, { 18256, 1 } } }, -- Flask of Natural Accuracy
    { spell = 1293560, product = 274274, skill = 300, source = "item", item = 274278, mats = { { 248822, 1 }, { 248821, 18 }, { 13465, 6 }, { 18256, 1 } } }, -- Flask of Natural Aggression
    { spell = 1293561, product = 274275, skill = 300, source = "item", item = 274279, mats = { { 248822, 1 }, { 248823, 12 }, { 13463, 9 }, { 18256, 1 } } }, -- Flask of Natural Precision
    { spell = 1293562, product = 274276, skill = 300, source = "item", item = 274280, mats = { { 248822, 1 }, { 248823, 18 }, { 13467, 6 }, { 18256, 1 } } }, -- Flask of Natural Swiftness
    { spell = 17634, product = 13506, skill = 300, source = "item", item = 13518, mats = { { 13423, 30 }, { 13465, 10 }, { 13468, 1 }, { 8925, 1 } } }, -- Flask of Petrification
    { spell = 17637, product = 13512, skill = 300, source = "item", item = 13521, mats = { { 13463, 20 }, { 13465, 6 }, { 13468, 1 }, { 8925, 1 } } }, -- Flask of Supreme Power
    { spell = 17635, product = 13510, skill = 300, source = "item", item = 13519, mats = { { 8846, 20 }, { 13423, 6 }, { 13468, 1 }, { 8925, 1 } } }, -- Flask of the Titans
    { spell = 22732, product = 18253, skill = 300, source = "item", item = 18257, mats = { { 10286, 1 }, { 13464, 4 }, { 13463, 4 }, { 18256, 1 } } }, -- Major Rejuvenation Potion
    { spell = 25146, product = 7068, skill = 300, source = "item", item = 20761, mats = { { 7077, 1 } }, makes = 3 }, -- Transmute: Elemental Fire
    { spell = 24266, product = 19931, skill = 315, source = "unknown", mats = { { 12938, 1 }, { 19943, 1 }, { 12804, 6 }, { 13468, 1 } }, makes = 3 }, -- Gurubashi Mojo Madness
}

-- Where to get recipe items and materials, from Wowhead's WoW Forever
-- database (1 December 2026). Zones are area IDs: the client gives their
-- name in the player's language. Sides: "A" Alliance, "H" Horde, "AH" both.
--   vendors : { name, { zones }, side }
--   favor   : { Merchant's Favor cost, reputation needed with the camp
--             ("F" Friendly, "H" Honored, none) } for the camp vendors
--   drops   : { monster, { zones }, "min-max level" }, dropCount = monsters in total
--   world   : dropped by many monsters (the drops are examples)
--   quests  : { name, questID, zone, character level, side 1 Alliance / 2 Horde / 3 both }
--   objects : { container, { zones } }
--   gathered: zones with the most Herbalism nodes giving the herb
--   note    : text key for a general hint
ns.SOURCES = {
    -- Recipe items
    [250380] = { spell = 1250793, drops = { { "Kul Tiras Sailor", { 14 }, "5-6" }, { "Gnarlpine Gardener", { 141 }, "5-6" } } },  -- Recipe: Elixir of Minor Spirit
    [250375] = { spell = 1250788, drops = { { "Venture Co. Hireling", { 215 }, "5-6" }, { "Young Wendigo", { 1 }, "5-6" } } },  -- Recipe: Minor Mageblood Elixir
    [250988] = { spell = 1251741, drops = { { "Tirisfal Farmer", { 85 }, "6-7" }, { "Gnarlpine Mystic", { 141 }, "6-7" } } },  -- Recipe: Minor Mender's Potion
    [250976] = { spell = 1251729, drops = { { "Kobold Geomancer", { 12 }, "7-8" }, { "Dustwind Harpy", { 14 }, "7-8" } } },  -- Recipe: Minor Spellblasting Potion
    [250982] = { spell = 1251735, drops = { { "Bloodfeather Harpy", { 141 }, "8-9" }, { "Windmistress Gaedress", { 141 }, "10" }, { "Windfury Wind Witch", { 215 }, "8-9" } }, dropCount = 4 },  -- Recipe: Minor Frenzy Potion
    [250366] = { spell = 1250779, drops = { { "Murloc Forager", { 12, 10 }, "9-10" }, { "Vile Fin Muckdweller", { 85 }, "9-10" }, { "Vile Fin Attacker", { 85 }, "9-11" } }, dropCount = 4 },  -- Recipe: Minor Cleric's Elixir
    [2553] = { spell = 3230, drops = { { "Rocklance", { 17 }, "17" }, { "Elder Mystic Razorsnout", { 17 }, "15" }, { "Pyrewood Tailor", { 130 }, "14-15" } }, dropCount = 324, world = true, objects = { { "Kolkar's Booty", { 17 } }, { "Kolkars' Booty", { 17 } } } },  -- Recipe: Elixir of Minor Agility
    [5640] = { spell = 6617, vendors = { { "Defias Profiteer", { 40 }, "AH" }, { "Xandar Goodbeard", { 38 }, "A" }, { "Hagrus", { 1637 }, "H" }, { "Ranik", { 17 }, "AH" } } },  -- Recipe: Rage Potion
    [2555] = { spell = 2335, drops = { { "Narg the Taskmaster", { 12 }, "10" }, { "Uruson", { 141 }, "7" }, { "Captain Melrache", { 85 }, "12" } }, dropCount = 327, world = true, objects = { { "Kolkar's Booty", { 17 } } } },  -- Recipe: Swiftness Potion
    [250381] = { spell = 1250794, favor = { 45 }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Elixir of Lesser Spirit
    [250376] = { spell = 1250789, favor = { 45 }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Lesser Mageblood Elixir
    [250989] = { spell = 1251742, drops = { { "Stormscale Siren", { 148 }, "16-17" }, { "Theramore Preserver", { 17 }, "16-17" } } },  -- Recipe: Lesser Mender's Potion
    [250977] = { spell = 1251730, drops = { { "Witchwing Windcaller", { 17 }, "17-18" }, { "Blackwood Totemic", { 148 }, "17-18" } } },  -- Recipe: Lesser Spellblasting Potion
    [6663] = { spell = 8240, drops = { { "Burning Blade Toxicologist", { 17 }, "14" }, { "Gesharahan", { 17 }, "20" }, { "Engineer Whirleygig", { 17 }, "19" } }, dropCount = 100, world = true },  -- Recipe: Elixir of Giant Growth
    [250983] = { spell = 1251736, drops = { { "Raging Rot Hide", { 130 }, "18-19" } } },  -- Recipe: Lesser Frenzy Potion
    [250388] = { spell = 1250801, favor = { 45 }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Elixir of Lesser Intellect
    [250367] = { spell = 1250780, favor = { 45 }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Lesser Cleric's Elixir
    [6053] = { spell = 7255, vendors = { { "Xandar Goodbeard", { 38 }, "A" }, { "Kzixx", { 10 }, "AH" }, { "Hula'mahi", { 17 }, "H" } } },  -- Recipe: Holy Protection Potion
    [3393] = { spell = 3172, drops = { { "Razorfen Servitor", { 17 }, "23-24" }, { "Takk the Leaper", { 17 }, "19" }, { "Gatekeeper Kordurus", { 406 }, "25" } }, dropCount = 306, world = true, objects = { { "Kolkar's Booty", { 17 } } } },  -- Recipe: Minor Magic Resistance Potion
    [250382] = { spell = 1250795, drops = { { "Bloodfury Harpy", { 406 }, "23-24" } } },  -- Recipe: Elixir of Spirit
    [250378] = { spell = 1250791, favor = { 45 }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Lesser Arcane Elixir
    [3394] = { spell = 3174, drops = { { "Scarlet Augur", { 85 }, "30-31" }, { "Cenarion Caretaker", { 406 }, "25-26" }, { "Xabraxxis", { 148 }, "19" } }, dropCount = 140, world = true, objects = { { "Solid Chest", { 10, 11 } }, { "Large Iron Bound Chest", {  } } } },  -- Recipe: Potion of Poison Cleansing
    [250990] = { spell = 1251743, favor = { 45 }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Mender's Potion
    [250389] = { spell = 1250802, drops = { { "Galak Mauler", { 400 }, "27-28" } } },  -- Recipe: Elixir of Intellect
    [6054] = { spell = 7256, vendors = { { "Christoph Jeffcoat", { 267 }, "H" }, { "Harklan Moongrove", { 331 }, "A" } } },  -- Recipe: Shadow Protection Potion
    [250978] = { spell = 1251731, favor = { 45 }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Spellblasting Potion
    [3396] = { spell = 2333, drops = { { "Murkdeep", { 148 }, "19" }, { "Ward Guardian", { 491 }, "31" }, { "Ol' Sooty", { 38 }, "20" } }, dropCount = 290, world = true, objects = { { "Large Iron Bound Chest", {  } }, { "Large Solid Chest", {  } } } },  -- Recipe: Elixir of Lesser Agility
    [273085] = { spell = 1263005, drops = { { "Rath'mael", { 16611 }, "" } } },  -- Blueprint: Fermenter
    [250984] = { spell = 1251737, favor = { 45 }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Frenzy Potion
    [250368] = { spell = 1250781, drops = { { "Xavian Hellcaller", { 331 }, "29-30" } } },  -- Recipe: Cleric's Elixir
    [250370] = { spell = 1250783, drops = { { "Kolkar Centaur", { 405 }, "30-31" } } },  -- Recipe: Elixir of Fortitude
    [6211] = { spell = 3188, drops = { { "Splinter Fist Fire Weaver", { 10 }, "26-27" }, { "Splinter Fist Firemonger", { 10 }, "28-29" }, { "Mudsnout Shaman", { 267 }, "27-28" } }, dropCount = 258, world = true, objects = { { "Large Iron Bound Chest", {  } } } },  -- Recipe: Elixir of Ogre's Strength
    [250385] = { spell = 1250798, drops = { { "Shadethicket Oracle", { 331 }, "30" } } },  -- Recipe: Elixir of Strength
    [5642] = { spell = 6624, vendors = { { "Kor'geld", { 1637 }, "H" }, { "Ulthir", { 1657 }, "A" }, { "Soolie Berryfizz", { 1537 }, "A" }, { "Vendor-Tron 1000", { 405 }, "AH" } } },  -- Recipe: Free Action Potion
    [250383] = { spell = 1250796, favor = { 120, "F" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Elixir of Greater Spirit
    [6055] = { spell = 7257, vendors = { { "Nandar Branson", { 267 }, "A" }, { "Jeeda", { 406 }, "H" } } },  -- Recipe: Fire Protection Potion
    [6068] = { spell = 3449, vendors = { { "Bliztik", { 10 }, "AH" }, { "Montarr", { 400 }, "H" }, { "Vendor-Tron 1000", { 405 }, "AH" } } },  -- Recipe: Shadow Oil
    [5643] = { spell = 6618, vendors = { { "Hagrus", { 1637 }, "H" }, { "Ulthir", { 1657 }, "A" }, { "Vendor-Tron 1000", { 405 }, "AH" } } },  -- Recipe: Great Rage Potion
    [250377] = { spell = 1250790, favor = { 120, "F" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Greater Mageblood Elixir
    [250991] = { spell = 1251744, quests = { { "Badlands Reagent Run II", 2203, 3, 44, 2 }, { "Badlands Reagent Run II", 2501, 38, 44, 1 } } },  -- Recipe: Greater Mender's Potion
    [3831] = { spell = 3451, drops = { { "Reginald Holmsby", { 16591 }, "38" }, { "Mad Marrius", { 16591 }, "41" }, { "Twilight Forgemaster", { 16591 }, "46" } }, dropCount = 236, world = true, objects = { { "Captain's Chest", { 440 } }, { "Large Iron Bound Chest", {  } } } },  -- Recipe: Troll's Blood Elixir
    [250979] = { spell = 1251732, vendors = { { "Gorhak", { 405 }, "AH" }, { "Molkar", { 405 }, "AH" } }, quests = { { "A New Need for Shadow Protection", 92754, 405, 35, 3 } } },  -- Recipe: Greater Spellblasting Potion
    [17709] = { spell = 21923, objects = { { "Smokywood Pastures Special Gift", {  } }, { "Ticking Present", {  } } }, note = "WINTER_VEIL" },  -- Recipe: Elixir of Frost Power
    [6056] = { spell = 7258, vendors = { { "Drovnar Strongbrew", { 45 }, "A" }, { "Glyx Brewright", { 33 }, "AH" } } },  -- Recipe: Frost Protection Potion
    [250985] = { spell = 1251738, vendors = { { "Gorhak", { 405 }, "AH" }, { "Molkar", { 405 }, "AH" } }, quests = { { "A New Need for Shadow Protection", 92754, 405, 35, 3 } } },  -- Recipe: Greater Frenzy Potion
    [6057] = { spell = 7259, vendors = { { "Glyx Brewright", { 33 }, "AH" }, { "Alchemist Pestlezugg", { 440 }, "AH" }, { "Logannas", { 357 }, "A" }, { "Bronk", { 357 }, "H" } } },  -- Recipe: Nature Protection Potion
    [3832] = { spell = 3453, drops = { { "Roloch", { 33 }, "38" }, { "Tomb Fiend", { 722 }, "35" }, { "Risen Terror", { 16544 }, "" } }, dropCount = 306, world = true, objects = { { "Ancient Treasure", {  } }, { "Large Iron Bound Chest", {  } } } },  -- Recipe: Elixir of Detect Lesser Invisibility
    [250369] = { spell = 1250782, favor = { 120, "F" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Greater Cleric's Elixir
    [250363] = { spell = 1250776, drops = { { "Nether Sorceress", { 405 }, "39-40" } } },  -- Recipe: Potion of Predatory Senses
    [250371] = { spell = 1250784, favor = { 120, "F" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Elixir of Greater Fortitude
    [14634] = { spell = 3454, vendors = { { "Bro'kin", { 36 }, "AH" } } },  -- Recipe: Frost Oil
    [10644] = { spell = 11456, vendors = { { "Nixx Sprocketspring", { 440 }, "AH" }, { "Vazario Linkgrease", { 17 }, "AH" }, { "Melbin Powderfuse", { 16591 }, "AH" } } },  -- Recipe: Goblin Rocket Fuel
    [9293] = { spell = 11453, drops = { { "Twilight Forgemaster", { 16591 }, "46" }, { "Stromgarde Cavalryman", { 45 }, "36-37" }, { "Ground Pounder", { 440 }, "41-43" } }, dropCount = 298, world = true, objects = { { "Large Iron Bound Chest", {  } }, { "Large Darkwood Chest", {  } } } },  -- Recipe: Magic Resistance Potion
    [4624] = { spell = 4942, quests = { { "Liquid Stone", 715, 3, 37, 3 } } },  -- Recipe: Lesser Stoneshield Potion
    [9303] = { spell = 11459, vendors = { { "Alchemist Pestlezugg", { 440 }, "AH" } } },  -- Recipe: Philosopher's Stone
    [9294] = { spell = 11458, drops = { { "Retherokk the Berserker", { 47 }, "48" }, { "Zul'arek Hatefowler", { 47 }, "43" }, { "Vile Priestess Hexx", { 47 }, "51" } }, dropCount = 46, world = true },  -- Recipe: Wildvine Potion
    [250992] = { spell = 1251745, drops = { { "Vilebranch Witch Doctor", { 47 }, "46-47" } } },  -- Recipe: Superior Mender's Potion
    [9295] = { spell = 11464, drops = { { "Lord Aliden Perenolde", { 36 }, "41" }, { "Fozruk", { 45 }, "42" }, { "Maraudine Stormer", { 405 }, "39-40" } }, dropCount = 347, world = true, objects = { { "Large Darkwood Chest", {  } }, { "Ancient Treasure", {  } } } },  -- Recipe: Invisibility Potion
    [250980] = { spell = 1251733, drops = { { "Spitelash Screamer", { 16 }, "47-48" } } },  -- Recipe: Superior Spellblasting Potion
    [9297] = { spell = 11468, drops = { { "Emeriss", { 10, 47 }, "" }, { "Azuregos", { 16, 15532 }, "" }, { "Lethon", { 10, 47 }, "" } }, dropCount = 35, world = true, objects = { { "Solid Chest", { 47, 16 } }, { "Ancient Treasure", {  } } } },  -- Recipe: Draught of Dream Vision
    [9296] = { spell = 11466, drops = { { "Skeletal Flayer", { 28 }, "50-51" }, { "Slavering Ghoul", { 28 }, "50-52" } } },  -- Recipe: Gift of Arthas
    [250986] = { spell = 1251739, drops = { { "Northspring Roguefeather", { 357 }, "48-49" } } },  -- Recipe: Superior Frenzy Potion
    [250997] = { spell = 1251751, favor = { 120, "F" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Dragonfire Potion
    [9298] = { spell = 11472, drops = { { "Mana-Rich Frenzy", { 16550 }, "" }, { "Stegodon", { 490 }, "52-53" }, { "Thenan", { 45 }, "42" } }, dropCount = 347, world = true, objects = { { "Captain's Chest", { 440 } }, { "Ancient Treasure", {  } } } },  -- Recipe: Elixir of Giants
    [9302] = { spell = 11473, vendors = { { "Logannas", { 357 }, "A" }, { "Bronk", { 357 }, "H" } } },  -- Recipe: Ghost Dye
    [236754] = { spell = 1244421, vendors = { { "Gorn One Eye", { 361 }, "AH" } }, quests = { { "Running Firewater", 86927, 16, 53, 3 } } },  -- Recipe: Distilled Firewater
    [21547] = { spell = 26277, drops = { { "Dark Iron Slaver", { 51 }, "45-46" }, { "Dark Iron Taskmaster", { 51 }, "47-48" }, { "Dark Iron Watchman", { 51 }, "44-45" } } },  -- Recipe: Elixir of Holy Power
    [9301] = { spell = 11476, vendors = { { "Maria Lumere", { 1519 }, "A" }, { "Algernon", { 1497 }, "H" } } },  -- Recipe: Elixir of Shadow Power
    [250365] = { spell = 1250778, favor = { 180, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Elixir of the Phalanx
    [3395] = { spell = 3175, drops = { { "Murta Grimgut", { 1176 }, "44" }, { "Gusting Vortex", { 440 }, "43-45" }, { "Kargra the Blind", { 16591 }, "46" } }, dropCount = 360, world = true, objects = { { "Ancient Treasure", {  } }, { "Solid Chest", { 46, 16 } } } },  -- Recipe: Limited Invulnerability Potion
    [9300] = { spell = 11477, vendors = { { "Rartar", { 8 }, "H" }, { "Nina Lightbrew", { 4 }, "A" } } },  -- Recipe: Potion of Demon Slaying
    [13476] = { spell = 17552, drops = { { "Blackrock Slayer", { 46 }, "56-57" } } },  -- Recipe: Mighty Rage Potion
    [13477] = { spell = 17553, vendors = { { "Ulthir", { 1657 }, "A" }, { "Algernon", { 1497 }, "H" } } },  -- Recipe: Superior Mana Potion
    [250995] = { spell = 1251749, favor = { 180, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Caustic Smog Potion
    [13478] = { spell = 17554, vendors = { { "Kor'geld", { 1637 }, "H" }, { "Soolie Berryfizz", { 1537 }, "A" } } },  -- Recipe: Elixir of Superior Defense
    [13479] = { spell = 17555, drops = { { "Scarlet Archmage", { 139 }, "55-57" }, { "Scarlet Curate", { 139 }, "55-56" }, { "Scarlet Cleric", { 139 }, "54-55" } }, dropCount = 4 },  -- Recipe: Elixir of the Sages
    [13481] = { spell = 17557, objects = { { "Small Brown-wrapped Package", {  } } } },  -- Recipe: Elixir of Brute Force
    [250364] = { spell = 1250777, favor = { 180, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Elixir of Cunning
    [250386] = { spell = 1250799, favor = { 180, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Elixir of Ferocity
    [250374] = { spell = 1250787, favor = { 180, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Elixir of Sages
    [250384] = { spell = 1250797, favor = { 180, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Elixir of the Whale
    [20012] = { rep = { "Zandalar Tribe", "F" }, spell = 24366, vendors = { { "Rin'wosho the Trader", { 33 }, "AH" } } },  -- Recipe: Greater Dreamless Sleep
    [20011] = { rep = { "Zandalar Tribe", "R" }, spell = 24365, vendors = { { "Rin'wosho the Trader", { 33 }, "AH" } } },  -- Recipe: Mageblood Elixir
    [250994] = { spell = 1251748, favor = { 180, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Potion of Venomous Blood
    [13482] = { rep = { "Argent Dawn", "H" }, spell = 17559, vendors = { { "Argent Quartermaster Hasana", { 85 }, "AH" }, { "Argent Quartermaster Lightspark", { 28 }, "AH" }, { "Quartermaster Miranda Breechlock", { 139 }, "AH" } } },  -- Recipe: Transmute Air to Fire
    [12958] = { spell = 17187, vendors = { { "Alchemist Pestlezugg", { 440 }, "AH" } } },  -- Recipe: Transmute Arcanite
    [13489] = { spell = 17566, drops = { { "Lethon", { 10, 47 }, "" }, { "Emeriss", { 10, 47 }, "" }, { "Azuregos", { 16, 15532 }, "" } }, dropCount = 33, world = true, objects = { { "Large Solid Chest", {  } } } },  -- Recipe: Transmute Earth to Life
    [13484] = { rep = { "Timbermaw Hold", "F" }, spell = 17561, vendors = { { "Meilosh", { 361 }, "AH" } } },  -- Recipe: Transmute Earth to Water
    [13483] = { spell = 17560, vendors = { { "Plugger Spazzring", { 1584 }, "AH" } } },  -- Recipe: Transmute Fire to Earth
    [284871] = { spell = 1317279, drops = { { "Mazzogore", { 616 }, "60" }, { "Felguard Sentinel", { 616 }, "58-59" } } },  -- Recipe: Transmute Legionite
    [13488] = { spell = 17565, drops = { { "Ysondre", { 10, 47 }, "" }, { "Emeriss", { 10, 47 }, "" }, { "Lethon", { 10, 47 }, "" } }, dropCount = 32, world = true, objects = { { "Dark Coffer", {  } }, { "Large Solid Chest", { 28 } } } },  -- Recipe: Transmute Life to Earth
    [13486] = { spell = 17563, drops = { { "Emeriss", { 10, 47 }, "" }, { "Taerar", { 10, 47 }, "" }, { "Ysondre", { 10, 47 }, "" } }, dropCount = 42, world = true, objects = { { "Large Solid Chest", {  } }, { "Dark Coffer", {  } } } },  -- Recipe: Transmute Undeath to Water
    [13485] = { spell = 17562, vendors = { { "Magnus Frostwake", { 28 }, "AH" } } },  -- Recipe: Transmute Water to Air
    [13487] = { spell = 17564, drops = { { "Ysondre", { 10, 47 }, "" }, { "Azuregos", { 16, 15532 }, "" }, { "Lethon", { 10, 47 }, "" } }, dropCount = 19, world = true, objects = { { "Solid Chest", { 46, 16 } } } },  -- Recipe: Transmute Water to Undeath
    [13491] = { spell = 17571, drops = { { "Jadefire Rogue", { 361 }, "50-51" }, { "Legashi Blackguard", { 16 }, "53-54" }, { "Legashi Rogue", { 16 }, "51-53" } } },  -- Recipe: Elixir of the Mongoose
    [250373] = { spell = 1250786, favor = { 180, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Elixir of the Owl
    [13490] = { spell = 17570, drops = { { "Taerar", { 10, 47 }, "" }, { "Shy-Rotam", { 618 }, "60" }, { "Emeriss", { 10, 47 }, "" } }, dropCount = 171, world = true, objects = { { "Large Solid Chest", {  } }, { "Dark Coffer", {  } } } },  -- Recipe: Greater Stoneshield Potion
    [250993] = { spell = 1251747, favor = { 180, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Major Mender's Potion
    [250999] = { spell = 1251753, vendors = { { "Maria Lumere", { 1519 }, "A" }, { "Algernon", { 1497 }, "H" } }, quests = { { "Gettin' Buzzed", 89013, 16, 48, 1 }, { "Gettin' Buzzed", 91608, 16, 48, 2 } } },  -- Recipe: Potion of Beast Slaying
    [250998] = { spell = 1251752, favor = { 180, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Potion of Elemental Purging
    [250379] = { spell = 1250792, favor = { 180, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Elixir of Nature Power
    [250372] = { spell = 1250785, favor = { 180, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Elixir of Wicked Regeneration
    [13493] = { spell = 17573, drops = { { "Azuregos", { 16, 15532 }, "" }, { "Emeriss", { 10, 47 }, "" }, { "Ysondre", { 10, 47 }, "" } }, dropCount = 46, world = true, objects = { { "Supply Crate", { 16593 } } } },  -- Recipe: Greater Arcane Elixir
    [20013] = { rep = { "Zandalar Tribe", "E" }, spell = 24367, vendors = { { "Rin'wosho the Trader", { 33 }, "AH" } } },  -- Recipe: Living Action Potion
    [250981] = { spell = 1251734, favor = { 180, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Major Spellblasting Potion
    [13492] = { spell = 17572, drops = { { "Taerar", { 10, 47 }, "" }, { "Ysondre", { 10, 47 }, "" }, { "Lethon", { 10, 47 }, "" } }, dropCount = 113, world = true, objects = { { "Solid Chest", { 139, 616 } }, { "Supply Crate", { 16593 } } } },  -- Recipe: Purification Potion
    [13497] = { spell = 17577, drops = { { "Cobalt Mageweaver", { 618 }, "57-58" } } },  -- Recipe: Greater Arcane Protection Potion
    [13494] = { spell = 17574, drops = { { "Firebrand Invoker", { 1583 }, "56-57" }, { "Firebrand Pyromancer", { 1583 }, "57-58" } } },  -- Recipe: Greater Fire Protection Potion
    [13495] = { spell = 17575, drops = { { "Frostmaul Giant", { 618 }, "59-60" } } },  -- Recipe: Greater Frost Protection Potion
    [13496] = { spell = 17576, drops = { { "Decaying Horror", { 28, 139 }, "56-57" }, { "Rotting Behemoth", { 28 }, "55-56" } } },  -- Recipe: Greater Nature Protection Potion
    [13499] = { spell = 17578, drops = { { "Dark Adept", { 139 }, "58-59" }, { "Shadowmage", { 139 }, "59-60" } } },  -- Recipe: Greater Shadow Protection Potion
    [250987] = { spell = 1251740, favor = { 240, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Major Frenzy Potion
    [20014] = { rep = { "Zandalar Tribe", "H" }, spell = 24368, vendors = { { "Rin'wosho the Trader", { 33 }, "AH" } } },  -- Recipe: Major Troll's Blood Elixir
    [13501] = { spell = 17580, vendors = { { "Magnus Frostwake", { 28 }, "AH" } }, drops = { { "Darkmaster Gandling", { 2057 }, "61" } } },  -- Recipe: Major Mana Potion
    [13517] = { rep = { "Barkskin Burrow", "E" }, spell = 17632, vendors = { { "Dala Fairmaw", { 616 }, "AH" } } },  -- Recipe: Alchemist's Stone
    [273112] = { spell = 1263078, drops = { { "Ras Frostwhisper", { 2057 }, "62" } } },  -- Blueprint: Alchemy Laboratory
    [250387] = { spell = 1250800, favor = { 240, "H" }, vendors = { { "Apothecary Durelle", { 17 }, "H" }, { "Nina Surefire", { 44 }, "A" } } },  -- Recipe: Elixir of the Grizzly
    [13522] = { spell = 17638, vendors = { { "Pix Xizzix", { 33 }, "AH" } }, drops = { { "Gyth", { 1583 }, "62" } } },  -- Recipe: Flask of Chromatic Resistance
    [13520] = { spell = 17636, vendors = { { "Pix Xizzix", { 33 }, "AH" } }, drops = { { "Grand Crusader Dathrohan", { 2017 }, "62" }, { "Balnazzar", { 2017 }, "" } } },  -- Recipe: Flask of Distilled Wisdom
    [274277] = { spell = 1293559, note = "SOURCE_UNKNOWN" },  -- Recipe: Flask of Natural Accuracy
    [274278] = { spell = 1293560, note = "SOURCE_UNKNOWN" },  -- Recipe: Flask of Natural Aggression
    [274279] = { spell = 1293561, note = "SOURCE_UNKNOWN" },  -- Recipe: Flask of Natural Precision
    [274280] = { spell = 1293562, note = "SOURCE_UNKNOWN" },  -- Recipe: Flask of Natural Swiftness
    [13518] = { spell = 17634, vendors = { { "Pix Xizzix", { 33 }, "AH" } }, drops = { { "Emeriss", { 10, 47 }, "" }, { "Azuregos", { 16, 15532 }, "" }, { "Taerar", { 10, 47 }, "" } }, dropCount = 46, world = true, objects = { { "Large Solid Chest", {  } }, { "Large Mithril Bound Chest", {  } } } },  -- Recipe: Flask of Petrification
    [13521] = { spell = 17637, vendors = { { "Pix Xizzix", { 33 }, "AH" } }, drops = { { "Ras Frostwhisper", { 2057 }, "62" } } },  -- Recipe: Flask of Supreme Power
    [13519] = { spell = 17635, vendors = { { "Pix Xizzix", { 33 }, "AH" } }, drops = { { "General Drakkisath", { 1583 }, "" } } },  -- Recipe: Flask of the Titans
    [18257] = { spell = 22732, drops = { { "Magmadar", { 2717 }, "" }, { "Golemagg the Incinerator", { 2717 }, "" }, { "Garr", { 2717 }, "" } }, dropCount = 7 },  -- Recipe: Major Rejuvenation Potion
    [20761] = { rep = { "Thorium Brotherhood", "F" }, spell = 25146, vendors = { { "Lokhtos Darkbargainer", { 1584 }, "AH" } } },  -- Recipe: Transmute Elemental Fire
    -- Materials
    [730] = { note = "MOB_DROP" },
    [765] = { gathered = { 215, 16593, 12, 85 } },
    [785] = { gathered = { 17, 44, 130, 38 } },
    [1288] = { note = "MOB_DROP" },
    [2447] = { gathered = { 16593, 215, 141, 85 } },
    [2449] = { gathered = { 16593, 215, 44, 17 } },
    [2450] = { gathered = { 17, 44, 130, 10 } },
    [2452] = { gathered = { 17, 44, 130, 40 } },
    [2453] = { gathered = { 44, 406, 17, 331 } },
    [3355] = { gathered = { 33, 406, 45, 16591 } },
    [3356] = { gathered = { 33, 16591, 11, 267 } },
    [3357] = { gathered = { 15, 33, 8, 11 } },
    [3358] = { gathered = { 33, 357, 45, 15 } },
    [3369] = { gathered = { 405, 10, 16651, 11 } },
    [3371] = { note = "TRADE_SUPPLIER" },
    [3372] = { note = "TRADE_SUPPLIER" },
    [3575] = { note = "MINING" },
    [3818] = { gathered = { 15, 36, 33, 45 } },
    [3819] = { gathered = { 36 } },
    [3820] = { gathered = { 33, 11, 40, 331 } },
    [3821] = { gathered = { 33, 16591, 357, 45 } },
    [3824] = { note = "MADE_HERE" },
    [3858] = { note = "MINING" },
    [3860] = { note = "MINING" },
    [4342] = { note = "TRADE_SUPPLIER" },
    [4402] = { note = "MOB_DROP" },
    [4625] = { gathered = { 51, 440, 4, 3 } },
    [5635] = { note = "MOB_DROP" },
    [5637] = { note = "MOB_DROP" },
    [6358] = { note = "FISHING" },
    [6359] = { note = "FISHING" },
    [6370] = { note = "MADE_HERE" },
    [6371] = { note = "MADE_HERE" },
    [6522] = { note = "FISHING" },
    [7067] = { note = "ELEMENTAL" },
    [7068] = { note = "MADE_HERE" },
    [7070] = { note = "ELEMENTAL" },
    [7076] = { note = "MADE_HERE" },
    [7077] = { note = "ELEMENTAL" },
    [7078] = { note = "MADE_HERE" },
    [7080] = { note = "MADE_HERE" },
    [7082] = { note = "MADE_HERE" },
    [7972] = { note = "MOB_DROP" },
    [8153] = { gathered = { 16, 47, 357, 440 }, note = "MOB_DROP" },
    [8831] = { gathered = { 16, 47, 357, 440 } },
    [8836] = { gathered = { 139, 28, 361 } },
    [8838] = { gathered = { 357, 16, 47, 490 } },
    [8839] = { gathered = { 8, 490 } },
    [8845] = { gathered = { 47, 405 } },
    [8846] = { gathered = { 361, 4, 405, 331 } },
    [8925] = { note = "TRADE_SUPPLIER" },
    [9260] = { note = "MOB_DROP" },
    [9262] = { note = "MOB_DROP" },
    [10286] = { note = "MOB_DROP" },
    [10620] = { note = "MINING" },
    [11176] = { note = "ENCHANTING" },
    [12359] = { note = "MINING" },
    [12363] = { note = "MINING" },
    [12803] = { note = "MADE_HERE" },
    [12804] = { note = "MOB_DROP" },
    [12808] = { note = "MADE_HERE" },
    [12938] = { note = "MOB_DROP" },
    [13422] = { note = "FISHING" },
    [13423] = { note = "MADE_HERE" },
    [13463] = { gathered = { 16, 139, 490, 616 } },
    [13464] = { gathered = { 16, 490, 139, 361 } },
    [13465] = { gathered = { 618, 139, 16, 490 } },
    [13466] = { gathered = { 139, 28, 361 } },
    [13467] = { gathered = { 618 } },
    [13468] = { gathered = { 46, 1377, 618, 139 } },
    [18256] = { note = "TRADE_SUPPLIER" },
    [19943] = { note = "MOB_DROP" },
    [248819] = { vendors = { { "Mister Graphed", { 16591 }, "AH" } }, note = "FEL_CRYSTAL" },
    [248821] = { gathered = { 616 } },
    [248822] = { gathered = { 616 }, vendors = { { "Mister Graphed", { 16591 }, "AH" } }, note = "SCARCE" },
    [248823] = { gathered = { 616 } },
    [249274] = { gathered = { 139, 16, 618, 361 } },
    [249391] = { note = "SCARCE" },
    [249399] = { note = "SCARCE" },
    [249424] = { gathered = { 36 } },
    [251291] = { note = "MINING" },
    [273125] = { drops = { { "Ras Frostwhisper", { 2057 }, "62" } } },
}

-- The special trainers who teach the Discolored Healing Potions after a
-- short questline (Wowhead Alchemy guides, November 2026).
ns.SPECIAL_TRAINERS = {
    { "Odd Child", { 40 }, "A" },
    { "Apothecary Renferrel", { 130 }, "H" },
}

-- Alchemy trainers (Wowhead "Alchemy Overview" guide for Forever, 7 November
-- 2026): name, area ID, side, and the rank cap they teach. In Forever each
-- Alchemy trainer teaches a single rank.
ns.TRAINERS = {
    { "Cyndra Kindwhisper", 141, "A", 75 },
    { "Ghak Healtouch", 38, "A", 75 },
    { "Alchemist Mallory", 12, "A", 75 },
    { "Iaadaria Bitterwind", 16593, "A", 75 },
    { "Tel'Athir", 1519, "A", 75 },
    { "Vosur Brakthel", 1537, "A", 75 },
    { "Milla Fairancora", 1657, "A", 75 },
    { "Kylanna", 331, "A", 150 },
    { "Lilyssia Nightbreeze", 1519, "A", 150 },
    { "Tally Berryfizz", 1537, "A", 150 },
    { "Ainethil", 1657, "A", 225 },
    { "Linzy Blackbolt", 36, "A", 225 },
    { "Kylanna Windwhisper", 357, "A", 300 },
    { "Carolai Anise", 85, "H", 75 },
    { "Miao'zan", 14, "H", 75 },
    { "Kray", 1638, "H", 75 },
    { "Whuut", 1637, "H", 75 },
    { "Doctor Martin Felben", 1497, "H", 75 },
    { "Bena Winterhoof", 1638, "H", 150 },
    { "Yelmak", 1637, "H", 150 },
    { "Doctor Marsh", 1497, "H", 150 },
    { "Serge Hinott", 267, "H", 150 },
    { "Doctor Herbert Halsey", 1497, "H", 225 },
    { "Rogvar", 8, "H", 300 },
    { "Nyassa Swiftdraught", 16593, "AH", 75 },
    { "Valiena Swiftgale", 16593, "AH", 75 },
    { "Jaxin Chong", 33, "AH", 150 },
    { "Master Mycologist Shurome", 361, "AH", 300 },
}

-- Ranks: the skill cap of each rank, the skill at which the next rank can
-- be learned and the character level it needs.
ns.RANKS = {
    { key = "RANK_APPRENTICE", max = 75,  learnAt = 1,   level = 5 },
    { key = "RANK_JOURNEYMAN", max = 150, learnAt = 50,  level = 10 },
    { key = "RANK_EXPERT",     max = 225, learnAt = 125, level = 20 },
    { key = "RANK_ARTISAN",    max = 300, learnAt = 200, level = 35 },
}

ns.PARTS = {}
ns.TOOLS = {}
ns.MAX_SKILL = 300
ns.SKILL_LINE = 171
ns.PROFESSION_SPELL = 2259
