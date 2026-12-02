local ADDON, AR = ...

-- Lo que te hace falta del juego, en orden: misiones, objetivos de farmeo y materiales de profesión.
-- Puro: todo lo del cliente y del estado entra por `deps`.
local Needs = {}
AR.Engine.Needs = Needs

local function contains(list, value)
    for _, entry in ipairs(type(list) == "table" and list or {}) do
        if entry == value then return true end
    end
    return false
end

local function questItem(data, objective)
    local known = type(data) == "table" and data.objectives and data.objectives[objective.questID] or nil
    return known and known.i and known.i[objective.index] or nil
end

-- Filas sin repetir objeto: gana la primera categoría en la que aparece.
function Needs.List(state, data, deps)
    deps = type(deps) == "table" and deps or {}
    local rows, used = {}, {}
    local function add(row)
        local itemID = tonumber(row.itemID)
        if itemID and not used[itemID] then
            used[itemID] = true
            row.itemID = itemID
            rows[#rows + 1] = row
        end
    end

    local objectives = state and state.quests and state.quests.objectives or {}
    for _, objective in ipairs(objectives) do
        if objective.type == "item" then
            local have = tonumber(objective.have) or 0
            local need = tonumber(objective.need) or 1
            local entry = questItem(data, objective)
            local itemID = entry and tonumber(entry.id) or nil
            if itemID and have < need then
                add({
                    kind = "quest",
                    itemID = itemID,
                    name = objective.itemName,
                    have = have,
                    need = need,
                    missing = need - have,
                    label = objective.questTitle or tostring(objective.questID),
                })
            end
        end
    end

    for _, goal in ipairs(type(deps.goals) == "function" and deps.goals() or {}) do
        if not goal.done then
            local need = tonumber(goal.count) or 1
            local have = tonumber(goal.have) or 0
            add({
                kind = "goal",
                itemID = goal.item,
                name = goal.name,
                have = have,
                need = need,
                missing = need - have,
                label = nil,
            })
        end
    end

    for _, route in ipairs(type(deps.routes) == "function" and deps.routes() or {}) do
        for _, material in ipairs(type(route.materials) == "table" and route.materials or {}) do
            local missing = tonumber(material.missing) or 0
            if missing > 0 then
                add({
                    kind = "material",
                    itemID = material.itemID,
                    name = material.name,
                    have = tonumber(material.have) or 0,
                    need = tonumber(material.need) or 0,
                    missing = missing,
                    label = route.profession,
                })
            end
        end
    end

    return rows
end

-- De lo que te hace falta, lo que suelta ese PNJ, con la probabilidad mezclada.
function Needs.ForNpc(npcID, state, data, deps)
    npcID = tonumber(npcID)
    if not npcID then return {} end
    deps = type(deps) == "table" and deps or {}

    local sources = type(data) == "table" and data.itemSources or nil
    local entries = {}
    local objectives = state and state.quests and state.quests.objectives or {}
    for _, objective in ipairs(objectives) do
        local entry = objective.type == "item" and questItem(data, objective) or nil
        local itemID = entry and tonumber(entry.id) or nil
        if itemID and not entries[itemID] then entries[itemID] = entry end
    end

    local result = {}
    for _, row in ipairs(Needs.List(state, data, deps)) do
        local itemID = row.itemID
        local source = sources and sources[itemID] or nil
        local entry = entries[itemID]
        local k, n = 0, 0
        if type(deps.totals) == "function" then
            local totalK, totalN = deps.totals(npcID, itemID)
            k, n = tonumber(totalK) or 0, tonumber(totalN) or 0
        end
        local drops = (source and contains(source.drop, npcID)) or (entry and contains(entry.drop, npcID))
        if drops or n > 0 then
            local pct = source and source.pct and tonumber(source.pct[npcID]) or nil
            if pct == nil and entry and entry.pct then pct = tonumber(entry.pct[npcID]) end
            row.rate = AR.Engine.Blend.Rate(pct and pct / 100 or nil, k, n,
                source and contains(source.seen, npcID) == true)
            result[#result + 1] = row
        end
    end
    return result
end

local function professionRoute()
    if AR.Engine.ProfessionRoute then return AR.Engine.ProfessionRoute end
    return AR.ProfessionRoute
end

-- Dependencias reales del cliente y del estado.
function Needs.Deps()
    return {
        goals = function()
            return AR.Goals and AR.Goals:List() or {}
        end,
        routes = function()
            if AR.Settings:Get("tooltip.materials") == false then return {} end
            local query = professionRoute()
            local routes = {}
            for _, profession in ipairs(AR.State and AR.State.professions or {}) do
                local result = query and query.Query and query.Query(profession.skillLine) or nil
                if result then
                    routes[#routes + 1] = { profession = profession.name, materials = result.materials or {} }
                end
            end
            return routes
        end,
        totals = function(npc, item)
            return AR.Loot:Totals(npc, item)
        end,
    }
end
