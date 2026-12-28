local mock = dofile("tests/wowmock.lua")
AllRounderDB = nil
local AR = mock.loadAddon("AllRounder")
mock.now = 100
mock.event("ADDON_LOADED", "AllRounder")
mock.event("PLAYER_LOGIN")
local nap = AR.Nap
assert(nap and AR.Settings:Get("screen.nap") == true, "la siesta viene activada")
-- El módulo lee GetTime: el reloj simulado y el del estado van juntos.
local function setTime(value)
    mock.now, AR.State.now = value, value
end
AR.State.char.level = 30
setTime(100)
AR.State.auras = {}

-- Un hechizo distinto no abre la sesión.
mock.event("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-1", 12345)
assert(nap.session == nil, "un hechizo distinto no abre la sesión")

-- Desenrollar el saco abre la sesión con 3 × 63 s hasta el descanso completo y 0/3, encima del centro.
mock.event("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-2", 429961)
assert(nap.bagRest, "el descanso viene del saco")
local status = nap:Status(100)
assert(status and status.remaining == 189 and status.stacks == 0 and not status.done, "abre con 189 s y 0 cargas")
assert(nap.frame:IsShown() and nap.frame.text.text == string.format(AR.L.NAP_STATUS, "3:09", 0, 3))
assert(nap.frame.point[1] == "CENTER" and nap.frame.point[2] == UIParent and nap.frame.point[5] > 0, "por defecto, encima del centro")

-- Al subir a 1 carga (evento de auras real) la cuenta se reinicia; sin applications cuenta como una carga.
setTime(130)
C_UnitAuras.GetAuraDataByIndex = function(_, index)
    if index == 1 then return { spellId = 429959, name = "Well Rested", expirationTime = 3000, applications = 1 } end
end
mock.event("UNIT_AURA", "player")
mock.flushTimers()
assert(AR.State.auras[1].applications == 1, "las auras guardan sus cargas")
status = nap:Status(130)
assert(status.stacks == 1 and status.remaining == 126, "cada carga recalcula lo que falta")
assert(nap.frame.text.text == string.format(AR.L.NAP_STATUS, "2:06", 1, 3))
AR.State.auras = { { spellId = 429959, expirationTime = 3000 } }
assert(nap:Status(130).stacks == 1, "sin cargas explícitas cuenta como una")

-- A las 3 cargas queda completa, avisa y se quita a los 10 s.
setTime(200)
AR.State.auras = { { spellId = 429959, expirationTime = 6000, applications = 3 } }
nap:Update(200)
status = nap:Status(200)
assert(status.done and status.stacks == 3 and nap.frame.text.text == AR.L.NAP_COMPLETE, "las 3 cargas completan la siesta")
nap:Update(209)
assert(nap.session, "el aviso de siesta completa dura 10 s")
nap:Update(210)
assert(not nap.session and not nap.frame:IsShown(), "a los 10 s termina")

-- Si el cliente no avisa de las cargas nuevas, se cuentan por tiempo y no se abandona la sesión.
AR.State.auras = {}
setTime(300)
mock.event("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-3", 429961)
nap:Update(368)
assert(nap.session, "68 s sin carga visible sigue la sesión")
status = nap:Status(368)
assert(status.stacks == 1 and status.remaining == 121, "cuenta la carga por tiempo y sigue la cuenta atrás total")
nap:Update(488)
assert(nap.session and not nap.session.complete and nap:Status(488).stacks == 2, "a los 188 s faltan 1 s y van 2 cargas")
nap:Update(489)
assert(nap.session.complete and nap.frame.text.text == AR.L.NAP_COMPLETE, "a los 189 s queda completa aunque no se vea el aura")
nap:Update(499)
assert(not nap.session, "y el aviso se quita a los 10 s")

-- Entrar en combate la termina.
AR.State.auras = {}
setTime(3000)
mock.event("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-5", 429961)
assert(nap.session, "la sesión está abierta")
mock.event("PLAYER_REGEN_DISABLED")
assert(not nap.session and not nap.frame:IsShown(), "en combate se quita")
mock.event("PLAYER_REGEN_ENABLED")

-- Dejar de descansar la termina pasados 20 s desde el inicio.
setTime(4000)
mock.event("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-6", 429961)
setTime(4010)
mock.event("PLAYER_UPDATE_RESTING")
assert(nap.session, "los primeros 20 s no cuentan")
setTime(4021)
mock.event("PLAYER_UPDATE_RESTING")
assert(not nap.session and not nap.frame:IsShown(), "dejar de descansar la termina")

local resting = IsResting
IsResting = function() return true end
setTime(5000)
mock.event("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-7", 429961)
setTime(5030)
mock.event("PLAYER_UPDATE_RESTING")
assert(nap.session, "descansando sigue la sesión")
nap:Stop()
IsResting = resting

-- Con el ajuste desactivado no se muestra nada.
AR.State.auras = {}
AR.Settings:Set("screen.nap", false)
setTime(6000)
mock.event("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-8", 429961)
assert(not nap.session and not nap.frame:IsShown(), "el ajuste apagado no abre la sesión")
AR.Settings:Set("screen.nap", true)
assert(AR.Modules:Status().nap.state == "enabled")
