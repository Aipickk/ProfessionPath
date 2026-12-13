local _, PP = ...
local ns = PP.Profession("Cooking")
-- Copied without changes from CookingAssistant 1.4.2 (CampData.lua): do not edit here.

-- Camp objects of Cooking in WoW Forever, for the "Camp" tab (Camp.lua).
-- From Wowhead's WoW Forever database (10 December 2026).
--   spell    : recipe spell ID (its name comes from the client)
--   product  : camp object item (name and icon come from the client)
--   skill    : Cooking skill needed to learn it
--   source   : "trainer" (Camping 101) or "item" (blueprint, see ns.SOURCES)
--   item     : blueprint item ID
--   mats     : { itemID, quantity }
--   reagents : special materials { itemID, monster, { zone IDs }, "level" }
--   side     : "A" or "H" when only one faction can learn it
ns.CAMP = {
    { spell = 1229737, product = 279981, skill = 1, source = "trainer", mats = { { 4470, 1 } } }, -- Basic Campfire (Flint and Tinder needed)
    { spell = 1283400, product = 279961, skill = 90, source = "item", item = 273087, mats = { { 11291, 1 } } }, -- Journeyman Campfire
    { spell = 1262978, product = 279957, skill = 140, source = "item", item = 273102, mats = { { 12037, 2 }, { 12204, 1 }, { 3713, 1 } } }, -- Cookie's Feast
    { spell = 1291341, product = 279974, skill = 200, source = "item", item = 273101, mats = { { 272941, 1 } } }, -- Expert Campfire
    { spell = 1263067, product = 279982, skill = 300, source = "item", item = 273115, mats = { { 10284, 10 }, { 159, 5 }, { 3713, 4 } } }, -- Iron Oven
}

-- Where the blueprints drop.
ns.SOURCES = ns.SOURCES or {}
ns.SOURCES[273087] = { spell = 1283400, drops = { { "Lord Serpentis", { 718 }, "21" } } }   -- Blueprint: Journeyman Campfire
ns.SOURCES[273102] = { spell = 1262978, drops = { { "Cookie", { 1581 }, "20" } } }          -- Blueprint: Cookie's Feast
ns.SOURCES[273101] = { spell = 1291341, drops = { { "Slavecrusher Grox", { 16842 }, "" } } } -- Blueprint: Expert Campfire
ns.SOURCES[273115] = { spell = 1263067, drops = { { "Quartermaster Zigris", { 1583 }, "59" } } } -- Blueprint: Iron Oven
