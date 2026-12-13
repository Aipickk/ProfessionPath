local _, PP = ...
local ns = PP.Profession("Leatherworking")
-- Copied without changes from LeatherworkingAssistant 1.7.2 (CampData.lua): do not edit here.

-- Camp objects of Leatherworking in WoW Forever, for the "Camp" tab (Camp.lua).
-- From Wowhead's WoW Forever database (10 December 2026).
--   spell    : recipe spell ID (its name comes from the client)
--   product  : camp object item (name and icon come from the client)
--   skill    : Leatherworking skill needed to learn it
--   source   : "trainer" (Camping 101) or "item" (blueprint, see ns.SOURCES)
--   item     : blueprint item ID
--   mats     : { itemID, quantity }
--   reagents : special materials { itemID, monster, { zone IDs }, "level" }
--   side     : "A" or "H" when only one faction can learn it
ns.CAMP = {
    { spell = 1229432, product = 279978, skill = 20, source = "trainer", mats = { { 2318, 5 } } }, -- Camp Tent
    { spell = 1263031, product = 279941, skill = 125, source = "item", item = 273096, mats = { { 2319, 5 }, { 2321, 3 }, { 4470, 2 } } }, -- Tanning Rack
    { spell = 1263079, product = 279945, skill = 300, source = "item", item = 273121, mats = { { 273130, 1 }, { 8170, 5 }, { 14341, 1 } },
      reagents = { { 273130, "Vectus", { 2057 }, "60" } } }, -- Sewing Machine
}
