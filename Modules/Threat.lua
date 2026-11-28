local ADDON, AR = ...
local Threat = { secret = nil, rows = 0, warned = false }
AR.Threat = Threat

local units = { "player", "pet", "party1", "party2", "party3", "party4" }
local colors = { aggro = { 0.9, 0.18, 0.16 }, high = { 1, 0.55, 0.12 }, safe = { 0.25, 0.78, 0.35 }, neutral = { 0.58, 0.62, 0.68 }, number = { 1, 0.82, 0 } }
local frame, numberFrame, preview, active = nil, nil, false, false
local function api(name, ...)
    local fn = rawget(_G, name)
    if type(fn) ~= "function" then return false end
    return pcall(fn, ...)
end
local function secret(value)
    local ok, result = api("issecretvalue", value)
    return ok and result == true
end
local function exists(unit)
    local ok, value = api("UnitExists", unit)
    return ok and value == true
end
local function name(unit)
    local ok, value = api("UnitName", unit)
    if ok then return value end
end
local function defaultPosition(target) target:SetPoint("CENTER", UIParent, "CENTER", 280, -120) end
local function defaultNumberPosition(target)
    local anchor = rawget(_G, "TargetFrame")
    if anchor then
        target:SetPoint("BOTTOM", anchor, "TOPRIGHT", -50, -14)
    else
        target:SetPoint("CENTER", UIParent, "CENTER", 0, 120)
    end
end
local function makeNumber()
    if numberFrame then return end
    numberFrame = CreateFrame("Frame", nil, UIParent)
    numberFrame:SetSize(64, 26); numberFrame:SetFrameStrata("HIGH")
    numberFrame.text = numberFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
    numberFrame.text:SetPoint("CENTER", numberFrame, "CENTER", 0, 0)
    local font = rawget(_G, "STANDARD_TEXT_FONT")
    if font and numberFrame.text.SetFont then pcall(numberFrame.text.SetFont, numberFrame.text, font, 22, "OUTLINE") end
    AR.Screen:Register("threatNumber", numberFrame, defaultNumberPosition)
    numberFrame:Hide()
    Threat.numberFrame = numberFrame
end
local function hide()
    if frame then frame:Hide() end
    if numberFrame then numberFrame:Hide() end
end
local function updateNumber(item, hidden, warning)
    if not item then numberFrame:Hide(); return end
    if not pcall(numberFrame.text.SetFormattedText, numberFrame.text, "%.0f%%", item.scaled) then numberFrame.text:SetText("?") end
    local color = colors.number
    if not hidden then
        if item.tanking == true or warning then color = colors.aggro
        elseif item.scaled >= 80 then color = colors.high end
    end
    numberFrame.text:SetTextColor(unpack(color))
    numberFrame:SetScale(AR.Settings:Get("threat.scale") or 1)
    numberFrame:Show()
end
local function makeFrame()
    if frame then return frame end
    if type(CreateFrame) ~= "function" then return nil end
    frame = AR.UI.Widgets.TryCreateFrame("Frame", nil, UIParent, "BackdropTemplate") or CreateFrame("Frame", nil, UIParent)
    frame:SetSize(220, 54); frame:SetFrameStrata("MEDIUM")
    AR.UI.Widgets.SetBackdrop(frame, { 0, 0, 0, 0.7 }, AR.UI.Theme.colors.border)
    frame.title = AR.UI.Widgets.CreateText(frame, "small", AR.UI.Theme.colors.gold)
    frame.title:SetPoint("TOPLEFT", frame, "TOPLEFT", 8, -6); frame.title:SetText(AR.L.THREAT_TITLE)
    frame.enemy = AR.UI.Widgets.CreateText(frame, "small", AR.UI.Theme.colors.textDim)
    frame.enemy:SetPoint("TOPLEFT", frame.title, "BOTTOMLEFT", 0, -2)
    frame.rows = {}
    AR.Screen:Register("threat", frame, defaultPosition)
    frame:Hide()
    Threat.frame = frame
    return frame
end
-- W.SetBackdrop no hace nada en combate, que es justo cuando se necesita el aviso.
local function setBorder(color)
    if frame.SetBackdropBorderColor then
        pcall(frame.SetBackdropBorderColor, frame, color[1], color[2], color[3], color[4] or 1)
    end
    for _, edge in ipairs(frame.allrounderEdges or {}) do pcall(edge.SetColorTexture, edge, unpack(color)) end
end
local function rowAt(index)
    if frame.rows[index] then return frame.rows[index] end
    local row = CreateFrame("Frame", nil, frame); row:SetSize(204, 20)
    row.bar = AR.UI.Widgets.CreateStatusBar(row, colors.neutral, 7)
    row.bar:SetMinMaxValues(0, 100); row.bar:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 0, 1); row.bar:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", 0, 1)
    row.label = AR.UI.Widgets.CreateText(row, "small", AR.UI.Theme.colors.text); row.label:SetPoint("TOPLEFT", row, "TOPLEFT", 0, 0)
    row.mark = AR.UI.Widgets.CreateText(row, "small", colors.aggro); row.mark:SetPoint("LEFT", row.label, "RIGHT", 6, 0)
    row.percent = AR.UI.Widgets.CreateText(row, "small", AR.UI.Theme.colors.text); row.percent:SetJustifyH("RIGHT"); row.percent:SetPoint("TOPRIGHT", row, "TOPRIGHT", 0, 0)
    frame.rows[index] = row; return row
end
local function collect()
    local enemy
    local can = rawget(_G, "UnitCanAttack")
    if exists("target") and type(can) == "function" then
        local ok, value = pcall(can, "player", "target"); if ok and value == true then enemy = "target" end
    end
    if not enemy and exists("targettarget") and type(can) == "function" then
        local ok, value = pcall(can, "player", "targettarget"); if ok and value == true then enemy = "targettarget" end
    end
    if not enemy then return {}, nil, false end
    local rows, hidden, hasGroup = {}, false, false
    for _, unit in ipairs(units) do
        if exists(unit) then
            if unit ~= "player" then hasGroup = true end
            local ok, tanking, _, scaled = api("UnitDetailedThreatSituation", unit, enemy)
            if ok then
                local secretData = secret(tanking) or secret(scaled)
                if secretData then hidden = true end
                if type(scaled) == "number" then rows[#rows + 1] = { unit = unit, name = unit == "player" and AR.L.THREAT_YOU or name(unit), scaled = scaled, tanking = tanking, secret = secretData } end
            end
        end
    end
    return rows, enemy, hidden, hasGroup
end
local function previewRows()
    return { { unit="player", name=AR.L.THREAT_YOU, scaled=42, tanking=false }, { unit="pet", name=AR.L.THREAT_PET, scaled=76, tanking=false }, { unit="party1", name=AR.L.THREAT_PARTY, scaled=100, tanking=true } }, "target", false, true
end
function Threat:Refresh()
    if not active or AR.Settings:Get("threat.enabled") == false then hide(); return end
    if not frame and not makeFrame() then return end
    makeNumber()
    local rows, enemy, hidden, hasGroup
    if preview then rows, enemy, hidden, hasGroup = previewRows() else rows, enemy, hidden, hasGroup = collect() end
    if not preview and enemy and #rows > 0 and (self.secret == nil or (hidden and not self.secret)) then
        self.secret = hidden
        AR.Log:Info("Threat", hidden and "valores de amenaza secretos" or "valores de amenaza no secretos")
    end
    local others, own = false, nil
    for _, item in ipairs(rows) do if item.unit == "player" then own = item else others = true end end
    if not preview and AR.Settings:Get("threat.view") == "self" then
        rows = { own }
    end
    self.rows = #rows
    if #rows == 0 or (not preview and not enemy) or (not preview and not AR.Settings:Get("threat.solo") and not hasGroup) then hide(); self.warned = false; return end
    if not hidden then
        table.sort(rows, function(a,b)
            if a.tanking ~= b.tanking then return a.tanking == true end
            return a.scaled > b.scaled
        end)
    end
    frame.title:SetText(AR.L.THREAT_TITLE); frame.enemy:SetText(preview and AR.L.THREAT_ENEMY_SAMPLE or name(enemy))
    local warning = false
    local threshold = tonumber(AR.Settings:Get("threat.warn"))
    for i, item in ipairs(rows) do
        local row = rowAt(i); row:ClearAllPoints(); row:SetPoint("TOPLEFT", frame, "TOPLEFT", 8, -34 - (i - 1) * 20); row:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -8, -34 - (i - 1) * 20)
        row.label:SetText(item.name)
        row.mark:SetText(AR.L.THREAT_AGGRO)
        if not hidden and item.tanking == true then row.mark:Show() else row.mark:Hide() end
        local ok = pcall(row.percent.SetFormattedText, row.percent, "%.0f%%", item.scaled)
        if not ok then row.percent:SetText("?") end
        row.bar:SetValue(item.scaled)
        local color = hidden and colors.neutral or (item.tanking == true and colors.aggro or item.scaled >= 80 and colors.high or colors.safe)
        row.bar:SetStatusBarColor(unpack(color)); row:Show()
        if item.unit == "player" and threshold and not hidden and (item.tanking == true or item.scaled >= threshold) then warning = true end
    end
    for i = #rows + 1, #frame.rows do frame.rows[i]:Hide() end
    frame:SetHeight(40 + #rows * 20); frame:SetScale(AR.Settings:Get("threat.scale") or 1)
    local showWarning = warning and others and not hidden
    setBorder(showWarning and colors.aggro or AR.UI.Theme.colors.border)
    if showWarning and not self.warned and AR.Settings:Get("threat.sound") and rawget(_G, "SOUNDKIT") and SOUNDKIT.RAID_WARNING and type(PlaySound) == "function" then pcall(PlaySound, SOUNDKIT.RAID_WARNING) end
    self.warned = showWarning
    local style = AR.Settings:Get("threat.style")
    if style == "bars" then numberFrame:Hide() else updateNumber(own, hidden, showWarning) end
    if style == "number" then frame:Hide() else frame:Show() end
end
function Threat:Diagnostics() return { available = AR.Compat:has("UnitDetailedThreatSituation"), secret = self.secret, rows = self.rows } end
local events = { "UNIT_THREAT_LIST_UPDATE", "UNIT_THREAT_SITUATION_UPDATE", "PLAYER_TARGET_CHANGED", "UNIT_TARGET", "GROUP_ROSTER_UPDATE", "UNIT_PET", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED" }
local driver
local function refresh() Threat:Refresh() end
for _, event in ipairs(events) do AR.Events:On(event, refresh) end
AR.Settings:Define({ key="threat.enabled", type="toggle", default=true, section="threat", label="THREAT_ENABLED", order=1 })
AR.Settings:Define({ key="threat.style", type="choice", default="both", values={"both","bars","number"}, valueLabels={both="THREAT_STYLE_BOTH",bars="THREAT_STYLE_BARS",number="THREAT_STYLE_NUMBER"}, section="threat", label="THREAT_STYLE", order=2 })
AR.Settings:Define({ key="threat.view", type="choice", default="group", values={"group","self"}, valueLabels={group="THREAT_VIEW_GROUP",self="THREAT_VIEW_SELF"}, section="threat", label="THREAT_VIEW", order=3 })
AR.Settings:Define({ key="threat.solo", type="toggle", default=false, section="threat", label="THREAT_SOLO", order=4 })
AR.Settings:Define({ key="threat.warn", type="choice", default="90", values={"off","70","80","90"}, valueLabels={off="THREAT_WARN_OFF",["70"]="THREAT_WARN_70",["80"]="THREAT_WARN_80",["90"]="THREAT_WARN_90"}, section="threat", label="THREAT_WARN", order=5 })
AR.Settings:Define({ key="threat.sound", type="toggle", default=false, section="threat", label="THREAT_SOUND", order=6 })
AR.Settings:Define({ key="threat.scale", type="number", min=0.7, max=1.6, step=0.05, percent=true, default=1, section="threat", label="THREAT_SCALE", order=7 })
AR.Modules:Register("threat", { setting="threat.enabled", requires={"UnitDetailedThreatSituation"}, OnEnable=function()
    makeFrame()
    makeNumber()
    if not driver then driver=CreateFrame("Frame") end
    driver.elapsed=0
    driver:SetScript("OnUpdate", function(_, elapsed)
        if not active or not AR.Screen.InCombat() then return end
        driver.elapsed=driver.elapsed+(elapsed or 0)
        if driver.elapsed>=0.2 then driver.elapsed=0; Threat:Refresh() end
    end)
    active = true
    Threat:Refresh()
end, OnDisable=function()
    active = false
    if driver then driver:SetScript("OnUpdate", nil) end
    hide()
end })
AR.Settings:OnChange(function(key) if key:match("^threat%.") then Threat:Refresh() end end)
if AR.UI.SettingsPanel then AR.UI.SettingsPanel:RegisterPreview(function(value) preview=value; Threat:Refresh() end) end
