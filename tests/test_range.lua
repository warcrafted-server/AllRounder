local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
mock.event("PLAYER_LOGIN")

local evaluate = AR.Range.Evaluate
local result = evaluate({ max = 40, min = 0, inRange = true }, {})
assert(result.state == "ready" and AR.Range.Format(result) == "In range")
result = evaluate({ max = 40, min = 8, inRange = false }, { { max = 5, min = 0, inRange = true } })
assert(result.state == "close" and AR.Range.Format(result) == "Too close: move away")
result = evaluate({ max = 30, min = 0, inRange = false }, { { max = 30, inRange = false }, { max = 40, inRange = true } })
assert(result.low == 0 and result.high == 10 and AR.Range.Format(result) == "Move closer: less than 10 m")
result = evaluate({ max = 30, min = 0, inRange = false }, { { max = 40, inRange = false }, { max = 50, inRange = true } })
assert(result.low == 10 and result.high == 20 and AR.Range.Format(result) == "Move closer: 10-20 m")
result = evaluate({ max = 30, min = 0, inRange = false }, { { max = 40, inRange = false } })
assert(result.low == 10 and result.high == nil and AR.Range.Format(result) == "Move closer: more than 10 m")
result = evaluate({ max = 40, min = 0, inRange = false }, {})
assert(result.low == 0 and AR.Range.Format(result) == "Out of range")
assert(evaluate(nil, {}) == nil and evaluate({ max = 40, inRange = nil }, {}) == nil)

AR.State.char.class = "HUNTER"
AR.State.spells.isKnown = function(id) return id == 75 end
AR.Data.classSpells.HUNTER = { { id = 75, rank = 1, name = { en = "Shoot", es = "Disparo" } } }
C_Spell.GetSpellName = function(id) return id == 75 and "Shoot" end
C_Spell.GetSpellInfo = function(id) if id == 75 then return { minRange = 0, maxRange = 40 } end end
C_Spell.IsSpellInRange = function() return true end
C_Item.IsItemInRange = function() return false end
mock.targetExists, mock.targetAttack, mock.targetDead = true, true, false
AR.Range:Refresh()
assert(AR.Range.frame:IsShown() and AR.Range.frame.text.text == "In range")
AR.Settings:Set("screen.rangeReady", false)
AR.Range:Refresh()
assert(not AR.Range.frame:IsShown(), "oculta listo si se desactiva")
AR.Settings:Set("screen.rangeReady", true)
AR.Settings:Set("screen.range", false)
AR.Range:Refresh()
assert(not AR.Range.frame:IsShown(), "oculto al desactivar")
AR.Settings:Set("screen.range", true)
mock.targetExists = false
AR.Range:Refresh()
assert(not AR.Range.frame:IsShown(), "oculto sin objetivo")
mock.targetExists = true

local oldSecret = issecretvalue
issecretvalue = function(value) return value == "secret" end
C_Spell.IsSpellInRange = function() return "secret" end
AR.Range:Refresh()
assert(not AR.Range.frame:IsShown(), "valor secreto ignorado")
local diag = AR.Range:Probe()
assert(diag.target == true and diag.combat == false and #diag.refs > 0)
local sawSecret = false
for _, ref in ipairs(diag.refs) do if ref.kind == "spell" and ref.result == "secreto" then sawSecret = true end end
assert(sawSecret, "Probe clasifica valor secreto")
issecretvalue = oldSecret

-- Sin que el cliente dé Disparo automático como conocido, el cazador sigue teniendo contador.
AR.State.spells.isKnown = function() return false end
C_Spell.IsSpellInRange = function() return true end
mock.event("SPELLS_CHANGED")
AR.Range:Refresh()
assert(AR.Range.frame:IsShown(), "Disparo automático sin isKnown")

-- De cada alcance se consulta un solo hechizo; el diagnóstico, todos.
AR.Data.classSpells.HUNTER = { { id = 75, rank = 1, name = { en = "Shoot" } }, { id = 1 }, { id = 2 }, { id = 3 } }
AR.State.spells.isKnown = function() return true end
C_Spell.GetSpellInfo = function(id) return { minRange = 0, maxRange = id == 75 and 40 or 30 } end
local calls = 0
C_Spell.IsSpellInRange = function() calls = calls + 1; return true end
mock.event("SPELLS_CHANGED")
AR.Range:Refresh()
assert(calls == 2, "principal y un hechizo por alcance: " .. calls)
calls = 0
AR.Range:Probe()
assert(calls == 4, "el diagnóstico consulta todos: " .. calls)

-- Los hechizos que no son de ataque (mascota, curas) no cuentan.
AR.Data.classSpells.HUNTER = { { id = 75, rank = 1, name = { en = "Shoot" } }, { id = 136 } }
C_Spell.IsSpellHarmful = function(id) return id ~= 136 end
mock.event("SPELLS_CHANGED")
calls = 0
AR.Range:Probe()
assert(calls == 1, "solo el ataque principal: " .. calls)

-- Muestra de calibración: se guarda con su etiqueta y como máximo 30.
for index = 1, 31 do AR.Range:Sample("m" .. index) end
local sample, count = AR.Range:Sample("lejos")
assert(count == 30 and AllRounderDB.rangeLog[30].label == "lejos" and sample.text)

-- Muestras reales de un cazador (2026-11-28): qué objetos y hechizos responden «sí» en cada sitio.
AR.Settings:Set("screen.rangeReady", true)
AR.Data.classSpells.HUNTER = { { id = 75, rank = 1, name = { en = "Shoot" } }, { id = 14260 }, { id = 2974 },
    { id = 1978 }, { id = 1130 } }
C_Spell.IsSpellHarmful = function() return true end
C_Spell.GetSpellInfo = function(id)
    local ranges = { [75] = { 8, 35 }, [14260] = { 0, 0 }, [2974] = { 0, 0 }, [1978] = { 8, 35 }, [1130] = { 0, 100 } }
    local range = ranges[id]
    return range and { minRange = range[1], maxRange = range[2] }
end
local items = { [3912] = 5, [9606] = 10, [4559] = 15, [1191] = 20, [835] = 30, [1399] = 35, [4945] = 40 }
local function at(melee, shot, reach)
    C_Spell.IsSpellInRange = function(id)
        if id == 14260 or id == 1130 then return true end
        if id == 2974 then return melee end
        return shot
    end
    C_Item.IsItemInRange = function(id) return items[id] >= reach end
    AR.Range:Refresh()
    return AR.Range.frame.text.text
end
mock.event("SPELLS_CHANGED")
assert(at(true, false, 5) == AR.L.RANGE_CLOSE, "pegado")
assert(at(false, false, 10) == AR.L.RANGE_CLOSE, "zona muerta")
assert(at(false, true, 10) == AR.L.RANGE_READY, "a tiro")
assert(at(false, false, 40) == string.format(AR.L.RANGE_NEAR_UNDER, 5), "justo fuera")
assert(at(false, false, 41) == string.format(AR.L.RANGE_NEAR_OVER, 5), "lejos")

