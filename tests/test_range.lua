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

