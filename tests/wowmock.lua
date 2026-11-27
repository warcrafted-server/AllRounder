local mock = { frames = {} }
mock.prints = {}
function print(message) mock.prints[#mock.prints + 1] = tostring(message) end
function CreateFrame(_, name, parent)
    local frame = { events = {}, scripts = {}, parent = parent, name = name }
    function frame:SetScript(name, fn) self.script = fn end
    function frame:RegisterEvent(name) self.events[name] = true end
    function frame:UnregisterEvent(name) self.events[name] = nil end
    function frame:SetSize(width, height) self.width, self.height = width, height end
    function frame:SetFrameStrata(value) self.strata = value end
    function frame:SetFrameLevel(value) self.level = value end
    function frame:RegisterForClicks(...) self.clicks = { ... } end
    function frame:RegisterForDrag(...) self.dragButtons = { ... } end
    function frame:CreateTexture() return CreateFrame("Texture") end
    function frame:SetTexture(value) self.texture = value end
    function frame:SetPoint(...) self.point = { ... } end
    function frame:ClearAllPoints() self.point = nil end
    function frame:SetBlendMode(value) self.blend = value end
    function frame:Show() self.shown = true end
    function frame:Hide() self.shown = false end
    function frame:GetWidth() return self.width or 150 end
    function frame:GetCenter() return self.centerX or 0, self.centerY or 0 end
    function frame:GetEffectiveScale() return 1 end
    function frame:RunScript(name, ...)
        if self.scripts[name] then
            self.scripts[name](self, ...)
        end
    end
    local setScript = frame.SetScript
    function frame:SetScript(name, fn)
        self.scripts[name] = fn
        setScript(self, name, fn)
    end
    mock.frames[#mock.frames + 1] = frame
    return frame
end
Minimap = nil
GameTooltip = {
    lines = {},
    SetOwner = function(self, owner) self.owner = owner end,
    AddLine = function(self, line) self.lines[#self.lines + 1] = line end,
    Show = function(self) self.shown = true end,
    Hide = function(self) self.shown = false end,
}
function GetCursorPosition() return mock.cursorX or 0, mock.cursorY or 0 end
function mock.setupMinimap()
    Minimap = CreateFrame("Frame")
    Minimap.width = 150
    Minimap.height = 150
    Minimap.centerX = 100
    Minimap.centerY = 100
    return Minimap
end
DEFAULT_CHAT_FRAME = { messages = {} }
function DEFAULT_CHAT_FRAME:AddMessage(message) self.messages[#self.messages + 1] = message end
SlashCmdList = {}
function time() return 123 end
function GetLocale() return "enUS" end
function GetBuildInfo() return "1.0", "build-1", "today", 16001 end
function GetAddOnMetadata(_, key) if key == "Version" then return "0.1.0" end end
function IsAddOnLoaded() return false end
C_AddOns = { IsAddOnLoaded = function() return false end }
C_QuestLog = {}
C_Timer = { queue = {} }
function C_Timer.After(seconds, fn) C_Timer.queue[#C_Timer.queue + 1] = { seconds = seconds, fn = fn } end
SLASH_OTHER1 = "/ar"
function UnitClass() return "Mage", "MAGE" end
function UnitLevel() return 10 end
function UnitFactionGroup() return "Alliance" end
function InCombatLockdown() return false end
function UnitXP() return 0 end
function UnitXPMax() return 100 end
function GetXPExhaustion() return 0 end
function IsResting() return false end
function UnitRace() return "Human", "Human" end
function GetMoney() return 0 end
mock.now = 123
function GetTime() return mock.now end
function GetRealZoneText() return "Unknown" end
C_Map = {
    GetBestMapForUnit = function() return nil end,
    GetMapInfo = function() return nil end,
    GetAllTaxiNodes = function() return nil end,
    SetUserWaypoint = function() end,
    ClearUserWaypoint = function() end,
}
C_SuperTrack = { SetSuperTrackedUserWaypoint = function() end }
UiMapPoint = { CreateFromCoordinates = function(mapID, x, y) return { mapID = mapID, x = x, y = y } end }
C_TaxiMap = { GetAllTaxiNodes = function() return {} end }
TomTom = {}
OpenWorldMap = function() end
WorldMapFrame = { SetMapID = function() end }
C_UnitAuras = { GetAuraDataByIndex = function() return nil end }
function issecretvalue() return false end
function GetProfessions() return nil end
function GetProfessionInfo() return nil end
function IsPlayerSpell() return nil end
function IsSpellKnown() return nil end
GetInventoryItemLink = function() return nil end
GetInventoryItemID = function() return nil end
C_SpellBook = { IsSpellKnown = function() return nil end }
C_ClassTalents = { HasUnspentTalentPoints = function() return false end }
C_Item = {
    GetItemInfo = function() return nil end,
    RequestLoadItemDataByID = function() end,
    IsEquippableItem = function() return false end,
    GetDetailedItemLevelInfo = function() return nil end,
}
C_TradeSkillUI = {
    IsTradeSkillReady = function() return true end,
    GetBaseProfessionInfo = function() return nil end,
    GetAllRecipeIDs = function() return {} end,
    GetRecipeInfo = function() return nil end,
    GetRecipeSchematic = function() return nil end,
}
function mock.loadAddon(name)
    local AR = {}
    local files = {}
    for line in io.lines("AllRounder.toc") do if line:match("%.lua$") then files[#files + 1] = line end end
    for _, path in ipairs(files) do assert(loadfile(path))(name, AR) end
    return AR
end
function mock.event(event, ...) for _, frame in ipairs(mock.frames) do if frame.events[event] then frame.script(frame, event, ...) end end end
function mock.flushTimers()
    while #C_Timer.queue > 0 do
        local timer = table.remove(C_Timer.queue, 1)
        timer.fn()
    end
end
return mock
