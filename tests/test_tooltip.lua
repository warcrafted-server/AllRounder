local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
Enum.TooltipDataType.Item = 2
mock.event("ADDON_LOADED", "AllRounder")
mock.event("PLAYER_LOGIN")

AR.State.char.class, AR.State.char.level = "MAGE", 10
AR.State.spells.isKnown = function() return false end
AR.State.quests.objectives = {
    { questID = 1, questTitle = "Wolf trouble", type = "monster", index = 1, have = 1, need = 4 },
    { questID = 1, questTitle = "Wolf trouble", type = "monster", index = 1, have = 1, need = 4 },
    { questID = 2, questTitle = "Wolf pelts", type = "item", index = 1, itemName = "Pelt", have = 1, need = 3 },
    { questID = 3, questTitle = "Herbs", type = "item", index = 1, itemName = "Herb", have = 0, need = 2 },
}
AR.Data.objectives = {
    [1] = { k = { 299 } },
    [2] = { i = { { id = 77, drop = { 299 }, pct = { [299] = 25 }, vendor = { 299 } } } },
    [3] = { i = { { id = 88 } } },
}
AR.Data.itemSources = { [77] = { drop = { 299 }, pct = { [299] = 25 } } }
AR.Data.vendors = { [299] = { items = { { i = 88 } } } }
AR.Data.trainers = { MAGE = { 299 } }
AR.Data.classSpells = { MAGE = { { id = 4, lvl = 1, rank = 1, name = { en = "Arcane Bolt" } } } }

local lines = AR.Tooltip.Lines(299, AR.State, AR.Data)
assert(#lines == 5, "objetivos de matar, botín, vendedor explícito, vendedor por datos e instructor")
assert(lines[1].text == string.format(AR.L.TOOLTIP_QUEST_TARGET, "Wolf trouble", 1, 4))
assert(lines[2].text == string.format(AR.L.TOOLTIP_DROP_PCT, "Pelt", "~25 %", 1, 3),
    "el porcentaje no observado lleva «~»")
assert(lines[3].text == string.format(AR.L.TOOLTIP_VENDOR, "Pelt", 2))
assert(lines[4].text == string.format(AR.L.TOOLTIP_VENDOR, "Herb", 2))
assert(lines[5].text == string.format(AR.L.TOOLTIP_TRAINER, 1))
assert(#AR.Tooltip.Lines(299, AR.State, AR.Data) == #lines, "sin líneas duplicadas")
assert(#AR.Tooltip.Lines(300, AR.State, AR.Data) == 0, "sin coincidencias para otro PNJ")
local plainDrop = AR.Tooltip.Lines(299,
    { quests = { objectives = { { questID = 4, type = "item", index = 1, itemName = "Claw", have = 0, need = 1 } } } },
    { objectives = { [4] = { i = { { id = 90, drop = { 299 } } } } } })
assert(plainDrop[1].text == string.format(AR.L.TOOLTIP_DROP, "Claw", 0, 1), "botín sin porcentaje")

-- Un objetivo de farmeo y un material salen después de las misiones, en ese orden.
local mixed = AR.Tooltip.Lines(299, { quests = { objectives = {} } }, {
    itemSources = {
        [501] = { drop = { 299 }, pct = { [299] = 20 }, seen = { 299 } },
        [502] = { drop = { 299 } },
    },
}, {
    goals = function() return { { item = 501, count = 5, have = 1, done = false, name = "Farm ore" } } end,
    routes = function()
        return { { profession = "Minería", materials = {
            { itemID = 502, name = "Rough stone", need = 4, have = 1, missing = 3 },
        } } }
    end,
    totals = function(_, item) if item == 502 then return 4, 1 end return 0, 0 end,
})
assert(#mixed == 2, "un objetivo y un material")
assert(mixed[1].text == string.format(AR.L.TOOLTIP_DROP_GOAL, "Farm ore", "20 %", 1, 5))
assert(mixed[2].text == string.format(AR.L.TOOLTIP_DROP_MATERIAL, "Rough stone", "30 %", "Minería", 3))

local callback = TooltipDataProcessor.callbacks[Enum.TooltipDataType.Unit]
assert(type(callback) == "function", "enganche de tooltip registrado")
local function show(guid)
    local tooltip = { lines = {} }
    function tooltip:AddLine(text, r, g, b) self.lines[#self.lines + 1] = { text, r, g, b } end
    callback(tooltip, { guid = guid })
    return tooltip.lines
end
local painted = show("Creature-0-3-0-1-299-00001")
assert(#painted == 4 and painted[1][1] == AR.L.TOOLTIP_PREFIX .. lines[1].text)
assert(painted[1][2] == 1 and painted[1][3] == 0.82 and painted[1][4] == 0)
assert(painted[4][1] == string.format(AR.L.TOOLTIP_MORE, 2) and painted[4][2] == 0.6)
mock.shiftDown = true
painted = show("Vehicle-0-3-0-1-299-00001")
assert(#painted == 5 and painted[5][1] == lines[5].text, "Mayús muestra todas las líneas")
mock.shiftDown = false

AR.Settings:Set("screen.tooltip", false)
assert(#show("Creature-0-3-0-1-299-00001") == 0, "ajuste general desactivado")
AR.Settings:Set("screen.tooltip", true)
AR.State.inCombat = true
AR.Settings:Set("screen.tooltipCombat", false)
assert(#show("Creature-0-3-0-1-299-00001") == 0, "oculto en combate según el ajuste")
AR.Settings:Set("screen.tooltipCombat", true)
assert(#show("Creature-0-3-0-1-299-00001") == 4, "visible en combate si se activa")
AR.State.inCombat = false
assert(TooltipDataProcessor.registrations == 2, "los dos hooks se registran una sola vez")

local wasSecret = issecretvalue
issecretvalue = function(value) return value == "secret" end
assert(#show("secret") == 0, "guid secreto ignorado")
assert(#show("Player-0-0-0-0-0-00001") == 0, "tipo de unidad no admitido")
issecretvalue = wasSecret

-- Con tooltip.materials desactivado, el material no sale.
local savedGoals, savedQuery, savedProfessions = AR.Goals.List, AR.ProfessionRoute.Query, AR.State.professions
AR.State.quests.objectives = {}
AR.State.professions = { { name = "Minería", skillLine = 186 } }
AR.Goals.List = function() return {} end
AR.ProfessionRoute.Query = function()
    return { materials = { { itemID = 502, name = "Rough stone", need = 4, have = 1, missing = 3 } } }
end
local materialData = { itemSources = { [502] = { drop = { 299 } } } }
local materials = AR.Tooltip.Lines(299, AR.State, materialData)
assert(#materials == 1, "el material que falta sale")
assert(materials[1].text == string.format(AR.L.TOOLTIP_DROP_MATERIAL_PLAIN, "Rough stone", "Minería", 3))
assert(AR.Settings:Set("tooltip.materials", false))
assert(#AR.Tooltip.Lines(299, AR.State, materialData) == 0, "el ajuste quita el material")
assert(AR.Settings:Set("tooltip.materials", true))
assert(#AR.Tooltip.Lines(299, AR.State, materialData) == 1, "al reactivarlo vuelve")
AR.Goals.List, AR.ProfessionRoute.Query, AR.State.professions = savedGoals, savedQuery, savedProfessions

-- Tooltip de objeto: para qué te sirve y su mejor fuente.
local itemCallback = TooltipDataProcessor.callbacks[Enum.TooltipDataType.Item]
assert(type(itemCallback) == "function", "enganche de tooltip de objeto registrado")
local function showItem(id)
    local tooltip = { lines = {} }
    function tooltip:AddLine(text, r, g, b) self.lines[#self.lines + 1] = { text, r, g, b } end
    itemCallback(tooltip, { id = id })
    return tooltip.lines
end

local savedFaction = AR.State.char.faction
AR.State.char.faction = "Alliance"
AR.State.quests.objectives = {
    { questID = 40, questTitle = "Pelt quest", type = "item", index = 1, itemName = "Quest thing", have = 1, need = 3 },
}
AR.Data.objectives[40] = { i = { { id = 9001 } } }
AR.Data.itemSources[9001] = { drop = { 9002 }, pct = { [9002] = 40 } }
AR.Data.npcs[9002] = { name = { en = "Source beast" }, side = "A" }

local paintedItem = showItem(9001)
assert(#paintedItem == 2, "misión y mejor fuente en el tooltip de objeto")
assert(paintedItem[1][1] == AR.L.TOOLTIP_PREFIX .. string.format(AR.L.TOOLTIP_ITEM_QUEST, "Pelt quest", 1, 3))
assert(paintedItem[2][1] == string.format(AR.L.TOOLTIP_ITEM_SOURCE, "Source beast",
    string.format(AR.L.WHERE_PCT_UNSEEN, 40)))
assert(#showItem(9003) == 0, "un objeto que no te sirve no añade nada")

AR.Settings:Set("tooltip.items", false)
assert(#showItem(9001) == 0, "el ajuste quita el tooltip de objeto")
AR.Settings:Set("tooltip.items", true)
assert(#showItem(9001) == 2, "al reactivarlo vuelve")

-- La caché de 5 s evita recalcular y caduca sola.
AR.State.quests.objectives[1].have = 2
assert(showItem(9001)[1][1]:find("1/3", 1, true) ~= nil, "la caché evita recalcular")
mock.now = mock.now + 10
assert(showItem(9001)[1][1]:find("2/3", 1, true) ~= nil, "la caché caduca a los 5 s")

issecretvalue = function(value) return value == "secret" end
assert(#showItem("secret") == 0, "id secreto ignorado")
assert(#showItem("9001") == 0, "id que no es un número ignorado")
issecretvalue = wasSecret
AR.State.quests.objectives, AR.State.char.faction = {}, savedFaction
