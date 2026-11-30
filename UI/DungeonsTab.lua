local ADDON, AR = ...

local DungeonsTab = {}
local ICON = "Interface\\Icons\\INV_Misc_Key_03"
local MIN_QUALITY = 2
local LOOT_LIMIT = 3
local LATER_LIMIT = 4
local RAID_MARGIN = 5
local LEVEL_MARGIN = 2
local REFRESH_SECONDS = 0.5
-- Orden de las misiones en el detalle: en el registro, disponibles, bloqueadas y hechas al final.
local QUEST_RANK = { now = 1, available = 2, blocked = 3, done = 4 }
-- Solo las capitales de la otra facción hacen inaccesible una mazmorra; la zona deducida no sirve.
local CAPITALS = {
    Alliance = { [1453] = true, [1455] = true, [1457] = true },
    Horde = { [1454] = true, [1456] = true, [1458] = true },
}

local function inCombat()
    if AR.State and AR.State.inCombat then return true end
    if AR.Compat:has("InCombatLockdown") then
        local ok, value = AR.Compat:call(InCombatLockdown)
        return ok and value == true
    end
    return false
end

local function name(entry)
    return AR.Data:Name(entry)
end

local function contains(list, value)
    for _, item in ipairs(list or {}) do
        if item == value then return true end
    end
    return false
end

local function completed(questID)
    local fn = C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted or _G.IsQuestFlaggedCompleted
    if type(fn) ~= "function" then return false end
    local ok, value = AR.Compat:call(fn, questID)
    return ok and value == true
end

local function routeButton(location, text, title, primary)
    if type(location) ~= "table" or location.mapID == nil or location.x == nil or location.y == nil then return nil end
    return { text = text, primary = primary, onClick = function()
        if not inCombat() then
            AR.Waypoint:Mark({ mapID = location.mapID, x = location.x, y = location.y, title = title }, { openMap = true })
        end
    end }
end

local function entryLocation(dungeon)
    local entry = dungeon.entry
    if type(entry) ~= "table" then return nil end
    local mapID, x, y = tonumber(entry.m), tonumber(entry.x), tonumber(entry.y)
    if not mapID or not x or not y then return nil end
    return { mapID = mapID, x = x, y = y }
end

local function entryZone(dungeon)
    local entry = dungeon.entry
    local mapID = type(entry) == "table" and entry.m
    return mapID and AR.Data.zones and AR.Data.zones[mapID] or nil
end

-- Solo se descarta la mazmorra cuya entrada está en una capital de la otra facción.
local function factionAllowed(dungeon, faction)
    local entry = dungeon.entry
    local mapID = type(entry) == "table" and tonumber(entry.m)
    local other = faction == "Alliance" and "Horde" or (faction == "Horde" and "Alliance" or nil)
    if not mapID or not other then return true end
    return not CAPITALS[other][mapID]
end

local function levelsText(minimum, maximum)
    if minimum == maximum then return string.format(AR.L.DUNGEON_LEVEL_ONE, minimum) end
    return string.format(AR.L.DUNGEON_LEVELS, minimum, maximum)
end

local function levelBlockText(minimum, maximum, enter)
    if minimum == maximum then return string.format(AR.L.DUNGEON_LEVEL_TEXT_ONE, minimum, enter) end
    return string.format(AR.L.DUNGEON_LEVEL_TEXT, minimum, maximum, enter)
end

local function questsText(count)
    if count == 1 then return string.format(AR.L.DUNGEON_QUESTS_COUNT_ONE, count) end
    return string.format(AR.L.DUNGEON_QUESTS_COUNT, count)
end

-- Nivel para mostrar; algún registro de los datos (libros y similares) solo trae el nombre.
local function questLevel(quest)
    if type(quest) ~= "table" then return nil end
    return tonumber(quest.lvl) or tonumber(quest.req)
end

-- Nivel mínimo para aceptarla; en los datos, req manda sobre el nivel de la misión.
local function questRequired(quest)
    if type(quest) ~= "table" then return nil end
    return tonumber(quest.req) or tonumber(quest.lvl)
end

local function questName(questID)
    return name(AR.Data.quests and AR.Data.quests[questID])
end

-- Una previa sin nombre no debe salir como id en pantalla.
local function beforeText(questID)
    local previous = questName(questID)
    return previous and string.format(AR.L.DUNGEON_QUEST_BEFORE, previous) or AR.L.DUNGEON_QUEST_BEFORE_OTHER
end

local function questAllowed(quest, char)
    if type(quest) ~= "table" then return false end
    if quest.races and char.raceID and not contains(quest.races, char.raceID) then return false end
    if quest.classes and char.class and not contains(quest.classes, char.class) then return false end
    return true
end

-- Estado de una misión de mazmorra: hecha, en el registro, disponible o qué falta para poder hacerla.
local function questStatus(questID, quest, state)
    local char = state.char or {}
    local level = tonumber(char.level) or 0
    local inLog = state.quests and state.quests.inLog or {}
    if completed(questID) then return "done" end
    if inLog[questID] then return "now", AR.L.DUNGEON_QUEST_IN_LOG end
    local required = questRequired(quest) or 1
    if required > level then return "blocked", string.format(AR.L.DUNGEON_QUEST_REQ, required) end
    for _, other in ipairs(quest.excl or {}) do
        if completed(other) or inLog[other] then return "blocked" end
    end
    for _, other in ipairs(quest.prev or {}) do
        if not completed(other) then
            return "blocked", beforeText(other)
        end
    end
    if quest.prevAny and #quest.prevAny > 0 then
        local any = false
        for _, other in ipairs(quest.prevAny) do
            if completed(other) then any = true break end
        end
        if not any then
            return "blocked", beforeText(quest.prevAny[1])
        end
    end
    local location = AR.Engine.Providers.NpcLocation(AR.Data, quest.giver, state)
    local giverID = location and location.npc or (quest.giver and quest.giver[1])
    local giverName = giverID and name(AR.Data.npcs and AR.Data.npcs[giverID])
    return "available", giverName and string.format(AR.L.DUNGEON_QUEST_GIVER, giverName) or nil, location
end

local function questBlock(dungeon, state)
    local char = state.char or {}
    local items, count, firstAvailable = {}, 0, nil
    for index, questID in ipairs(dungeon.quests or {}) do
        local quest = AR.Data.quests and AR.Data.quests[questID]
        if questAllowed(quest, char) then
            local status, sub, location = questStatus(questID, quest, state)
            items[#items + 1] = { id = questID, quest = quest, status = status, sub = sub, location = location,
                index = index, level = questLevel(quest) }
        end
    end
    -- Variantes de bando con el mismo nombre: se queda la de mejor estado y cuenta una sola vez.
    local unique, byName = {}, {}
    for _, item in ipairs(items) do
        local visible = name(item.quest)
        if visible then
            local current = byName[visible]
            if not current then
                unique[#unique + 1] = item
                byName[visible] = item
            elseif QUEST_RANK[item.status] < QUEST_RANK[current.status] then
                for index, existing in ipairs(unique) do
                    if existing == current then unique[index] = item break end
                end
                byName[visible] = item
            end
        else
            unique[#unique + 1] = item
        end
    end
    items = unique
    table.sort(items, function(a, b)
        local rankA, rankB = QUEST_RANK[a.status], QUEST_RANK[b.status]
        if rankA ~= rankB then return rankA < rankB end
        return a.index < b.index
    end)
    local steps = {}
    for _, item in ipairs(items) do
        if item.status == "now" or item.status == "available" then count = count + 1 end
        -- La ruta va al primer dador del que se sepa dónde está.
        if item.status == "available" and not firstAvailable and item.location then firstAvailable = item end
        steps[#steps + 1] = {
            -- Los registros sin nivel (libros y similares) salen sin inventarlo.
            text = item.level and string.format(AR.L.DUNGEON_QUEST_STEP, name(item.quest), item.level) or name(item.quest),
            sub = item.sub,
            state = item.status == "done" and "done" or (item.status == "now" and "now" or "next"),
        }
    end
    return steps, count, firstAvailable
end

-- Nombre y calidad del objeto si ya se conocen y es verde o mejor; si no, se pide al cliente y se omite por ahora.
local function itemName(itemID)
    if not AR.Compat:has("C_Item.GetItemInfo") then return nil end
    local ok, value, _, quality = AR.Compat:call(C_Item.GetItemInfo, itemID)
    if not ok or type(value) ~= "string" then
        if AR.Compat:has("C_Item.RequestLoadItemDataByID") then
            AR.Compat:call(C_Item.RequestLoadItemDataByID, itemID)
        end
        return nil
    end
    quality = tonumber(quality)
    if not quality or quality < MIN_QUALITY then return nil end
    return value, quality
end

local function lootText(bossID, shared)
    local loot = AR.Data.bossLoot and AR.Data.bossLoot[bossID]
    if type(loot) ~= "table" or type(loot.items) ~= "table" then return nil end
    local entries = {}
    for index, itemID in ipairs(loot.items) do
        if not (shared and (shared[itemID] or 0) > 1) then
            local item, quality = itemName(itemID)
            if item then
                local pct = loot.pct and tonumber(loot.pct[itemID])
                local text = pct and item .. string.format(AR.L.DUNGEON_LOOT_PCT, tostring(pct)) or item
                entries[#entries + 1] = { text = text, quality = quality, pct = pct, index = index }
            end
        end
    end
    -- Primero la mejor calidad, después el porcentaje (y sin porcentaje al final) y luego su orden.
    table.sort(entries, function(a, b)
        if a.quality ~= b.quality then return a.quality > b.quality end
        if a.pct ~= b.pct then
            if a.pct == nil then return false end
            if b.pct == nil then return true end
            return a.pct > b.pct
        end
        return a.index < b.index
    end)
    local parts = {}
    for _, entry in ipairs(entries) do
        if #parts >= LOOT_LIMIT then break end
        parts[#parts + 1] = entry.text
    end
    if #parts == 0 then return nil end
    return string.format(AR.L.DUNGEON_BOSS_LOOT, table.concat(parts, ", "))
end

-- Objetos que sueltan varios jefes de la misma mazmorra son genéricos y no identifican a ninguno.
local function sharedLoot(dungeon)
    local counts = {}
    for _, bossID in ipairs(dungeon.bosses or {}) do
        local loot = AR.Data.bossLoot and AR.Data.bossLoot[bossID]
        local seen = {}
        for _, itemID in ipairs(type(loot) == "table" and type(loot.items) == "table" and loot.items or {}) do
            if not seen[itemID] then
                seen[itemID] = true
                counts[itemID] = (counts[itemID] or 0) + 1
            end
        end
    end
    return counts
end

local function bossSteps(dungeon)
    local shared = sharedLoot(dungeon)
    local steps = {}
    for _, bossID in ipairs(dungeon.bosses or {}) do
        local bossName = name(AR.Data.npcs and AR.Data.npcs[bossID])
        if bossName then
            steps[#steps + 1] = { text = bossName, sub = lootText(bossID, shared) }
        end
    end
    return steps
end

local function dungeonRow(entry, dim, state)
    local dungeon = entry.dungeon
    local title = entry.name
    local questSteps, questCount, firstAvailable = questBlock(dungeon, state)
    local parts = { levelsText(entry.min, entry.max) }
    local zoneName = name(entryZone(dungeon))
    if zoneName then parts[#parts + 1] = zoneName end
    if questCount > 0 then parts[#parts + 1] = questsText(questCount) end
    local subtitle = table.concat(parts, " · ")
    local enter = tonumber(dungeon.min) or entry.min
    local blocks = { { label = AR.L.DUNGEON_LEVEL_BLOCK, text = levelBlockText(entry.min, entry.max, enter) } }
    if #questSteps > 0 then blocks[#blocks + 1] = { label = AR.L.DUNGEON_QUESTS_BLOCK, steps = questSteps } end
    local bosses = bossSteps(dungeon)
    if #bosses > 0 then blocks[#blocks + 1] = { label = AR.L.DUNGEON_BOSSES_BLOCK, steps = bosses } end
    local buttons = {}
    local entrance = routeButton(entryLocation(dungeon), AR.L.DUNGEON_ENTRY, title, true)
    if entrance then buttons[#buttons + 1] = entrance end
    if firstAvailable then
        local questButton = routeButton(firstAvailable.location, AR.L.DUNGEON_QUEST,
            name(firstAvailable.quest) or title)
        if questButton then buttons[#buttons + 1] = questButton end
    end
    return {
        key = "dungeon:" .. tostring(entry.mapID), title = title, subtitle = subtitle, icon = ICON,
        dim = dim or nil, detail = { title = title, blocks = blocks, buttons = buttons },
    }
end

local function closestFirst(a, b)
    if a.min ~= b.min then return a.min < b.min end
    if a.name ~= b.name then return a.name < b.name end
    return a.mapID < b.mapID
end

-- Mazmorras de tu nivel, las siguientes más cercanas y las bandas que ya puedes visitar.
local function collect(level, faction)
    local now, later, raids = {}, {}, {}
    for mapID, dungeon in pairs(AR.Data.dungeons or {}) do
        local range = dungeon.range
        local minimum = type(range) == "table" and tonumber(range.min) or nil
        local maximum = type(range) == "table" and tonumber(range.max) or nil
        if minimum and maximum and factionAllowed(dungeon, faction) then
            local entry = { mapID = mapID, dungeon = dungeon, min = minimum, max = maximum,
                name = name(dungeon) or tostring(mapID) }
            if dungeon.kind == "raid" then
                if level >= minimum - RAID_MARGIN then raids[#raids + 1] = entry end
            elseif level >= minimum - LEVEL_MARGIN and level <= maximum then
                now[#now + 1] = entry
            elseif level < minimum - LEVEL_MARGIN then
                later[#later + 1] = entry
            end
        end
    end
    table.sort(now, closestFirst)
    table.sort(later, closestFirst)
    table.sort(raids, closestFirst)
    local nearest = {}
    for index, entry in ipairs(later) do
        if index > LATER_LIMIT then break end
        nearest[#nearest + 1] = entry
    end
    return now, nearest, raids
end

local function addSection(sections, title, entries, dim, state)
    if #entries == 0 then return end
    local rows = {}
    for _, entry in ipairs(entries) do
        rows[#rows + 1] = dungeonRow(entry, dim, state)
    end
    sections[#sections + 1] = { title = title, rows = rows }
end

function DungeonsTab:Build(parent)
    self.list = AR.UI.ListDetail.New(parent)
    self:Refresh()
end

function DungeonsTab:Refresh()
    if inCombat() or not self.list then return end
    local char = AR.State.char or {}
    local level = tonumber(char.level)
    local empty = { title = AR.L.EMPTY_DUNGEONS_TITLE, body = AR.L.EMPTY_DUNGEONS_BODY, hint = AR.L.DUNGEON_EMPTY_HINT }
    if not level or type(AR.Data.dungeons) ~= "table" then
        self.list:SetModel({ sections = {}, empty = empty })
        return
    end
    local now, later, raids = collect(level, char.faction)
    local sections = {}
    addSection(sections, AR.L.DUNGEON_SECTION_LEVEL, now, false, AR.State)
    addSection(sections, AR.L.DUNGEON_SECTION_LATER, later, true, AR.State)
    addSection(sections, AR.L.DUNGEON_SECTION_RAIDS, raids, false, AR.State)
    self.list:SetModel({ sections = sections, empty = empty })
end

AR.UI.Main:RegisterTab("dungeons", DungeonsTab)
AR.Engine:OnChange(function()
    if AR.UI.Main:IsShown() and AR.UI.Main.selected == "dungeons" and not inCombat() then AR.UI.Main:Refresh() end
end)

-- El botín se pide al cliente; al llegar sus datos hay que rehacer la pestaña, como mucho cada 0.5 s.
local refreshPending = false

local function refreshDungeons()
    refreshPending = false
    if inCombat() then return end
    if not (AR.UI.Main:IsShown() and AR.UI.Main.selected == "dungeons") then return end
    DungeonsTab:Refresh()
end

AR.Events:On("GET_ITEM_INFO_RECEIVED", function()
    if refreshPending or inCombat() then return end
    if not (AR.UI.Main:IsShown() and AR.UI.Main.selected == "dungeons") then return end
    refreshPending = true
    if AR.Compat:has("C_Timer.After") then
        C_Timer.After(REFRESH_SECONDS, refreshDungeons)
    else
        refreshDungeons()
    end
end)
