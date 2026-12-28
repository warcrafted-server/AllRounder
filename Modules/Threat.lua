local ADDON, AR = ...
local Threat = { secret = nil, rows = 0, warned = false }
AR.Threat = Threat

local units = { "player", "pet", "party1", "party2", "party3", "party4" }
local colors = { aggro = { 0.9, 0.18, 0.16 }, high = { 1, 0.55, 0.12 }, safe = { 0.25, 0.78, 0.35 }, neutral = { 0.58, 0.62, 0.68 }, number = { 1, 0.82, 0 } }
local FADE_SPELL = 586
local FADE_GCD = 1.5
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
local function spellName(id)
    local spellApi = rawget(_G, "C_Spell")
    local fn = spellApi and spellApi.GetSpellName or rawget(_G, "GetSpellInfo")
    if type(fn) ~= "function" then return nil end
    local ok, value = pcall(fn, id)
    if ok then return value end
end
-- El sacerdote conoce Desvanecer si tiene el 586 o cualquier rango del mismo nombre.
local function knowsFade()
    local char = AR.State and AR.State.char or {}
    if char.class ~= "PRIEST" then return false end
    local isKnown = AR.State.spells and AR.State.spells.isKnown
    if type(isKnown) ~= "function" then return false end
    local name = spellName(FADE_SPELL)
    local ids = { FADE_SPELL }
    for _, spell in ipairs(AR.Data and AR.Data.classSpells and AR.Data.classSpells.PRIEST or {}) do
        if name and spell.name and (spell.name.en == name or spell.name.es == name) then ids[#ids + 1] = spell.id end
    end
    for _, id in ipairs(ids) do
        local ok, known = pcall(isKnown, id)
        if ok and known == true then return true end
    end
    return false
end
local function field(tbl, key)
    local ok, value = pcall(function() return tbl[key] end)
    if ok then return value end
end
local function clock()
    local ok, value = api("GetTime")
    local fine, seconds = pcall(tonumber, value)
    if ok and fine and seconds then return seconds end
    return tonumber(AR.State and AR.State.now) or 0
end
-- Desvanecer listo: sin hechizo, sin datos legibles o en reutilización no se muestra.
local function fadeReady()
    if not knowsFade() then return false end
    local spellApi = rawget(_G, "C_Spell")
    local fn = spellApi and spellApi.GetSpellCooldown
    local ok, first, second
    if type(fn) == "function" then
        ok, first, second = pcall(fn, FADE_SPELL)
        if not ok then return false end
        if type(first) == "table" then
            first, second = field(first, "startTime"), field(first, "duration")
        end
    else
        fn = rawget(_G, "GetSpellCooldown")
        if type(fn) ~= "function" then return false end
        ok, first, second = pcall(fn, FADE_SPELL)
        if not ok then return false end
    end
    if secret(first) or secret(second) then return false end
    local fine, ready = pcall(function()
        local start, duration = tonumber(first), tonumber(second)
        if not start or not duration then return false end
        if duration <= FADE_GCD or start <= 0 then return true end
        return start + duration <= clock()
    end)
    return fine and ready == true
end
local function hideFade()
    if numberFrame and numberFrame.fade then numberFrame.fade:Hide() end
    if frame and frame.fade then frame.fade:Hide() end
end
local function exists(unit)
    local ok, value = api("UnitExists", unit)
    return ok and value == true
end
local function name(unit)
    local ok, value = api("UnitName", unit)
    if ok then return value end
end
-- Junto al marco del objetivo, a su derecha: se mira a la vez que la vida del enemigo y no tapa
-- el centro de la pantalla.
local ROW_HEIGHT = 14
local keepOnScreen
local TOOLTIP_BORDER = { 0.6, 0.6, 0.6, 1 }
local function defaultPosition(target)
    local anchor = rawget(_G, "TargetFrame")
    if anchor then
        target:SetPoint("TOPLEFT", anchor, "TOPRIGHT", -4, -6)
    else
        target:SetPoint("CENTER", UIParent, "CENTER", 280, -120)
    end
end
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
    numberFrame.fade = numberFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    numberFrame.fade:SetPoint("LEFT", numberFrame, "RIGHT", 6, 0)
    numberFrame.fade:SetTextColor(colors.number[1], colors.number[2], colors.number[3])
    numberFrame.fade:SetText(AR.L.THREAT_FADE)
    numberFrame.fade:Hide()
    local font = rawget(_G, "STANDARD_TEXT_FONT")
    if font and numberFrame.text.SetFont then pcall(numberFrame.text.SetFont, numberFrame.text, font, 22, "OUTLINE") end
    AR.Screen:Register("threatNumber", numberFrame, defaultNumberPosition, { combatDrag = true })
    numberFrame:Hide()
    Threat.numberFrame = numberFrame
end
local function hide()
    if frame then frame:Hide() end
    if numberFrame then numberFrame:Hide() end
    hideFade()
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
    frame:SetSize(190, 54); frame:SetFrameStrata("MEDIUM")
    -- Fondo, borde y fuentes de los tooltips del juego, como la barra secundaria.
    if frame.SetBackdrop then
        frame:SetBackdrop({
            bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            tile = true, tileSize = 16, edgeSize = 16,
            insets = { left = 4, right = 4, top = 4, bottom = 4 },
        })
        frame:SetBackdropColor(0.09, 0.09, 0.19, 0.85)
        frame:SetBackdropBorderColor(0.6, 0.6, 0.6, 1)
    end
    frame.title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    frame.title:SetPoint("TOPLEFT", frame, "TOPLEFT", 9, -8); frame.title:SetText(AR.L.THREAT_TITLE)
    frame.enemy = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    frame.enemy:SetPoint("LEFT", frame.title, "RIGHT", 6, 0)
    frame.enemy:SetPoint("RIGHT", frame, "RIGHT", -9, 0)
    frame.enemy:SetJustifyH("LEFT"); frame.enemy:SetWordWrap(false)
    frame.fade = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    frame.fade:SetTextColor(unpack(colors.number))
    frame.fade:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -9, -8)
    frame.fade:SetText(AR.L.THREAT_FADE)
    frame.fade:Hide()
    frame.rows = {}
    -- El sitio por defecto ha cambiado (junto al objetivo): se olvida una vez el guardado antes.
    AllRounderDB = type(AllRounderDB) == "table" and AllRounderDB or {}
    if not AllRounderDB.threatBesideTarget then
        AllRounderDB.threatBesideTarget = true
        if type(AllRounderDB.positions) == "table" then AllRounderDB.positions.threat = nil end
    end
    -- Arrastrarlo guardaba la distancia al marco del objetivo como si fuera a la pantalla.
    if not AllRounderDB.threatDragFix then
        AllRounderDB.threatDragFix = true
        local positions = AllRounderDB.positions
        if type(positions) == "table" then positions.threat = nil; positions.threatNumber = nil end
    end
    AR.Screen:Register("threat", frame, defaultPosition, { combatDrag = true })
    frame:Hide()
    Threat.frame = frame
    return frame
end
-- Si el marco del objetivo está fuera de la pantalla (otro addon lo esconde o lo mueve), el
-- cuadro anclado a él también: entonces vuelve al sitio de antes, a la derecha del centro.
function keepOnScreen()
    if AR.Screen.InCombat() then return end
    local left, top = frame:GetLeft(), frame:GetTop()
    local width, height = UIParent:GetWidth(), UIParent:GetHeight()
    local off = not left or not top or left < -10 or top < 20 or left > width - 20 or top > height + 10
    local target = rawget(_G, "TargetFrame")
    local _, relative = frame:GetPoint(1)
    if off or (relative == target and target and not target:IsVisible()) then
        frame:ClearAllPoints()
        frame:SetPoint("CENTER", UIParent, "CENTER", 280, -120)
    end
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
    -- Barra como las de vida de Blizzard, con el nombre y el porcentaje encima.
    local row = CreateFrame("Frame", nil, frame); row:SetSize(172, ROW_HEIGHT)
    row.bar = AR.UI.Widgets.CreateStatusBar(row, colors.neutral, ROW_HEIGHT)
    row.bar:SetMinMaxValues(0, 100); row.bar:SetAllPoints(row)
    row.back = row.bar:CreateTexture(nil, "BACKGROUND")
    row.back:SetAllPoints(row.bar); row.back:SetColorTexture(0, 0, 0, 0.5)
    row.label = row.bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); row.label:SetPoint("LEFT", row.bar, "LEFT", 4, 0)
    row.mark = row.bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); row.mark:SetTextColor(1, 0.25, 0.2)
    row.mark:SetPoint("LEFT", row.label, "RIGHT", 6, 0)
    row.percent = row.bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); row.percent:SetJustifyH("RIGHT")
    row.percent:SetPoint("RIGHT", row.bar, "RIGHT", -4, 0)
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
        local row = rowAt(i); row:ClearAllPoints(); row:SetPoint("TOPLEFT", frame, "TOPLEFT", 9, -24 - (i - 1) * (ROW_HEIGHT + 2)); row:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -9, -24 - (i - 1) * (ROW_HEIGHT + 2))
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
    frame:SetHeight(32 + #rows * (ROW_HEIGHT + 2)); frame:SetScale(AR.Settings:Get("threat.scale") or 1)
    local showWarning = warning and others and not hidden
    setBorder(showWarning and colors.aggro or TOOLTIP_BORDER)
    if showWarning and not self.warned and AR.Settings:Get("threat.sound") and rawget(_G, "SOUNDKIT") and SOUNDKIT.RAID_WARNING and type(PlaySound) == "function" then pcall(PlaySound, SOUNDKIT.RAID_WARNING) end
    self.warned = showWarning
    local style = AR.Settings:Get("threat.style")
    if style == "bars" then numberFrame:Hide() else updateNumber(own, hidden, showWarning) end
    if style == "number" then frame:Hide() else frame:Show(); keepOnScreen() end
    local fade = showWarning and fadeReady()
    if fade and style ~= "bars" and not numberFrame:IsShown() then fade = false end
    if numberFrame.fade then
        if fade and style ~= "bars" then numberFrame.fade:Show() else numberFrame.fade:Hide() end
    end
    if frame.fade then
        if fade and style == "bars" then frame.fade:Show() else frame.fade:Hide() end
    end
end
function Threat:Diagnostics()
    local info = { available = AR.Compat:has("UnitDetailedThreatSituation"), secret = self.secret, rows = self.rows }
    if frame then
        info.shown, info.visible = frame:IsShown(), frame:IsVisible()
        info.left, info.top, info.scale = frame:GetLeft(), frame:GetTop(), frame:GetEffectiveScale()
        local point, relative, relativePoint, x, y = frame:GetPoint(1)
        info.point = tostring(point) .. " " .. tostring(relative and relative.GetName and relative:GetName() or relative)
            .. " " .. tostring(relativePoint) .. " " .. tostring(x) .. "," .. tostring(y)
    end
    info.combat = AR.Screen.InCombat()
    local _, enemy = collect()
    info.enemy = enemy
    if enemy then
        local ok, tanking, status, scaled, raw = api("UnitDetailedThreatSituation", "player", enemy)
        info.raw = tostring(ok) .. " " .. type(tanking) .. " " .. type(status) .. " " .. type(scaled) .. " " .. type(raw)
    end
    local target = rawget(_G, "TargetFrame")
    if target then info.targetFrame = { shown = target:IsShown(), left = target:GetLeft(), top = target:GetTop() } end
    return info
end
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
AR.Listen("PREVIEW_CHANGED", function(value) preview=value; Threat:Refresh() end)
