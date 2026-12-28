local ADDON, AR = ...

local Tooltip = {}
AR.Tooltip = Tooltip

local function contains(list, value)
    for _, item in ipairs(list or {}) do
        if item == value then return true end
    end
    return false
end

local function missing(objective)
    return math.max(0, (objective.need or 1) - (objective.have or 0))
end

local function itemName(objective)
    return objective.itemName or objective.text or "?"
end

function Tooltip.Lines(npcID, state, data)
    local lines, seen = {}, {}
    local function add(text)
        if not seen[text] then
            seen[text] = true
            lines[#lines + 1] = { text = text, color = { 1, 0.82, 0 } }
        end
    end
    local objectives = state and state.quests and state.quests.objectives or {}

    -- 1) objetivo de matar.
    for _, objective in ipairs(objectives) do
        local known = data and data.objectives and data.objectives[objective.questID] or {}
        if objective.type == "monster" and known.k and known.k[objective.index] == npcID then
            add(string.format(AR.L.TOOLTIP_QUEST_TARGET, objective.questTitle or tostring(objective.questID),
                objective.have or 0, objective.need or 1))
        end
    end

    -- 2) lo que suelta y te hace falta para una misión.
    for _, row in ipairs(AR.Engine.Needs.ForNpc(npcID, state, data)) do
        local name = row.name or ("item:" .. row.itemID)
        if row.pct then add(string.format(AR.L.TOOLTIP_DROP_PCT, name, string.format(AR.L.PERCENT, row.pct), row.have, row.need))
        else add(string.format(AR.L.TOOLTIP_DROP, name, row.have, row.need)) end
    end

    -- 3) vendedor de un objeto de misión.
    for _, objective in ipairs(objectives) do
        if objective.type == "item" then
            local known = data and data.objectives and data.objectives[objective.questID] or {}
            local item = known.i and known.i[objective.index] or {}
            if contains(item.vendor, npcID) then
                add(string.format(AR.L.TOOLTIP_VENDOR, itemName(objective), missing(objective)))
            end
        end
    end

    -- 4) instructor.
    local class = state and state.char and state.char.class
    if class and contains(data and data.trainers and data.trainers[class], npcID) then
        local trainable = AR.Engine.Providers.TrainableSpells(data, state)
        if #trainable > 0 then add(string.format(AR.L.TOOLTIP_TRAINER, #trainable)) end
    end
    return lines
end

local logged = false
local registered = false
local function report(err)
    if logged then return end
    logged = true
    if AR.Log then AR.Log:Error("Tooltip", err) end
end

local function secret(value)
    local fn = rawget(_G, "issecretvalue")
    if type(fn) ~= "function" then return false end
    local ok, result = pcall(fn, value)
    return ok and result == true
end

local function npcID(guid)
    if secret(guid) or type(guid) ~= "string" then return nil end
    local kind, id = guid:match("^([^-]+)%-[^-]+%-[^-]+%-[^-]+%-[^-]+%-(%d+)%-")
    if kind ~= "Creature" and kind ~= "Vehicle" then return nil end
    return tonumber(id)
end

local function hidden()
    if AR.Settings:Get("screen.tooltip") == false then return true end
    return AR.Screen.InCombat() and AR.Settings:Get("screen.tooltipCombat") == false
end

-- Regla común de los dos tooltips: una línea y «+N» si hay más; Mayús para verlas todas.
local function paint(tooltip, lines)
    if #lines == 0 then return end
    local shift = type(IsShiftKeyDown) == "function" and IsShiftKeyDown() == true
    local shown = shift and #lines or math.min(1, #lines)
    for index = 1, shown do
        local line = lines[index]
        local text = line.text
        if index == 1 then text = AR.L.TOOLTIP_PREFIX .. text end
        tooltip:AddLine(text, unpack(line.color))
    end
    if not shift and #lines > 1 then
        tooltip:AddLine(string.format(AR.L.TOOLTIP_MORE, #lines - 1), 0.6, 0.6, 0.6)
    end
end

-- El cliente repinta el tooltip varias veces por segundo: las líneas se guardan hasta que cambia el
-- estado o un ajuste, con un tope de 30 s por si un cambio no avisa.
local CACHE_SECONDS = 30
local itemCache, unitCache = {}, {}

function Tooltip.Invalidate()
    itemCache, unitCache = {}, {}
end

local function now()
    return type(GetTime) == "function" and GetTime() or 0
end

local function cached(cache, key, build)
    local time = now()
    local hit = cache[key]
    if hit and time - hit.time <= CACHE_SECONDS then return hit.lines end
    local lines = build()
    cache[key] = { time = time, lines = lines }
    return lines
end

local function addLines(tooltip, data)
    if hidden() then return end
    local id = npcID(data and data.guid)
    if not id then return end
    paint(tooltip, cached(unitCache, id, function() return Tooltip.Lines(id, AR.State, AR.Data) end))
end

local function itemLines(itemID)
    return cached(itemCache, itemID, function()
        return AR.Engine.Needs.ForItem(itemID, AR.State, AR.Data)
    end)
end

local function addItemLines(tooltip, data)
    if AR.Settings:Get("tooltip.items") == false then return end
    if hidden() then return end
    local id = data and data.id
    if secret(id) or type(id) ~= "number" then return end
    paint(tooltip, itemLines(id))
end

local function hook(processor, dataType, handler)
    local ok, err = pcall(processor.AddTooltipPostCall, dataType, function(tooltip, data)
        local success, failure = pcall(handler, tooltip, data)
        if not success then report(failure) end
    end)
    if not ok then report(err) end
    return ok
end

local function register()
    if registered then return end
    -- Dentro de Uniframe se usa su repartidor común de tooltips: un solo gancho para todos.
    local central = rawget(_G, "Uniframe") and _G.Uniframe.Tooltip
    if type(central) == "table" and type(central.Register) == "function" then
        central:Register("allrounder:unit", { kind = "unit", priority = 50, handler = function(tooltip, context)
            addLines(tooltip, context and context.data)
        end })
        central:Register("allrounder:item", { kind = "item", priority = 50, handler = function(tooltip, context)
            addItemLines(tooltip, context and context.data)
        end })
        registered = true
        return
    end
    local processor, enum = rawget(_G, "TooltipDataProcessor"), rawget(_G, "Enum")
    if type(processor) ~= "table" or type(processor.AddTooltipPostCall) ~= "function"
        or type(enum) ~= "table" or type(enum.TooltipDataType) ~= "table" or enum.TooltipDataType.Unit == nil then return end
    local types = enum.TooltipDataType
    local ok = hook(processor, types.Unit, addLines)
    if types.Item ~= nil then hook(processor, types.Item, addItemLines) end
    if ok then registered = true end
end

AR.Settings:Define({ key = "screen.tooltip", type = "toggle", default = true, section = "tooltip", label = "SCREEN_TOOLTIP", order = 1 })
AR.Settings:Define({ key = "screen.tooltipCombat", type = "toggle", default = true, section = "tooltip", label = "SCREEN_TOOLTIP_COMBAT", order = 2 })
AR.Settings:Define({ key = "tooltip.items", type = "toggle", default = true, section = "tooltip", label = "TOOLTIP_ITEMS", order = 4 })
AR.Modules:Register("tooltip", { setting = "screen.tooltip", OnEnable = register })
AR.StateManager:OnChange(Tooltip.Invalidate)
AR.Settings:OnChange(Tooltip.Invalidate)
