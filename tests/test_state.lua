local mock = dofile("tests/wowmock.lua")
local objectives = {
    { type = "item", text = "Manzanas: 2/5", numRequired = 5, numFulfilled = 2 },
    { type = "item", text = "3/7 Pieles de lobo", numRequired = 7, numFulfilled = 3 },
    { type = "monster", text = "Lobos: 1/4", numRequired = 4, numFulfilled = 1 },
}
local completed = false
C_QuestLog.GetNumQuestLogEntries = function() return 1 end
C_QuestLog.GetInfo = function() return { questID = 42, title = "Suministros", level = 10, isComplete = false } end
C_QuestLog.GetQuestObjectives = function() return objectives end
C_QuestLog.GetTitleForQuestID = function() return "Suministros" end
C_QuestLog.IsQuestFlaggedCompleted = function() return completed end
C_Map = {
    GetBestMapForUnit = function() return nil end,
}
GetRealZoneText = function() return "Interior" end
UnitXP = function() return 25 end
UnitXPMax = function() return 100 end
GetXPExhaustion = function() return 50 end
IsResting = function() return true end
UnitRace = function() return "Humana", "Human" end
GetMoney = function() return 1234 end
issecretvalue = function(value) return value == "secret" end
local auraReads = 0
C_UnitAuras = {
    GetAuraDataByIndex = function(_, index)
        auraReads = auraReads + 1
        if index == 1 then
            return { spellId = 77, name = "Bendición", expirationTime = "secret" }
        end
    end,
}
local AR = mock.loadAddon("AllRounder")
mock.event("PLAYER_LOGIN")
mock.flushTimers()
assert(AR.State.char.level == 10 and AR.State.char.class == "MAGE")
assert(AR.State.char.race == "Human" and AR.State.char.xp == 25 and AR.State.char.money == 1234)
assert(AR.State.loc.mapID == nil and AR.State.loc.x == nil and AR.State.loc.zoneName == "Interior")
assert(AR.State.quests.inLog[42].title == "Suministros")
assert(#AR.State.quests.items == 2)
assert(AR.State.quests.items[1].have == 2 and AR.State.quests.items[1].need == 5)
assert(AR.State.quests.missingByName(" manzanas ") == 3)
assert(AR.State.quests.missingByName("pieles de lobo") == 4)
assert(AR.State.auras[1].spellId == 77 and AR.State.auras[1].expirationTime == nil)
assert(AR.Parse.ObjectiveItemName("2 de 6 Hierbas") == "Hierbas")
assert(AR.Parse.ObjectiveItemName("Hierbas: 2 de 6") == "Hierbas")
assert(AR.Parse.NormalizeName("  HIERBAS   Verdes ") == "hierbas verdes")

completed = true
assert(AR.State.quests.isCompleted(42) == true)
completed = false
assert(AR.State.quests.isCompleted(42) == true)
mock.event("QUEST_TURNED_IN", 42)
mock.flushTimers()
assert(AR.State.quests.isCompleted(42) == false)

local notifications = 0
AR.StateManager:OnChange(function() notifications = notifications + 1 end)
AR.StateManager:Refresh("char")
AR.StateManager:Refresh("loc")
assert(notifications == 0)
mock.flushTimers()
assert(notifications == 1)

local previousAuraReads = auraReads
mock.event("PLAYER_REGEN_DISABLED")
mock.flushTimers()
assert(AR.State.inCombat == true and auraReads == previousAuraReads)
local oldAuras = AR.State.auras
mock.event("UNIT_AURA", "target")
mock.flushTimers()
assert(AR.State.auras == oldAuras)
mock.event("UNIT_AURA", "player")
mock.flushTimers()
assert(AR.State.auras == oldAuras)
mock.event("PLAYER_REGEN_ENABLED")
mock.flushTimers()
assert(AR.State.inCombat == false and AR.State.auras ~= oldAuras)

local reads = auraReads
mock.event("UNIT_AURA", "player")
mock.event("UNIT_AURA", "target")
mock.flushTimers()
assert(auraReads > reads)

local diag = AR.Diag:Run()
assert(diag.state.level == 10 and diag.state.class == "MAGE")
assert(diag.state.mapID == nil and diag.state.quests == 1)
assert(diag.state.missingItems == 2 and diag.state.auras == 1)

local noAPI = mock.loadAddon("NoAPI")
UnitLevel = nil
UnitClass = nil
C_QuestLog = nil
C_Map = nil
C_UnitAuras = nil
mock.event("PLAYER_LOGIN")
mock.flushTimers()
assert(noAPI.State.char.level == nil and noAPI.State.char.class == nil)
assert(next(noAPI.State.quests.inLog) == nil and #noAPI.State.auras == 0)
