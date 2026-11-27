local mock = dofile("tests/wowmock.lua")
mock.setupMinimap()
local AR = mock.loadAddon("AllRounderDev")
assert(AR.Settings:Get("general.minimap") == true)
mock.event("ADDON_LOADED", "AllRounderDev")
mock.event("PLAYER_LOGIN")
local button
for _, frame in ipairs(mock.frames) do
    if frame.parent == Minimap then
        button = frame
    end
end
assert(button and button.shown)
assert(button.point[4] < 0 and button.point[5] < 0)
assert(button.name == nil)
local hasIcon = false
for _, frame in ipairs(mock.frames) do
    if frame.texture == "Interface\\AddOns\\AllRounderDev\\Media\\MinimapIcon" then
        hasIcon = true
    end
end
assert(hasIcon)
assert(AllRounderDB.minimap.angle == 220)
button:RunScript("OnClick", "LeftButton")
assert(#DEFAULT_CHAT_FRAME.messages > 0)
button:RunScript("OnClick", "RightButton")
assert(#DEFAULT_CHAT_FRAME.messages == 2)
local toggled, opened = 0, 0
AR.UI.Toggle = function() toggled = toggled + 1 end
AR.UI.OpenSettings = function() opened = opened + 1 end
button:RunScript("OnClick", "LeftButton")
button:RunScript("OnClick", "RightButton")
assert(toggled == 1 and opened == 1)
AR.Engine.Results = function() return { top = { { title = "ONE" }, { title = "TWO" }, { title = "THREE" }, { title = "FOUR" } } } end
AR.Engine.FormatTitle = function(_, op) return "Title " .. op.title end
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
SlashCmdList.ALLROUNDER("reset")
assert(AllRounderDB.minimap.angle == 220)
SlashCmdList.ALLROUNDER("minimap")
assert(AR.Settings:Get("general.minimap") == false and not button.shown)
SlashCmdList.ALLROUNDER("minimap")
assert(AR.Settings:Get("general.minimap") == true and button.shown)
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
