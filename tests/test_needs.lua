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
