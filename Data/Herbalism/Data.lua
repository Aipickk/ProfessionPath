local _, PP = ...
local ns = PP.Profession("Herbalism")
-- Copied without changes from HerbalismAssistant 1.2.0 (Data.lua): do not edit here.

local FR = GetLocale() == "frFR"

-- English name, or the French one on a French client.
local function N(en, fr)
    return (FR and fr) or en
end
ns.N = N

-- Leveling route from 1 to 300 by gathering herbs. Steps 1 to 225 follow
-- Wowhead's Herbalism guide for WoW Forever (updated 12 December 2026);
-- the zones from 225 to 300 come from the number of herbs on Wowhead's
-- maps (the guide's herb table goes up to 300 but its route stops at 225).
--   min, max : skill range of the step
--   zones    : area IDs where to gather, by faction (A, H) and for everyone (N)
--   label    : text key used before the zone list
--   herb     : main herb of the step (used for the step icon)
--   note     : text key of a tip for the step
ns.STEPS = {
    { min = 1,   max = 70,  label = "ZONES_STARTER", herb = 2447,
      zones = { A = { 12, 1, 141 }, H = { 14, 215, 85 }, N = { 16593 } } },
    { min = 70,  max = 115, herb = 785, note = "NOTE_STRANGLEKELP",
      zones = { A = { 148, 38 }, H = { 130 } } },
    { min = 115, max = 170, herb = 3356,
      zones = { A = { 11 }, N = { 267, 406 } } },
    { min = 170, max = 205, herb = 3821,
      zones = { N = { 33, 45 } } },
    { min = 205, max = 225, herb = 4625, note = "NOTE_WINTERSBITE",
      zones = { N = { 36, 440, 51 } } },
    { min = 225, max = 250, herb = 8838,
      zones = { N = { 357, 47, 16 } } },
    { min = 250, max = 275, herb = 13464,
      zones = { N = { 490, 16, 361 } } },
    { min = 275, max = 300, herb = 13465,
      zones = { N = { 139, 618, 490 } } },
}

-- Ranks, all taught by every Herbalism trainer except the junior ones
-- (Apprentice only).
ns.RANKS = {
    { key = "RANK_APPRENTICE", max = 75,  learnAt = 1,   spell = 2366 },
    { key = "RANK_JOURNEYMAN", max = 150, learnAt = 50,  spell = 2368 },
    { key = "RANK_EXPERT",     max = 225, learnAt = 125, spell = 3570 },
    { key = "RANK_ARTISAN",    max = 300, learnAt = 200, spell = 11993 },
}

-- Herbalism trainers (Wowhead Herbalism guide for Forever): name, area ID,
-- faction ("A", "H" or "AH"), true for the junior trainers who only teach
-- Apprentice. Capitals first.
ns.TRAINERS = {
    { "Tannysa", 1519, "A" },
    { "Shylamiir", 1519, "A" },
    { "Reyna Stonebranch", 1537, "A" },
    { "Firodren Mooncaller", 1657, "A" },
    { "Herbalist Pomeroy", 12, "A" },
    { "Malorne Bladeleaf", 141, "A" },
    { "Kali Healtouch", 38, "A" },
    { "Alma Jainrose", 44, "A" },
    { "Cylania Rootstalker", 331, "A" },
    { "Telurinon Moonshadow", 11, "A" },
    { "Brant Jasperbloom", 15, "A" },
    { "Edward Egan", 36, "A" },
    { "Jandi", 1637, "H" },
    { "Komin Winterhoof", 1638, "H" },
    { "Martha Alliestar", 1497, "H" },
    { "Mishiki", 14, "H" },
    { "Faruza", 85, "H" },
    { "Aranae Venomblood", 267, "H" },
    { "Angrun", 33, "H" },
    { "Ruw", 357, "H" },
    { "Halassa Fernbreeze", 16593, "AH" },
    { "Syriel Nightrain", 16593, "AH" },
    { "Flora Silverwind", 33, "AH" },
    { "Malvor", 493, "AH" },
    { "Nancy Songflower", 12, "A", true },
    { "Emrys Flintbeard", 1, "A", true },
    { "Eleyna Duskbreeze", 141, "A", true },
    { "Zor'la", 14, "H", true },
    { "Garan Sunstrider", 215, "H", true },
    { "Florence Nightshade", 85, "H", true },
}

-- Herbalism gear: kind, Herbalism bonus, character level needed, faction
-- when only one faction can get it.
--   gear    : gives a Herbalism bonus when equipped (slot: hands)
--   enchant : formula of a gloves enchantment (Enchanting skill in "enchanting")
--   food    : gives a Herbalism bonus for a while (Cooking skill in "cooking")
--   other   : useful item without a Herbalism bonus
--   camp    : camp object of Forever, or its blueprint (Herbalism skill in "min")
ns.HERB_ITEMS = {
    { item = 10919,  kind = "gear",    boost = 2, level = 1,  slot = "hands", side = "H" }, -- Apothecary Gloves (Horde quests)
    { item = 7349,   kind = "gear",    boost = 5, level = 1,  slot = "hands" },      -- Herbalist's Gloves
    { item = 282655, kind = "gear",    boost = 5, level = 1,  slot = "hands" },      -- Bog Pickers
    { item = 11151,  kind = "enchant", boost = 2, level = 1,  enchanting = 145 },    -- Formula: Enchant Gloves - Herbalism
    { item = 11205,  kind = "enchant", boost = 5, level = 1,  enchanting = 225 },    -- Formula: Enchant Gloves - Advanced Herbalism
    { item = 274424, kind = "enchant", level = 1,  enchanting = 295, note = "NOTE_LOTUS_CLAW" }, -- Formula: Enchant Gloves - Lotus Claw
    { item = 248822, kind = "other",   level = 1,  note = "NOTE_DEATH_LOTUS" },       -- Death Lotus (for Lotus Claw)
    { item = 10841,  kind = "food",    boost = 15, level = 1, note = "NOTE_TEA" }, -- Goldthorn Tea
    { item = 247841, kind = "other",   level = 1,  note = "NOTE_WILD_HARVEST" },      -- Wild Harvest
    { item = 279962, kind = "camp",    min = 20 },                                   -- Incense Candle
    { item = 273106, kind = "camp",    min = 140 },                                  -- Blueprint: Greenhouse
    { item = 273120, kind = "camp",    min = 300 },                                  -- Blueprint: Seed Hybridizer
}

-- Herbalism bonuses stack up to +25 (Wowhead guide, 12 December 2026): the
-- best gloves (+5), the best gloves enchantment (+5) and Goldthorn Tea (+15).
ns.MAX_BONUS = 25

ns.MAX_SKILL = 300
ns.SKILL_LINE = 182
ns.PROFESSION_SPELL = 2366
