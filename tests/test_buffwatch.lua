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

-- Espíritu divino: avisa si lo conoce y no lo lleva; el rezo también lo apaga.
C_Spell.GetSpellName = function(id)
    return ({ [429959] = "Well Rested", [14752] = "Divine Spirit", [27681] = "Prayer of Spirit" })[id]
end
AR.State.char.class = "PRIEST"
local known = {}
AR.State.spells.isKnown = function(id) return known[id] == true end
local function classBuff(index)
    for _, entry in ipairs(buffs:Items(AR.State)) do
        if entry.key == "class" .. index then return entry end
    end
end
AR.State.auras = {}
known[14752] = true
assert(classBuff(3) and classBuff(3).name == "Divine Spirit", "sin Espíritu divino avisa si lo conoce")
AR.State.auras = { { spellId = 14752, name = "Divine Spirit" } }
assert(classBuff(3) == nil, "con Espíritu divino no avisa")
known[14752] = nil
assert(classBuff(3) == nil, "sin conocer Espíritu divino no avisa")
AR.State.auras = {}
known[27681] = true
assert(classBuff(3) and classBuff(3).name == "Prayer of Spirit", "con el rezo conocido avisa")
AR.State.auras = { { spellId = 27681, name = "Prayer of Spirit" } }
assert(classBuff(3) == nil, "llevar solo el rezo apaga el aviso")
known[14752] = true
assert(classBuff(3) == nil, "conocer el hechizo y llevar el rezo tampoco avisa")

-- Descansando en una ciudad no se muestra nada; en el saco de dormir sí.
AR.State.char.resting = true
AR.Nap.bagRest = nil
buffs:Refresh()
assert(not buffs.frame or not buffs.frame:IsShown(), "descansando en una ciudad no se muestra")
AR.Nap.bagRest = true
buffs:Refresh()
assert(buffs.frame and buffs.frame:IsShown(), "en el saco de dormir sigue mostrándose")
AR.Nap.bagRest = nil
AR.State.char.resting = false

-- En la barra secundaria de Uniframe: iconos pequeños en una línea, con la cuenta atrás a la derecha.
buffs.docked = true
AR.State.auras = {}
buffs:Refresh()
local shown, width = #buffs.frame.items, 0
for _, entry in ipairs(buffs.frame.items) do width = width + 32 + (entry.missing and 0 or 34) end
assert(shown > 0 and buffs.frame:GetHeight() == 28 and buffs.frame:GetWidth() == width - 4, "alto de una línea")
buffs.docked = false
