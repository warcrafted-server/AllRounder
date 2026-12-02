local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
local Needs = AR.Engine.Needs

local function close(value, expected)
    return type(value) == "number" and math.abs(value - expected) < 1e-9
end

local state = {
    quests = {
        objectives = {
            { questID = 10, questTitle = "Quest A", type = "item", index = 1, itemName = "Shared", have = 1, need = 3 },
            { questID = 10, questTitle = "Quest A", type = "item", index = 2, itemName = "Quest only", have = 0, need = 2 },
            { questID = 10, questTitle = "Quest A", type = "monster", index = 1, itemName = "Beast", have = 0, need = 4 },
            { questID = 11, questTitle = "Quest B", type = "item", index = 1, itemName = "No data", have = 0, need = 1 },
            { questID = 12, questTitle = "Quest C", type = "item", index = 1, itemName = "Done", have = 2, need = 2 },
        },
    },
}
local data = {
    objectives = {
        [10] = { i = {
            { id = 501, drop = { 700 }, pct = { [700] = 20 } },
            { id = 502, drop = { 701 }, pct = { [701] = 40 } },
        } },
        [11] = { i = { { drop = { 702 } } } },
        [12] = { i = { { id = 503, drop = { 700 } } } },
    },
}

local deps = {
    goals = function()
        return {
            { item = 501, count = 5, have = 2, done = false, name = "Shared" },
            { item = 504, count = 1, have = 0, done = false, name = "Goal only" },
            { item = 505, count = 1, have = 1, done = true, name = "Done goal" },
        }
    end,
    routes = function()
        return {
            { profession = "Minería", materials = {
                { itemID = 502, name = "Ore", need = 4, have = 1, missing = 3 },
                { itemID = 504, name = "Bar", need = 2, have = 2, missing = 0 },
                { itemID = 506, name = "Gem", need = 1, have = 0, missing = 1 },
            } },
        }
    end,
}

-- Orden: misión, objetivo y material; sin repetir objeto y sin los completados.
local rows = Needs.List(state, data, deps)
assert(#rows == 4, "cuatro filas sin repetir")
assert(rows[1].kind == "quest" and rows[1].itemID == 501 and rows[1].label == "Quest A")
assert(rows[1].have == 1 and rows[1].need == 3 and rows[1].missing == 2)
assert(rows[2].kind == "quest" and rows[2].itemID == 502 and rows[2].name == "Quest only")
assert(rows[3].kind == "goal" and rows[3].itemID == 504 and rows[3].have == 0 and rows[3].need == 1)
assert(rows[4].kind == "material" and rows[4].itemID == 506 and rows[4].label == "Minería")
assert(rows[4].missing == 1)

-- ForNpc por el drop de itemSources: sin muertes pero con probabilidad observada.
data.itemSources = {
    [501] = { drop = { 700 }, pct = { [700] = 10 }, seen = { 700 } },
    [506] = { drop = { 700 } },
}
local function totals(values)
    values = values or {}
    return function(npc, item)
        local entry = values[npc .. ":" .. item]
        return entry and entry[1] or 0, entry and entry[2] or 0
    end
end
local found = Needs.ForNpc(700, state, data, { goals = deps.goals, routes = deps.routes,
    totals = totals({ ["700:501"] = { 10, 2 } }) })
assert(#found == 2, "los dos objetos que suelta")
assert(found[1].kind == "quest" and found[1].itemID == 501)
assert(close(found[1].rate.p, (0.1 * 10 + 2) / 20) and found[1].rate.observed == true,
    "la mezcla usa lo observado y lo propio")
assert(found[2].itemID == 506 and found[2].rate == nil, "sin pct ni observación no hay probabilidad")

-- ForNpc por el drop del objetivo de misión, con su probabilidad.
found = Needs.ForNpc(701, state, data, { goals = deps.goals, routes = deps.routes, totals = totals() })
assert(#found == 1 and found[1].itemID == 502)
assert(close(found[1].rate.p, 0.4) and found[1].rate.observed == false, "probabilidad del objetivo sin observar")

-- ForNpc por lo que has visto tú, aunque no esté en ningún drop.
found = Needs.ForNpc(702, state, data, { goals = deps.goals, routes = deps.routes,
    totals = totals({ ["702:506"] = { 4, 1 } }) })
assert(#found == 1 and found[1].itemID == 506, "lo observado también cuenta")
assert(close(found[1].rate.p, 1.5 / 5) and found[1].rate.observed == true)

-- ForItem: misión, objetivo, material, reactivo, libro y mejor fuente.
state.char = { faction = "Alliance" }
state.library = { ownedCount = 3, total = 40 }
data.books = {
    [600] = { quests = { { quest = 20 } } },
    [601] = { quests = { { quest = 21 } } },
}
data.quests = {
    [20] = { turnin = { 800, 801 } },
    [21] = { turnin = { 803 } },
}
data.npcs = {
    [800] = { name = { en = "Horde turn-in" }, side = "H", pos = { { m = 5 } } },
    [801] = { name = { en = "Alliance turn-in" }, side = "A", pos = { { m = 6 } } },
    [803] = { name = { en = "No zone" }, side = "A", pos = { { m = 999 } } },
}
data.zones = {
    [5] = { name = { en = "Horde zone" } },
    [6] = { name = { en = "Alliance zone" } },
}
local itemDeps = {
    goals = deps.goals,
    routes = deps.routes,
    isReagent = function(itemID) return itemID == 508 end,
    bestKill = function(itemID)
        if itemID == 501 then return { name = "Wolf", rate = { p = 0.25, observed = false } } end
        if itemID == 504 then return { name = "Boar", rate = nil } end
        return nil
    end,
}

local lines = Needs.ForItem(501, state, data, itemDeps)
assert(#lines == 2, "misión y mejor fuente")
assert(lines[1].text == string.format(AR.L.TOOLTIP_ITEM_QUEST, "Quest A", 1, 3))
assert(lines[1].color[1] == 1 and lines[1].color[2] == 0.82 and lines[1].color[3] == 0)
assert(lines[2].text == string.format(AR.L.TOOLTIP_ITEM_SOURCE, "Wolf", string.format(AR.L.WHERE_PCT_UNSEEN, 25)))

lines = Needs.ForItem(504, state, data, itemDeps)
assert(#lines == 2 and lines[1].text == string.format(AR.L.TOOLTIP_ITEM_GOAL, 0, 1))
assert(lines[2].text == string.format(AR.L.TOOLTIP_ITEM_SOURCE_PLAIN, "Boar"), "sin probabilidad, la fuente va sin porcentaje")

lines = Needs.ForItem(506, state, data, itemDeps)
assert(#lines == 1, "material de la ruta")
assert(lines[1].text == string.format(AR.L.TOOLTIP_ITEM_MATERIAL, "Minería", 1))

lines = Needs.ForItem(508, state, data, itemDeps)
assert(#lines == 1 and lines[1].text == AR.L.TOOLTIP_ITEM_REAGENT, "reactivo de tus recetas")
assert(lines[1].color[1] == 0.6 and lines[1].color[2] == 0.6 and lines[1].color[3] == 0.6, "el reactivo va en gris")

-- El libro elige el PNJ de tu facción y la zona de su primera posición.
lines = Needs.ForItem(600, state, data, itemDeps)
assert(#lines == 2, "libro y entrega")
assert(lines[1].text == string.format(AR.L.TOOLTIP_ITEM_BOOK, 3, 40))
assert(lines[2].text == string.format(AR.L.TOOLTIP_ITEM_TURNIN, "Alliance turn-in", "Alliance zone"))
state.char.faction = "Horde"
lines = Needs.ForItem(600, state, data, itemDeps)
assert(lines[2].text == string.format(AR.L.TOOLTIP_ITEM_TURNIN, "Horde turn-in", "Horde zone"))
state.char.faction = "Alliance"

-- Sin zona del PNJ, la línea de entrega no sale.
lines = Needs.ForItem(601, state, data, itemDeps)
assert(#lines == 1 and lines[1].text == string.format(AR.L.TOOLTIP_ITEM_BOOK, 3, 40))

-- Un objeto que no te sirve no da ninguna línea.
assert(#Needs.ForItem(9999, state, data, itemDeps) == 0)
