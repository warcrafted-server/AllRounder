local ADDON, AR = ...

local completedCache = {}
local collectors = {}
local listeners = {}
local notifyPending = false
local eventParts = {}
local eventRegistered = {}

AR.State = {
    char = {},
    loc = {},
    quests = { inLog = {}, items = {}, objectives = {} },
    auras = {},
    inCombat = false,
    now = nil,
}

local function isCompleted(questID)
    if questID == nil then
        return false
    end
    if completedCache[questID] ~= nil then
        return completedCache[questID]
    end
    if not AR.Compat:has("C_QuestLog.IsQuestFlaggedCompleted") then
        return false
    end
    local ok, value = AR.Compat:call(C_QuestLog.IsQuestFlaggedCompleted, questID)
    value = ok and value == true or false
    completedCache[questID] = value
    return value
end

AR.State.quests.isCompleted = isCompleted
AR.State.quests.missingByName = function(name)
    local key = AR.Parse.NormalizeName(name)
    local missing = 0
    for _, item in ipairs(AR.State.quests.items) do
        if AR.Parse.NormalizeName(item.name) == key then
            missing = missing + item.missing
        end
    end
    return missing > 0 and missing or nil
end

local function notify()
    notifyPending = false
    for _, listener in ipairs(listeners) do
        listener(AR.State)
    end
end

local function scheduleNotify()
    if notifyPending then
        return
    end
    notifyPending = true
    if AR.Compat:has("C_Timer.After") then
        AR.Compat:call(C_Timer.After, 0.5, notify)
    else
        notify()
    end
end

local function refreshTime()
    if AR.Compat:has("GetTime") then
        local ok, value = AR.Compat:call(GetTime)
        if ok then
            AR.State.now = value
        end
    end
end

local function onEvent(event, ...)
    if event == "PLAYER_REGEN_DISABLED" then
        AR.State.inCombat = true
    elseif event == "PLAYER_REGEN_ENABLED" then
        AR.State.inCombat = false
    elseif event == "QUEST_TURNED_IN" then
        completedCache = {}
    end
    if event == "UNIT_AURA" and (...) ~= "player" then
        return
    end
    local parts = eventParts[event] or {}
    for part in pairs(parts) do
        AR.StateManager:Refresh(part)
    end
end

local auraPending = false

-- Se filtra antes de agrupar: la agrupación solo conserva el último aviso y el de otra unidad taparía el propio.
local function onUnitAura(event, unit)
    if unit ~= "player" or auraPending then
        return
    end
    auraPending = true
    local function flush()
        auraPending = false
        onEvent(event, unit)
    end
    if AR.Compat:has("C_Timer.After") then
        AR.Compat:call(C_Timer.After, 0.5, flush)
    else
        flush()
    end
end

-- El estado de combate no admite retraso.
local IMMEDIATE = { PLAYER_REGEN_DISABLED = true, PLAYER_REGEN_ENABLED = true }

local function listen(event)
    if event == "UNIT_AURA" then
        AR.Events:On(event, onUnitAura)
    elseif IMMEDIATE[event] then
        AR.Events:On(event, onEvent)
    else
        AR.Events:OnThrottled(event, onEvent, 0.5)
    end
end

AR.StateManager = {}

function AR.StateManager:Register(part, collector, events)
    if type(part) ~= "string" or type(collector) ~= "function" then
        return
    end
    collectors[part] = AR.Log:Wrap("State:" .. part, collector)
    for _, event in ipairs(events or {}) do
        eventParts[event] = eventParts[event] or {}
        eventParts[event][part] = true
        if not eventRegistered[event] then
            eventRegistered[event] = true
            listen(event)
        end
    end
end

function AR.StateManager:Refresh(part)
    refreshTime()
    local ran = false
    if part == nil then
        for _, collector in pairs(collectors) do
            collector(AR.State)
            ran = true
        end
    elseif collectors[part] then
        collectors[part](AR.State)
        ran = true
    end
    if ran then
        scheduleNotify()
    end
end

function AR.StateManager:OnChange(fn)
    if type(fn) == "function" then
        listeners[#listeners + 1] = AR.Log:Wrap("State:OnChange", fn)
    end
end

AR.Events:On("PLAYER_LOGIN", function()
    -- Solo al entrar: durante PLAYER_REGEN_DISABLED InCombatLockdown todavía devuelve false.
    if AR.Compat:has("InCombatLockdown") then
        local ok, value = AR.Compat:call(InCombatLockdown)
        if ok then
            AR.State.inCombat = value == true
        end
    end
    AR.StateManager:Refresh()
end)
