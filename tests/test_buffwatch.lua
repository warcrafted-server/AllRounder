local mock = dofile("tests/wowmock.lua")
AllRounderDB = nil
C_Spell.GetSpellName = function(id) return id == 429959 and "Well Rested" or nil end
C_Spell.GetSpellTexture = function(id) return "icon-" .. id end
local count, cooldown = 1, nil
C_Item.GetItemCount = function(id) return id == 211527 and count or 0 end
C_Container.GetItemCooldown = function(id)
    if id == 211527 and cooldown then return cooldown[1], cooldown[2] end
    return 0, 0
end
local AR = mock.loadAddon("AllRounder")
mock.now = 100
mock.event("ADDON_LOADED", "AllRounder")
mock.event("PLAYER_LOGIN")
local buffs = AR.BuffWatch
AR.State.char.level, AR.State.char.resting = 30, false
AR.State.now = 100
AR.State.auras = {}
local function rested()
    for _, item in ipairs(buffs:Items(AR.State)) do
        if item.key == "rested" then return item end
    end
end

-- Con el saco en la bolsa, nivel 30 y sin el beneficio, sale el aviso.
local item = rested()
assert(item and item.missing and item.icon == "icon-429959" and item.name == AR.L.BUFF_RESTED, "sin Bien descansado sale el aviso")

-- Con el beneficio no avisa; solo cuando caduca en 10 minutos o menos.
AR.State.auras = { { spellId = 429959, name = "Well Rested", expirationTime = 1100, applications = 3 } }
assert(rested() == nil, "con 1000 s restantes no avisa")
AR.State.auras = { { spellId = 429959, expirationTime = 400, applications = 3 } }
item = rested()
assert(item and item.remaining == 300 and not item.missing, "con 300 s avisa con cuenta atrás")

-- Con menos de 3 cargas también avisa si caduca: cada carga nueva dura 2 h, así que no es la siesta en curso.
AR.State.auras = { { spellId = 429959, expirationTime = 400, applications = 2 } }
item = rested()
assert(item and item.remaining == 300, "con 2 cargas a punto de caducar avisa")
AR.State.auras = { { spellId = 429959, expirationTime = 400 } }
assert(rested() and rested().remaining == 300, "sin cargas explícitas también avisa")

-- Sin el objeto no avisa.
AR.State.auras = {}
count = 0
assert(rested() == nil, "sin el saco no avisa")

-- Al nivel 60 no avisa.
count = 1
AR.State.char.level = 60
assert(rested() == nil, "al nivel 60 no avisa")
AR.State.char.level = 30

-- Con el saco en reutilización no avisa; si no se puede saber, se considera disponible.
cooldown = { 50, 3600 }
assert(rested() == nil, "en reutilización no avisa")
cooldown = { 50, 10 }
assert(rested() and rested().missing, "fuera de reutilización vuelve el aviso")
cooldown = nil
C_Container.GetItemCooldown = function() error("no disponible") end
assert(rested() and rested().missing, "si no se puede saber la reutilización, se considera disponible")

-- La lectura real de auras guarda las cargas.
C_UnitAuras.GetAuraDataByIndex = function(_, index)
    if index == 1 then return { spellId = 429959, name = "Well Rested", expirationTime = 400, applications = 3 } end
end
mock.event("UNIT_AURA", "player")
mock.flushTimers()
assert(AR.State.auras[1] and AR.State.auras[1].applications == 3, "las auras guardan sus cargas")
item = rested()
assert(item and item.remaining == 300, "con las cargas reales avisa al caducar")

-- El aviso sale en pantalla.
buffs:Refresh()
local frame = buffs.frame
local found = false
for _, entry in ipairs(frame.items or {}) do
    if entry.key == "rested" and entry.remaining then found = true end
end
assert(frame:IsShown() and found, "el aviso se pinta con el resto")
