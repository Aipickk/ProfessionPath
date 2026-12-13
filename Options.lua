local addonName, ns = ...
local L = ns.L

----------------------------------------------------------------------
-- Minimap button and settings page (Options > AddOns).
--
-- Each addon sets, before this file runs or at login:
--   ns.OPTIONS = { logo = path, angle = degrees, skipPage = bool, enabled = function(),
--                  checks = { { localeKey, get, set }, ... } }
-- and provides ns.ToggleWindow() and ns.db.
----------------------------------------------------------------------

local WHITE = "Interface\\Buttons\\WHITE8X8"
local GOLD = { 1.00, 0.82, 0.30 }
local MUTED = { 0.70, 0.70, 0.72 }

local button, category

local function MinimapDB()
    ns.db.minimap = ns.db.minimap or {}
    local m = ns.db.minimap
    if m.angle == nil then
        m.angle = ns.OPTIONS and ns.OPTIONS.angle or 225
    end
    return m
end

local function Place()
    if not button then
        return
    end
    local angle = math.rad(MinimapDB().angle)
    local x, y = math.cos(angle), math.sin(angle)
    local w = (Minimap:GetWidth() / 2) + 5
    local h = (Minimap:GetHeight() / 2) + 5
    local shape = GetMinimapShape and GetMinimapShape() or "ROUND"
    if shape == "SQUARE" then
        -- Push the button to the edge of a square minimap.
        x = math.max(-1, math.min(1, x * 1.414))
        y = math.max(-1, math.min(1, y * 1.414))
    end
    button:ClearAllPoints()
    button:SetPoint("CENTER", Minimap, "CENTER", x * w, y * h)
end

local function OnDragUpdate()
    local mx, my = Minimap:GetCenter()
    local px, py = GetCursorPosition()
    local scale = Minimap:GetEffectiveScale()
    px, py = px / scale, py / scale
    MinimapDB().angle = math.deg(math.atan2(py - my, px - mx)) % 360
    Place()
end

function ns.OpenSettings()
    if InCombatLockdown() then
        if ns.Print then
            ns.Print(L["COMBAT_LOCKED"] or ERR_NOT_IN_COMBAT or "")
        end
        return
    end
    if category and Settings and Settings.OpenToCategory then
        Settings.OpenToCategory(category:GetID())
    elseif ns.ToggleWindow then
        ns.ToggleWindow()
    end
end

local function CreateButton()
    if button or not Minimap then
        return
    end
    button = CreateFrame("Button", addonName .. "MinimapButton", Minimap)
    button:SetSize(31, 31)
    button:SetFrameStrata("MEDIUM")
    button:SetFrameLevel(8)
    button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    button:RegisterForDrag("LeftButton")

    local background = button:CreateTexture(nil, "BACKGROUND")
    background:SetSize(24, 24)
    background:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
    background:SetPoint("CENTER")

    local icon = button:CreateTexture(nil, "ARTWORK")
    icon:SetSize(18, 18)
    icon:SetTexture(ns.OPTIONS.logo)
    icon:SetPoint("CENTER")
    button.icon = icon

    local border = button:CreateTexture(nil, "OVERLAY")
    border:SetSize(50, 50)
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    border:SetPoint("TOPLEFT")

    button:SetScript("OnClick", function(_, mouse)
        if mouse == "RightButton" then
            ns.OpenSettings()
        else
            ns.ToggleWindow()
        end
    end)
    button:SetScript("OnDragStart", function(self)
        self:SetScript("OnUpdate", OnDragUpdate)
    end)
    button:SetScript("OnDragStop", function(self)
        self:SetScript("OnUpdate", nil)
    end)
    button:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:SetText(L["TITLE"], 1, 1, 1)
        GameTooltip:AddLine(L["MINIMAP_LEFT"], GOLD[1], GOLD[2], GOLD[3])
        GameTooltip:AddLine(L["MINIMAP_RIGHT"], GOLD[1], GOLD[2], GOLD[3])
        GameTooltip:AddLine(L["MINIMAP_DRAG"], MUTED[1], MUTED[2], MUTED[3])
        GameTooltip:Show()
    end)
    button:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)

    Place()
end

function ns.UpdateMinimapButton()
    local m = MinimapDB()
    if m.hide then
        if button then
            button:Hide()
        end
        return
    end
    CreateButton()
    if button then
        Place()
        button:Show()
    end
end

function ns.SetMinimapButtonShown(show)
    MinimapDB().hide = not show
    ns.UpdateMinimapButton()
end

----------------------------------------------------------------------
-- Settings page
----------------------------------------------------------------------

local function Checkbox(parent, label, get, set)
    local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
    b:SetSize(380, 26)
    b:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    b:SetBackdropColor(0.08, 0.08, 0.09, 0.9)
    b:SetBackdropBorderColor(0.28, 0.28, 0.30, 1)
    local box = CreateFrame("Frame", nil, b, "BackdropTemplate")
    box:SetSize(14, 14)
    box:SetPoint("LEFT", 8, 0)
    box:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    box:SetBackdropColor(0.05, 0.05, 0.06, 1)
    box:SetBackdropBorderColor(GOLD[1] * 0.7, GOLD[2] * 0.7, GOLD[3] * 0.7, 1)
    local fill = box:CreateTexture(nil, "ARTWORK")
    fill:SetPoint("TOPLEFT", 3, -3)
    fill:SetPoint("BOTTOMRIGHT", -3, 3)
    fill:SetColorTexture(GOLD[1], GOLD[2], GOLD[3])
    local text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    if ns.ThemeFont then ns.ThemeFont(text, "GameFontHighlight") end
    text:SetPoint("LEFT", box, "RIGHT", 8, 0)
    text:SetText(label)
    b.Refresh = function()
        fill:SetShown(get() and true or false)
    end
    b:SetScript("OnClick", function()
        set(not get())
        b.Refresh()
    end)
    return b
end

local function CreatePage()
    if category ~= nil or not (Settings and Settings.RegisterCanvasLayoutCategory) then
        return
    end
    local p = CreateFrame("Frame")
    p.name = L["TITLE"]

    local logo = p:CreateTexture(nil, "ARTWORK")
    logo:SetSize(48, 48)
    logo:SetPoint("TOPLEFT", 16, -16)
    logo:SetTexture(ns.OPTIONS.logo)

    local title = p:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")

    if ns.ThemeFont then ns.ThemeFont(title, "GameFontNormalLarge") end
    title:SetPoint("TOPLEFT", logo, "TOPRIGHT", 10, -6)
    title:SetText(L["TITLE"])

    local sub = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")

    if ns.ThemeFont then ns.ThemeFont(sub, "GameFontHighlightSmall") end
    sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -4)
    sub:SetTextColor(MUTED[1], MUTED[2], MUTED[3])
    sub:SetText(L["SUBTITLE"])

    local open = CreateFrame("Button", nil, p, "UIPanelButtonTemplate")
    open:SetSize(200, 26)
    open:SetPoint("TOPLEFT", 16, -84)
    open:SetText(L["SETTINGS_OPEN"])
    open:SetScript("OnClick", function()
        ns.ToggleWindow()
    end)

    local check = Checkbox(p, L["MINIMAP_SHOW"],
        function() return not MinimapDB().hide end,
        function(v) ns.SetMinimapButtonShown(v) end)
    check:SetPoint("TOPLEFT", open, "BOTTOMLEFT", 0, -14)

    -- Extra options given by the addon: { { localeKey, get, set }, ... }
    local last, checks = check, { check }
    for _, opt in ipairs(ns.OPTIONS.checks or {}) do
        local c = Checkbox(p, L[opt[1]], opt[2], opt[3])
        c:SetPoint("TOPLEFT", last, "BOTTOMLEFT", 0, -6)
        last = c
        checks[#checks + 1] = c
    end

    local help = p:CreateFontString(nil, "OVERLAY", "GameFontHighlight")

    if ns.ThemeFont then ns.ThemeFont(help, "GameFontHighlight") end
    help:SetPoint("TOPLEFT", last, "BOTTOMLEFT", 0, -16)
    help:SetWidth(560)
    help:SetJustifyH("LEFT")
    help:SetText(L["HELP"])

    local author = p:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")

    if ns.ThemeFont then ns.ThemeFont(author, "GameFontDisableSmall") end
    author:SetPoint("TOPLEFT", help, "BOTTOMLEFT", 0, -16)
    author:SetText("Aipickk")

    p:SetScript("OnShow", function()
        for _, c in ipairs(checks) do
            c.Refresh()
        end
    end)

    category = Settings.RegisterCanvasLayoutCategory(p, L["TITLE"])
    Settings.RegisterAddOnCategory(category)
end

-- Lets an addon that already has its own settings page use it for the
-- right click on the minimap button.
function ns.SetSettingsCategory(cat)
    category = cat
end

----------------------------------------------------------------------
-- Start once the saved settings are loaded and the player is in world
----------------------------------------------------------------------

local starter = CreateFrame("Frame")
starter:RegisterEvent("PLAYER_LOGIN")
starter:SetScript("OnEvent", function()
    C_Timer.After(0, function()
        local opts = ns.OPTIONS or {}
        if not ns.db or (opts.enabled and not opts.enabled()) then
            return
        end
        if not opts.skipPage then
            CreatePage()
        end
        ns.UpdateMinimapButton()
    end)
end)
