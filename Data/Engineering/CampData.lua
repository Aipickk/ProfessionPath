local _, PP = ...
local ns = PP.Profession("Engineering")
-- Copied without changes from EngineeringAssistant 1.5.2 (CampData.lua): do not edit here.

-- Camp objects of Engineering in WoW Forever, for the "Camp" tab (Camp.lua).
-- From Wowhead's WoW Forever database (10 December 2026).
--   spell    : recipe spell ID (its name comes from the client)
--   product  : camp object item (name and icon come from the client)
--   skill    : Engineering skill needed to learn it
--   source   : "trainer" (Camping 101) or "item" (blueprint, see ns.SOURCES)
--   item     : blueprint item ID
--   mats     : { itemID, quantity }
--   reagents : special materials { itemID, monster, { zone IDs }, "level" }
--   side     : "A" or "H" when only one faction can learn it
ns.CAMP = {
    { spell = 1230656, product = 279950, skill = 20, source = "trainer", mats = { { 4359, 1 }, { 4361, 1 } } }, -- Reagent Bot
    { spell = 1263034, product = 279949, skill = 140, source = "item", item = 273092, mats = { { 4375, 2 }, { 4371, 1 }, { 4234, 1 } } }, -- Repair Bot
    { spell = 1263083, product = 279989, skill = 300, source = "item", item = 273117, mats = { { 273129, 1 }, { 15994, 2 } },
      reagents = { { 273129, "Ezra Grimm", { 2017 }, "61" } } }, -- Anarchist's Workbench
}
