local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
function UnitLevel() end
C_QuestLog = { GetInfo = function() end }
assert(AR.Compat:has("UnitLevel"))
assert(AR.Compat:has("C_QuestLog.GetInfo"))
assert(not AR.Compat:has("C_QuestLog.Missing"))
C_QuestLog = false
assert(not AR.Compat:has("C_QuestLog.GetInfo"))
assert(not AR.Compat:has("C_QuestLog.GetInfo.More"))
assert(#AR.Compat.capabilities == 10)
local ok, value = AR.Compat:call(function() return 42 end)
assert(ok and value == 42)
