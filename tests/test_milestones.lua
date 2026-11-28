local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")

local completed = {}
C_QuestLog.IsQuestFlaggedCompleted = function(id) return completed[id] == true end
local data = {
    quests = {
        [79008] = { name = { en = "Alliance sleep" }, giver = { 10 }, turnin = { 11 } },
        [79007] = { name = { en = "Horde sleep" }, giver = { 10 } },
        [79192] = { name = { en = "Next sleep" } },
        [101] = { name = { en = "Bag quest" }, req = 10, lvl = 12, bag = 12, giver = { 10 }, best = 3 },
        [102] = { name = { en = "Blocked bag" }, req = 14, lvl = 14, bag = 14 },
        [103] = { name = { en = "Weapon quest" }, req = 11, lvl = 15, weapons = { { id = 500, name = { en = "Blue sword" }, classes = 128 } }, best = 3, giver = { 10 } },
        [104] = { name = { en = "Warrior weapon" }, req = 11, weapons = { { id = 501, name = { en = "Axe" }, classes = 1 } } },
        [105] = { name = { en = "Bag reward quest" }, req = 11, bag = 10, weapons = { { id = 502, classes = 128 } }, best = 3, giver = { 10 } },
    },
    npcs = { [10] = { name = { en = "Quest giver" }, pos = { { m = 1, x = 0.2, y = 0.3 } } },
        [11] = { name = { en = "Turn-in" }, pos = { { m = 2, x = 0.4, y = 0.5 } } } },
    objects = { [20] = { name = { en = "Quest object" }, pos = { { m = 1, x = 0.8, y = 0.8 } } } },
    dungeons = {
        [34] = { kind = "dungeon", name = { en = "Faction dungeon" }, range = { min = 14, max = 18 }, min = 10, entry = { m = 1, x = 0.5, y = 0.5 } },
        [389] = { kind = "dungeon", name = { en = "Other faction dungeon" }, range = { min = 16, max = 24 }, entry = { m = 1, x = 0.1, y = 0.1 } },
        [36] = { kind = "dungeon", name = { en = "Dungeon" }, range = { min = 20, max = 24 }, min = 10 },
        [249] = { kind = "raid", name = { en = "Raid" }, range = { min = 20, max = 24 } },
    },
}
local state = { char = { faction = "Alliance", class = "MAGE", level = 12 }, loc = { mapID = 1 }, quests = { inLog = {} } }

local function byID(list, id)
    for _, op in ipairs(list) do if op.id == id then return op end end
end

local milestones = AR.Engine.Providers.Milestones(state, data)
local sleeping = byID(milestones, "sleepingbag:79008")
assert(sleeping and sleeping.level.min == 14 and sleeping.need == 14 and not sleeping.location)
assert(byID(milestones, "bag:101").location.mapID == 1)
assert(byID(milestones, "bag:102").level.min == 14 and not byID(milestones, "bag:102").location)
assert(byID(milestones, "weapon:103") and not byID(milestones, "weapon:104"))
assert(not byID(milestones, "weapon:105"), "una misión de bolsa no debe duplicarse como arma")
assert(not byID(milestones, "dungeon:389"), "Alianza excluye Sima Ígnea")
assert(byID(milestones, "dungeon:34") and not byID(milestones, "dungeon:36"), "se filtra por rango")
assert(not byID(milestones, "dungeon:249"), "no se incluyen bandas")
for i = 2, #milestones do
    assert(milestones[i - 1].need < milestones[i].need or
        (milestones[i - 1].need == milestones[i].need and milestones[i - 1].id < milestones[i].id))
end

state.char.level = 14
state.quests.inLog[79008] = { isComplete = false }
milestones = AR.Engine.Providers.Milestones(state, data)
sleeping = byID(milestones, "sleepingbag:79008")
assert(sleeping and sleeping.location.mapID == 2, "usa la entrega de una misión en el registro")

state.char.faction = "Horde"
state.char.level = 12
assert(byID(AR.Engine.Providers.Milestones(state, data), "sleepingbag:79007"))
state.char.faction = "Alliance"
completed[79008] = true
assert(byID(AR.Engine.Providers.Milestones(state, data), "sleepingbag:79192"))

state.char.faction = "Horde"
state.char.level = 20
milestones = AR.Engine.Providers.Milestones(state, data)
assert(not byID(milestones, "dungeon:34") and byID(milestones, "dungeon:389"), "Horda excluye Mazmorras de Ventormenta")

local rewards = AR.Engine.Providers.RewardQuests(state, data)
assert(not byID(rewards, "rewardquest:101") and not byID(rewards, "rewardquest:103") and not byID(rewards, "rewardquest:105"))

-- Una misión cuyo dador es del bando contrario no se ofrece; una mazmorra de un solo nivel no dice «13-13».
local only = { npcs = { [1] = { side = "H" } }, quests = { [900] = { name = { en = "Enemy" }, req = 10, bag = 10, giver = { 1 } } },
    dungeons = { [2] = { name = { en = "Hall" }, kind = "dungeon", range = { min = 13, max = 13 } } } }
local result = AR.Engine.Providers.Milestones({ char = { level = 12, class = "DRUID", faction = "Alliance" },
    quests = { inLog = {} } }, only)
for _, op in ipairs(result) do
    assert(op.id ~= "bag:900", "dador del bando contrario")
    if op.id == "dungeon:2" then assert(op.titleText == string.format(AR.L.MILE_DUNGEON_ONE, "Hall", 13)) end
end

