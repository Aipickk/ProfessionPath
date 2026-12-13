local _, PP = ...
local ns = PP.Profession("Fishing")
-- Copied without changes from FishingAssistant 1.5.2 (Items.lua): do not edit here.

-- Where to get each fishing item, from Wowhead's WoW Forever database
-- (29 November 2026). Same format as the other Aipickk profession addons
-- (see Sources.lua). Vendors: the ones in capital cities and Booty Bay
-- first, up to four per faction.
ns.SOURCES = ns.SOURCES or {}
local data = {
    [12225] = { quests = { { "The Family and the Fishing Pole", 1141, 148, 14, 1 } } },
    [6365] = { vendors = { { "Catherine Leland", { 1519 }, "A" }, { "Tansy Puddlefizz", { 1537 }, "A" }, { "Voloren", { 1657 }, "A" }, { "Shankys", { 1637 }, "H" }, { "Sewa Mistrunner", { 1638 }, "H" }, { "Lizbeth Cromwell", { 1497 }, "H" }, { "Old Man Heming", { 33 }, "AH" }, { "Vernon Hale", { 44 }, "A" }, { "Kilxx", { 17 }, "AH" }, { "Martine Tramblay", { 85 }, "H" }, { "Zizzek", { 17 }, "AH" }, { "Baelann Swiftcurrent", { 16593 }, "AH" } } },
    [285094] = { drops = { { "Lord Angler", { 15 }, "44" } } },
    [6367] = { objects = { { "Shellfish Trap", { 405 } } } },
    [19022] = { quests = { { "Snapjaws, Mon!", 7815, 47, 50, 2 } } },
    [19970] = { quests = { { "Master Angler", 8193, 33, 60, 3 } } },
    [6256] = { vendors = { { "Edna Mullby", { 1519 }, "A" }, { "Catherine Leland", { 1519 }, "A" }, { "Tansy Puddlefizz", { 1537 }, "A" }, { "Voloren", { 1657 }, "A" }, { "Shankys", { 1637 }, "H" }, { "Felika", { 1637 }, "H" }, { "Shimra", { 1637 }, "H" }, { "Sewa Mistrunner", { 1638 }, "H" }, { "Old Man Heming", { 33 }, "AH" }, { "Kilxx", { 17 }, "AH" }, { "Ranik", { 17 }, "AH" }, { "Zizzek", { 17 }, "AH" } } },
    [6529] = { vendors = { { "Edna Mullby", { 1519 }, "A" }, { "Catherine Leland", { 1519 }, "A" }, { "Tansy Puddlefizz", { 1537 }, "A" }, { "Voloren", { 1657 }, "A" }, { "Shankys", { 1637 }, "H" }, { "Felika", { 1637 }, "H" }, { "Shimra", { 1637 }, "H" }, { "Sewa Mistrunner", { 1638 }, "H" }, { "Old Man Heming", { 33 }, "AH" }, { "Kilxx", { 17 }, "AH" }, { "Ranik", { 17 }, "AH" }, { "Zizzek", { 17 }, "AH" } } },
    [6530] = { vendors = { { "Edna Mullby", { 1519 }, "A" }, { "Catherine Leland", { 1519 }, "A" }, { "Fillius Fizzlespinner", { 1537 }, "A" }, { "Tansy Puddlefizz", { 1537 }, "A" }, { "Shankys", { 1637 }, "H" }, { "Felika", { 1637 }, "H" }, { "Shimra", { 1637 }, "H" }, { "Sewa Mistrunner", { 1638 }, "H" }, { "Old Man Heming", { 33 }, "AH" }, { "Kilxx", { 17 }, "AH" }, { "Ranik", { 17 }, "AH" }, { "Zizzek", { 17 }, "AH" } } },
    [6811] = { quests = { { "Electropellers", 1580, 0, 12, 1 } }, note = "FROM_CAMP" },
    [291005] = { note = "FROM_CAMP" },
    [6532] = { vendors = { { "Edna Mullby", { 1519 }, "A" }, { "Catherine Leland", { 1519 }, "A" }, { "Fillius Fizzlespinner", { 1537 }, "A" }, { "Tansy Puddlefizz", { 1537 }, "A" }, { "Shankys", { 1637 }, "H" }, { "Felika", { 1637 }, "H" }, { "Shimra", { 1637 }, "H" }, { "Sewa Mistrunner", { 1638 }, "H" }, { "Old Man Heming", { 33 }, "AH" }, { "Kilxx", { 17 }, "AH" }, { "Zizzek", { 17 }, "AH" }, { "Qia", { 618 }, "AH" } } },
    [7307] = { drops = { { "Rotted One", { 10 }, "25-26" } } },
    [6533] = { vendors = { { "Catherine Leland", { 1519 }, "A" }, { "Tansy Puddlefizz", { 1537 }, "A" }, { "Voloren", { 1657 }, "A" }, { "Shankys", { 1637 }, "H" }, { "Sewa Mistrunner", { 1638 }, "H" }, { "Lizbeth Cromwell", { 1497 }, "H" }, { "Old Man Heming", { 33 }, "AH" }, { "Vernon Hale", { 44 }, "A" }, { "Kilxx", { 17 }, "AH" }, { "Martine Tramblay", { 85 }, "H" }, { "Zizzek", { 17 }, "AH" }, { "Baelann Swiftcurrent", { 16593 }, "AH" } } },
    [287031] = { drops = { { "Blackmaw Thrall", { 16, 16554 }, "55-57" }, { "Swarming Imp", { 16, 16554 }, "55-56" }, { "Legashi Slayer", { 16, 16554 }, "55-57" }, { "Legashi Subjugator", { 16554 }, "" } }, dropCount = 6 },
    [19972] = { quests = { { "Rare Fish - Keefer's Angelfish", 8221, 33, 60, 3 } } },
    [19969] = { quests = { { "Rare Fish - Brownell's Blue Striped Racer", 8225, 33, 60, 3 } } },
    [19971] = { quests = { { "Rare Fish - Dezian Queenfish", 8224, 33, 60, 3 } } },
    [16083] = { vendors = { { "Old Man Heming", { 33 }, "AH" } } },
    [273141] = { drops = { { "Gelihast", { 719 }, "26" } } },
    [273119] = { drops = { { "Jammal'an the Prophet", { 1477 }, "54" } } },
    -- 1.4.0 (Wowhead Forever, 3 December 2026)
    [11152] = { drops = { { "Torn Fin Tidehunter", { 267 }, "31-32" }, { "Torn Fin Oracle", { 267 }, "30-31" } }, dropCount = 5 },
    [286732] = { quests = { { "Bottles and Baubles", 99143, 12, 7, 1 } } },
    [279967] = { note = "FROM_TRAINER" },
    [8957] = { vendors = { { "Talaelar", { 1657 }, "A" }, { "Wigcik", { 33 }, "AH" }, { "Kilxx", { 17 }, "AH" }, { "Vernon Hale", { 44 }, "A" }, { "Wik'Tar", { 331 }, "H" }, { "Lard", { 47 }, "H" }, { "Himmik", { 618 }, "AH" } } },
    [4594] = { vendors = { { "Talaelar", { 1657 }, "A" }, { "Wigcik", { 33 }, "AH" }, { "Kilxx", { 17 }, "AH" }, { "Vernon Hale", { 44 }, "A" }, { "Wik'Tar", { 331 }, "H" }, { "Lard", { 47 }, "H" }, { "Himmik", { 618 }, "AH" } } },
    [4593] = { vendors = { { "Talaelar", { 1657 }, "A" }, { "Wigcik", { 33 }, "AH" }, { "Kilxx", { 17 }, "AH" }, { "Vernon Hale", { 44 }, "A" }, { "Wik'Tar", { 331 }, "H" }, { "Lard", { 47 }, "H" }, { "Himmik", { 618 }, "AH" } } },
    [6330] = { vendors = { { "Catherine Leland", { 1519 }, "A" }, { "Sewa Mistrunner", { 1638 }, "H" }, { "Ronald Burch", { 1497 }, "H" }, { "Kilxx", { 17 }, "AH" }, { "Lindea Rabonne", { 267 }, "A" }, { "Derak Nightfall", { 267 }, "H" }, { "Gritta Chumwater", { 16591 }, "AH" } } },
    [6369] = { vendors = { { "Tansy Puddlefizz", { 1537 }, "A" }, { "Shankys", { 1637 }, "H" }, { "Lizbeth Cromwell", { 1497 }, "H" }, { "Kelsey Yance", { 33 }, "AH" }, { "Stuart Fleming", { 11 }, "A" }, { "Heldan Galesong", { 148 }, "A" }, { "Wulan", { 405 }, "H" }, { "Wik'Tar", { 331 }, "H" } } },
    [5485] = { vendors = { { "Laird", { 148 }, "A" } } },
    [6329] = { vendors = { { "Khara Deepwater", { 38 }, "A" } } },
    [13941] = { vendors = { { "Kelsey Yance", { 33 }, "AH" } } },
}
for id, src in pairs(data) do
    ns.SOURCES[id] = src
end
