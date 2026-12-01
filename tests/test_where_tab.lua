local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")

local WhereTab = AR.UI.Where
assert(type(WhereTab) == "table" and type(WhereTab.Show) == "function", "AR.UI.Where:Show existe")
AR.Waypoint.Provider = function() return "tomtom" end

local function sectionByTitle(model, title)
    for _, section in ipairs(model.sections or {}) do
        if section.title == title then return section end
    end
end

local function rowsOf(model)
    local rows = {}
    for _, section in ipairs(model.sections or {}) do
        for _, row in ipairs(section.rows or {}) do rows[row.key] = row end
    end
    return rows
end

local function buttonByText(row, text)
    for _, button in ipairs(row.detail and row.detail.buttons or {}) do
        if button.text == text then return button end
    end
end

local function labels(model)
    local list = {}
    for index, section in ipairs(model.sections or {}) do list[index] = section.title end
    return table.concat(list, ",")
end

-- Datos falsos de los cuatro grupos para el objeto 99000.
local real = {
    itemSources = AR.Data.itemSources, npcs = AR.Data.npcs, spots = AR.Data.spots,
    vendors = AR.Data.vendors, nodes = AR.Data.nodes, professionRecipes = AR.Data.professionRecipes,
    zones = AR.Data.zones, objectives = AR.Data.objectives,
}
AR.Data.itemSources = {
    [99000] = {
        name = { es = "Poción de prueba", en = "Test Potion" },
        drop = { 99101, 99102 },
        pct = { [99101] = 5, [99102] = 40 },
        seen = { 99101 },
        vendor = { 99201 },
        obj = { 99301, 99302 },
    },
}
AR.Data.npcs = {
    [99101] = { name = { en = "Observed dropper" }, side = "A" },
    [99102] = { name = { en = "Far dropper" }, side = "A" },
    [99201] = { name = { en = "Test vendor" }, side = "A" },
}
AR.Data.spots = {
    [99101] = { name = { en = "Observed dropper" }, pos = { { m = 99001, x = 0.1, y = 0.1 }, { m = 99001, x = 0.2, y = 0.2 } } },
    [99102] = { name = { en = "Far dropper" }, pos = { { m = 99002, x = 0.5, y = 0.5 } } },
    [99201] = { name = { en = "Test vendor" }, pos = { { m = 99001, x = 0.3, y = 0.3 } } },
    [-99302] = { name = { en = "World object" }, pos = { { m = 99001, x = 0.15, y = 0.15 } } },
}
AR.Data.vendors = { [99201] = { items = { { i = 99000, p = 1500 } } } }
AR.Data.nodes = { [99301] = { name = { en = "Test node" }, maps = { 99001, 99002 } } }
AR.Data.professionRecipes = {
    [171] = {
        { id = 99401, min = 50, item = 99000, name = { en = "Test recipe" } },
        { id = 99402, min = 200, item = 99000, name = { en = "Hard recipe" } },
    },
}
AR.Data.zones = {
    [99001] = { name = { es = "Zona Cercana", en = "Near zone" } },
    [99002] = { name = { es = "Zona Lejana", en = "Far zone" } },
    [99003] = { name = { es = "Otra Zona", en = "Other zone" } },
}
AR.Data.objectives = { [999901] = { i = { { id = 99000 } } } }

AR.State.char.faction = "Alliance"
AR.State.loc = { mapID = 99001, x = 0.05, y = 0.05 }
AR.State.professions = { { name = "Alchemy", skillLine = 171, rank = 100 } }
local counts = { [99000] = 3 }
GetItemCount = function(item) return counts[item] or 0 end

AllRounderCharDB.goals = {}
local questObjectives = {
    { questID = 999901, questTitle = "Test Quest", type = "item", index = 1, itemName = "Test Potion", have = 1, need = 5 },
    { questID = 999902, questTitle = "Done Quest", type = "item", index = 1, itemName = "Other", have = 5, need = 5 },
    { questID = 999903, questTitle = "No item data", type = "item", index = 2, itemName = "Unknown", have = 0, need = 2 },
}
AR.State.quests.objectives = questObjectives
AR.Goals:Add(99000, 20)

-- El comando abre la pestaña y fija el objeto consultado.
SlashCmdList.ALLROUNDER("where item:99000")
assert(WhereTab.focus == 99000, "el comando fija el objeto consultado")
assert(AR.UI.Main.selected == "where", "el comando abre la pestaña Dónde")

local model = WhereTab.list.model
assert(labels(model) == table.concat({
    string.format(AR.L.WHERE_SECTION_ITEM, "Test Potion"), AR.L.WHERE_SECTION_KILL, AR.L.WHERE_SECTION_BUY,
    AR.L.WHERE_SECTION_GATHER, AR.L.WHERE_SECTION_CRAFT, AR.L.WHERE_GOALS, AR.L.WHERE_MISSING,
}, ","), labels(model))

local rows = rowsOf(model)

-- La fila del objeto consultado: lo que tienes, el objetivo y sus botones.
local itemRow = rows["item:99000"]
assert(itemRow ~= nil and itemRow.title == "Test Potion")
assert(itemRow.subtitle == string.format(AR.L.WHERE_HAVE, 3) .. " · " .. string.format(AR.L.WHERE_GOAL_PROGRESS, 3, 20),
    itemRow.subtitle)
assert(buttonByText(itemRow, AR.L.WHERE_ADD_GOAL) == nil, "con objetivo no se ofrece añadirlo")
assert(buttonByText(itemRow, AR.L.WHERE_REMOVE_GOAL) ~= nil)
assert(buttonByText(itemRow, AR.L.WHERE_UNFOCUS) ~= nil)

-- Matar: observada sin «~», no observada con «~», zona e insignia «Aquí».
local observed = rows["kill:99101"]
assert(observed ~= nil and observed.title == "Observed dropper")
assert(observed.subtitle == "Near zone · " .. string.format(AR.L.WHERE_PCT, "5"), observed.subtitle)
assert(observed.icon == "Interface\\Icons\\INV_Sword_04", "icono por tipo de fuente")
assert(observed.badge == AR.L.WHERE_BADGE_HERE, "la fuente de tu zona lleva la insignia")
local unseen = rows["kill:99102"]
assert(unseen ~= nil and unseen.badge == nil)
assert(unseen.subtitle == "Far zone · " .. string.format(AR.L.WHERE_PCT_UNSEEN, "40"), unseen.subtitle)
assert(unseen.subtitle:find("~", 1, true) ~= nil, "lo no observado lleva ~")

-- Comprar, recoger y fabricar.
assert(rows["buy:99201"].subtitle == "Near zone · 15p", rows["buy:99201"].subtitle)
local node = rows["gather:99301"]
assert(node ~= nil and node.subtitle == string.format(AR.L.WHERE_NODE_ZONES, 2), node.subtitle)
assert(node.badge == AR.L.WHERE_BADGE_HERE, "«Aquí» va en la insignia, no repetido en el subtítulo")
assert(node.detail.blocks[2].label == AR.L.WHERE_ZONES_BLOCK and #node.detail.blocks[2].steps == 2,
    "el detalle del nodo lista sus zonas")
assert(rows["craft:99401"].subtitle == AR.L.WHERE_CRAFT_OK)
assert(rows["craft:99402"].subtitle == string.format(AR.L.WHERE_CRAFT_NEED, "Alchemy", 200), rows["craft:99402"].subtitle)

-- Marcar y Ruta usan el mapa y los puntos de la fuente.
local marked, routed
AR.Waypoint.Mark = function(_, destination, options) marked = { destination = destination, options = options } end
AR.Waypoint.MarkMany = function(_, destination, count) routed = { destination = destination, count = count } end
local markButton = buttonByText(rows["kill:99101"], AR.L.WHERE_MARK)
assert(markButton ~= nil and markButton.primary == true)
markButton.onClick()
assert(marked ~= nil and marked.destination.mapID == 99001 and #marked.destination.points == 2,
    "Marcar usa el mapa y los puntos de la fuente")
assert(marked.options.openMap == true and marked.destination.title == "Observed dropper")
local routeButton = buttonByText(rows["kill:99101"], AR.L.WHERE_ROUTE)
assert(routeButton ~= nil, "con más de un punto y TomTom hay Ruta")
routeButton.onClick()
assert(routed ~= nil and routed.count == 5 and #routed.destination.points == 2)
assert(buttonByText(rows["kill:99102"], AR.L.WHERE_ROUTE) == nil, "un solo punto no ofrece Ruta")

-- Añadir y quitar de objetivos.
AR.Goals:Remove(99000)
WhereTab:Refresh()
rows = rowsOf(WhereTab.list.model)
local addButton = buttonByText(rows["item:99000"], AR.L.WHERE_ADD_GOAL)
assert(addButton ~= nil, "sin objetivo se ofrece añadirlo")
addButton.onClick()
local goals = AR.Goals:List()
assert(#goals == 1 and goals[1].item == 99000 and goals[1].count == 20, "añade con 20 si no había objetivo")
rows = rowsOf(WhereTab.list.model)
local removeButton = buttonByText(rows["item:99000"], AR.L.WHERE_REMOVE_GOAL)
assert(removeButton ~= nil)
removeButton.onClick()
assert(#AR.Goals:List() == 0, "quitar de objetivos lo borra")

-- Sin objeto consultado salen «Tus objetivos» y «Te falta para tus misiones»; «Ver dónde» cambia el foco.
AR.Goals:Add(99001, 5)
WhereTab.focus = nil
WhereTab:Refresh()
model = WhereTab.list.model
assert(labels(model) == AR.L.WHERE_GOALS .. "," .. AR.L.WHERE_MISSING, labels(model))
rows = rowsOf(model)
local goalRow = rows["goal:99001"]
assert(goalRow ~= nil and goalRow.subtitle == string.format(AR.L.WHERE_PROGRESS, 0, 5))
local missingRow = rows["missing:999901:1"]
assert(missingRow ~= nil and missingRow.title == string.format(AR.L.WHERE_MISSING_ROW, "Test Potion", 1, 5),
    missingRow and missingRow.title)
assert(missingRow.subtitle == string.format(AR.L.WHERE_QUEST_FOR, "Test Quest"))
assert(rows["missing:999902:1"] == nil, "lo que ya no falta no sale")
local noDataRow = rows["missing:999903:2"]
assert(noDataRow ~= nil and buttonByText(noDataRow, AR.L.WHERE_SHOW) == nil, "sin id no hay «Ver dónde»")
buttonByText(goalRow, AR.L.WHERE_SHOW).onClick()
assert(WhereTab.focus == 99001, "«Ver dónde» cambia el objeto consultado")
assert(sectionByTitle(WhereTab.list.model, string.format(AR.L.WHERE_SECTION_ITEM, AR.Goals:Name(99001))) ~= nil)

-- Un objeto sin fuentes muestra la fila informativa en su sección.
WhereTab:Show(99999)
model = WhereTab.list.model
rows = rowsOf(model)
assert(rows["item:99999"] ~= nil)
local none = rows["item:none"]
assert(none ~= nil and none.title == AR.L.WHERE_NONE_ROW, "sin datos se dice, no se inventa")
assert(sectionByTitle(model, AR.L.WHERE_SECTION_KILL) == nil, "sin fuentes no hay sección Matar")

-- En combate los botones no hacen nada.
WhereTab:Show(99000)
rows = rowsOf(WhereTab.list.model)
local combatMark = buttonByText(rows["kill:99101"], AR.L.WHERE_MARK)
local combatAdd = buttonByText(rows["item:99000"], AR.L.WHERE_ADD_GOAL)
assert(combatMark ~= nil and combatAdd ~= nil)
marked, routed = nil, nil
AR.State.inCombat = true
combatMark.onClick()
combatAdd.onClick()
assert(marked == nil and routed == nil, "en combate no se marca")
assert(#AR.Goals:List() == 1, "en combate no cambia los objetivos")
AR.State.inCombat = false

-- En combate Show solo guarda el foco y no abre la ventana.
AR.UI.Main:Close()
AR.State.inCombat = true
WhereTab:Show(99998)
assert(WhereTab.focus == 99998 and not AR.UI.Main:IsShown(), "en combate solo guarda el foco")
AR.State.inCombat = false

-- Sin foco, sin objetivos y sin faltas: estado vacío con la pista.
AR.Goals:Remove(99001)
AR.State.quests.objectives = {}
WhereTab.focus = nil
WhereTab:Refresh()
model = WhereTab.list.model
assert(#model.sections == 0, "sin nada que mostrar no hay secciones")
assert(model.empty.hint == AR.L.WHERE_EMPTY_HINT, model.empty.hint)

-- Con los datos reales: un humano en Elwynn consulta el Lino y hay una fuente de tu zona.
for key, value in pairs(real) do AR.Data[key] = value end
AR.State.char.faction = "Alliance"
AR.State.loc = { mapID = 1429, x = 0.5, y = 0.5 }
AR.State.quests.objectives = {}
AllRounderCharDB.goals = {}
WhereTab:Show(2589)
model = WhereTab.list.model
local killSection = sectionByTitle(model, AR.L.WHERE_SECTION_KILL)
assert(killSection ~= nil and #killSection.rows > 0, "el Lino tiene fuentes de Matar")
local anyHere = false
for _, row in ipairs(killSection.rows) do
    if row.badge == AR.L.WHERE_BADGE_HERE then anyHere = true end
end
assert(anyHere, "el Lino tiene al menos una fuente en tu zona")
