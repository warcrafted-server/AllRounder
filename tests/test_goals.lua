local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local Goals = AR.Goals

local LINK = "|cffffffff|Hitem:9001:0:0:0:0:0:0:0|h[Test Potion]|h|r"
local function messagesWith(needle)
    local count = 0
    for _, message in ipairs(DEFAULT_CHAT_FRAME.messages) do
        if message:find(needle, 1, true) then count = count + 1 end
    end
    return count
end

-- Datos falsos de los cuatro grupos para el objeto 9001.
AR.State.loc = { mapID = 2, x = 0.5, y = 0.5 }
AR.Data.itemSources = {
    [9001] = {
        name = { es = "Poción de prueba", en = "Test Potion" },
        drop = { 9101, 9102 },
        pct = { [9101] = 5, [9102] = 40 },
        seen = { 9101 },
        vendor = { 9201 },
        obj = { 9301 },
    },
}
AR.Data.npcs = {
    [9101] = { name = { en = "Observed dropper" }, side = "A" },
    [9102] = { name = { en = "Frequent dropper" }, side = "A" },
    [9201] = { name = { en = "Test vendor" }, side = "A" },
}
AR.Data.vendors = { [9201] = { items = { { i = 9001, p = 1500 } } } }
AR.Data.nodes = { [9301] = { name = { en = "Test node" }, skill = 186, maps = { 2, 3 } } }
AR.Data.professionRecipes = { [171] = { { id = 9401, min = 1, item = 9001, name = { en = "Test recipe" } } } }

-- Parse: enlace (mayúsculas y espacios), item:ID, número y nombre, con la cantidad al final.
local itemID, count, errorKey = Goals:Parse(LINK)
assert(itemID == 9001 and count == 1, "el enlace se reconoce")
itemID, count = Goals:Parse(LINK .. " 5")
assert(itemID == 9001 and count == 5, "la cantidad va tras el enlace")
itemID, count = Goals:Parse("item:9001 5")
assert(itemID == 9001 and count == 5)
itemID, count = Goals:Parse("9001")
assert(itemID == 9001 and count == 1)
itemID, count = Goals:Parse("9001 3")
assert(itemID == 9001 and count == 3)
itemID, count = Goals:Parse("Test Potion")
assert(itemID == 9001 and count == 1, "el nombre se busca en los datos")
itemID, count = Goals:Parse("test potion 3")
assert(itemID == 9001 and count == 3, "mayúsculas y cantidad tras el nombre")
itemID, count = Goals:Parse("Poción de prueba")
assert(itemID == 9001 and count == 1, "también en español")
itemID, count, errorKey = Goals:Parse("item:9001 0")
assert(itemID == nil and errorKey == "GOAL_AMOUNT", "la cantidad 0 no vale")
itemID, count, errorKey = Goals:Parse("item:9001 -2")
assert(itemID == nil and errorKey == "GOAL_AMOUNT", "la cantidad negativa no vale")
itemID, count, errorKey = Goals:Parse("item:9001 x")
assert(itemID == nil and errorKey == "GOAL_AMOUNT", "la cantidad no numérica no vale")
itemID, count, errorKey = Goals:Parse("objeto que no existe")
assert(itemID == nil and errorKey == "GOAL_PARSE", "un objeto desconocido no se inventa")
itemID, count, errorKey = Goals:Parse("")
assert(itemID == nil and errorKey == "GOAL_PARSE")

-- Add, List y Remove con lo que llevas en las bolsas.
local counts = {}
GetItemCount = function(item) return counts[item] or 0 end
assert(Goals:Add(9001, 5) == true)
assert(#AllRounderCharDB.goals == 1 and AllRounderCharDB.goals[1].item == 9001)
assert(AllRounderCharDB.goals[1].count == 5)
local list = Goals:List()
assert(#list == 1 and list[1].name == "Test Potion" and list[1].count == 5)
assert(list[1].have == 0 and list[1].done == false)
counts[9001] = 3
list = Goals:List()
assert(list[1].have == 3 and list[1].done == false)
counts[9001] = 5
list = Goals:List()
assert(list[1].have == 5 and list[1].done == true)
assert(Goals:Add(9001, 8) == true)
assert(#AllRounderCharDB.goals == 1 and AllRounderCharDB.goals[1].count == 8, "actualiza, no duplica")
assert(Goals:Remove(9001) == true)
assert(#AllRounderCharDB.goals == 0 and #Goals:List() == 0)
assert(Goals:Remove(9001) == false)

-- Aviso al completar: una vez, vuelve si deja de estar hecho y respeta el ajuste.
local sounds = 0
PlaySound = function() sounds = sounds + 1 end
counts[9001] = 0
Goals:Add(9001, 2)
mock.event("BAG_UPDATE_DELAYED"); mock.flushTimers()
assert(sounds == 0, "sin completar no avisa")
DEFAULT_CHAT_FRAME.messages = {}
counts[9001] = 2
mock.event("BAG_UPDATE_DELAYED"); mock.flushTimers()
assert(sounds == 1 and messagesWith("Goal complete: Test Potion!") == 1, "avisa al completarlo")
mock.event("BAG_UPDATE_DELAYED"); mock.flushTimers()
assert(sounds == 1, "solo avisa una vez")
counts[9001] = 1
mock.event("BAG_UPDATE_DELAYED"); mock.flushTimers()
counts[9001] = 2
mock.event("BAG_UPDATE_DELAYED"); mock.flushTimers()
assert(sounds == 2, "si vuelve a faltar, puede avisar otra vez")

Goals:Remove(9001)
counts[9001] = 0
Goals:Add(9001, 1)
assert(AR.Settings:Set("where.goalAlert", false))
DEFAULT_CHAT_FRAME.messages = {}
counts[9001] = 1
mock.event("BAG_UPDATE_DELAYED"); mock.flushTimers()
assert(sounds == 2 and messagesWith("Goal complete") == 0, "con el ajuste desactivado no avisa")
assert(AR.Settings:Set("where.goalAlert", true))

-- Comandos: goal con un enlace en mayúsculas, goals con progreso y goal remove.
Goals:Remove(9001)
counts[9001] = 0
DEFAULT_CHAT_FRAME.messages = {}
SlashCmdList.ALLROUNDER("goal " .. LINK .. " 5")
assert(#AllRounderCharDB.goals == 1 and AllRounderCharDB.goals[1].count == 5)
assert(messagesWith("Goal: 5 × Test Potion.") == 1)
DEFAULT_CHAT_FRAME.messages = {}
SlashCmdList.ALLROUNDER("goals")
assert(messagesWith("Test Potion: 0/5") == 1)
counts[9001] = 5
DEFAULT_CHAT_FRAME.messages = {}
SlashCmdList.ALLROUNDER("goals")
assert(messagesWith("Test Potion: 5/5 (done)") == 1)
DEFAULT_CHAT_FRAME.messages = {}
SlashCmdList.ALLROUNDER("goal remove " .. LINK)
assert(#AllRounderCharDB.goals == 0)
assert(messagesWith("Goal removed: Test Potion.") == 1)
DEFAULT_CHAT_FRAME.messages = {}
SlashCmdList.ALLROUNDER("goals")
assert(messagesWith(AR.L.GOAL_LIST_EMPTY) == 1)
DEFAULT_CHAT_FRAME.messages = {}
SlashCmdList.ALLROUNDER("goal remove " .. LINK)
assert(messagesWith("Not one of your goals: Test Potion.") == 1)

-- /ar where sin pestaña (la interfaz no está): las fuentes al chat, con la zona y la probabilidad.
local whereTab = AR.UI.Where
AR.UI.Where = nil
DEFAULT_CHAT_FRAME.messages = {}
SlashCmdList.ALLROUNDER("where " .. LINK)
assert(#DEFAULT_CHAT_FRAME.messages == 10, "título, los cuatro grupos y sus fuentes")
assert(messagesWith("Where to get Test Potion:") == 1)
assert(messagesWith("Kill:") == 1 and messagesWith("Buy:") == 1)
assert(messagesWith("Gather:") == 1 and messagesWith("Craft:") == 1)
assert(messagesWith("Observed dropper — 5 %") == 1, "lo observado va sin ~")
assert(messagesWith("Frequent dropper — ~40 %") == 1, "lo no observado lleva ~")
assert(messagesWith("Test vendor — 15p") == 1, "el precio de compra")
assert(messagesWith("Test node — zones: 2 · here") == 1, "los nodos llevan sus zonas")
assert(messagesWith("  Test recipe") == 1)
DEFAULT_CHAT_FRAME.messages = {}
SlashCmdList.ALLROUNDER("where item:9999 5")
assert(messagesWith("Where to get item:9999:") == 1)
assert(messagesWith(AR.L.WHERE_NONE) == 1, "sin datos se dice, no se inventa")
AR.UI.Where = whereTab
