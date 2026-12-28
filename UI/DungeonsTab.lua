local ADDON, AR = ...

local N = AR.UI.Native
local DungeonsTab = { native = true }
local ICON = "Interface\\AddOns\\" .. ADDON .. "\\Media\\Tabs\\dungeons"
local SKULL = "Interface\\TargetingFrame\\UI-TargetingFrame-Skull"
local TRASH_ICON = "Interface\\Icons\\Ability_Warrior_Challange"
local ICONS = {
    summary = "Interface\\Icons\\INV_Misc_Map_01", quests = "Interface\\GossipFrame\\AvailableQuestIcon",
    loot = "Interface\\Icons\\INV_Misc_Bag_10", available = "Interface\\GossipFrame\\AvailableQuestIcon",
    now = "Interface\\GossipFrame\\ActiveQuestIcon", done = "Interface\\RaidFrame\\ReadyCheck-Ready",
    blocked = "Interface\\GossipFrame\\AvailableQuestIcon",
}
local MIN_QUALITY = 2
local GREY, GREEN, GOLD = { 0.5, 0.5, 0.5 }, { 0.1, 1, 0.1 }, { 1, 0.82, 0 }
local LATER_LIMIT = 4
local QUEST_ROWS = 8
local STATUS_KEYS = { now = "DUNGEON_STATUS_NOW", available = "DUNGEON_STATUS_AVAILABLE",
    blocked = "DUNGEON_STATUS_BLOCKED", done = "DUNGEON_STATUS_DONE" }
local STATUS_COLORS = { now = { 1, 0.82, 0 }, available = { 0.1, 1, 0.1 }, blocked = { 1, 0.5, 0.25 }, done = { 0.5, 0.5, 0.5 } }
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

local function levelsText(minimum, maximum, short)
    if minimum == maximum then return string.format(short and AR.L.NOW_LEVEL or AR.L.DUNGEON_LEVEL_ONE, minimum) end
    return string.format(short and AR.L.DUNGEON_LEVELS_SHORT or AR.L.DUNGEON_LEVELS, minimum, maximum)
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


-- Misiones de la mazmorra para tu bando, raza y clase, sin variantes repetidas, en orden de estado.
local function questItems(dungeon, state)
    local char = state.char or {}
    local items = {}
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
        local current = visible and byName[visible]
        if not visible or not current then
            unique[#unique + 1] = item
            if visible then byName[visible] = item end
        elseif QUEST_RANK[item.status] < QUEST_RANK[current.status] then
            for index, existing in ipairs(unique) do
                if existing == current then unique[index] = item break end
            end
            byName[visible] = item
        end
    end
    table.sort(unique, function(a, b)
        local rankA, rankB = QUEST_RANK[a.status], QUEST_RANK[b.status]
        if rankA ~= rankB then return rankA < rankB end
        return a.index < b.index
    end)
    local count, firstAvailable = 0, nil
    for _, item in ipairs(unique) do
        if item.status == "now" or item.status == "available" then count = count + 1 end
        if item.status == "available" and not firstAvailable and item.location then firstAvailable = item end
    end
    return unique, count, firstAvailable
end

-- Datos del objeto del cliente; si aún no los tiene, se piden y la pestaña se rehace al llegar.
local function itemInfo(itemID)
    if not AR.Compat:has("C_Item.GetItemInfo") then return nil end
    local ok, itemName, _, quality, itemLevel, _, _, subType, _, equipLoc = AR.Compat:call(C_Item.GetItemInfo, itemID)
    if not ok or type(itemName) ~= "string" then
        if AR.Compat:has("C_Item.RequestLoadItemDataByID") then AR.Compat:call(C_Item.RequestLoadItemDataByID, itemID) end
        return nil
    end
    return { name = itemName, quality = tonumber(quality) or 0, level = tonumber(itemLevel) or 0, subType = subType,
        equipLoc = equipLoc }
end

-- Huecos del personaje por tipo de equipo, para comparar con lo que llevas puesto.
local SLOTS = {
    INVTYPE_HEAD = { 1 }, INVTYPE_NECK = { 2 }, INVTYPE_SHOULDER = { 3 }, INVTYPE_CLOAK = { 15 }, INVTYPE_CHEST = { 5 },
    INVTYPE_ROBE = { 5 }, INVTYPE_WRIST = { 9 }, INVTYPE_HAND = { 10 }, INVTYPE_WAIST = { 6 }, INVTYPE_LEGS = { 7 },
    INVTYPE_FEET = { 8 }, INVTYPE_FINGER = { 11, 12 }, INVTYPE_TRINKET = { 13, 14 }, INVTYPE_WEAPON = { 16, 17 },
    INVTYPE_SHIELD = { 17 }, INVTYPE_2HWEAPON = { 16 }, INVTYPE_WEAPONMAINHAND = { 16 }, INVTYPE_WEAPONOFFHAND = { 17 },
    INVTYPE_HOLDABLE = { 17 }, INVTYPE_RANGED = { 18 }, INVTYPE_RANGEDRIGHT = { 18 }, INVTYPE_THROWN = { 18 },
    INVTYPE_RELIC = { 18 },
}
-- Armaduras (subclase de la clase 4) y armas (clase 2) que cada clase puede llevar.
local ARMOR = {
    WARRIOR = { [1] = true, [2] = true, [3] = true, [4] = 40, [6] = true },
    PALADIN = { [1] = true, [2] = true, [3] = true, [4] = 40, [6] = true },
    HUNTER = { [1] = true, [2] = true, [3] = 40 }, SHAMAN = { [1] = true, [2] = true, [3] = 40, [6] = true },
    ROGUE = { [1] = true, [2] = true }, DRUID = { [1] = true, [2] = true },
    MAGE = { [1] = true }, PRIEST = { [1] = true }, WARLOCK = { [1] = true },
}
local function set(list) local result = {} for _, value in ipairs(list) do result[value] = true end return result end
local WEAPONS = {
    WARRIOR = set({ 0, 1, 2, 3, 4, 5, 6, 7, 8, 10, 13, 15, 16, 18 }), PALADIN = set({ 0, 1, 4, 5, 6, 7, 8 }),
    HUNTER = set({ 0, 1, 2, 3, 6, 7, 8, 10, 13, 15, 16, 18 }), ROGUE = set({ 2, 3, 4, 7, 13, 15, 16, 18 }),
    PRIEST = set({ 4, 10, 15, 19 }), SHAMAN = set({ 0, 1, 4, 5, 10, 13, 15 }), MAGE = set({ 7, 10, 15, 19 }),
    WARLOCK = set({ 7, 10, 15, 19 }), DRUID = set({ 4, 5, 6, 10, 13, 15 }),
}

local function canWear(itemID, char)
    if not AR.Compat:has("C_Item.GetItemInfoInstant") then return true end
    local ok, _, _, _, _, _, classID, subClassID = AR.Compat:call(C_Item.GetItemInfoInstant, itemID)
    if not ok then return true end
    local class = char.class
    if classID == 4 then
        if subClassID == 0 then return true end
        local allowed = ARMOR[class] and ARMOR[class][subClassID]
        if type(allowed) == "number" then return (tonumber(char.level) or 0) >= allowed end
        return allowed == true or ARMOR[class] == nil
    elseif classID == 2 then
        return WEAPONS[class] == nil or WEAPONS[class][subClassID] == true
    end
    return true
end

local function equippedLevel(slot)
    -- El personaje de muestra de las capturas lleva su propio equipo.
    local sample = AR.State.char and AR.State.char.gear
    if sample then return sample[slot] end
    if type(GetInventoryItemLink) ~= "function" then return nil end
    local ok, link = pcall(GetInventoryItemLink, "player", slot)
    if not ok or not link then return 0 end
    if type(GetDetailedItemLevelInfo) == "function" then
        local okLevel, level = pcall(GetDetailedItemLevelInfo, link)
        if okLevel and tonumber(level) then return tonumber(level) end
    end
    local info = AR.Compat:has("C_Item.GetItemInfo") and select(5, AR.Compat:call(C_Item.GetItemInfo, link))
    return tonumber(info) or 0
end

-- Mejora: lo puedes llevar y tiene más nivel de objeto que lo peor que llevas en ese hueco.
local function upgradeOver(itemID, info, char)
    local slots = info and SLOTS[info.equipLoc]
    if not slots or not canWear(itemID, char) then return nil end
    local worst
    for _, slot in ipairs(slots) do
        local level = equippedLevel(slot)
        if level == nil then return nil end
        if not worst or level < worst then worst = level end
    end
    if worst and info.level > worst then return info.level - worst end
    return nil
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

local function pctColor(pct)
    if pct >= 20 then return { 0.1, 0.7, 0.1 } elseif pct >= 8 then return { 0.9, 0.7, 0 } end
    return { 0.8, 0.25, 0.1 }
end

-- Objetos como tarjetas: calidad verde o mejor, primero las mejoras, la calidad y la probabilidad.
local function itemCards(items, pct, char, onlyUpgrades, from)
    local entries = {}
    for index, itemID in ipairs(items) do
        local info = itemInfo(itemID)
        if info and info.quality >= MIN_QUALITY then
            local gain = upgradeOver(itemID, info, char)
            if not onlyUpgrades or gain then
                entries[#entries + 1] = { item = itemID, info = info, gain = gain, index = index, pct = pct and tonumber(pct[itemID]) }
            end
        end
    end
    table.sort(entries, function(a, b)
        if (a.gain ~= nil) ~= (b.gain ~= nil) then return a.gain ~= nil end
        if a.info.quality ~= b.info.quality then return a.info.quality > b.info.quality end
        if a.pct ~= b.pct then
            if a.pct == nil then return false end
            if b.pct == nil then return true end
            return a.pct > b.pct
        end
        return a.index < b.index
    end)
    local cards = {}
    for _, entry in ipairs(entries) do
        local info = entry.info
        local parts = {}
        if from then parts[#parts + 1] = type(from) == "table" and string.format(AR.L.DUNGEON_LOOT_SHARED_BY, from[entry.item]) or from end
        local slot = info.equipLoc and info.equipLoc ~= "" and _G[info.equipLoc] or nil
        if type(slot) == "string" then parts[#parts + 1] = slot end
        if info.subType and info.subType ~= "" and info.subType ~= slot then parts[#parts + 1] = info.subType end
        if entry.gain then parts[#parts + 1] = string.format(AR.L.DUNGEON_UPGRADE, entry.gain) end
        local card = { item = entry.item, text = info.name, sub = table.concat(parts, " · "), color = N.QualityColor(entry.item) }
        if entry.pct then
            card.meta = string.format(AR.L.DUNGEON_LOOT_META, tostring(entry.pct))
            card.bar = { value = entry.pct, max = 100, color = pctColor(entry.pct) }
        end
        if entry.gain then card.metaColor = GREEN end
        cards[#cards + 1] = card
    end
    return cards
end

-- Lo que solo suelta ese jefe.
local function lootCards(bossID, shared, char, onlyUpgrades, from)
    local loot = AR.Data.bossLoot and AR.Data.bossLoot[bossID]
    if type(loot) ~= "table" or type(loot.items) ~= "table" then return {} end
    local own = {}
    for _, itemID in ipairs(loot.items) do
        if (shared[itemID] or 0) <= 1 then own[#own + 1] = itemID end
    end
    return itemCards(own, loot.pct, char, onlyUpgrades, from)
end

-- Lo que sueltan varios jefes de la mazmorra, si te mejora.
local function sharedCards(shared, char)
    local items = {}
    for itemID, count in pairs(shared) do if count > 1 then items[#items + 1] = itemID end end
    table.sort(items)
    return itemCards(items, nil, char, true, shared)
end

local function bandColor(level, levels)
    if not levels then return { N.DifficultyColor(level) } end
    if level < levels.hard then return { 1, 0.1, 0.1 }
    elseif level < levels.medium then return { 1, 0.5, 0.25 }
    elseif level < levels.at then return { 1, 1, 0 }
    elseif level <= levels.easy then return { 0.25, 0.75, 0.25 } end
    return GREY
end

local function bandName(level, levels)
    if level < levels.hard then return AR.L.DUNGEON_BAND_TOO_LOW
    elseif level < levels.medium then return AR.L.DUNGEON_BAND_HARD
    elseif level < levels.at then return AR.L.DUNGEON_BAND_MEDIUM
    elseif level <= levels.easy then return AR.L.DUNGEON_BAND_AT end
    return AR.L.DUNGEON_BAND_EASY
end

local function bossName(bossID)
    return name(AR.Data.npcs and AR.Data.npcs[bossID]) or tostring(bossID)
end

local function tipOf(bossID)
    local tip = AR.Data.bossTips and AR.Data.bossTips[bossID]
    if type(tip) ~= "table" then return nil end
    -- Los del mismo encuentro apuntan a la ficha del principal en lugar de repetirla.
    local same = tip.same and AR.Data.bossTips[tip.same]
    if type(same) == "table" and not tip.tactic then
        return { tip = tip.tip or same.tip, wing = tip.wing or same.wing, rare = tip.rare, tactic = same.tactic, ab = same.ab }
    end
    return tip
end

local function summaryDetail(entry, state)
    local dungeon, title = entry.dungeon, entry.name
    local level = tonumber(state.char and state.char.level) or 0
    local quests, count, firstAvailable = questItems(dungeon, state)
    local location = entryLocation(dungeon)
    local pins = {}
    if location then pins[1] = { x = location.x, y = location.y, kind = "entrance" } end
    for _, item in ipairs(quests) do
        local where = item.location
        if item.status == "available" and where and location and where.mapID == location.mapID then
            pins[#pins + 1] = { x = where.x, y = where.y, kind = "giver" }
        end
    end
    local bosses = dungeon.bosses or {}
    -- El de más nivel: los últimos de la lista pueden ser raros o de un evento.
    local final, highest = bosses[#bosses], 0
    for _, bossID in ipairs(bosses) do
        local bossLevel = dungeon.blv and dungeon.blv[bossID]
        if bossLevel and bossLevel >= highest then final, highest = bossID, bossLevel end
    end
    local blocks = {}
    blocks[1] = { label = name(entryZone(dungeon)) or AR.L.DUNGEON_ENTRY,
        scene = { npc = final, label = final and bossName(final) or nil, icon = ICON,
            map = location and location.mapID or nil, pins = pins } }
    local levels = dungeon.levels
    local enter = tonumber(dungeon.min) or entry.min
    if levels then
        blocks[1].bars = { { label = string.format(AR.L.DUNGEON_BAND_YOU, level, bandName(level, levels)),
            value = math.max(0, math.min(level, levels.easy) - levels.hard), max = math.max(1, levels.easy - levels.hard),
            color = bandColor(level, levels), text = string.format(AR.L.DUNGEON_BAND_BAR, levels.hard, levels.medium, levels.at, levels.easy) } }
        blocks[1].text = string.format(AR.L.DUNGEON_ENTER, enter)
    else
        blocks[1].text = levelBlockText(entry.min, entry.max, enter)
    end
    local cards = {}
    for index, bossID in ipairs(bosses) do
        local tip = tipOf(bossID)
        cards[#cards + 1] = { icon = SKULL, text = string.format(AR.L.DUNGEON_BOSS_N, index, bossName(bossID)),
            sub = tip and AR.Data:Name({ name = tip.tip }) or nil,
            meta = dungeon.blv and dungeon.blv[bossID] and string.format(AR.L.NOW_LEVEL, dungeon.blv[bossID]) or nil }
    end
    if #cards > 0 then blocks[#blocks + 1] = { label = AR.L.DUNGEON_BOSSES_BLOCK, cards = cards } end
    local trash = {}
    for _, mob in ipairs(dungeon.trash or {}) do
        trash[#trash + 1] = { icon = TRASH_ICON, text = bossName(mob.npc), sub = AR.Data:Name({ name = mob.t }) }
    end
    if #trash > 0 then blocks[#blocks + 1] = { label = AR.L.DUNGEON_TRASH, cards = trash } end
    if count > 0 then blocks[#blocks + 1] = { text = questsText(count), color = GOLD } end
    local buttons = {}
    local entrance = routeButton(location, AR.L.DUNGEON_ENTRY, title, true)
    if entrance then buttons[#buttons + 1] = entrance end
    if firstAvailable then
        local questButton = routeButton(firstAvailable.location, AR.L.DUNGEON_QUEST, name(firstAvailable.quest) or title)
        if questButton then buttons[#buttons + 1] = questButton end
    end
    local subtitle = levelsText(entry.min, entry.max)
    local zoneName = name(entryZone(dungeon))
    if zoneName then subtitle = subtitle .. " · " .. zoneName end
    return { title = title, subtitle = subtitle, icon = ICON, blocks = blocks, buttons = buttons }
end

local WINGS = { graveyard = "DUNGEON_WING_GRAVEYARD", library = "DUNGEON_WING_LIBRARY", armory = "DUNGEON_WING_ARMORY",
    cathedral = "DUNGEON_WING_CATHEDRAL" }

local function bossDetail(entry, bossID, index, state)
    local dungeon = entry.dungeon
    local bosses = dungeon.bosses or {}
    local tip = tipOf(bossID)
    local parts = {}
    local level = dungeon.blv and dungeon.blv[bossID]
    if level then parts[#parts + 1] = string.format(AR.L.DUNGEON_LEVEL_ONE, level) end
    parts[#parts + 1] = string.format(AR.L.DUNGEON_BOSS_OF, index, #bosses)
    if tip and WINGS[tip.wing] then parts[#parts + 1] = AR.L[WINGS[tip.wing]] end
    if tip and tip.rare then parts[#parts + 1] = AR.L.DUNGEON_RARE end
    local blocks = { { scene = { npc = bossID, label = bossName(bossID) } } }
    local tactic = tip and (AR.Data:Name({ name = tip.tactic }) or AR.Data:Name({ name = tip.tip }))
    if tactic then blocks[#blocks + 1] = { label = AR.L.DUNGEON_TIP, text = tactic } end
    local abilities = {}
    for _, ability in ipairs(tip and tip.ab or {}) do
        abilities[#abilities + 1] = { spell = ability.s, text = AR.Data:Name({ name = ability.n }) or tostring(ability.s),
            sub = AR.Data:Name({ name = ability.t }) }
    end
    if #abilities > 0 then blocks[#blocks + 1] = { label = AR.L.DUNGEON_ABILITIES, cards = abilities } end
    local cards = lootCards(bossID, sharedLoot(dungeon), state.char or {}, false)
    if #cards > 0 then blocks[#blocks + 1] = { label = AR.L.DUNGEON_LOOT, cards = cards } end
    local buttons = {}
    local entrance = routeButton(entryLocation(dungeon), AR.L.DUNGEON_ENTRY, entry.name, true)
    if entrance then buttons[1] = entrance end
    return { title = bossName(bossID), subtitle = entry.name .. " · " .. table.concat(parts, " · "), icon = SKULL,
        blocks = blocks, buttons = buttons }
end

local function questsDetail(entry, state)
    local quests, count, firstAvailable = questItems(entry.dungeon, state)
    local cards, rewards, seen = {}, {}, {}
    for _, item in ipairs(quests) do
        local r, g, b = N.DifficultyColor(item.level)
        local where = item.location
        cards[#cards + 1] = {
            icon = ICONS[item.status], text = name(item.quest) or tostring(item.id), sub = item.sub,
            meta = item.level and string.format(AR.L.DUNGEON_LEVEL_ONE, item.level) or nil,
            color = item.status == "done" and GREY or { r, g, b }, dim = item.status == "done" or item.status == "blocked",
            tooltip = where and AR.L.NOW_CARD_CLICK or nil,
            onClick = where and function()
                if not inCombat() then
                    AR.Waypoint:Mark({ mapID = where.mapID, x = where.x, y = where.y, title = name(item.quest) }, { openMap = true })
                end
            end or nil,
        }
        if item.status ~= "done" then
            for _, list in ipairs({ item.quest.rewards or {}, item.quest.choice or {} }) do
                for _, itemID in ipairs(list) do
                    if not seen[itemID] then seen[itemID] = true; rewards[#rewards + 1] = { item = itemID } end
                end
            end
        end
    end
    local blocks = {}
    if #cards > 0 then blocks[1] = { label = AR.L.DUNGEON_QUESTS_BLOCK, cards = cards } end
    if #rewards > 0 then blocks[#blocks + 1] = { label = AR.L.DUNGEON_REWARDS, icons = rewards } end
    local buttons = {}
    if firstAvailable then
        local questButton = routeButton(firstAvailable.location, AR.L.DUNGEON_QUEST, name(firstAvailable.quest) or entry.name, true)
        if questButton then buttons[1] = questButton end
    end
    return { title = AR.L.DUNGEON_QUESTS_BLOCK, subtitle = entry.name .. " · " .. questsText(count), icon = ICONS.quests,
        blocks = blocks, buttons = buttons }
end

-- Ficha de una misión: quién la da y dónde, en qué estado está, qué pide y qué da.
local function questDetail(entry, item, state)
    local quest, title = item.quest, name(item.quest) or tostring(item.id)
    local location = item.location or AR.Engine.Providers.NpcLocation(AR.Data, quest.giver, state)
    local giverID = location and location.npc or (quest.giver and quest.giver[1])
    local giverName = giverID and name(AR.Data.npcs and AR.Data.npcs[giverID])
    local entrance = entryLocation(entry.dungeon)
    local pins = {}
    if location then pins[1] = { x = location.x, y = location.y, kind = "giver" } end
    if entrance and location and entrance.mapID == location.mapID then
        pins[#pins + 1] = { x = entrance.x, y = entrance.y, kind = "entrance" }
    end
    local zone = location and AR.Data.zones and AR.Data.zones[location.mapID]
    local statusText = AR.L[STATUS_KEYS[item.status]] or ""
    local blocks = { {
        label = giverName and string.format(AR.L.DUNGEON_QUEST_GIVER, giverName) or AR.L.DUNGEON_QUEST_NO_GIVER,
        scene = { npc = giverID, label = giverName, icon = ICONS[item.status],
            map = location and location.mapID or nil, pins = pins, mapLabel = zone and name(zone) or nil },
        text = item.sub and (statusText .. " · " .. item.sub) or statusText,
        color = STATUS_COLORS[item.status],
    } }
    local todo = entry.dungeon.qdo and entry.dungeon.qdo[item.id]
    if todo then blocks[#blocks + 1] = { label = AR.L.DUNGEON_QUEST_DO, text = AR.Data:Name({ name = todo }) } end
    local note = entry.dungeon.qtip and entry.dungeon.qtip[item.id]
    if note then blocks[#blocks + 1] = { label = AR.L.DUNGEON_QUEST_NOTE, text = AR.Data:Name({ name = note }) } end
    local before = {}
    for _, other in ipairs(quest.prev or {}) do
        before[#before + 1] = { icon = completed(other) and ICONS.done or ICONS.available,
            text = questName(other) or tostring(other), dim = completed(other) or nil }
    end
    if #before > 0 then blocks[#blocks + 1] = { label = AR.L.DUNGEON_QUEST_CHAIN, cards = before } end
    local objectives = AR.Data.objectives and AR.Data.objectives[item.id]
    if type(objectives) == "table" then
        local kills, wanted = {}, {}
        for _, npcID in ipairs(objectives.k or {}) do
            kills[#kills + 1] = { icon = SKULL, text = bossName(npcID) }
        end
        for _, objective in ipairs(objectives.i or {}) do
            if objective.id then wanted[#wanted + 1] = { item = objective.id } end
        end
        if #kills > 0 then blocks[#blocks + 1] = { label = AR.L.DUNGEON_QUEST_KILL, cards = kills } end
        if #wanted > 0 then blocks[#blocks + 1] = { label = AR.L.DUNGEON_QUEST_ITEMS, icons = wanted } end
    end
    local rewards, choice = {}, {}
    for _, itemID in ipairs(quest.rewards or {}) do rewards[#rewards + 1] = { item = itemID } end
    for _, itemID in ipairs(quest.choice or {}) do choice[#choice + 1] = { item = itemID } end
    if #rewards > 0 then blocks[#blocks + 1] = { label = AR.L.DUNGEON_REWARDS, icons = rewards } end
    if #choice > 0 then blocks[#blocks + 1] = { label = AR.L.DUNGEON_QUEST_CHOICE, icons = choice } end
    local buttons = {}
    local giverButton = item.status ~= "done" and routeButton(location, AR.L.DUNGEON_QUEST_GO, title, true)
    if giverButton then buttons[#buttons + 1] = giverButton end
    local entranceButton = routeButton(entrance, AR.L.DUNGEON_ENTRY, entry.name, not giverButton)
    if entranceButton then buttons[#buttons + 1] = entranceButton end
    local parts = { entry.name }
    if item.level then parts[#parts + 1] = string.format(AR.L.DUNGEON_LEVEL_ONE, item.level) end
    parts[#parts + 1] = statusText
    return { title = title, subtitle = table.concat(parts, " · "), icon = ICONS[item.status], blocks = blocks,
        buttons = buttons }
end

local function lootDetail(entry, state)
    local dungeon = entry.dungeon
    local shared = sharedLoot(dungeon)
    local cards = {}
    for _, bossID in ipairs(dungeon.bosses or {}) do
        for _, card in ipairs(lootCards(bossID, shared, state.char or {}, true, bossName(bossID))) do cards[#cards + 1] = card end
    end
    local common = sharedCards(shared, state.char or {})
    local blocks = {}
    if #cards > 0 then blocks[1] = { label = AR.L.DUNGEON_LOOT_YOURS, cards = cards } end
    if #common > 0 then blocks[#blocks + 1] = { label = AR.L.DUNGEON_LOOT_SHARED, cards = common } end
    if #blocks == 0 then blocks[1] = { text = AR.L.DUNGEON_LOOT_NONE, color = GREY } end
    return { title = AR.L.DUNGEON_LOOT_YOURS, subtitle = entry.name, icon = ICONS.loot, blocks = blocks }
end

-- Una sección por mazmorra: resumen, sus jefes en orden, misiones y botín que te mejora.
local function dungeonSection(entry, collapsed, dim, state)
    local dungeon, prefix = entry.dungeon, "dungeon:" .. tostring(entry.mapID)
    local rows = { { key = prefix .. ":summary", title = AR.L.DUNGEON_SUMMARY, icon = ICONS.summary, dim = dim or nil,
        detail = function() return summaryDetail(entry, state) end } }
    for index, bossID in ipairs(dungeon.bosses or {}) do
        local level = dungeon.blv and dungeon.blv[bossID]
        rows[#rows + 1] = { key = prefix .. ":boss:" .. tostring(bossID), title = bossName(bossID), icon = SKULL,
            meta = level and string.format(AR.L.NOW_LEVEL, level) or nil, dim = dim or nil,
            detail = function() return bossDetail(entry, bossID, index, state) end }
    end
    local quests, count = questItems(dungeon, state)
    -- Cada misión pendiente con su propia ficha; la fila «Misiones» las reúne todas con sus recompensas.
    local shown = 0
    for _, item in ipairs(quests) do
        if item.status ~= "done" and shown < QUEST_ROWS then
            shown = shown + 1
            rows[#rows + 1] = { key = prefix .. ":quest:" .. tostring(item.id), title = name(item.quest) or tostring(item.id),
                icon = ICONS[item.status], dim = (dim or item.status == "blocked") or nil,
                meta = item.level and string.format(AR.L.NOW_LEVEL, item.level) or nil,
                detail = function() return questDetail(entry, item, state) end }
        end
    end
    rows[#rows + 1] = { key = prefix .. ":quests", title = AR.L.DUNGEON_QUESTS_ALL, icon = ICONS.quests,
        meta = count > 0 and tostring(count) or nil, dim = dim or nil,
        detail = function() return questsDetail(entry, state) end }
    rows[#rows + 1] = { key = prefix .. ":loot", title = AR.L.DUNGEON_LOOT_YOURS, icon = ICONS.loot, dim = dim or nil,
        detail = function() return lootDetail(entry, state) end }
    local level = tonumber(state.char and state.char.level) or 0
    return { key = prefix, title = entry.name, count = levelsText(entry.min, entry.max, true), rows = rows,
        collapsed = collapsed, color = dim and GREY or bandColor(level, dungeon.levels) }
end

local function closestFirst(a, b)
    if a.min ~= b.min then return a.min < b.min end
    if a.name ~= b.name then return a.name < b.name end
    return a.mapID < b.mapID
end

-- Mazmorras de tu nivel, las siguientes más cercanas y las bandas que ya puedes visitar.
local function collect(level, faction)
    local now, later, raids, earlier = {}, {}, {}, {}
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
            else
                earlier[#earlier + 1] = entry
            end
        end
    end
    table.sort(now, closestFirst)
    table.sort(later, closestFirst)
    table.sort(raids, closestFirst)
    -- Las ya pasadas, de la más cercana a tu nivel a la más baja.
    table.sort(earlier, function(a, b)
        if a.max ~= b.max then return a.max > b.max end
        return closestFirst(a, b)
    end)
    local nearest = {}
    for index, entry in ipairs(later) do
        if index > LATER_LIMIT then break end
        nearest[#nearest + 1] = entry
    end
    return now, nearest, raids, earlier
end

function DungeonsTab:Build(parent)
    self.list = AR.UI.NativeList.New(parent, { card = "dungeons" })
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
    local now, later, raids, earlier = collect(level, char.faction)
    local sections = {}
    -- Abiertas solo las de tu nivel; las siguientes, en gris y plegadas.
    for _, entry in ipairs(now) do sections[#sections + 1] = dungeonSection(entry, false, false, AR.State) end
    for _, entry in ipairs(later) do sections[#sections + 1] = dungeonSection(entry, true, true, AR.State) end
    for _, entry in ipairs(raids) do sections[#sections + 1] = dungeonSection(entry, true, false, AR.State) end
    -- Las de nivel inferior también se pueden consultar, plegadas al final.
    for _, entry in ipairs(earlier) do sections[#sections + 1] = dungeonSection(entry, true, true, AR.State) end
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
