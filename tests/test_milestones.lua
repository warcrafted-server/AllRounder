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

-- Bolsa al final de una cadena: el hito apunta al paso que toca.
local chain = {
    quests = {
        [9001] = { name = { en = "Chain first" }, lvl = 10, giver = { 13 } },
        [9002] = { name = { en = "Chain second" }, lvl = 10, req = 10, prevAny = { 9001 }, giver = { 14 }, turnin = { 15 } },
        [9003] = { name = { en = "Chain bag" }, lvl = 12, bag = 18, prevAny = { 9002 }, giver = { 14 }, turnin = { 15 } },
    },
    npcs = {
        [13] = { name = { en = "First giver" }, pos = { { m = 1, x = 0.1, y = 0.1 } } },
        [14] = { name = { en = "Second giver" }, pos = { { m = 2, x = 0.2, y = 0.2 } } },
        [15] = { name = { en = "Second turn-in" }, pos = { { m = 3, x = 0.3, y = 0.3 } } },
    },
}
local chainState = { char = { level = 12, class = "MAGE", faction = "Alliance" }, loc = { mapID = 1 },
    quests = { inLog = {} } }
local bag = byID(AR.Engine.Providers.Milestones(chainState, chain), "bag:9003")
assert(bag and bag.location.mapID == 1 and bag.need == 10, "la cadena empieza en el primer paso")
assert(bag.reasons[#bag.reasons][1] == "MILE_BAG_STEP" and bag.reasons[#bag.reasons][2] == "Chain first")
completed[9001] = true
bag = byID(AR.Engine.Providers.Milestones(chainState, chain), "bag:9003")
assert(bag and bag.location.mapID == 2, "con el primer paso hecho apunta al segundo")
chainState.quests.inLog[9002] = { isComplete = false }
bag = byID(AR.Engine.Providers.Milestones(chainState, chain), "bag:9003")
assert(bag and bag.location.mapID == 3, "con el paso en el registro apunta a su entrega")
assert(bag.reasons[#bag.reasons][1] == "MILE_BAG_STEP_LOG")
chainState.quests.inLog[9002] = nil
completed[9001] = nil

-- Un paso del que solo se sabe el nombre no adelanta la bolsa: vale el nivel de su misión.
chain.quests[9001].lvl, chain.quests[9003].lvl = nil, 51
assert(not byID(AR.Engine.Providers.Milestones(chainState, chain), "bag:9003"), "bolsa de nivel 51 en un personaje de nivel bajo")
chain.quests[9001].lvl, chain.quests[9003].lvl = 10, 12

-- Bolsa de vendedor con reputación.
local vendorNPC = 9004
AR.Data.bagVendors = { [9001] = { slots = 18, npc = vendorNPC, faction = 9005,
    factionName = { es = "Facción", en = "Faction" }, rep = 9000, cost = { item = 9006, n = 15 },
    lvl = 56, name = { es = "Bolsa de prueba", en = "Test bag" } } }
local repValue, standingID = 3000, 5
GetFactionInfoByID = function(id)
    if id ~= 9005 then return nil end
    return "Faction", "", standingID, 0, 3000, repValue
end
C_Item.GetItemNameByID = function(id) if id == 9006 then return "Skin" end end
local vendorData = { quests = {}, npcs = { [vendorNPC] = { name = { en = "Bag vendor" }, pos = { { m = 1, x = 0.5, y = 0.5 } } } } }
local vendorState = { char = { level = 56, class = "MAGE", faction = "Alliance" }, loc = { mapID = 1 },
    quests = { inLog = {} } }
local opportunity = byID(AR.Engine.Providers.Milestones(vendorState, vendorData), "bagvendor:9001")
assert(opportunity and not opportunity.location, "sin reputación no hay ubicación")
assert(opportunity.reasons[1][1] == "MILE_BAGVENDOR_REP" and opportunity.reasons[1][2] == "Honored"
    and opportunity.reasons[1][3] == "Faction" and opportunity.reasons[1][4] == "Friendly")
assert(opportunity.reasons[2][1] == "MILE_BAGVENDOR_COST" and opportunity.reasons[2][2] == 15
    and opportunity.reasons[2][3] == "Skin")
assert(opportunity.titleText == string.format(AR.L.MILE_BAGVENDOR_TITLE, 18, "Test bag"))
repValue, standingID = 9000, 6
opportunity = byID(AR.Engine.Providers.Milestones(vendorState, vendorData), "bagvendor:9001")
assert(opportunity and opportunity.location.npc == vendorNPC, "con reputación lleva al vendedor")
assert(opportunity.reasons[1][1] == "MILE_BAGVENDOR_READY" and opportunity.reasons[1][2] == "Bag vendor")
GetItemCount = function() return 1 end
assert(not byID(AR.Engine.Providers.Milestones(vendorState, vendorData), "bagvendor:9001"), "con la bolsa ya no aparece")
GetItemCount = function() return 0 end
GetInventoryItemID = function(_, slot) if slot == 22 then return 9001 end end
assert(not byID(AR.Engine.Providers.Milestones(vendorState, vendorData), "bagvendor:9001"), "equipada, tampoco")
GetInventoryItemID = function() return nil end
vendorState.char.level = 53
assert(not byID(AR.Engine.Providers.Milestones(vendorState, vendorData), "bagvendor:9001"), "por debajo de lvl - 2")
vendorState.char.level = 54
assert(byID(AR.Engine.Providers.Milestones(vendorState, vendorData), "bagvendor:9001"))

