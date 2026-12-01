local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local P = AR.Engine.Providers

local known, done = { [1] = true }, { [200] = true }
IsPlayerSpell = function(id) return known[id] == true end
C_QuestLog.IsQuestFlaggedCompleted = function(id) return done[id] == true end
AR.State.spells.isKnown = function(id) return known[id] == true end

local data = {
    npcs = {
        [10] = { name = { en = "Horde trainer" }, side = "H", pos = { { m = 1, x = 0.1, y = 0.1 } } },
        [11] = { name = { en = "Far trainer" }, side = "A", pos = { { m = 5, x = 0.5, y = 0.5 } } },
        [12] = { name = { en = "Near trainer" }, side = "AH", pos = { { m = 2, x = 0.2, y = 0.3 } } },
        [20] = { name = { en = "Giver" }, pos = { { m = 2, x = 0.6, y = 0.6 } } },
    },
    trainers = { MAGE = { 10, 11, 12 } },
    classSpells = { MAGE = {
        { id = 1, lvl = 1, rank = 1, name = { en = "Fireball" } },
        { id = 2, lvl = 4, rank = 2, name = { en = "Fireball" }, cost = 100 },
        { id = 3, lvl = 6, rank = 1, name = { en = "Frost Armor" } },
        { id = 4, lvl = 11, rank = 1, name = { en = "Arcane" }, cost = 500 },
        { id = 5, lvl = 12, name = { en = "Later" } },
        { id = 6, lvl = 2, name = { en = "Dwarf only" }, races = 4 },
    } },
    quests = {
        [100] = { name = { en = "Class quest" }, classes = { "MAGE" }, req = 10, lvl = 10, prevAny = { 200, 201 }, giver = { 20 } },
        [101] = { name = { en = "Needs prev" }, classes = { "MAGE" }, req = 8, prev = { 202 } },
        [102] = { name = { en = "Other race" }, classes = { "MAGE" }, req = 8, races = { 2 } },
        [103] = { name = { en = "Soon" }, classes = { "MAGE" }, req = 12 },
        [104] = { name = { en = "Too far" }, classes = { "MAGE" }, req = 20 },
        [105] = { name = { en = "Excluded" }, classes = { "MAGE" }, req = 5, excl = { 200 } },
        [106] = { name = { en = "Druid" }, classes = { "DRUID" }, req = 5, next = 107 },
        [107] = { name = { en = "Chain step" }, classes = { "MAGE" }, req = 5 },
        [108] = { name = { en = "Chain start" }, classes = { "MAGE" }, req = 5, next = 109 },
        [109] = { name = { en = "Chain next" }, classes = { "MAGE" }, req = 5 },
        [300] = { name = { en = "Turn in" }, turnin = { 20 } },
        [400] = { name = { en = "Blue reward" }, lvl = 9, req = 6, best = 3, giver = { 20 } },
        [401] = { name = { en = "Green reward" }, lvl = 9, req = 6, giver = { 20 } },
        [402] = { name = { en = "Old blue" }, lvl = 3, req = 1, best = 4, giver = { 20 } },
    },
}
local state = {
    char = { class = "MAGE", level = 10, faction = "Alliance", raceID = 1 },
    loc = { mapID = 2 },
    quests = { inLog = { [300] = { title = "Log title", isComplete = true }, [301] = { title = "Open" } } },
}

-- Instructor: el rango 2 de Bola de Fuego y Armadura; el rango 1 ya es conocido; el de nivel 11 queda para después.
local trainer = P.Trainer(state, data)
assert(#trainer == 2)
assert(trainer[1].titleText == string.format(AR.L.NOW_TRAINER, 2))
assert(trainer[1].location.mapID == 2 and trainer[1].location.npc == 12, "PNJ de su facción en su mapa")
local reasons = AR.Engine:FormatReasons(trainer[1])
assert(reasons[1]:find("Fireball, Frost Armor", 1, true))
assert(reasons[2] == string.format(AR.L.NOW_TRAINER_COST_PART, "1p"))
assert(trainer[2].level.min == 11 and trainer[2].titleText == string.format(AR.L.NOW_TRAINER_LATER, 11, 1))
known[2], known[3] = true, true
assert(#P.Trainer(state, data) == 1, "ya aprendido: solo queda lo de nivel 11")

-- Misiones de clase.
local quests = {}
for _, op in ipairs(P.ClassQuests(state, data)) do quests[op.id] = op end
assert(quests["classquest:100"] and quests["classquest:100"].location.npc == 20)
assert(AR.Engine:FormatReasons(quests["classquest:100"])[2] == string.format(AR.L.NOW_QUEST_GIVER, "Giver"))
assert(not quests["classquest:101"], "previa sin hacer")
assert(not quests["classquest:102"], "otra raza")
assert(quests["classquest:103"].level.min == 12, "a pocos niveles: más adelante")
assert(not quests["classquest:104"] and not quests["classquest:105"] and not quests["classquest:106"])
assert(quests["classquest:108"] and not quests["classquest:109"] and not quests["classquest:107"], "cadena sin previas")
done[108] = true
assert(P.ClassQuestState(data.quests[109], 109, state, data.quests) == "available")
done[100] = true
assert(not P.ClassQuestState(data.quests[100], 100, state), "ya hecha")

-- Entregas.
local turnins = P.TurnIns(state, data)
assert(#turnins == 1 and turnins[1].titleText == "Log title" and turnins[1].location.npc == 20)
assert(AR.Engine:FormatReasons(turnins[1])[1] == string.format(AR.L.NOW_TURNIN, "Giver"))

assert(P.Money(12345) == "1o 23p 45c" and P.Money(5) == "5c" and P.Money(20000) == "2o" and P.Money(0) == "0c")

-- Recompensas.
local rewards = P.RewardQuests(state, data)
assert(#rewards == 1 and rewards[1].id == "rewardquest:400" and rewards[1].location.npc == 20)

-- Objetivos del registro con su fuente y el punto más cercano.
data.objectives = { [301] = { i = { { id = 1 }, { id = 2, drop = { 50, 51 }, pct = { [50] = 40 }, vendor = { 20 } } },
    k = { 52 }, o = { 7 } } }
data.spots = {
    [50] = { name = { en = "Wolf" }, pos = { { m = 9, x = 0.5, y = 0.5 } } },
    [51] = { name = { en = "Big wolf" }, pos = { { m = 2, x = 0.9, y = 0.9 }, { m = 3, x = 0.1, y = 0.1 } } },
    [52] = { name = { en = "Boar" }, pos = { { m = 2, x = 0.3, y = 0.3 } } },
    [-7] = { name = { en = "Crate" }, pos = { { m = 2, x = 0.25, y = 0.35 } } },
}
state.loc.x, state.loc.y = 0.2, 0.3
state.quests.objectives = {
    { questID = 301, questTitle = "Open", type = "item", index = 2, itemName = "Wolf Pelt", have = 2, need = 5 },
    { questID = 301, questTitle = "Open", type = "monster", index = 1, text = "Boar slain: 1/8", have = 1, need = 8 },
    { questID = 301, questTitle = "Open", type = "object", index = 1, text = "Crate opened: 0/1", have = 0, need = 1 },
    { questID = 999, questTitle = "Unknown", type = "event", index = 1, text = "Explore", have = 0, need = 1 },
}
local objectives = P.QuestObjectives(state, data)
assert(#objectives == 4)
assert(objectives[1].titleText == string.format(AR.L.NOW_QUEST_ITEM, 3, "Wolf Pelt"))
assert(objectives[1].itemID == 2 and objectives[2].itemID == nil, "solo los objetivos de objeto llevan el id del objeto")
local why = AR.Engine:FormatReasons(objectives[1])
assert(why[1] == string.format(AR.L.NOW_SOURCE_DROP, "Wolf (40 %), Big wolf"))
assert(why[2] == string.format(AR.L.NOW_SOURCE_VENDOR, "Giver"))
assert(why[3] == string.format(AR.L.NOW_QUEST_ITEM_FOR, "Open", 2, 5))
assert(objectives[1].location.mapID == 2 and objectives[1].location.npc == 20, "el más cercano en tu mapa")
assert(objectives[2].titleText == "Boar slain: 1/8" and objectives[2].location.npc == 52)
assert(objectives[3].location.mapID == 2 and objectives[3].location.x == 0.25)
assert(objectives[4].location == nil and AR.Engine:FormatReasons(objectives[4])[1] == AR.L.NOW_SOURCE_UNKNOWN,
    "sin datos: se dice y no hay ruta")

-- Objetos del mundo sin nombre en español: se muestra la zona de su primera posición.
AR.Data.zones[9001] = { name = { es = "Zona del objeto", en = "Object zone" } }
data.spots[-9001] = { name = { en = "Memory of Valor" }, pos = { { m = 9001, x = 0.5, y = 0.5 } } }
data.spots[-9002] = { name = { en = "Loose crate" }, pos = { { m = 9003, x = 0.5, y = 0.5 } } }
data.objectives[999] = { o = { 9001, 9002 }, k = { 52 } }
state.quests.objectives = {
    { questID = 999, questTitle = "Objeto", type = "object", index = 1, text = "Memory: 0/1", have = 0, need = 1 },
    { questID = 999, questTitle = "Objeto", type = "object", index = 2, text = "Crate: 0/1", have = 0, need = 1 },
    { questID = 999, questTitle = "Objeto", type = "monster", index = 1, text = "Boar: 0/8", have = 0, need = 8 },
}
AR.L._active = AR.L._esES
local spanishObjectives = P.QuestObjectives(state, data)
assert(AR.Engine:FormatReasons(spanishObjectives[1])[1]
    == string.format(AR.L.NOW_SOURCE_WHERE, "Zona del objeto"), "sin nombre en español se usa la zona del objeto")
assert(AR.Engine:FormatReasons(spanishObjectives[2])[1]
    == string.format(AR.L.NOW_SOURCE_WHERE, "Loose crate"), "sin zona queda el nombre en inglés")
assert(AR.Engine:FormatReasons(spanishObjectives[3])[1]
    == string.format(AR.L.NOW_SOURCE_WHERE, "Boar"), "los PNJ no cambian por la zona")
AR.L._active = AR.L._enUS
assert(AR.Engine:FormatReasons(P.QuestObjectives(state, data)[1])[1]
    == string.format(AR.L.NOW_SOURCE_WHERE, "Memory of Valor"), "en inglés se usa el nombre en inglés")

-- Bonificaciones y Legado.
local bonus = P.Bonuses({ char = { level = 10, resting = false }, auras = {} })
assert(#bonus == 1 and bonus[1].id == "bonus:camp")
bonus = P.Bonuses({ char = { level = 10, resting = false }, auras = { { spellId = 1229741, expirationTime = 200 } }, now = 100 })
assert(#bonus == 1 and bonus[1].id == "bonus:camp-expiring" and bonus[1].urgent)
bonus = P.Bonuses({ char = { level = 10, resting = true, rested = 150, xpMax = 100 }, auras = {} })
assert(#bonus == 1 and bonus[1].id == "bonus:rested-full")
local legacy = P.Legacy({ char = { level = 22 }, professions = { { name = "Tailoring", skillLine = 197, rank = 140 },
    { name = "Mining", skillLine = 186, rank = 140 } } })
assert(#legacy == 2 and legacy[1].id == "legacy:level:25" and legacy[2].id == "legacy:197:150")

-- Registrados en el motor y puntuados.
local names = {}
for _, provider in ipairs(AR.Engine.providers) do names[provider.name] = true end
assert(names.trainer and names.classquests and names.turnins and names.rewardquests and names.objectives)
assert(names.bonuses and names.legacy)
AR.State.char.class, AR.State.char.level = "MAGE", 10
assert(AR.Engine:Score({ kind = "turnin", conf = "CJ" }, {}) > AR.Engine:Score({ kind = "classquest", conf = "VC" }, {}))
print("test_providers: ok")
