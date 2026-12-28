local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
mock.event("PLAYER_LOGIN")

-- CVars simuladas: se registran las escrituras y se guardan los valores originales.
local cvars = {
    SoftTargetInteract = "1", SoftTargetIconGameObject = "1", SoftTargetInteractArc = "1",
    SoftTargetInteractOnlyInRange = "1", SoftTargetWorldtextSize = "1", SoftTargetInteractRange = "10",
}
local writes = {}
function GetCVar(name) return cvars[name] end
function SetCVar(name, value)
    writes[#writes + 1] = { name = name, value = tostring(value) }
    cvars[name] = tostring(value)
end

-- Placa simulada: cualquier intento de crear o mover algo en ella o en su UnitFrame falla.
local function guard(target)
    return setmetatable(target, { __index = function(_, key)
        if key == "CreateTexture" or key == "SetParent" or key == "SetPoint" or key == "SetAlpha" then
            error("no se puede tocar la placa: " .. key)
        end
    end })
end
local icon = { atlas = "herb", texture = "Interface\\Icons\\INV_Misc_Herb_07" }
function icon:GetAtlas() return self.atlas end
function icon:GetTexture() return self.texture end
local softTarget = guard({ Icon = icon })
local unitFrame = guard({ SoftTargetFrame = softTarget })
local plate = guard({ UnitFrame = unitFrame })
-- Como en el juego: medir una placa (región restringida) falla.
function plate:GetCenter() error("Can't measure restricted regions") end

local plates = { softinteract = plate }
function C_NamePlate.GetNamePlateForUnit(unit) return plates[unit] end
local guid = "GameObject-0-3-0-1-1234-00001"
function UnitGUID(unit) if unit == "softinteract" then return guid end end

local glow = AR.Glow
assert(AR.Modules:Status().glow.state == "disabled", "desactivado por defecto")

AR.Settings:Set("glow.enabled", true)
assert(AR.Modules:Status().glow.state == "enabled")
assert(cvars.SoftTargetInteract == "3" and cvars.SoftTargetInteractArc == "2", "CVars de objetivo suave")
assert(cvars.SoftTargetInteractOnlyInRange == "0" and cvars.SoftTargetWorldtextSize == "0")
assert(cvars.SoftTargetIconGameObject == "1" and cvars.SoftTargetInteractRange == "30", "icono y alcance por defecto")
local saved = AllRounderDB.glowSaved
assert(saved and saved.SoftTargetInteract == "1" and saved.SoftTargetInteractRange == "10", "originales guardados")

AR.Settings:Set("glow.hideIcon", true)
assert(cvars.SoftTargetIconGameObject == "0", "ocultar el icono se aplica al momento")
assert(AllRounderDB.glowSaved.SoftTargetIconGameObject == "1", "los originales se guardan una sola vez")
AR.Settings:Set("glow.hideIcon", false)

glow:Refresh()
local f = glow.frame
assert(f and f:IsShown() and f.parent == UIParent, "el marco propio se muestra sobre UIParent")
assert(f.strata == "LOW" or f.strata == "BACKGROUND", "estrato bajo")
assert(f.point[1] == "CENTER" and f.point[2] == plate and f.point[3] == "CENTER", "anclado al centro de la placa sin medirla")
assert(glow.kind == "herb" and math.abs(f.alpha - 0.6) < 0.001, "tipo deducido y brillo")
local texture = glow.textures[1]
assert(#glow.textures == 2 and texture.texture == "Interface\\Cooldown\\star4" and texture.blend == "ADD", "textura del destello")
assert(glow.textures[1].width == 72 and glow.textures[2].width == 44, "tamaños 72 y 44")

guid = "Creature-0-3-0-1-1234-00001"
glow:Refresh()
assert(not f:IsShown(), "un GUID que no es GameObject no destella")
guid = "GameObject-0-3-0-1-1234-00001"
glow:Refresh()
assert(f:IsShown())

-- En combate se oculta y no se escribe ninguna CVar.
local oldLockdown = InCombatLockdown
InCombatLockdown = function() return true end
mock.event("PLAYER_REGEN_DISABLED")
assert(not f:IsShown(), "se oculta al entrar en combate")
local count = #writes
AR.Settings:Set("glow.hideIcon", true)
glow:Refresh()
assert(#writes == count, "en combate no se escriben CVars")
assert(not f:IsShown())
InCombatLockdown = oldLockdown
mock.event("PLAYER_REGEN_ENABLED")
assert(cvars.SoftTargetIconGameObject == "0", "al salir de combate se aplica lo pendiente")
assert(f:IsShown())
AR.Settings:Set("glow.hideIcon", false)

-- Un tipo desactivado no destella, aunque el objeto sea de ese tipo.
AR.Settings:Set("glow.herb", false)
assert(not f:IsShown(), "planta desactivada")
AR.Settings:Set("glow.herb", true)
assert(f:IsShown())

-- Ocultar el icono del juego se hace por CVar, sin tocar la placa.
AR.Settings:Set("glow.hideIcon", true)
assert(cvars.SoftTargetIconGameObject == "0", "el icono del juego se oculta por CVar")
icon.atlas, icon.texture = nil, nil
glow:Refresh()
assert(f:IsShown() and glow.kind == "any", "sin icono vale cualquier GameObject con tipos activos")
icon.atlas, icon.texture = "mine", "Interface\\Icons\\trade_mining"
glow:Refresh()
assert(glow.kind == "ore", "mena detectada por el icono")
AR.Settings:Set("glow.ore", false)
assert(not f:IsShown(), "mena desactivada")
AR.Settings:Set("glow.ore", true)
AR.Settings:Set("glow.hideIcon", false)
assert(cvars.SoftTargetIconGameObject == "1")

-- El brillo se aplica al marco propio.
AR.Settings:Set("glow.brightness", 1)
assert(math.abs(f.alpha - 1) < 0.001)
AR.Settings:Set("glow.brightness", 0.6)

-- Desactivar restaura las CVars originales y borra las guardadas.
AR.Settings:Set("glow.enabled", false)
assert(not f:IsShown())
assert(cvars.SoftTargetInteract == "1" and cvars.SoftTargetInteractRange == "10", "alcance original restaurado")
assert(cvars.SoftTargetIconGameObject == "1" and cvars.SoftTargetInteractArc == "1")
assert(AllRounderDB.glowSaved == nil, "las CVars guardadas se borran")

-- FarmAdvisor con su destello activo impide activar el nuestro.
C_AddOns.IsAddOnLoaded = function(name) return name == "FarmAdvisor" end
FarmAdvisorDB = { options = { nodeGlow = true } }
count = #writes
AR.Settings:Set("glow.enabled", true)
assert(AR.Modules:Status().glow.state == "enabled")
assert(#writes == count and not f:IsShown(), "no se activa ni escribe CVars con FarmAdvisor")
assert(AllRounderDB.glowSaved == nil)
local warned = false
for _, entry in ipairs(AllRounderDB.log) do
    if type(entry.msg) == "string" and entry.msg:find(AR.L.GLOW_CONFLICT, 1, true) then warned = true end
end
assert(warned, "avisa una vez del conflicto con FarmAdvisor")
AR.Settings:Set("glow.enabled", false)
FarmAdvisorDB = nil
C_AddOns.IsAddOnLoaded = function() return false end

-- Diagnóstico: sección glow con placa, tipo, icono, GUID y CVars.
AR.Settings:Set("glow.enabled", true)
glow:Refresh()
local diag = AR.Diag:Run()
assert(diag.glow and diag.glow.enabled == true and diag.glow.plate == true, "diagnóstico de la placa")
assert(diag.glow.kind == "ore" and diag.glow.atlas == "mine" and diag.glow.texture == "Interface\\Icons\\trade_mining")
assert(diag.glow.guid == "GameObject" and diag.glow.cvars.SoftTargetInteract == "3", "GUID y CVars en el diagnóstico")
