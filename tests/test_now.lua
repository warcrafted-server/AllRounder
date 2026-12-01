local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounderDev")
AR.Data.quests, AR.Data.dungeons = {}, {}
mock.event("ADDON_LOADED", "AllRounderDev")

local opportunities = {}
for index = 1, 8 do
    opportunities[#opportunities + 1] = {
        id = "now-" .. index, kind = "quest", conf = "CJ", titleText = "Oportunidad " .. index,
        reasons = { { "NOW_WHY" }, { "NOW_TRAVEL" } },
        location = index == 1 and { mapID = 2, x = 0.4, y = 0.6 } or nil,
    }
end
opportunities[#opportunities + 1] = {
    id = "later-1", kind = "quest", conf = "CJ", titleText = "Más adelante",
    level = { min = 20 }, reasons = { { "NOW_WHY" } },
}
-- Objetivo de misión con objeto: la recomendación del motor lleva su id.
opportunities[2].itemID = 2589
AR.UI.Toggle()
local module = AR.UI.Main.modules.now
local list = module.list
assert(list.empty:IsShown() == true)
assert(list.empty.body.text == AR.L.NOW_EMPTY_BODY)

AR.State.char.level = 10
AR.Engine:Register("test-now", function() return opportunities end, "quest")
AR.UI.Main:Refresh()
local model = list.model
assert(list.empty:IsShown() == false)
assert(model.sections[1].title == AR.L.NOW_SECTION_NOW)
assert(#model.sections[1].rows > 0 and model.sections[1].count == #model.sections[1].rows)
assert(#model.sections[2].rows > 0)
local laterRow
for _, row in ipairs(model.sections[3].rows) do if row.key == "later-1" then laterRow = row end end
assert(laterRow and laterRow.meta == string.format(AR.L.NOW_LEVEL, 20))
assert(laterRow.dim == true)

local first = model.sections[1].rows[1]
local second = model.sections[1].rows[2]
local secondWidget
for _, row in ipairs(list.rows.used) do if row.data.title == second.title then secondWidget = row end end
assert(secondWidget and secondWidget.onClick)
secondWidget.onClick()
assert(list.selectedKey == second.key)
AR.UI.Main:Refresh()
assert(list.selectedKey == second.key)
assert(list.model.sections[1].rows[2].detail.blocks[1].text:find(AR.L.NOW_TRAVEL, 1, true))

local routeRow = model.sections[1].rows[1]
assert(routeRow.detail.buttons[1].text == AR.L.NOW_ROUTE)
local marked
AR.Waypoint.Mark = function(_, destination, opts)
    marked = { destination = destination, opts = opts }
end
routeRow.detail.buttons[1].onClick()
assert(marked.destination.mapID == 2 and marked.destination.x == 0.4 and marked.destination.y == 0.6)
assert(marked.opts.openMap == true)
assert(model.sections[3].rows[1].detail.buttons[1].text ~= AR.L.NOW_ROUTE)

-- La recomendación con objeto lleva «Dónde» y consulta ese objeto; sin objeto no hay botón.
local whereRow, plainRow
for _, row in ipairs(model.sections[1].rows) do
    if row.key == "now-2" then whereRow = row elseif row.key == "now-3" then plainRow = row end
end
assert(whereRow ~= nil and plainRow ~= nil)
local whereButton = whereRow.detail.buttons[#whereRow.detail.buttons]
assert(whereButton.text == AR.L.WHERE_BUTTON and whereButton.primary ~= true)
assert(plainRow.detail.buttons[#plainRow.detail.buttons].text ~= AR.L.WHERE_BUTTON, "sin objeto no hay «Dónde»")
local shown
AR.UI.Where.Show = function(_, itemID) shown = itemID end
whereButton.onClick()
assert(shown == 2589, "el botón consulta el objeto de la recomendación")
shown = nil
AR.State.inCombat = true
whereButton.onClick()
assert(shown == nil, "en combate no consulta")
AR.State.inCombat = false

local frames = #mock.frames
AR.UI.Main:Refresh()
AR.UI.Main:Refresh()
assert(#mock.frames == frames)

local dismiss
for _, row in ipairs(model.sections[1].rows) do
    if row.key == "now-1" then dismiss = row.detail.buttons[2].onClick end
end
dismiss()
for _, row in ipairs(list.model.sections[1].rows) do assert(row.key ~= "now-1") end

local oldModel = list.model
AR.State.inCombat = true
AR.Engine:Register("test-combat", function() return opportunities end, "quest")
assert(list.model == oldModel)
assert(#mock.frames == frames)
