local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
for index = #AR.Engine.providers, 1, -1 do table.remove(AR.Engine.providers, index) end
AllRounderCharDB = {}
AR.L._enUS.TEST_TITLE = "Test title"
AR.L._enUS.TEST_REASON = "Reason %s"

local W = AR.Engine.Weights
local op = { id = "score", kind = "test", conf = "CJ", category = "xp" }
W.VALUE.test = 100
assert(AR.Engine:Score(op, { char = { level = 10 } }) == 100)
assert(AR.Engine:Score({ id = "goal", kind = "test", conf = "CJ", category = "professions" }, {}) == 100)
assert(AR.Engine:Score({ id = "confidence", kind = "test", conf = "HC" }, {}) == 60)
assert(AR.Engine:Score({ id = "unknown", kind = "test", conf = "DESC" }, {}) == 0)
assert(AR.Engine:Score({ id = "map", kind = "test", conf = "CJ", location = { mapID = 4 } }, { loc = { mapID = 4 } }) == 120)
assert(AR.Engine:Score({ id = "urgent", kind = "test", conf = "CJ", urgent = true }, {}) == 130)
assert(AR.Engine:Score({ id = "both", kind = "test", conf = "CJ", urgent = true, location = { mapID = 4 } }, { loc = { mapID = 4 } }) == 150)

local levelOp = { id = "level", kind = "test", conf = "CJ", level = { min = 10, max = 20 } }
assert(AR.Engine:Score(levelOp, { char = { level = 20 } }) == 100)
assert(AR.Engine:Score(levelOp, { char = { level = 22.5 } }) == 50)
assert(AR.Engine:Score(levelOp, { char = { level = 25 } }) == 0)
assert(AR.Engine:Score(levelOp, { char = { level = 9 } }) == 0)
assert(levelOp.status == "blocked")

local calls = 0
AR.Engine:Register("main", function(state, data)
    calls = calls + 1
    assert(type(data) == "table")
    local list = {}
    for index = 1, 7 do
        list[#list + 1] = { id = string.format("item-%02d", index), kind = "test", title = "TEST_TITLE", conf = "CJ" }
    end
    list[#list + 1] = { id = "item-01", kind = "test", conf = "CJ" }
    list[#list + 1] = { id = "blocked", kind = "test", conf = "CJ", level = { min = 20 } }
    list[#list + 1] = { id = "done", kind = "test", conf = "CJ", status = "done" }
    list[#list + 1] = { id = "inactive", kind = "test", conf = "CJ", status = "unrecognized" }
    list[#list + 1] = { id = "no-score", kind = "test", conf = "DESC" }
    return list
end, "xp")
AR.Engine:Register("broken", function()
    error("provider failure")
end)
AR.State.char.level = 10
local result = AR.Engine:Evaluate(AR.State)
assert(#result.top == 5)
assert(#result.rest == 2)
assert(#result.blocked == 1 and result.blocked[1].id == "blocked")
for index = 1, #result.top - 1 do
    assert(result.top[index].id < result.top[index + 1].id)
end
assert(AR.Engine:FormatTitle(result.top[1]) == "Test title")
assert(AR.Engine:FormatReasons({ reasons = { { "TEST_REASON", 3 } } })[1] == "Reason 3")

assert(AR.Engine:Dismiss("item-01"))
result = AR.Engine:Evaluate(AR.State)
for _, item in ipairs(result.top) do
    assert(item.id ~= "item-01")
end
assert(AR.Engine:Restore("item-01"))
result = AR.Engine:Evaluate(AR.State)
assert(result.top[1].id == "item-01")

local progress = AR.Engine:Evaluate(AR.State)
for _, list in ipairs({ progress.top, progress.rest }) do
    for _, item in ipairs(list) do
        assert(item.id ~= "no-score")
    end
end
AR.Engine:Register("started", function()
    return { { id = "aaa-started", kind = "test", conf = "CJ", status = "inprogress" } }
end)
assert(AR.Engine:Evaluate(AR.State).top[1].id == "aaa-started")
local notices = 0
AR.Engine:OnChange(function()
    notices = notices + 1
    AR.Engine:Results()
end)

local lazyCalls = 0
AR.Engine:Register("lazy", function()
    lazyCalls = lazyCalls + 1
    return {}
end)
local first = AR.Engine:Results()
local seen = notices
assert(AR.Engine:Results() == first and notices == seen)
assert(lazyCalls == 1)
AR.StateManager:Register("probe", function(state)
    state.probe = (state.probe or 0) + 1
end)
AR.StateManager:Refresh("probe")
mock.flushTimers()
assert(AR.Engine:Results() ~= first)
assert(lazyCalls == 2)
