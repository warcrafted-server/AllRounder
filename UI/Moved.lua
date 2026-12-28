local ADDON, AR = ...

-- Aviso de que las profesiones están en su propio addon. Sale una vez por cuenta, tanto si actualizas como si instalas por primera
-- vez, y se puede volver a abrir desde las opciones. Un addon no puede abrir enlaces: se copia el nombre que hay que buscar.
local NAME = "ProfessionWise"
local WAIT = 6 -- segundos tras entrar: antes el juego aún está cargando la interfaz
local frame, pending, fighting

local function loaded(name)
    return C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded(name)
end

local function build()
    frame = CreateFrame("Frame", "AllRounderMovedFrame", UIParent, "ButtonFrameTemplate")
    frame:SetPoint("CENTER", 0, 120)
    frame:SetFrameStrata("DIALOG")
    frame:SetToplevel(true)
    frame:EnableMouse(true)
    frame:SetMovable(true)
    frame:SetClampedToScreen(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
    if _G.ButtonFrameTemplate_HidePortrait then _G.ButtonFrameTemplate_HidePortrait(frame) end
    if _G.ButtonFrameTemplate_HideButtonBar then _G.ButtonFrameTemplate_HideButtonBar(frame) end
    if frame.Inset then frame.Inset:Hide() end
    if frame.SetTitle then frame:SetTitle("AllRounder") end

    local icon = frame:CreateTexture(nil, "ARTWORK")
    icon:SetTexture("Interface\\AddOns\\" .. ADDON .. "\\Media\\ProfessionWise")
    icon:SetSize(64, 64)
    icon:SetPoint("TOP", 0, -36)
    frame.heading = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    frame.heading:SetPoint("TOPLEFT", 22, -110)
    frame.heading:SetPoint("TOPRIGHT", -22, -110)
    frame.text = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    frame.text:SetPoint("TOPLEFT", frame.heading, "BOTTOMLEFT", 0, -10)
    frame.text:SetPoint("TOPRIGHT", frame.heading, "BOTTOMRIGHT", 0, -10)
    frame.text:SetSpacing(3)

    frame.ask = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    frame.ask:SetPoint("BOTTOMLEFT", 22, 102)
    frame.ask:SetPoint("BOTTOMRIGHT", -22, 102)
    -- No se queda el teclado al salir: el jugador puede estar andando.
    local box = CreateFrame("EditBox", nil, frame, "InputBoxTemplate")
    box:SetSize(190, 22)
    box:SetPoint("BOTTOM", 3, 74)
    box:SetAutoFocus(false)
    box:SetJustifyH("CENTER")
    box:SetScript("OnEscapePressed", function() frame:Hide() end)
    box:SetScript("OnTextChanged", function(self, user) if user then self:SetText(NAME) self:HighlightText() end end)
    box:SetScript("OnMouseUp", function(self) self:SetFocus() self:HighlightText() end)
    box:SetScript("OnEditFocusLost", function(self) self:HighlightText(0, 0) end)
    box:SetScript("OnKeyDown", function(_, key)
        if key == "C" and (IsControlKeyDown() or IsMetaKeyDown()) then frame.hint:SetText(AR.L.MOVED_COPIED) end
    end)
    frame.box = box
    frame.hint = frame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    frame.hint:SetPoint("BOTTOM", 0, 54)

    frame.close = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
    frame.close:SetSize(120, 22)
    frame.close:SetPoint("BOTTOM", 0, 18)
    frame.close:SetScript("OnClick", function() frame:Hide() end)
    -- Si lo cierra un combate, el jugador no ha llegado a leerlo.
    frame:SetScript("OnHide", function() if not fighting then AllRounderDB.movedSeen = true end end)
    table.insert(UISpecialFrames, "AllRounderMovedFrame")
end

function AR.UI.OpenMoved()
    if not frame then build() end
    local L, installed = AR.L, loaded(NAME) or loaded(NAME .. "Dev")
    frame:SetSize(420, installed and 260 or 330)
    frame.heading:SetText(L.MOVED_HEADING)
    frame.text:SetText(L.MOVED_TEXT .. (installed and "\n\n" .. L.MOVED_INSTALLED or ""))
    frame.ask:SetText(L.MOVED_ASK)
    frame.hint:SetText(L.MOVED_HINT)
    frame.close:SetText(L.MOVED_CLOSE)
    frame.box:SetText(NAME)
    frame.box:SetCursorPosition(0)
    frame.ask:SetShown(not installed)
    frame.box:SetShown(not installed)
    frame.hint:SetShown(not installed)
    frame:Show()
    return frame
end

local function try()
    if not pending or AR.Screen.InCombat() or IsInInstance() then return end
    pending = false
    AR.UI.OpenMoved()
end

AR.Events:On("PLAYER_ENTERING_WORLD", function()
    if AllRounderDB.movedSeen then return end
    pending = true
    C_Timer.After(WAIT, try)
end)
AR.Events:On("PLAYER_REGEN_DISABLED", function()
    fighting = true
    if frame and frame:IsShown() then
        pending = not AllRounderDB.movedSeen
        frame:Hide()
    end
end)
AR.Events:On("PLAYER_REGEN_ENABLED", function()
    fighting = false
    try()
end)
