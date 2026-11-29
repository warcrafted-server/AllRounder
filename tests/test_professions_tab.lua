local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounderDev")
mock.event("ADDON_LOADED", "AllRounderDev")

AR.State.char.faction = "Alliance"

local function rowsOf(sections)
    local rows = {}
    for _, section in ipairs(sections or {}) do
        for _, row in ipairs(section.rows or {}) do rows[row.key] = row end
    end
    return rows
end

-- Sin profesiones: estado vacío con su pista propia.
AR.State.professions = {}
AR.UI.Toggle()
AR.UI.Main:SetTab("professions")
local list = AR.UI.Main.modules.professions.list
assert(list.empty:IsShown())
assert(list.empty.title.text == AR.L.EMPTY_PROFESSIONS_TITLE)
assert(list.empty.body.text == AR.L.EMPTY_PROFESSIONS_BODY)
assert(list.empty.hint.text == AR.L.PROF_EMPTY_HINT)

-- Datos mínimos y motores simulados: el cálculo de la ruta tiene sus propias pruebas.
AR.Data.professionRecipes[165] = { { id = 1 } }
AR.Data.professionRecipes[185] = nil
AR.Data.npcs[42] = { name = { es = "Vendedor", en = "Vendor" } }
AR.Data.zones[9001] = { name = { es = "Mapa A", en = "Map A" }, min = 10, max = 20 }
AR.Data.zones[9002] = { name = { es = "Mapa B", en = "Map B" }, min = 20, max = 30 }
AR.Data.zones[9003] = { name = { es = "Mapa C", en = "Map C" }, min = 10, max = 20 }
AR.Data.zones[9004] = { name = { es = "Mapa D", en = "Map D" } }
AR.Data.zones[9005] = { name = { es = "Mapa E", en = "Map E" }, min = 40, max = 50 }
AR.Data.professionZones[393] = {
    { from = 75, to = 125, m = 9001, side = "A" },
    { from = 125, to = 175, m = 9002, side = "A" },
    { from = 75, to = 125, m = 9003, side = "H" },
    { from = 75, to = 125, m = 9004 },
}
AR.Data.professionZones[356] = { { from = 150, to = 225, m = 9005 } }
AR.Data.professionZones[185] = nil

AR.State.professions = {
    { name = "Peletería", skillLine = 165, rank = 100, maximum = 225 },
    { name = "Desollar", skillLine = 393, rank = 100, maximum = 225 },
    { name = "Pesca", skillLine = 356, rank = 200, maximum = 225 },
    { name = "Cocina", skillLine = 185, rank = 1, maximum = 300 },
}

local routes, trainers, caps = {}, {}, {}
AR.ProfessionRoute.Query = function(skillLine) return routes[skillLine] end
AR.ProfessionRoute.NewTrainerSpells = function(skillLine) return trainers[skillLine] end
AR.ProfessionRoute.AtCap = function(profession)
    return type(profession) == "table" and caps[profession.skillLine] == true
end

local normalRoute = {
    rank = 100, target = 110, totalCrafts = 15, done = false,
    segments = {
        { spellID = 1, name = "Cuero basto", fromRank = 100, toRank = 105, crafts = 10, color = "orange" },
        { spellID = 2, name = "Cuero grueso", fromRank = 105, toRank = 110, crafts = 5, color = "yellow" },
    },
    materials = {
        { itemID = 100, name = "Cuero basto", need = 20, have = 5, missing = 15,
            source = { kind = "vendor", npc = 42, price = 2500, location = { mapID = 1, x = 0.2, y = 0.3 } } },
        { itemID = 101, name = "Hilo", need = 10, have = 10, missing = 0 },
    },
}
routes[165] = normalRoute
AR.ProfessionRoute.SetTarget(165, 10)

AR.UI.Main.modules.professions:Refresh()
local model = list.model
assert(#model.sections == 4, "una sección por profesión")
assert(model.sections[1].title == string.format(AR.L.PROF_SECTION, "Peletería", 100, 225))
assert(model.sections[2].title == string.format(AR.L.PROF_SECTION, "Desollar", 100, 225))
assert(model.sections[3].title == string.format(AR.L.PROF_SECTION, "Pesca", 200, 225))
assert(model.sections[4].title == string.format(AR.L.PROF_SECTION, "Cocina", 1, 300))

local rows = rowsOf(model.sections)
local route = rows["prof:165:route"]
assert(route, "fila de ruta")
assert(route.title == string.format(AR.L.PROF_ROUTE_TITLE, 110))
assert(route.subtitle == string.format(AR.L.PROF_ROUTE_SUBTITLE, 15, 1))
local stepsBlock = route.detail.blocks[1]
assert(stepsBlock.label == AR.L.PROF_STEPS and #stepsBlock.steps == 2)
assert(stepsBlock.steps[1].state == "now" and stepsBlock.steps[2].state == "next")
assert(stepsBlock.steps[1].text == string.format(AR.L.PROF_STEP, 10, "Cuero basto", 100, 105))
assert(stepsBlock.steps[1].sub == AR.L.PROF_COLOR_ORANGE)
assert(stepsBlock.steps[2].sub == AR.L.PROF_COLOR_YELLOW)
local materialsBlock = route.detail.blocks[2]
assert(materialsBlock.label == AR.L.PROF_MATERIALS and #materialsBlock.steps == 2)
assert(materialsBlock.steps[1].text == string.format(AR.L.PROF_MATERIAL, "Cuero basto", 5, 20))
assert(materialsBlock.steps[1].sub == string.format(AR.L.PROF_MATERIAL_MISSING, 15) .. " · "
    .. string.format(AR.L.PROF_MATERIAL_VENDOR, "Vendor", AR.Engine.Providers.Money(2500)))
assert(materialsBlock.steps[2].text == string.format(AR.L.PROF_MATERIAL, "Hilo", 10, 10))
assert(materialsBlock.steps[2].sub == nil)
assert(#route.detail.buttons == 2)
assert(route.detail.buttons[1].text == AR.L.PROF_TARGET_10)
assert(route.detail.buttons[2].text == AR.L.PROF_ROUTE_BUTTON and route.detail.buttons[2].primary == true)

-- Ruta al vendedor del primer material que falte.
local mark
AR.Waypoint.Mark = function(_, destination, opts) mark = { destination = destination, opts = opts } end
list.selectedKey = "prof:165:route"
route.detail.buttons[2].onClick()
assert(mark and mark.destination.mapID == 1 and mark.destination.x == 0.2 and mark.destination.y == 0.3)
assert(mark.opts.openMap == true)
assert(list.selectedKey == "prof:165:route")

-- El objetivo alterna 10 -> Tope -> 5 -> 10 sin perder la selección.
assert(AR.ProfessionRoute.GetTarget(165) == 10)
route.detail.buttons[1].onClick()
assert(AR.ProfessionRoute.GetTarget(165) == "max" and list.selectedKey == "prof:165:route")
rows = rowsOf(list.model.sections)
assert(rows["prof:165:route"].detail.buttons[1].text == AR.L.PROF_TARGET_MAX)
rows["prof:165:route"].detail.buttons[1].onClick()
assert(AR.ProfessionRoute.GetTarget(165) == 5 and list.selectedKey == "prof:165:route")
rows = rowsOf(list.model.sections)
assert(rows["prof:165:route"].detail.buttons[1].text == AR.L.PROF_TARGET_5)
rows["prof:165:route"].detail.buttons[1].onClick()
assert(AR.ProfessionRoute.GetTarget(165) == 10)
rows = rowsOf(list.model.sections)
assert(rows["prof:165:route"].detail.buttons[1].text == AR.L.PROF_TARGET_10)

-- Atasco: aviso y recetas para seguir.
routes[165] = {
    rank = 100, target = 130, totalCrafts = 3, blockedAt = 105,
    segments = { { spellID = 1, name = "Cuero basto", fromRank = 100, toRank = 105, crafts = 3, color = "orange" } },
    materials = {},
    next = {
        { spellID = 7, name = "Receta nueva", min = 105, trainer = true },
        { spellID = 8, name = "Receta hallada", min = 106, trainer = false },
    },
}
AR.UI.Main.modules.professions:Refresh()
rows = rowsOf(list.model.sections)
local blocked = rows["prof:165:route"]
assert(blocked.title == string.format(AR.L.PROF_ROUTE_BLOCKED, 105))
assert(blocked.subtitle == AR.L.PROF_ROUTE_BLOCKED_SUBTITLE)
local nextBlock = blocked.detail.blocks[#blocked.detail.blocks]
assert(nextBlock.label == AR.L.PROF_NEXT_RECIPES and #nextBlock.steps == 2)
assert(nextBlock.steps[1].text == string.format(AR.L.PROF_NEXT_RECIPE, "Receta nueva", 105))
assert(nextBlock.steps[1].sub == AR.L.PROF_NEXT_TRAINER)
assert(nextBlock.steps[2].sub == AR.L.PROF_NEXT_OTHER)
assert(#blocked.detail.buttons == 1, "sin ruta al vendedor si está atascado")

-- Instructor con coste parcial y ruta.
routes[165] = normalRoute
trainers[165] = {
    count = 2, cost = 500, partial = true, location = { mapID = 2, x = 0.4, y = 0.5 },
    spells = {
        { spellID = 10, name = "Receta A", skill = 75, cost = 300 },
        { spellID = 11, name = "Receta B", skill = 100 },
    },
}
AR.UI.Main.modules.professions:Refresh()
rows = rowsOf(list.model.sections)
local trainer = rows["prof:165:trainer"]
assert(trainer.title == string.format(AR.L.PROF_INSTRUCTOR_TITLE, 2))
assert(trainer.subtitle == string.format(AR.L.PROF_COST_AT_LEAST, AR.Engine.Providers.Money(500)))
assert(trainer.detail.blocks[1].label == AR.L.PROF_INSTRUCTOR_LIST)
assert(trainer.detail.blocks[1].steps[1].text == "Receta A")
assert(trainer.detail.blocks[1].steps[1].sub == string.format(AR.L.PROF_SKILL, 75))
assert(#trainer.detail.buttons == 1 and trainer.detail.buttons[1].text == AR.L.PROF_ROUTE_BUTTON)
mark = nil
trainer.detail.buttons[1].onClick()
assert(mark and mark.destination.mapID == 2)

trainers[165].cost, trainers[165].partial = 0, true
AR.UI.Main.modules.professions:Refresh()
rows = rowsOf(list.model.sections)
assert(rows["prof:165:trainer"].subtitle == AR.L.PROF_COST_UNKNOWN)
trainers[165].cost, trainers[165].partial = 500, false
AR.UI.Main.modules.professions:Refresh()
rows = rowsOf(list.model.sections)
assert(rows["prof:165:trainer"].subtitle == string.format(AR.L.PROF_COST, AR.Engine.Providers.Money(500)))

-- Tope: aviso con ruta al instructor y sin fila de ruta.
caps[165] = true
AR.UI.Main.modules.professions:Refresh()
rows = rowsOf(list.model.sections)
assert(rows["prof:165:route"] == nil)
local cap = rows["prof:165:cap"]
assert(cap.title == string.format(AR.L.PROF_CAP, 225))
assert(cap.subtitle == AR.L.PROF_CAP_SUBTITLE)
assert(cap.detail.buttons[1].text == AR.L.PROF_ROUTE_BUTTON)
mark = nil
cap.detail.buttons[1].onClick()
assert(mark and mark.destination.mapID == 2)
caps[165] = false

-- Donde subir: filtra por rango y bando, y no lleva botón de ruta.
AR.UI.Main.modules.professions:Refresh()
rows = rowsOf(list.model.sections)
local zones = rows["prof:393:zones"]
assert(zones.title == AR.L.PROF_ZONES)
assert(zones.subtitle == "Map A, Map D")
assert(zones.detail.blocks[1].steps[1].sub == string.format(AR.L.PROF_ZONE_LEVEL, 10, 20))
assert(zones.detail.blocks[1].steps[2].sub == nil)
assert(zones.detail.buttons == nil)
assert(rows["prof:356:zones"] and rows["prof:356:zones"].subtitle == "Map E")
AR.State.char.faction = "Horde"
AR.UI.Main.modules.professions:Refresh()
rows = rowsOf(list.model.sections)
assert(rows["prof:393:zones"].subtitle == "Map C, Map D")
AR.State.char.faction = "Alliance"
AR.State.professions[2].rank = 130
AR.UI.Main.modules.professions:Refresh()
rows = rowsOf(list.model.sections)
assert(rows["prof:393:zones"].subtitle == "Map B")

-- Profesión sin nada que recomendar: una fila tenue.
local cooking = rows["prof:185:empty"]
assert(cooking and cooking.dim == true and cooking.title == AR.L.PROF_NOTHING)
assert(rows["prof:185:route"] == nil and rows["prof:185:trainer"] == nil)

-- En combate no se reconstruye ni se cambia el objetivo.
local before = list.model
local targetBefore = AR.ProfessionRoute.GetTarget(165)
AR.State.inCombat = true
AR.UI.Main.modules.professions:Refresh()
assert(list.model == before)
rowsOf(list.model.sections)["prof:165:route"].detail.buttons[1].onClick()
assert(AR.ProfessionRoute.GetTarget(165) == targetBefore)
AR.State.inCombat = false
