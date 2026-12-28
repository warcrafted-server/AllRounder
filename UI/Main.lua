local ADDON, AR = ...
AR.UI = AR.UI or {}

local W, Theme = AR.UI.Widgets, AR.UI.Theme
local XP_WIDTH = 150
local Main = { tabs = { "now", "class", "dungeons", "collect" }, modules = {}, views = { collect = { "collect", "library" } }, built = {}, panels = {}, selected = "now" }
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

-- Vista elegida de una pestaña (la actual si no se dice otra). Las pestañas con una sola vista usan su clave.
function Main:ActiveView(tab)
    tab = tab or self.selected
    local views = self.views[tab]
    if not views then return tab end
    local saved = windowData().views
    local chosen = type(saved) == "table" and saved[tab]
    for _, view in ipairs(views) do
        if view == chosen then return view end
    end
    return views[1]
end

function Main:ActiveModule()
    return self.modules[self:ActiveView()]
end

-- Botones de las vistas, a la derecha de la línea de estado: solo en las pestañas con más de una.
local VIEW_GAP = 4
function Main:_renderViews(tab, active)
    local views = self.views[tab] or {}
    local count = #views > 1 and #views or 0
    local width = count == 2 and 160 or 104
    self.viewButtons = self.viewButtons or {}
    for index = 1, math.max(count, #self.viewButtons) do
        local button = self.viewButtons[index]
        if not button and index <= count then
            button = W.CreateButton(self.frame, "", width, 22, function(self)
                Main:SetView(self.tab, self.view)
            end)
            self.viewButtons[index] = button
        end
        if index <= count then
            local view = views[index]
            button.tab, button.view = tab, view
            W.SetButtonText(button, text("VIEW_" .. string.upper(view)))
            button:SetWidth(width)
            button:ClearAllPoints()
            button:SetPoint("TOPRIGHT", self.frame, "TOPRIGHT", -14 - (count - index) * (width + VIEW_GAP), -32)
            if button.LockHighlight then
                if view == active then button:LockHighlight() else button:UnlockHighlight() end
            end
            button:SetAlpha(view == active and 1 or 0.7)
            button:Show()
        elseif button then
            button:Hide()
        end
    end
end

function Main:_renderTab(key)
    if not self.content or inCombat() then return end
    for _, tab in ipairs(self.tabs) do
        self.tabButtons[tab]:SetSelected(tab == key)
    end
    local tabKey = key
    key = self:ActiveView(tabKey)
    self:_renderViews(tabKey, key)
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
    -- Las pestañas rehechas con UI/Native.lua dibujan sus propios paneles sobre el fondo de la ventana.
    if self.parchment then
        if module.native then
            W.SetBackdrop(self.parchment, { 0, 0, 0, 0 }, { 0, 0, 0, 0 })
        else
            W.SetBackdrop(self.parchment, Theme.colors.background, Theme.colors.borderDim)
        end
    end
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
    Main.parchment = parchment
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

-- Pestañas laterales, en columna a la derecha de la ventana, con las mismas piezas que las de la ficha del personaje
-- (CharacterFrameModeTab: 55x60 y los atlas common-sidetab). El icono propio (Media/Tabs/<pestaña>.tga) se usa si
-- está en TAB_ART; si no, uno del juego.
local TAB_WIDTH, TAB_HEIGHT = 55, 60
do
    -- Medidas propias del atlas: estirarlo emborrona el filete del borde.
    local info = C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo("common-sidetab")
    if info and (info.width or 0) > 0 and (info.height or 0) > 0 then TAB_WIDTH, TAB_HEIGHT = info.width, info.height end
end
local TAB_STEP = TAB_HEIGHT - 3
-- Icono dentro del filete, como en las pestañas del juego.
local TAB_ICON = math.floor(TAB_WIDTH * 0.66 + 0.5)

-- La máscara del juego recorta el icono con el bisel de la pestaña.
local function sideTabMask(tab, icon)
    if not (tab.CreateMaskTexture and icon.AddMaskTexture and C_Texture and C_Texture.GetAtlasInfo
        and C_Texture.GetAtlasInfo("common-sidetab-mask")) then return end
    local mask = tab:CreateMaskTexture()
    mask:SetAllPoints(tab)
    mask:SetAtlas("common-sidetab-mask")
    icon:AddMaskTexture(mask)
end
-- Los originales están en tools/arte/pestanas/.
local TAB_ART = { now = true, dungeons = true, class = true }
local TAB_FALLBACK = {
    now = "Interface\\Icons\\INV_Misc_PocketWatch_01", dungeons = "Interface\\Icons\\INV_Misc_Key_14",
    class = "Interface\\Icons\\INV_Misc_Book_11", collect = "Interface\\Icons\\Ability_Mount_RidingHorse",
    diary = "Interface\\Icons\\INV_Misc_Map_01",
}
local function tabIcon(key)
    if TAB_ART[key] then return "Interface\\AddOns\\" .. ADDON .. "\\Media\\Tabs\\" .. key end
    return TAB_FALLBACK[key]
end

local function atlasTexture(parent, layer, atlas, sublevel)
    local texture = parent:CreateTexture(nil, layer, nil, sublevel)
    texture:SetSize(TAB_WIDTH, TAB_HEIGHT)
    texture:SetPoint("CENTER", parent, "CENTER", 0, 0)
    if texture.SetAtlas then pcall(texture.SetAtlas, texture, atlas) end
    return texture
end

local function sideTab(frame, index, key)
    local tab = W.TryCreateFrame("Button", "AllRounderFrameTab" .. index, frame)
    tab:SetSize(TAB_WIDTH, TAB_HEIGHT)
    tab:SetID(index)
    tab.background = atlasTexture(tab, "BACKGROUND", "common-sidetab")
    tab.icon = tab:CreateTexture(nil, "ARTWORK")
    tab.icon:SetSize(TAB_ICON, TAB_ICON)
    tab.icon:SetPoint("CENTER", tab, "CENTER", 0, 0)
    tab.icon:SetTexture(tabIcon(key))
    if not TAB_ART[key] then tab.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93) end
    sideTabMask(tab, tab.icon)
    tab.selected = atlasTexture(tab, "OVERLAY", "common-sidetab-selected")
    tab.selected:Hide()
    local highlight = atlasTexture(tab, "HIGHLIGHT", "common-sidetab-hover")
    highlight:SetBlendMode("ADD")
    function tab:SetSelected(value)
        if value then self.selected:Show() else self.selected:Hide() end
    end
    tab:SetScript("OnEnter", function(self)
        if not GameTooltip or inCombat() then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(self.tooltip or "", 1, 1, 1)
        GameTooltip:Show()
    end)
    tab:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
    return tab
end

local function buildTabs(frame)
    Main.tabButtons = {}
    for index, key in ipairs(Main.tabs) do
        local tab = sideTab(frame, index, key)
        tab.tooltip = text("TAB_" .. string.upper(key))
        tab:SetPoint("TOPLEFT", frame, "TOPRIGHT", -4, -40 - (index - 1) * TAB_STEP)
        tab:SetScript("OnClick", AR.Log:Wrap("UI:Tab", function() Main:SetTab(key) end))
        Main.tabButtons[key] = tab
    end
    -- El diario del explorador es una ventana aparte: su pestaña va separada y nunca queda elegida.
    local diary = sideTab(frame, #Main.tabs + 1, "diary")
    diary.tooltip = AR.Campfire.Texts().title
    diary:SetPoint("TOPLEFT", frame, "TOPRIGHT", -4, -60 - #Main.tabs * TAB_STEP)
    diary:SetScript("OnClick", AR.Log:Wrap("UI:Diary", function() AR.CampfireDo.Open(1) end))
end

function Main:RefreshLanguage()
    if not self.tabButtons then return end
    for _, key in ipairs(self.tabs) do
        self.tabButtons[key].tooltip = text("TAB_" .. string.upper(key))
    end
    self:Refresh(true)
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
    -- Con otras ventanas en la misma capa (p. ej. WeHeal) sus hijos se intercalan: la que se
    -- abre o se pulsa pasa entera por delante, y un fondo opaco evita que se vea la de detrás.
    if frame.SetToplevel then frame:SetToplevel(true) end
    frame:HookScript("OnShow", function(self) if self.Raise then self:Raise() end end)
    if frame.CreateTexture then
        local solid = frame:CreateTexture(nil, "BACKGROUND", nil, -8)
        if solid and solid.SetColorTexture then
            solid:SetColorTexture(0.05, 0.04, 0.03, 1)
            solid:SetPoint("TOPLEFT", frame, "TOPLEFT", 2, -2)
            solid:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -2, 2)
        end
    end
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    buildChrome(frame)
    buildStatus(frame)

    local inset = frame.Inset or W.TryCreateFrame("Frame", nil, frame)
    inset:ClearAllPoints()
    inset:SetPoint("TOPLEFT", frame, "TOPLEFT", 6, -60)
    inset:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -6, 6)
    -- El interior lleva el fondo de la ventana de profesiones; los paneles van encima.
    AR.UI.Skin.Background(inset)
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

-- Añade una vista a una pestaña; la primera que se registra es la que sale por defecto.
function Main:RegisterView(tab, view, module)
    if type(tab) ~= "string" or type(view) ~= "string" or type(module) ~= "table" then return end
    self.modules[view] = module
    local views = self.views[tab] or {}
    self.views[tab] = views
    for _, known in ipairs(views) do
        if known == view then return end
    end
    views[#views + 1] = view
end

function Main:RegisterTab(key, module)
    self:RegisterView(key, key, module)
end

function Main:SetView(tab, view)
    for _, known in ipairs(self.views[tab] or {}) do
        if known == view then
            local data = windowData()
            data.views = type(data.views) == "table" and data.views or {}
            data.views[tab] = view
            return self:SetTab(tab)
        end
    end
    return false
end

function Main:Open()
    if inCombat() then self.pending = true; return end
    local frame = self:_create()
    if not frame then return end
    frame:Show()
    setupStatus(frame)
    self:_renderTab(self.selected)
end

-- Cerrar se permite en combate: la ventana es un marco propio sin partes protegidas.
function Main:Close()
    self.pending = nil
    if self.frame then self.frame:Hide() end
end

function Main:Toggle()
    if self:IsShown() then self:Close(); return end
    if inCombat() then self.pending = not self.pending; return end
    self:Open()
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

-- Las vistas con ownRefresh se repintan con sus propios eventos: sin `force` solo se pone al día la cabecera.
function Main:Refresh(force)
    if not self:IsShown() or inCombat() then return end
    setupStatus(self.frame)
    local module = self:ActiveModule()
    if not force and module and module.ownRefresh then return end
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
    Main:Refresh(true)
end)
AR.StateManager:OnChange(function()
    if Main:IsShown() and not inCombat() then Main:Refresh() end
end)
