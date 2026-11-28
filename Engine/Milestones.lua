local ADDON, AR = ...

local Providers = AR.Engine.Providers
local QUESTS = { Alliance = { 79008, 79192, 79980, 79974, 79975, 79976 }, Horde = { 79007, 79192, 79980, 79974, 79975, 79976 } }
local WEAPON_CLASS_IDS = { WARRIOR = 1, PALADIN = 2, HUNTER = 3, ROGUE = 4, PRIEST = 5, SHAMAN = 7, MAGE = 8, WARLOCK = 9, DRUID = 11 }
local ICONS = {
    sleepingbag = "Interface\\Icons\\INV_Misc_Bag_09_Blue",
    bagquest = "Interface\\Icons\\INV_Misc_Bag_08",
    weaponquest = "Interface\\Icons\\INV_Sword_04",
    dungeon = "Interface\\Icons\\INV_Misc_Key_03",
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

    for questID, quest in pairs(data.quests or {}) do
        local required = tonumber(quest.req or quest.lvl or 1) or 1
        local status = Providers.ClassQuestState(quest, questID, state, data.quests)
        local classAllowed = (not quest.classes or (class and contains(quest.classes, class)))
            and offeredToSide(data, state, quest)
        if quest.bag and classAllowed and status and required >= level - 8 then
            local location, giver = source(data, state, quest, false)
            local name = questName(data, questID, quest)
            local opportunity = {
                id = "bag:" .. questID, kind = "bagquest", conf = "VC", category = "xp", need = required,
                titleText = string.format(AR.L.MILE_BAG_TITLE, quest.bag, name),
                reasons = { { "MILE_QUEST_LEVEL", quest.lvl or quest.req or 0 } }, icon = ICONS.bagquest,
            }
            if giver then opportunity.reasons[#opportunity.reasons + 1] = { "MILE_GIVER", giver } end
            if status == "blocked" then opportunity.level = { min = required } else opportunity.location = location end
            result[#result + 1] = opportunity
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
