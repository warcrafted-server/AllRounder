local ADDON, AR = ...

-- Lo que te falta para tus misiones y quién lo suelta. Puro: el estado y los datos llegan como argumentos.
local Needs = {}
AR.Engine.Needs = Needs

local GOLD = { 1, 0.82, 0 }
local SIDES = { Alliance = "A", Horde = "H" }

local function contains(list, value)
    for _, entry in ipairs(type(list) == "table" and list or {}) do
        if entry == value then return true end
    end
    return false
end

-- Objetos de misión sin completar, sin repetir: { itemID, name, have, need, label, source }.
function Needs.List(state, data)
    local rows, used = {}, {}
    for _, objective in ipairs(state and state.quests and state.quests.objectives or {}) do
        local known = objective.type == "item" and data and data.objectives and data.objectives[objective.questID]
        local source = known and known.i and known.i[objective.index]
        local itemID = source and tonumber(source.id)
        local have, need = tonumber(objective.have) or 0, tonumber(objective.need) or 1
        if itemID and have < need and not used[itemID] then
            used[itemID] = true
            rows[#rows + 1] = { itemID = itemID, name = objective.itemName, have = have, need = need,
                label = objective.questTitle or tostring(objective.questID), source = source }
        end
    end
    return rows
end

-- De lo que te hace falta, lo que suelta ese PNJ, con su probabilidad si se conoce.
function Needs.ForNpc(npcID, state, data)
    local result = {}
    for _, row in ipairs(Needs.List(state, data)) do
        if contains(row.source.drop, npcID) then
            row.pct = row.source.pct and tonumber(row.source.pct[npcID])
            result[#result + 1] = row
        end
    end
    return result
end

-- El PNJ que más suelta un objeto de misión: id y porcentaje.
local function bestDrop(source)
    local best, bestPct
    for _, npcID in ipairs(source.drop or {}) do
        local pct = source.pct and tonumber(source.pct[npcID]) or 0
        if not best or pct > bestPct then best, bestPct = npcID, pct end
    end
    return best, bestPct
end

-- PNJ de entrega de un libro: el de tu facción y, si no hay, el primero.
local function turninNpc(data, book, faction)
    local first = book.quests and book.quests[1]
    local entry = data.quests and first and data.quests[first.quest]
    local side = SIDES[faction or ""]
    local fallback
    for _, npcID in ipairs(entry and entry.turnin or {}) do
        local npc = data.npcs and data.npcs[npcID]
        if npc then
            fallback = fallback or npc
            if side and npc.side == side then return npc end
        end
    end
    return fallback
end

-- Para qué te sirve un objeto: misión y quién lo suelta, o libro de la biblioteca y dónde se entrega.
function Needs.ForItem(itemID, state, data)
    local lines = {}
    if not itemID or type(data) ~= "table" then return lines end
    local function add(text) lines[#lines + 1] = { text = text, color = GOLD } end

    for _, row in ipairs(Needs.List(state, data)) do
        if row.itemID == itemID then
            add(string.format(AR.L.TOOLTIP_ITEM_QUEST, row.label, row.have, row.need))
            local npcID, pct = bestDrop(row.source)
            local name = npcID and data.npcs and data.npcs[npcID] and AR.Data:Name(data.npcs[npcID])
            if name and pct > 0 then add(string.format(AR.L.TOOLTIP_ITEM_SOURCE, name, string.format(AR.L.PERCENT, pct)))
            elseif name then add(string.format(AR.L.TOOLTIP_ITEM_SOURCE_PLAIN, name)) end
            break
        end
    end

    local book = data.books and data.books[itemID]
    if book then
        local library = state and state.library or {}
        add(string.format(AR.L.TOOLTIP_ITEM_BOOK, tonumber(library.ownedCount) or 0, tonumber(library.total) or 0))
        local npc = turninNpc(data, book, state and state.char and state.char.faction)
        local point = npc and npc.pos and npc.pos[1]
        local zone = point and data.zones and data.zones[point.m]
        local npcName, zoneName = npc and AR.Data:Name(npc), zone and AR.Data:Name(zone)
        if npcName and zoneName then add(string.format(AR.L.TOOLTIP_ITEM_TURNIN, npcName, zoneName)) end
    end
    return lines
end
