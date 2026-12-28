local mock = dofile("tests/wowmock.lua")
mock.setupMinimap()
local AR = mock.loadAddon("AllRounderDev")
assert(AR.Settings:Get("general.minimap") == true)
mock.event("ADDON_LOADED", "AllRounderDev")
mock.event("PLAYER_LOGIN")
local button
for _, frame in ipairs(mock.frames) do
    if frame.name == "AllRounderMinimapButton" then
        button = frame
    end
end
assert(button and button.shown)
assert(button.point[4] < 0 and button.point[5] < 0)
assert(button.name == "AllRounderMinimapButton")
local hasIcon = false
for _, frame in ipairs(mock.frames) do
    if frame.texture == "Interface\\AddOns\\AllRounderDev\\Media\\MinimapIcon" then
        hasIcon = true
    end
end
assert(hasIcon)
assert(AllRounderDB.minimap.angle == 220)
button:RunScript("OnClick", "LeftButton")
assert(AR.UI.Main:IsShown())
button:RunScript("OnClick", "RightButton")
assert(mock.options.opened == "AllRounder", "el derecho abre las opciones del juego")
local toggled, opened = 0, 0
AR.UI.Toggle = function() toggled = toggled + 1 end
AR.UI.OpenSettings = function() opened = opened + 1 end
button:RunScript("OnClick", "LeftButton")
button:RunScript("OnClick", "RightButton")
assert(toggled == 1 and opened == 1)
AR.UI.NowTab.Titles = function(_, limit) assert(limit == 3) return { "Title ONE", "Title TWO", "Title THREE" } end
button:RunScript("OnEnter")
assert(GameTooltip.shown and GameTooltip.lines[1] == "AllRounder")
assert(#GameTooltip.lines == 6)
assert(GameTooltip.lines[2] == "Title ONE" and GameTooltip.lines[4] == "Title THREE")
button:RunScript("OnDragStart")
mock.cursorX, mock.cursorY = 100, 200
button:RunScript("OnUpdate")
assert(math.abs(AllRounderDB.minimap.angle - 90) < 0.01)
button:RunScript("OnDragStop")
assert(button.point[4] > 0)
AR.MinimapButton:Reset()
assert(AllRounderDB.minimap.angle == 220)
AR.MinimapButton:SetOn(false)
assert(AR.Settings:Get("general.minimap") == false and not button.shown and not AR.MinimapButton:IsOn())
AR.MinimapButton:SetOn(true)
assert(AR.Settings:Get("general.minimap") == true and button.shown and AR.MinimapButton:IsOn())

-- Con Uniframe guardando el botón manda su opción, y la propia no se toca.
local kept = true
Uniframe = { MinimapButton = function(asked, show) assert(asked == button) if show ~= nil then kept = show end return kept end }
AR.MinimapButton:SetOn(false)
assert(kept == false and not AR.MinimapButton:IsOn() and AR.Settings:Get("general.minimap") == true)
Uniframe = nil

-- El minimapa cambia de tamaño: el botón sigue en el borde.
local before = button.point[5]
Minimap.width = 300
button:RunScript("OnUpdate", 0.1)
assert(button.point[5] ~= before)

AllRounder_OnCompartmentClick()
assert(toggled == 2)
InCombatLockdown = function() return true end
button:RunScript("OnEnter")
assert(GameTooltip.shown)
button:RunScript("OnClick", "LeftButton")
assert(toggled == 2)
AllRounder_OnCompartmentClick()
assert(toggled == 2)
InCombatLockdown = function() return false end

local noMapMock = dofile("tests/wowmock.lua")
local noMapAR = noMapMock.loadAddon("AllRounder")
noMapMock.event("PLAYER_LOGIN")
assert(noMapAR.Modules:Status().minimap.state == "enabled")
