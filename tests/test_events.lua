local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
local direct, grouped = 0, 0
local function onEvent(event, value) direct = direct + value end
local function onBurst(event, value) grouped = grouped + value end
AR.Events:On("TEST_EVENT", onEvent)
AR.Events:OnThrottled("TEST_EVENT", onBurst)
mock.event("TEST_EVENT", 1)
mock.event("TEST_EVENT", 2)
assert(direct == 3 and grouped == 0)
assert(#C_Timer.queue == 1 and C_Timer.queue[1].seconds == 0.5)
mock.flushTimers()
assert(grouped == 2)
AR.Events:Off("TEST_EVENT", onBurst)
mock.event("TEST_EVENT", 4)
mock.flushTimers()
assert(grouped == 2 and direct == 7)
AR.Events:Off("TEST_EVENT", onEvent)
assert(not AR.Events.frame.events.TEST_EVENT)
mock.event("TEST_EVENT", 8)
assert(direct == 7)
local immediate = 0
C_Timer = nil
AR.Events:OnThrottled("NO_TIMER", function() immediate = immediate + 1 end)
mock.event("NO_TIMER")
assert(immediate == 1)
