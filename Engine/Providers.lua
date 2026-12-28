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

Providers.RaceAllowed = raceAllowed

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

-- Regla de Forever: un rango mantiene todo su poder 17 niveles; después pierde un 5 % por nivel (mínimo 10 %).
function Providers.RankBonus(rankLevel, level)
    local extra = (tonumber(level) or 0) - (tonumber(rankLevel) or 0) - 17
    if extra <= 0 then return 100 end
    return math.max(10, 100 - 5 * extra)
end

function Providers.Money(copper)
    copper = tonumber(copper) or 0
    local gold, silver, rest = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
    local parts = {}
    if gold > 0 then parts[#parts + 1] = string.format(AR.L.MONEY_GOLD, gold) end
    if silver > 0 then parts[#parts + 1] = string.format(AR.L.MONEY_SILVER, silver) end
    if rest > 0 or #parts == 0 then parts[#parts + 1] = string.format(AR.L.MONEY_COPPER, rest) end
    return table.concat(parts, " ")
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
    -- Los datos traen algún hechizo dos veces, con y sin precio: queda uno, el que lo tiene.
    local result, seen = {}, {}
    for _, spell in ipairs(spells) do
        local name = AR.Data:Name(spell) or spell.id
        local matches = level and spell.lvl == level or (not level and spell.lvl <= (state.char.level or 0))
        if matches and isKnown(spell.id) == false and (spell.rank or 1) > (best[name] or 0)
            and raceAllowed(spell.races, state.char.raceID) then
            local key = name .. "#" .. (spell.rank or 1)
            if not seen[key] then
                seen[key] = #result + 1
                result[seen[key]] = spell
            elseif spell.cost and not result[seen[key]].cost then
                result[seen[key]] = spell
            end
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
        -- Con guía de tu rama, lo primero es cuántos convienen y cuántos no; la lista la pinta la ficha.
        local worth, skip, worthCost, skipCost = 0, 0, 0, 0
        for _, spell in ipairs(now) do
            local advice = AR.UI and AR.UI.TrainAdvice and AR.UI.TrainAdvice(spell.id)
            if advice == "skip" then skip, skipCost = skip + 1, skipCost + (spell.cost or 0)
            else worth, worthCost = worth + 1, worthCost + (spell.cost or 0) end
        end
        if skip > 0 then
            reasons = { { "NOW_TRAINER_SKIP", worth, Providers.Money(worthCost), skip, Providers.Money(skipCost) } }
        end
        local where = npcName(data, location, trainers)
        if where then reasons[#reasons + 1] = { "NOW_TRAINER_WHERE", where } end
        result[#result + 1] = {
            id = "trainer:" .. class .. ":" .. level, kind = "trainer", conf = "VC", category = "xp",
            titleText = string.format(AR.L.NOW_TRAINER, #now), reasons = reasons, location = location,
            icon = TRAINER_ICON, spells = now,
        }
    end
    for upcoming = level + 1, math.min(level + 2, 60) do
        local later = Providers.TrainableSpells(data, state, upcoming)
        if #later > 0 then
            result[#result + 1] = {
                id = "trainer:" .. class .. ":" .. upcoming, kind = "trainer", conf = "VC", category = "xp",
                titleText = string.format(AR.L.NOW_TRAINER_LATER, upcoming, #later),
                reasons = { { "NOW_TRAINER_SPELLS", spellList(later) } }, level = { min = upcoming }, icon = TRAINER_ICON,
                spells = later,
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
        for id, quest in AR.DataPairs(quests or {}) do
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
    for questID, quest in AR.DataPairs(data.quests or {}) do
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
                    level = status == "blocked" and { min = quest.req or quest.lvl } or nil, icon = QUEST_ICON, questID = questID,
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
        return not quest.classes and not quest.bag and not quest.weapons and (quest.best or 0) >= 3 and (quest.lvl or quest.req or 0) >= level - 5
            and (quest.giver ~= nil)
    end, "NOW_REWARD_QUEST")
end

-- Punto de una lista de lugares (AR.Data.spots o npcs): en el mapa del jugador, el más cercano; si no, el primero.
local function nearest(points, state)
    local loc = state.loc or {}
    local best, bestDistance, fallback
    for _, point in ipairs(points) do
        fallback = fallback or point
        if loc.mapID and point.mapID == loc.mapID then
            local distance = loc.x and loc.y and ((point.x - loc.x) ^ 2 + (point.y - loc.y) ^ 2) or 0
            if not bestDistance or distance < bestDistance then
                best, bestDistance = point, distance
            end
        end
    end
    return best or fallback
end

local function placesOf(data, ids, negative, points)
    for _, id in ipairs(ids or {}) do
        local spot = data.spots and data.spots[negative and -id or id]
        local npc = not negative and data.npcs and data.npcs[id]
        for _, pos in ipairs(spot and spot.pos or npc and npc.pos or {}) do
            points[#points + 1] = { mapID = pos.m, x = pos.x, y = pos.y, npc = id, negative = negative }
        end
    end
    return points
end

-- Reutilizables por otros motores (fuentes, rutas): mismo comportamiento que aquí dentro.
Providers.Nearest = nearest
Providers.PlacesOf = placesOf

local function placeName(data, id, negative)
    local entry = data.spots and data.spots[negative and -id or id] or (not negative and data.npcs and data.npcs[id])
    if not entry then return nil end
    if negative and AR.L._active == AR.L._esES and not (entry.name and entry.name.es) then
        local pos = entry.pos and entry.pos[1]
        local zone = pos and AR.Data.zones and AR.Data.zones[pos.m]
        local zoneName = zone and AR.Data:Name(zone)
        if zoneName then return zoneName end
    end
    return AR.Data:Name(entry) or nil
end

local function sourceNames(data, ids, pct, negative)
    local names = {}
    for index = 1, math.min(3, #(ids or {})) do
        local id = ids[index]
        local name = placeName(data, id, negative)
        if name then
            local rate = pct and pct[id]
            names[#names + 1] = rate and string.format("%s (%s %%)", name, rate) or name
        end
    end
    return table.concat(names, ", ")
end

-- Objetivos sin cumplir de las misiones del registro, con de dónde sale cada cosa y la ruta al sitio más cercano.
function Providers.QuestObjectives(state, data)
    local result = {}
    for _, objective in ipairs(state.quests and state.quests.objectives or {}) do
        local known = data.objectives and data.objectives[objective.questID] or {}
        local reasons = {}
        local points, sources = {}, {}
        local title, itemID
        local function addSources(kind, ids, pct)
            for _, id in ipairs(ids or {}) do sources[#sources + 1] = { kind = kind, id = id, pct = pct and pct[id] } end
        end
        if objective.type == "item" then
            local item = known.i and known.i[objective.index] or {}
            itemID = tonumber(item.id) or nil
            local missing = (objective.need or 1) - (objective.have or 0)
            title = string.format(AR.L.NOW_QUEST_ITEM, missing, objective.itemName or objective.text or "?")
            if item.drop and #item.drop > 0 then
                reasons[#reasons + 1] = { "NOW_SOURCE_DROP", sourceNames(data, item.drop, item.pct) }
                placesOf(data, item.drop, false, points)
                addSources("kill", item.drop, item.pct)
            end
            if item.obj and #item.obj > 0 then
                reasons[#reasons + 1] = { "NOW_SOURCE_OBJECT", sourceNames(data, item.obj, nil, true) }
                placesOf(data, item.obj, true, points)
                addSources("object", item.obj)
            end
            if item.vendor and #item.vendor > 0 then
                reasons[#reasons + 1] = { "NOW_SOURCE_VENDOR", sourceNames(data, item.vendor) }
                placesOf(data, item.vendor, false, points)
                addSources("vendor", item.vendor)
            end
        else
            title = objective.text or "?"
            local list = objective.type == "monster" and known.k or objective.type == "object" and known.o or nil
            local id = list and list[objective.index]
            if id then
                local negative = objective.type == "object"
                local name = placeName(data, id, negative)
                if name then reasons[#reasons + 1] = { "NOW_SOURCE_WHERE", name } end
                placesOf(data, { id }, negative, points)
                addSources(negative and "object" or "kill", { id })
            end
        end
        -- La fuente va primero: es lo que la lista muestra bajo el título.
        if #reasons == 0 then reasons[1] = { "NOW_SOURCE_UNKNOWN" } end
        reasons[#reasons + 1] = { "NOW_QUEST_ITEM_FOR", objective.questTitle or tostring(objective.questID),
            objective.have or 0, objective.need or 1 }
        result[#result + 1] = {
            id = "objective:" .. objective.questID .. ":" .. objective.type .. ":" .. objective.index,
            kind = "objective", conf = "CJ", category = "xp", titleText = title, reasons = reasons,
            location = nearest(points, state), icon = QUEST_ICON, itemID = itemID,
            questID = objective.questID, have = objective.have or 0, need = objective.need or 1,
            sources = sources, points = points,
        }
    end
    return result
end

-- Bonificaciones de XP de Forever (como en Lorewake): campamento y descanso lleno.
local CAMP_SPELL = 1229741
local CAMP_WARNING = 300

function Providers.Bonuses(state)
    local char, result = state.char or {}, {}
    local camp
    for _, aura in ipairs(state.auras or {}) do
        if aura.spellId == CAMP_SPELL then camp = aura end
    end
    local now = state.now or (GetTime and GetTime())
    if camp and camp.expirationTime and now and camp.expirationTime > 0 then
        local remaining = camp.expirationTime - now
        if remaining > 0 and remaining < CAMP_WARNING then
            result[#result + 1] = { id = "bonus:camp-expiring", kind = "bonus", conf = "CJ", category = "xp",
                urgent = true, titleText = AR.L.NOW_CAMP_EXPIRING,
                reasons = { { "NOW_EXPIRES_IN", math.ceil(remaining / 60) } } }
        end
    elseif not camp and (char.level or 0) >= 5 and char.resting == false and not state.inCombat then
        result[#result + 1] = { id = "bonus:camp", kind = "bonus", conf = "FF", category = "xp",
            titleText = AR.L.NOW_CAMP, reasons = { { "NOW_CAMP_REASON" } } }
    end
    if char.resting == true and char.rested and char.xpMax and char.rested >= 1.5 * char.xpMax * 0.95 then
        result[#result + 1] = { id = "bonus:rested-full", kind = "bonus", conf = "FF", category = "xp",
            titleText = AR.L.NOW_RESTED_FULL, reasons = { { "NOW_RESTED_FULL_REASON" } } }
    end
    return result
end

-- Hitos del Legado por nivel; los de profesiones no son cosa de este addon.
local LEGACY_LEVELS = { 25, 45, 60 }

function Providers.Legacy(state)
    local result, level = {}, tonumber(state.char and state.char.level) or 0
    for _, target in ipairs(LEGACY_LEVELS) do
        if level >= target - 4 and level < target then
            result[#result + 1] = { id = "legacy:level:" .. target, kind = "legacy", conf = "FF", category = "legacy",
                titleText = string.format(AR.L.NOW_LEGACY_LEVEL, target),
                reasons = { { "NOW_LEGACY_LEVELS_LEFT", target - level } } }
        end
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
                icon = TURNIN_ICON, questID = questID,
            }
        end
    end
    return result
end

AR.Engine:Register("trainer", Providers.Trainer, "xp")
AR.Engine:Register("classquests", Providers.ClassQuests, "xp")
AR.Engine:Register("turnins", Providers.TurnIns, "xp")
AR.Engine:Register("rewardquests", Providers.RewardQuests, "xp")
AR.Engine:Register("objectives", Providers.QuestObjectives, "xp")
AR.Engine:Register("bonuses", Providers.Bonuses, "xp")
AR.Engine:Register("legacy", Providers.Legacy, "legacy")
