local _, PP = ...
local ns = PP.Profession("Fishing")
-- Copied without changes from FishingAssistant 1.5.2 (Data.lua): do not edit here.

-- Leveling route from 1 to 300, from Wowhead's Fishing guide for
-- WoW Forever (updated 2 December 2026, same zones). Fishing skill only depends on
-- the number of fish you catch, not on the zone, so the route picks zones
-- where fish stop getting away at the right skill.
--   min, max : skill range of the step
--   zones    : area IDs where to fish, by faction (A, H) and for everyone (N)
--   label    : text key used instead of the zone list when there are many
--   safe     : effective skill at which no fish gets away in those zones
--   fish     : an item caught there (used for the step icon)
ns.STEPS = {
    { min = 1,   max = 75,  label = "ZONES_STARTER", safe = 25, fish = 6291,
      zones = { A = { 12, 1, 141 }, H = { 14, 215, 85 }, N = { 16593 } } },
    { min = 75,  max = 150, label = "ZONES_CITY", safe = 75, fish = 6289,
      zones = { A = { 1519, 1537, 1657 }, H = { 1637, 1638, 1497 } } },
    { min = 150, max = 225, safe = 225, fish = 8365,
      zones = { A = { 15 }, H = { 33 } } },
    { min = 225, max = 300, safe = 300, fish = 13756,
      zones = { N = { 440 } } },
}

-- Fishing needed in each zone, from the "Fishing Requirements by Zone"
-- table of Wowhead's Fishing guide for WoW Forever (4 December 2026):
-- [area ID] = { skill needed to fish there, skill from which no fish gets
-- away, text key of a part of the zone with another value (optional) }.
ns.ZONE_SKILL = {
    -- 1 / 25: starting zones
    [1] = { 1, 25 }, [14] = { 1, 25 }, [12] = { 1, 25 }, [215] = { 1, 25 },
    [141] = { 1, 25 }, [85] = { 1, 25 }, [16593] = { 1, 25 },
    -- 1 / 75
    [17] = { 1, 75 }, [148] = { 1, 75 }, [1657] = { 1, 75 }, [1537] = { 1, 75 },
    [38] = { 1, 75 }, [1637] = { 1, 75 }, [130] = { 1, 75 }, [1519] = { 1, 75 },
    [1638] = { 1, 75 }, [1497] = { 1, 75 }, [40] = { 1, 75 },
    -- 55 / 150
    [331] = { 55, 150 }, [10] = { 55, 150 }, [267] = { 55, 150 },
    [44] = { 55, 150 }, [406] = { 55, 150 }, [11] = { 55, 150 },
    -- 130 / 225 (Jaguero Isle in Stranglethorn Vale: 205 / 300)
    [36] = { 130, 225 }, [45] = { 130, 225 }, [405] = { 130, 225 },
    [15] = { 130, 225 }, [33] = { 130, 225, "PART_JAGUERO" }, [8] = { 130, 225 },
    [400] = { 130, 225 },
    -- 205 / 300 (Azshara's Bay of Storms, Hetaera's Clutch and Scalebeard's
    -- Cave, and Feralas' Jademir Lake: 330 / 425)
    [16] = { 205, 300, "PART_AZSHARA" }, [361] = { 205, 300 },
    [357] = { 205, 300, "PART_JADEMIR" }, [47] = { 205, 300 }, [493] = { 205, 300 },
    [440] = { 205, 300 }, [490] = { 205, 300 }, [28] = { 205, 300 },
    -- 330 / 425 (players report that fish can still get away at 425)
    [46] = { 330, 425 }, [41] = { 330, 425 }, [139] = { 330, 425 },
    [1377] = { 330, 425 }, [618] = { 330, 425 }, [1977] = { 330, 425 },
}

-- Ranks. Apprentice and Journeyman come from Fishing trainers; Expert from
-- a book; Artisan from a quest.
ns.RANKS = {
    { key = "RANK_APPRENTICE", max = 75,  learnAt = 1,   level = 1 },
    { key = "RANK_JOURNEYMAN", max = 150, learnAt = 50,  level = 1 },
    { key = "RANK_EXPERT",     max = 225, learnAt = 125, level = 20, how = "RANK_HOW_EXPERT", book = 16083 },
    { key = "RANK_ARTISAN",    max = 300, learnAt = 225, level = 35, how = "RANK_HOW_ARTISAN" },
}

-- Fishing trainers: name, area ID, faction ("A", "H" or "AH").
ns.TRAINERS = {
    { "Arnold Leland", 1519, "A" }, { "Grimnur Stonebrand", 1537, "A" }, { "Astaia", 1657, "A" },
    { "Lee Brown", 12, "A" }, { "Paxton Ganter", 1, "A" }, { "Androl Oakhand", 141, "A" },
    { "Warg Deepwater", 38, "A" }, { "Matthew Hooper", 44, "A" }, { "Harold Riggs", 11, "A" },
    { "Donald Rabonne", 267, "A" }, { "Brannock", 357, "A" },
    { "Lumak", 1637, "H" }, { "Kah Mistrunner", 1638, "H" }, { "Armand Cromwell", 1497, "H" },
    { "Lau'Tiki", 14, "H" }, { "Uthan Stillwater", 215, "H" }, { "Clyde Kellen", 85, "H" },
    { "Kil'Hiwana", 331, "H" }, { "Lui'Mala", 405, "H" }, { "Katoom the Angler", 47, "H" },
    { "Myizz Luckycatch", 33, "AH" }, { "Fenn Fairweather", 16593, "AH" },
    { "Baelann Swiftcurrent", 16593, "AH" }, { "Krix", 16591, "AH" },
}

-- Fishing items: kind, fishing bonus, fishing skill needed to use it,
-- faction ("A" or "H" when only one faction can get it), "buy" for
-- lures sold by vendors.
--   food    : temporary Fishing boost; level = character level needed,
--             cook = { Cooking skill, recipe item } when the player can cook it
--   enchant : gloves enchantment (spell ID) taught by the formula, with
--             the Enchanting skill it needs
-- Foods, enchantment and Fish Bowl: Wowhead's Fishing guide for Forever
-- (updated 2 December 2026), sources checked on Wowhead on 3 December 2026.
ns.FISHING_ITEMS = {
    { item = 6256,   kind = "pole", boost = 0,   min = 1 },   -- Fishing Pole
    { item = 12225,  kind = "pole", boost = 3,   min = 1,   side = "A" }, -- Blump Family Fishing Pole (Alliance quest)
    { item = 6365,   kind = "pole", boost = 5,   min = 10 },  -- Strong Fishing Pole
    { item = 285094, kind = "pole", boost = 15,  min = 50 },  -- Ravaged Fishing Pole
    { item = 6367,   kind = "pole", boost = 20,  min = 100 }, -- Big Iron Fishing Pole
    { item = 19022,  kind = "pole", boost = 25,  min = 100, side = "H" }, -- Nat Pagle's Extreme Angler FC-5000
    { item = 19970,  kind = "pole", boost = 35,  min = 300 }, -- Arcanite Fishing Pole
    { item = 6529,   kind = "lure", boost = 25,  min = 1,   buy = true }, -- Shiny Bauble
    { item = 6530,   kind = "lure", boost = 50,  min = 50,  buy = true }, -- Nightcrawlers
    { item = 6811,   kind = "lure", boost = 50,  min = 50 },  -- Aquadynamic Fish Lens
    { item = 291005, kind = "lure", boost = 60,  min = 50 },  -- Camper's Lure
    { item = 6532,   kind = "lure", boost = 75,  min = 100, buy = true }, -- Bright Baubles
    { item = 7307,   kind = "lure", boost = 75,  min = 100 }, -- Flesh Eating Worm
    { item = 6533,   kind = "lure", boost = 100, min = 100, buy = true }, -- Aquadynamic Fish Attractor
    { item = 287031, kind = "gear", boost = 8,   min = 1 },   -- Spearfisher's Waders
    { item = 19972,  kind = "gear", boost = 5,   min = 1 },   -- Lucky Fishing Hat
    { item = 19969,  kind = "gear", boost = 5,   min = 1 },   -- Nat Pagle's Extreme Anglin' Boots
    { item = 19971,  kind = "gear", boost = 5,   min = 150 }, -- High Test Eternium Fishing Line
    { item = 11152,  kind = "enchant", boost = 2, min = 1, enchant = 13620, enchanting = 145 }, -- Formula: Enchant Gloves - Fishing
    { item = 286732, kind = "food", boost = 30, min = 1, level = 1, side = "A" }, -- Shiny Silver Coin (Alliance quest)
    { item = 8957,   kind = "food", boost = 18, min = 1, level = 45 },             -- Spinefin Halibut
    { item = 13930,  kind = "food", boost = 18, min = 1, level = 35, cook = { 225, 13941 } }, -- Filet of Redgill
    { item = 4594,   kind = "food", boost = 12, min = 1, level = 25, cook = { 175, 6369 } },  -- Rockscale Cod
    { item = 4593,   kind = "food", boost = 8,  min = 1, level = 15, cook = { 100, 6330 } },  -- Bristle Whisker Catfish
    { item = 5476,   kind = "food", boost = 5,  min = 1, level = 5,  cook = { 50, 5485 }, side = "A" }, -- Fillet of Frenzy
    { item = 6316,   kind = "food", boost = 3,  min = 1, level = 5,  cook = { 50, 6329 }, side = "A" }, -- Loch Frenzy Delight
    { item = 16083,  kind = "book", min = 125 },              -- Expert Fishing - The Bass and You
    { item = 279967, kind = "camp", min = 20 },               -- Fish Bowl (learned from Fishing trainers)
    { item = 273141, kind = "camp", min = 140 },              -- Blueprint: Fishing Rack
    { item = 273119, kind = "camp", min = 300 },              -- Blueprint: Fishing Hut
}

ns.MAX_SKILL = 300
ns.SKILL_LINE = 356
ns.PROFESSION_SPELL = 7620
ns.FISHING_POLE_SUBCLASS = 20
