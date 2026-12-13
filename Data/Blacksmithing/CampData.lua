local _, PP = ...
local ns = PP.Profession("Blacksmithing")
-- Copied without changes from BlacksmithingAssistant 1.2.2 (CampData.lua): do not edit here.

-- Camp objects of Blacksmithing in WoW Forever, for the "Camp" tab (Camp.lua).
-- From Wowhead's WoW Forever database (10 December 2026).
--   spell    : recipe spell ID (its name comes from the client)
--   product  : camp object item (name and icon come from the client)
--   skill    : Blacksmithing skill needed to learn it
--   source   : "trainer" (Camping 101) or "item" (blueprint, see ns.SOURCES)
--   item     : blueprint item ID
--   mats     : { itemID, quantity }
--   reagents : special materials { itemID, monster, { zone IDs }, "level" }
--   side     : "A" or "H" when only one faction can learn it
ns.CAMP = {
    { spell = 1230171, product = 279944, skill = 20, source = "trainer", mats = { { 2835, 1 }, { 2840, 1 } } }, -- Sharpening Wheel
    { spell = 1263041, product = 279988, skill = 140, source = "item", item = 273086, mats = { { 2841, 5 }, { 3478, 2 }, { 2319, 2 } } }, -- Anvil
    { spell = 1263073, product = 279955, skill = 300, source = "item", item = 273113, mats = { { 273127, 1 }, { 12359, 5 }, { 8170, 2 } },
      reagents = { { 273127, "Golem Lord Argelmach", { 1584 }, "57" } } }, -- Master Forge
}
