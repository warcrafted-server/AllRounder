local ADDON, AR = ...

-- Elementos en pantalla fuera de la ventana: se arrastran, guardan su posición y «Recolocar» los devuelve
-- a su sitio por defecto (que se calcula al aplicarlo, p. ej. encima del marco del jugador).
AR.Screen = { elements = {} }
local Screen = AR.Screen

local function inCombat()
    if AR.State and AR.State.inCombat then return true end
    if type(InCombatLockdown) == "function" then
        local ok, value = pcall(InCombatLockdown)
        return ok and value == true
    end
    return false
end
Screen.InCombat = inCombat

local function positions()
    AllRounderDB = type(AllRounderDB) == "table" and AllRounderDB or {}
    AllRounderDB.positions = type(AllRounderDB.positions) == "table" and AllRounderDB.positions or {}
    return AllRounderDB.positions
end

function Screen:Apply(key)
    local element = self.elements[key]
    if not element or not element.frame then return end
    local saved = positions()[key]
    element.frame:ClearAllPoints()
    if type(saved) == "table" and saved.point then
        element.frame:SetPoint(saved.point, UIParent, saved.point, tonumber(saved.x) or 0, tonumber(saved.y) or 0)
    else
        element.default(element.frame)
    end
end

-- default(frame) coloca el elemento en su sitio por defecto. Con opts.combatDrag se puede arrastrar
-- también en combate (solo marcos no protegidos que únicamente se ven en combate, como la amenaza).
function Screen:Register(key, frame, default, opts)
    local combatDrag = type(opts) == "table" and opts.combatDrag
    self.elements[key] = { frame = frame, default = default }
    frame:SetMovable(true)
    frame:SetClampedToScreen(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", function(self)
        if combatDrag or not inCombat() then self:StartMoving() end
    end)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        -- El ancla puede seguir siendo otro marco (p. ej. el del objetivo): se guarda la esquina
        -- superior izquierda respecto a la pantalla, que es como Apply la vuelve a poner.
        local left, top = self:GetLeft(), self:GetTop()
        if left and top then
            local ratio = UIParent:GetEffectiveScale() / self:GetEffectiveScale()
            positions()[key] = { point = "TOPLEFT", x = left - (UIParent:GetLeft() or 0) * ratio, y = top - UIParent:GetTop() * ratio }
        end
    end)
    self:Apply(key)
end

function Screen:ResetAll()
    if inCombat() then return false end
    for key in pairs(self.elements) do
        positions()[key] = nil
        self:Apply(key)
    end
    return true
end

-- Colocar: todos los elementos a la vista, con datos de muestra, y un cartel para terminar.
local note
local function buildNote()
    note = AR.UI.Widgets.TryCreateFrame("Frame", nil, UIParent, "BackdropTemplate")
    note:SetSize(360, 84)
    note:SetPoint("TOP", UIParent, "TOP", 0, -120)
    note:SetFrameStrata("DIALOG")
    AR.UI.Widgets.SetBackdrop(note, AR.UI.Theme.colors.background, AR.UI.Theme.colors.border)
    note.text = AR.UI.Widgets.CreateText(note, "normal", AR.UI.Theme.colors.text)
    note.text:SetPoint("TOP", note, "TOP", 0, -14)
    note.done = AR.UI.Widgets.CreateButton(note, "", 120, 22, function() Screen:SetPreview(false) end)
    note.done:SetPoint("BOTTOM", note, "BOTTOM", 0, 12)
end

function Screen:SetPreview(value)
    value = value and not inCombat() or false
    if self.preview == value then return end
    self.preview = value
    if value and not note then buildNote() end
    if note then
        note.text:SetText(AR.L.OPT_PREVIEW_NOTE)
        AR.UI.Widgets.SetButtonText(note.done, AR.L.OPT_PREVIEW_DONE)
        if value then note:Show() else note:Hide() end
    end
    AR.Fire("PREVIEW_CHANGED", value)
end

AR.Events:On("PLAYER_REGEN_DISABLED", function() Screen:SetPreview(false) end)
