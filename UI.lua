local addonName, ns = ...
local L = ns.L

----------------------------------------------------------------------
-- Look and layout: the common layout of the Aipickk profession
-- assistants (header with logo, skill bar, rank banner, flat tabs, cards
-- and material rows), wider for five tabs.
----------------------------------------------------------------------

local WIDTH, HEIGHT = 420, 640
local PAD = 14
local INNER = WIDTH - PAD * 2
local ROW_HEIGHT = 34
local SHOP_ROW = 46
local WHITE = "Interface\\Buttons\\WHITE8X8"
local LOGO = "Interface\\AddOns\\" .. addonName .. "\\Media\\Logo"
local QUESTION = "Interface\\Icons\\INV_Misc_QuestionMark"

ns.OPTIONS = { logo = LOGO, angle = 215, checks = {
    { "AUTO_OPEN", function() return ns.db.autoOpen end, function(v) ns.db.autoOpen = v end },
    { "SHOW_PRICES", function() return ns.db.showPrices ~= false end,
        function(v) ns.db.showPrices = v; ns.QueueRefresh() end },
} }

local C = {
    bg         = { 0.04, 0.10, 0.11, 0.97 },
    border     = { 0.80, 0.66, 0.38, 1 },
    header     = { 0.03, 0.08, 0.09, 1 },
    card       = { 0.05, 0.12, 0.13, 0.92 },
    cardBorder = { 0.20, 0.33, 0.33, 1 },
    banner     = { 0.10, 0.30, 0.28, 0.95 },
    gold       = { 0.94, 0.84, 0.61 },
    text       = { 0.93, 0.96, 0.95 },
    muted      = { 0.64, 0.73, 0.72 },
    green      = { 0.55, 0.89, 0.53 },
    red        = { 1.00, 0.57, 0.49 },
    barBg      = { 0, 0, 0, 0.5 },
    skillBar   = { 0.33, 0.78, 0.70 },
    tabOn      = { 0.11, 0.29, 0.29, 1 },
    tabOff     = { 0, 0, 0, 0.3 },
}
for key, value in pairs(ns.THEME.colors) do
    C[key] = value
end

local frame
local ui = {}
local TABS = { "steps", "shop", "chars", "search", "camp" }

----------------------------------------------------------------------
-- Building blocks (same as the assistants)
----------------------------------------------------------------------

local function Paint(f, bg, border)
    f:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    f:SetBackdropColor(unpack(bg))
    f:SetBackdropBorderColor(unpack(border or bg))
end

local function Box(parent, bg, border)
    local f = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    Paint(f, bg, border)
    return f
end

local function Text(parent, font, color, wrapWidth)
    local t = parent:CreateFontString(nil, "OVERLAY", font)
    ns.ThemeFont(t, font)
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

local function Bar(parent, height, color)
    local bar = CreateFrame("StatusBar", nil, parent)
    bar:SetHeight(height)
    bar:SetStatusBarTexture(WHITE)
    bar:SetStatusBarColor(unpack(color))
    bar:SetMinMaxValues(0, 1)
    local bg = bar:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(unpack(C.barBg))
    return bar
end

local function Icon(parent, size)
    local holder = CreateFrame("Frame", nil, parent)
    holder:SetSize(size, size)
    local edge = holder:CreateTexture(nil, "BACKGROUND")
    edge:SetAllPoints()
    edge:SetColorTexture(unpack(C.cardBorder))
    local tex = holder:CreateTexture(nil, "ARTWORK")
    tex:SetPoint("TOPLEFT", 1, -1)
    tex:SetPoint("BOTTOMRIGHT", -1, 1)
    tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    holder.texture = tex
    return holder
end

local function ShowTooltip(owner)
    if not owner.tipID then
        return
    end
    GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
    if owner.tipKind == "item" then
        GameTooltip:SetItemByID(owner.tipID)
        if owner.isMaterial then
            local where = ns.ItemWhereLines(owner.tipID, 3)
            if #where > 0 then
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine(L["WHERE_TITLE"], C.gold[1], C.gold[2], C.gold[3])
                for _, line in ipairs(where) do
                    GameTooltip:AddLine(line, 0.85, 0.9, 0.9, true)
                end
            end
            if ns.PriceTooltip then
                ns.PriceTooltip(GameTooltip, owner.tipID)
            end
        end
    else
        GameTooltip:SetSpellByID(owner.tipID)
    end
    GameTooltip:Show()
end

local function HideTooltip()
    GameTooltip:Hide()
end

local function Hover(row)
    local hover = row:CreateTexture(nil, "BACKGROUND")
    hover:SetAllPoints()
    hover:SetColorTexture(1, 1, 1, 0.05)
    hover:Hide()
    row:SetScript("OnEnter", function(self)
        hover:Show()
        ShowTooltip(self)
    end)
    row:SetScript("OnLeave", function()
        hover:Hide()
        HideTooltip()
    end)
end

-- Material row: icon, name, have / need, and a thin progress bar.
local function MaterialRow(parent, width)
    local row = CreateFrame("Frame", nil, parent)
    row:SetSize(width, ROW_HEIGHT)
    row:EnableMouse(true)
    Hover(row)
    row.icon = Icon(row, 26)
    row.icon:SetPoint("LEFT", 4, 0)
    row.count = Text(row, "GameFontHighlight")
    row.count:SetPoint("TOPRIGHT", -6, -5)
    row.count:SetJustifyH("RIGHT")
    row.name = Text(row, "GameFontHighlight")
    row.name:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 8, 1)
    row.name:SetPoint("RIGHT", row.count, "LEFT", -8, 0)
    row.bar = Bar(row, 4, C.green)
    row.bar:SetPoint("BOTTOMLEFT", row.icon, "BOTTOMRIGHT", 8, 1)
    row.bar:SetPoint("RIGHT", row, "RIGHT", -6, 0)
    return row
end

local function FillMaterialRow(row, itemID, need, kind)
    local have = ns.GetItemCount(itemID)
    row.icon.texture:SetTexture(ns.GetItemIcon(itemID) or QUESTION)
    row.name:SetText(ns.GetItemName(itemID) or L["LOADING"])
    row.tipKind, row.tipID, row.isMaterial = "item", itemID, true
    row:Show()
    if kind == "craft" then
        row.count:SetText(string.format(L["CRAFT_EXTRA"], need))
        row.count:SetTextColor(unpack(C.gold))
        row.bar:SetStatusBarColor(unpack(C.skillBar))
        row.bar:SetValue(0)
        return false
    end
    row.count:SetText(string.format("%d / %d", have, need))
    local done = have >= need
    row.count:SetTextColor(unpack(done and C.green or C.red))
    row.bar:SetStatusBarColor(unpack(done and C.green or C.skillBar))
    row.bar:SetValue(need > 0 and math.min(have / need, 1) or 1)
    return done
end

local function FlatButton(parent, width, height, label)
    local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
    b:SetSize(width, height)
    Paint(b, C.tabOff, C.cardBorder)
    b.label = Text(b, "GameFontNormal", C.gold)
    b.label:SetPoint("CENTER")
    b.label:SetText(label)
    b:SetScript("OnEnter", function(self) self:SetBackdropColor(unpack(C.tabOn)) end)
    b:SetScript("OnLeave", function(self)
        if not self.selected then
            self:SetBackdropColor(unpack(C.tabOff))
        end
    end)
    return b
end

-- Card list in a scroll frame with a thin thumb (shopping, recipes...).
local function ScrollList(page, top, bottom)
    local box = Box(page, C.card, C.cardBorder)
    box:SetPoint("TOPLEFT", 0, -(top or 0))
    box:SetPoint("BOTTOMRIGHT", 0, bottom or 0)
    local scroll = CreateFrame("ScrollFrame", nil, box)
    scroll:SetPoint("TOPLEFT", 4, -4)
    scroll:SetPoint("BOTTOMRIGHT", -10, 4)
    scroll:EnableMouseWheel(true)
    local child = CreateFrame("Frame", nil, scroll)
    child:SetSize(INNER - 18, 1)
    scroll:SetScrollChild(child)
    local thumb = box:CreateTexture(nil, "OVERLAY")
    thumb:SetWidth(3)
    thumb:SetColorTexture(unpack(C.skillBar))
    local list = { box = box, scroll = scroll, child = child, thumb = thumb, rows = {} }
    function list.Update()
        local visible = scroll:GetHeight()
        local total = child:GetHeight()
        if total <= visible or visible <= 0 then
            thumb:Hide()
            return
        end
        local thumbHeight = math.max(24, visible * visible / total)
        local offset = (visible - thumbHeight) * (scroll:GetVerticalScroll() / (total - visible))
        thumb:SetHeight(thumbHeight)
        thumb:ClearAllPoints()
        thumb:SetPoint("TOPRIGHT", scroll, "TOPRIGHT", 6, -offset)
        thumb:Show()
    end
    function list.ScrollBy(delta)
        local maxScroll = math.max(0, child:GetHeight() - scroll:GetHeight())
        local value = scroll:GetVerticalScroll() - delta * ROW_HEIGHT * 2
        scroll:SetVerticalScroll(math.max(0, math.min(value, maxScroll)))
        list.Update()
    end
    function list.Top()
        scroll:SetVerticalScroll(0)
        list.Update()
    end
    scroll:SetScript("OnMouseWheel", function(_, delta)
        list.ScrollBy(delta)
    end)
    list.empty = Text(child, "GameFontHighlight", C.muted, INNER - 40)
    list.empty:SetPoint("TOPLEFT", 8, -10)
    return list
end

-- Row of variable height: icon, name, right label, text under the name.
local function CardRow(parent, width)
    local row = CreateFrame("Frame", nil, parent)
    row:SetWidth(width)
    row:EnableMouse(true)
    Hover(row)
    row.icon = Icon(row, 26)
    row.icon:SetPoint("TOPLEFT", 4, -4)
    row.right = Text(row, "GameFontHighlightSmall")
    row.right:SetPoint("TOPRIGHT", -6, -5)
    row.right:SetJustifyH("RIGHT")
    row.name = Text(row, "GameFontHighlight")
    row.name:SetPoint("TOPLEFT", row.icon, "TOPRIGHT", 8, 1)
    row.name:SetPoint("RIGHT", row.right, "LEFT", -8, 0)
    row.body = Text(row, "GameFontHighlightSmall", C.muted, width - 46)
    row.body:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -3)
    return row
end

local function LayoutCardRow(row, y, extra)
    local height = math.max(ROW_HEIGHT, 8 + 14 + 3 + row.body:GetStringHeight() + 6 + (extra or 0))
    row:SetHeight(height)
    row:ClearAllPoints()
    row:SetPoint("TOPLEFT", 0, -y)
    row:Show()
    return y + height + 4
end

local function Hex(color)
    return string.format("ff%02x%02x%02x", color[1] * 255, color[2] * 255, color[3] * 255)
end

local function Paint2(text, color)
    return "|c" .. Hex(color) .. text .. "|r"
end

----------------------------------------------------------------------
-- Window shell: header, skill bar, rank banner, tabs
----------------------------------------------------------------------

local function SavePosition()
    local left, top = frame:GetLeft(), frame:GetTop()
    if left and top then
        ns.db.position = { "TOPLEFT", "BOTTOMLEFT", left, top }
    else
        local point, _, relativePoint, x, y = frame:GetPoint()
        ns.db.position = { point, relativePoint, x, y }
    end
end

local function RestorePosition()
    frame:ClearAllPoints()
    local pos = ns.db.position
    if pos then
        frame:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
    else
        frame:SetPoint("CENTER", UIParent, "CENTER", 300, 0)
    end
end

function ns.ResetPosition()
    ns.db.position = nil
    if frame then
        RestorePosition()
    end
end

local function BuildShell()
    frame = CreateFrame("Frame", "ProfessionPathFrame", UIParent, "BackdropTemplate")
    frame:SetSize(WIDTH, HEIGHT)
    frame:SetFrameStrata("HIGH")
    frame:SetClampedToScreen(true)
    Paint(frame, C.bg, C.border)
    ns.ThemeDecorate(frame)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        SavePosition()
    end)
    frame:Hide()

    local header = Box(frame, C.header, C.header)
    header:SetPoint("TOPLEFT", 1, -1)
    header:SetPoint("TOPRIGHT", -1, -1)
    header:SetHeight(58)
    local line = header:CreateTexture(nil, "ARTWORK")
    line:SetPoint("BOTTOMLEFT")
    line:SetPoint("BOTTOMRIGHT")
    line:SetHeight(1)
    line:SetColorTexture(unpack(C.border))

    local logo = header:CreateTexture(nil, "ARTWORK")
    logo:SetSize(42, 42)
    logo:SetPoint("LEFT", 10, 0)
    logo:SetTexture(LOGO)

    ui.title = Text(header, "GameFontNormalLarge", C.gold)
    ui.title:SetPoint("TOPLEFT", logo, "TOPRIGHT", 10, -4)
    ui.title:SetText(L["TITLE"])
    ui.subtitle = Text(header, "GameFontHighlightSmall", C.muted)
    ui.subtitle:SetPoint("TOPLEFT", ui.title, "BOTTOMLEFT", 0, -4)
    ui.subtitle:SetText(L["SUBTITLE"])

    local close = CreateFrame("Button", nil, header, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", 2, 2)
    close:SetScript("OnClick", function()
        ns.HideWindow()
    end)

    ui.skillBar = Bar(frame, 18, C.skillBar)
    ui.skillBar:SetPoint("TOPLEFT", header, "BOTTOMLEFT", PAD - 1, -12)
    ui.skillBar:SetWidth(INNER)
    ui.skillText = Text(ui.skillBar, "GameFontHighlightSmall", C.text)
    ui.skillText:SetPoint("CENTER")
    ui.skillText:SetShadowColor(0, 0, 0, 1)
    ui.skillText:SetShadowOffset(1, -1)

    ui.banner = Box(frame, C.banner, C.skillBar)
    ui.banner:SetWidth(INNER)
    ui.bannerText = Text(ui.banner, "GameFontNormal", C.gold, INNER - 16)
    ui.bannerText:SetPoint("TOPLEFT", 8, -7)

    ui.tabs = {}
    local labels = { steps = L["TAB_STEPS"], shop = L["TAB_SHOP"], chars = L["TAB_CHARS"],
        search = L["TAB_SEARCH"], camp = L["TAB_CAMP"] }
    local tabWidth = (INNER - 5 * (#TABS - 1)) / #TABS
    for i, key in ipairs(TABS) do
        local tab = FlatButton(frame, tabWidth, 26, labels[key])
        tab.key = key
        tab.underline = tab:CreateTexture(nil, "OVERLAY")
        tab.underline:SetPoint("BOTTOMLEFT", 1, 1)
        tab.underline:SetPoint("BOTTOMRIGHT", -1, 1)
        tab.underline:SetHeight(2)
        tab.underline:SetColorTexture(unpack(C.gold))
        tab:SetScript("OnClick", function(self)
            ns.SelectTab(self.key)
        end)
        ui.tabs[key] = tab
        if i > 1 then
            tab:SetPoint("LEFT", ui.tabs[TABS[i - 1]], "RIGHT", 5, 0)
        end
    end

    ui.pages = {}
    for _, key in ipairs(TABS) do
        local page = CreateFrame("Frame", nil, frame)
        page:SetPoint("TOPLEFT", ui.tabs.steps, "BOTTOMLEFT", 0, -10)
        page:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -PAD, PAD)
        ui.pages[key] = page
    end
end

local function PlaceTabs(showBanner)
    ui.tabs.steps:ClearAllPoints()
    if showBanner then
        ui.banner:ClearAllPoints()
        ui.banner:SetPoint("TOPLEFT", ui.skillBar, "BOTTOMLEFT", 0, -10)
        ui.banner:SetHeight(ui.bannerText:GetStringHeight() + 14)
        ui.banner:Show()
        ui.tabs.steps:SetPoint("TOPLEFT", ui.banner, "BOTTOMLEFT", 0, -10)
    else
        ui.banner:Hide()
        ui.tabs.steps:SetPoint("TOPLEFT", ui.skillBar, "BOTTOMLEFT", 0, -12)
    end
end

-- Selected profession of the Steps tab (nil in the overview).
local function Selected()
    if not ns.db.detail then
        return nil
    end
    return ns.db.sel and ns.PROF_BY_KEY[ns.db.sel] or nil
end

----------------------------------------------------------------------
-- Steps tab: overview of every profession, and one profession's step
----------------------------------------------------------------------

local function BuildStepsPage()
    local page = ui.pages.steps

    -- Overview
    ui.overview = CreateFrame("Frame", nil, page)
    ui.overview:SetAllPoints()
    ui.ovList = ScrollList(ui.overview, 0, 22)
    ui.ovNote = Text(ui.overview, "GameFontDisableSmall", C.muted, INNER)
    ui.ovNote:SetPoint("BOTTOMLEFT", 2, 2)
    ui.ovNote:SetText(L["OVERVIEW_NOTE"])

    -- One profession
    local detail = CreateFrame("Frame", nil, page)
    detail:SetAllPoints()
    ui.detail = detail

    ui.back = FlatButton(detail, 150, 22, L["BACK"])
    ui.back:SetPoint("TOPLEFT", 0, 0)
    ui.back:SetScript("OnClick", function()
        ns.db.detail = false
        ns.Refresh()
    end)
    ui.detailName = Text(detail, "GameFontNormal", C.gold)
    ui.detailName:SetPoint("LEFT", ui.back, "RIGHT", 10, 0)
    ui.detailName:SetPoint("RIGHT", detail, "RIGHT", -2, 0)
    ui.detailName:SetJustifyH("RIGHT")

    ui.message = Text(detail, "GameFontHighlight", C.text, INNER)
    ui.message:SetPoint("TOPLEFT", 4, -34)

    local card = Box(detail, C.card, C.cardBorder)
    card:SetPoint("TOPLEFT", 0, -30)
    card:SetWidth(INNER)
    ui.stepCard = card
    ui.stepLabel = Text(card, "GameFontNormalSmall", C.gold)
    ui.stepLabel:SetPoint("TOPLEFT", 10, -9)

    local recipe = CreateFrame("Frame", nil, card)
    recipe:SetPoint("TOPLEFT", 10, -26)
    recipe:SetSize(INNER - 20, 40)
    recipe:EnableMouse(true)
    recipe:SetScript("OnEnter", ShowTooltip)
    recipe:SetScript("OnLeave", HideTooltip)
    ui.recipe = recipe
    ui.recipeIcon = Icon(recipe, 40)
    ui.recipeIcon:SetPoint("LEFT")
    ui.recipeName = Text(recipe, "GameFontHighlightLarge", C.text)
    ui.recipeName:SetPoint("TOPLEFT", ui.recipeIcon, "TOPRIGHT", 10, -2)
    ui.recipeName:SetPoint("RIGHT", recipe, "RIGHT")
    ui.craftsLeft = Text(recipe, "GameFontHighlightSmall", C.muted)
    ui.craftsLeft:SetPoint("BOTTOMLEFT", ui.recipeIcon, "BOTTOMRIGHT", 10, 2)

    ui.stepBar = Bar(card, 6, C.skillBar)
    ui.stepBar:SetPoint("TOPLEFT", recipe, "BOTTOMLEFT", 0, -10)
    ui.stepBar:SetWidth(INNER - 20)
    ui.source = Text(card, "GameFontHighlightSmall", C.muted, INNER - 20)
    ui.source:SetPoint("TOPLEFT", ui.stepBar, "BOTTOMLEFT", 0, -8)

    local mats = Box(detail, C.card, C.cardBorder)
    mats:SetPoint("TOPLEFT", card, "BOTTOMLEFT", 0, -10)
    mats:SetWidth(INNER)
    ui.matsCard = mats
    ui.matsLabel = Text(mats, "GameFontNormalSmall", C.gold)
    ui.matsLabel:SetPoint("TOPLEFT", 10, -9)
    ui.matsLabel:SetText(L["MATERIALS"])
    ui.matRows = {}
    for i = 1, 6 do
        local row = MaterialRow(mats, INNER - 12)
        row:SetPoint("TOPLEFT", 6, -26 - (i - 1) * ROW_HEIGHT)
        ui.matRows[i] = row
    end
    ui.whereNote = Text(mats, "GameFontHighlightSmall", C.text, INNER - 20)
    ui.matsCost = Text(mats, "GameFontHighlightSmall", C.gold, INNER - 20)

    ui.nextStep = Text(detail, "GameFontHighlightSmall", C.muted, INNER)
    ui.nextStep:SetPoint("TOPLEFT", mats, "BOTTOMLEFT", 2, -10)
    ui.assistantNote = Text(detail, "GameFontHighlightSmall", C.muted, INNER)
    ui.credit = Text(detail, "GameFontDisableSmall", C.muted, INNER)
    ui.credit:SetPoint("BOTTOMLEFT", 2, 0)
    ui.credit:SetText(L["ROUTE_CREDIT"])
end

local function ShowOnlyMessage(text)
    ui.stepCard:Hide()
    ui.matsCard:Hide()
    ui.nextStep:Hide()
    ui.message:SetText(text)
    ui.message:Show()
end

-- Overview card of one profession.
local function OverviewRow(parent, width)
    local row = CardRow(parent, width)
    -- Bar right under the name, text under the bar (they overlapped in
    -- the first test in game).
    row.bar = Bar(row, 4, C.skillBar)
    row.bar:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -5)
    row.bar:SetWidth(width - 46)
    row.body:ClearAllPoints()
    row.body:SetPoint("TOPLEFT", row.bar, "BOTTOMLEFT", 0, -6)
    row:SetScript("OnMouseUp", function(self)
        if self.key then
            ns.db.sel = self.key
            ns.db.detail = true
            ns.Refresh()
        end
    end)
    row.tipKind = "spell"
    return row
end

local function RefreshOverview()
    local list = ui.ovList
    local mine = ns.MyProfessions()
    local y = 0
    for i, p in ipairs(mine) do
        local row = list.rows[i]
        if not row then
            row = OverviewRow(list.child, INNER - 18)
            list.rows[i] = row
        end
        ns.UseProfession(p)
        local skill, maxSkill = ns.SkillOf(p)
        row.key = p.key
        row.tipID = p.PROFESSION_SPELL
        row.icon.texture:SetTexture(ns.ProfIcon(p) or QUESTION)
        row.name:SetText(ns.ProfName(p))
        row.right:SetText(string.format("%d / %d", skill, maxSkill))
        row.right:SetTextColor(unpack(skill >= ns.MAX_SKILL and C.green or C.gold))
        row.bar:SetMinMaxValues(0, ns.MAX_SKILL)
        row.bar:SetValue(skill)
        local lines = {}
        local index = ns.FindStepIndex(skill)
        if index then
            lines[1] = ns.StepShort(ns.STEPS[index], skill)
        else
            lines[1] = Paint2(L["PROF_DONE"], C.green)
        end
        local rank = ns.NextRankHint(skill, maxSkill)
        if rank then
            lines[#lines + 1] = Paint2(string.format(L["OV_RANK"], L[rank.key]), C.gold)
        end
        if ns.AssistantLoaded(p) then
            lines[#lines + 1] = L["OV_ASSISTANT"]
        end
        row.body:SetText(table.concat(lines, "\n"))
        y = LayoutCardRow(row, y, 12)
    end
    for i = #mine + 1, #list.rows do
        list.rows[i]:Hide()
    end
    -- Professions not learned yet, as a reminder.
    local others = {}
    for _, p in ipairs(ns.PROFS) do
        if not ns.SkillOf(p) then
            others[#others + 1] = ns.ProfName(p)
        end
    end
    local text = #mine == 0 and L["NO_PROF"] or ""
    if #others > 0 then
        text = text .. (text ~= "" and "\n\n" or "") .. string.format(L["NOT_LEARNED_LIST"], table.concat(others, ", "))
    end
    list.empty:ClearAllPoints()
    list.empty:SetPoint("TOPLEFT", 8, -(y + 6))
    list.empty:SetText(text)
    list.empty:Show()
    y = y + list.empty:GetStringHeight() + 16
    list.child:SetHeight(math.max(1, y))
    list.ScrollBy(0)
    ns.UseProfession(nil)
    return mine
end

local function RefreshDetail(p)
    ns.UseProfession(p)
    ui.detailName:SetText(ns.ProfName(p))
    local skill, maxSkill = ns.SkillOf(p)
    if ns.AssistantLoaded(p) then
        ui.assistantNote:SetText(string.format(L["ASSISTANT_TOO"], p.L["TITLE"] or p.key))
    else
        ui.assistantNote:SetText("")
    end
    if not skill then
        local trainers = ns.TrainerText(3, 75)
        local hint = trainers ~= "" and string.format(L["NOT_LEARNED_TRAINERS"], trainers) or L["NOT_LEARNED_HINT"]
        ShowOnlyMessage(L["NOT_LEARNED"] .. "\n\n" .. hint)
        return
    end
    local index = ns.FindStepIndex(skill)
    if not index then
        ShowOnlyMessage(L["DONE"])
        return
    end
    ui.message:Hide()
    local step = ns.STEPS[index]
    ui.stepLabel:SetText(string.format(L["CURRENT_STEP"], step.min, step.max))
    local item = ns.StepItem(step)
    ui.recipeIcon.texture:SetTexture((item and ns.GetItemIcon(item)) or ns.GetSpellIcon(step.spell) or QUESTION)
    ui.recipeName:SetText(ns.StepTitle(step))
    if step.spell then
        ui.recipe.tipKind, ui.recipe.tipID = "spell", step.spell
        ui.craftsLeft:SetText(string.format(L["CRAFTS_LEFT"], ns.CraftsLeft(step, skill)))
    else
        ui.recipe.tipKind, ui.recipe.tipID = "item", item
        ui.craftsLeft:SetText(string.format(L["POINTS_LEFT"], step.max - math.max(skill, step.min)))
    end
    ui.stepBar:SetValue((math.max(skill, step.min) - step.min) / (step.max - step.min))
    ui.source:SetText(table.concat(ns.StepLines(step, skill), "\n"))
    ui.stepCard:SetHeight(26 + 40 + 10 + 6 + 8 + ui.source:GetStringHeight() + 12)
    ui.stepCard:Show()

    local mats = ns.MaterialsLeft(step, skill)
    local anchor = ui.stepCard
    if #mats > 0 then
        for i, row in ipairs(ui.matRows) do
            local mat = mats[i]
            if mat then
                FillMaterialRow(row, mat[1], mat[2])
            else
                row:Hide()
            end
        end
        local y = 26 + math.min(#mats, #ui.matRows) * ROW_HEIGHT + 6
        local where = {}
        for _, mat in ipairs(mats) do
            local text = ns.ItemWhereShort(mat[1])
            if text then
                where[#where + 1] = string.format(L["MAT_WHERE"], ns.GetItemName(mat[1]) or L["LOADING"], text)
            end
        end
        if #where > 0 then
            ui.whereNote:ClearAllPoints()
            ui.whereNote:SetPoint("TOPLEFT", 10, -y)
            ui.whereNote:SetText(L["WHERE_TITLE"] .. "\n" .. table.concat(where, "\n"))
            ui.whereNote:Show()
            y = y + ui.whereNote:GetStringHeight() + 8
        else
            ui.whereNote:Hide()
        end
        local cost, _, unknown = 0, 0, 0
        if ns.db.showPrices ~= false and ns.MissingCost then
            cost, _, unknown = ns.MissingCost(mats)
        end
        if cost > 0 then
            local text = string.format(L["MATERIALS_COST"], ns.Money(cost))
            if unknown > 0 then
                text = text .. " " .. string.format(L["COST_UNKNOWN"], unknown)
            end
            ui.matsCost:ClearAllPoints()
            ui.matsCost:SetPoint("TOPLEFT", 10, -y)
            ui.matsCost:SetText(text)
            ui.matsCost:Show()
            y = y + ui.matsCost:GetStringHeight() + 8
        else
            ui.matsCost:Hide()
        end
        ui.matsCard:SetHeight(y + 2)
        ui.matsCard:Show()
        anchor = ui.matsCard
    else
        ui.matsCard:Hide()
    end

    local nextStep = ns.STEPS[index + 1]
    ui.nextStep:ClearAllPoints()
    ui.nextStep:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 2, -10)
    if nextStep then
        ui.nextStep:SetText(string.format(L["NEXT_STEP"], nextStep.min, nextStep.max, ns.StepTitle(nextStep)))
        ui.nextStep:Show()
    else
        ui.nextStep:Hide()
    end
    ui.assistantNote:ClearAllPoints()
    ui.assistantNote:SetPoint("TOPLEFT", nextStep and ui.nextStep or anchor, "BOTTOMLEFT", nextStep and 0 or 2, -8)
end

----------------------------------------------------------------------
-- Shopping tab: every learned profession at once
----------------------------------------------------------------------

local function ShopRow(parent, width)
    local row = MaterialRow(parent, width)
    row:SetHeight(SHOP_ROW)
    row.icon:ClearAllPoints()
    row.icon:SetPoint("TOPLEFT", 4, -4)
    row.sub = Text(row, "GameFontHighlightSmall", C.muted)
    row.sub:SetPoint("TOPLEFT", row.name, "BOTTOMLEFT", 0, -3)
    row.sub:SetPoint("RIGHT", row, "RIGHT", -6, 0)
    row.bar:ClearAllPoints()
    row.bar:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 38, 5)
    row.bar:SetPoint("RIGHT", row, "RIGHT", -6, 0)
    return row
end

-- Learned professions with a crafting route, for the filter.
local function ShopProfessions()
    local list = {}
    for _, p in ipairs(ns.MyProfessions()) do
        if p.craftRoute then
            list[#list + 1] = p
        end
    end
    return list
end

-- { { itemID, need, kind, profs = { names } }, ... } for the filter.
function ns.CombinedShoppingList(filter)
    local byItem, order = {}, {}
    for _, p in ipairs(ShopProfessions()) do
        if filter == "all" or filter == p.key then
            ns.UseProfession(p)
            local skill = ns.SkillOf(p)
            for _, entry in ipairs(ns.ShoppingList(skill)) do
                local key = entry[1] .. ":" .. entry[3]
                local e = byItem[key]
                if not e then
                    e = { entry[1], 0, entry[3], profs = {} }
                    byItem[key] = e
                    order[#order + 1] = e
                end
                e[2] = e[2] + entry[2]
                e.profs[#e.profs + 1] = ns.ProfName(p)
            end
        end
    end
    ns.UseProfession(nil)
    return order
end

local function BuildShopPage()
    local page = ui.pages.shop
    ui.shopFilter = FlatButton(page, 170, 22, "")
    ui.shopFilter:SetPoint("TOPLEFT", 0, 0)
    ui.shopFilter:SetScript("OnClick", function()
        local list = ShopProfessions()
        local keys = { "all" }
        for _, p in ipairs(list) do
            keys[#keys + 1] = p.key
        end
        local nextKey = keys[1]
        for i, k in ipairs(keys) do
            if k == ns.db.shopFilter then
                nextKey = keys[i % #keys + 1]
            end
        end
        ns.db.shopFilter = nextKey
        ui.shopList.Top()
        ns.Refresh()
    end)
    ui.hideDone = FlatButton(page, 130, 22, "")
    ui.hideDone:SetPoint("TOPRIGHT", 0, 0)
    ui.hideDone:SetScript("OnClick", function()
        ns.db.hideDone = not ns.db.hideDone
        ns.Refresh()
    end)
    ui.shopSummary = Text(page, "GameFontHighlightSmall", C.text, INNER)
    ui.shopSummary:SetPoint("TOPLEFT", 2, -30)
    ui.shopList = ScrollList(page, 48, 40)
    ui.shopCost = Text(page, "GameFontHighlightSmall", C.gold, INNER)
    ui.shopCost:SetPoint("BOTTOMLEFT", 2, 20)
    ui.bankNote = Text(page, "GameFontDisableSmall", C.muted, INNER)
    ui.bankNote:SetPoint("BOTTOMLEFT", 2, 2)
    ui.bankNote:SetText(L["BANK_NOTE"])
end

local function RefreshShopPage()
    local profs = ShopProfessions()
    local filter = ns.db.shopFilter or "all"
    if filter ~= "all" then
        local ok = false
        for _, p in ipairs(profs) do
            ok = ok or p.key == filter
        end
        if not ok then
            filter = "all"
            ns.db.shopFilter = "all"
        end
    end
    ui.shopFilter.label:SetText(filter == "all" and L["FILTER_ALL"] or ns.ProfName(ns.PROF_BY_KEY[filter]))
    ui.hideDone.label:SetText(ns.db.hideDone and L["SHOW_ALL"] or L["HIDE_DONE"])

    local list = ns.CombinedShoppingList(filter)
    local listShop = ui.shopList
    local shown, ready, buy = 0, 0, 0
    local missingEntries = {}
    for _, e in ipairs(list) do
        local itemID, need, kind = e[1], e[2], e[3]
        local have = ns.GetItemCount(itemID)
        local done = kind ~= "craft" and have >= need
        if kind ~= "craft" then
            buy = buy + 1
            missingEntries[#missingEntries + 1] = { itemID, need }
        end
        if done then
            ready = ready + 1
        end
        if not (done and ns.db.hideDone) then
            shown = shown + 1
            local row = listShop.rows[shown]
            if not row then
                row = ShopRow(listShop.child, INNER - 18)
                listShop.rows[shown] = row
            end
            FillMaterialRow(row, itemID, need, kind)
            local parts = { table.concat(e.profs, ", ") }
            if kind ~= "craft" and not done then
                local altCount, who = ns.AltCount(itemID)
                if altCount > 0 then
                    parts[#parts + 1] = Paint2(string.format(L["ALTS_HAVE"], table.concat(who, ", ")), C.gold)
                end
                if ns.db.showPrices ~= false and not ns.SoldByMerchant(itemID) then
                    local price = ns.AuctionPrice(itemID)
                    if price then
                        parts[#parts + 1] = "~" .. ns.Money(price * (need - have))
                    end
                elseif ns.SoldByMerchant(itemID) then
                    parts[#parts + 1] = L["MERCHANT_SHORT"]
                end
            end
            row.sub:SetText(table.concat(parts, "  ·  "))
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", 0, -(shown - 1) * SHOP_ROW)
        end
    end
    for i = shown + 1, #listShop.rows do
        listShop.rows[i]:Hide()
    end
    ui.hideDone:SetShown(#profs > 0)
    ui.shopFilter:SetShown(#profs > 0)
    if #profs == 0 then
        ui.shopSummary:SetText(L["SHOP_NO_PROF"])
    elseif #list == 0 then
        ui.shopSummary:SetText(L["SHOPPING_NOTHING"])
    else
        ui.shopSummary:SetText(string.format(L["SHOP_SUMMARY_ALL"], ready, buy))
    end
    if shown == 0 then
        listShop.empty:SetText(#profs == 0 and L["SHOP_NO_PROF_HINT"] or L["SHOPPING_NOTHING"])
        listShop.empty:Show()
    else
        listShop.empty:Hide()
    end
    listShop.child:SetHeight(math.max(1, shown * SHOP_ROW))
    listShop.ScrollBy(0)

    if ns.db.showPrices == false or #missingEntries == 0 then
        ui.shopCost:SetText("")
    else
        local cost, priced, unknown = ns.MissingCost(missingEntries)
        if cost > 0 then
            local text = string.format(L["SHOP_COST"], ns.Money(cost))
            if unknown > 0 then
                text = text .. " " .. string.format(L["COST_UNKNOWN"], unknown)
            end
            ui.shopCost:SetText(text)
        elseif unknown > 0 and priced == 0 then
            ui.shopCost:SetText(L["SHOP_COST_NO_PRICE"])
        else
            ui.shopCost:SetText(L["SHOP_COST_NONE"])
        end
    end
end

----------------------------------------------------------------------
-- Characters tab
----------------------------------------------------------------------

local function TimeLeft(readyAt)
    local left = readyAt - time()
    if left <= 0 then
        return Paint2(L["CD_READY"], C.green)
    elseif left < 3600 then
        return string.format(L["CD_MIN"], math.ceil(left / 60))
    elseif left < 86400 then
        return string.format(L["CD_HOURS"], math.floor(left / 3600), math.floor(left % 3600 / 60))
    end
    return string.format(L["CD_DAYS"], math.floor(left / 86400), math.floor(left % 86400 / 3600))
end

local function ClassColor(class)
    local colors = (CUSTOM_CLASS_COLORS or RAID_CLASS_COLORS)
    local c = colors and class and colors[class]
    return c and { c.r, c.g, c.b } or C.text
end

local function CharRow(parent, width)
    local row = CardRow(parent, width)
    row:SetScript("OnEnter", nil)
    row:SetScript("OnLeave", nil)
    row.forget = FlatButton(row, 64, 18, L["FORGET"])
    row.forget.label:SetFontObject(GameFontNormalSmall)
    ns.ThemeFont(row.forget.label, "GameFontNormalSmall")
    row.forget:SetPoint("BOTTOMRIGHT", -6, 6)
    row.forget:SetScript("OnClick", function(self)
        local key = self:GetParent().charKey
        if key and ns.db.chars[key] then
            ns.db.chars[key] = nil
            ns.Print(string.format(L["FORGOTTEN"], key:match("|(.+)$") or key))
            ns.Refresh()
        end
    end)
    return row
end

local function BuildCharsPage()
    local page = ui.pages.chars
    ui.charsList = ScrollList(page, 0, 22)
    local note = Text(page, "GameFontDisableSmall", C.muted, INNER)
    note:SetPoint("BOTTOMLEFT", 2, 2)
    note:SetText(L["CHARS_NOTE"])
end

local function RefreshCharsPage()
    local list = ui.charsList
    local _, myKey = ns.Me()
    local myRealm = GetRealmName and GetRealmName()
    local keys = {}
    for key in pairs(ns.db.chars) do
        keys[#keys + 1] = key
    end
    table.sort(keys, function(a, b)
        if a == myKey or b == myKey then
            return a == myKey
        end
        local ca, cb = ns.db.chars[a], ns.db.chars[b]
        if (ca.realm == myRealm) ~= (cb.realm == myRealm) then
            return ca.realm == myRealm
        end
        return a < b
    end)
    local y = 0
    for i, key in ipairs(keys) do
        local c = ns.db.chars[key]
        local row = list.rows[i]
        if not row then
            row = CharRow(list.child, INNER - 18)
            list.rows[i] = row
        end
        row.charKey = key
        local coords = CLASS_ICON_TCOORDS and c.class and CLASS_ICON_TCOORDS[c.class]
        if coords then
            row.icon.texture:SetTexture("Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES")
            row.icon.texture:SetTexCoord(coords[1] + 0.02, coords[2] - 0.02, coords[3] + 0.02, coords[4] - 0.02)
        else
            row.icon.texture:SetTexture(QUESTION)
            row.icon.texture:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        end
        row.name:SetText(c.name or "?")
        row.name:SetTextColor(unpack(ClassColor(c.class)))
        local right = c.level and string.format(L["LEVEL_SHORT"], c.level) or ""
        if c.realm and c.realm ~= myRealm then
            right = right .. " · " .. c.realm
        end
        row.right:SetText(right)
        row.right:SetTextColor(unpack(C.muted))
        local lines = {}
        for _, p in ipairs(ns.PROFS) do
            local s = c.profs and c.profs[p.SKILL_LINE]
            if s then
                local line = string.format(L["CHAR_PROF"], ns.ProfName(p), s[1], s[2])
                local known = c.known and c.known[p.SKILL_LINE]
                if known then
                    local n = 0
                    for _ in pairs(known) do
                        n = n + 1
                    end
                    line = line .. string.format(L["CHAR_KNOWN"], n)
                elseif p.kind == "craft" then
                    line = line .. L["CHAR_KNOWN_UNKNOWN"]
                end
                lines[#lines + 1] = line
            end
        end
        if #lines == 0 then
            lines[1] = L["CHAR_NO_PROF"]
        end
        local cds = {}
        for spellID, readyAt in pairs(c.cd or {}) do
            cds[#cds + 1] = { spellID, readyAt }
        end
        table.sort(cds, function(a, b) return a[2] < b[2] end)
        if #cds > 0 then
            lines[#lines + 1] = Paint2(L["CD_TITLE"], C.gold)
            for _, cd in ipairs(cds) do
                lines[#lines + 1] = string.format("- %s : %s", ns.GetSpellName(cd[1]) or L["LOADING"], TimeLeft(cd[2]))
            end
        end
        row.body:SetText(table.concat(lines, "\n"))
        row.forget:SetShown(key ~= myKey)
        y = LayoutCardRow(row, y, key ~= myKey and 18 or 0)
    end
    for i = #keys + 1, #list.rows do
        list.rows[i]:Hide()
    end
    list.empty:Hide()
    list.child:SetHeight(math.max(1, y))
    list.ScrollBy(0)
end

----------------------------------------------------------------------
-- Search tab
----------------------------------------------------------------------

local function BuildSearchPage()
    local page = ui.pages.search
    local box = CreateFrame("EditBox", nil, page, "BackdropTemplate")
    Paint(box, C.tabOff, C.cardBorder)
    box:SetSize(INNER, 26)
    box:SetPoint("TOPLEFT", 0, 0)
    box:SetAutoFocus(false)
    box:SetFontObject(GameFontHighlight)
    ns.ThemeFont(box, "GameFontHighlight")
    box:SetTextInsets(8, 8, 0, 0)
    box:SetMaxLetters(40)
    box:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    box:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
    box:SetScript("OnTextChanged", function(_, userInput)
        if userInput then
            ui.searchList.Top()
            ns.QueueRefresh()
        end
    end)
    box:SetScript("OnEditFocusGained", function(self) self:SetBackdropBorderColor(unpack(C.border)) end)
    box:SetScript("OnEditFocusLost", function(self) self:SetBackdropBorderColor(unpack(C.cardBorder)) end)
    ui.searchBox = box
    ui.searchHint = Text(box, "GameFontHighlight", C.muted)
    ui.searchHint:SetPoint("LEFT", 9, 0)
    ui.searchHint:SetText(L["SEARCH_HINT"])
    ui.searchSummary = Text(page, "GameFontHighlightSmall", C.muted, INNER)
    ui.searchSummary:SetPoint("TOPLEFT", 2, -32)
    ui.searchList = ScrollList(page, 50, 22)
    local note = Text(page, "GameFontDisableSmall", C.muted, INNER)
    note:SetPoint("BOTTOMLEFT", 2, 2)
    note:SetText(L["SEARCH_NOTE"])
end

local function RecipeResult(row, e)
    local p, r = e.p, e.recipe
    ns.UseProfession(p)
    row.icon.texture:SetTexture((r.product and ns.GetItemIcon(r.product)) or ns.GetSpellIcon(r.spell) or QUESTION)
    row.tipKind, row.tipID, row.isMaterial = "spell", r.spell, false
    row.name:SetText(ns.GetSpellName(r.spell) or L["LOADING"])
    local right = ns.ProfName(p)
    if r.skill then
        right = right .. " · " .. r.skill
    end
    row.right:SetText(right)
    local lines = {}
    if e.camp then
        lines[#lines + 1] = L["CAMP_OBJECT"]
    end
    lines[#lines + 1] = ns.RecipeHowText(r, 2)
    local mats = ns.RecipeMatsText(r)
    if mats then
        lines[#lines + 1] = mats
    end
    local known, can = ns.WhoCanCraft(p, r)
    row.name:SetTextColor(unpack(#known > 0 and C.green or C.text))
    if #known > 0 then
        lines[#lines + 1] = Paint2(string.format(L["WHO_KNOWS"], table.concat(known, ", ")), C.green)
    end
    if #can > 0 then
        lines[#lines + 1] = Paint2(string.format(L["WHO_CAN"], table.concat(can, ", ")), C.gold)
    end
    row.body:SetText(table.concat(lines, "\n"))
end

local function ItemResult(row, e)
    local itemID = e.item
    row.icon.texture:SetTexture(ns.GetItemIcon(itemID) or QUESTION)
    row.tipKind, row.tipID, row.isMaterial = "item", itemID, false
    row.name:SetText(ns.PeekItemName(itemID) or L["LOADING"])
    row.name:SetTextColor(unpack(C.text))
    row.right:SetText(L["COMPONENT"])
    local lines = {}
    for _, line in ipairs(ns.ItemWhereLines(itemID, 4)) do
        lines[#lines + 1] = line
    end
    if #lines == 0 then
        lines[1] = L["WHERE_NONE"]
    end
    local used = ns.ItemUsedBy(itemID)
    if #used > 0 then
        lines[#lines + 1] = string.format(L["USED_BY"], table.concat(used, ", "))
    end
    local have = ns.GetItemCount(itemID)
    local altCount, who = ns.AltCount(itemID)
    if have > 0 or altCount > 0 then
        local text = string.format(L["YOU_HAVE"], have)
        if altCount > 0 then
            text = text .. " · " .. string.format(L["ALTS_HAVE"], table.concat(who, ", "))
        end
        lines[#lines + 1] = Paint2(text, C.gold)
    end
    row.body:SetText(table.concat(lines, "\n"))
end

local function RefreshSearchPage()
    local list = ui.searchList
    local query = ui.searchBox:GetText() or ""
    ui.searchHint:SetShown(query == "" and not ui.searchBox:HasFocus())
    ns.SearchNeedsRefresh()
    local found, total = ns.Search(query, 30)
    local y = 0
    for i, f in ipairs(found) do
        local row = list.rows[i]
        if not row then
            row = CardRow(list.child, INNER - 18)
            list.rows[i] = row
        end
        if f.e.kind == "recipe" then
            RecipeResult(row, f.e)
        else
            ItemResult(row, f.e)
        end
        row.right:SetTextColor(unpack(C.muted))
        y = LayoutCardRow(row, y)
    end
    for i = #found + 1, #list.rows do
        list.rows[i]:Hide()
    end
    ns.UseProfession(nil)
    if #query < 2 then
        ui.searchSummary:SetText(L["SEARCH_START"])
    elseif total > #found then
        ui.searchSummary:SetText(string.format(L["SEARCH_MORE"], total, #found))
    else
        ui.searchSummary:SetText(string.format(L["SEARCH_COUNT"], total))
    end
    if #found == 0 and #query >= 2 then
        list.empty:SetText(L["SEARCH_NONE"])
        list.empty:Show()
    else
        list.empty:Hide()
    end
    list.child:SetHeight(math.max(1, y))
    list.ScrollBy(0)
end

----------------------------------------------------------------------
-- Camp tab (Camp.lua of the assistants, for one profession at a time)
----------------------------------------------------------------------

-- Professions with camp objects: learned ones first.
local function CampProfessions()
    local mine, others = {}, {}
    for _, p in ipairs(ns.PROFS) do
        if p.CAMP and #p.CAMP > 0 then
            if ns.SkillOf(p) then
                mine[#mine + 1] = p
            else
                others[#others + 1] = p
            end
        end
    end
    for _, p in ipairs(others) do
        mine[#mine + 1] = p
    end
    return mine
end

local function CampProfession()
    local list = CampProfessions()
    for _, p in ipairs(list) do
        if p.key == ns.db.campSel then
            return p, list
        end
    end
    local sel = Selected()
    if sel and sel.CAMP then
        return sel, list
    end
    return list[1], list
end

local function BuildCampTab()
    local page = ui.pages.camp
    ui.campPrev = FlatButton(page, 26, 22, "<")
    ui.campPrev:SetPoint("TOPLEFT", 0, 0)
    ui.campNext = FlatButton(page, 26, 22, ">")
    ui.campNext:SetPoint("TOPRIGHT", 0, 0)
    ui.campName = Text(page, "GameFontNormal", C.gold)
    ui.campName:SetPoint("LEFT", ui.campPrev, "RIGHT", 8, 0)
    ui.campName:SetPoint("RIGHT", ui.campNext, "LEFT", -8, 0)
    ui.campName:SetJustifyH("CENTER")
    local function Step(delta)
        local current, list = CampProfession()
        for i, p in ipairs(list) do
            if p == current then
                ns.db.campSel = list[(i - 1 + delta) % #list + 1].key
            end
        end
        ns.Refresh()
    end
    ui.campPrev:SetScript("OnClick", function() Step(-1) end)
    ui.campNext:SetScript("OnClick", function() Step(1) end)
    local holder = CreateFrame("Frame", nil, page)
    holder:SetPoint("TOPLEFT", 0, -30)
    holder:SetPoint("BOTTOMRIGHT", 0, 0)
    ns.BuildCampPage(holder, INNER)
end

local function RefreshCampTab()
    local p = CampProfession()
    if not p then
        return
    end
    ns.UseProfession(p)
    local skill = ns.SkillOf(p)
    local name = ns.ProfName(p)
    if skill then
        name = name .. "  " .. Paint2(string.format("(%d)", skill), C.muted)
    end
    ui.campName:SetText(name)
    ns.RefreshCampPage(skill)
end

----------------------------------------------------------------------
-- Public functions
----------------------------------------------------------------------

function ns.CreateUI()
    if frame then
        return
    end
    BuildShell()
    BuildStepsPage()
    BuildShopPage()
    BuildCharsPage()
    BuildSearchPage()
    BuildCampTab()
    RestorePosition()
end

function ns.SelectTab(key)
    local valid = false
    for _, k in ipairs(TABS) do
        valid = valid or k == key
    end
    key = valid and key or "steps"
    ns.db.tab = key
    for tabKey, tab in pairs(ui.tabs) do
        local on = tabKey == key
        tab.selected = on
        tab:SetBackdropColor(unpack(on and C.tabOn or C.tabOff))
        tab.label:SetTextColor(unpack(on and C.gold or C.muted))
        tab.underline:SetShown(on)
        ui.pages[tabKey]:SetShown(on)
    end
    if key == "search" then
        ns.PrepareSearch()
    end
    ns.Refresh()
end

function ns.ShowWindow(tab)
    ns.CreateUI()
    if ns.LeftToAssistant and ns.LeftToAssistant() then
        -- The profession window shows a profession left to its assistant:
        -- Profession Path comes back on another tab or when it closes.
        ns.db.tab = tab or ns.db.tab
        ns.Print(L["WAIT_ASSISTANT"])
        return
    end
    ns.db.shown = true
    frame:Show()
    ns.SelectTab(tab or ns.db.tab or "steps")
    if ns.RedrawFonts then
        ns.RedrawFonts()
    end
end

-- Opens the window glued to the right of the profession window, or where
-- the player last moved it. Returns true if this call opened it.
function ns.ShowNextTo(anchor)
    ns.CreateUI()
    if frame:IsShown() or not anchor then
        return false
    end
    frame:ClearAllPoints()
    if ns.db.position then
        RestorePosition()
    else
        frame:SetPoint("TOPLEFT", anchor, "TOPRIGHT", 6, 0)
    end
    frame:Show()
    ns.SelectTab("steps")
    if ns.RedrawFonts then
        ns.RedrawFonts()
    end
    return true
end

function ns.HideAutoOpened()
    if frame then
        frame:Hide()
        RestorePosition()
    end
end

function ns.IsWindowShown()
    return frame ~= nil and frame:IsShown()
end

function ns.SuspendWindow()
    if frame and frame:IsShown() then
        frame:Hide()
        return true
    end
    return false
end

function ns.ResumeWindow()
    if frame and ns.db.shown then
        frame:Show()
        ns.SelectTab(ns.db.tab or "steps")
    end
end

function ns.HideWindow()
    if frame then
        frame:Hide()
    end
    ns.db.shown = false
end

function ns.ToggleWindow()
    if frame and frame:IsShown() then
        ns.HideWindow()
    else
        ns.ShowWindow()
    end
end

local function RefreshHeader(sel)
    local rank
    if sel then
        ns.UseProfession(sel)
        local skill, maxSkill = ns.SkillOf(sel)
        if skill then
            ui.skillBar:SetMinMaxValues(0, math.max(maxSkill, 1))
            ui.skillBar:SetValue(skill)
            ui.skillText:SetText(string.format(L["SKILL"], skill, maxSkill))
            rank = ns.NextRankHint(skill, maxSkill)
        else
            ui.skillBar:SetMinMaxValues(0, 1)
            ui.skillBar:SetValue(0)
            ui.skillText:SetText(L["NOT_LEARNED"])
        end
        if rank then
            ui.bannerText:SetText(ns.RankHintText(rank))
        end
    else
        local mine = ns.MyProfessions()
        local total, done = 0, 0
        for _, p in ipairs(mine) do
            total = total + (p.MAX_SKILL or 300)
            done = done + (ns.SkillOf(p) or 0)
        end
        ui.skillBar:SetMinMaxValues(0, math.max(total, 1))
        ui.skillBar:SetValue(done)
        ui.skillText:SetText(#mine > 0 and string.format(L["SKILL_ALL"], #mine, done, total) or L["NO_PROF_SHORT"])
    end
    PlaceTabs(rank ~= nil)
end

function ns.Refresh()
    if not frame or not frame:IsShown() then
        return
    end
    ns.UpdateSkills()
    local tab = ns.db.tab
    local sel = tab == "steps" and Selected() or nil
    if tab == "camp" then
        sel = CampProfession()
    end
    RefreshHeader(sel)
    if tab == "shop" then
        RefreshShopPage()
    elseif tab == "chars" then
        RefreshCharsPage()
    elseif tab == "search" then
        RefreshSearchPage()
    elseif tab == "camp" then
        RefreshCampTab()
    else
        if sel then
            ui.overview:Hide()
            ui.detail:Show()
            RefreshDetail(sel)
        else
            ui.detail:Hide()
            ui.overview:Show()
            RefreshOverview()
        end
    end
    ns.UseProfession(nil)
end

-- Search results follow the item names as they load.
C_Timer.NewTicker(1, function()
    if frame and frame:IsShown() and ns.db and ns.db.tab == "search" and ns.SearchNeedsRefresh() then
        RefreshSearchPage()
    end
end)
