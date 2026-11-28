local ADDON, AR = ...

-- Proveedores de la pestaña Ahora a partir de AR.Data (docs/DATOS.md): instructor, misiones de clase y entregas.
local Providers = {}
AR.Engine.Providers = Providers

local SIDES = { Alliance = "A", Horde = "H" }
local TRAINER_ICON = "Interface\\Icons\\INV_Misc_Book_09"
local QUEST_ICON = "Interface\\GossipFrame\\AvailableQuestIcon"
local TURNIN_ICON = "Interface\\GossipFrame\\ActiveQuestIcon"
local CLASS_QUEST_AHEAD = 3

local function completed(questID)
    local fn = C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted or _G.IsQuestFlaggedCompleted
    if type(fn) ~= "function" then return false end
    local ok, value = pcall(fn, questID)
    return ok and value == true
end

local function contains(list, value)
    for _, item in ipairs(list or {}) do
        if item == value then return true end
    end
    return false
end

local function allowedSide(npc, side)
    return not side or not npc.side or npc.side == "AH" or npc.side == side
end

local function raceAllowed(mask, raceID)
    if not mask or not raceID then return true end
    return math.floor(mask / 2 ^ (raceID - 1)) % 2 == 1
end

-- Punto más útil de una lista de PNJ: primero en el mapa del jugador; si no, el primero de su facción.
function Providers.NpcLocation(data, ids, state)
    local npcs = data.npcs or {}
    local side = SIDES[state.char and state.char.faction or ""]
    local mapID = state.loc and state.loc.mapID
    local fallback
    for _, id in ipairs(ids or {}) do
        local npc = npcs[id]
        if npc and allowedSide(npc, side) then
            for _, pos in ipairs(npc.pos or {}) do
                local found = { mapID = pos.m, x = pos.x, y = pos.y, npc = id }
                if mapID and pos.m == mapID then return found end
                fallback = fallback or found
            end
        end
    end
    return fallback
end

local function npcName(data, location, ids)
    local id = location and location.npc or (ids and ids[1])
    local npc = id and data.npcs and data.npcs[id]
    return npc and AR.Data:Name(npc) or nil
end

function Providers.Money(copper)
    copper = tonumber(copper) or 0
    local gold, silver, rest = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
    if gold > 0 then return string.format("%do %dp %dc", gold, silver, rest) end
    if silver > 0 then return string.format("%dp %dc", silver, rest) end
    return string.format("%dc", rest)
end

-- Hechizos de la clase que el jugador puede aprender ya (o en un nivel concreto) y aún no conoce.
-- Un rango inferior no cuenta si ya conoce uno superior del mismo hechizo.
function Providers.TrainableSpells(data, state, level)
    local class = state.char and state.char.class
    local spells = class and data.classSpells and data.classSpells[class]
    local isKnown = AR.State.spells and AR.State.spells.isKnown
    if type(spells) ~= "table" or type(isKnown) ~= "function" then return {} end
    local best = {}
    for _, spell in ipairs(spells) do
        if isKnown(spell.id) == true then
            local name = AR.Data:Name(spell) or spell.id
            best[name] = math.max(best[name] or 0, spell.rank or 1)
        end
    end
    local result = {}
    for _, spell in ipairs(spells) do
        local name = AR.Data:Name(spell) or spell.id
        local matches = level and spell.lvl == level or (not level and spell.lvl <= (state.char.level or 0))
        if matches and isKnown(spell.id) == false and (spell.rank or 1) > (best[name] or 0)
            and raceAllowed(spell.races, state.char.raceID) then
            result[#result + 1] = spell
        end
    end
    return result
end

local function spellList(spells)
    local names = {}
    for index = 1, math.min(4, #spells) do
        names[#names + 1] = AR.Data:Name(spells[index]) or tostring(spells[index].id)
    end
    if #spells > 4 then names[#names + 1] = "…" end
    return table.concat(names, ", ")
end

function Providers.Trainer(state, data)
    local level = state.char and tonumber(state.char.level)
    local class = state.char and state.char.class
    if not level or not class then return {} end
    local result = {}
    local trainers = data.trainers and data.trainers[class]
    local location = Providers.NpcLocation(data, trainers, state)
    local now = Providers.TrainableSpells(data, state)
    if #now > 0 then
        local cost, known = 0, true
        for _, spell in ipairs(now) do
            if spell.cost then cost = cost + spell.cost else known = false end
        end
        local reasons = { { "NOW_TRAINER_SPELLS", spellList(now) } }
        if cost > 0 then
            reasons[#reasons + 1] = { known and "NOW_TRAINER_COST" or "NOW_TRAINER_COST_PART", Providers.Money(cost) }
        end
        local where = npcName(data, location, trainers)
        if where then reasons[#reasons + 1] = { "NOW_TRAINER_WHERE", where } end
        result[#result + 1] = {
            id = "trainer:" .. class .. ":" .. level, kind = "trainer", conf = "VC", category = "xp",
            titleText = string.format(AR.L.NOW_TRAINER, #now), reasons = reasons, location = location,
            icon = TRAINER_ICON,
        }
    end
    for upcoming = level + 1, math.min(level + 2, 60) do
        local later = Providers.TrainableSpells(data, state, upcoming)
        if #later > 0 then
            result[#result + 1] = {
                id = "trainer:" .. class .. ":" .. upcoming, kind = "trainer", conf = "VC", category = "xp",
                titleText = string.format(AR.L.NOW_TRAINER_LATER, upcoming, #later),
                reasons = { { "NOW_TRAINER_SPELLS", spellList(later) } }, level = { min = upcoming }, icon = TRAINER_ICON,
            }
            break
        end
    end
    return result
end

-- Misiones cuya siguiente es cada una: si una cadena no trae previas, basta con que esté hecha alguna de estas.
local chainIndex, chainSource
local function chainPrevious(quests)
    if chainSource ~= quests then
        chainIndex, chainSource = {}, quests
        for id, quest in pairs(quests or {}) do
            if quest.next then
                chainIndex[quest.next] = chainIndex[quest.next] or {}
                table.insert(chainIndex[quest.next], id)
            end
        end
    end
    return chainIndex
end

-- Disponible si es de su clase y raza, no está hecha ni en el registro, y se cumplen previas y excluyentes.
function Providers.ClassQuestState(quest, questID, state, quests)
    local inLog = state.quests and state.quests.inLog or {}
    if inLog[questID] or completed(questID) then return nil end
    if quest.races and state.char.raceID and not contains(quest.races, state.char.raceID) then return nil end
    for _, other in ipairs(quest.excl or {}) do
        if completed(other) or inLog[other] then return nil end
    end
    for _, other in ipairs(quest.prev or {}) do
        if not completed(other) then return nil end
    end
    local anyOf = quest.prevAny or (not quest.prev and quests and chainPrevious(quests)[questID])
    if anyOf then
        local any = false
        for _, other in ipairs(anyOf) do
            if completed(other) then any = true break end
        end
        if not any then return nil end
    end
    local level = state.char.level or 0
    local required = quest.req or quest.lvl or 1
    if required > level then
        return required <= level + CLASS_QUEST_AHEAD and "blocked" or nil
    end
    return "available"
end

local function questOpportunities(state, data, kind, accept, reasonKey)
    local result = {}
    for questID, quest in pairs(data.quests or {}) do
        if accept(quest) then
            local status = Providers.ClassQuestState(quest, questID, state, data.quests)
            if status then
                local location = Providers.NpcLocation(data, quest.giver, state)
                local reasons = { { reasonKey, quest.lvl or quest.req or 0 } }
                local giver = npcName(data, location, quest.giver)
                if giver then reasons[#reasons + 1] = { "NOW_QUEST_GIVER", giver } end
                result[#result + 1] = {
                    id = kind .. ":" .. questID, kind = kind, conf = "VC", category = "xp",
                    titleText = AR.Data:Name(quest) or tostring(questID), reasons = reasons, location = location,
                    level = status == "blocked" and { min = quest.req or quest.lvl } or nil, icon = QUEST_ICON,
                }
            end
        end
    end
    return result
end

function Providers.ClassQuests(state, data)
    local class = state.char and state.char.class
    if not class or not state.char.level then return {} end
    return questOpportunities(state, data, "classquest", function(quest)
        return contains(quest.classes, class)
    end, "NOW_CLASS_QUEST")
end

-- Misiones sin clase con recompensa azul o mejor, solo hasta 5 niveles por debajo del jugador.
function Providers.RewardQuests(state, data)
    local level = state.char and tonumber(state.char.level)
    if not level then return {} end
    return questOpportunities(state, data, "rewardquest", function(quest)
        return not quest.classes and (quest.best or 0) >= 3 and (quest.lvl or quest.req or 0) >= level - 5
            and (quest.giver ~= nil)
    end, "NOW_REWARD_QUEST")
end

-- Objetos que faltan para misiones del registro (sin ubicación: no hay datos de dónde caen).
function Providers.QuestItems(state)
    local result = {}
    for _, item in ipairs(state.quests and state.quests.items or {}) do
        result[#result + 1] = {
            id = "questitem:" .. tostring(item.questID) .. ":" .. tostring(item.name), kind = "questitem", conf = "CJ",
            category = "xp", titleText = string.format(AR.L.NOW_QUEST_ITEM, item.missing, item.name),
            reasons = { { "NOW_QUEST_ITEM_FOR", item.questTitle or tostring(item.questID), item.have, item.need } },
            icon = QUEST_ICON,
        }
    end
    return result
end

function Providers.TurnIns(state, data)
    local result = {}
    for questID, entry in pairs(state.quests and state.quests.inLog or {}) do
        if entry.isComplete then
            local quest = data.quests and data.quests[questID] or {}
            local location = Providers.NpcLocation(data, quest.turnin, state)
            local who = npcName(data, location, quest.turnin)
            result[#result + 1] = {
                id = "turnin:" .. questID, kind = "turnin", conf = "CJ", category = "xp",
                titleText = entry.title or AR.Data:Name(quest) or tostring(questID),
                reasons = { who and { "NOW_TURNIN", who } or { "NOW_TURNIN_ANY" } }, location = location,
                icon = TURNIN_ICON,
            }
        end
    end
    return result
end

AR.Engine:Register("trainer", Providers.Trainer, "xp")
AR.Engine:Register("classquests", Providers.ClassQuests, "xp")
AR.Engine:Register("turnins", Providers.TurnIns, "xp")
AR.Engine:Register("rewardquests", Providers.RewardQuests, "xp")
AR.Engine:Register("questitems", Providers.QuestItems, "xp")
