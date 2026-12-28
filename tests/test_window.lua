local mock = dofile("tests/wowmock.lua")
mock.frameTemplatesUnavailable = true
local AR = mock.loadAddon("AllRounderDev")
mock.event("ADDON_LOADED", "AllRounderDev")
assert(AR.UI.Main.frame == nil)
AR.UI.Toggle()
local main = AR.UI.Main
assert(main.frame and main.frame.width == 864 and main.frame.height == 572)
assert(main.frame:IsShown() and main.frame.clamped)
assert(AllRounderDB.window.tab == "now")
assert(main.modules.now.list.empty.title.text == AR.L.EMPTY_NOW_TITLE)
assert(main.modules.now.list.empty.hint.text == AR.L.NOW_EMPTY_HINT)
assert(#main.tabs == 4 and not main.modules.where and not main.modules.professions)
main:SetView("collect", "library")
assert(main.tabButtons.collect.selected:IsShown() and not main.tabButtons.now.selected:IsShown(), "pestaña lateral marcada")
assert(main.tabButtons.collect.point[2] == main.frame and main.tabButtons.collect.point[3] == "TOPRIGHT", "pestañas a la derecha")
assert(AllRounderDB.window.tab == "collect")
main:Close()
main:Open()
assert(main.selected == "collect")

local builds, refreshes = 0, 0
main:RegisterTab("class", {
    Build = function(_, content) builds = builds + 1; assert(content.parent == main.content) end,
    Refresh = function() refreshes = refreshes + 1 end,
})
main:SetTab("class")
assert(builds == 1 and refreshes == 1)
main:Refresh()
assert(builds == 1 and refreshes == 2)
main:SetTab("class")
assert(builds == 1 and refreshes == 3)
main:RegisterTab("dungeons", { Build = function() error("build failure") end })
main:SetTab("dungeons")
assert(main:IsShown())
main:Refresh()
assert(#AllRounderDB.log > 0)

AR.State.char = { class = "MAGE", level = 12, xp = 28, xpMax = 100, rested = 13 }
main:SetTab("now")
main:Refresh()
assert(main.modules.now.list.empty:IsShown() == true)
assert(main.frame.statusText.text:find("Mage", 1, true))
assert(main.frame.statusText.text:find("12", 1, true))
assert(main.frame.statusText.text:find("28%%"))
assert(main.frame.restedText.text:find("13%%"))

main:Close()
AR.State.char.level = 13
main:Open()
assert(main.frame.statusText.text:find("13", 1, true))
main:Close()
SlashCmdList.ALLROUNDER("")
assert(main:IsShown())
local beforeHelp = #DEFAULT_CHAT_FRAME.messages
SlashCmdList.ALLROUNDER("help")
assert(#DEFAULT_CHAT_FRAME.messages == beforeHelp + 1 and DEFAULT_CHAT_FRAME.messages[#DEFAULT_CHAT_FRAME.messages]:find("/ar", 1, true))
main.frame:ClearAllPoints()
main.frame:SetPoint("TOP", UIParent, "TOP", 75, -50)
AllRounderDB.window.point, AllRounderDB.window.x, AllRounderDB.window.y = "TOP", 75, -50
main:ResetPosition()
assert(AllRounderDB.window.point == "CENTER" and main.frame.point[1] == "CENTER")

main:Close()
mock.event("PLAYER_REGEN_DISABLED")
assert(AR.State.inCombat)
SlashCmdList.ALLROUNDER("")
assert(not main:IsShown())
mock.event("PLAYER_REGEN_ENABLED")
assert(main:IsShown())

-- Con la plantilla nativa se usan sus elementos y no se duplican.
AllRounderDB, AllRounderCharDB, AllRounderFrame = nil, nil, nil
local nativeMock = dofile("tests/wowmock.lua")
local nativeAR = nativeMock.loadAddon("AllRounder")
nativeMock.event("ADDON_LOADED", "AllRounder")
nativeAR.UI.Toggle()
local native = nativeAR.UI.Main.frame
assert(native.titleValue == "AllRounder" and native.portraitAsset == nativeAR.UI.Theme.mediaIcon)
assert(native.title == nil and native.portrait == nil)
assert(native.closeButton == native.CloseButton and native.dragArea == native.TitleContainer)
assert(native.settingsButton:GetFrameLevel() > native.dragArea:GetFrameLevel())
for _, entry in ipairs(AllRounderDB.log) do assert(entry.lvl ~= "error", entry.msg) end
native.CloseButton:RunScript("OnClick")
assert(not nativeAR.UI.Main:IsShown())

-- Los widgets de lista se construyen y aceptan datos, con y sin plantillas.
for _, unavailable in ipairs({ false, true }) do
    nativeMock.frameTemplatesUnavailable = unavailable
    local W = nativeAR.UI.Widgets
    local parent = CreateFrame("Frame")
    local row = W.CreateListRow(parent)
    row:SetData({ title = "A", subtitle = "B", meta = "1/2", selected = true })
    row:SetData({ title = "A", dim = true, unconfirmed = true, badge = "1" })
    assert(W.CreateSectionHeader(parent):SetData("Ahora", 2) > 0)
    assert(W.CreateButton(parent, "Ruta", 80, 24, function() end))
    assert(W.CreateIconButton(parent, "x", 20, "y", function() end))
    assert(W.CreateCheckButton(parent, "z", true, function() end))
    local scroll = W.CreateScroll(parent)
    assert(scroll and scroll.content)
    scroll:SetContentHeight(100)
end
