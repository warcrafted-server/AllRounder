local ADDON, AR = ...

-- Lo que te hace falta del juego, en orden: misiones, objetivos de farmeo y materiales de profesión.
-- Puro: todo lo del cliente y del estado entra por `deps`.
local Needs = {}
AR.Engine.Needs = Needs

local GOLD = { 1, 0.82, 0 }
local GREY = { 0.6, 0.6, 0.6 }
local SIDES = { Alliance = "A", Horde = "H" }

local function contains(list, value)
    for _, entry in ipairs(type(list) == "table" and list or {}) do
        if entry == value then return true end
    end
    return false
end

-- Porcentaje ya formateado: «25 %», y «~25 %» si lo observado no lo confirma.
function Needs.Percent(rate)
    if type(rate) ~= "table" or type(rate.p) ~= "number" then return nil end
    local value = math.floor(rate.p * 100 + 0.5)
    if rate.observed == false then
        return string.format(AR.L.WHERE_PCT_UNSEEN, value)
    end
    return string.format(AR.L.WHERE_PCT, value)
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

-- PNJ de entrega de un libro: el de tu facción y, si no hay, el primero.
local function turninNpc(data, book, faction)
    local quests = type(data) == "table" and data.quests or nil
    local first = book and book.quests and book.quests[1] or nil
    local entry = quests and first and quests[first.quest] or nil
    local ids = entry and entry.turnin or nil
    if type(ids) ~= "table" then return nil end
    local side = SIDES[faction or ""]
    local fallback
    for _, npcID in ipairs(ids) do
        local npc = data.npcs and data.npcs[npcID] or nil
        if npc then
            fallback = fallback or npc
            if side and npc.side == side then return npc end
        end
    end
    return fallback
end

-- Para qué te sirve un objeto: misión, objetivo, material, reactivo, libro y mejor fuente.
function Needs.ForItem(itemID, state, data, deps)
    itemID = tonumber(itemID)
    if not itemID then return {} end
    deps = type(deps) == "table" and deps or {}

    local lines = {}
    local function add(text, grey)
        lines[#lines + 1] = { text = text, color = grey and { GREY[1], GREY[2], GREY[3] } or { GOLD[1], GOLD[2], GOLD[3] } }
    end

    local row
    for _, candidate in ipairs(Needs.List(state, data, deps)) do
        if candidate.itemID == itemID then row = candidate break end
    end
    if row then
        if row.kind == "quest" then
            add(string.format(AR.L.TOOLTIP_ITEM_QUEST, row.label or "?", row.have, row.need))
        elseif row.kind == "goal" then
            add(string.format(AR.L.TOOLTIP_ITEM_GOAL, row.have, row.need))
        elseif row.kind == "material" then
            add(string.format(AR.L.TOOLTIP_ITEM_MATERIAL, row.label or "?", row.missing))
        end
    elseif type(deps.isReagent) == "function" and deps.isReagent(itemID) then
        add(AR.L.TOOLTIP_ITEM_REAGENT, true)
    end

    local book = type(data) == "table" and data.books and data.books[itemID] or nil
    if book then
        local library = state and state.library or {}
        add(string.format(AR.L.TOOLTIP_ITEM_BOOK, tonumber(library.ownedCount) or 0, tonumber(library.total) or 0))
        local npc = turninNpc(data, book, state and state.char and state.char.faction)
        local point = npc and npc.pos and npc.pos[1] or nil
        local zone = point and data.zones and data.zones[point.m] or nil
        local npcName = npc and AR.Data:Name(npc) or nil
        local zoneName = zone and AR.Data:Name(zone) or nil
        if npcName and zoneName then
            add(string.format(AR.L.TOOLTIP_ITEM_TURNIN, npcName, zoneName))
        end
    end

    if row and type(deps.bestKill) == "function" then
        local source = deps.bestKill(itemID)
        local name = type(source) == "table" and source.name or nil
        if name then
            local pct = Needs.Percent(source.rate)
            if pct then
                add(string.format(AR.L.TOOLTIP_ITEM_SOURCE, name, pct))
            else
                add(string.format(AR.L.TOOLTIP_ITEM_SOURCE_PLAIN, name))
            end
        end
    end

    return lines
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
        isReagent = function(itemID)
            return AR.Professions and AR.Professions:IsReagent(itemID) == true
        end,
        bestKill = function(itemID)
            local sources = AR.Engine.Sources.ForItem(AR.Data, AR.State, itemID)
            local source = sources and sources.groups and sources.groups.kill and sources.groups.kill[1] or nil
            if not source then return nil end
            local k, n = AR.Loot:Totals(source.id, itemID)
            return {
                name = source.name,
                rate = AR.Engine.Blend.Rate(source.pct and source.pct / 100 or nil, k, n, source.observed == true),
            }
        end,
    }
end
