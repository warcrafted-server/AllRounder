local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local S = AR.Engine.Sources

local EPS = 0.000000001
local function near(a, b)
    return type(a) == "number" and type(b) == "number" and math.abs(a - b) <= EPS
end

local state = {
    char = { faction = "Alliance" },
    loc = { mapID = 2, x = 0.1, y = 0.1 },
    professions = { { name = "Herrería", skillLine = 171, rank = 100 } },
}

-- Datos falsos: kill, buy, gather y craft del mismo objeto 9000.
local data = {
    itemSources = {
        [9000] = {
            name = { es = "Poción de prueba", en = "Test Potion" },
            drop = { 9101, 9102, 9103, 9104, 9105, 9106, 9107, 9108 },
            pct = { [9101] = 5, [9102] = 90, [9103] = 90, [9104] = 90, [9105] = 90, [9106] = 100, [9107] = 1 },
            seen = { 9101 },
            obj = { 9201, 9202, 9204, 9205 },
            vendor = { 9501 },
        },
    },
    npcs = {
        [9101] = { name = { en = "Observed far" }, side = "A" },
        [9102] = { name = { en = "High far" }, side = "A" },
        [9103] = { name = { en = "Same probability far" }, side = "AH" },
        [9104] = { name = { en = "Near and close" }, side = "A" },
        [9105] = { name = { en = "Near and tie" } },
        [9106] = { name = { en = "Horde only" }, side = "H" },
        [9107] = { name = { en = "Neutral and rare" } },
        -- 9108 no está en npcs: sin bando, vale.
        [9501] = { name = { en = "Near vendor" }, side = "A" },
        [9502] = { name = { en = "Closer vendor" }, side = "A" },
        [9503] = { name = { en = "Horde vendor" }, side = "H" },
        [9504] = { name = { en = "Neutral vendor" }, side = "AH" },
    },
    spots = {
        [9101] = { name = { en = "Observed far" }, pos = { { m = 5, x = 0.5, y = 0.5 } } },
        [9102] = { name = { en = "High far" }, pos = { { m = 5, x = 0.6, y = 0.6 } } },
        [9103] = { name = { en = "Same probability far" }, pos = { { m = 2, x = 0.4, y = 0.1 } } },
        [9104] = { name = { en = "Near and close" }, pos = { { m = 2, x = 0.2, y = 0.1 } } },
        [9105] = { name = { en = "Near and tie" }, pos = { { m = 2, x = 0.2, y = 0.1 } } },
        [9106] = { name = { en = "Horde only" }, pos = { { m = 2, x = 0.1, y = 0.1 } } },
        [9107] = { name = { en = "Neutral and rare" }, pos = { { m = 2, x = 0.3, y = 0.1 } } },
        [9501] = { name = { en = "Near vendor" }, pos = { { m = 2, x = 0.1, y = 0.2 } } },
        [9502] = { name = { en = "Closer vendor" }, pos = { { m = 2, x = 0.1, y = 0.15 } } },
        [9503] = { name = { en = "Horde vendor" }, pos = { { m = 2, x = 0.1, y = 0.1 } } },
        [9504] = { name = { en = "Neutral vendor" }, pos = { { m = 3, x = 0.4, y = 0.4 } } },
        [9505] = { name = { en = "Unknown side vendor" }, pos = { { m = 3, x = 0.5, y = 0.5 } } },
        [-9202] = { name = { en = "World object" }, pos = { { m = 2, x = 0.3, y = 0.1 } } },
        [-9204] = { name = { en = "Close object" }, pos = { { m = 2, x = 0.15, y = 0.1 } } },
        [-9205] = { name = { en = "Other map object" }, pos = { { m = 3, x = 0.3, y = 0.3 } } },
    },
    nodes = {
        [9201] = { name = { en = "Vein node" }, skill = 186, maps = { 2, 3 } },
    },
    vendors = {
        [9501] = { items = { { i = 9000, p = 500 } } },
        [9502] = { items = { { i = 9000, p = 900 } } },
        [9503] = { items = { { i = 9000, p = 1 } } },
        [9504] = { items = { { i = 9000, p = 10 } } },
        [9505] = { items = { { i = 9000, p = 5 } } },
    },
    professionRecipes = {
        [171] = {
            { id = 9402, min = 150, item = 9000, name = { en = "Recipe too high" } },
            { id = 9401, min = 50, item = 9000, name = { en = "Recipe known" } },
        },
        [333] = {
            { id = 9403, min = 1, item = 9000, name = { en = "Recipe unknown" } },
        },
        [164] = {
            { id = 9404, min = 1, item = 9999, name = { en = "Other item" } },
        },
    },
}

local result = S.ForItem(data, state, 9000)
assert(result.id == 9000 and result.name == "Test Potion")
assert(result.none == nil, "hay fuentes, no está vacío")
assert(#result.groups.kill == 7 and #result.groups.buy == 4)
assert(#result.groups.gather == 4 and #result.groups.craft == 3)

-- Matar: «aquí», observados, probabilidad, distancia e id, y fuera el otro bando.
local killOrder = {}
for index, source in ipairs(result.groups.kill) do killOrder[index] = source.id end
assert(table.concat(killOrder, ",") == "9104,9105,9103,9107,9101,9102,9108", table.concat(killOrder, ","))
local close = result.groups.kill[1]
assert(close.kind == "kill" and close.observed == nil and near(close.distance, 0.1))
assert(close.here == true and close.map == 2 and close.point.mapID == 2)
assert(#close.points == 1 and close.points[1].mapID == 2)
assert(result.groups.kill[2].id == 9105, "a igual distancia y probabilidad, el id menor")
assert(result.groups.kill[3].distance ~= nil and near(result.groups.kill[3].distance, 0.3))
assert(result.groups.kill[4].id == 9107, "en tu zona, aunque la probabilidad sea baja")
local far = result.groups.kill[5]
assert(far.observed == true and far.pct == 5 and far.name == "Observed far", "fuera de tu zona, lo observado primero")
assert(far.here == false and far.map == 5 and far.distance == nil)
for _, source in ipairs(result.groups.kill) do
    assert(source.id ~= 9106, "fuera el PNJ de la Horda")
end

-- Comprar: índice inverso, fuera el otro bando, y orden «aquí», distancia, precio.
local buyOrder = {}
for index, source in ipairs(result.groups.buy) do buyOrder[index] = source.id end
assert(table.concat(buyOrder, ",") == "9502,9501,9505,9504", table.concat(buyOrder, ","))
assert(result.groups.buy[1].price == 900 and result.groups.buy[1].kind == "buy")
assert(result.groups.buy[1].here == true and near(result.groups.buy[1].distance, 0.05))
for _, source in ipairs(result.groups.buy) do
    assert(source.id ~= 9503, "fuera el vendedor de la Horda")
end
assert(S.VendorIndex(data)[9000][1].npc ~= nil)
assert(S.VendorIndex(data) == S.VendorIndex(data), "el índice se guarda en caché")

-- Recoger: nodo con zonas y objetos del mundo con puntos y distancia.
local gatherOrder = {}
for index, source in ipairs(result.groups.gather) do gatherOrder[index] = source.id end
assert(table.concat(gatherOrder, ",") == "9204,9202,9201,9205", table.concat(gatherOrder, ","))
local node = result.groups.gather[3]
assert(node.kind == "gather" and node.name == "Vein node" and node.here == true)
assert(#node.zones == 2 and node.zones[1] == 2 and node.zones[2] == 3)
assert(node.point == nil and node.map == nil)
assert(result.groups.gather[1].name == "Close object" and near(result.groups.gather[1].distance, 0.05))
assert(result.groups.gather[2].zones == nil)

-- Fabricar: las que puede fabricar, luego las conocidas, luego por habilidad mínima.
local craftOrder = {}
for index, source in ipairs(result.groups.craft) do craftOrder[index] = source.id end
assert(table.concat(craftOrder, ",") == "9401,9402,9403", table.concat(craftOrder, ","))
assert(result.groups.craft[1].recipe.id == 9401 and result.groups.craft[1].recipe.skill == 171)
assert(result.groups.craft[1].recipe.known == true and result.groups.craft[1].recipe.canCraft == true)
assert(result.groups.craft[1].recipe.min == 50 and result.groups.craft[1].name == "Recipe known")
assert(result.groups.craft[2].recipe.known == true and result.groups.craft[2].recipe.canCraft == false)
assert(result.groups.craft[3].recipe.known == false and result.groups.craft[3].recipe.canCraft == false)

-- Límite por grupo y objeto sin ninguna fuente.
local limited = S.ForItem(data, state, 9000, { limit = 2 })
assert(#limited.groups.kill == 2 and #limited.groups.buy == 2)
assert(#limited.groups.gather == 2 and #limited.groups.craft == 2)
assert(S.ForItem(data, state, 9000, { limit = 0 }).none == true)
local empty = S.ForItem(data, state, 8888)
assert(empty.none == true and empty.name == nil)
for _, kind in ipairs({ "kill", "buy", "gather", "craft" }) do
    assert(#empty.groups[kind] == 0, "sin datos no hay fuentes de " .. kind)
end
assert(S.ForItem({}, state, 9000).none == true)

-- Buscar por nombre: exacta, prefijo, contiene y tildes; máximo 10.
local names = { itemSources = {
    [1] = { name = { es = "Poción menor", en = "Minor Potion" } },
    [2] = { name = { es = "Poción", en = "Potion" } },
    [3] = { name = { es = "Pociones varias", en = "Many Potions" } },
    [4] = { name = { es = "Curación", en = "Healing" } },
    [5] = { name = { es = "Tónico", en = "Tonic" } },
} }
local function join(ids)
    local parts = {}
    for index, id in ipairs(ids) do parts[index] = tostring(id) end
    return table.concat(parts, ",")
end
assert(join(S.FindByName(names, "pocion")) == "2,1,3", join(S.FindByName(names, "pocion")))
assert(join(S.FindByName(names, "Poción")) == "2,1,3", "la tilde y la mayúscula no importan")
assert(join(S.FindByName(names, "cion")) == "1,2,3,4", join(S.FindByName(names, "cion")))
assert(join(S.FindByName(names, "minor potion")) == "1")
assert(#S.FindByName(names, "") == 0 and #S.FindByName(names, "   ") == 0)
assert(#S.FindByName(names, "zzz") == 0)
local many = { itemSources = {} }
for index = 1, 12 do
    many.itemSources[index] = { name = { es = "Paño " .. index, en = "Cloth " .. index } }
end
local foundMany = S.FindByName(many, "pano")
assert(#foundMany == 10 and foundMany[1] == 1 and foundMany[10] == 10)
assert(S.FindByName(many, "paño 12")[1] == 12, "también se busca con ñ")

-- Con los datos reales: un humano en Elwynn consulta el Lino y obtiene fuentes.
AR.State.char.faction = "Alliance"
AR.State.loc = { mapID = 1429, x = 0.5, y = 0.5 }
local real = S.ForItem(AR.Data, AR.State, 2589)
assert(real.name == "Linen Cloth", real.name)
local realCount = #real.groups.kill + #real.groups.buy + #real.groups.gather + #real.groups.craft
assert(realCount >= 1 and real.none == nil, "el Lino tiene fuentes en los datos reales")
assert(S.ForItem(AR.Data, AR.State, 2589, { limit = 1 }).groups.kill[1] ~= nil)
