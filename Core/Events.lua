local ADDON, AR = ...
AR.Events = { handlers = {}, throttled = {} }
AR.Events.frame = CreateFrame("Frame")

-- Avisos entre partes del addon, que no son eventos del juego.
local listeners = {}
function AR.Listen(name, fn)
    listeners[name] = listeners[name] or {}
    table.insert(listeners[name], AR.Log:Wrap("Listen:" .. name, fn))
end
function AR.Fire(name, ...)
    for _, fn in ipairs(listeners[name] or {}) do fn(...) end
end

local function register(event)
    local ok, err = pcall(AR.Events.frame.RegisterEvent, AR.Events.frame, event)
    if not ok then
        AR.Log:Warn("Events", "No se pudo registrar", event, err)
    end
end
local function dispatch(event, ...)
    for _, entry in ipairs(AR.Events.handlers[event] or {}) do
        if entry.kind == "direct" then
            entry.wrapped(event, ...)
        end
    end
    for _, entry in ipairs(AR.Events.throttled[event] or {}) do
        entry.args = { event, ... }
        if not entry.pending then
            entry.pending = true
            local function flush()
                entry.pending = false
                local args = entry.args
                entry.args = nil
                if entry.active ~= false then
                    entry.wrapped(unpack(args))
                end
            end
            if AR.Compat:has("C_Timer.After") then
                C_Timer.After(entry.seconds, flush)
            else
                flush()
            end
        end
    end
end
AR.Events.frame:SetScript("OnEvent", function(_, event, ...)
    dispatch(event, ...)
end)
function AR.Events:On(event, fn)
    self.handlers[event] = self.handlers[event] or {}
    self.handlers[event][#self.handlers[event] + 1] = {
        original = fn,
        wrapped = AR.Log:Wrap("Events:" .. event, fn),
        kind = "direct",
    }
    register(event)
end
function AR.Events:OnThrottled(event, fn, seconds)
    self.throttled[event] = self.throttled[event] or {}
    self.throttled[event][#self.throttled[event] + 1] = {
        original = fn,
        wrapped = AR.Log:Wrap("Events:" .. event, fn),
        seconds = seconds or 0.5,
        active = true,
    }
    register(event)
end
function AR.Events:Off(event, fn)
    local collections = { self.handlers[event] or {}, self.throttled[event] or {} }
    for _, collection in ipairs(collections) do
        for index = #collection, 1, -1 do
            if collection[index].original == fn then
                collection[index].active = false
                table.remove(collection, index)
            end
        end
    end
    if #(self.handlers[event] or {}) == 0 and #(self.throttled[event] or {}) == 0 then
        self.handlers[event] = nil
        self.throttled[event] = nil
        if type(self.frame.UnregisterEvent) == "function" then
            pcall(self.frame.UnregisterEvent, self.frame, event)
        end
    end
end
