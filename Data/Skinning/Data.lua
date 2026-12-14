local _, PP = ...
local ns = PP.Profession("Skinning")
-- Copied without changes from SkinningAssistant 1.1.10 (Data.lua): do not edit here.

local FR = GetLocale() == "frFR"

-- English name, or the French one on a French client.
local function N(en, fr)
    return (FR and fr) or en
end
ns.N = N

-- Leveling route from 1 to 300. Steps 1 to 225 follow Wowhead's Skinning
-- guide for WoW Forever; the zones from 225 to 300 (and Riverglades) come
-- from Wowhead's skinning records (29 November 2026), checked against
-- WoW-Professions' Forever guide (1 December 2026: Un'Goro Crater from 250
-- to 300, its dinosaurs from 280). Skinning skill rises
-- by skinning monsters close to the highest level you can skin.
--   min, max : skill range of the step
--   zones    : area IDs where to skin, by faction (A, H) and for everyone (N)
--   label    : text key used before the zone list
--   leather  : main material of the step (used for the step icon)
--   spots    : where to go inside the zones, from WoW-Professions' Forever
--              guide (3 December 2026; Ravasaur Hunter and Frayfeather
--              Patriarch added after a check on 14 December 2026): text key, zone (area ID) and the
--              monsters (NPC IDs) to skin there
ns.STEPS = {
    { min = 1,   max = 75,  label = "ZONES_STARTER", leather = 2934,
      zones = { A = { 12, 1, 141 }, H = { 14, 215, 85 }, N = { 16593 } } },
    { min = 75,  max = 125, leather = 2318,
      zones = { A = { 38, 148 }, H = { 17 } } },
    { min = 125, max = 175, leather = 2319,
      zones = { A = { 11, 10 }, H = { 267 }, N = { 331 } } },
    { min = 175, max = 225, leather = 4234,
      zones = { N = { 45, 33, 400, 16591 } } },
    { min = 225, max = 250, leather = 4304,
      zones = { N = { 357, 440, 47 } },
      spots = {
          { key = "SPOT_FERAL_CAVE",  zone = 357, mobs = { 5292, 5295, 5293 } },
          { key = "SPOT_FERAL_HIPPO", zone = 357, mobs = { 5300, 5304, 5305, 5306 } },
      } },
    { min = 250, max = 275, leather = 4304,
      zones = { N = { 490, 361 } },
      spots = {
          { key = "SPOT_UNGORO_RAPTORS", zone = 490, mobs = { 6505, 6506, 6507, 6508 } },
      } },
    { min = 275, max = 300, leather = 8170,
      zones = { N = { 490, 618, 1377, 139, 616 } },
      spots = {
          { key = "SPOT_UNGORO_RAPTORS", zone = 490, mobs = { 6505, 6506, 6507, 6508 } },
          { key = "SPOT_UNGORO_DINOS",   zone = 490, mobs = { 9164, 9167 } },
      } },
}

-- Ranks, all taught by every Skinning trainer except the junior ones
-- (Apprentice only).
ns.RANKS = {
    { key = "RANK_APPRENTICE", max = 75,  learnAt = 1,   spell = 8613 },
    { key = "RANK_JOURNEYMAN", max = 150, learnAt = 50,  spell = 8617 },
    { key = "RANK_EXPERT",     max = 225, learnAt = 125, spell = 8618 },
    { key = "RANK_ARTISAN",    max = 300, learnAt = 200, spell = 10768 },
}

-- Skinning trainers: name, area ID, faction ("A", "H" or "AH"), true for
-- the junior trainers who only teach Apprentice.
ns.TRAINERS = {
    { "Maris Granger", 1519, "A" },
    { N("Balthus Stoneflayer", "Ecorchepierre Balthus"), 1537, "A" },
    { "Eladriel", 1657, "A" },
    { "Helene Peltskinner", 12, "A" },
    { "Radnaal Maneweaver", 141, "A" },
    { "Wilma Ranthal", 44, "A" },
    { "Jayla", 331, "A" },
    { "Thuwd", 1637, "H" },
    { "Mooranta", 1638, "H" },
    { "Killian Hagey", 1497, "H" },
    { "Dranh", 17, "H" },
    { "Yonn Deepcut", 215, "H" },
    { "Rand Rhobart", 85, "H" },
    { "Malux", 405, "H" },
    { "Kulleg Stonehorn", 357, "H" },
    { N("Ishlee Breezewhisper", "Ishlee Murmebrise"), 16593, "AH" },
    { N("Mendalass Tattermend", "Mendalass Racommode"), 16593, "AH" },
    { N("Brighid Stormflayer", "Brighid Ecorchorage"), 1, "A", true },
    { N("Terunne Bearshaper", "Terunne Sculpte-Ours"), 141, "A", true },
    { N("Riley Peltskinner", "Riley Tannepeau"), 12, "A", true },
    { "Kagil", 14, "H", true },
    { N("Nawka Wildsong", "Nawka Chantsauvage"), 215, "H", true },
    { N("Margaret Weaver", "Margaret Tisserand"), 85, "H", true },
}

-- Skinning gear: kind ("tool" serves as a skinning knife), Skinning bonus,
-- character level needed, faction when only one faction can get it.
--   enchant : the gloves enchantment the formula teaches (spell ID)
ns.SKIN_ITEMS = {
    { item = 7005,   kind = "tool",    boost = 0,  level = 1 },              -- Skinning Knife
    { item = 269716, kind = "tool",    boost = 3,  level = 14, side = "H" }, -- Keen Skinning Knife
    { item = 287069, kind = "tool",    boost = 2,  level = 29, side = "A" }, -- Yeti Skinner
    { item = 273054, kind = "gear",    boost = 4,  level = 28 },             -- Cartilage Shapers
    { item = 12709,  kind = "tool",    boost = 10, level = 58 },             -- Pip's Skinner
    { item = 11166,  kind = "enchant", boost = 5,  level = 1, enchant = 13698 },    -- Formula: Enchant Gloves - Skinning
    { item = 249516, kind = "enchant", boost = 10, level = 1, enchant = 1248528 },  -- Formula: Enchant Gloves - Advanced Skinning
    { item = 279979, kind = "camp",    min = 20 },  -- Camp Chair
    { item = 273098, kind = "camp",    min = 140 }, -- Blueprint: Field Guide
    { item = 273109, kind = "camp",    min = 300 }, -- Blueprint: Trapper's Workbench
}

ns.MAX_SKILL = 300
ns.SKILL_LINE = 393
ns.PROFESSION_SPELL = 8613
