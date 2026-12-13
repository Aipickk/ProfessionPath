local _, PP = ...
local ns = PP.Profession("Enchanting")
-- Copied without changes from EnchantingAssistant 1.3.0 (CampData.lua): do not edit here.

-- Camp objects of Enchanting in WoW Forever, for the "Camp" tab (Camp.lua).
-- From Wowhead's WoW Forever database (10 December 2026).
--   spell    : recipe spell ID (its name comes from the client)
--   product  : camp object item (name and icon come from the client)
--   skill    : Enchanting skill needed to learn it
--   source   : "trainer" (Camping 101) or "item" (blueprint, see ns.SOURCES)
--   item     : blueprint item ID
--   mats     : { itemID, quantity }
--   reagents : special materials { itemID, monster, { zone IDs }, "level" }
--   side     : "A" or "H" when only one faction can learn it
ns.CAMP = {
    { spell = 1230643, product = 279976, skill = 20, source = "trainer", mats = { { 4470, 1 }, { 10940, 1 } } }, -- Enchanted Lute
    { spell = 1263056, product = 279985, skill = 140, source = "item", item = 273103, mats = { { 11137, 2 }, { 11174, 1 } } }, -- Arcane Salvager
    { spell = 1263082, product = 279987, skill = 300, source = "item", item = 273116, mats = { { 273128, 1 }, { 14344, 2 }, { 16203, 4 } },
      reagents = { { 273128, "Nanaya", { 16667 }, "" } } }, -- Arcane Forge
}
