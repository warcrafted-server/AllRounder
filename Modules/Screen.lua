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

-- default(frame) coloca el elemento en su sitio por defecto.
function Screen:Register(key, frame, default)
    self.elements[key] = { frame = frame, default = default }
    frame:SetMovable(true)
    frame:SetClampedToScreen(true)
    frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", function(self)
        if not inCombat() then self:StartMoving() end
    end)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local point, _, _, x, y = self:GetPoint(1)
        positions()[key] = { point = point or "CENTER", x = tonumber(x) or 0, y = tonumber(y) or 0 }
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
