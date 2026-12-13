local _, PP = ...
local ns = PP.Profession("FirstAid")
-- Copied without changes from FirstAidAssistant 1.4.2 (CampData.lua): do not edit here.

-- Camp objects of First Aid in WoW Forever, for the "Camp" tab (Camp.lua).
-- From Wowhead's WoW Forever database (10 December 2026).
--   spell    : recipe spell ID (its name comes from the client)
--   product  : camp object item (name and icon come from the client)
--   skill    : First Aid skill needed to learn it
--   source   : "trainer" (Camping 101) or "item" (blueprint, see ns.SOURCES)
--   item     : blueprint item ID
--   mats     : { itemID, quantity }
--   reagents : special materials { itemID, monster, { zone IDs }, "level" }
--   side     : "A" or "H" when only one faction can learn it
ns.CAMP = {
    { spell = 1230117, product = 279968, skill = 20, source = "trainer", mats = { { 1251, 3 }, { 159, 1 } } }, -- First Aid Kit
    { spell = 1262996, product = 279940, skill = 140, source = "item", item = 273105, mats = { { 6452, 1 }, { 8544, 2 }, { 4470, 2 } } }, -- Toxin Study
    { spell = 1263001, product = 279951, skill = 300, source = "item", item = 273118, mats = { { 4470, 2 }, { 6453, 2 }, { 14530, 5 } } }, -- Plague Doctor's Laboratory
}
