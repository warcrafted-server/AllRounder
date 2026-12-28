local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
local Needs = AR.Engine.Needs

local function item(questID, title, index, name, have, need)
    return { questID = questID, questTitle = title, type = "item", index = index, itemName = name, have = have, need = need }
end
local state = {
    char = { faction = "Alliance" }, library = { ownedCount = 3, total = 40 },
    quests = { objectives = {
        item(10, "Quest A", 1, "Shared", 1, 3), item(10, "Quest A", 2, "Quest only", 0, 2),
        { questID = 10, questTitle = "Quest A", type = "monster", index = 1, itemName = "Beast", have = 0, need = 4 },
        item(11, "Quest B", 1, "No data", 0, 1), item(12, "Quest C", 1, "Done", 2, 2),
        item(13, "Quest D", 1, "Shared", 0, 1),
    } },
}
local data = {
    objectives = {
        [10] = { i = { { id = 501, drop = { 700, 702 }, pct = { [700] = 20, [702] = 45 } }, { id = 502, drop = { 701 } } } },
        [11] = { i = { { drop = { 702 } } } },
        [12] = { i = { { id = 503, drop = { 700 } } } },
        [13] = { i = { { id = 501, drop = { 700 } } } },
    },
    books = { [600] = { quests = { { quest = 20 } } }, [601] = { quests = { { quest = 21 } } } },
    quests = { [20] = { turnin = { 800, 801 } }, [21] = { turnin = { 803 } } },
    npcs = {
        [701] = { name = { en = "Boar" } }, [702] = { name = { en = "Wolf" } },
        [800] = { name = { en = "Horde turn-in" }, side = "H", pos = { { m = 5 } } },
        [801] = { name = { en = "Alliance turn-in" }, side = "A", pos = { { m = 6 } } },
        [803] = { name = { en = "No zone" }, side = "A", pos = { { m = 999 } } },
    },
    zones = { [5] = { name = { en = "Horde zone" } }, [6] = { name = { en = "Alliance zone" } } },
}

-- Sin repetir objeto, sin los completados y sin los que no tienen datos.
local rows = Needs.List(state, data)
assert(#rows == 2 and rows[1].itemID == 501 and rows[1].label == "Quest A" and rows[2].itemID == 502)
assert(rows[1].have == 1 and rows[1].need == 3 and rows[2].name == "Quest only")
assert(#Needs.List(nil, nil) == 0)

-- Lo que suelta un PNJ, con su probabilidad si se conoce.
local found = Needs.ForNpc(700, state, data)
assert(#found == 1 and found[1].itemID == 501 and found[1].pct == 20)
found = Needs.ForNpc(701, state, data)
assert(#found == 1 and found[1].itemID == 502 and found[1].pct == nil)
assert(#Needs.ForNpc(999, state, data) == 0)

-- Para qué sirve un objeto: la misión y el PNJ que más lo suelta.
local lines = Needs.ForItem(501, state, data)
assert(#lines == 2 and lines[1].text == string.format(AR.L.TOOLTIP_ITEM_QUEST, "Quest A", 1, 3))
assert(lines[2].text == string.format(AR.L.TOOLTIP_ITEM_SOURCE, "Wolf", string.format(AR.L.PERCENT, 45)))
lines = Needs.ForItem(502, state, data)
assert(lines[2].text == string.format(AR.L.TOOLTIP_ITEM_SOURCE_PLAIN, "Boar"), "sin probabilidad, sin porcentaje")

-- El libro elige el PNJ de tu facción y la zona de su primera posición.
lines = Needs.ForItem(600, state, data)
assert(#lines == 2 and lines[1].text == string.format(AR.L.TOOLTIP_ITEM_BOOK, 3, 40))
assert(lines[2].text == string.format(AR.L.TOOLTIP_ITEM_TURNIN, "Alliance turn-in", "Alliance zone"))
state.char.faction = "Horde"
assert(Needs.ForItem(600, state, data)[2].text == string.format(AR.L.TOOLTIP_ITEM_TURNIN, "Horde turn-in", "Horde zone"))
state.char.faction = "Alliance"
assert(#Needs.ForItem(601, state, data) == 1, "sin zona del PNJ, la línea de entrega no sale")
assert(#Needs.ForItem(9999, state, data) == 0)
