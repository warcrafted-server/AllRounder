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

-- Porcentaje ya formateado: «25 %», y «~25 %» si lo observado no lo confirma.
local function percentage(rate)
    if type(rate) ~= "table" or type(rate.p) ~= "number" then return nil end
    local value = math.floor(rate.p * 100 + 0.5)
    if rate.observed == false then
        return string.format(AR.L.WHERE_PCT_UNSEEN, value)
    end
    return string.format(AR.L.WHERE_PCT, value)
end

function Tooltip.Lines(npcID, state, data, deps)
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

    -- 2, 3 y 4) lo que suelta y te hace falta: misión, objetivo de farmeo y material.
    local needs = AR.Engine.Needs
    if needs then
        for _, row in ipairs(needs.ForNpc(npcID, state, data, deps or needs.Deps())) do
            local pct = percentage(row.rate)
            local name = row.name or ("item:" .. tostring(row.itemID))
            if row.kind == "quest" then
                if pct then
                    add(string.format(AR.L.TOOLTIP_DROP_PCT, name, pct, row.have, row.need))
                else
                    add(string.format(AR.L.TOOLTIP_DROP, name, row.have, row.need))
                end
            elseif row.kind == "goal" then
                if pct then
                    add(string.format(AR.L.TOOLTIP_DROP_GOAL, name, pct, row.have, row.need))
                else
                    add(string.format(AR.L.TOOLTIP_DROP_GOAL_PLAIN, name, row.have, row.need))
                end
            elseif row.kind == "material" then
                if pct then
                    add(string.format(AR.L.TOOLTIP_DROP_MATERIAL, name, pct, row.label or "?", row.missing))
                else
                    add(string.format(AR.L.TOOLTIP_DROP_MATERIAL_PLAIN, name, row.label or "?", row.missing))
                end
            end
        end
    end

    -- 5) vendedor de un objeto de misión.
    for _, objective in ipairs(objectives) do
        if objective.type == "item" then
            local known = data and data.objectives and data.objectives[objective.questID] or {}
            local item = known.i and known.i[objective.index] or {}
            local vendor = contains(item.vendor, npcID)
            if not vendor then
                for _, offered in ipairs(data and data.vendors and data.vendors[npcID] and data.vendors[npcID].items or {}) do
                    if offered.i == item.id then vendor = true; break end
                end
            end
            if vendor then
                add(string.format(AR.L.TOOLTIP_VENDOR, itemName(objective), missing(objective)))
            end
        end
    end

    -- 6) instructor.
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

local function addLines(tooltip, data)
    if AR.Settings:Get("screen.tooltip") == false then return end
    if AR.Screen.InCombat() and AR.Settings:Get("screen.tooltipCombat") == false then return end
    local id = npcID(data and data.guid)
    if not id then return end
    local lines = Tooltip.Lines(id, AR.State, AR.Data)
    if #lines == 0 then return end
    local shift = type(IsShiftKeyDown) == "function" and IsShiftKeyDown() == true
    local shown = shift and #lines or math.min(3, #lines)
    for index = 1, shown do
        local line = lines[index]
        local text = line.text
        if index == 1 then text = AR.L.TOOLTIP_PREFIX .. text end
        tooltip:AddLine(text, unpack(line.color))
    end
    if not shift and #lines > 3 then
        tooltip:AddLine(string.format(AR.L.TOOLTIP_MORE, #lines - 3), 0.6, 0.6, 0.6)
    end
end

local function register()
    if registered then return end
    local processor, enum = rawget(_G, "TooltipDataProcessor"), rawget(_G, "Enum")
    if type(processor) ~= "table" or type(processor.AddTooltipPostCall) ~= "function"
        or type(enum) ~= "table" or type(enum.TooltipDataType) ~= "table" or enum.TooltipDataType.Unit == nil then return end
    local ok, err = pcall(processor.AddTooltipPostCall, enum.TooltipDataType.Unit, function(tooltip, data)
        local success, failure = pcall(addLines, tooltip, data)
        if not success then report(failure) end
    end)
    if ok then registered = true else report(err) end
end

AR.Settings:Define({ key = "screen.tooltip", type = "toggle", default = true, section = "tooltip", label = "SCREEN_TOOLTIP", order = 1 })
AR.Settings:Define({ key = "screen.tooltipCombat", type = "toggle", default = true, section = "tooltip", label = "SCREEN_TOOLTIP_COMBAT", order = 2 })
AR.Settings:Define({ key = "tooltip.materials", type = "toggle", default = true, section = "tooltip", label = "TOOLTIP_MATERIALS", order = 3 })
AR.Modules:Register("tooltip", { setting = "screen.tooltip", OnEnable = register })
