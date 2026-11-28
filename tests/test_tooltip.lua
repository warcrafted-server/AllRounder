local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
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
AR.Data.vendors = { [299] = { items = { { i = 88 } } } }
AR.Data.trainers = { MAGE = { 299 } }
AR.Data.classSpells = { MAGE = { { id = 4, lvl = 1, rank = 1, name = { en = "Arcane Bolt" } } } }

local lines = AR.Tooltip.Lines(299, AR.State, AR.Data)
assert(#lines == 5, "objetivos de matar, botín, vendedor explícito, vendedor por datos e instructor")
assert(lines[1].text == string.format(AR.L.TOOLTIP_QUEST_TARGET, "Wolf trouble", 1, 4))
assert(lines[2].text == string.format(AR.L.TOOLTIP_DROP_PCT, "Pelt", 25, 1, 3))
assert(lines[3].text == string.format(AR.L.TOOLTIP_VENDOR, "Pelt", 2))
assert(lines[4].text == string.format(AR.L.TOOLTIP_VENDOR, "Herb", 2))
assert(lines[5].text == string.format(AR.L.TOOLTIP_TRAINER, 1))
assert(#AR.Tooltip.Lines(299, AR.State, AR.Data) == #lines, "sin líneas duplicadas")
assert(#AR.Tooltip.Lines(300, AR.State, AR.Data) == 0, "sin coincidencias para otro PNJ")
local plainDrop = AR.Tooltip.Lines(299,
    { quests = { objectives = { { questID = 4, type = "item", index = 1, itemName = "Claw", have = 0, need = 1 } } } },
    { objectives = { [4] = { i = { { id = 90, drop = { 299 } } } } } })
assert(plainDrop[1].text == string.format(AR.L.TOOLTIP_DROP, "Claw", 0, 1), "botín sin porcentaje")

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
assert(TooltipDataProcessor.registrations == 1, "el hook se registra una sola vez")

local wasSecret = issecretvalue
issecretvalue = function(value) return value == "secret" end
assert(#show("secret") == 0, "guid secreto ignorado")
assert(#show("Player-0-0-0-0-0-00001") == 0, "tipo de unidad no admitido")
issecretvalue = wasSecret
