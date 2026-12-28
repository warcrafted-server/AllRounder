local mock = dofile("tests/wowmock.lua")
local AR = {}
assert(loadfile("Core/LazyData.lua"))("AllRounder", AR)

local formato = [=[
local ADDON, AR = ...
AR.Data = AR.Data or {}
local t = {}
do local function bloque()
  t[10] = "{ name = { es = \"Misión\", en = \"Quest\" }, lvl = 5 }"
  t[20] = "{ name = { es = \"Otra\" } }"
end bloque() end
AR.Data.quests = AR.LazyTable(t)
]=]
assert(loadstring(formato))("AllRounder", AR)

assert(next(AR.Data.quests) == nil, "la vista no guarda campos propios")
local q = AR.Data.quests[10]
assert(q.name.es == "Misión" and q.name.en == "Quest" and q.lvl == 5, "__index convierte el registro")
assert(AR.Data.quests[10] == q, "la caché devuelve la misma tabla mientras está en uso")
assert(AR.Data.quests[20].name.es == "Otra")
assert(AR.Data.quests[30] == nil, "clave ausente")

collectgarbage("collect")
assert(AR.Data.quests[10] == q, "la caché débil conserva la tabla referenciada")

local total, nombres = 0, {}
for id, entry in AR.DataPairs(AR.Data.quests) do
    total = total + 1
    assert(type(entry) == "table")
    nombres[id] = entry.name.es
end
assert(total == 2 and nombres[10] == "Misión" and nombres[20] == "Otra", "DataPairs recorre la vista")

local suma = 0
for _, value in AR.DataPairs({ a = 1, b = 2 }) do suma = suma + value end
assert(suma == 3, "DataPairs se comporta como pairs en tablas normales")
