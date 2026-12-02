local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local Loot = AR.Loot

local PLAYER = "Player-0-0-0-0-0-00001"
local function guid(npc) return string.format("Creature-0-1-2-3-%d-0000", npc) end
local function link(item) return string.format("|cffffffff|Hitem:%d:0:0:0:0:0:0:0|h[Test]|h|r", item) end
local function messagesWith(needle)
    local count = 0
    for _, message in ipairs(DEFAULT_CHAT_FRAME.messages) do
        if message:find(needle, 1, true) then count = count + 1 end
    end
    return count
end

UnitGUID = function(unit) if unit == "player" then return PLAYER end end

-- Importación de FarmAdvisor: solo si la variable existe, una sola vez y solo si no hay datos.
mock.event("PLAYER_LOGIN")
assert(AllRounderDB.obsImported == nil, "sin FarmAdvisorDB no se marca")
_G.FarmAdvisorDB = { obs = { [9002] = { k = 3, i = { [9202] = 2, malo = 1 } } } }
mock.event("PLAYER_LOGIN")
assert(AllRounderDB.obsImported == true)
local k, n = Loot:Totals(9002)
assert(k == 3 and n == 0, "se copian las muertes")
k, n = Loot:Totals(9002, 9202)
assert(k == 3 and n == 2, "se copian los objetos válidos")
_G.FarmAdvisorDB.obs[9002].k = 99
AllRounderDB.obs[9002] = nil
mock.event("PLAYER_LOGIN")
assert(Loot:Totals(9002) == 0, "no se importa dos veces")
AllRounderDB.obsImported = nil
AllRounderDB.obs = { [9003] = { k = 1, i = {} } }
_G.FarmAdvisorDB.obs[9004] = { k = 7, i = {} }
mock.event("PLAYER_LOGIN")
assert(AllRounderDB.obsImported == true, "se marca aunque haya datos propios")
assert(Loot:Totals(9004) == 0, "con datos propios no se importa")
AllRounderDB.obs = {}
_G.FarmAdvisorDB = nil

-- Muerte por PARTY_KILL y después saqueo del mismo GUID: una muerte y los objetos contados.
local victim = guid(9001)
mock.event("PARTY_KILL", PLAYER, victim)
assert(Loot:Totals(9001) == 1, "PARTY_KILL del jugador suma la muerte")
_G.GetNumLootItems = function() return 2 end
_G.GetLootSlotLink = function(slot) return link(slot == 1 and 9101 or 9102) end
_G.GetLootSourceInfo = function() return victim, 1 end
mock.event("LOOT_OPENED")
k, n = Loot:Totals(9001, 9101)
assert(k == 1 and n == 1, "el saqueo no vuelve a sumar la muerte y cuenta el objeto")
assert(Loot:Totals(9001, 9102) == 1, 1)
local items = Loot:Items(9001)
assert(items[9101] == 1 and items[9102] == 1)

-- Reabrir el cadáver no suma nada.
mock.event("LOOT_OPENED")
mock.event("LOOT_READY")
assert(Loot:Totals(9001) == 1)
assert(Loot:Totals(9001, 9101) == 1, 1)

-- Saqueo sin PARTY_KILL: el cadáver cuenta al saquearlo.
local looted = guid(9004)
_G.GetNumLootItems = function() return 1 end
_G.GetLootSlotLink = function() return link(9104) end
_G.GetLootSourceInfo = function() return looted, 1 end
mock.event("LOOT_OPENED")
k, n = Loot:Totals(9004, 9104)
assert(k == 1 and n == 1)

-- El mismo objeto en dos ranuras del mismo cadáver cuenta una sola vez.
local repeated = guid(9005)
_G.GetNumLootItems = function() return 2 end
_G.GetLootSlotLink = function() return link(9105) end
_G.GetLootSourceInfo = function() return repeated, 1 end
mock.event("LOOT_OPENED")
k, n = Loot:Totals(9005, 9105)
assert(k == 1 and n == 1, "un objeto por cadáver")

-- Cantidad 0 o GUID que no es un PNJ: no se cuenta.
local empty = guid(9008)
_G.GetNumLootItems = function() return 1 end
_G.GetLootSlotLink = function() return link(9108) end
_G.GetLootSourceInfo = function() return empty, 0 end
mock.event("LOOT_OPENED")
assert(Loot:Totals(9008) == 0)
_G.GetLootSourceInfo = function() return "Player-0-0-0-0-0-00002", 1 end
mock.event("LOOT_OPENED")
assert(Loot:Totals(9008) == 0, "un GUID de jugador no es un PNJ")

-- PARTY_KILL de otro jugador se ignora.
mock.event("PARTY_KILL", "Player-0-0-0-0-0-09999", guid(9006))
assert(Loot:Totals(9006) == 0)

-- Con loot.record desactivado no se registra nada.
assert(AR.Settings:Set("loot.record", false))
mock.event("PARTY_KILL", PLAYER, guid(9007))
_G.GetLootSourceInfo = function() return guid(9007), 1 end
mock.event("LOOT_OPENED")
assert(Loot:Totals(9007) == 0)
assert(AR.Settings:Set("loot.record", true))

-- /ar loot: muertes y hasta 10 objetos del PNJ objetivo, los más frecuentes primero.
UnitGUID = function(unit)
    if unit == "player" then return PLAYER end
    if unit == "target" then return victim end
end
UnitName = function(unit) if unit == "target" then return "Test NPC" end end
DEFAULT_CHAT_FRAME.messages = {}
SlashCmdList.ALLROUNDER("loot")
assert(messagesWith(string.format(AR.L.LOOT_TITLE, "Test NPC", 1)) == 1)
assert(messagesWith(AR.Goals:Name(9101) .. ": 1 (100 %)") == 1)
assert(messagesWith(AR.Goals:Name(9102) .. ": 1 (100 %)") == 1)

AllRounderDB.obs[9091] = { k = 12, i = {} }
for index = 1, 12 do AllRounderDB.obs[9091].i[9400 + index] = 13 - index end
UnitGUID = function(unit) if unit == "player" then return PLAYER elseif unit == "target" then return guid(9091) end end
DEFAULT_CHAT_FRAME.messages = {}
SlashCmdList.ALLROUNDER("loot")
assert(#DEFAULT_CHAT_FRAME.messages == 11, "título y 10 objetos como máximo")
assert(DEFAULT_CHAT_FRAME.messages[2]:find(AR.Goals:Name(9401) .. ": 12 (100 %)", 1, true), "los más frecuentes primero")

-- Sin objetivo, sin PNJ o sin datos: se dice, no se inventa.
UnitGUID = function(unit) if unit == "player" then return PLAYER end end
DEFAULT_CHAT_FRAME.messages = {}
SlashCmdList.ALLROUNDER("loot")
assert(messagesWith(AR.L.LOOT_EMPTY) == 1)
UnitGUID = function(unit) if unit == "player" then return PLAYER elseif unit == "target" then return guid(9090) end end
DEFAULT_CHAT_FRAME.messages = {}
SlashCmdList.ALLROUNDER("loot")
assert(messagesWith(AR.L.LOOT_EMPTY) == 1, "sin datos también avisa")

_G.GetNumLootItems, _G.GetLootSlotLink, _G.GetLootSourceInfo = nil, nil, nil
