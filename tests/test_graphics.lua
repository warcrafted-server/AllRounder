local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounderDev")
mock.event("ADDON_LOADED", "AllRounderDev")

-- Mapa simulado de 1002x668 en teselas de 256: 4 columnas y 3 filas.
local tiles = {}
for index = 1, 12 do tiles[index] = 1000 + index end
C_Map = {
    GetMapArtLayers = function() return { { tileWidth = 256, tileHeight = 256, layerWidth = 1002, layerHeight = 668 } } end,
    GetMapArtLayerTextures = function() return tiles end,
    GetMapInfo = function(id) return { name = "Zona " .. id } end,
}

local parent = CreateFrame("Frame")
local list = AR.UI.NativeList.New(parent)
list:SetModel({ sections = { { title = "Grupo", rows = { {
    key = "a", title = "Fila",
    detail = { title = "Detalle", blocks = {
        { label = "Dónde", scene = { npc = 1234, label = "Lobo", map = 1429, pins = { { x = 0.5, y = 0.5, kind = "kill" }, { x = 2, y = 0.5 } } } },
        { label = "Progreso", bars = { { value = 3, max = 10, text = "3/10" } } },
        { label = "Recompensas", icons = { 2589, { item = 2592, count = 5, mark = "up" } } },
        { label = "Fuentes", cards = { { item = 2589, text = "Lino", sub = "Lo sueltan", meta = "40 %", bar = { value = 40, max = 100 } } } },
    } },
} } } } })

local g = list.graphics
assert(#g.scene.used == 1 and #g.bar.used == 1 and #g.icons.used == 1 and #g.card.used == 1)
local scene = g.scene.used[1]
-- Hueco estrecho (el simulador da 146 px): modelo encima y mapa debajo con todo el ancho.
local map = scene.map
assert(map:IsShown() and map.width == scene.width and map.point[5] == -176)
assert(scene.height == 170 + 6 + map.height)
-- Hueco ancho: modelo de 150 px a la izquierda y mapa al lado, con la proporción de la capa.
scene:SetData({ npc = 1234, map = 1429, pins = { { x = 0.5, y = 0.5, kind = "kill" }, { x = 2, y = 0.5 } } }, 480)
assert(map.width == 480 - 156 and map.height == math.floor(668 * 324 / 1002 + 0.5))
assert(scene.model.width == 150 and scene.model.height == map.height and scene.height == map.height)
local shownTiles = 0
for _, tile in ipairs(map.tiles) do if tile:IsShown() then shownTiles = shownTiles + 1 end end
assert(shownTiles == 12)
-- El marcador fuera del mapa (x = 2) se descarta.
local shownPins = 0
for _, pin in ipairs(map.pins) do if pin:IsShown() then shownPins = shownPins + 1 end end
assert(shownPins == 1)
assert(map.caption.text == "Zona 1429")
assert(scene.model:IsShown() and scene.model.height == map.height)

local icons = g.icons.used[1]
assert(icons.slots[1].itemID == 2589 and icons.slots[2].count.text == "5" and icons.slots[2].mark:IsShown())
assert(g.card.used[1].bar:IsShown() and g.card.used[1].meta.text == "40 %")

-- Sin datos de mapa en el cliente: la escena con solo modelo ocupa el alto del modelo solo.
C_Map = nil
list:SetModel({ sections = { { title = "Grupo", rows = { { key = "b", title = "Otra",
    detail = { blocks = { { scene = { npc = 1, map = 1429 } } } } } } } } })
scene = list.graphics.scene.used[1]
assert(scene.map:IsShown() == false and scene.model:IsShown() and scene.height == 240
    and scene.model.width == math.min(scene.width, 230), "solo, el modelo va centrado y casi cuadrado")
print("test_graphics OK")
