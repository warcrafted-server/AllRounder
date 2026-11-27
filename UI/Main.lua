local ADDON, AR = ...
AR.UI = AR.UI or {}

local W, Theme = AR.UI.Widgets, AR.UI.Theme
local XP_WIDTH = 150
local Main = { tabs = { "now", "where", "professions", "dungeons", "class" }, modules = {}, built = {}, panels = {}, selected = "now" }
AR.UI.Main = Main

local function inCombat()
    if AR.State and AR.State.inCombat then return true end
    if AR.Compat:has("InCombatLockdown") then
        local ok, value = AR.Compat:call(InCombatLockdown)
        return ok and value == true
    end
    return false
end

local function windowData()
    AllRounderDB = type(AllRounderDB) == "table" and AllRounderDB or {}
    AllRounderDB.window = type(AllRounderDB.window) == "table" and AllRounderDB.window or {}
    return AllRounderDB.window
end

local function text(key)
    return AR.L[key]
end

local function emptyData(key)
    local suffix = string.upper(key)
    return text("EMPTY_" .. suffix .. "_TITLE"), text("EMPTY_" .. suffix .. "_BODY"), text("EMPTY_HINT")
end

local function safeCall(label, fn, ...)
    if type(fn) ~= "function" then return true end
    local ok, err = pcall(fn, ...)
    if not ok then AR.Log:Error("UI:" .. label, err) end
    return ok
end

local function setupStatus(frame)
    local char = AR.State and AR.State.char or {}
    local token = char.class
    local className = token
    local names = _G.LOCALIZED_CLASS_NAMES_MALE
    if type(names) == "table" and token and names[token] then className = names[token] end
    local level = tonumber(char.level)
    local xp, xpMax = tonumber(char.xp), tonumber(char.xpMax)
    local parts = {}
    if className and level then parts[#parts + 1] = string.format(text("STATUS_CLASS_LEVEL"), className, level)
    elseif level then parts[#parts + 1] = tostring(level)
    elseif className then parts[#parts + 1] = tostring(className) end
    if xpMax and xpMax > 0 and xp then
        local currentXP = math.max(0, math.min(xpMax, xp))
        local percentage = math.floor(currentXP / xpMax * 100 + 0.5)
        parts[#parts + 1] = string.format(text("STATUS_XP"), percentage)
    end
    frame.statusText:SetText(table.concat(parts, "  "))
    if xpMax and xpMax > 0 and xp then
        local currentXP = math.max(0, math.min(xpMax, xp))
        frame.xpBar:Show()
        frame.xpBar:SetMinMaxValues(0, xpMax)
        frame.xpBar:SetValue(currentXP)
        local rested = tonumber(char.rested) or 0
        local pct = math.floor(math.max(0, rested / xpMax) * 100 + 0.5)
        if rested > 0 then
            local barWidth = XP_WIDTH
            local restedWidth = math.min(rested, xpMax - currentXP) / xpMax * barWidth
            if frame.restedSegment and restedWidth > 0 then
                frame.restedSegment:ClearAllPoints()
                frame.restedSegment:SetPoint("LEFT", frame.xpBar, "LEFT", currentXP / xpMax * barWidth, 0)
                frame.restedSegment:SetWidth(restedWidth)
                frame.restedSegment:Show()
            elseif frame.restedSegment then frame.restedSegment:Hide() end
            frame.restedText:SetText(string.format(text("STATUS_RESTED"), pct))
            frame.restedText:Show()
        else
            if frame.restedSegment then frame.restedSegment:Hide() end
            frame.restedText:SetText("")
            frame.restedText:Hide()
        end
    else
        frame.xpBar:Hide()
        frame.restedText:Hide()
        if frame.restedSegment then frame.restedSegment:Hide() end
    end
end

function Main:_renderTab(key)
    if not self.content or inCombat() then return end
    for index, tab in ipairs(self.tabs) do
        local button = self.tabButtons[tab]
        if button.label then
            local color = tab == key and Theme.colors.gold or Theme.colors.textDim
            button.label:SetTextColor(color[1], color[2], color[3], 1)
        end
        if tab == key and PanelTemplates_SetTab then pcall(PanelTemplates_SetTab, self.frame, index) end
    end
    for other, panel in pairs(self.panels) do
        if other ~= key then panel:Hide() end
    end
    local module = self.modules[key]
    if not module then
        self.empty:SetData(emptyData(key))
        self.empty:Show()
        return
    end
    self.empty:Hide()
    local panel = self.panels[key]
    if not panel then
        panel = W.TryCreateFrame("Frame", nil, self.content)
        panel:SetAllPoints(self.content)
        self.panels[key] = panel
        self.built[key] = safeCall(key .. ":Build", module.Build, module, panel)
    end
    panel:Show()
    if self.built[key] then safeCall(key .. ":Refresh", module.Refresh, module) end
end

local function savePosition(frame)
    if inCombat() then return end
    local data = windowData()
    if type(frame.GetPoint) == "function" then
        local ok, point, _, _, x, y = pcall(frame.GetPoint, frame, 1)
        if ok and point then data.point, data.x, data.y = point, x or 0, y or 0 end
    end
end

-- Fondo oscuro con filete dorado, como el interior del Diario de mazmorras.
local function buildParchment(inset)
    local colors = Theme.colors
    local parchment = W.TryCreateFrame("Frame", nil, inset, "BackdropTemplate")
    parchment:SetPoint("TOPLEFT", inset, "TOPLEFT", 2, -2)
    parchment:SetPoint("BOTTOMRIGHT", inset, "BOTTOMRIGHT", -2, 2)
    W.SetBackdrop(parchment, colors.background, colors.borderDim)
    local content = W.TryCreateFrame("Frame", nil, parchment)
    content:SetPoint("TOPLEFT", parchment, "TOPLEFT", 10, -10)
    content:SetPoint("BOTTOMRIGHT", parchment, "BOTTOMRIGHT", -10, 10)
    return content
end

local function buildClose(frame)
    local close = frame.CloseButton
    if not close then
        close = W.TryCreateFrame("Button", nil, frame, "UIPanelCloseButton")
        if close.allrounderTemplate then
            close:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -2, -2)
        else
            close:SetSize(22, 22)
            close:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -4, -4)
            W.SetBackdrop(close, Theme.colors.card, Theme.colors.border)
            local label = W.CreateText(close, "normal", Theme.colors.gold)
            label:SetPoint("CENTER", close, "CENTER", 0, 0)
            label:SetText("X")
        end
    end
    close:SetScript("OnClick", AR.Log:Wrap("UI:Close", function() Main:Close() end))
    frame.closeButton = close
    return close
end

local function buildGear(frame)
    local gear = W.CreateIconButton(frame, "Interface\\Buttons\\UI-OptionsButton", 20, nil, function()
        if type(AR.UI.OpenSettings) == "function" then AR.UI.OpenSettings() end
    end)
    gear:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -30, -2)
    gear:HookScript("OnEnter", AR.Log:Wrap("UI:GearTooltip", function(self)
        if not inCombat() then W.ShowTooltip(self, text("SETTINGS")) end
    end))
    frame.settingsButton = gear
    return gear
end

-- Usa lo que traiga la plantilla nativa y crea a mano solo lo que falte.
local function buildChrome(frame)
    if frame.SetTitle then
        frame:SetTitle("AllRounder")
    elseif frame.TitleText then
        frame.TitleText:SetText("AllRounder")
    else
        W.SetBackdrop(frame, Theme.colors.background, Theme.colors.border)
        frame.title = W.CreateText(frame, "title", Theme.colors.gold)
        frame.title:SetPoint("TOP", frame, "TOP", 0, -7)
        frame.title:SetText("AllRounder")
    end
    if frame.SetPortraitToAsset then
        frame:SetPortraitToAsset(Theme.mediaIcon)
    else
        frame.portrait = frame:CreateTexture(nil, "OVERLAY")
        frame.portrait:SetSize(54, 54)
        frame.portrait:SetPoint("TOPLEFT", frame, "TOPLEFT", 6, -2)
        frame.portrait:SetTexture(Theme.mediaIcon)
    end
    if ButtonFrameTemplate_HideButtonBar then pcall(ButtonFrameTemplate_HideButtonBar, frame) end
    buildClose(frame)
    local gear = buildGear(frame)

    local drag = frame.TitleContainer
    if not drag then
        drag = W.TryCreateFrame("Frame", nil, frame)
        drag:SetPoint("TOPLEFT", frame, "TOPLEFT", 60, -1)
        drag:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -56, -1)
        drag:SetHeight(24)
    end
    drag:EnableMouse(true)
    drag:RegisterForDrag("LeftButton")
    drag:SetScript("OnDragStart", AR.Log:Wrap("UI:MoveStart", function()
        if not inCombat() then frame:StartMoving() end
    end))
    drag:SetScript("OnDragStop", AR.Log:Wrap("UI:MoveStop", function()
        frame:StopMovingOrSizing()
        savePosition(frame)
    end))
    frame.dragArea = drag
    -- La zona de arrastre cubre la barra de título y se queda con los clics de lo que tenga debajo.
    gear:SetFrameLevel(drag:GetFrameLevel() + 1)
end

local function buildStatus(frame)
    local status = W.TryCreateFrame("Frame", nil, frame)
    status:SetPoint("TOPLEFT", frame, "TOPLEFT", 70, -28)
    status:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -14, -28)
    status:SetHeight(28)
    frame.statusText = W.CreateText(status, "small", Theme.colors.textDim)
    frame.statusText:SetPoint("LEFT", status, "LEFT", 0, 0)
    local bar = W.CreateStatusBar(status, Theme.colors.xp, 8)
    bar:SetWidth(XP_WIDTH)
    bar:SetPoint("LEFT", frame.statusText, "RIGHT", 12, 0)
    local background = bar:CreateTexture(nil, "BACKGROUND")
    background:SetAllPoints(bar)
    background:SetColorTexture(unpack(Theme.colors.wood))
    frame.xpBar = bar
    frame.restedSegment = bar:CreateTexture(nil, "BORDER")
    frame.restedSegment:SetColorTexture(unpack(Theme.colors.rested))
    frame.restedSegment:SetHeight(8)
    frame.restedSegment:Hide()
    frame.restedText = W.CreateText(status, "small", Theme.colors.text)
    frame.restedText:SetPoint("LEFT", bar, "RIGHT", 10, 0)
end

local function buildTabs(frame)
    Main.tabButtons = {}
    local previous
    for index, key in ipairs(Main.tabs) do
        local tab = W.TryCreateFrame("Button", "AllRounderFrameTab" .. index, frame, "PanelTabButtonTemplate")
        local native = tab.allrounderTemplate ~= nil
        local label = text("TAB_" .. string.upper(key))
        tab:SetID(index)
        if native then
            tab:SetHeight(24)
            W.SetButtonText(tab, label)
            if PanelTemplates_TabResize then pcall(PanelTemplates_TabResize, tab, 0) end
            if (tab:GetWidth() or 0) <= 0 then tab:SetWidth(120) end
        else
            tab:SetSize(140, 30)
            W.SetBackdrop(tab, Theme.colors.card, Theme.colors.borderDim)
            tab.label = W.CreateText(tab, "normal", Theme.colors.textDim)
            tab.label:SetPoint("CENTER", tab, "CENTER", 0, 0)
            tab.label:SetText(label)
        end
        if previous then
            tab:SetPoint("TOPLEFT", previous, "TOPRIGHT", native and -15 or 3, 0)
        else
            tab:SetPoint("TOPLEFT", frame, "BOTTOMLEFT", 12, 2)
        end
        tab:SetScript("OnClick", AR.Log:Wrap("UI:Tab", function() Main:SetTab(key) end))
        previous = tab
        Main.tabButtons[key] = tab
    end
    if PanelTemplates_SetNumTabs then pcall(PanelTemplates_SetNumTabs, frame, #Main.tabs) end
end

function Main:RefreshLanguage()
    if not self.tabButtons then return end
    for _, key in ipairs(self.tabs) do
        local button = self.tabButtons[key]
        local label = text("TAB_" .. string.upper(key))
        if button.allrounderTemplate then
            W.SetButtonText(button, label)
            if PanelTemplates_TabResize then pcall(PanelTemplates_TabResize, button, 0) end
        elseif button.label then
            button.label:SetText(label)
        end
    end
    self:Refresh()
end

function Main:_create()
    if self.frame or inCombat() then return self.frame end
    local frame = W.TryCreateFrame("Frame", "AllRounderFrame", UIParent,
        { "ButtonFrameTemplate", "PortraitFrameTemplate", "BackdropTemplate" })
    if not frame then return nil end
    self.frame = frame
    frame:Hide()
    frame:SetSize(864, 572)
    frame:SetFrameStrata("HIGH")
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    buildChrome(frame)
    buildStatus(frame)

    local inset = frame.Inset or W.TryCreateFrame("Frame", nil, frame)
    inset:ClearAllPoints()
    inset:SetPoint("TOPLEFT", frame, "TOPLEFT", 6, -60)
    inset:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -6, 6)
    self.content = buildParchment(inset)
    self.empty = W.CreateEmptyState(self.content)
    self.empty:SetAllPoints(self.content)
    buildTabs(frame)
    if type(UISpecialFrames) == "table" then table.insert(UISpecialFrames, "AllRounderFrame") end

    local data = windowData()
    data.point, data.x, data.y = data.point or "CENTER", data.x or 0, data.y or 0
    frame:SetScale(AR.Settings:Get("general.scale") or 1)
    frame:ClearAllPoints()
    frame:SetPoint(data.point, UIParent, data.point, data.x, data.y)
    for _, key in ipairs(self.tabs) do
        if key == data.tab then self.selected = key end
    end
    data.tab = self.selected
    setupStatus(frame)
    return frame
end

function Main:RegisterTab(key, module)
    if type(key) == "string" and type(module) == "table" then self.modules[key] = module end
end

function Main:Open()
    if inCombat() then self.pending = true; return end
    local frame = self:_create()
    if not frame then return end
    frame:Show()
    setupStatus(frame)
    self:_renderTab(self.selected)
end

function Main:Close()
    if inCombat() then self.pending = false; return end
    if self.frame then self.frame:Hide() end
end

function Main:Toggle()
    if inCombat() then
        self.pending = not (self.pending == nil and self:IsShown() or self.pending)
        return
    end
    if self:IsShown() then self:Close() else self:Open() end
end

function Main:IsShown()
    return self.frame and self.frame.IsShown and self.frame:IsShown() or false
end

function Main:SetTab(key)
    for _, candidate in ipairs(self.tabs) do
        if candidate == key then
            self.selected = key
            windowData().tab = key
            if not inCombat() then self:_renderTab(key) end
            return true
        end
    end
    return false
end

function Main:Refresh()
    if not self:IsShown() or inCombat() then return end
    setupStatus(self.frame)
    self:_renderTab(self.selected)
end

function Main:ResetPosition()
    if inCombat() then self.resetPending = true; return end
    local data = windowData()
    data.point, data.x, data.y = "CENTER", 0, 0
    if self.frame then
        self.frame:ClearAllPoints()
        self.frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    end
end

AR.UI.Toggle = function() Main:Toggle() end

local pendingScale
local function applyScale(value)
    if inCombat() then pendingScale = value; return end
    if Main.frame then Main.frame:SetScale(value) end
end
AR.Settings:Define({ key = "general.scale", type = "number", min = 0.7, max = 1.3, step = 0.05, percent = true, default = 1, section = "general", label = "SCALE", order = 3, apply = applyScale })

AR.Events:On("PLAYER_REGEN_ENABLED", function()
    if Main.resetPending then Main.resetPending = false; Main:ResetPosition() end
    if pendingScale then local scale = pendingScale; pendingScale = nil; applyScale(scale) end
    if Main.pending ~= nil then
        local pending = Main.pending
        Main.pending = nil
        if pending then Main:Open() else Main:Close() end
    end
    Main:Refresh()
end)
AR.StateManager:OnChange(function()
    if Main:IsShown() and not inCombat() then Main:Refresh() end
end)
