local _, PP = ...
local ns = PP.Profession("Cooking")
-- Copied without changes from CookingAssistant 1.4.2 (Dishes.lua): do not edit here.

-- Every dish of WoW Forever Cooking, for the "For you" tab. Taken from
-- Wowhead's WoW Forever database on 29 November 2026 (recipes, required
-- level and Well Fed bonus of each dish, and where to get each recipe).
--   spell   : recipe spell ID (its name comes from the client)
--   product : dish item ID (name and icon come from the client)
--   skill   : Cooking skill needed to learn the recipe
--   level   : character level needed to eat the dish
--   hp, mp  : health and mana restored
--   buffs   : Well Fed bonuses { stat key, value }
--             STA, SPI, STR, AGI, INT, AP (attack power), SP (spell damage),
--             HEAL (healing power), CRIT (% critical strike), ARMOR,
--             FISH (Fishing skill), HERB (Herbalism skill), SPEED (% movement
--             speed in one zone)
--   feast   : group feast (serves up to 40 players, bonus lasts 45 min)
--   special : dish with a special effect instead of a Well Fed bonus
--   mats    : { itemID, quantity per craft }
--   source  : "known" (learned with Cooking), "trainer", "item" (recipe item,
--             see ns.DISH_SOURCES) or "unknown" (Wowhead gives no source)
ns.DISHES = {
    { spell = 25659, product = 21023, skill = 300, level = 45, hp = 2452, mp = 0, buffs = { { "STA", 25 } }, mats = { { 2692, 1 }, { 9061, 1 }, { 8150, 1 }, { 21024, 1 } }, source = "item", item = 21025 }, -- Dirge's Kickin' Chimaerok Chops
    { spell = 1225763, product = 238642, skill = 280, level = 55, hp = 2452, mp = 0, feast = true, buffs = { { "AP", 20 }, { "SP", 23 }, { "HEAL", 44 }, { "STA", 10 } }, mats = { { 13888, 12 }, { 3712, 4 }, { 3404, 3 }, { 239017, 1 } }, source = "item", item = 238650 }, -- Grand Lobster Banquet
    { spell = 1225762, product = 238641, skill = 280, level = 55, hp = 2452, mp = 0, feast = true, buffs = { { "AP", 20 }, { "SP", 23 }, { "HEAL", 44 }, { "STA", 10 } }, mats = { { 4603, 12 }, { 12184, 4 }, { 6362, 3 }, { 239017, 1 } }, source = "item", item = 238649 }, -- Specklefin Feast
    { spell = 18247, product = 13935, skill = 275, level = 45, hp = 2065, mp = 0, buffs = { { "SP", 28 } }, mats = { { 13889, 1 }, { 3713, 1 } }, source = "item", item = 13949 }, -- Baked Salmon
    { spell = 18245, product = 13933, skill = 275, level = 45, hp = 2065, mp = 0, buffs = { { "SP", 28 } }, mats = { { 13888, 1 }, { 159, 1 } }, source = "item", item = 13947 }, -- Lobster Stew
    { spell = 18246, product = 13934, skill = 275, level = 45, hp = 2065, mp = 0, buffs = { { "AP", 40 } }, mats = { { 13893, 1 }, { 2692, 1 }, { 3713, 1 } }, source = "item", item = 13948 }, -- Mightfish Steak
    { spell = 22761, product = 18254, skill = 275, level = 35, hp = 1338, mp = 0, buffs = { { "INT", 15 } }, mats = { { 18255, 1 }, { 3713, 1 } }, source = "item", item = 18267 }, -- Runn Tum Tuber Surprise
    { spell = 1250146, product = 250069, skill = 275, level = 45, hp = 2065, mp = 0, buffs = { { "AGI", 20 } }, mats = { { 12203, 3 }, { 3713, 3 } }, source = "item", item = 250177 }, -- Flank au Poivre
    { spell = 1250144, product = 250067, skill = 275, level = 45, hp = 2065, mp = 0, buffs = { { "INT", 20 } }, mats = { { 12223, 3 }, { 3713, 2 } }, source = "item", item = 250175 }, -- Bat Hachee
    { spell = 1250147, product = 250070, skill = 275, level = 45, hp = 2065, mp = 0, buffs = { { "STR", 20 } }, mats = { { 3730, 3 }, { 3713, 3 } }, source = "item", item = 250178 }, -- Bear Bruscitti
    { spell = 1250158, product = 250081, skill = 275, level = 45, hp = 2065, mp = 0, buffs = { { "STA", 20 } }, mats = { { 7974, 3 }, { 3713, 4 } }, source = "item", item = 250189 }, -- Clam Linguine
    { spell = 1250152, product = 250075, skill = 275, level = 45, hp = 2065, mp = 0, buffs = { { "INT", 20 } }, mats = { { 12184, 3 }, { 3713, 4 } }, source = "item", item = 250183 }, -- Prehistoric Pulled Raptor
    { spell = 1250145, product = 250068, skill = 275, level = 45, hp = 2065, mp = 0, buffs = { { "STA", 20 } }, mats = { { 3712, 3 }, { 3713, 3 } }, source = "item", item = 250176 }, -- Savory Turtle Stew
    { spell = 1250143, product = 250066, skill = 275, level = 45, hp = 2065, mp = 0, buffs = { { "INT", 20 } }, mats = { { 3404, 3 }, { 3713, 3 } }, source = "item", item = 250174 }, -- Soaring Pamplona
    { spell = 1250148, product = 250071, skill = 275, level = 45, hp = 2065, mp = 0, buffs = { { "STR", 20 } }, mats = { { 5471, 3 }, { 3713, 4 } }, source = "item", item = 250179 }, -- Steaming Stag Steak
    { spell = 1250149, product = 250072, skill = 275, level = 45, hp = 2065, mp = 0, buffs = { { "AGI", 20 } }, mats = { { 12202, 3 }, { 3713, 2 } }, source = "item", item = 250180 }, -- Swiftstrike Steak
    { spell = 1294014, product = 267341, skill = 275, level = 55, hp = 2065, mp = 0, buffs = { { "SPEED", 15 } }, mats = { { 249796, 3 }, { 3713, 1 } }, source = "item", item = 274415 }, -- Sweetpaw Jam
    { spell = 18243, product = 13931, skill = 250, level = 35, hp = 1338, mp = 0, buffs = { { "SP", 22 } }, mats = { { 13759, 1 }, { 159, 1 } }, source = "item", item = 13945 }, -- Nightfin Soup
    { spell = 18244, product = 13932, skill = 250, level = 35, hp = 2065, mp = 0, buffs = { { "AP", 40 } }, mats = { { 13760, 1 } }, source = "item", item = 13946 }, -- Poached Sunscale Salmon
    { spell = 1249962, product = 249870, skill = 250, level = 45, hp = 0, mp = 2821, buffs = { { "HEAL", 44 } }, mats = { { 8766, 1 }, { 13465, 2 } }, source = "item", item = 249884 }, -- Sage's Tea
    { spell = 1225759, product = 238638, skill = 250, level = 55, hp = 2452, mp = 0, buffs = { { "AGI", 25 }, { "STA", 10 } }, mats = { { 12203, 2 }, { 239016, 1 } }, source = "item", item = 238646 }, -- Filet o' Flank
    { spell = 1225758, product = 238637, skill = 250, level = 55, hp = 2452, mp = 0, buffs = { { "STR", 25 }, { "STA", 10 } }, mats = { { 12202, 2 }, { 239016, 1 } }, source = "item", item = 238645 }, -- Prowler Steak
    { spell = 1225760, product = 238639, skill = 250, level = 55, hp = 2452, mp = 0, buffs = { { "SP", 25 }, { "HEAL", 55 }, { "STA", 10 } }, mats = { { 12207, 2 }, { 239016, 1 } }, source = "item", item = 238647 }, -- Sunrise Omelette
    { spell = 1249968, product = 249876, skill = 250, level = 45, hp = 0, mp = 2821, buffs = { { "SPI", 20 } }, mats = { { 8766, 1 }, { 3713, 4 }, { 8146, 1 } }, source = "item", item = 249890 }, -- Wicked Smoothie
    { spell = 18240, product = 13928, skill = 240, level = 35, hp = 2065, mp = 0, buffs = { { "CRIT", 1 } }, mats = { { 13755, 1 }, { 3713, 1 } }, source = "item", item = 13942 }, -- Grilled Squid
    { spell = 18242, product = 13929, skill = 240, level = 35, hp = 2065, mp = 0, buffs = { { "CRIT", 1 } }, mats = { { 13756, 1 }, { 2692, 2 } }, source = "item", item = 13943 }, -- Hot Smoked Bass
    { spell = 18239, product = 13927, skill = 225, level = 35, hp = 1338, mp = 0, buffs = { { "AP", 30 } }, mats = { { 13754, 1 }, { 3713, 1 } }, source = "item", item = 13940 }, -- Cooked Glossy Mightfish
    { spell = 18241, product = 13930, skill = 225, level = 35, hp = 1338, mp = 0, buffs = { { "FISH", 18 } }, mats = { { 13758, 1 } }, source = "item", item = 13941 }, -- Filet of Redgill
    { spell = 15933, product = 12218, skill = 225, level = 35, hp = 1338, mp = 0, buffs = { { "STA", 15 } }, mats = { { 12207, 1 }, { 3713, 2 } }, source = "item", item = 16110 }, -- Monster Omelet
    { spell = 15915, product = 12216, skill = 225, level = 25, hp = 841, mp = 0, buffs = { { "INT", 10 } }, mats = { { 12206, 1 }, { 2692, 2 } }, source = "item", item = 16111 }, -- Spiced Chili Crab
    { spell = 18238, product = 6887, skill = 225, level = 35, hp = 1338, mp = 0, buffs = { { "SP", 22 } }, mats = { { 4603, 1 } }, source = "item", item = 13939 }, -- Spotted Yellowtail
    { spell = 22480, product = 18045, skill = 225, level = 35, hp = 1338, mp = 0, buffs = { { "AGI", 15 } }, mats = { { 12208, 1 }, { 3713, 1 } }, source = "item", item = 18046 }, -- Tender Wolf Steak
    { spell = 20626, product = 16766, skill = 225, level = 35, hp = 1338, mp = 0, buffs = { { "STA", 15 } }, mats = { { 7974, 2 }, { 2692, 1 }, { 1179, 1 } }, source = "item", item = 16767 }, -- Undermine Clam Chowder
    { spell = 1319313, product = 286152, skill = 225, level = 35, hp = 1338, mp = 0, buffs = { { "ARMOR", 150 } }, mats = { { 13890, 1 }, { 3713, 1 } }, source = "item", item = 286153 }, -- Plated Armorfish
    { spell = 1250153, product = 250076, skill = 225, level = 35, hp = 1338, mp = 0, buffs = { { "INT", 15 } }, mats = { { 12184, 2 }, { 2692, 4 } }, source = "item", item = 250184 }, -- Raptor Rouladen
    { spell = 1250142, product = 250065, skill = 225, level = 35, hp = 1338, mp = 0, buffs = { { "STR", 15 } }, mats = { { 5471, 2 }, { 2692, 3 } }, source = "item", item = 250173 }, -- Savory Stag Sliders
    { spell = 13028, product = 10841, skill = 215, level = 25, hp = 0, mp = 1345, buffs = { { "HERB", 15 } }, mats = { { 3821, 1 }, { 159, 1 } }, source = "unknown" }, -- Goldthorn Tea
    { spell = 1247741, product = 8957, skill = 210, level = 45, hp = 1338, mp = 0, buffs = { { "FISH", 18 } }, mats = { { 8959, 1 } }, source = "unknown" }, -- Spinefin Halibut
    { spell = 15906, product = 12217, skill = 200, level = 25, hp = 0, mp = 0, special = "FLAME", buffs = {}, mats = { { 12037, 1 }, { 4402, 1 }, { 2692, 1 } }, source = "item", item = 12239 }, -- Dragonbreath Chili
    { spell = 15910, product = 12215, skill = 200, level = 25, hp = 841, mp = 0, buffs = { { "STA", 10 } }, mats = { { 12204, 2 }, { 3713, 1 }, { 159, 1 } }, source = "item", item = 12240 }, -- Heavy Kodo Stew
    { spell = 21175, product = 17222, skill = 200, level = 35, hp = 1338, mp = 0, buffs = { { "STA", 15 } }, mats = { { 12205, 2 } }, source = "trainer" }, -- Spider Sausage
    { spell = 1249961, product = 249869, skill = 200, level = 35, hp = 0, mp = 1915, buffs = { { "HEAL", 33 } }, mats = { { 1645, 1 }, { 8838, 2 } }, source = "item", item = 249883 }, -- Sunny Tea
    { spell = 1295805, product = 274971, skill = 200, level = 25, hp = 841, mp = 0, buffs = { { "SP", 14 } }, mats = { { 730, 2 }, { 12206, 1 }, { 2692, 1 } }, source = "item", item = 274972 }, -- Briny Seafood Stew
    { spell = 1249967, product = 249875, skill = 200, level = 35, hp = 0, mp = 1915, buffs = { { "SPI", 15 } }, mats = { { 1645, 1 }, { 3713, 3 }, { 4402, 1 } }, source = "item", item = 249889 }, -- Spicy Smoothie
    { spell = 1295834, product = 274976, skill = 185, level = 25, hp = 841, mp = 0, buffs = { { "STR", 10 } }, mats = { { 769, 2 }, { 2678, 1 } }, source = "item", item = 274977 }, -- Plain Ol' Paletusk
    { spell = 1250150, product = 250073, skill = 180, level = 25, hp = 841, mp = 0, buffs = { { "INT", 10 } }, mats = { { 12184, 2 }, { 2692, 3 } }, source = "item", item = 250181 }, -- Raging Raptor Ribs
    { spell = 1249960, product = 249868, skill = 180, level = 25, hp = 0, mp = 1345, buffs = { { "HEAL", 22 } }, mats = { { 1708, 1 }, { 3818, 2 } }, source = "item", item = 249882 }, -- Triage Tea
    { spell = 1249966, product = 249874, skill = 180, level = 25, hp = 0, mp = 1345, buffs = { { "SPI", 10 } }, mats = { { 1708, 1 }, { 2692, 3 }, { 5637, 1 } }, source = "item", item = 249888 }, -- Calcified Smoothie
    { spell = 4094, product = 4457, skill = 175, level = 25, hp = 841, mp = 0, buffs = { { "INT", 10 } }, mats = { { 3404, 1 }, { 2692, 1 } }, source = "item", item = 4609 }, -- Barbecued Buzzard Wing
    { spell = 15863, product = 12213, skill = 175, level = 5, hp = 234, mp = 0, buffs = { { "STA", 3 } }, mats = { { 12037, 1 }, { 2692, 1 } }, source = "item", item = 12232 }, -- Carrion Surprise
    { spell = 7213, product = 6038, skill = 175, level = 25, hp = 841, mp = 0, buffs = { { "STA", 10 } }, mats = { { 4655, 1 }, { 2692, 1 } }, source = "item", item = 6039 }, -- Giant Clam Scorcho
    { spell = 15856, product = 13851, skill = 175, level = 25, hp = 841, mp = 0, buffs = { { "AGI", 10 } }, mats = { { 12203, 1 }, { 2692, 1 } }, source = "item", item = 12229 }, -- Hot Wolf Ribs
    { spell = 15861, product = 12212, skill = 175, level = 35, hp = 1338, mp = 0, buffs = { { "AGI", 15 } }, mats = { { 12202, 1 }, { 159, 1 }, { 4536, 2 } }, source = "item", item = 12231 }, -- Jungle Stew
    { spell = 20916, product = 8364, skill = 175, level = 25, hp = 841, mp = 0, buffs = { { "AP", 20 } }, mats = { { 8365, 1 } }, source = "item", item = 17062 }, -- Mithril Headed Trout
    { spell = 15865, product = 12214, skill = 175, level = 15, hp = 531, mp = 0, buffs = { { "STA", 5 } }, mats = { { 12037, 1 }, { 2596, 1 } }, source = "item", item = 12233 }, -- Mystery Stew
    { spell = 15855, product = 12210, skill = 175, level = 15, hp = 531, mp = 0, buffs = { { "INT", 5 } }, mats = { { 12184, 1 }, { 2692, 1 } }, source = "item", item = 12228 }, -- Roast Raptor
    { spell = 25954, product = 21217, skill = 175, level = 30, hp = 531, mp = 0, buffs = { { "SP", 7 } }, mats = { { 21153, 1 }, { 2692, 1 } }, source = "item", item = 21219 }, -- Sagefish Delight
    { spell = 3400, product = 3729, skill = 175, level = 15, hp = 531, mp = 0, buffs = { { "STA", 5 } }, mats = { { 3712, 1 }, { 3713, 1 } }, source = "item", item = 3737 }, -- Soothing Turtle Bisque
    { spell = 1250151, product = 250074, skill = 175, level = 25, hp = 841, mp = 0, buffs = { { "STR", 10 } }, mats = { { 3730, 2 }, { 2692, 3 } }, source = "item", item = 250182 }, -- Bear Brisket
    { spell = 1250155, product = 250078, skill = 175, level = 25, hp = 841, mp = 0, buffs = { { "STA", 10 } }, mats = { { 12207, 2 }, { 2692, 4 } }, source = "item", item = 250186 }, -- Giant Scrambled Eggs
    { spell = 7828, product = 4594, skill = 175, level = 25, hp = 841, mp = 0, buffs = { { "FISH", 12 } }, mats = { { 6362, 1 } }, source = "item", item = 6369 }, -- Rockscale Cod
    { spell = 3399, product = 3728, skill = 150, level = 25, hp = 841, mp = 0, buffs = { { "AGI", 10 } }, mats = { { 3731, 2 }, { 3713, 1 } }, source = "item", item = 3736 }, -- Tasty Lion Steak
    { spell = 24418, product = 20074, skill = 150, level = 25, hp = 841, mp = 0, buffs = { { "AGI", 10 } }, mats = { { 3667, 2 }, { 3713, 1 } }, source = "item", item = 20075 }, -- Heavy Crocolisk Stew
    { spell = 3376, product = 3665, skill = 130, level = 15, hp = 531, mp = 0, buffs = { { "STA", 5 } }, mats = { { 3685, 1 }, { 2692, 1 } }, source = "item", item = 3682 }, -- Curiously Tasty Omelet
    { spell = 3398, product = 3727, skill = 125, level = 15, hp = 531, mp = 0, buffs = { { "AGI", 5 } }, mats = { { 3731, 1 }, { 2692, 1 } }, source = "item", item = 3735 }, -- Hot Lion Chops
    { spell = 6500, product = 5527, skill = 125, level = 15, hp = 531, mp = 0, buffs = { { "STA", 5 } }, mats = { { 5504, 1 }, { 2692, 1 } }, source = "trainer" }, -- Goblin Deviled Clams
    { spell = 15853, product = 12209, skill = 125, level = 15, hp = 531, mp = 0, buffs = { { "AGI", 5 } }, mats = { { 1015, 1 }, { 2678, 1 } }, source = "item", item = 12227 }, -- Lean Wolf Steak
    { spell = 1249959, product = 249867, skill = 125, level = 15, hp = 0, mp = 835, buffs = { { "HEAL", 11 } }, mats = { { 1205, 1 }, { 3357, 2 } }, source = "item", item = 249881 }, -- Root Tea
    { spell = 1249965, product = 249873, skill = 125, level = 15, hp = 0, mp = 835, buffs = { { "SPI", 5 } }, mats = { { 1205, 1 }, { 2692, 2 }, { 1468, 1 } }, source = "item", item = 249887 }, -- Mrrggl Smrrthle
    { spell = 3373, product = 3664, skill = 120, level = 15, hp = 531, mp = 0, buffs = { { "AGI", 5 } }, mats = { { 3667, 1 }, { 2692, 1 } }, source = "item", item = 3681 }, -- Crocolisk Gumbo
    { spell = 3397, product = 3726, skill = 110, level = 5, hp = 234, mp = 0, buffs = { { "STR", 3 } }, mats = { { 3730, 1 }, { 2692, 1 } }, source = "item", item = 3734 }, -- Big Bear Steak
    { spell = 3377, product = 3666, skill = 110, level = 15, hp = 531, mp = 0, buffs = { { "STA", 5 } }, mats = { { 2251, 2 }, { 2692, 1 } }, source = "item", item = 3683 }, -- Gooey Spider Cake
    { spell = 6419, product = 5480, skill = 110, level = 15, hp = 531, mp = 0, buffs = { { "STR", 5 } }, mats = { { 5471, 1 }, { 2678, 4 } }, source = "item", item = 5489 }, -- Lean Venison
    { spell = 2548, product = 2685, skill = 110, level = 15, hp = 531, mp = 0, buffs = { { "STR", 5 } }, mats = { { 2677, 2 }, { 2692, 1 } }, source = "item", item = 2700 }, -- Succulent Pork Ribs
    { spell = 7755, product = 4593, skill = 100, level = 15, hp = 531, mp = 0, buffs = { { "FISH", 8 } }, mats = { { 6308, 1 } }, source = "item", item = 6330 }, -- Bristle Whisker Catfish
    { spell = 6418, product = 5479, skill = 100, level = 5, hp = 234, mp = 0, buffs = { { "STA", 3 } }, mats = { { 5470, 1 }, { 2692, 1 } }, source = "item", item = 5488 }, -- Crispy Lizard Tail
    { spell = 2549, product = 1017, skill = 100, level = 15, hp = 531, mp = 0, buffs = { { "AGI", 5 } }, mats = { { 1015, 2 }, { 2678, 1 } }, source = "item", item = 2701 }, -- Seasoned Wolf Kabob
    { spell = 2547, product = 1082, skill = 100, level = 5, hp = 234, mp = 0, buffs = { { "INT", 3 } }, mats = { { 1081, 1 }, { 1080, 1 } }, source = "item", item = 2699 }, -- Redridge Goulash
    { spell = 1249958, product = 249866, skill = 100, level = 5, hp = 0, mp = 437, buffs = { { "HEAL", 7 } }, mats = { { 1179, 1 }, { 785, 2 } }, source = "item", item = 249880 }, -- Royal Tea
    { spell = 1249964, product = 249872, skill = 100, level = 5, hp = 0, mp = 437, buffs = { { "SPI", 3 } }, mats = { { 1179, 1 }, { 2678, 2 }, { 3174, 1 } }, source = "item", item = 249886 }, -- Slimy Smoothie
    { spell = 6501, product = 5526, skill = 90, level = 5, hp = 234, mp = 0, buffs = { { "STA", 3 } }, mats = { { 5503, 1 }, { 1179, 1 }, { 2678, 1 } }, source = "item", item = 5528 }, -- Clam Chowder
    { spell = 6417, product = 5478, skill = 90, level = 15, hp = 531, mp = 0, buffs = {}, mats = { { 5051, 1 } }, source = "item", item = 5487 }, -- Dig Rat Stew
    { spell = 3372, product = 3663, skill = 90, level = 0, hp = 234, mp = 0, buffs = { { "STA", 3 } }, mats = { { 1468, 2 }, { 2692, 1 } }, source = "item", item = 3680 }, -- Murloc Fin Soup
    { spell = 2545, product = 2682, skill = 85, level = 0, hp = 59, mp = 0, buffs = { { "INT", 1 } }, mats = { { 2675, 1 }, { 2678, 1 } }, source = "item", item = 2698 }, -- Cooked Crab Claw
    { spell = 8238, product = 6657, skill = 85, level = 0, hp = 0, mp = 0, special = "DEVIATE", buffs = {}, mats = { { 6522, 1 }, { 2678, 1 } }, source = "item", item = 6661 }, -- Savory Deviate Delight
    { spell = 1252566, product = 251525, skill = 85, level = 0, hp = 0, mp = 0, special = "DEVIATE", buffs = {}, mats = { { 251524, 1 }, { 2678, 1 } }, source = "item", item = 251526 }, -- Savory Whimsyfin Delight
    { spell = 3370, product = 3662, skill = 80, level = 5, hp = 234, mp = 0, buffs = { { "AGI", 3 } }, mats = { { 2924, 1 }, { 2678, 1 } }, source = "item", item = 3678 }, -- Crocolisk Steak
    { spell = 2546, product = 2687, skill = 80, level = 5, hp = 234, mp = 0, buffs = { { "STR", 3 } }, mats = { { 2677, 1 }, { 2678, 1 } }, source = "trainer" }, -- Dry Pork Ribs
    { spell = 25704, product = 21072, skill = 80, level = 10, hp = 234, mp = 0, buffs = { { "SP", 4 } }, mats = { { 21071, 1 }, { 2678, 1 } }, source = "item", item = 21099 }, -- Smoked Sagefish
    { spell = 2544, product = 2683, skill = 75, level = 5, hp = 234, mp = 0, buffs = { { "INT", 3 } }, mats = { { 2674, 1 }, { 2678, 1 } }, source = "trainer" }, -- Crab Cake
    { spell = 2543, product = 733, skill = 75, level = 5, hp = 234, mp = 0, buffs = { { "SPEED", 15 } }, mats = { { 729, 1 }, { 730, 1 }, { 731, 1 } }, source = "item", item = 728 }, -- Westfall Stew
    { spell = 1250154, product = 250077, skill = 75, level = 5, hp = 234, mp = 0, buffs = { { "INT", 3 } }, mats = { { 12184, 1 }, { 2678, 2 } }, source = "item", item = 250185 }, -- Twice-Spiced Raptor Slice
    { spell = 1250157, product = 250080, skill = 75, level = 5, hp = 234, mp = 0, buffs = { { "STA", 3 } }, mats = { { 6889, 1 }, { 2678, 4 } }, source = "item", item = 250188 }, -- Breakfast Omelette
    { spell = 3371, product = 3220, skill = 60, level = 5, hp = 234, mp = 0, buffs = { { "STR", 3 } }, mats = { { 3173, 1 }, { 3172, 1 }, { 3174, 1 } }, source = "item", item = 3679 }, -- Blood Sausage
    { spell = 9513, product = 7676, skill = 60, level = 5, hp = 0, mp = 0, special = "ENERGY", buffs = {}, mats = { { 2452, 1 }, { 159, 1 } }, source = "item", item = 18160 }, -- Thistle Tea
    { spell = 6499, product = 5525, skill = 50, level = 0, hp = 59, mp = 0, buffs = { { "STA", 1 } }, mats = { { 5503, 1 }, { 159, 1 } }, source = "trainer" }, -- Boiled Clams
    { spell = 2541, product = 2684, skill = 50, level = 5, hp = 234, mp = 0, buffs = { { "AGI", 3 } }, mats = { { 2673, 1 } }, source = "trainer" }, -- Coyote Steak
    { spell = 6415, product = 5476, skill = 50, level = 5, hp = 234, mp = 0, buffs = { { "FISH", 5 } }, mats = { { 5468, 1 }, { 2678, 1 } }, source = "item", item = 5485 }, -- Fillet of Frenzy
    { spell = 2542, product = 724, skill = 50, level = 5, hp = 234, mp = 0, buffs = { { "STR", 3 } }, mats = { { 723, 1 }, { 2678, 1 } }, source = "item", item = 2697 }, -- Goretusk Liver Pie
    { spell = 7754, product = 6316, skill = 50, level = 5, hp = 59, mp = 0, buffs = { { "FISH", 3 } }, mats = { { 6317, 1 }, { 2678, 1 } }, source = "item", item = 6329 }, -- Loch Frenzy Delight
    { spell = 7753, product = 4592, skill = 50, level = 5, hp = 531, mp = 0, buffs = { { "AP", 10 } }, mats = { { 6289, 1 } }, source = "item", item = 6328 }, -- Longjaw Mud Snapper
    { spell = 7827, product = 5095, skill = 50, level = 5, hp = 59, mp = 0, buffs = { { "SP", 1 } }, mats = { { 6361, 1 } }, source = "item", item = 6368 }, -- Rainbow Fin Albacore
    { spell = 6416, product = 5477, skill = 50, level = 0, hp = 59, mp = 0, buffs = { { "INT", 1 } }, mats = { { 5469, 1 }, { 4536, 1 } }, source = "item", item = 5486 }, -- Strider Stew
    { spell = 2538, product = 2679, skill = 45, level = 0, hp = 59, mp = 0, buffs = {}, mats = { { 2672, 1 } }, source = "known" }, -- Charred Wolf Meat
    { spell = 2540, product = 2681, skill = 45, level = 0, hp = 59, mp = 0, buffs = { { "STR", 1 } }, mats = { { 769, 1 } }, source = "known" }, -- Roasted Boar Meat
    { spell = 8607, product = 6890, skill = 40, level = 0, hp = 59, mp = 0, buffs = { { "STR", 1 } }, mats = { { 3173, 1 } }, source = "item", item = 6892 }, -- Smoked Bear Meat
    { spell = 21144, product = 17198, skill = 35, level = 0, hp = 59, mp = 0, buffs = { { "STA", 2 }, { "SPI", 2 } }, mats = { { 6889, 1 }, { 1179, 1 }, { 17196, 1 }, { 17194, 1 } }, source = "item", item = 17201 }, -- Egg Nog
    { spell = 6414, product = 5474, skill = 35, level = 0, hp = 59, mp = 0, buffs = { { "STA", 1 } }, mats = { { 5467, 1 }, { 2678, 1 } }, source = "item", item = 5484 }, -- Roasted Kodo Meat
    { spell = 1270635, product = 263512, skill = 35, level = 5, hp = 59, mp = 0, buffs = { { "INT", 1 } }, mats = { { 2675, 1 }, { 2678, 1 } }, source = "item", item = 263513 }, -- Pincer Bites
    { spell = 2795, product = 2888, skill = 25, level = 0, hp = 59, mp = 0, buffs = { { "STR", 1 } }, mats = { { 2886, 1 }, { 2894, 1 } }, source = "item", item = 2889 }, -- Beer Basted Boar Ribs
    { spell = 1250156, product = 250079, skill = 25, level = 0, hp = 59, mp = 0, buffs = { { "INT", 1 } }, mats = { { 3685, 1 }, { 2678, 4 } }, source = "item", item = 250187 }, -- Tasty Raptor Bites
    { spell = 1249957, product = 249865, skill = 25, level = 0, hp = 0, mp = 151, buffs = { { "HEAL", 2 } }, mats = { { 159, 1 }, { 2447, 2 } }, source = "item", item = 249879 }, -- Peace Tea
    { spell = 1270633, product = 263509, skill = 25, level = 5, hp = 59, mp = 0, buffs = { { "STA", 1 } }, mats = { { 6889, 1 }, { 2678, 1 } }, source = "item", item = 263511 }, -- Skywall Souffle
    { spell = 1249963, product = 249871, skill = 25, level = 0, hp = 0, mp = 151, buffs = { { "SPI", 1 } }, mats = { { 159, 1 }, { 2678, 1 }, { 1475, 1 } }, source = "item", item = 249885 }, -- Venomous Smoothie
    { spell = 6413, product = 5473, skill = 20, level = 0, hp = 0, mp = 0, special = "POISON", buffs = {}, mats = { { 5466, 1 } }, source = "item", item = 5483 }, -- Scorpid Surprise
    { spell = 6412, product = 5472, skill = 10, level = 0, hp = 59, mp = 0, buffs = { { "STA", 1 } }, mats = { { 5465, 1 } }, source = "item", item = 5482 }, -- Kaldorei Spider Kabob
    { spell = 2539, product = 2680, skill = 10, level = 0, hp = 59, mp = 0, buffs = { { "AGI", 1 } }, mats = { { 2672, 1 }, { 2678, 1 } }, source = "trainer" }, -- Spiced Wolf Meat
    { spell = 7751, product = 6290, skill = 1, level = 0, hp = 59, mp = 0, buffs = { { "AP", 2 } }, mats = { { 6291, 1 } }, source = "item", item = 6325 }, -- Brilliant Smallfish
    { spell = 15935, product = 12224, skill = 1, level = 0, hp = 59, mp = 0, buffs = { { "INT", 1 } }, mats = { { 12223, 1 }, { 2678, 1 } }, source = "item", item = 12226 }, -- Crispy Bat Wing
    { spell = 21143, product = 17197, skill = 1, level = 0, hp = 59, mp = 0, buffs = { { "STA", 2 }, { "SPI", 2 } }, mats = { { 6889, 1 }, { 17194, 1 } }, source = "item", item = 17200 }, -- Gingerbread Cookie
    { spell = 8604, product = 6888, skill = 1, level = 0, hp = 59, mp = 0, buffs = { { "STA", 1 } }, mats = { { 6889, 1 }, { 2678, 1 } }, source = "known" }, -- Herb Baked Egg
    { spell = 7752, product = 787, skill = 1, level = 0, hp = 234, mp = 0, buffs = { { "AP", 6 } }, mats = { { 6303, 1 } }, source = "item", item = 6326 }, -- Slitherskin Mackerel
}

-- Where to get each recipe item. Same format as ns.SOURCES; zones are area
-- IDs. Quests: { name, questID, zone (0 when Wowhead gives none),
-- character level, side 1 Alliance / 2 Horde / 3 both }. favor: { Merchant's
-- Favor cost, reputation needed with the camp ("F" Friendly, "H" Honored) }.
ns.DISH_SOURCES = {
    [728] = { vendors = { { "Kendor Kabonka", { 1519 }, "A" } }, quests = { { "Westfall Stew", 38, 40, 9, 1 } } },
    [2697] = { vendors = { { "Kendor Kabonka", { 1519 }, "A" } }, quests = { { "Goretusk Liver Pie", 22, 40, 9, 1 } } },
    [2698] = { vendors = { { "Kendor Kabonka", { 1519 }, "A" } }, drops = { { "Thistle Cub", { 148 }, "9-10" }, { "Dust Devil", { 40 }, "18-19" }, { "Coastal Frenzy", { 148 }, "14-16" } }, dropCount = 109, world = true },
    [2699] = { vendors = { { "Kendor Kabonka", { 1519 }, "A" } }, quests = { { "Redridge Goulash", 92, 44, 15, 1 } } },
    [2700] = { vendors = { { "Kendor Kabonka", { 1519 }, "A" } }, drops = { { "Kackle", { 38 }, "15-16" }, { "Singe", { 44 }, "24" }, { "Greater Tarantula", { 44 }, "18-19" } }, dropCount = 75, world = true },
    [2701] = { vendors = { { "Kendor Kabonka", { 1519 }, "A" } }, quests = { { "Seasoned Wolf Kabobs", 90, 10, 18, 1 } } },
    [2889] = { vendors = { { "Kendor Kabonka", { 1519 }, "A" } }, quests = { { "Beer Basted Boar Ribs", 384, 0, 5, 1 } } },
    [3678] = { vendors = { { "Kendor Kabonka", { 1519 }, "A" } }, quests = { { "Crocolisk Hunting", 385, 38, 10, 1 } } },
    [3679] = { vendors = { { "Kendor Kabonka", { 1519 }, "A" } }, quests = { { "Thelsamar Blood Sausages", 418, 38, 7, 1 } } },
    [3680] = { vendors = { { "Kendor Kabonka", { 1519 }, "A" } }, quests = { { "Selling Fish", 127, 44, 16, 1 } } },
    [3681] = { vendors = { { "Kendor Kabonka", { 1519 }, "A" } }, quests = { { "Apprentice's Duties", 471, 11, 18, 1 } } },
    [3682] = { vendors = { { "Kendor Kabonka", { 1519 }, "A" }, { "Nerrist", { 33 }, "H" }, { "Keena", { 45 }, "H" } }, quests = { { "Ormer's Revenge", 296, 11, 22, 1 } } },
    [3683] = { vendors = { { "Kendor Kabonka", { 1519 }, "A" } }, quests = { { "Dusky Crab Cakes", 93, 10, 17, 1 } } },
    [3734] = { vendors = { { "Ulthaan", { 331 }, "A" }, { "Super-Seller 680", { 405 }, "AH" } }, quests = { { "The Rescue", 498, 267, 17, 2 } } },
    [3735] = { vendors = { { "Zargh", { 17 }, "H" }, { "Vendor-Tron 1000", { 405 }, "AH" } }, quests = { { "Elixir of Pain", 501, 267, 21, 2 } } },
    [3736] = { quests = { { "Costly Menace", 564, 267, 30, 1 } } },
    [3737] = { quests = { { "Soothing Turtle Bisque", 555, 267, 28, 1 }, { "Soothing Turtle Bisque", 7321, 0, 28, 2 } } },
    [4609] = { vendors = { { "Narj Deepslice", { 45 }, "A" }, { "Super-Seller 680", { 405 }, "AH" } }, quests = { { "Barbecued Buzzard Wings", 703, 3, 33, 3 } } },
    [5482] = { quests = { { "Recipe of the Kaldorei", 4161, 0, 1, 1 } } },
    [5483] = { vendors = { { "Grimtak", { 14 }, "H" }, { "Naluk", { 16591 }, "H" } } },
    [5484] = { vendors = { { "Wunna Darkmane", { 215 }, "H" } } },
    [5485] = { vendors = { { "Laird", { 148 }, "A" } } },
    [5486] = { vendors = { { "Tari'qa", { 17 }, "H" } }, quests = { { "Easy Strider Living", 2178, 0, 9, 1 } } },
    [5487] = { quests = { { "Dig Rat Stew", 862, 0, 15, 2 } } },
    [5488] = { vendors = { { "Tari'qa", { 17 }, "H" } } },
    [5489] = { vendors = { { "Ulthaan", { 331 }, "A" }, { "Vendor-Tron 1000", { 405 }, "AH" } } },
    [5528] = { vendors = { { "Kriggon Talsone", { 40 }, "A" }, { "Heldan Galesong", { 148 }, "A" } } },
    [6039] = { vendors = { { "Kelsey Yance", { 33 }, "AH" } } },
    [6326] = { vendors = { { "Martine Tramblay", { 85 }, "H" }, { "Kriggon Talsone", { 40 }, "A" }, { "Tansy Puddlefizz", { 1537 }, "A" }, { "Zansoa", { 14 }, "H" }, { "Nessa Shadowsong", { 141 }, "A" } } },
    [6329] = { vendors = { { "Khara Deepwater", { 38 }, "A" } } },
    [6368] = { vendors = { { "Stuart Fleming", { 11 }, "A" }, { "Shankys", { 1637 }, "H" }, { "Kilxx", { 17 }, "AH" }, { "Kriggon Talsone", { 40 }, "A" }, { "Heldan Galesong", { 148 }, "A" }, { "Ronald Burch", { 1497 }, "H" } } },
    [6369] = { vendors = { { "Lindea Rabonne", { 267 }, "A" }, { "Kelsey Yance", { 33 }, "AH" }, { "Stuart Fleming", { 11 }, "A" }, { "Shankys", { 1637 }, "H" }, { "Heldan Galesong", { 148 }, "A" }, { "Lizbeth Cromwell", { 1497 }, "H" } } },
    [6661] = { drops = { { "Barrens Giraffe", { 17 }, "15-16" }, { "Malgin Barleybrew", { 17 }, "25" }, { "Savannah Highmane", { 17 }, "12-13" } }, dropCount = 99, world = true },
    [6892] = { vendors = { { "Drac Roughcut", { 38 }, "A" }, { "Andrew Hilbert", { 130 }, "H" } } },
    [12226] = { vendors = { { "Abigail Shiel", { 85 }, "H" } } },
    [12227] = { vendors = { { "Super-Seller 680", { 405 }, "AH" } } },
    [12228] = { vendors = { { "Corporal Bluth", { 33 }, "A" }, { "Nerrist", { 33 }, "H" }, { "Hammon Karwn", { 45 }, "A" }, { "Keena", { 45 }, "H" }, { "Ogg'marr", { 15 }, "H" }, { "Helenia Olden", { 15 }, "A" } } },
    [12229] = { vendors = { { "Vivianna", { 357 }, "A" }, { "Sheendra Tallgrass", { 357 }, "H" }, { "Super-Seller 680", { 405 }, "AH" } } },
    [12231] = { vendors = { { "Corporal Bluth", { 33 }, "A" }, { "Nerrist", { 33 }, "H" }, { "Vendor-Tron 1000", { 405 }, "AH" } } },
    [12232] = { vendors = { { "Banalash", { 8 }, "H" }, { "Ogg'marr", { 15 }, "H" }, { "Kireena", { 405 }, "H" }, { "Vendor-Tron 1000", { 405 }, "AH" } } },
    [12233] = { vendors = { { "Helenia Olden", { 15 }, "A" }, { "Janet Hommers", { 405 }, "A" }, { "Super-Seller 680", { 405 }, "AH" } } },
    [12239] = { vendors = { { "Ogg'marr", { 15 }, "H" }, { "Helenia Olden", { 15 }, "A" }, { "Super-Seller 680", { 405 }, "AH" } }, drops = { { "Searing Hatchling", { 15 }, "41-42" } }, dropCount = 1 },
    [12240] = { vendors = { { "Janet Hommers", { 405 }, "A" }, { "Kireena", { 405 }, "H" }, { "Vendor-Tron 1000", { 405 }, "AH" } } },
    [13940] = { vendors = { { "Kelsey Yance", { 33 }, "AH" } } },
    [13941] = { vendors = { { "Kelsey Yance", { 33 }, "AH" } } },
    [13942] = { vendors = { { "Gikkix", { 440 }, "AH" } } },
    [13943] = { vendors = { { "Kelsey Yance", { 33 }, "AH" } } },
    [13945] = { vendors = { { "Gikkix", { 440 }, "AH" } } },
    [13946] = { vendors = { { "Gikkix", { 440 }, "AH" } } },
    [13947] = { vendors = { { "Vivianna", { 357 }, "A" }, { "Sheendra Tallgrass", { 357 }, "H" } } },
    [13949] = { vendors = { { "Vivianna", { 357 }, "A" }, { "Sheendra Tallgrass", { 357 }, "H" } } },
    [16110] = { vendors = { { "Malygen", { 361 }, "A" }, { "Bale", { 361 }, "H" }, { "Himmik", { 618 }, "AH" } } },
    [16111] = { vendors = { { "Banalash", { 8 }, "H" }, { "Uthok", { 33 }, "H" }, { "Kriggon Talsone", { 40 }, "A" } } },
    [16767] = { vendors = { { "Jabbey", { 440 }, "AH" }, { "Grizzek", { 16591 }, "AH" } } },
    [17200] = { vendors = { { "Penney Copperpinch", { 1637 }, "H" }, { "Nardstrum Copperpinch", { 1497 }, "H" }, { "Seersa Copperpinch", { 1638 }, "H" }, { "Wulmort Jinglepocket", { 1537 }, "A" }, { "Khole Jinglepocket", { 1519 }, "A" } } },
    [17201] = { vendors = { { "Penney Copperpinch", { 1637 }, "H" }, { "Nardstrum Copperpinch", { 1497 }, "H" }, { "Seersa Copperpinch", { 1638 }, "H" }, { "Wulmort Jinglepocket", { 1537 }, "A" }, { "Khole Jinglepocket", { 1519 }, "A" } } },
    [18046] = { vendors = { { "Truk Wildbeard", { 47 }, "A" }, { "Innkeeper Fizzgrimble", { 440 }, "AH" }, { "Dirge Quikcleave", { 440 }, "AH" }, { "Innkeeper Zizplink", { 16591 }, "AH" } } },
    [18160] = { vendors = { { "Smudge Thunderwood", { 36 }, "AH" } }, quests = { { "Klaven's Tower", 2359, 0, 20, 1 }, { "Mission: Possible But Not Probable", 2478, 0, 20, 2 } } },
    [18267] = { drops = { { "Pusillin", { 2557 }, "57" } }, dropCount = 1 },
    [20075] = { vendors = { { "Ogg'marr", { 15 }, "H" } } },
    [21025] = { quests = { { "Dirge's Kickin' Chimaerok Chops", 8586, 440, 60, 3 } } },
    [21099] = { vendors = { { "Micha Yance", { 267 }, "A" }, { "Derak Nightfall", { 267 }, "H" }, { "Kelsey Yance", { 33 }, "AH" }, { "Naal Mistrunner", { 1638 }, "H" }, { "Gloria Femmel", { 44 }, "A" }, { "Xen'to", { 1637 }, "H" } } },
    [21219] = { vendors = { { "Micha Yance", { 267 }, "A" }, { "Derak Nightfall", { 267 }, "H" }, { "Kelsey Yance", { 33 }, "AH" }, { "Naal Mistrunner", { 1638 }, "H" }, { "Gloria Femmel", { 44 }, "A" }, { "Xen'to", { 1637 }, "H" } } },
    [238645] = { note = "SOURCE_UNKNOWN" },
    [238646] = { note = "SOURCE_UNKNOWN" },
    [238647] = { note = "SOURCE_UNKNOWN" },
    [238649] = { note = "SOURCE_UNKNOWN" },
    [238650] = { note = "SOURCE_UNKNOWN" },
    [249879] = { drops = { { "Frostmane Seer", { 1 }, "8-9" } }, dropCount = 1 },
    [249880] = { drops = { { "Windshear Geomancer", { 406 }, "20-21" } }, dropCount = 1 },
    [249881] = { drops = { { "Torn Fin Oracle", { 267 }, "30-31" } }, dropCount = 1 },
    [249882] = { drops = { { "Woodpaw Mystic", { 357 }, "42-43" } }, dropCount = 1 },
    [249883] = { drops = { { "Marsh Oracle", { 8 }, "44-45" } }, dropCount = 1 },
    [249884] = { drops = { { "Deadwind Ogre Mage", { 41 }, "55-57" } }, dropCount = 1 },
    [249885] = { favor = { 30 }, vendors = { { "Aza'bek", { 17 }, "H" }, { "Kalsey Sanden", { 44 }, "A" } } },
    [249886] = { favor = { 30 }, vendors = { { "Aza'bek", { 17 }, "H" }, { "Kalsey Sanden", { 44 }, "A" } } },
    [249887] = { favor = { 30 }, vendors = { { "Aza'bek", { 17 }, "H" }, { "Kalsey Sanden", { 44 }, "A" } } },
    [249888] = { favor = { 60, "F" }, vendors = { { "Aza'bek", { 17 }, "H" }, { "Kalsey Sanden", { 44 }, "A" } } },
    [249889] = { favor = { 60, "F" }, vendors = { { "Aza'bek", { 17 }, "H" }, { "Kalsey Sanden", { 44 }, "A" } } },
    [249890] = { favor = { 90, "H" }, vendors = { { "Aza'bek", { 17 }, "H" }, { "Kalsey Sanden", { 44 }, "A" } } },
    [250173] = { vendors = { { "Qia", { 618 }, "AH" } } },
    [250174] = { note = "SOURCE_UNKNOWN" },
    [250175] = { drops = { { "Monstrous Plaguebat", { 139 }, "56-58" } }, dropCount = 1 },
    [250176] = { drops = { { "Child of Tortolla", { 616 }, "57-58" } }, dropCount = 1 },
    [250177] = { drops = { { "Ghostfang Alpha", { 616 }, "56-57" } }, dropCount = 1 },
    [250178] = { drops = { { "Rabid Shardtooth", { 618 }, "59-60" } }, dropCount = 1 },
    [250179] = { quests = { { "Now We're Cooking", 92433, 616, 54, 1 }, { "Now We're Cooking", 97119, 616, 54, 2 } } },
    [250180] = { drops = { { "Frostsaber Pride Watcher", { 618 }, "59-60" } }, dropCount = 1 },
    [250181] = { drops = { { "Venomhide Ravasaur", { 490 }, "50-51" } }, dropCount = 1 },
    [250182] = { drops = { { "Ashenvale Bear", { 331 }, "21-22" } }, dropCount = 1 },
    [250183] = { drops = { { "Ravasaur Hunter", { 16667 }, "" }, { "Ravasaur Matriarch", { 16667 }, "" }, { "Ravasaur Juvenile", { 16667 }, "" } }, dropCount = 6 },
    [250184] = { drops = { { "Bloodfen Lashtail", { 15 }, "40-41" } }, dropCount = 1 },
    [250185] = { drops = { { "Young Stranglethorn Raptor", { 33 }, "30-31" } }, dropCount = 1, quests = { { "Changing Tastes", 95697, 16732, 24, 2 } } },
    [250186] = { drops = { { "Lost One Cook", { 8 }, "37" } }, dropCount = 1 },
    [250187] = { drops = { { "Mottled Raptor", { 11 }, "22-23" }, { "Sunscale Screecher", { 17 }, "13-15" } }, dropCount = 2 },
    [250188] = { drops = { { "Dire Condor", { 44 }, "18-19" } }, dropCount = 1 },
    [250189] = { drops = { { "Spitelash Enchantress", { 16 }, "54-55" } }, dropCount = 1 },
    [251526] = { drops = { { "Tharil'zun", { 44 }, "24" }, { "Greater Tarantula", { 44 }, "18-19" }, { "Blackrock Sentry", { 44 }, "21-22" } }, dropCount = 27, world = true },
    [263511] = { quests = { { "Restocking the Larders", 92553, 16593, 4, 3 } } },
    [263513] = { quests = { { "Crab Season", 93317, 16593, 4, 3 } } },
    [274415] = { rep = { "Barkskin Burrow", "F" }, vendors = { { "Dala Fairmaw", { 616 }, "AH" } } },
    [274972] = { vendors = { { "Fimbo Greasemitz", { 16591 }, "AH" } }, quests = { { "A Taste of the Sea", 95121, 16591, 36, 3 } } },
    [274977] = { vendors = { { "Na'zok", { 16591 }, "H" }, { "Martha Wellsworth", { 16591 }, "A" } }, quests = { { "Paletusk Harvesting", 95162, 16591, 38, 2 } } },
    [286153] = { objects = { { "Recipe: Raw Plated Armorfish", { 41 } } } },
}

-- Recipe items already in ns.SOURCES (route recipes) keep their entry;
-- the others are added so every source line uses the same helpers.
ns.SOURCES = ns.SOURCES or {}
for itemID, source in pairs(ns.DISH_SOURCES) do
    if not ns.SOURCES[itemID] then
        ns.SOURCES[itemID] = source
    end
end

-- Stats shown first for each class, in order (the rest come with
-- "All bonuses").
ns.CLASS_STATS = {
    WARRIOR = { "STR", "AP", "STA", "AGI", "CRIT" },
    ROGUE   = { "AGI", "AP", "STA", "STR", "CRIT" },
    HUNTER  = { "AGI", "AP", "STA", "INT", "CRIT" },
    PALADIN = { "STR", "STA", "INT", "HEAL", "SPI" },
    SHAMAN  = { "INT", "AP", "STR", "HEAL", "STA" },
    DRUID   = { "INT", "STR", "AGI", "HEAL", "STA" },
    MAGE    = { "SP", "INT", "SPI", "STA", "CRIT" },
    WARLOCK = { "SP", "STA", "INT", "SPI", "CRIT" },
    PRIEST  = { "HEAL", "SPI", "INT", "SP", "STA" },
}
ns.ALL_STATS = { "STA", "STR", "AGI", "INT", "SPI", "AP", "SP", "HEAL", "CRIT", "ARMOR", "FISH", "HERB" }
