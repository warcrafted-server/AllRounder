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
local expected = { "class.tips", "class.ranks", "general.debug", "general.minimap", "general.scale", "general.language",
    "glow.enabled", "glow.brightness","glow.herb", "glow.ore", "glow.chest", "glow.quest",
    "glow.all", "glow.hideIcon", "learn.tooltip",
    "learn.eventNotice", "learn.trainAll", "learn.spellGroups", "screen.buffs", "screen.bags", "screen.nap", "test.amount", "test.choice",
    "threat.enabled", "threat.style", "threat.view", "threat.solo", "threat.warn", "threat.sound", "threat.scale",
    "screen.tooltip", "screen.tooltipCombat", "tooltip.items" }
assert(#listed == #expected, #listed)
for index, key in ipairs(expected) do assert(listed[index].key == key, key) end
AllRounderDB.debug = true
mock.event("ADDON_LOADED", "AllRounder")
assert(AllRounderDB.settings.test.choice == "b")
assert(AllRounderDB.debug == nil and AR.Settings:Get("general.debug") == true)
