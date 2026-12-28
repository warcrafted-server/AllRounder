local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounderDev")
AR.Data.quests, AR.Data.dungeons = {}, {}
mock.event("ADDON_LOADED", "AllRounderDev")

local why = { { "NOW_WHY" }, { "NOW_TRAVEL" } }
AR.UI.Toggle()
local module = AR.UI.Main.modules.now
local list = module.list
AR.UI.Main:Refresh()
assert(list.empty:IsShown() == true and list.empty.body.text == AR.L.NOW_EMPTY_BODY)
assert(#module:Titles(3) == 0)

-- Tres entregas y dos misiones de clase: una fila por tema; las sueltas, cada una la suya.
AR.State.char.level = 10
AR.State.loc = { mapID = 2 }
local opportunities = {}
for index = 1, 3 do
    opportunities[#opportunities + 1] = { id = "turnin:" .. index, kind = "turnin", conf = "CJ", titleText = "Entrega " .. index,
        reasons = why, location = { mapID = 2, x = index / 10, y = 0.6 } }
end
for index = 1, 2 do
    opportunities[#opportunities + 1] = { id = "classquest:" .. index, kind = "classquest", conf = "CJ", titleText = "Clase " .. index, reasons = why }
end
for index = 1, 5 do
    opportunities[#opportunities + 1] = { id = "bonus:" .. index, kind = "bonus", conf = "CJ", titleText = "Suelta " .. index, reasons = why }
end
opportunities[#opportunities + 1] = { id = "trainer:20", kind = "trainer", conf = "CJ", titleText = "Más adelante", level = { min = 20 }, reasons = why }
AR.Engine:Register("test-now", function() return opportunities end, "quest")
AR.UI.Main:Refresh()

local function rows(key)
    for _, section in ipairs(list.model.sections) do if section.key == key then return section.rows, section end end
end
local function rowOf(key)
    for _, section in ipairs(list.model.sections) do
        for _, row in ipairs(section.rows) do if row.key == key then return row end end
    end
end
assert(list.empty:IsShown() == false)
assert(#rows("now:now") == 5 and #rows("now:also") == 2, "siete temas: cinco arriba y dos debajo")
local laterRows, later = rows("now:later")
assert(#laterRows == 1 and later.collapsed == true and laterRows[1].key == "later:trainer")
assert(laterRows[1].dim == true and laterRows[1].meta == string.format(AR.L.NOW_LEVEL, 20))

local turnin = rowOf("now:turnin")
assert(turnin.title == AR.L.NOW_TOPIC_TURNIN and turnin.meta == "3")
local cards
for _, block in ipairs(turnin.detail.blocks) do if block.label == AR.L.NOW_LIST then cards = block.cards end end
assert(#cards == 3, "la ficha enseña las tres")
assert(#turnin.detail.blocks[1].scene.pins == 3, "y sus tres sitios")
assert(rowOf("now:bonus:1").title == "Suelta 1", "lo suelto lleva su nombre")

-- «Ver en el mapa» marca la primera; un clic en una tarjeta, la suya.
local marked
AR.Waypoint.Mark = function(_, destination, opts) marked = { destination = destination, opts = opts } end
assert(turnin.detail.buttons[1].text == AR.L.NOW_ROUTE)
turnin.detail.buttons[1].onClick()
assert(marked.destination.mapID == 2 and marked.opts.openMap == true)
local first = marked.destination.x
for _, card in ipairs(cards) do card.onClick(); if marked.destination.x ~= first then first = nil end end
assert(first == nil, "cada tarjeta lleva a su sitio")
marked = nil
AR.State.inCombat = true
turnin.detail.buttons[1].onClick()
assert(marked == nil, "en combate no abre el mapa")
AR.State.inCombat = false

-- Un tema con sitio propio lo ofrece; sin lugar no hay botón de mapa.
local class = rowOf("now:classquest")
assert(class.detail.buttons[1].text == AR.L.NOW_SEE_CLASS)
local viewed
AR.UI.Main.SetView = function(_, tab, view) viewed = tab .. "/" .. view end
class.detail.buttons[1].onClick()
assert(viewed == "class/class")
AR.UI.Main.SetView = nil

-- La selección sigue tras refrescar y los marcos se reutilizan.
local widget
for _, row in ipairs(list.rows.used) do if row.data.key == "now:classquest" then widget = row end end
assert(widget, "fila dibujada")
widget:RunScript("OnClick")
AR.UI.Main:Refresh()
assert(list.selectedKey == "now:classquest")
local frames = #mock.frames
AR.UI.Main:Refresh()
assert(#mock.frames == frames)
assert(#module:Titles(3) == 3)

-- «Ocultar» quita el tema entero y las opciones lo recuperan.
local buttons = rowOf("now:turnin").detail.buttons
buttons[#buttons].onClick()
AR.UI.Main:Refresh()
assert(rowOf("now:turnin") == nil)
AR.Engine:RestoreAll()
AR.UI.Main:Refresh()
assert(rowOf("now:turnin") ~= nil)

local oldModel = list.model
AR.State.inCombat = true
AR.UI.Main:Refresh()
assert(list.model == oldModel, "en combate no se redibuja")
AR.State.inCombat = false

-- Objetivo con fuentes: modelo de la que más suelta, mapa con sus puntos, barra de progreso y tarjetas.
AR.Data.npcs = { [700] = { name = { es = "Araña" } }, [701] = { name = { es = "Viuda" } } }
AR.Data.zones = { [1413] = { name = { es = "Los Baldíos" } } }
AR.Data.quests = { [55] = { name = { es = "Ojos" }, lvl = 30, xp = 900, rewards = { 2589 }, choice = { 2592 } } }
local objective = {
    id = "objective:55:item:1", kind = "objective", conf = "CJ", titleText = "Te faltan 28 × Ojo", reasons = { { "NOW_WHY" } },
    questID = 55, have = 12, need = 40, itemID = 2589,
    sources = { { kind = "kill", id = 700, pct = 30 }, { kind = "kill", id = 701, pct = 90 } },
    points = { { mapID = 1413, x = 0.2, y = 0.3, npc = 700 }, { mapID = 1413, x = 0.4, y = 0.5, npc = 701 }, { mapID = 1, x = 0.1, y = 0.1, npc = 701 } },
    location = { mapID = 1413, x = 0.4, y = 0.5, npc = 701 },
}
opportunities = { objective }
AR.Engine:RestoreAll()
AR.UI.Main:Refresh()
local row = rowOf("now:quests")
assert(row and row.meta == "12/40" and row.title == "Te faltan 28 × Ojo")
local blocks = row.detail.blocks
assert(blocks[1].label == "Los Baldíos" and blocks[1].scene.npc == 701 and blocks[1].scene.map == 1413)
assert(#blocks[1].scene.pins == 2, "solo los puntos de la zona del destino")
assert(blocks[1].bars[1].value == 12 and blocks[1].bars[1].max == 40)
assert(blocks[2].label == AR.L.NOW_SOURCES and blocks[2].cards[1].text == "Viuda" and blocks[2].cards[1].bar.value == 90)
assert(blocks[3].label == AR.L.NOW_QUEST and #blocks[3].icons == 2)

-- Los de tu zona, en su propio tema con el nombre de la zona.
AR.State.loc = { mapID = 1413 }
opportunities = { objective, { id = "objective:56:item:1", kind = "objective", conf = "CJ", titleText = "Otro", reasons = why,
    location = { mapID = 1413, x = 0.1, y = 0.1 } } }
AR.Engine:RestoreAll()
AR.UI.Main:Refresh()
assert(rowOf("now:here").title == string.format(AR.L.NOW_TOPIC_HERE, "Los Baldíos") and rowOf("now:here").meta == "2")

-- Un hito pide nivel, no progreso.
opportunities = { { id = "milestone:mount", kind = "milestone", conf = "CJ", titleText = "Montura", reasons = why, need = 40, level = { min = 40 } } }
AR.Engine:RestoreAll()
AR.UI.Main:Refresh()
assert(rowOf("later:milestone:mount").meta == string.format(AR.L.NOW_LEVEL, 40))

-- Campo de batalla solo en el tope de tu tramo.
local advice = AR.Engine.Advice.Provider({ char = { level = 39 } })
assert(#advice == 1 and advice[1].titleText == string.format(AR.L.ADVICE_PVP_TITLE, 30, 39))
assert(AR.Engine.Advice.Provider({ char = { level = 19 } })[1].titleText == string.format(AR.L.ADVICE_PVP_TITLE, 1, 19))
assert(#AR.Engine.Advice.Provider({ char = { level = 38 } }) == 0 and #AR.Engine.Advice.Provider({ char = {} }) == 0)
