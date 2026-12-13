local _, PP = ...
local ns = PP.Profession("Cooking")
-- Copied without changes from CookingAssistant 1.4.2 (Data.lua): do not edit here.

-- Leveling route from 1 to 300, taken from Wowhead's WoW Forever
-- Cooking leveling guide (updated 3 November 2026).
--
-- Every step uses game IDs, never names, so the client shows each recipe
-- and material in the player's own language.
--   min, max   : skill range covered by the step
--   spell      : recipe spell ID (its name comes from the client)
--   product    : item the recipe makes (its icon is shown for the step)
--   crafts     : number of crafts the guide plans for the whole step
--   mats       : { itemID, total quantity for the whole step }
--   source     : "known", "trainer", "vendor", "drop" or "quest"
--   recipeItem : recipe item to buy or find (see ns.SOURCES)
-- A recipe the character already knows is always shown as known.
ns.STEPS = {
    { min = 1,   max = 50,  spell = 7751,  product = 6290,  crafts = 49,  source = "known", recipeItem = 6325,
      mats = { { 6291, 49 } } },                                          -- Brilliant Smallfish
    { min = 50,  max = 100, spell = 7753,  product = 4592,  crafts = 51,  source = "vendor", recipeItem = 6328,
      mats = { { 6289, 51 } } },                                          -- Longjaw Mud Snapper
    { min = 100, max = 175, spell = 7755,  product = 4593,  crafts = 120, source = "vendor", recipeItem = 6330,
      mats = { { 6308, 120 } } },                                         -- Bristle Whisker Catfish
    { min = 175, max = 225, spell = 20916, product = 8364,  crafts = 51,  source = "vendor", recipeItem = 17062,
      mats = { { 8365, 51 } } },                                          -- Mithril Headed Trout
    { min = 225, max = 275, spell = 18238, product = 6887,  crafts = 51,  source = "vendor", recipeItem = 13939,
      mats = { { 4603, 51 } } },                                          -- Spotted Yellowtail
    { min = 275, max = 300, spell = 18246, product = 13934, crafts = 25,  source = "vendor", recipeItem = 13948,
      mats = { { 13893, 25 }, { 2692, 25 }, { 3713, 25 } } },             -- Mightfish Steak
}

-- Where to get recipes, books and materials, from Wowhead's WoW Forever
-- database (29 November 2026). Zones are area IDs: the client gives their
-- name in the player's language. Sides: "A" Alliance, "H" Horde, "AH" both.
--   vendors : { name, { zones }, side }
--   drops   : { monster, { zones }, "min-max level" }, dropCount = monsters in total
--   quests  : { name, questID, zone, level }
--   fished  : { zones }
--   note    : text key for a general hint
ns.SOURCES = {
    -- Recipes
    [6325]  = { vendors = { { "Tharynn Bouden", { 12 }, "A" }, { "Khara Deepwater", { 38 }, "A" }, { "Sewa Mistrunner", { 1638 }, "H" },
                { "Martine Tramblay", { 85 }, "H" }, { "Nyoma", { 141 }, "A" }, { "Lizbeth Cromwell", { 1497 }, "H" },
                { "Catherine Leland", { 1519 }, "A" }, { "Harn Longcast", { 215 }, "H" } } },
    [6328]  = { vendors = { { "Tharynn Bouden", { 12 }, "A" }, { "Khara Deepwater", { 38 }, "A" }, { "Naal Mistrunner", { 1638 }, "H" },
                { "Nyoma", { 141 }, "A" }, { "Lizbeth Cromwell", { 1497 }, "H" }, { "Tansy Puddlefizz", { 1537 }, "A" },
                { "Killian Sanatha", { 130 }, "H" }, { "Harn Longcast", { 215 }, "H" } } },
    [6330]  = { vendors = { { "Kilxx", { 17 }, "AH" }, { "Lindea Rabonne", { 267 }, "A" }, { "Derak Nightfall", { 267 }, "H" },
                { "Naal Mistrunner", { 1638 }, "H" }, { "Sewa Mistrunner", { 1638 }, "H" }, { "Ronald Burch", { 1497 }, "H" },
                { "Catherine Leland", { 1519 }, "A" }, { "Gritta Chumwater", { 16591 }, "AH" } } },
    [17062] = { vendors = { { "Kelsey Yance", { 33 }, "AH" }, { "Lindea Rabonne", { 267 }, "A" }, { "Stuart Fleming", { 11 }, "A" },
                { "Shankys", { 1637 }, "H" }, { "Heldan Galesong", { 148 }, "A" }, { "Lizbeth Cromwell", { 1497 }, "H" },
                { "Tansy Puddlefizz", { 1537 }, "A" }, { "Wulan", { 405 }, "H" } } },
    [13939] = { vendors = { { "Gikkix", { 440 }, "AH" } } },
    [13948] = { vendors = { { "Vivianna", { 357 }, "A" }, { "Sheendra Tallgrass", { 357 }, "H" } } },
    -- Expert Cookbook (Expert rank)
    [16072] = { vendors = { { "Shandrina", { 331 }, "A" }, { "Wulan", { 405 }, "H" } } },
    -- Raw fish
    [6291]  = { fished = { 12, 1, 85, 215, 1519, 16593 } },
    [6289]  = { fished = { 12, 1519, 1637, 1638, 1537, 16593 },
                vendors = { { "Khara Deepwater", { 38 }, "A" }, { "Vernon Hale", { 44 }, "A" }, { "Wigcik", { 33 }, "AH" },
                { "Kilxx", { 17 }, "AH" }, { "Stuart Fleming", { 11 }, "A" }, { "Laird", { 148 }, "A" } } },
    [6308]  = { fished = { 44, 406, 331, 15, 1519, 1637 },
                vendors = { { "Kilxx", { 17 }, "AH" }, { "Wigcik", { 33 }, "AH" }, { "Vernon Hale", { 44 }, "A" },
                { "Khara Deepwater", { 38 }, "A" }, { "Hal McAllister", { 267 }, "A" }, { "Laird", { 148 }, "A" } } },
    [8365]  = { fished = { 15, 405, 33, 45, 36, 16544 },
                dropCount = 2, drops = { { "Highland Tortoise", { 11, 16732 }, "26-26" }, { "Highland Snapper", { 16732 }, "" } } },
    [4603]  = { fished = { 33, 440, 15, 16, 357, 16591 },
                vendors = { { "Wigcik", { 33 }, "AH" }, { "Kilxx", { 17 }, "AH" }, { "Vernon Hale", { 44 }, "A" },
                { "Khara Deepwater", { 38 }, "A" }, { "Stuart Fleming", { 11 }, "A" }, { "Hal McAllister", { 267 }, "A" } } },
    [13893] = { fished = { 16 } },
    -- Spices
    [2692]  = { note = "TRADE_SUPPLIER" },
    [3713]  = { note = "TRADE_SUPPLIER" },
}

-- Profession ranks: highest skill each rank allows, the skill at which the
-- next rank can be learned, the character level it needs, and how it is
-- learned when it is not at the trainer.
ns.RANKS = {
    { key = "RANK_APPRENTICE", max = 75,  learnAt = 1,   level = 5 },
    { key = "RANK_JOURNEYMAN", max = 150, learnAt = 50,  level = 10 },
    { key = "RANK_EXPERT",     max = 225, learnAt = 125, how = "RANK_HOW_EXPERT", book = 16072 },
    { key = "RANK_ARTISAN",    max = 300, learnAt = 225, how = "RANK_HOW_ARTISAN" },
}

ns.PARTS = {}
ns.TOOLS = {}
ns.CAMPFIRE_SPELL = 818
ns.MAX_SKILL = 300
ns.SKILL_LINE = 185
ns.PROFESSION_SPELL = 2550
