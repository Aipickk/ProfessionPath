local _, PP = ...
local ns = PP.Profession("Engineering")
-- Copied without changes from EngineeringAssistant 1.5.2 (Data.lua): do not edit here.

-- Leveling route from 1 to 300, taken from Wowhead's WoW Forever
-- Engineering leveling guide (updated 3 November 2026).
--
-- Every step uses game IDs, never names, so the client shows each recipe
-- and material in the player's own language.
--   min, max : skill range covered by the step
--   spell    : recipe spell ID (its name and icon come from the client)
--   product  : item the recipe creates (used to net out parts made earlier)
--   crafts   : number of crafts the guide plans for the whole step
--   mats     : { itemID, total quantity for the whole step }
--   source   : "known", "trainer" or "vendor"
--   pattern  : schematic item ID, for vendor recipes
--   keep     : the product is a tool to keep in your bags
ns.STEPS = {
    { min = 1,   max = 30,  spell = 3918,  product = 4357,  crafts = 32, source = "known",
      mats = { { 2835, 32 } } },                                              -- Rough Blasting Powder
    { min = 30,  max = 50,  spell = 3922,  product = 4359,  crafts = 20, source = "trainer",
      mats = { { 2840, 20 } } },                                              -- Handful of Copper Bolts
    { min = 50,  max = 51,  spell = 7430,  product = 6219,  crafts = 1,  source = "trainer", keep = true,
      mats = { { 2840, 6 } } },                                               -- Arclight Spanner
    { min = 51,  max = 75,  spell = 3923,  product = 4360,  crafts = 29, source = "trainer",
      mats = { { 2840, 29 }, { 4359, 29 }, { 4357, 58 }, { 2589, 29 } } },    -- Rough Copper Bomb
    { min = 75,  max = 90,  spell = 3929,  product = 4364,  crafts = 16, source = "trainer",
      mats = { { 2836, 16 } } },                                              -- Coarse Blasting Powder
    { min = 90,  max = 100, spell = 3931,  product = 4365,  crafts = 15, source = "trainer",
      mats = { { 4364, 45 }, { 2589, 15 } } },                                -- Coarse Dynamite
    { min = 100, max = 105, spell = 3973,  product = 4404,  crafts = 5,  source = "trainer",
      mats = { { 2842, 5 } } },                                               -- Silver Contact
    { min = 105, max = 125, spell = 3938,  product = 4371,  crafts = 25, source = "trainer",
      mats = { { 2841, 50 }, { 2880, 25 } } },                                -- Bronze Tube
    { min = 125, max = 135, spell = 3978,  product = 4406,  crafts = 10, source = "trainer",
      mats = { { 4371, 10 }, { 1206, 10 } } },                                -- Standard Scope
    { min = 135, max = 150, spell = 3942,  product = 4375,  crafts = 23, source = "trainer",
      mats = { { 2841, 46 }, { 2592, 23 } } },                                -- Whirring Bronze Gizmo
    { min = 150, max = 160, spell = 3953,  product = 4382,  crafts = 12, source = "trainer",
      mats = { { 2841, 24 }, { 2319, 12 }, { 2592, 12 } } },                  -- Bronze Framework
    { min = 160, max = 175, spell = 3955,  product = 4384,  crafts = 15, source = "trainer",
      mats = { { 4382, 15 }, { 4375, 15 }, { 4377, 30 }, { 2592, 30 } } },    -- Explosive Sheep
    { min = 175, max = 194, spell = 12585, product = 10505, crafts = 51, source = "trainer",
      mats = { { 7912, 102 } } },                                             -- Solid Blasting Powder
    { min = 194, max = 195, spell = 12590, product = 10498, crafts = 1,  source = "trainer",
      mats = { { 3859, 4 } } },                                               -- Gyromatic Micro-Adjustor
    { min = 195, max = 200, spell = 12589, product = 10559, crafts = 5,  source = "trainer",
      mats = { { 3860, 15 } } },                                              -- Mithril Tube
    { min = 200, max = 215, spell = 12591, product = 10560, crafts = 18, source = "trainer",
      mats = { { 3860, 18 }, { 4338, 18 }, { 10505, 18 } } },                 -- Unstable Trigger
    { min = 215, max = 238, spell = 12599, product = 10561, crafts = 33, source = "trainer",
      mats = { { 3860, 99 } } },                                              -- Mithril Casing
    { min = 238, max = 250, spell = 12619, product = 10562, crafts = 15, source = "trainer",
      mats = { { 10561, 30 }, { 10560, 15 }, { 10505, 30 } } },               -- Hi-Explosive Bomb
    { min = 250, max = 260, spell = 19788, product = 15992, crafts = 27, source = "trainer",
      mats = { { 12365, 54 } } },                                             -- Dense Blasting Powder
    { min = 260, max = 285, spell = 19791, product = 15994, crafts = 25, source = "vendor",
      pattern = 16042,
      mats = { { 12359, 75 }, { 14047, 25 } } },                              -- Thorium Widget
    { min = 285, max = 300, spell = 19795, product = 16000, crafts = 15, source = "vendor",
      pattern = 16047,
      mats = { { 12359, 90 } } },                                             -- Thorium Tube
}

-- Parts made from simpler materials. When the route uses more of a part
-- than its own steps make, the shopping list adds the extra crafts and
-- their materials. One craft makes one part. Listed so that a part comes
-- before the parts it is made from.
ns.PARTS = {
    { item = 10560, mats = { { 3860, 1 }, { 4338, 1 }, { 10505, 1 } } }, -- Unstable Trigger
    { item = 10561, mats = { { 3860, 3 } } },                            -- Mithril Casing
    { item = 4382,  mats = { { 2841, 2 }, { 2319, 1 }, { 2592, 1 } } },  -- Bronze Framework
    { item = 4375,  mats = { { 2841, 2 }, { 2592, 1 } } },               -- Whirring Bronze Gizmo
    { item = 4371,  mats = { { 2841, 2 }, { 2880, 1 } } },               -- Bronze Tube
    { item = 4359,  mats = { { 2840, 1 } } },                            -- Handful of Copper Bolts
    { item = 4357,  mats = { { 2835, 1 } } },                            -- Rough Blasting Powder
    { item = 4364,  mats = { { 2836, 1 } } },                            -- Coarse Blasting Powder
    { item = 4377,  mats = { { 2838, 1 } } },                            -- Heavy Blasting Powder
    { item = 10505, mats = { { 7912, 2 } } },                            -- Solid Blasting Powder
    { item = 15992, mats = { { 12365, 2 } } },                           -- Dense Blasting Powder
}

-- Tools engineers keep in their bags, from the skill where the route needs them.
-- Checked against Wowhead (29 November 2026): the route's recipes ask for the
-- Blacksmith Hammer from 30 and the Arclight Spanner from 125; none of them
-- needs the Gyromatic Micro-Adjustor.
ns.TOOLS = {
    { item = 5956,  from = 30 },  -- Blacksmith Hammer (bought from trade vendors)
    { item = 6219,  from = 125 }, -- Arclight Spanner (made at 50)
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
ns.SKILL_LINE = 202
ns.PROFESSION_SPELL = 4036
