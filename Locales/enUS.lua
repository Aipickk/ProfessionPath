local _, ns = ...

-- English strings. They are also the fallback for every other language.
--
-- Texts that name one profession ("Recipe: Tailoring trainer", "Tailoring:
-- 245 / 300"...) come from the assistant of the profession being shown
-- (Data\<Profession>\enUS.lua and frFR.lua). ns.LDEF holds a neutral
-- version for a profession that lacks one.
local L, DEF = {}, {}
ns.L, ns.LDEF = L, DEF

setmetatable(L, { __index = function(_, key)
    local cur = ns.cur
    local text = cur and cur.L and cur.L[key]
    if text == nil then
        text = DEF[key]
    end
    return text or key
end })

-- Neutral versions of the profession texts
DEF["SKILL"] = "Skill: %d / %d"
DEF["NOT_LEARNED"] = "You have not learned this profession yet."
DEF["NOT_LEARNED_HINT"] = "Visit a trainer of this profession."
DEF["NOT_LEARNED_TRAINERS"] = "Trainers: %s."
DEF["DONE"] = "This profession is at 300. Well done!"
DEF["RANK_HINT"] = "Train %s at a trainer (level %d required)."
DEF["RANK_HINT_AT"] = "Train %s at %s (level %d required)."
DEF["SOURCE_KNOWN"] = "Recipe: already known"
DEF["SOURCE_KNOWN_START"] = "Known from the start"
DEF["SOURCE_TRAINER"] = "Recipe: trainer"
DEF["SOURCE_TRAINER_AT"] = "Recipe: trainer, for example %s"
DEF["SOURCE_RECIPE"] = "To get: %s"
DEF["SOURCE_SPECIAL"] = "Recipe: taught by %s"
DEF["SOURCE_DOCTOR"] = "Recipe: taught by %s"
DEF["SOURCE_UNKNOWN"] = "Wowhead does not say yet where this recipe comes from"
DEF["REP_F"] = "Friendly"
DEF["REP_H"] = "Honored"
DEF["REP_R"] = "Revered"
DEF["REP_E"] = "Exalted"
DEF["CRAFT_EXTRA"] = "Make %d more"

-- Window
L["TITLE"] = "Profession Path"
L["SUBTITLE"] = "Your 12 professions, WoW Forever"
L["TAB_STEPS"] = "Steps"
L["TAB_SHOP"] = "Shopping"
L["TAB_CHARS"] = "Alts"
L["TAB_SEARCH"] = "Search"
L["TAB_CAMP"] = "Camp"
L["LOADING"] = "Loading..."
L["OR"] = " or "
L["SKILL_SHORT"] = "Skill %d"
L["SKILL_ALL"] = "%d professions: %d / %d points"
L["NO_PROF_SHORT"] = "No profession learned yet"
L["RESET_DONE"] = "Window position reset."
L["WAIT_ASSISTANT"] = "The profession window shows a profession that has its own assistant: Profession Path opens again on another profession, or when you close the profession window."

-- Steps tab
L["OVERVIEW_NOTE"] = "Click a profession to see its current step."
L["BACK"] = "< All my professions"
L["PROF_DONE"] = "At 300: well done!"
L["OV_RANK"] = "Rank to train: %s"
L["OV_ASSISTANT"] = "Its assistant is installed too: it opens next to the profession window."
L["ASSISTANT_TOO"] = "%s is installed: next to the profession window, it shows this profession instead of Profession Path."
L["STEP_SHORT_CRAFT"] = "%s, about %d crafts left"
L["STEP_SHORT_GATHER"] = "Gather in %s"
L["NO_PROF"] = "This character has no profession yet."
L["NOT_LEARNED_LIST"] = "Not learned: %s."
L["CURRENT_STEP"] = "Current step: %d to %d"
L["NEXT_STEP"] = "Next: %d to %d, %s"
L["CRAFTS_LEFT"] = "About %d crafts left"
L["POINTS_LEFT"] = "%d points left in this step"
L["GATHER_IN"] = "Where: %s"
L["FISH_SAFE"] = "No fish gets away there from skill %d."
L["MATERIALS"] = "Materials for these crafts"
L["WHERE_TITLE"] = "Where to get it:"
L["MAT_WHERE"] = "- %s: %s"
L["ROUTE_CREDIT"] = "Routes and data: the Aipickk profession assistants (Wowhead WoW Forever)"
L["MATERIALS_COST"] = "Missing for this step at the Auction House: about %s"
L["COST_UNKNOWN"] = "(%d without a price)"

-- Where to get things
L["SOLD_BY"] = "Sold by %s"
L["DROPPED_BY"] = "Dropped by %s"
L["FROM_QUEST"] = "Quest reward: %s"
L["IN_OBJECT"] = "Found in %s"
L["DROPS_IN"] = "Drops in %s"
L["WORLD_DROP"] = "Rare drop from many monsters"
L["WORLD_DROP_EX"] = "Rare drop from many monsters, for example %s"
L["LEVEL_RANGE"] = "level %s"
L["AND_MORE"] = " and %d other monsters"
L["MATS"] = "Materials: %s"
L["MAT_COUNT"] = "%d %s"
L["SOLD_FOR_FAVOR"] = "Sold by %s for %d Merchant's Favor"
L["FAVOR_REP"] = ", %s required (%s)"
L["FAVOR_CAMP_A"] = "Azeroth Commerce Authority"
L["FAVOR_CAMP_H"] = "Durotar Supply and Logistics"
L["REP_NEEDED"] = " (%s: %s)"
L["SOURCE_SMELT"] = "Smelting (Mining)"
L["WHERE_GATHER"] = "%s: %s"
L["WHERE_GATHER_SKILL"] = "%s (skill %d): %s"
L["WHERE_GATHER_MOBS"] = "%s: %s"
L["WHERE_MADE"] = "Made with %s: %s"
L["WHERE_NONE"] = "The assistants don't say where to get it."
L["USED_BY"] = "Used in: %s"
L["YOU_HAVE"] = "You have %d"
L["ALTS_HAVE"] = "alts: %s"
L["COMPONENT"] = "Material"
L["CAMP_OBJECT"] = "Camp object"

-- Shopping tab
L["FILTER_ALL"] = "All my professions"
L["HIDE_DONE"] = "Hide ready"
L["SHOW_ALL"] = "Show all"
L["SHOP_SUMMARY_ALL"] = "Up to 300: %d of %d materials ready"
L["SHOPPING_NOTHING"] = "Nothing left to gather."
L["SHOP_NO_PROF"] = "No crafting profession learned."
L["SHOP_NO_PROF_HINT"] = "Learn a crafting profession (or Cooking, First Aid) to get its shopping list."
L["MERCHANT_SHORT"] = "merchant"
L["BANK_NOTE"] = "Open your bank once so it is counted (also for your alts)."
L["SHOP_COST"] = "Missing at the Auction House: about %s"
L["SHOP_COST_NO_PRICE"] = "No Auction House prices yet: search for the materials at the Auction House (or install Gold Rush)."
L["SHOP_COST_NONE"] = "Everything left to get is sold by merchants or already in your bags."

-- Alts tab
L["LEVEL_SHORT"] = "Level %d"
L["CHAR_PROF"] = "%s %d / %d"
L["CHAR_KNOWN"] = ", %d recipes known"
L["CHAR_KNOWN_UNKNOWN"] = ", open its window to count the recipes"
L["CHAR_NO_PROF"] = "No profession."
L["CD_TITLE"] = "Cooldowns:"
L["CD_READY"] = "ready"
L["CD_MIN"] = "%d min"
L["CD_HOURS"] = "%d h %02d"
L["CD_DAYS"] = "%d d %d h"
L["FORGET"] = "Forget"
L["FORGOTTEN"] = "%s removed from the list."
L["CHARS_NOTE"] = "Log in once on each character. Cooldowns show after the first use."

-- Search tab
L["SEARCH_HINT"] = "Recipe or material..."
L["SEARCH_START"] = "Type at least 2 letters: the 12 professions are searched at once."
L["SEARCH_COUNT"] = "%d results"
L["SEARCH_MORE"] = "%d results, the first %d shown"
L["SEARCH_NONE"] = "Nothing found. Some names may still be loading: try again in a moment."
L["SEARCH_NOTE"] = "Names in your game's language. Green: one of your characters knows it."
L["WHO_KNOWS"] = "Known by: %s"
L["WHO_CAN"] = "Can learn it: %s"

-- Prices
L["PRICE_LINE"] = "Auction House: %s each (%s)"
L["PRICE_FROM_SEARCH"] = "your last search"
L["PRICE_FROM_GOLDRUSH"] = "Gold Rush"
L["PRICE_FROM_AUCTIONATOR"] = "Auctionator"
L["PRICE_FROM_TSM"] = "TSM"
L["PRICE_OLD"] = "This price is a few days old: search the item again to update it."
L["PRICE_UNKNOWN"] = "Auction House price not known yet: search for it at the Auction House (or install Gold Rush)."
L["PRICE_MERCHANT"] = "Sold by a merchant: no need for the Auction House."
L["AGE_MIN"] = "%d min ago"
L["AGE_HOURS"] = "%d h ago"
L["AGE_DAYS"] = "%d days ago"
L["GOLD_ABBR"] = "g"
L["SILVER_ABBR"] = "s"
L["COPPER_ABBR"] = "c"

-- Settings, minimap button, commands
L["AUTO_OPEN"] = "Open next to the profession window (professions without their own assistant)"
L["SHOW_PRICES"] = "Show auction house prices of materials"
L["MINIMAP_LEFT"] = "Left click: open or close the window"
L["MINIMAP_RIGHT"] = "Right click: settings"
L["MINIMAP_DRAG"] = "Drag: move the button around the minimap"
L["MINIMAP_SHOW"] = "Show the minimap button"
L["SETTINGS_OPEN"] = "Open the window"
L["COMBAT_LOCKED"] = "Not possible during combat."
L["HELP"] = "Commands: /pp or /ppath (show or hide), /pp courses (shopping), /pp persos (alts), /pp recherche (search), /pp camp, /pp reset (reset the window position), /pp minimap (show or hide the minimap button)."
