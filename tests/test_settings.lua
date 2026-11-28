local mock = dofile("tests/wowmock.lua")
AllRounderDB = nil
local AR = mock.loadAddon("AllRounder")
local applied, changedKey, changes = nil, nil, 0
AR.Settings:Define({ key = "test.choice", type = "choice", default = "a", values = { "a", "b" }, section = "test", order = 2 })
AR.Settings:Define({ key = "test.amount", type = "number", default = 3, min = 1, max = 5, section = "test", order = 1, apply = function(value) applied = value end })
AR.Settings:OnChange(function(key)
    changedKey = key
    changes = changes + 1
end)
assert(AR.Settings:Get("general.debug") == false and AR.Settings:Get("test.choice") == "a")
assert(AR.Settings:Set("test.choice", "b") and AR.Settings:Get("test.choice") == "b")
assert(changedKey == "test.choice" and changes == 1)
assert(not AR.Settings:Set("test.choice", "c"))
assert(AR.Settings:Set("test.amount", 5) and applied == 5 and changes == 2)
assert(not AR.Settings:Set("test.amount", 6))
local listed = AR.Settings:List()
assert(listed[1].key == "general.debug" and listed[2].key == "general.minimap" and listed[3].key == "general.scale" and listed[4].key == "general.language" and listed[5].key == "screen.buffs" and listed[6].key == "screen.bags" and listed[7].key == "screen.range" and listed[8].key == "screen.rangeReady" and listed[9].key == "screen.rangeScale" and listed[10].key == "screen.tooltip" and listed[11].key == "screen.tooltipCombat" and listed[12].key == "test.amount")
assert(AR.Settings:Set("screen.rangeScale", 1.1) and AR.Settings:Get("screen.rangeScale") == 1.1, "acepta escalas decimales")
AllRounderDB.debug = true
mock.event("ADDON_LOADED", "AllRounder")
assert(AllRounderDB.settings.test.choice == "b")
assert(AllRounderDB.debug == nil and AR.Settings:Get("general.debug") == true)
