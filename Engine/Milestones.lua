local ADDON, AR = ...

local Providers = AR.Engine.Providers
local QUESTS = { Alliance = { 79008, 79192, 79980, 79974, 79975, 79976 }, Horde = { 79007, 79192, 79980, 79974, 79975, 79976 } }
local WEAPON_CLASS_IDS = { WARRIOR = 1, PALADIN = 2, HUNTER = 3, ROGUE = 4, PRIEST = 5, SHAMAN = 7, MAGE = 8, WARLOCK = 9, DRUID = 11 }
local ICONS = {
    sleepingbag = "Interface\\Icons\\INV_Misc_Bag_09_Blue",
    bagquest = "Interface\\Icons\\INV_Misc_Bag_08",
    weaponquest = "Interface\\Icons\\INV_Sword_04",
    dungeon = "Interface\\AddOns\\" .. ADDON .. "\\Media\\Tabs\\dungeons",
}

local function completed(id)
    local fn = C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted or _G.IsQuestFlaggedCompleted
    if type(fn) ~= "function" then return false end
    local ok, value = pcall(fn, id)
    return ok and value == true
end

local function inLog(state, id)
    local log = state.quests and state.quests.inLog or {}
    return log[id] or log[tostring(id)]
end

local function contains(list, value)
    for _, item in ipairs(list or {}) do if item == value then return true end end
    return false
end

local function objectLocation(data, ids, state)
    local mapID = state.loc and state.loc.mapID
    local fallback
    for _, id in ipairs(ids or {}) do
        local object = data.objects and data.objects[id]
        for _, pos in ipairs(object and object.pos or {}) do
            local location = { mapID = pos.m, x = pos.x, y = pos.y, object = id }
            if mapID and mapID == pos.m then return location end
            fallback = fallback or location
        end
    end
    return fallback
end

local function source(data, state, quest, turnin)
    local npcIDs = quest[turnin and "turnin" or "giver"]
    local objectIDs = quest[turnin and "turninObj" or "giverObj"]
    local npcLocation = Providers.NpcLocation(data, npcIDs, state)
    local objectPos = objectLocation(data, objectIDs, state)
    local mapID = state.loc and state.loc.mapID
    local location = npcLocation
    if objectPos and mapID and objectPos.mapID == mapID
        and (not npcLocation or npcLocation.mapID ~= mapID) then
        location = objectPos
    elseif not location then
        location = objectPos
    end
    local npc = location and location.npc and data.npcs and data.npcs[location.npc]
    local object = location and location.object and data.objects and data.objects[location.object]
    return location, (npc and AR.Data:Name(npc)) or (object and AR.Data:Name(object))
end

-- Falso solo si todos los que la dan son PNJ del bando contrario.
local function offeredToSide(data, state, quest)
    if quest.giverObj or not quest.giver then return true end
    local side = ({ Alliance = "A", Horde = "H" })[state.char and state.char.faction or ""]
    for _, id in ipairs(quest.giver) do
        local npc = data.npcs and data.npcs[id]
        if not side or not npc or not npc.side or npc.side == "AH" or npc.side == side then return true end
    end
    return false
end

local function questName(data, id, quest)
    return AR.Data:Name(quest) or tostring(id)
end

local function questLocation(data, state, quest)
    local location, who
    if inLog(state, quest.id) then
        location, who = source(data, state, quest, true)
        if location then return location, who end
    end
    return source(data, state, quest, false)
end

-- Paso actual de una cadena: el antecesor en el registro o el primero no completado que ya se puede coger.
local function chainStep(data, state, quest)
    local queue, seen, first = {}, {}, nil
    local function push(list, depth)
        for _, id in ipairs(list or {}) do
            if not seen[id] then
                seen[id] = true
                queue[#queue + 1] = { id = id, depth = depth }
            end
        end
    end
    push(quest.prev, 1)
    push(quest.prevAny, 1)
    local index = 1
    while index <= #queue do
        local entry = queue[index]
        index = index + 1
        local ancestor = data.quests and data.quests[entry.id]
        if ancestor then
            if inLog(state, entry.id) then return ancestor, entry.id, true, "available" end
            if not completed(entry.id) then
                local status = Providers.ClassQuestState(ancestor, entry.id, state, data.quests)
                if status and not first then first = { quest = ancestor, id = entry.id, status = status } end
            end
            if entry.depth < 10 then
                push(ancestor.prev, entry.depth + 1)
                push(ancestor.prevAny, entry.depth + 1)
            end
        end
    end
    if first then return first.quest, first.id, false, first.status end
end

local function bagOwned(itemID)
    local count = _G.GetItemCount
    if type(count) == "function" then
        local ok, value = pcall(count, itemID, true)
        if ok and tonumber(value) and tonumber(value) > 0 then return true end
    end
    local equipped = _G.GetInventoryItemID
    if type(equipped) == "function" then
        for slot = 20, 23 do
            local ok, id = pcall(equipped, "player", slot)
            if ok and id == itemID then return true end
        end
    end
    return false
end

-- Reputación actual con una facción: el valor de la barra y el rango en el que estás.
local function factionStanding(factionID)
    local info = _G.GetFactionInfoByID
    if type(info) ~= "function" or not factionID then return nil end
    local ok, _, _, standing, _, _, value = pcall(info, factionID)
    if not ok or not tonumber(value) then return nil end
    return { standing = standing, value = tonumber(value) }
end

-- Valor absoluto de reputación -> número de rango (5 Amistoso, 6 Honorable, 7 Venerado, 8 Exaltado).
local function standingFor(value)
    value = tonumber(value)
    if not value then return nil end
    if value >= 42000 then return 8 end
    if value >= 21000 then return 7 end
    if value >= 9000 then return 6 end
    if value >= 3000 then return 5 end
end

local function standingLabel(rank)
    local label = rank and _G["FACTION_STANDING_LABEL" .. rank]
    if label then return label end
    return rank and tostring(rank) or "-"
end

local function itemName(itemID)
    local getter = C_Item and C_Item.GetItemNameByID
    if type(getter) == "function" then
        local ok, name = pcall(getter, itemID)
        if ok and name then return name end
    end
    local info = _G.GetItemInfo
    if type(info) == "function" then
        local ok, name = pcall(info, itemID)
        if ok and name then return name end
    end
end

function Providers.Milestones(state, data)
    local char = state.char or {}
    local level, class = tonumber(char.level) or 0, char.class
    local result = {}

    if level >= 11 then
        local chain = QUESTS[char.faction]
        if chain then
            local step, questID
            for index, id in ipairs(chain) do
                if not completed(id) then step, questID = index, id; break end
            end
            if questID then
                local quest = data.quests and data.quests[questID] or {}
                local name = questName(data, questID, quest)
                local opportunity = {
                    id = "sleepingbag:" .. questID, kind = "sleepingbag", conf = "VC", category = "xp",
                    need = 14, titleText = string.format(AR.L.MILE_SLEEPINGBAG_TITLE, step),
                    reasons = { { "MILE_QUEST", name }, { "MILE_SLEEPINGBAG_BONUS" } }, icon = ICONS.sleepingbag,
                }
                if level < 14 then
                    opportunity.level = { min = 14 }
                else
                    opportunity.location = questLocation(data, state, { id = questID, giver = quest.giver, giverObj = quest.giverObj,
                        turnin = quest.turnin, turninObj = quest.turninObj })
                end
                result[#result + 1] = opportunity
            end
        end
    end

    for questID, quest in AR.DataPairs(data.quests or {}) do
        local required = tonumber(quest.req or quest.lvl or 1) or 1
        local status = Providers.ClassQuestState(quest, questID, state, data.quests)
        local classAllowed = (not quest.classes or (class and contains(quest.classes, class)))
            and offeredToSide(data, state, quest)
        if quest.bag and classAllowed and required >= level - 8 then
            local step, stepID, stepInLog, stepStatus = quest, questID, false, status
            if not stepStatus then
                local racesAllowed = not quest.races or contains(quest.races, char.raceID)
                local excluded = false
                for _, other in ipairs(quest.excl or {}) do
                    if completed(other) or inLog(state, other) then excluded = true break end
                end
                if racesAllowed and not excluded and not completed(questID) and not inLog(state, questID) then
                    step, stepID, stepInLog, stepStatus = chainStep(data, state, quest)
                end
            end
            local stepRequired = step and tonumber(step.req or step.lvl)
            -- De algunos pasos solo se sabe el nombre: piden, como mucho, lo que pide la misión de la bolsa.
            if step and not stepRequired then
                stepRequired = required
                if not stepInLog then stepStatus = Providers.ClassQuestState({ req = required }, stepID, state) end
            end
            if step and stepStatus then
                local location, giver
                if stepInLog then
                    location, giver = questLocation(data, state, { id = stepID, giver = step.giver,
                        giverObj = step.giverObj, turnin = step.turnin, turninObj = step.turninObj })
                else
                    location, giver = source(data, state, step, false)
                end
                local name = questName(data, questID, quest)
                local opportunity = {
                    id = "bag:" .. questID, kind = "bagquest", conf = "VC", category = "xp", need = stepRequired,
                    titleText = string.format(AR.L.MILE_BAG_TITLE, quest.bag, name),
                    reasons = { { "MILE_QUEST_LEVEL", quest.lvl or quest.req or 0 } }, icon = ICONS.bagquest,
                }
                if giver then opportunity.reasons[#opportunity.reasons + 1] = { "MILE_GIVER", giver } end
                if stepID ~= questID then
                    local stepName = questName(data, stepID, step)
                    opportunity.reasons[#opportunity.reasons + 1] = stepInLog
                        and { "MILE_BAG_STEP_LOG", stepName } or { "MILE_BAG_STEP", stepName }
                end
                if stepStatus == "blocked" then
                    opportunity.level = { min = stepRequired }
                else
                    opportunity.location = location
                end
                result[#result + 1] = opportunity
            end
        end
        if quest.weapons and not quest.bag and classAllowed and status and required >= level - 5 and class then
            local classID, weapon
            classID = WEAPON_CLASS_IDS[class]
            for _, item in ipairs(quest.weapons) do
                if classID and math.floor((tonumber(item.classes) or 0) / 2 ^ (classID - 1)) % 2 == 1 then weapon = item; break end
            end
            if weapon then
                local location, giver = source(data, state, quest, false)
                local name = questName(data, questID, quest)
                local weaponName = AR.Data:Name(weapon) or tostring(weapon.id)
                local opportunity = {
                    id = "weapon:" .. questID, kind = "weaponquest", conf = "VC", category = "xp", need = required,
                    titleText = string.format(AR.L.MILE_WEAPON_TITLE, weaponName),
                    reasons = { { "MILE_WEAPON_QUEST", name, quest.lvl or quest.req or 0 } }, icon = ICONS.weaponquest,
                }
                if giver then opportunity.reasons[#opportunity.reasons + 1] = { "MILE_GIVER", giver } end
                if status == "blocked" then opportunity.level = { min = required } else opportunity.location = location end
                result[#result + 1] = opportunity
            end
        end
    end

    for itemID, vendor in pairs(AR.Data.bagVendors or {}) do
        local required = tonumber(vendor.lvl) or 0
        if level >= required - 2 and not bagOwned(itemID) then
            local reasons, location = {}, nil
            local factionName = AR.Data:Name({ name = vendor.factionName }) or tostring(vendor.faction)
            local standing = factionStanding(vendor.faction)
            local requiredRep = tonumber(vendor.rep)
            if standing and (not requiredRep or standing.value >= requiredRep) then
                local npc = vendor.npc and data.npcs and data.npcs[vendor.npc]
                reasons[#reasons + 1] = { "MILE_BAGVENDOR_READY", AR.Data:Name(npc) or "?" }
                location = Providers.NpcLocation(data, { vendor.npc }, state)
            else
                reasons[#reasons + 1] = { "MILE_BAGVENDOR_REP", standingLabel(standingFor(vendor.rep)), factionName,
                    standing and standingLabel(standing.standing) or "-" }
            end
            if vendor.cost then
                local name = itemName(vendor.cost.item)
                    or string.format(AR.L.MILE_BAGVENDOR_ITEM, vendor.cost.item)
                reasons[#reasons + 1] = { "MILE_BAGVENDOR_COST", vendor.cost.n, name }
            end
            result[#result + 1] = {
                id = "bagvendor:" .. itemID, kind = "bagvendor", conf = "VC", category = "xp", need = required,
                titleText = string.format(AR.L.MILE_BAGVENDOR_TITLE, vendor.slots,
                    AR.Data:Name(vendor) or tostring(itemID)),
                reasons = reasons, icon = ICONS.bagquest, location = location,
            }
        end
    end

    local excluded = char.faction == "Alliance" and 389 or char.faction == "Horde" and 34 or nil
    for mapID, entry in pairs(data.dungeons or {}) do
        local range = entry.range
        local minimum = range and tonumber(range.min)
        local maximum = range and tonumber(range.max)
        if entry.kind == "dungeon" and minimum and maximum
            and tonumber(mapID) ~= excluded and level >= minimum - 3 and level <= maximum + 2 then
            local opportunity = {
                id = "dungeon:" .. mapID, kind = "dungeon", conf = "VC", category = "xp", need = minimum,
                titleText = minimum == maximum
                    and string.format(AR.L.MILE_DUNGEON_ONE, AR.Data:Name(entry) or tostring(mapID), minimum)
                    or string.format(AR.L.MILE_DUNGEON_TITLE, AR.Data:Name(entry) or tostring(mapID), minimum, maximum),
                reasons = {}, icon = ICONS.dungeon,
            }
            if entry.min then opportunity.reasons[1] = { "MILE_DUNGEON_ENTRY", entry.min } end
            if level < minimum then
                opportunity.level = { min = minimum }
            elseif entry.entry then
                opportunity.location = { mapID = entry.entry.m, x = entry.entry.x, y = entry.entry.y }
            end
            result[#result + 1] = opportunity
        end
    end

    table.sort(result, function(a, b)
        if a.need ~= b.need then return a.need < b.need end
        return a.id < b.id
    end)
    return result
end

AR.Engine:Register("milestones", Providers.Milestones, "xp")
