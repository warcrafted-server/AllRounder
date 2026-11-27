local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")

local main = AR.UI.Main
AR.UI.Toggle()
local panel = AR.UI.SettingsPanel
AR.UI.OpenSettings()
assert(panel.frame and panel.frame:IsShown() and panel.frame.width == 420)
assert(panel.frame.strata == "DIALOG" and panel.frame.clamped)
assert(panel.rows["general.debug"] == nil)
assert(panel.rows["general.scale"] and panel.rows["general.minimap"] and panel.rows["general.language"])
assert(panel.frame.title.text == "Settings")
assert(table.concat(UISpecialFrames, ","):find("AllRounderSettingsFrame", 1, true))

local frames = #mock.frames
for _ = 1, 4 do panel:Refresh() end
assert(#mock.frames == frames)

local minimap = panel.rows["general.minimap"].control
minimap:SetChecked(false)
minimap:RunScript("OnClick")
assert(AR.Settings:Get("general.minimap") == false and minimap.checked == false)
SlashCmdList.ALLROUNDER("minimap")
assert(AR.Settings:Get("general.minimap") == true and minimap.checked == true)

local scale = panel.rows["general.scale"]
scale.plus:RunScript("OnClick")
assert(math.abs(AR.Settings:Get("general.scale") - 1.05) < 0.001)
assert(scale.value.text == "105%")

local language = panel.rows["general.language"].control
language:RunScript("OnClick")
assert(AR.Settings:Get("general.language") == "enUS")
language:RunScript("OnClick")
assert(AR.Settings:Get("general.language") == "esES")
assert(AR.L._active.TAB_NOW == "Ahora")
assert((main.tabButtons.now.label and main.tabButtons.now.label.text or main.tabButtons.now.text) == "Ahora")
assert(panel.frame.title.text == "Ajustes")
assert(panel.rows["general.language"].label.text == "Idioma")

panel.frame:ClearAllPoints()
panel.frame:SetPoint("TOP", UIParent, "TOP", 80, -60)
panel.reposition:RunScript("OnClick")
assert(panel.frame.point[1] == "CENTER")

AR.UI.OpenSettings()
assert(not panel.frame:IsShown())
AR.UI.OpenSettings()
assert(panel.frame:IsShown())
panel:Close()

mock.event("PLAYER_REGEN_DISABLED")
AR.UI.OpenSettings()
assert(not panel.frame:IsShown() and panel.pending)
mock.event("PLAYER_REGEN_ENABLED")
assert(panel.frame:IsShown() and not panel.pending)
for _, entry in ipairs(AllRounderDB.log) do assert(entry.lvl ~= "error", entry.msg) end
