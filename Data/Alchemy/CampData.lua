local _, PP = ...
local ns = PP.Profession("Alchemy")
-- Copied without changes from AlchemyAssistant 1.1.2 (CampData.lua): do not edit here.

-- Camp objects of Alchemy in WoW Forever, for the "Camp" tab (Camp.lua).
-- From Wowhead's WoW Forever database (10 December 2026).
--   spell    : recipe spell ID (its name comes from the client)
--   product  : camp object item (name and icon come from the client)
--   skill    : Alchemy skill needed to learn it
--   source   : "trainer" (Camping 101) or "item" (blueprint, see ns.SOURCES)
--   item     : blueprint item ID
--   mats     : { itemID, quantity }
--   reagents : special materials { itemID, monster, { zone IDs }, "level" }
--   side     : "A" or "H" when only one faction can learn it
ns.CAMP = {
    { spell = 1230564, product = 279956, skill = 20, source = "trainer", mats = { { 2447, 1 }, { 3371, 1 } } }, -- Mana Well
    { spell = 1263005, product = 279970, skill = 140, source = "item", item = 273085, mats = { { 3372, 1 }, { 3356, 1 }, { 2452, 1 } } }, -- Fermenter
    { spell = 1263078, product = 279990, skill = 300, source = "item", item = 273112, mats = { { 273125, 1 }, { 8925, 1 }, { 13463, 2 } },
      reagents = { { 273125, "Ras Frostwhisper", { 2057 }, "62" } } }, -- Alchemy Laboratory
}
