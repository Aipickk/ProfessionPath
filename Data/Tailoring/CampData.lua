local _, PP = ...
local ns = PP.Profession("Tailoring")
-- Copied without changes from TailoringAssistant 1.2.3 (CampData.lua): do not edit here.

-- Camp objects of Tailoring in WoW Forever, for the "Camp" tab (Camp.lua).
-- From Wowhead's WoW Forever database (10 December 2026).
--   spell    : recipe spell ID (its name comes from the client)
--   product  : camp object item (name and icon come from the client)
--   skill    : Tailoring skill needed to learn it
--   source   : "trainer" (Camping 101) or "item" (blueprint, see ns.SOURCES)
--   item     : blueprint item ID
--   mats     : { itemID, quantity }
--   reagents : special materials { itemID, monster, { zone IDs }, "level" }
--   side     : "A" or "H" when only one faction can learn it
ns.CAMP = {
    { spell = 1229504, product = 279972, skill = 20, source = "trainer", mats = { { 2996, 1 }, { 2320, 1 } }, side = "H" }, -- Faction Banner
    { spell = 1263425, product = 279973, skill = 20, source = "trainer", mats = { { 2996, 1 }, { 2320, 1 } }, side = "A" }, -- Faction Banner
    { spell = 1263032, product = 279943, skill = 140, source = "item", item = 273099, mats = { { 4470, 2 }, { 4305, 5 }, { 2321, 3 } } }, -- Spinning Wheel
    { spell = 1263080, product = 279959, skill = 300, source = "item", item = 273124, mats = { { 273131, 1 }, { 14048, 4 }, { 4470, 4 } },
      reagents = { { 273131, "Baroness Anastari", { 2017 }, "59" } } }, -- Loom
}
