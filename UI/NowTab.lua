local ADDON, AR = ...

local NowTab = { native = true }
local DEFAULT_ICON = "Interface\\Icons\\INV_Misc_Map_01"

local function inCombat()
    if AR.State and AR.State.inCombat then return true end
    if AR.Compat:has("InCombatLockdown") then
        local ok, value = AR.Compat:call(InCombatLockdown)
        return ok and value == true
    end
    return false
end

local function reasons(op)
    local ok, values = pcall(AR.Engine.FormatReasons, AR.Engine, op)
    if ok and type(values) == "table" then return values end
    return {}
end

local MAX_CARDS = 4
local PIN_FOR_KIND = { turnin = "turnin", classquest = "giver", rewardquest = "giver", trainer = "trainer",
    bagvendor = "vendor", dungeon = "entrance" }

local function placeName(id, negative)
    local entry = negative and AR.Data.spots and AR.Data.spots[-id]
        or (not negative and (AR.Data.npcs and AR.Data.npcs[id] or AR.Data.spots and AR.Data.spots[id]))
    return entry and AR.Data:Name(entry) or nil
end

local function zoneName(mapID)
    local zone = mapID and AR.Data.zones and AR.Data.zones[mapID]
    return zone and AR.Data:Name(zone) or nil
end

-- Puntos de la zona del destino: cada fuente con su marcador y el destino con el de su tipo.
local function pinsFor(op, mapID)
    local pins, vendors = {}, {}
    for _, source in ipairs(op.sources or {}) do
        if source.kind == "vendor" then vendors[source.id] = true end
    end
    for _, point in ipairs(op.points or {}) do
        if point.mapID == mapID then
            local kind = point.negative and "object" or (vendors[point.npc] and "vendor") or "kill"
            pins[#pins + 1] = { x = point.x, y = point.y, kind = kind }
        end
    end
    local destination = op.location
    if destination and destination.x and destination.y and PIN_FOR_KIND[op.kind] then
        pins[#pins + 1] = { x = destination.x, y = destination.y, kind = PIN_FOR_KIND[op.kind] }
    end
    return pins
end

-- Criatura que se enseña en 3D: la fuente que más suelta o, si no hay, el PNJ al que hay que ir.
-- El segundo valor aleja la cámara: lo que se mata suele ser un animal, más largo que alto.
local HUNT_CAMERA = 1.7
local function modelNpc(op)
    local best, bestPct
    for _, source in ipairs(op.sources or {}) do
        if source.kind == "kill" and (not bestPct or (source.pct or 0) > bestPct) then best, bestPct = source.id, source.pct or 0 end
    end
    if best then return best, HUNT_CAMERA end
    local destination = op.location
    return destination and not destination.negative and destination.npc or nil
end

local function nearestOf(op, id, negative)
    local fallback
    for _, point in ipairs(op.points or {}) do
        if point.npc == id and (point.negative == true) == (negative == true) then
            if op.location and point.mapID == op.location.mapID then return point end
            fallback = fallback or point
        end
    end
    return fallback
end

local function sourceCards(op, title)
    local cards = {}
    local sorted = {}
    for _, source in ipairs(op.sources or {}) do sorted[#sorted + 1] = source end
    table.sort(sorted, function(a, b) return (a.pct or -1) > (b.pct or -1) end)
    for index = 1, math.min(MAX_CARDS, #sorted) do
        local source = sorted[index]
        local negative = source.kind == "object"
        local point = nearestOf(op, source.id, negative)
        local zone = point and zoneName(point.mapID) or ""
        local card = {
            -- Sin nombre en los datos, el del propio objetivo («Acechador de la selva: 0/10»).
            text = placeName(source.id, negative) or (title or ""):gsub(":%s*%d+/%d+$", ""),
            sub = string.format(AR.L["NOW_SRC_" .. string.upper(source.kind)] or "%s", zone),
            icon = source.kind == "kill" and "Interface\\Icons\\Ability_DualWield" or source.kind == "vendor"
                and "Interface\\Icons\\INV_Misc_Bag_10" or "Interface\\Icons\\INV_Misc_Gear_01",
            tooltip = point and AR.L.NOW_CARD_CLICK or nil,
        }
        if source.pct then
            local pct = tonumber(source.pct) or 0
            card.meta = string.format("%s %%", source.pct)
            card.bar = { value = pct, max = 100, color = pct >= 50 and { 0.1, 0.7, 0.1 } or pct >= 15 and { 0.9, 0.7, 0 } or { 0.8, 0.25, 0.1 } }
        end
        if point then
            card.onClick = function()
                if not inCombat() then AR.Waypoint:Mark({ mapID = point.mapID, x = point.x, y = point.y, title = title }, { openMap = true }) end
            end
        end
        cards[#cards + 1] = card
    end
    return cards
end

local function questBlock(op)
    local questID = tonumber(op.questID)
    local quest = questID and AR.Data.quests and AR.Data.quests[questID]
    if not quest then return nil end
    local items = {}
    for _, id in ipairs(quest.rewards or {}) do items[#items + 1] = { item = id } end
    for _, id in ipairs(quest.choice or {}) do items[#items + 1] = { item = id } end
    local parts = {}
    if quest.lvl then parts[#parts + 1] = string.format(AR.L.NOW_QUEST_LEVEL, quest.lvl) end
    if quest.xp then parts[#parts + 1] = string.format(AR.L.NOW_QUEST_XP, quest.xp) end
    local r, g, b = AR.UI.Native.DifficultyColor(quest.lvl)
    return {
        label = AR.L.NOW_QUEST,
        cards = { { icon = op.kind == "turnin" and "Interface\\GossipFrame\\ActiveQuestIcon" or "Interface\\GossipFrame\\AvailableQuestIcon",
            text = AR.Data:Name(quest) or tostring(questID), sub = table.concat(parts, " · "), color = { r, g, b } } },
        icons = items,
    }
end

-- Solo los objetivos llevan cuánto tienes; en los hitos `need` es el nivel que piden.
local function progress(op)
    local have, need = tonumber(op.have), tonumber(op.need)
    if have and need and need > 1 then return have, need end
end

local function detailFor(op, title, why, blocked)
    local detail = { title = title, subtitle = why[1] or "", icon = op.itemID and AR.UI.Native.ItemIcon(op.itemID) or op.icon or DEFAULT_ICON, blocks = {} }
    local blocks = detail.blocks
    local destination = op.location
    local mapID = type(destination) == "table" and destination.mapID or nil
    -- Qué aprender y qué no, o qué llevar al campamento: es lo que se viene a mirar, así que va lo primero.
    local extra = op.spells and AR.UI.TrainLines or (op.id == "bonus:camp" and AR.UI.CampLines) or nil
    if extra then
        local ok, lines = pcall(extra, op.spells)
        if ok and type(lines) == "table" and #lines > 0 then blocks[1] = { ready = lines } end
    end
    local npc, far = modelNpc(op)
    if npc or mapID then
        blocks[#blocks + 1] = { label = mapID and (zoneName(mapID) or AR.L.NOW_PLACE) or nil, scene = {
            npc = npc, far = far, label = npc and placeName(npc, false) or nil,
            icon = not npc and detail.icon or nil,
            map = not blocked and mapID or nil, pins = mapID and pinsFor(op, mapID) or nil } }
    end
    local have, need = progress(op)
    if have then
        local first = blocks[1] or {}
        if not blocks[1] then blocks[1] = first end
        first.bars = { { label = AR.L.NOW_PROGRESS, value = have, max = need, text = string.format("%d / %d", have, need) } }
    end
    local cards = sourceCards(op, title)
    if #cards > 0 then blocks[#blocks + 1] = { label = AR.L.NOW_SOURCES, cards = cards } end
    local quest = questBlock(op)
    if quest then blocks[#blocks + 1] = quest end
    -- Las razones de un objetivo ya están en las tarjetas; el resto las explica en una línea cada una.
    if op.kind ~= "objective" and #why > 1 then
        blocks[#blocks + 1] = { label = AR.L.NOW_WHY, text = table.concat(why, "\n", 2) }
    elseif op.kind ~= "objective" and #why == 1 and not quest then
        blocks[#blocks + 1] = { label = AR.L.NOW_WHY, text = why[1] }
    end
    return detail
end

local function mark(destination, title)
    if inCombat() then return end
    AR.Waypoint:Mark({ mapID = destination.mapID, x = destination.x, y = destination.y,
        points = destination.points, title = title }, { openMap = true })
end

local function reachable(op)
    local destination = op.location
    return type(destination) == "table" and destination.mapID ~= nil
        and (destination.points ~= nil or (destination.x ~= nil and destination.y ~= nil))
end

local function levelText(op)
    local minimum = type(op.level) == "table" and tonumber(op.level.min)
    return minimum and string.format(AR.L.NOW_LEVEL, minimum) or nil
end

-- Una fila por tema: lo del mismo tipo va junto, y la ficha lo enseña todo.
local TOPIC_OF = {
    turnin = "turnin", trainer = "trainer", librarian = "library", library = "library", classquest = "classquest",
    bagquest = "bags", bagvendor = "bags", weaponquest = "weapon", rewardquest = "reward", dungeon = "dungeon",
}
-- Dónde se ve el tema entero, si tiene sitio propio.
local TOPIC_VIEW = {
    trainer = { "class", "spells", "NOW_SEE_SPELLS" }, classquest = { "class", "class", "NOW_SEE_CLASS" },
    dungeon = { "dungeons", "dungeons", "NOW_SEE_DUNGEONS" }, library = { "collect", "library", "NOW_SEE_BOOKS" },
}
local MAX_NOW, MAX_LATER, MAX_LISTED = 5, 8, 8

local function topicOf(op)
    if op.kind == "objective" then
        local mapID = AR.State.loc and AR.State.loc.mapID
        return mapID and op.location and op.location.mapID == mapID and "here" or "quests"
    end
    return TOPIC_OF[op.kind] or op.id
end

-- Junta las propuestas por tema sin cambiar su orden: la primera de cada uno es la que manda.
local function topicsOf(list)
    local topics, byKey = {}, {}
    for _, op in ipairs(list) do
        local key = topicOf(op)
        local topic = byKey[key]
        if not topic then
            topic = { key = key, ops = {} }
            byKey[key] = topic
            topics[#topics + 1] = topic
        end
        topic.ops[#topic.ops + 1] = op
    end
    return topics
end

local function topicTitle(topic)
    local lead, count = topic.ops[1], #topic.ops
    if count == 1 then return AR.Engine:FormatTitle(lead) end
    if topic.key == "here" then
        return string.format(AR.L.NOW_TOPIC_HERE, zoneName(AR.State.loc and AR.State.loc.mapID) or "?")
    end
    return AR.L["NOW_TOPIC_" .. string.upper(topic.key)]
end

-- Todas las propuestas del tema, cada una con su sitio: un clic la marca en el mapa.
local function topicCards(topic, blocked)
    local cards = {}
    for index = 1, math.min(MAX_LISTED, #topic.ops) do
        local op = topic.ops[index]
        local title, why = AR.Engine:FormatTitle(op), reasons(op)
        local zone = type(op.location) == "table" and zoneName(op.location.mapID) or nil
        local parts = { why[1] }
        if zone then parts[#parts + 1] = zone end
        local card = { text = title, sub = table.concat(parts, " · "), dim = blocked, meta = blocked and levelText(op) or nil,
            icon = op.itemID and AR.UI.Native.ItemIcon(op.itemID) or op.icon or DEFAULT_ICON }
        local have, need = progress(op)
        if have then card.bar = { value = have, max = need, text = string.format("%d / %d", have, need) } end
        if not blocked and reachable(op) then
            card.tooltip = AR.L.NOW_CARD_CLICK
            card.onClick = function() mark(op.location, title) end
        end
        cards[#cards + 1] = card
    end
    return cards
end

local function topicPins(topic, mapID)
    local pins = {}
    for _, op in ipairs(topic.ops) do
        if type(op.location) == "table" and op.location.mapID == mapID then
            for _, pin in ipairs(pinsFor(op, mapID)) do pins[#pins + 1] = pin end
        end
    end
    return pins
end

local function topicDetail(topic, title, blocked)
    local lead = topic.ops[1]
    local why = reasons(lead)
    if #topic.ops == 1 then return detailFor(lead, title, why, blocked) end
    local blocks = {}
    local mapID = not blocked and type(lead.location) == "table" and lead.location.mapID or nil
    if mapID then
        local npc, far = modelNpc(lead)
        blocks[1] = { label = zoneName(mapID) or AR.L.NOW_PLACE, scene = { npc = npc, far = far, label = npc and placeName(npc, false) or nil,
            icon = not npc and (lead.icon or DEFAULT_ICON) or nil, map = mapID, pins = topicPins(topic, mapID) } }
    end
    blocks[#blocks + 1] = { label = AR.L.NOW_LIST, cards = topicCards(topic, blocked) }
    return { title = title, subtitle = AR.Engine:FormatTitle(lead), icon = lead.icon or DEFAULT_ICON, blocks = blocks }
end

local function rowFor(topic, blocked)
    local lead = topic.ops[1]
    local title = topicTitle(topic)
    local detail = topicDetail(topic, title, blocked)
    local row = { key = (blocked and "later:" or "now:") .. topic.key, title = title, subtitle = detail.subtitle, dim = blocked,
        icon = lead.icon or DEFAULT_ICON, detail = detail }
    local have, need = progress(lead)
    if blocked then row.meta = levelText(lead)
    elseif #topic.ops > 1 then row.meta = tostring(#topic.ops)
    elseif have then row.meta = string.format("%d/%d", have, need) end
    local buttons = {}
    if not blocked and reachable(lead) then
        local leadTitle = AR.Engine:FormatTitle(lead)
        buttons[1] = { text = AR.L.NOW_ROUTE, primary = true, onClick = function() mark(lead.location, leadTitle) end }
        local ok, advice = pcall(AR.Travel.Advice, AR.Travel, { mapID = lead.location.mapID, x = lead.location.x,
            y = lead.location.y, points = lead.location.points, title = leadTitle })
        if ok and type(advice) == "table" then
            local textOk, text = pcall(AR.Travel.Text, AR.Travel, advice)
            if textOk and type(text) == "string" and text ~= "" then
                detail.blocks[#detail.blocks + 1] = { label = AR.L.NOW_TRAVEL, text = text }
            end
        end
    end
    local view = TOPIC_VIEW[topic.key]
    if view then
        buttons[#buttons + 1] = { text = AR.L[view[3]], onClick = function() AR.UI.Main:SetView(view[1], view[2]) end }
    end
    buttons[#buttons + 1] = { text = AR.L.NOW_DISMISS, onClick = function()
        if inCombat() then return end
        for _, op in ipairs(topic.ops) do AR.Engine:Dismiss(op.id) end
    end }
    detail.buttons = buttons
    return row
end

function NowTab:Build(parent)
    self.list = AR.UI.NativeList.New(parent, { card = "now" })
    self:Refresh()
end

local function minimumLevel(op) return tonumber(op.level and op.level.min) or 0 end

local function openList()
    local result, open = AR.Engine:Results(), {}
    for _, list in ipairs({ result.top or {}, result.rest or {} }) do
        for _, op in ipairs(list) do open[#open + 1] = op end
    end
    return open
end

function NowTab:Refresh()
    if inCombat() or not self.list then return end
    local result = AR.Engine:Results()
    local open, blocked = openList(), {}
    for _, op in ipairs(result.blocked or {}) do blocked[#blocked + 1] = op end
    table.sort(blocked, function(a, b)
        local al, bl = minimumLevel(a), minimumLevel(b)
        if al ~= bl then return al < bl end
        return a.id < b.id
    end)
    local now = { key = "now:now", title = AR.L.NOW_SECTION_NOW, rows = {} }
    local also = { key = "now:also", title = AR.L.NOW_SECTION_ALSO, rows = {} }
    local later = { key = "now:later", title = AR.L.NOW_SECTION_LATER, rows = {}, collapsed = true }
    for index, topic in ipairs(topicsOf(open)) do
        local section = index <= MAX_NOW and now or also
        section.rows[#section.rows + 1] = rowFor(topic, false)
    end
    for index, topic in ipairs(topicsOf(blocked)) do
        if index <= MAX_LATER then later.rows[index] = rowFor(topic, true) end
    end
    self.list:SetModel({
        sections = { now, also, later },
        empty = { title = AR.L.EMPTY_NOW_TITLE, body = AR.L.NOW_EMPTY_BODY, hint = AR.L.NOW_EMPTY_HINT },
    })
end

-- Lo primero que hay que hacer, para el recuadro del botón del minimapa.
function NowTab:Titles(limit)
    local titles = {}
    for index, topic in ipairs(topicsOf(openList())) do
        if index <= limit then titles[index] = topicTitle(topic) end
    end
    return titles
end

AR.UI.NowTab = NowTab
AR.UI.Main:RegisterTab("now", NowTab)
AR.Engine:OnChange(function()
    if AR.UI.Main:IsShown() and AR.UI.Main.selected == "now" and not inCombat() then
        AR.UI.Main:Refresh()
    end
end)
