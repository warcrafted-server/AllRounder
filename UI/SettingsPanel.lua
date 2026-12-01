local ADDON, AR = ...
local W, Theme = AR.UI.Widgets, AR.UI.Theme
local Panel = { rows = {}, headers = {}, pending = false }
AR.UI.SettingsPanel = Panel
Panel.previewListeners = {}
function Panel:RegisterPreview(fn)
    self.previewListeners[#self.previewListeners + 1] = fn
    if self.frame then fn(self.frame:IsShown()) end
end
local function preview(value)
    for _, fn in ipairs(Panel.previewListeners) do pcall(fn, value) end
end

local function inCombat()
    if AR.State and AR.State.inCombat then return true end
    if AR.Compat:has("InCombatLockdown") then
        local ok, value = AR.Compat:call(InCombatLockdown)
        return ok and value == true
    end
    return false
end

local function formatValue(definition, value)
    if definition.percent then return string.format("%d%%", math.floor(value * 100 + 0.5)) end
    return tostring(value)
end

local function setValue(row, value)
    local definition = row.definition
    if definition.type == "toggle" then
        row.control:SetChecked(value == true)
    elseif definition.type == "number" then
        row.value:SetText(formatValue(definition, value))
    elseif definition.type == "choice" then
        local label = definition.valueLabels and definition.valueLabels[value]
        W.SetButtonText(row.control, label and AR.L[label] or tostring(value))
    end
end

local function makeRow(parent, definition)
    local row = { definition = definition }
    row.frame = W.TryCreateFrame("Frame", nil, parent)
    row.frame:SetHeight(30)
    row.label = W.CreateText(row.frame, "normal", Theme.colors.text)
    row.label:SetPoint("LEFT", row.frame, "LEFT", 0, 0)
    row.label:SetText(AR.L[definition.label])
    if definition.type == "toggle" then
        row.control = W.CreateCheckButton(row.frame, "", AR.Settings:Get(definition.key), function(value)
            AR.Settings:Set(definition.key, value)
        end)
        row.control:ClearAllPoints()
        row.control:SetPoint("LEFT", row.frame, "LEFT", 0, 0)
        row.label:ClearAllPoints()
        row.label:SetPoint("LEFT", row.control, "RIGHT", 4, 0)
        row.control.label:SetText("")
    elseif definition.type == "number" then
        row.label:SetPoint("LEFT", row.frame, "LEFT", 0, 0)
        row.value = W.CreateText(row.frame, "small", Theme.colors.textDim)
        row.value:SetJustifyH("RIGHT")
        row.value:SetWidth(52)
        row.value:SetPoint("RIGHT", row.frame, "RIGHT", -58, 0)
        row.minus = W.CreateButton(row.frame, "-", 24, 24, function()
            AR.Settings:Set(definition.key, math.max(definition.min or -math.huge, AR.Settings:Get(definition.key) - (definition.step or 1)))
        end)
        row.minus:SetPoint("RIGHT", row.frame, "RIGHT", -30, 0)
        row.plus = W.CreateButton(row.frame, "+", 24, 24, function()
            AR.Settings:Set(definition.key, math.min(definition.max or math.huge, AR.Settings:Get(definition.key) + (definition.step or 1)))
        end)
        row.plus:SetPoint("RIGHT", row.frame, "RIGHT", 0, 0)
    elseif definition.type == "choice" then
        row.control = W.CreateButton(row.frame, "", 132, 24, function()
            local values, current = definition.values, AR.Settings:Get(definition.key)
            for index, value in ipairs(values) do
                if value == current then AR.Settings:Set(definition.key, values[index % #values + 1]); return end
            end
            if values[1] then AR.Settings:Set(definition.key, values[1]) end
        end)
        row.control:SetPoint("RIGHT", row.frame, "RIGHT", 0, 0)
    end
    setValue(row, AR.Settings:Get(definition.key))
    return row
end

local function create()
    if Panel.frame or inCombat() then return Panel.frame end
    local frame = W.TryCreateFrame("Frame", "AllRounderSettingsFrame", UIParent, "BackdropTemplate")
    if not frame then return nil end
    Panel.frame = frame
    frame:SetScript("OnShow", function() preview(true) end)
    frame:SetScript("OnHide", function() preview(false) end)
    frame:Hide()
    frame:SetWidth(420)
    frame:SetFrameStrata("DIALOG")
    frame:SetClampedToScreen(true)
    frame:SetMovable(true)
    frame:EnableMouse(true)
    W.SetBackdrop(frame, Theme.colors.background, Theme.colors.border)
    frame.title = W.CreateText(frame, "title", Theme.colors.gold)
    frame.title:SetPoint("TOP", frame, "TOP", 0, -8)
    frame.title:SetText(AR.L.SETTINGS_TITLE)
    frame.title:SetJustifyH("CENTER")
    local close = W.CreateButton(frame, "X", 22, 22, function() Panel:Close() end)
    close.combatSafe = true
    close:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -4, -4)
    local drag = W.TryCreateFrame("Frame", nil, frame)
    drag:SetPoint("TOPLEFT", frame, "TOPLEFT", 30, 0)
    drag:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -30, 0)
    drag:SetHeight(30)
    drag:EnableMouse(true)
    drag:RegisterForDrag("LeftButton")
    drag:SetScript("OnDragStart", function() if not inCombat() then frame:StartMoving() end end)
    drag:SetScript("OnDragStop", function() frame:StopMovingOrSizing() end)
    Panel.content = W.TryCreateFrame("Frame", nil, frame)
    Panel.content:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -36)
    Panel.content:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -16, -36)

    local definitions, sections = AR.Settings:List(), {}
    for _, definition in ipairs(definitions) do
        if not definition.hidden then
            local section = definition.section or "general"
            if not sections[section] then
                sections[section] = { rows = {} }
                sections[section].header = W.CreateText(Panel.content, "small", Theme.colors.gold)
                sections[section].header:SetText(AR.L["SETTINGS_SECTION_" .. string.upper(section)])
            end
            local row = makeRow(Panel.content, definition)
            sections[section].rows[#sections[section].rows + 1] = row
            Panel.rows[definition.key] = row
        end
    end
    Panel.sections = sections
    Panel.reposition = W.CreateButton(Panel.content, AR.L.REPOSITION, 96, 24, function()
        if inCombat() then return end
        if AR.UI.Main then AR.UI.Main:ResetPosition() end
        if AR.MinimapButton then AR.MinimapButton:Reset() end
        if AR.Screen then AR.Screen:ResetAll() end
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    end)
    if type(UISpecialFrames) == "table" then table.insert(UISpecialFrames, "AllRounderSettingsFrame") end
    return frame
end

function Panel:Refresh()
    if inCombat() then self.refreshPending = true; return end
    if not self.frame then return end
    self.frame.title:SetText(AR.L.SETTINGS_TITLE)
    local y = 0
    local sectionNames = {}
    for section in pairs(self.sections) do sectionNames[#sectionNames + 1] = section end
    table.sort(sectionNames)
    for _, section in ipairs(sectionNames) do
        local group = self.sections[section]
        group.header:ClearAllPoints()
        group.header:SetPoint("TOPLEFT", self.content, "TOPLEFT", 0, -y)
        group.header:SetText(AR.L["SETTINGS_SECTION_" .. string.upper(section)])
        y = y + 22
        for _, row in ipairs(group.rows) do
            row.frame:ClearAllPoints()
            row.frame:SetPoint("TOPLEFT", self.content, "TOPLEFT", 0, -y)
            row.frame:SetPoint("TOPRIGHT", self.content, "TOPRIGHT", 0, -y)
            row.label:SetText(AR.L[row.definition.label])
            setValue(row, AR.Settings:Get(row.definition.key))
            y = y + 30
        end
        if section == "general" then
            self.reposition:ClearAllPoints()
            self.reposition:SetPoint("TOPRIGHT", self.content, "TOPRIGHT", 0, -y)
            self.reposition:Show()
            W.SetButtonText(self.reposition, AR.L.REPOSITION)
            y = y + 34
        end
    end
    self.content:SetHeight(y)
    self.frame:SetHeight(48 + y + 14)
end

function Panel:Open()
    if inCombat() then self.pending = true; return end
    local frame = create()
    if not frame then return end
    self.pending = false
    self:Refresh()
    frame:ClearAllPoints()
    frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    frame:Show()
end

-- Cerrar se permite en combate: el panel es un marco propio sin partes protegidas.
function Panel:Close()
    self.pending = false
    if self.frame then self.frame:Hide() end
end

function Panel:Toggle()
    if self.frame and self.frame:IsShown() then self:Close(); return end
    if inCombat() then self.pending = not self.pending; return end
    self:Open()
end

AR.UI.OpenSettings = function() Panel:Toggle() end
AR.Settings:OnChange(function(key)
    if key == "general.language" then
        AR.SetLocale()
        if AR.UI.Main then AR.UI.Main:RefreshLanguage() end
    end
    if not inCombat() then Panel:Refresh() else Panel.refreshPending = true end
end)
AR.Events:On("PLAYER_REGEN_ENABLED", function()
    if Panel.pending then Panel.pending = false; Panel:Open() end
    if Panel.refreshPending then Panel.refreshPending = false; Panel:Refresh() end
end)
