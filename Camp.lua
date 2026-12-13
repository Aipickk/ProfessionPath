local _, ns = ...

----------------------------------------------------------------------
-- "Camp" tab, shared by the Aipickk profession addons.
--
-- Top: the camp objects of the profession (ns.CAMP, see CampData.lua),
-- whether you know each one, where its blueprint drops (monster, zone and
-- level) or which trainer teaches it, and its materials.
-- Bottom: every reputation the profession's recipes ask for, how far you
-- are, and how to gain it (Reputation.lua).
-- UI.lua calls ns.BuildCampPage(page, width) once and
-- ns.RefreshCampPage(skill) when the tab is shown.
----------------------------------------------------------------------

local EN = {
    TAB = "Camp",
    CAMP_HEADER = "Camp objects",
    REP_HEADER = "Reputations",
    KNOWN = "Known",
    TRAINER = "Taught by a trainer (or the quest \"Camping 101\").",
    BLUEPRINT = "Blueprint: %s",
    NO_SOURCE = "Blueprint: source not known yet.",
    MATS = "Materials: %s",
    FROM = "%s: %s",
    SKILL = "Skill %d",
    NO_REP = "No recipe of this profession asks for a reputation.",
    CREDIT = "Camp objects and reputations: Wowhead WoW Forever, 10 December 2026.",
}
local FR = {
    TAB = "Camp",
    CAMP_HEADER = "Objets de camp",
    REP_HEADER = "Réputations",
    KNOWN = "Connu",
    TRAINER = "Appris chez un maître (ou avec la quête « Camping 101 »).",
    BLUEPRINT = "Plan : %s",
    NO_SOURCE = "Plan : source pas encore connue.",
    MATS = "Composants : %s",
    FROM = "%s : %s",
    SKILL = "Comp. %d",
    NO_REP = "Aucune recette de ce métier ne demande de réputation.",
    CREDIT = "Objets de camp et réputations : Wowhead WoW Forever, 10 décembre 2026.",
}
local T = (GetLocale and GetLocale() == "frFR") and FR or EN
ns.CAMP_TEXT = T

local WHITE = "Interface\\Buttons\\WHITE8x8"
local QUESTION = "Interface\\Icons\\INV_Misc_QuestionMark"
local GAP = 4

local function Colors()
    local C = {
        card = { 0.085, 0.100, 0.115, 0.92 },
        cardBorder = { 0.24, 0.28, 0.32, 1 },
        gold = { 0.98, 0.90, 0.80 },
        text = { 0.94, 0.95, 0.96 },
        muted = { 0.62, 0.68, 0.72 },
        green = { 0.42, 0.86, 0.48 },
        skillBar = { 0.85, 0.24, 0.24 },
        banner = { 0.42, 0.10, 0.11, 0.95 },
    }
    for key, value in pairs(ns.THEME and ns.THEME.colors or {}) do
        C[key] = value
    end
    return C
end

local C
local ui = {}

local function Text(parent, font, color, wrapWidth)
    local t = parent:CreateFontString(nil, "OVERLAY", font)
    if ns.ThemeFont then
        ns.ThemeFont(t, font)
    end
    t:SetJustifyH("LEFT")
    t:SetTextColor(unpack(color or C.text))
    if wrapWidth then
        t:SetWidth(wrapWidth)
        t:SetWordWrap(true)
    else
        t:SetWordWrap(false)
    end
    return t
end

local function Knows(spell)
    if ns.KnowsRecipe then
        return ns.KnowsRecipe(spell)
    end
    if IsPlayerSpell and IsPlayerSpell(spell) then
        return true
    end
    return IsSpellKnown and IsSpellKnown(spell) or false
end

local function SideOK(side)
    if not side then
        return true
    end
    local faction = UnitFactionGroup and UnitFactionGroup("player")
    return not faction or (side == "A") == (faction == "Alliance")
end

----------------------------------------------------------------------
-- Rows
----------------------------------------------------------------------

local function ShowTip(self)
    if not self.tipID then
        return
    end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetItemByID(self.tipID)
    GameTooltip:Show()
end

local function CampRow(parent, width)
    local row = CreateFrame("Frame", nil, parent)
    row:SetWidth(width)
    row:EnableMouse(true)
    local hover = row:CreateTexture(nil, "BACKGROUND")
    hover:SetAllPoints()
    hover:SetColorTexture(1, 1, 1, 0.05)
    hover:Hide()

    local holder = CreateFrame("Frame", nil, row)
    holder:SetSize(26, 26)
    holder:SetPoint("TOPLEFT", 4, -4)
    local edge = holder:CreateTexture(nil, "BACKGROUND")
    edge:SetAllPoints()
    edge:SetColorTexture(unpack(C.cardBorder))
    row.icon = holder:CreateTexture(nil, "ARTWORK")
    row.icon:SetPoint("TOPLEFT", 1, -1)
    row.icon:SetPoint("BOTTOMRIGHT", -1, 1)
    row.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    row.skill = Text(row, "GameFontHighlightSmall")
    row.skill:SetPoint("TOPRIGHT", -6, -5)
    row.skill:SetJustifyH("RIGHT")
    row.name = Text(row, "GameFontHighlight")
    row.name:SetPoint("TOPLEFT", holder, "TOPRIGHT", 8, 1)
    row.name:SetPoint("RIGHT", row.skill, "LEFT", -8, 0)
    row.how = Text(row, "GameFontHighlightSmall", C.muted, width - 46)
    row.how:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -3)

    row:SetScript("OnEnter", function(self)
        hover:Show()
        ShowTip(self)
    end)
    row:SetScript("OnLeave", function()
        hover:Hide()
        GameTooltip:Hide()
    end)
    return row
end

local function RepRow(parent, width)
    local row = CreateFrame("Frame", nil, parent)
    row:SetWidth(width)
    row.standing = Text(row, "GameFontHighlightSmall")
    row.standing:SetPoint("TOPRIGHT", -6, -5)
    row.standing:SetJustifyH("RIGHT")
    row.name = Text(row, "GameFontHighlight", C.gold)
    row.name:SetPoint("TOPLEFT", 6, -4)
    row.name:SetPoint("RIGHT", row.standing, "LEFT", -8, 0)
    row.how = Text(row, "GameFontHighlightSmall", C.muted, width - 14)
    row.how:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -3)
    return row
end

-- A section title on its own frame, with a line under it.
local HEADER_HEIGHT = 20

local function Header(parent, width)
    local holder = CreateFrame("Frame", nil, parent)
    holder:SetSize(width - 12, HEADER_HEIGHT)
    holder.text = Text(holder, "GameFontNormal", C.gold)
    holder.text:SetPoint("TOPLEFT", 0, 0)
    holder.text:SetPoint("RIGHT", 0, 0)
    local line = holder:CreateTexture(nil, "ARTWORK")
    line:SetHeight(1)
    line:SetColorTexture(unpack(C.cardBorder))
    line:SetPoint("BOTTOMLEFT", 0, 2)
    line:SetPoint("BOTTOMRIGHT", 0, 2)
    return holder
end

----------------------------------------------------------------------
-- Text of a camp object
----------------------------------------------------------------------

local function MatsText(item)
    local parts = {}
    for _, m in ipairs(item.mats or {}) do
        local name = ns.GetItemName and ns.GetItemName(m[1])
        parts[#parts + 1] = string.format("%d x %s", m[2], name or (ns.L and ns.L["LOADING"]) or "...")
    end
    if #parts == 0 then
        return nil
    end
    return string.format(T.MATS, table.concat(parts, ", "))
end

-- Where the special camp materials drop: { itemID, monster, { zone }, level }.
local function ReagentLines(item)
    local lines = {}
    for _, r in ipairs(item.reagents or {}) do
        local name = ns.GetItemName and ns.GetItemName(r[1]) or "..."
        local where = ns.DropText and ns.DropText({ drops = { { r[2], r[3], r[4] or "" } } }, 1, true) or r[2]
        lines[#lines + 1] = string.format(T.FROM, name, where)
    end
    return lines
end

local function HowText(item, known)
    local lines = {}
    if known then
        lines[#lines + 1] = "|cff" .. string.format("%02x%02x%02x", C.green[1] * 255, C.green[2] * 255, C.green[3] * 255)
            .. T.KNOWN .. "|r"
    elseif item.source == "trainer" then
        lines[#lines + 1] = T.TRAINER
    else
        local src = ns.RecipeSourceText and ns.RecipeSourceText(item.item, 2)
        lines[#lines + 1] = src and string.format(T.BLUEPRINT, src) or T.NO_SOURCE
    end
    local mats = MatsText(item)
    if mats then
        lines[#lines + 1] = mats
    end
    if not known then
        for _, l in ipairs(ReagentLines(item)) do
            lines[#lines + 1] = l
        end
    end
    return table.concat(lines, "\n")
end

----------------------------------------------------------------------
-- Page
----------------------------------------------------------------------

local function UpdateThumb()
    local scroll, child = ui.scroll, ui.child
    local visible, total = scroll:GetHeight(), child:GetHeight()
    if total <= visible then
        ui.thumb:Hide()
        return
    end
    local h = math.max(24, visible * visible / total)
    local offset = (visible - h) * (scroll:GetVerticalScroll() / (total - visible))
    ui.thumb:SetHeight(h)
    ui.thumb:ClearAllPoints()
    ui.thumb:SetPoint("TOPRIGHT", scroll, "TOPRIGHT", 6, -offset)
    ui.thumb:Show()
end

local function ScrollBy(delta)
    local maxScroll = math.max(0, ui.child:GetHeight() - ui.scroll:GetHeight())
    local value = ui.scroll:GetVerticalScroll() - delta * 60
    ui.scroll:SetVerticalScroll(math.max(0, math.min(value, maxScroll)))
    UpdateThumb()
end

function ns.BuildCampPage(page, width)
    C = Colors()
    ui.width = width

    local list = CreateFrame("Frame", nil, page, "BackdropTemplate")
    list:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    list:SetBackdropColor(unpack(C.card))
    list:SetBackdropBorderColor(unpack(C.cardBorder))
    list:SetPoint("TOPLEFT", 0, 0)
    list:SetPoint("BOTTOMRIGHT", 0, 22)

    local scroll = CreateFrame("ScrollFrame", nil, list)
    scroll:SetPoint("TOPLEFT", 4, -4)
    scroll:SetPoint("BOTTOMRIGHT", -10, 4)
    scroll:EnableMouseWheel(true)
    scroll:SetScript("OnMouseWheel", function(_, delta)
        ScrollBy(delta)
    end)
    ui.scroll = scroll

    local child = CreateFrame("Frame", nil, scroll)
    child:SetSize(width - 18, 1)
    scroll:SetScrollChild(child)
    ui.child = child

    ui.thumb = list:CreateTexture(nil, "OVERLAY")
    ui.thumb:SetWidth(3)
    ui.thumb:SetColorTexture(unpack(C.skillBar))

    ui.campHeader = Header(child, width - 18)
    ui.repHeader = Header(child, width - 18)
    ui.noRep = Text(child, "GameFontHighlightSmall", C.muted, width - 40)
    ui.noRep:SetText(T.NO_REP)
    ui.campRows, ui.repRows = {}, {}

    local note = Text(page, "GameFontDisableSmall", C.muted, width)
    note:SetPoint("BOTTOMLEFT", 2, 2)
    note:SetText(T.CREDIT)
end

function ns.RefreshCampPage(skill)
    if not ui.child then
        return
    end
    local rowWidth = ui.width - 18
    local y = 4

    ui.campHeader:ClearAllPoints()
    ui.campHeader:SetPoint("TOPLEFT", 6, -y)
    ui.campHeader.text:SetText(T.CAMP_HEADER)
    y = y + HEADER_HEIGHT + 6

    local shown = 0
    for _, item in ipairs(ns.CAMP or {}) do
        if SideOK(item.side) then
            shown = shown + 1
            local row = ui.campRows[shown]
            if not row then
                row = CampRow(ui.child, rowWidth)
                ui.campRows[shown] = row
            end
            local known = Knows(item.spell)
            row.icon:SetTexture((ns.GetItemIcon and ns.GetItemIcon(item.product)) or QUESTION)
            row.name:SetText((ns.GetItemName and ns.GetItemName(item.product))
                or (ns.GetSpellName and ns.GetSpellName(item.spell)) or (ns.L and ns.L["LOADING"]) or "...")
            row.name:SetTextColor(unpack(known and C.green or C.text))
            row.skill:SetText(string.format(T.SKILL, item.skill))
            row.skill:SetTextColor(unpack(known and C.green or ((skill and skill >= item.skill) and C.gold or C.muted)))
            row.how:SetText(HowText(item, known))
            row.tipID = item.product
            local height = math.max(34, 8 + 14 + 3 + row.how:GetStringHeight() + 6)
            row:SetHeight(height)
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", 0, -y)
            row:Show()
            y = y + height + GAP
        end
    end
    for i = shown + 1, #ui.campRows do
        ui.campRows[i]:Hide()
    end

    y = y + 8
    ui.repHeader:ClearAllPoints()
    ui.repHeader:SetPoint("TOPLEFT", 6, -y)
    ui.repHeader.text:SetText(T.REP_HEADER)
    y = y + HEADER_HEIGHT + 6

    local needs = ns.RepNeeds and ns.RepNeeds() or {}
    for i, entry in ipairs(needs) do
        local row = ui.repRows[i]
        if not row then
            row = RepRow(ui.child, rowWidth)
            ui.repRows[i] = row
        end
        row.name:SetText(ns.RepName(entry.faction))
        row.standing:SetText(ns.RepStandingText(entry.faction))
        local done = (ns.RepMissing(entry.faction, entry.letter) or 0) == 0
        row.standing:SetTextColor(unpack(done and C.green or C.text))
        local lines = { ns.RepNeedText(entry) }
        if not done then
            for _, l in ipairs(ns.RepHowLines(entry.faction)) do
                lines[#lines + 1] = "- " .. l
            end
        end
        row.how:SetText(table.concat(lines, "\n"))
        local height = 8 + 14 + 3 + row.how:GetStringHeight() + 8
        row:SetHeight(height)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 0, -y)
        row:Show()
        y = y + height + GAP
    end
    for i = #needs + 1, #ui.repRows do
        ui.repRows[i]:Hide()
    end
    if #needs == 0 then
        ui.noRep:ClearAllPoints()
        ui.noRep:SetPoint("TOPLEFT", 8, -y)
        ui.noRep:Show()
        y = y + ui.noRep:GetStringHeight() + 8
    else
        ui.noRep:Hide()
    end

    ui.child:SetHeight(math.max(1, y))
    ScrollBy(0)
end
