local ADDON, AR = ...

local W = AR.Engine.Weights
local providers = {}
local listeners = {}
local stale = true
local cached = { top = {}, rest = {}, blocked = {} }
local lastOpportunityCount = 0

AR.Engine.providers = providers

local function dismissedTable()
    AllRounderCharDB = type(AllRounderCharDB) == "table" and AllRounderCharDB or {}
    AllRounderCharDB.dismissed = type(AllRounderCharDB.dismissed) == "table" and AllRounderCharDB.dismissed or {}
    return AllRounderCharDB.dismissed
end

-- Solo avisa de que hay que volver a consultar: la consulta no avisa, para no encadenar repintados.
local function notify()
    for _, listener in ipairs(listeners) do
        listener()
    end
end

local function copyOpportunity(op)
    local copy = {}
    for key, value in pairs(op) do
        copy[key] = value
    end
    return copy
end

local function markStale()
    stale = true
    notify()
end

function AR.Engine:Register(name, fn, category)
    if type(name) ~= "string" or type(fn) ~= "function" then
        return false
    end
    providers[#providers + 1] = { name = name, fn = fn, category = category }
    markStale()
    return true
end

function AR.Engine:Score(op, state)
    if type(op) ~= "table" then
        return 0
    end
    state = type(state) == "table" and state or {}
    local value = W.VALUE[op.kind] or W.VALUE.default or 0
    local window = 1
    local level = type(op.level) == "table" and op.level or nil
    local playerLevel = state.char and tonumber(state.char.level)
    if level and playerLevel then
        local minimum = tonumber(level.min)
        local maximum = tonumber(level.max or level.rec or level.min)
        if minimum and playerLevel < minimum then
            op.status = "blocked"
            op.score = 0
            return 0
        end
        if maximum and playerLevel > maximum then
            window = math.max(0, 1 - (playerLevel - maximum) / W.WINDOW_DECAY)
        end
    end
    local urgency = 1
    if op.location and state.loc and op.location.mapID ~= nil and op.location.mapID == state.loc.mapID then
        urgency = urgency + W.URGENCY_MAP
    end
    if op.urgent then
        urgency = urgency + W.URGENCY_EXPIRING
    end
    urgency = math.min(urgency, 1 + W.URGENCY_MAX)
    local confidence = W.CONF[op.conf] or 0
    local category = op.category
    local goal = W.GOAL[category] or W.GOAL.default or 1
    local score = value * window * urgency * confidence * goal
    op.score = score
    return score
end

function AR.Engine:Evaluate(state)
    state = type(state) == "table" and state or AR.State or {}
    local found, blocked, seen = {}, {}, {}
    local data = type(AR.Data) == "table" and AR.Data or {}
    for _, provider in ipairs(providers) do
        local ok, opportunities = pcall(provider.fn, state, data)
        if not ok then
            if AR.Log then
                AR.Log:Error("Engine:" .. provider.name, opportunities)
            end
        elseif type(opportunities) == "table" then
            for _, op in ipairs(opportunities) do
                if type(op) == "table" and type(op.id) == "string" and not seen[op.id] then
                    seen[op.id] = true
                    if not dismissedTable()[op.id] and op.status ~= "done" then
                        op = copyOpportunity(op)
                        if op.category == nil then
                            op.category = provider.category
                        end
                        self:Score(op, state)
                        if op.status == "blocked" then
                            blocked[#blocked + 1] = op
                        elseif op.score > 0 and (op.status == nil or op.status == "available" or op.status == "inprogress") then
                            found[#found + 1] = op
                        end
                    end
                end
            end
        end
    end
    lastOpportunityCount = #found + #blocked
    local function order(a, b)
        if a.score ~= b.score then
            return a.score > b.score
        end
        return a.id < b.id
    end
    table.sort(found, order)
    table.sort(blocked, order)
    local top, rest = {}, {}
    for index, op in ipairs(found) do
        if index <= W.N then
            top[#top + 1] = op
        else
            rest[#rest + 1] = op
        end
    end
    return { top = top, rest = rest, blocked = blocked }
end

function AR.Engine:Results()
    if stale then
        cached = self:Evaluate(AR.State)
        stale = false
    end
    return cached
end

function AR.Engine:OnChange(fn)
    if type(fn) == "function" then
        listeners[#listeners + 1] = fn
    end
end

function AR.Engine:Dismiss(id)
    if type(id) ~= "string" or id == "" then
        return false
    end
    dismissedTable()[id] = true
    markStale()
    return true
end

function AR.Engine:Restore(id)
    if type(id) ~= "string" or id == "" then
        return false
    end
    dismissedTable()[id] = nil
    markStale()
    return true
end

function AR.Engine:RestoreAll()
    AllRounderCharDB = type(AllRounderCharDB) == "table" and AllRounderCharDB or {}
    AllRounderCharDB.dismissed = {}
    markStale()
end

function AR.Engine:FormatTitle(op)
    if type(op) ~= "table" then
        return ""
    end
    if type(op.titleText) == "string" then
        return op.titleText
    end
    return tostring(AR.L[op.title or ""])
end

function AR.Engine:FormatReasons(op)
    local result = {}
    for _, reason in ipairs(type(op) == "table" and op.reasons or {}) do
        if type(reason) == "table" then
            local text = tostring(AR.L[reason[1] or ""])
            if #reason > 1 then
                local args = {}
                for index = 2, #reason do
                    args[#args + 1] = reason[index]
                end
                local ok, formatted = pcall(string.format, text, unpack(args))
                if ok then
                    text = formatted
                end
            end
            result[#result + 1] = text
        end
    end
    return result
end

function AR.Engine:Diagnostics()
    return { providers = #providers, opportunities = lastOpportunityCount }
end

AR.StateManager:OnChange(markStale)
