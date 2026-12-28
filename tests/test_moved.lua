-- El aviso de las profesiones: sale una vez, espera a que acabe el combate o la mazmorra y no se da por leído si lo cierra un combate.
local mock = dofile("tests/wowmock.lua")
mock.setupMinimap()
local AR = mock.loadAddon("AllRounder")
local inside, fight, installed = true, false, false
IsInInstance = function() return inside end
InCombatLockdown = function() return fight end
C_AddOns.IsAddOnLoaded = function(name) return installed and name == "ProfessionWise" end
mock.event("ADDON_LOADED", "AllRounder")
mock.event("PLAYER_LOGIN")
local function enter() mock.event("PLAYER_ENTERING_WORLD") mock.flushTimers() end
local function combat(on)
    fight = on
    mock.event(on and "PLAYER_REGEN_DISABLED" or "PLAYER_REGEN_ENABLED")
end

enter()
assert(not AllRounderMovedFrame, "en una mazmorra no sale")
inside, fight = false, true
enter()
assert(not AllRounderMovedFrame, "en combate no sale")
combat(false)
local frame = AllRounderMovedFrame
assert(frame:IsShown() and frame.box:IsShown() and frame.box:GetText() == "ProfessionWise")
combat(true)
assert(not frame:IsShown() and not AllRounderDB.movedSeen)
combat(false)
assert(frame:IsShown(), "vuelve al acabar el combate")
frame.close:RunScript("OnClick")
assert(not frame:IsShown() and AllRounderDB.movedSeen == true)
enter()
assert(not frame:IsShown(), "solo una vez")

-- Desde las opciones se vuelve a abrir; con ProfessionWise puesto no hace falta buscarlo.
installed = true
mock.options.buttons[AR.L.OPT_PROFESSIONS .. "|ProfessionWise"]()
assert(frame:IsShown() and not frame.box:IsShown() and not frame.ask:IsShown())
combat(true)
combat(false)
assert(not frame:IsShown())
for _, entry in ipairs(AllRounderDB.log) do assert(entry.lvl ~= "error", entry.msg) end
Minimap = nil
