local _, PP = ...
local ns = PP.Profession("FirstAid")
-- Copied without changes from FirstAidAssistant 1.4.2 (Data.lua): do not edit here.

-- Leveling route from 1 to 300, taken from Wowhead's WoW Forever First Aid
-- leveling guide ("Tried & Tested in Forever", updated 3 November 2026).
-- Recipes and materials checked against Wowhead's Forever database on
-- 29 November 2026.
--
-- Every step uses game IDs, never names, so the client shows each recipe
-- and material in the player's own language.
--   min, max   : skill range covered by the step
--   spell      : recipe spell ID (its name comes from the client)
--   product    : item the recipe makes (its icon is shown for the step)
--   crafts     : number of crafts the guide plans for the whole step
--   mats       : { itemID, total quantity for the whole step }
--   source     : "known", "trainer", "vendor" or "doctor"
--   recipeItem : recipe item to buy (see ns.SOURCES)
-- A recipe the character already knows is always shown as known.
ns.STEPS = {
    { min = 1,   max = 40,  spell = 3275,  product = 1251,  crafts = 41, source = "known",
      mats = { { 2589, 41 } } },                                   -- Linen Bandage
    { min = 40,  max = 80,  spell = 3276,  product = 2581,  crafts = 55, source = "trainer",
      mats = { { 2589, 110 } } },                                  -- Heavy Linen Bandage
    { min = 80,  max = 115, spell = 3277,  product = 3530,  crafts = 48, source = "trainer",
      mats = { { 2592, 48 } } },                                   -- Wool Bandage
    { min = 115, max = 150, spell = 3278,  product = 3531,  crafts = 48, source = "trainer",
      mats = { { 2592, 96 } } },                                   -- Heavy Wool Bandage
    { min = 150, max = 180, spell = 7928,  product = 6450,  crafts = 41, source = "trainer",
      mats = { { 4306, 41 } } },                                   -- Silk Bandage
    { min = 180, max = 210, spell = 7929,  product = 6451,  crafts = 41, source = "vendor", recipeItem = 16112,
      mats = { { 4306, 82 } } },                                   -- Heavy Silk Bandage
    { min = 210, max = 240, spell = 10840, product = 8544,  crafts = 41, source = "vendor", recipeItem = 16113,
      mats = { { 4338, 41 } } },                                   -- Mageweave Bandage
    { min = 240, max = 260, spell = 10841, product = 8545,  crafts = 24, source = "doctor",
      mats = { { 4338, 48 } } },                                   -- Heavy Mageweave Bandage
    { min = 260, max = 290, spell = 18629, product = 14529, crafts = 40, source = "doctor",
      mats = { { 14047, 40 } } },                                  -- Runecloth Bandage
    { min = 290, max = 300, spell = 18630, product = 14530, crafts = 11, source = "doctor",
      mats = { { 14047, 22 } } },                                  -- Heavy Runecloth Bandage
}

-- Every First Aid recipe in WoW Forever (Wowhead, 29 November 2026), in
-- skill order. "skill" is the skill needed to learn it (the recipe item's
-- requirement when it is learned from an item).
--   source : "known" (from the start), "trainer", "item" (see ns.SOURCES)
--            or "doctor" (the doctors who give the Artisan quest)
--   mats   : { itemID, quantity per craft } (Wowhead, 29 November 2026)
--   makes  : items made by one craft, when more than one
ns.RECIPES = {
    { spell = 1244431, product = 118,    skill = 1,   source = "trainer", mats = { { 3371, 1 }, { 2678, 1 }, { 2447, 1 } } },                 -- Minor Healing Potion
    { spell = 3275,    product = 1251,   skill = 1,   source = "known", mats = { { 2589, 1 } } },                   -- Linen Bandage
    { spell = 1230117, product = 279968, skill = 20,  source = "trainer", mats = { { 1251, 3 }, { 159, 1 } } },                 -- First Aid Kit
    { spell = 3276,    product = 2581,   skill = 40,  source = "trainer", mats = { { 2589, 2 } } },                 -- Heavy Linen Bandage
    { spell = 1244432, product = 858,    skill = 55,  source = "trainer", mats = { { 3371, 1 }, { 2678, 2 }, { 2450, 1 } } },                 -- Lesser Healing Potion
    { spell = 3277,    product = 3530,   skill = 80,  source = "trainer", mats = { { 2592, 1 } } },                 -- Wool Bandage
    { spell = 7934,    product = 6452,   skill = 80,  source = "trainer", mats = { { 1475, 1 } }, makes = 3 },                 -- Anti-Venom
    { spell = 1259342, product = 255716, skill = 90,  source = "trainer", mats = { { 3174, 1 }, { 2678, 1 }, { 2723, 1 } }, makes = 3 },                 -- Simple Poultice
    { spell = 1244433, product = 929,    skill = 110, source = "trainer", mats = { { 3372, 1 }, { 2692, 1 }, { 2453, 1 } } },                 -- Healing Potion
    { spell = 3278,    product = 3531,   skill = 115, source = "trainer", mats = { { 2592, 2 } } },                 -- Heavy Wool Bandage
    { spell = 1259347, product = 255720, skill = 120, source = "trainer", mats = { { 2592, 2 }, { 2321, 2 } } },                 -- Woolen Tourniquet
    { spell = 7935,    product = 6453,   skill = 130, source = "item", item = 6454, mats = { { 1288, 1 } }, makes = 3 },       -- Strong Anti-Venom
    { spell = 1259343, product = 255717, skill = 140, source = "item", item = 255724, mats = { { 1468, 1 }, { 3713, 1 }, { 2686, 1 } }, makes = 3 },     -- Clever Poultice
    { spell = 1262996, product = 279940, skill = 140, source = "item", item = 273105, mats = { { 6452, 1 }, { 8544, 2 }, { 4470, 2 } } },     -- Toxin Study
    { spell = 7928,    product = 6450,   skill = 150, source = "trainer", mats = { { 4306, 1 } } },                 -- Silk Bandage
    { spell = 1244434, product = 1710,   skill = 155, source = "item", item = 255723, mats = { { 3372, 1 }, { 2692, 3 }, { 3357, 1 } } },     -- Greater Healing Potion
    { spell = 7929,    product = 6451,   skill = 180, source = "item", item = 16112, mats = { { 4306, 2 } } },      -- Heavy Silk Bandage
    { spell = 1259348, product = 255721, skill = 200, source = "item", item = 255726, mats = { { 4304, 2 }, { 4291, 2 } } },     -- Leather Tourniquet
    { spell = 10840,   product = 8544,   skill = 210, source = "item", item = 16113, mats = { { 4338, 1 } } },      -- Mageweave Bandage
    { spell = 1259344, product = 255718, skill = 210, source = "item", item = 255727, mats = { { 7070, 1 }, { 2692, 1 }, { 2596, 1 } }, makes = 3 },     -- Superior Poultice
    { spell = 1244435, product = 3928,   skill = 215, source = "item", item = 255725, mats = { { 8925, 1 }, { 3713, 1 }, { 8838, 1 } } },     -- Superior Healing Potion
    { spell = 1259341, product = 255715, skill = 215, source = "item", item = 255728, mats = { { 255645, 1 } }, makes = 3 },     -- Potent Anti-Venom
    { spell = 10841,   product = 8545,   skill = 240, source = "doctor", mats = { { 4338, 2 } } },                  -- Heavy Mageweave Bandage
    { spell = 18629,   product = 14529,  skill = 260, source = "doctor", mats = { { 14047, 1 } } },                  -- Runecloth Bandage
    { spell = 1259349, product = 255722, skill = 265, source = "item", item = 255730, mats = { { 8170, 2 }, { 14047, 2 }, { 8343, 2 } } },     -- Surgical Tourniquet
    { spell = 1244436, product = 13446,  skill = 275, source = "item", item = 255729, mats = { { 8925, 1 }, { 3713, 3 }, { 13464, 1 } } },     -- Major Healing Potion
    { spell = 1259345, product = 255719, skill = 280, source = "item", item = 255731, mats = { { 7080, 1 }, { 2692, 1 }, { 2594, 1 } }, makes = 3 },     -- Powerful Poultice
    { spell = 18630,   product = 14530,  skill = 290, source = "doctor", mats = { { 14047, 2 } } },                  -- Heavy Runecloth Bandage
    { spell = 23787,   product = 19440,  skill = 300, source = "item", item = 19442, mats = { { 19441, 1 } }, makes = 3 },      -- Powerful Anti-Venom
    { spell = 1263001, product = 279951, skill = 300, source = "item", item = 273118, mats = { { 4470, 2 }, { 6453, 2 }, { 14530, 5 } } },     -- Plague Doctor's Laboratory
}

-- Where to get recipe items, the Expert book and the materials, from
-- Wowhead's WoW Forever database (29 November 2026). Zones are area IDs:
-- the client gives their name in the player's language.
-- Sides: "A" Alliance, "H" Horde, "AH" both.
--   vendors : { name, { zones }, side }
--   drops   : { monster, { zones }, "min-max level" }, dropCount = monsters in total
--   world   : dropped by many monsters (the drops are examples)
--   quests  : { name, questID, zone, character level, side 1 Alliance / 2 Horde / 3 both }
--   objects : { container, { zones } }
--   gathered: zones with the most Herbalism nodes of a herb
--   note    : text key for a general hint
-- Bartenders and wine vendors selling the drinks of the poultices.
local DRINK_VENDORS = {
    { "Barkeep Dobbins", { 12 }, "A" }, { "Jarel Moor", { 1519 }, "A" }, { "Bruuk Barleybeard", { 1537 }, "A" },
    { "Barkeep Morag", { 1637 }, "H" }, { "Nixxrax Fillamug", { 33 }, "AH" }, { "Gerald", { 139 }, "AH" },
}

ns.SOURCES = {
    -- Expert First Aid - Under Wraps (Expert rank, needs First Aid 125)
    [16084]  = { vendors = { { "Deneb Walker", { 45 }, "A" }, { "Balai Lok'Wein", { 15 }, "H" } } },
    -- Manuals sold by the same vendors
    [16112]  = { spell = 7929, vendors = { { "Deneb Walker", { 45 }, "A" }, { "Balai Lok'Wein", { 15 }, "H" } } },
    [16113]  = { spell = 10840, vendors = { { "Deneb Walker", { 45 }, "A" }, { "Balai Lok'Wein", { 15 }, "H" } } },
    -- Manual: Strong Anti-Venom: rare drop from 290 monsters (two dungeon examples)
    [6454]   = { spell = 7935, world = true, dropCount = 290,
                 drops = { { "Defias Inmate", { 717 }, "24-25" }, { "Fallenroot Shadowstalker", { 719 }, "23-25" } } },
    -- Formula: Powerful Anti-Venom (Argent Dawn, Honored)
    [19442]  = { spell = 23787, rep = { "Argent Dawn", "H" },
                 vendors = { { "Quartermaster Miranda Breechlock", { 139 }, "AH" }, { "Argent Quartermaster Lightspark", { 28 }, "AH" },
                             { "Argent Quartermaster Hasana", { 85 }, "AH" } } },
    -- New WoW Forever manuals and blueprints
    [255723] = { spell = 1244434, drops = { { "Syndicate Mercenary", { 45 }, "31-32" } } },
    [255724] = { spell = 1259343, drops = { { "Defias Enchanter", { 10 }, "26-27" } } },
    [255725] = { spell = 1244435, drops = { { "Gordunni Shaman", { 357 }, "44-45" } } },
    [255726] = { spell = 1259348, drops = { { "Shadowforge Tunneler", { 3 }, "35-36" } } },
    [255727] = { spell = 1259344, drops = { { "Syndicate Sentry", { 36 }, "36-37" } } },
    [255728] = { spell = 1259341, drops = { { "Lost One Muckdweller", { 8 }, "36-37" } } },
    [255729] = { spell = 1244436, vendors = { { "Pexmit", { 616 }, "AH" } },
                 quests = { { "A Rest Without Pain", 96622, 616, 54, 2 } } },
    [255730] = { spell = 1259349, drops = { { "Scarlet Trainee", { 796 }, "30" } } },
    [255731] = { spell = 1259345, quests = { { "Transmuted Tincture", 86812, 16, 47, 3 } } },
    [273105] = { spell = 1262996, drops = { { "Commander Springvale", { 209 }, "24" } } },
    [273118] = { spell = 1263001, drops = { { "Doctor Theolen Krastinov", { 2057 }, "60" } } },
    -- Materials of the other recipes (Wowhead item pages, 29 November 2026).
    -- Sold by many trade supplies vendors
    [3371]   = { note = "TRADE_SUPPLIER" },  -- Empty Vial
    [3372]   = { note = "TRADE_SUPPLIER" },  -- Leaded Vial
    [8925]   = { note = "TRADE_SUPPLIER" },  -- Crystal Vial
    [2678]   = { note = "TRADE_SUPPLIER" },  -- Mild Spices
    [2692]   = { note = "TRADE_SUPPLIER" },  -- Hot Spices
    [3713]   = { note = "TRADE_SUPPLIER" },  -- Soothing Spices
    [2321]   = { note = "TRADE_SUPPLIER" },  -- Fine Thread
    [4291]   = { note = "TRADE_SUPPLIER" },  -- Silken Thread
    [8343]   = { note = "TRADE_SUPPLIER" },  -- Heavy Silken Thread
    [4470]   = { note = "GENERAL_SUPPLIER" }, -- Simple Wood
    [159]    = { note = "FOOD_VENDOR" },     -- Refreshing Spring Water
    -- Drinks
    [2594]   = { vendors = DRINK_VENDORS },  -- Flagon of Dwarven Honeymead
    [2596]   = { vendors = DRINK_VENDORS },  -- Skin of Dwarven Stout
    [2723]   = { vendors = DRINK_VENDORS },  -- Bottle of Dalaran Noir
    [2686]   = { vendors = { { "Innkeeper Belm", { 1 }, "A" }, { "Yanni Stoutheart", { 38 }, "A" },
                             { "Innkeeper Thulfram", { 47 }, "A" } } }, -- Thunder Ale
    -- Herbs: Herbalism nodes (zones with the most nodes), and a few vendors
    [2447]   = { gathered = { 16593, 215, 85, 17 },
                 vendors = { { "Maria Lumere", { 1519 }, "A" }, { "Hula'mahi", { 17 }, "H" }, { "Selina Weston", { 85 }, "H" } } }, -- Peacebloom
    [2450]   = { gathered = { 44, 130, 10, 17 } },  -- Briarthorn
    [2453]   = { gathered = { 44, 406, 331, 17 },
                 vendors = { { "Bernard Gump", { 1519 }, "A" }, { "Maria Lumere", { 1519 }, "A" }, { "Hula'mahi", { 17 }, "H" } } }, -- Bruiseweed
    [3357]   = { gathered = { 15, 33, 8 },
                 vendors = { { "Bernard Gump", { 1519 }, "A" }, { "Maria Lumere", { 1519 }, "A" }, { "Jeeda", { 406 }, "H" } } }, -- Liferoot
    [8838]   = { gathered = { 357, 16, 47 } },      -- Sungrass
    [13464]  = { gathered = { 16, 490, 139 } },     -- Golden Sansam
    -- Monster drops (the two monsters that drop it most often)
    [1475]   = { dropCount = 24, drops = { { "Greater Tarantula", { 44 }, "19-20" }, { "Pygmy Venom Web Spider", { 10 }, "18-19" } } }, -- Small Venom Sac
    [1288]   = { dropCount = 19, drops = { { "Black Widow Hatchling", { 10 }, "24-25" }, { "Green Recluse", { 10 }, "21-22" } } },  -- Large Venom Sac
    [19441]  = { dropCount = 41, drops = { { "Scorpok Stinger", { 4 }, "50-51" }, { "Carrion Lurker", { 28 }, "52-53" } } },     -- Huge Venom Sac
    [255645] = { dropCount = 8, drops = { { "Scorpid Dunestalker", { 440 }, "46-47" }, { "Scorpid Tail Lasher", { 440 }, "43-44" } } }, -- Swollen Venom Sac
    [3174]   = { dropCount = 31, drops = { { "Greater Tarantula", { 44 }, "19-20" }, { "Tarantula", { 44 }, "15-16" } } },           -- Spider Ichor
    [1468]   = { dropCount = 25, drops = { { "Murloc Flesheater", { 44 }, "18-19" }, { "Murloc Minor Tidecaller", { 44 }, "17-18" } } }, -- Murloc Fin
    [7070]   = { dropCount = 33, drops = { { "Cresting Exile", { 45 }, "38-39" }, { "Lesser Water Elemental", { 33 }, "36-37" } } },  -- Elemental Water
    [7080]   = { dropCount = 11, drops = { { "Toxic Horror", { 361 }, "53-54" } },
                 vendors = { { "Lokhtos Darkbargainer", { 1584 }, "AH" } } },                                                      -- Essence of Water
    -- Leather
    [4304]   = { note = "SKINNED" },  -- Thick Leather
    [8170]   = { note = "SKINNED" },  -- Rugged Leather
    -- Made with First Aid
    [1251]   = { note = "MADE_HERE" },
    [6452]   = { note = "MADE_HERE" },
    [6453]   = { note = "MADE_HERE" },
    [8544]   = { note = "MADE_HERE" },
    [14530]  = { note = "MADE_HERE" },
    -- Cloth
    [2589]   = { note = "CLOTH_NOTE" },
    [2592]   = { note = "CLOTH_NOTE" },
    [4306]   = { note = "CLOTH_NOTE" },
    [4338]   = { note = "CLOTH_NOTE" },
    [14047]  = { note = "CLOTH_NOTE" },
}

-- The doctors who give the Artisan quest Triage (character level 35,
-- First Aid 225/225) and teach the last bandages at 240, 260 and 290
-- (Wowhead's First Aid guide for Forever, 5 December 2026). The Trauma
-- quest (Nissa Firestone, Arnok) is only a breadcrumb: not needed, as the
-- guide and the players on Wowhead say. Only one player at a time can do
-- Triage on Forever, so the doctor can offer nothing for a few minutes.
ns.DOCTORS = {
    { "Doctor Gustaf VanHowzen", { 15 }, "A" },
    { "Doctor Gregory Victor", { 45 }, "H" },
}

-- First Aid trainers (Apprentice and Journeyman, up to 150).
ns.TRAINERS = {
    { "Shaina Fuller", 1519, "A" }, { "Nissa Firestone", 1537, "A" }, { "Dannelor", 1657, "A" },
    { "Michelle Belle", 12, "A" }, { "Thamner Pol", 1, "A" }, { "Byancie", 141, "A" },
    { "Fremal Doohickey", 11, "A" },
    { "Arnok", 1637, "H" }, { "Pand Stonebinder", 1638, "H" }, { "Mary Edras", 1497, "H" },
    { "Rawrk", 14, "H" }, { "Nurse Neela", 85, "H" }, { "Vira Younghoof", 215, "H" },
    { "Angelique Butler", 16544, "AH" }, { "Naleeia Tattermend", 16593, "AH" }, { "Melasa Fairmend", 16593, "AH" },
}

-- Profession ranks: highest skill each rank allows, the skill at which the
-- next rank can be learned, the character level it needs, and how it is
-- learned when it is not at the trainer.
ns.RANKS = {
    { key = "RANK_APPRENTICE", max = 75,  learnAt = 1,   level = 1 },
    { key = "RANK_JOURNEYMAN", max = 150, learnAt = 50,  level = 10 },
    { key = "RANK_EXPERT",     max = 225, learnAt = 125, how = "RANK_HOW_EXPERT", book = 16084 },
    { key = "RANK_ARTISAN",    max = 300, learnAt = 225, how = "RANK_HOW_ARTISAN", level = 35 },
}

ns.PARTS = {}
ns.TOOLS = {}
ns.MAX_SKILL = 300
ns.SKILL_LINE = 129
ns.PROFESSION_SPELL = 3273
