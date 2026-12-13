local _, PP = ...
local ns = PP.Profession("Fishing")
-- Copied without changes from FishingAssistant 1.5.2 (Catches.lua): do not edit here.

-- What you catch in each zone, from the Fishing tab of Wowhead's WoW Forever
-- zone pages (29 November 2026). Wowhead counts every catch its users
-- recorded in the zone, schools included.
--   [area ID] = { total = catches recorded, { item ID, share in tenths of a percent }, ... }
-- Only catches of at least 1% are kept, grey junk left out.
ns.ZONE_CATCHES = {
    [1] = { total = 17016, -- Dun Morogh
        { 6291, 599 }, -- Raw Brilliant Smallfish
        { 6289, 378 }, -- Raw Longjaw Mud Snapper
    },
    [4] = { total = 33, -- Blasted Lands
        { 6289, 333 }, -- Raw Longjaw Mud Snapper
        { 19975, 303 }, -- Zulian Mudskunk
        { 6522, 121 }, -- Deviate Fish
        { 6291, 91 }, -- Raw Brilliant Smallfish
        { 6308, 91 }, -- Raw Bristle Whisker Catfish
        { 13760, 30 }, -- Raw Sunscale Salmon
        { 13889, 30 }, -- Raw Whitescale Salmon
    },
    [8] = { total = 6498, -- Swamp of Sorrows
        { 6362, 384 }, -- Raw Rockscale Cod
        { 8365, 142 }, -- Raw Mithril Head Trout
        { 4603, 141 }, -- Raw Spotted Yellowtail
        { 6358, 88 }, -- Oily Blackmouth
        { 16970, 78 }, -- Misty Reed Mahi Mahi
        { 6359, 78 }, -- Firefin Snapper
        { 6308, 75 }, -- Raw Bristle Whisker Catfish
    },
    [10] = { total = 3168, -- Duskwood
        { 6308, 566 }, -- Raw Bristle Whisker Catfish
        { 6289, 359 }, -- Raw Longjaw Mud Snapper
        { 6291, 59 }, -- Raw Brilliant Smallfish
    },
    [11] = { total = 22899, -- Wetlands
        { 6361, 436 }, -- Raw Rainbow Fin Albacore
        { 6358, 224 }, -- Oily Blackmouth
        { 6359, 159 }, -- Firefin Snapper
        { 6308, 71 }, -- Raw Bristle Whisker Catfish
        { 6289, 38 }, -- Raw Longjaw Mud Snapper
        { 21113, 30 }, -- Watertight Trunk
        { 3820, 17 }, -- Stranglekelp
        { 21114, 12 }, -- Rumsey Rum Dark
    },
    [12] = { total = 41482, -- Elwynn Forest
        { 6291, 602 }, -- Raw Brilliant Smallfish
        { 6289, 376 }, -- Raw Longjaw Mud Snapper
    },
    [14] = { total = 13878, -- Durotar
        { 6303, 545 }, -- Raw Slitherskin Mackerel
        { 6291, 265 }, -- Raw Brilliant Smallfish
        { 6289, 166 }, -- Raw Longjaw Mud Snapper
        { 6356, 12 }, -- Battered Chest
    },
    [15] = { total = 63376, -- Dustwallow Marsh
        { 6362, 312 }, -- Raw Rockscale Cod
        { 8365, 230 }, -- Raw Mithril Head Trout
        { 6308, 127 }, -- Raw Bristle Whisker Catfish
        { 4603, 113 }, -- Raw Spotted Yellowtail
        { 6359, 94 }, -- Firefin Snapper
        { 6358, 86 }, -- Oily Blackmouth
        { 21150, 16 }, -- Iron Bound Trunk
    },
    [16] = { total = 10654, -- Azshara
        { 4603, 221 }, -- Raw Spotted Yellowtail
        { 13422, 123 }, -- Stonescale Eel
        { 13888, 102 }, -- Darkclaw Lobster
        { 13755, 80 }, -- Raw Winter Squid
        { 6359, 65 }, -- Firefin Snapper
        { 13754, 59 }, -- Raw Glossy Mightfish
        { 7973, 59 }, -- Big-mouth Clam
        { 6362, 52 }, -- Raw Rockscale Cod
        { 21228, 45 }, -- Mithril Bound Trunk
        { 13893, 24 }, -- Large Raw Mightfish
        { 3820, 18 }, -- Stranglekelp
        { 6358, 16 }, -- Oily Blackmouth
        { 13886, 13 }, -- 37 Pound Redgill
        { 13758, 12 }, -- Raw Redgill
        { 21151, 12 }, -- Rumsey Rum Black Label
        { 13912, 11 }, -- 21 Pound Lobster
        { 6522, 11 }, -- Deviate Fish
    },
    [17] = { total = 62950, -- The Barrens
        { 6361, 228 }, -- Raw Rainbow Fin Albacore
        { 6358, 192 }, -- Oily Blackmouth
        { 6303, 151 }, -- Raw Slitherskin Mackerel
        { 6522, 139 }, -- Deviate Fish
        { 6289, 107 }, -- Raw Longjaw Mud Snapper
        { 20708, 40 }, -- Tightly Sealed Trunk
        { 6308, 38 }, -- Raw Bristle Whisker Catfish
        { 6291, 33 }, -- Raw Brilliant Smallfish
        { 3820, 27 }, -- Stranglekelp
        { 20709, 17 }, -- Rumsey Rum Light
    },
    [28] = { total = 2915, -- Western Plaguelands
        { 13758, 409 }, -- Raw Redgill
        { 13760, 207 }, -- Raw Sunscale Salmon
        { 6358, 107 }, -- Oily Blackmouth
        { 8365, 97 }, -- Raw Mithril Head Trout
        { 13759, 67 }, -- Raw Nightfin Snapper
        { 13757, 46 }, -- Lightning Eel
        { 13883, 17 }, -- 45 Pound Redgill
    },
    [33] = { total = 116888, -- Stranglethorn Vale
        { 6362, 302 }, -- Raw Rockscale Cod
        { 6359, 133 }, -- Firefin Snapper
        { 6358, 124 }, -- Oily Blackmouth
        { 4603, 110 }, -- Raw Spotted Yellowtail
        { 8365, 73 }, -- Raw Mithril Head Trout
        { 6308, 40 }, -- Raw Bristle Whisker Catfish
        { 21153, 38 }, -- Raw Greater Sagefish
        { 19807, 34 }, -- Speckled Tastyfish
        { 21228, 31 }, -- Mithril Bound Trunk
        { 21150, 30 }, -- Iron Bound Trunk
        { 13422, 28 }, -- Stonescale Eel
        { 3820, 26 }, -- Stranglekelp
        { 21151, 15 }, -- Rumsey Rum Black Label
    },
    [36] = { total = 12867, -- Alterac Mountains
        { 21153, 394 }, -- Raw Greater Sagefish
        { 8365, 296 }, -- Raw Mithril Head Trout
        { 6308, 173 }, -- Raw Bristle Whisker Catfish
        { 21150, 68 }, -- Iron Bound Trunk
        { 3820, 28 }, -- Stranglekelp
        { 21151, 18 }, -- Rumsey Rum Black Label
        { 6289, 11 }, -- Raw Longjaw Mud Snapper
    },
    [38] = { total = 13832, -- Loch Modan
        { 6289, 301 }, -- Raw Longjaw Mud Snapper
        { 21071, 220 }, -- Raw Sagefish
        { 6317, 211 }, -- Raw Loch Frenzy
        { 6308, 109 }, -- Raw Bristle Whisker Catfish
        { 6291, 84 }, -- Raw Brilliant Smallfish
        { 20708, 34 }, -- Tightly Sealed Trunk
        { 3820, 20 }, -- Stranglekelp
        { 20709, 14 }, -- Rumsey Rum Light
    },
    [40] = { total = 13722, -- Westfall
        { 6358, 290 }, -- Oily Blackmouth
        { 6361, 163 }, -- Raw Rainbow Fin Albacore
        { 6289, 162 }, -- Raw Longjaw Mud Snapper
        { 6303, 117 }, -- Raw Slitherskin Mackerel
        { 6308, 80 }, -- Raw Bristle Whisker Catfish
        { 20708, 67 }, -- Tightly Sealed Trunk
        { 6291, 44 }, -- Raw Brilliant Smallfish
        { 3820, 39 }, -- Stranglekelp
        { 20709, 29 }, -- Rumsey Rum Light
    },
    [41] = { total = 1254, -- Deadwind Pass
        { 13889, 340 }, -- Raw Whitescale Salmon
        { 13890, 145 }, -- Raw Plated Armorfish
        { 13760, 141 }, -- Raw Sunscale Salmon
        { 13759, 136 }, -- Raw Nightfin Snapper
        { 13757, 95 }, -- Lightning Eel
        { 13758, 54 }, -- Raw Redgill
        { 13891, 11 }, -- Bloated Whitescale Salmon
    },
    [44] = { total = 29779, -- Redridge Mountains
        { 6308, 541 }, -- Raw Bristle Whisker Catfish
        { 6289, 294 }, -- Raw Longjaw Mud Snapper
        { 1467, 93 }, -- Spotted Sunfish
        { 251524, 53 }, -- Whimsyfin
    },
    [45] = { total = 10381, -- Arathi Highlands
        { 8365, 567 }, -- Raw Mithril Head Trout
        { 6308, 308 }, -- Raw Bristle Whisker Catfish
        { 6362, 47 }, -- Raw Rockscale Cod
        { 6359, 22 }, -- Firefin Snapper
        { 4603, 16 }, -- Raw Spotted Yellowtail
        { 6358, 15 }, -- Oily Blackmouth
    },
    [46] = { total = 78, -- Burning Steppes
        { 13889, 346 }, -- Raw Whitescale Salmon
        { 13757, 205 }, -- Lightning Eel
        { 13760, 179 }, -- Raw Sunscale Salmon
        { 13759, 115 }, -- Raw Nightfin Snapper
        { 13890, 64 }, -- Raw Plated Armorfish
        { 13758, 51 }, -- Raw Redgill
        { 13446, 38 }, -- Major Healing Potion
    },
    [47] = { total = 3940, -- The Hinterlands
        { 4603, 259 }, -- Raw Spotted Yellowtail
        { 13758, 143 }, -- Raw Redgill
        { 6359, 67 }, -- Firefin Snapper
        { 13755, 66 }, -- Raw Winter Squid
        { 13760, 66 }, -- Raw Sunscale Salmon
        { 13754, 65 }, -- Raw Glossy Mightfish
        { 13422, 65 }, -- Stonescale Eel
        { 6362, 60 }, -- Raw Rockscale Cod
        { 7973, 55 }, -- Big-mouth Clam
        { 8365, 31 }, -- Raw Mithril Head Trout
        { 13759, 30 }, -- Raw Nightfin Snapper
        { 6358, 29 }, -- Oily Blackmouth
        { 13757, 21 }, -- Lightning Eel
        { 13882, 15 }, -- 42 Pound Redgill
    },
    [85] = { total = 22860, -- Tirisfal Glades
        { 6291, 463 }, -- Raw Brilliant Smallfish
        { 6289, 297 }, -- Raw Longjaw Mud Snapper
        { 6299, 150 }, -- Sickly Looking Fish
        { 6303, 13 }, -- Raw Slitherskin Mackerel
    },
    [130] = { total = 18441, -- Silverpine Forest
        { 6289, 248 }, -- Raw Longjaw Mud Snapper
        { 21071, 144 }, -- Raw Sagefish
        { 6358, 104 }, -- Oily Blackmouth
        { 6308, 89 }, -- Raw Bristle Whisker Catfish
        { 6361, 86 }, -- Raw Rainbow Fin Albacore
        { 6291, 72 }, -- Raw Brilliant Smallfish
        { 6303, 56 }, -- Raw Slitherskin Mackerel
        { 6299, 50 }, -- Sickly Looking Fish
        { 20708, 48 }, -- Tightly Sealed Trunk
        { 3820, 29 }, -- Stranglekelp
        { 20709, 19 }, -- Rumsey Rum Light
    },
    [139] = { total = 719, -- Eastern Plaguelands
        { 8365, 193 }, -- Raw Mithril Head Trout
        { 6358, 179 }, -- Oily Blackmouth
        { 13889, 142 }, -- Raw Whitescale Salmon
        { 13443, 138 }, -- Superior Mana Potion
        { 13760, 103 }, -- Raw Sunscale Salmon
        { 13757, 81 }, -- Lightning Eel
        { 13901, 46 }, -- 15 Pound Salmon
        { 13890, 24 }, -- Raw Plated Armorfish
        { 13758, 18 }, -- Raw Redgill
        { 6149, 10 }, -- Greater Mana Potion
    },
    [141] = { total = 12588, -- Teldrassil
        { 6303, 484 }, -- Raw Slitherskin Mackerel
        { 6291, 303 }, -- Raw Brilliant Smallfish
        { 6289, 194 }, -- Raw Longjaw Mud Snapper
    },
    [148] = { total = 87326, -- Darkshore
        { 12238, 285 }, -- Darkshore Grouper
        { 6361, 183 }, -- Raw Rainbow Fin Albacore
        { 6303, 126 }, -- Raw Slitherskin Mackerel
        { 6358, 110 }, -- Oily Blackmouth
        { 6289, 97 }, -- Raw Longjaw Mud Snapper
        { 6718, 51 }, -- Electropeller
        { 6717, 45 }, -- Gaffer Jack
        { 6308, 35 }, -- Raw Bristle Whisker Catfish
        { 6291, 27 }, -- Raw Brilliant Smallfish
        { 20708, 17 }, -- Tightly Sealed Trunk
        { 3820, 10 }, -- Stranglekelp
    },
    [215] = { total = 20241, -- Mulgore
        { 6291, 594 }, -- Raw Brilliant Smallfish
        { 6289, 386 }, -- Raw Longjaw Mud Snapper
    },
    [267] = { total = 44859, -- Hillsbrad Foothills
        { 21071, 322 }, -- Raw Sagefish
        { 6308, 166 }, -- Raw Bristle Whisker Catfish
        { 6361, 126 }, -- Raw Rainbow Fin Albacore
        { 6358, 100 }, -- Oily Blackmouth
        { 6289, 91 }, -- Raw Longjaw Mud Snapper
        { 6359, 68 }, -- Firefin Snapper
        { 21113, 61 }, -- Watertight Trunk
        { 3820, 35 }, -- Stranglekelp
        { 21114, 23 }, -- Rumsey Rum Dark
    },
    [331] = { total = 33344, -- Ashenvale
        { 6308, 407 }, -- Raw Bristle Whisker Catfish
        { 6289, 223 }, -- Raw Longjaw Mud Snapper
        { 6361, 137 }, -- Raw Rainbow Fin Albacore
        { 21071, 118 }, -- Raw Sagefish
        { 6358, 55 }, -- Oily Blackmouth
        { 6359, 22 }, -- Firefin Snapper
        { 21113, 10 }, -- Watertight Trunk
    },
    [357] = { total = 29894, -- Feralas
        { 13758, 354 }, -- Raw Redgill
        { 13760, 119 }, -- Raw Sunscale Salmon
        { 6358, 93 }, -- Oily Blackmouth
        { 13759, 79 }, -- Raw Nightfin Snapper
        { 8365, 73 }, -- Raw Mithril Head Trout
        { 4603, 54 }, -- Raw Spotted Yellowtail
        { 13422, 34 }, -- Stonescale Eel
        { 6359, 32 }, -- Firefin Snapper
        { 13757, 27 }, -- Lightning Eel
        { 21228, 23 }, -- Mithril Bound Trunk
        { 16967, 18 }, -- Feralas Ahi
        { 6362, 14 }, -- Raw Rockscale Cod
        { 13754, 14 }, -- Raw Glossy Mightfish
        { 13755, 14 }, -- Raw Winter Squid
        { 7973, 13 }, -- Big-mouth Clam
        { 3820, 10 }, -- Stranglekelp
    },
    [361] = { total = 635, -- Felwood
        { 13758, 416 }, -- Raw Redgill
        { 13760, 126 }, -- Raw Sunscale Salmon
        { 13759, 117 }, -- Raw Nightfin Snapper
        { 6358, 87 }, -- Oily Blackmouth
        { 13886, 68 }, -- 37 Pound Redgill
        { 8365, 66 }, -- Raw Mithril Head Trout
        { 13882, 33 }, -- 42 Pound Redgill
        { 13757, 19 }, -- Lightning Eel
        { 13881, 17 }, -- Bloated Redgill
    },
    [400] = { total = 2223, -- Thousand Needles
        { 8365, 639 }, -- Raw Mithril Head Trout
        { 6308, 350 }, -- Raw Bristle Whisker Catfish
    },
    [405] = { total = 24732, -- Desolace
        { 8365, 397 }, -- Raw Mithril Head Trout
        { 6308, 218 }, -- Raw Bristle Whisker Catfish
        { 6362, 114 }, -- Raw Rockscale Cod
        { 6359, 90 }, -- Firefin Snapper
        { 6358, 62 }, -- Oily Blackmouth
        { 4603, 42 }, -- Raw Spotted Yellowtail
        { 21150, 26 }, -- Iron Bound Trunk
        { 16968, 21 }, -- Sar'theris Striker
        { 3820, 12 }, -- Stranglekelp
    },
    [406] = { total = 34906, -- Stonetalon Mountains
        { 6308, 420 }, -- Raw Bristle Whisker Catfish
        { 6289, 233 }, -- Raw Longjaw Mud Snapper
        { 21071, 147 }, -- Raw Sagefish
        { 6359, 89 }, -- Firefin Snapper
        { 21113, 43 }, -- Watertight Trunk
        { 3820, 27 }, -- Stranglekelp
        { 21114, 17 }, -- Rumsey Rum Dark
    },
    [440] = { total = 39917, -- Tanaris
        { 4603, 313 }, -- Raw Spotted Yellowtail
        { 6359, 131 }, -- Firefin Snapper
        { 13422, 116 }, -- Stonescale Eel
        { 13755, 80 }, -- Raw Winter Squid
        { 6362, 77 }, -- Raw Rockscale Cod
        { 13754, 74 }, -- Raw Glossy Mightfish
        { 7973, 68 }, -- Big-mouth Clam
        { 6358, 47 }, -- Oily Blackmouth
        { 21228, 46 }, -- Mithril Bound Trunk
        { 3820, 18 }, -- Stranglekelp
        { 21151, 11 }, -- Rumsey Rum Black Label
    },
    [490] = { total = 325, -- Un'Goro Crater
        { 13758, 185 }, -- Raw Redgill
        { 3928, 142 }, -- Superior Healing Potion
        { 6149, 108 }, -- Greater Mana Potion
        { 13885, 92 }, -- 34 Pound Redgill
        { 13886, 77 }, -- 37 Pound Redgill
        { 13759, 71 }, -- Raw Nightfin Snapper
        { 8365, 46 }, -- Raw Mithril Head Trout
        { 13882, 34 }, -- 42 Pound Redgill
        { 13760, 31 }, -- Raw Sunscale Salmon
        { 3857, 31 }, -- Coal
        { 6358, 25 }, -- Oily Blackmouth
        { 13883, 22 }, -- 45 Pound Redgill
        { 13884, 15 }, -- 49 Pound Redgill
    },
    [493] = { total = 4505, -- Moonglade
        { 13758, 455 }, -- Raw Redgill
        { 13759, 148 }, -- Raw Nightfin Snapper
        { 13760, 105 }, -- Raw Sunscale Salmon
        { 6358, 93 }, -- Oily Blackmouth
        { 8365, 91 }, -- Raw Mithril Head Trout
        { 6289, 20 }, -- Raw Longjaw Mud Snapper
        { 13757, 16 }, -- Lightning Eel
        { 13881, 15 }, -- Bloated Redgill
        { 6522, 12 }, -- Deviate Fish
        { 13883, 11 }, -- 45 Pound Redgill
    },
    [616] = { total = 10239, -- Mount Hyjal
        { 13889, 350 }, -- Raw Whitescale Salmon
        { 13760, 144 }, -- Raw Sunscale Salmon
        { 13890, 133 }, -- Raw Plated Armorfish
        { 13759, 129 }, -- Raw Nightfin Snapper
        { 13757, 97 }, -- Lightning Eel
        { 13758, 53 }, -- Raw Redgill
        { 7070, 24 }, -- Elemental Water
        { 7079, 18 }, -- Globe of Water
        { 7080, 17 }, -- Essence of Water
        { 6359, 11 }, -- Firefin Snapper
    },
    [618] = { total = 473, -- Winterspring
        { 13446, 353 }, -- Major Healing Potion
        { 13889, 173 }, -- Raw Whitescale Salmon
        { 13890, 95 }, -- Raw Plated Armorfish
        { 13759, 93 }, -- Raw Nightfin Snapper
        { 13902, 93 }, -- 18 Pound Salmon
        { 13903, 32 }, -- 22 Pound Salmon
        { 13758, 25 }, -- Raw Redgill
        { 13891, 25 }, -- Bloated Whitescale Salmon
        { 13760, 17 }, -- Raw Sunscale Salmon
        { 13904, 13 }, -- 25 Pound Salmon
    },
    [1377] = { total = 978, -- Silithus
        { 13889, 373 }, -- Raw Whitescale Salmon
        { 13760, 219 }, -- Raw Sunscale Salmon
        { 13757, 133 }, -- Lightning Eel
        { 13890, 111 }, -- Raw Plated Armorfish
        { 13759, 61 }, -- Raw Nightfin Snapper
        { 13758, 41 }, -- Raw Redgill
        { 19975, 36 }, -- Zulian Mudskunk
    },
    [1497] = { total = 18396, -- Undercity
        { 6289, 420 }, -- Raw Longjaw Mud Snapper
        { 6308, 149 }, -- Raw Bristle Whisker Catfish
        { 6299, 147 }, -- Sickly Looking Fish
        { 6291, 117 }, -- Raw Brilliant Smallfish
    },
    [1519] = { total = 76913, -- Stormwind City
        { 6289, 547 }, -- Raw Longjaw Mud Snapper
        { 6308, 199 }, -- Raw Bristle Whisker Catfish
        { 6291, 157 }, -- Raw Brilliant Smallfish
        { 6361, 42 }, -- Raw Rainbow Fin Albacore
        { 6303, 30 }, -- Raw Slitherskin Mackerel
        { 6358, 13 }, -- Oily Blackmouth
    },
    [1537] = { total = 17796, -- Ironforge
        { 6289, 599 }, -- Raw Longjaw Mud Snapper
        { 6308, 219 }, -- Raw Bristle Whisker Catfish
        { 6291, 172 }, -- Raw Brilliant Smallfish
    },
    [1637] = { total = 47553, -- Orgrimmar
        { 6289, 598 }, -- Raw Longjaw Mud Snapper
        { 6308, 222 }, -- Raw Bristle Whisker Catfish
        { 6291, 169 }, -- Raw Brilliant Smallfish
    },
    [1638] = { total = 33696, -- Thunder Bluff
        { 6289, 600 }, -- Raw Longjaw Mud Snapper
        { 6308, 220 }, -- Raw Bristle Whisker Catfish
        { 6291, 169 }, -- Raw Brilliant Smallfish
    },
    [1657] = { total = 12311, -- Darnassus
        { 6289, 602 }, -- Raw Longjaw Mud Snapper
        { 6308, 220 }, -- Raw Bristle Whisker Catfish
        { 6291, 166 }, -- Raw Brilliant Smallfish
    },
    [2597] = { total = 728, -- Alterac Valley
        { 13889, 375 }, -- Raw Whitescale Salmon
        { 13890, 165 }, -- Raw Plated Armorfish
        { 13759, 148 }, -- Raw Nightfin Snapper
        { 13760, 111 }, -- Raw Sunscale Salmon
        { 13757, 85 }, -- Lightning Eel
        { 13758, 51 }, -- Raw Redgill
        { 13891, 12 }, -- Bloated Whitescale Salmon
        { 13903, 12 }, -- 22 Pound Salmon
    },
    [3358] = { total = 137, -- Arathi Basin
        { 6289, 993 }, -- Raw Longjaw Mud Snapper
    },
    [16544] = { total = 4485, -- City of Dalaran
        { 8365, 615 }, -- Raw Mithril Head Trout
        { 6308, 355 }, -- Raw Bristle Whisker Catfish
        { 6289, 18 }, -- Raw Longjaw Mud Snapper
    },
    [16591] = { total = 27001, -- Riverglades
        { 6362, 209 }, -- Raw Rockscale Cod
        { 21153, 133 }, -- Raw Greater Sagefish
        { 6358, 119 }, -- Oily Blackmouth
        { 6359, 112 }, -- Firefin Snapper
        { 13422, 94 }, -- Stonescale Eel
        { 8365, 93 }, -- Raw Mithril Head Trout
        { 4603, 76 }, -- Raw Spotted Yellowtail
        { 6308, 52 }, -- Raw Bristle Whisker Catfish
        { 21228, 49 }, -- Mithril Bound Trunk
        { 3820, 26 }, -- Stranglekelp
        { 21151, 16 }, -- Rumsey Rum Black Label
        { 21150, 14 }, -- Iron Bound Trunk
    },
    [16593] = { total = 27468, -- Zephras Isle
        { 6291, 599 }, -- Raw Brilliant Smallfish
        { 6289, 380 }, -- Raw Longjaw Mud Snapper
    },
    [16651] = { total = 253, -- Shen'dralas
        { 8365, 621 }, -- Raw Mithril Head Trout
        { 6308, 364 }, -- Raw Bristle Whisker Catfish
        { 6309, 12 }, -- 17 Pound Catfish
    },
    [16842] = { total = 16, -- Krol'dok Stronghold
        { 13758, 500 }, -- Raw Redgill
        { 13760, 438 }, -- Raw Sunscale Salmon
        { 13757, 62 }, -- Lightning Eel
    },
}

-- Cooking recipes that use a catch (Wowhead "Reagent for"), with the recipe
-- item that teaches them. Same data as Cooking Assistant.
--   { recipe spell, dish item, Cooking skill, recipe item }
ns.CATCH_RECIPES = {
    [4603] = { { 18238, 6887, 225, 13939 }, { 1225762, 238641, 280, 238649 } }, -- Spotted Yellowtail, Specklefin Feast
    [6289] = { { 7753, 4592, 50, 6328 } }, -- Longjaw Mud Snapper
    [6291] = { { 7751, 6290, 1, 6325 } }, -- Brilliant Smallfish
    [6303] = { { 7752, 787, 1, 6326 } }, -- Slitherskin Mackerel
    [6308] = { { 7755, 4593, 100, 6330 } }, -- Bristle Whisker Catfish
    [6317] = { { 7754, 6316, 50, 6329 } }, -- Loch Frenzy Delight
    [6361] = { { 7827, 5095, 50, 6368 } }, -- Rainbow Fin Albacore
    [6362] = { { 7828, 4594, 175, 6369 }, { 1225762, 238641, 280, 238649 } }, -- Rockscale Cod, Specklefin Feast
    [6522] = { { 8238, 6657, 85, 6661 } }, -- Savory Deviate Delight
    [8365] = { { 20916, 8364, 175, 17062 } }, -- Mithril Headed Trout
    [13754] = { { 18239, 13927, 225, 13940 } }, -- Cooked Glossy Mightfish
    [13755] = { { 18240, 13928, 240, 13942 } }, -- Grilled Squid
    [13758] = { { 18241, 13930, 225, 13941 } }, -- Filet of Redgill
    [13759] = { { 18243, 13931, 250, 13945 } }, -- Nightfin Soup
    [13760] = { { 18244, 13932, 250, 13946 } }, -- Poached Sunscale Salmon
    [13888] = { { 18245, 13933, 275, 13947 }, { 1225763, 238642, 280, 238650 } }, -- Lobster Stew, Grand Lobster Banquet
    [13889] = { { 18247, 13935, 275, 13949 } }, -- Baked Salmon
    [13890] = { { 1319313, 286152, 225, 286153 } }, -- Plated Armorfish
    [13893] = { { 18246, 13934, 275, 13948 } }, -- Mightfish Steak
    [21071] = { { 25704, 21072, 80, 21099 } }, -- Smoked Sagefish
    [21153] = { { 25954, 21217, 175, 21219 } }, -- Sagefish Delight
    [251524] = { { 1252566, 251525, 85, 251526 } }, -- Savory Whimsyfin Delight
}

-- Other professions that use a catch (skill line IDs, Wowhead "Reagent for").
ns.CATCH_PROFESSIONS = {
    [3820] = { 171 },
    [3857] = { 186 },
    [6291] = { 356 },
    [6358] = { 171 },
    [6359] = { 171 },
    [6522] = { 171 },
    [7070] = { 171, 129, 197, 165, 164 },
    [7079] = { 165, 197, 202, 164, 333 },
    [7080] = { 171, 129, 197, 165, 333, 164, 202 },
    [8365] = { 356 },
    [13422] = { 171 },
}

-- Catches that mostly come from a school (pool) of that fish.
ns.CATCH_SCHOOL = {
    [6358] = true,
    [6359] = true,
    [6522] = true,
    [13422] = true,
    [19807] = true,
    [21071] = true,
    [21153] = true,
    [251524] = true,
}

-- Kind of catch: "chest" (opens, it has a Contains tab on Wowhead), "quest" (quest item).
ns.CATCH_KIND = {
    [1467] = "quest", -- Spotted Sunfish
    [6356] = "chest", -- Battered Chest
    [6717] = "quest", -- Gaffer Jack
    [6718] = "quest", -- Electropeller
    [7973] = "chest", -- Big-mouth Clam
    [13881] = "chest", -- Bloated Redgill
    [13891] = "chest", -- Bloated Whitescale Salmon
    [16968] = "quest", -- Sar'theris Striker
    [16970] = "quest", -- Misty Reed Mahi Mahi
    [19975] = "quest", -- Zulian Mudskunk
    [20708] = "chest", -- Tightly Sealed Trunk
    [21113] = "chest", -- Watertight Trunk
    [21150] = "chest", -- Iron Bound Trunk
    [21228] = "chest", -- Mithril Bound Trunk
}

-- Where to get the recipe items above (copied from Cooking Assistant,
-- Wowhead WoW Forever database, 29 November 2026).
local RECIPE_SOURCES = {
    [6325] = { vendors = { { "Tharynn Bouden", { 12 }, "A" }, { "Khara Deepwater", { 38 }, "A" }, { "Sewa Mistrunner", { 1638 }, "H" }, { "Martine Tramblay", { 85 }, "H" }, { "Nyoma", { 141 }, "A" }, { "Lizbeth Cromwell", { 1497 }, "H" }, { "Catherine Leland", { 1519 }, "A" }, { "Harn Longcast", { 215 }, "H" } } },
    [6326] = { vendors = { { "Martine Tramblay", { 85 }, "H" }, { "Kriggon Talsone", { 40 }, "A" }, { "Tansy Puddlefizz", { 1537 }, "A" }, { "Zansoa", { 14 }, "H" }, { "Nessa Shadowsong", { 141 }, "A" } } },
    [6328] = { vendors = { { "Tharynn Bouden", { 12 }, "A" }, { "Khara Deepwater", { 38 }, "A" }, { "Naal Mistrunner", { 1638 }, "H" }, { "Nyoma", { 141 }, "A" }, { "Lizbeth Cromwell", { 1497 }, "H" }, { "Tansy Puddlefizz", { 1537 }, "A" }, { "Killian Sanatha", { 130 }, "H" }, { "Harn Longcast", { 215 }, "H" } } },
    [6329] = { vendors = { { "Khara Deepwater", { 38 }, "A" } } },
    [6330] = { vendors = { { "Kilxx", { 17 }, "AH" }, { "Lindea Rabonne", { 267 }, "A" }, { "Derak Nightfall", { 267 }, "H" }, { "Naal Mistrunner", { 1638 }, "H" }, { "Sewa Mistrunner", { 1638 }, "H" }, { "Ronald Burch", { 1497 }, "H" }, { "Catherine Leland", { 1519 }, "A" }, { "Gritta Chumwater", { 16591 }, "AH" } } },
    [6368] = { vendors = { { "Stuart Fleming", { 11 }, "A" }, { "Shankys", { 1637 }, "H" }, { "Kilxx", { 17 }, "AH" }, { "Kriggon Talsone", { 40 }, "A" }, { "Heldan Galesong", { 148 }, "A" }, { "Ronald Burch", { 1497 }, "H" } } },
    [6369] = { vendors = { { "Lindea Rabonne", { 267 }, "A" }, { "Kelsey Yance", { 33 }, "AH" }, { "Stuart Fleming", { 11 }, "A" }, { "Shankys", { 1637 }, "H" }, { "Heldan Galesong", { 148 }, "A" }, { "Lizbeth Cromwell", { 1497 }, "H" } } },
    [6661] = { drops = { { "Barrens Giraffe", { 17 }, "15-16" }, { "Malgin Barleybrew", { 17 }, "25" }, { "Savannah Highmane", { 17 }, "12-13" } }, dropCount = 99, world = true },
    [13939] = { vendors = { { "Gikkix", { 440 }, "AH" } } },
    [13940] = { vendors = { { "Kelsey Yance", { 33 }, "AH" } } },
    [13941] = { vendors = { { "Kelsey Yance", { 33 }, "AH" } } },
    [13942] = { vendors = { { "Gikkix", { 440 }, "AH" } } },
    [13945] = { vendors = { { "Gikkix", { 440 }, "AH" } } },
    [13946] = { vendors = { { "Gikkix", { 440 }, "AH" } } },
    [13947] = { vendors = { { "Vivianna", { 357 }, "A" }, { "Sheendra Tallgrass", { 357 }, "H" } } },
    [13948] = { vendors = { { "Vivianna", { 357 }, "A" }, { "Sheendra Tallgrass", { 357 }, "H" } } },
    [13949] = { vendors = { { "Vivianna", { 357 }, "A" }, { "Sheendra Tallgrass", { 357 }, "H" } } },
    [17062] = { vendors = { { "Kelsey Yance", { 33 }, "AH" }, { "Lindea Rabonne", { 267 }, "A" }, { "Stuart Fleming", { 11 }, "A" }, { "Shankys", { 1637 }, "H" }, { "Heldan Galesong", { 148 }, "A" }, { "Lizbeth Cromwell", { 1497 }, "H" }, { "Tansy Puddlefizz", { 1537 }, "A" }, { "Wulan", { 405 }, "H" } } },
    [21099] = { vendors = { { "Micha Yance", { 267 }, "A" }, { "Derak Nightfall", { 267 }, "H" }, { "Kelsey Yance", { 33 }, "AH" }, { "Naal Mistrunner", { 1638 }, "H" }, { "Gloria Femmel", { 44 }, "A" }, { "Xen'to", { 1637 }, "H" } } },
    [21219] = { vendors = { { "Micha Yance", { 267 }, "A" }, { "Derak Nightfall", { 267 }, "H" }, { "Kelsey Yance", { 33 }, "AH" }, { "Naal Mistrunner", { 1638 }, "H" }, { "Gloria Femmel", { 44 }, "A" }, { "Xen'to", { 1637 }, "H" } } },
    [238649] = { note = "SOURCE_UNKNOWN" },
    [238650] = { note = "SOURCE_UNKNOWN" },
    [251526] = { drops = { { "Tharil'zun", { 44 }, "24" }, { "Greater Tarantula", { 44 }, "18-19" }, { "Blackrock Sentry", { 44 }, "21-22" } }, dropCount = 27, world = true },
    [286153] = { objects = { { "Recipe: Raw Plated Armorfish", { 41 } } } },
}
ns.SOURCES = ns.SOURCES or {}
for itemID, source in pairs(RECIPE_SOURCES) do
    if not ns.SOURCES[itemID] then
        ns.SOURCES[itemID] = source
    end
end
