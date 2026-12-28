local mock = { frames = {} }
Enum = { TooltipDataType = { Unit = 1, Item = 2 } }
TooltipDataProcessor = { callbacks = {}, registrations = 0 }
function TooltipDataProcessor.AddTooltipPostCall(kind, fn)
    TooltipDataProcessor.registrations = TooltipDataProcessor.registrations + 1
    TooltipDataProcessor.callbacks[kind] = fn
end
function IsShiftKeyDown() return mock.shiftDown == true end
mock.hooks = {}
function hooksecurefunc(name, fn)
    mock.hooks[name] = mock.hooks[name] or {}
    mock.hooks[name][#mock.hooks[name] + 1] = fn
end
mock.prints = {}
function print(message) mock.prints[#mock.prints + 1] = tostring(message) end
function CreateFrame(frameType, name, parent, template)
    if template and mock.frameTemplatesUnavailable then error("unknown template: " .. template) end
    local frame = { events = {}, scripts = {}, parent = parent, name = name, type = frameType, template = template, shown = true }
    function frame:SetScript(name, fn) self.script = fn end
    function frame:RegisterEvent(name) self.events[name] = true end
    function frame:UnregisterEvent(name) self.events[name] = nil end
    function frame:SetSize(width, height) self.width, self.height = width, height end
    function frame:SetWidth(width) self.width = width end
    function frame:SetHeight(height) self.height = height end
    function frame:GetHeight() return self.height or 0 end
    function frame:SetScale(value) self.scale = value end
    function frame:SetResizable(value) self.resizable = value end
    function frame:SetClampedToScreen(value) self.clamped = value end
    function frame:SetMovable(value) self.movable = value end
    function frame:EnableMouse(value) self.mouseEnabled = value end
    function frame:Enable() self.enabled = true end
    function frame:Disable() self.enabled = false end
    function frame:IsEnabled() return self.enabled ~= false end
    function frame:StartMoving() self.moving = true end
    function frame:StopMovingOrSizing() self.moving = false end
    function frame:SetText(value) self.text = value end
    function frame:GetText() return self.text end
    function frame:SetAutoFocus(value) self.autoFocus = value end
    function frame:SetTextInsets(...) self.textInsets = { ... } end
    function frame:SetMaxLetters(value) self.maxLetters = value end
    function frame:ClearFocus() self.focused = false end
    function frame:SetFocus() self.focused = true end
    function frame:SetChecked(value) self.checked = value end
    function frame:GetChecked() return self.checked end
    function frame:SetMinMaxValues(min, max) self.minimum, self.maximum = min, max end
    function frame:SetValue(value) self.value = value end
    function frame:SetStatusBarColor(...) self.color = { ... } end
    function frame:SetFormattedText(format, ...) self.text = string.format(format, ...) end
    function frame:SetStatusBarTexture(value) self.statusTexture = value end
    function frame:SetColorTexture(...) self.color = { ... } end
    function frame:SetVertexColor(...) self.color = { ... } end
    function frame:SetTextColor(...) self.textColor = { ... } end
    function frame:SetFontObject(value) self.font = value end
    function frame:SetFontString(value) self.fontString = value end
    function frame:SetJustifyH(value) self.justifyH = value end
    function frame:SetJustifyV(value) self.justifyV = value end
    function frame:SetSpacing(value) self.spacing = value end
    function frame:SetWordWrap(value) self.wrap = value end
    function frame:SetAllPoints(value) self.allPoints = value end
    function frame:SetBackdrop(value) self.backdrop = value end
    function frame:SetBackdropColor(...) self.backdropColor = { ... } end
    function frame:SetBackdropBorderColor(...) self.backdropBorder = { ... } end
    function frame:SetNormalTexture(value) self.normalTexture = value end
    function frame:SetHighlightTexture(value) self.highlightTexture = value end
    function frame:SetPushedTexture(value) self.pushedTexture = value end
    function frame:GetPoint() return unpack(self.point or {}) end
    function frame:IsShown() return self.shown == true end
    function frame:IsVisible() return self:IsShown() end
    function frame:GetLeft() return 0 end
    function frame:GetTop() return 0 end
    function frame:RegisterForClicks(...) self.clicks = { ... } end
    function frame:SetParent(value) self.parent = value end
    function frame:SetAlpha(value) self.alpha = value end
    function frame:SetTexCoord(...) self.texCoord = { ... } end
    function frame:SetAtlas(atlas, useAtlasSize) self.atlas = atlas; self.atlasSize = useAtlasSize end
    function frame:SetShadowColor(...) self.shadowColor = { ... } end
    function frame:SetDisabledTexture(value) self.disabledTexture = value end
    function frame:SetCheckedTexture(value) self.checkedTexture = value end
    function frame:SetDesaturated(value) self.desaturated = value == true end
    function frame:IsTruncated() return self.truncated == true end
    function frame:SetDrawLayer(value) self.drawLayer = value end
    function frame:SetEnabled(value) self.enabled = value end
    function frame:SetFrameStrata(value) self.strata = value end
    function frame:SetFrameLevel(value) self.level = value end
    function frame:GetFrameLevel() return self.level or 1 end
    function frame:SetID(value) self.id = value end
    function frame:SetScrollChild(value) self.scrollChild = value end
    function frame:EnableMouseWheel(value) self.mouseWheel = value end
    function frame:GetVerticalScrollRange() return self.scrollRange or 0 end
    function frame:GetVerticalScroll() return self.scroll or 0 end
    function frame:SetVerticalScroll(value) self.scroll = value end
    function frame:HookScript(name, fn)
        local previous = self.scripts[name]
        self:SetScript(name, function(...)
            if previous then previous(...) end
            fn(...)
        end)
    end
    function frame:RegisterForClicks(...) self.clicks = { ... } end
    function frame:RegisterForDrag(...) self.dragButtons = { ... } end
    function frame:CreateTexture(_, layer) local texture = CreateFrame("Texture", nil, self); texture.layer = layer; return texture end
    function frame:CreateMaskTexture() return CreateFrame("MaskTexture", nil, self) end
    function frame:AddMaskTexture(mask) self.masks = self.masks or {}; self.masks[#self.masks + 1] = mask end
    function frame:CreateFontString(_, layer, font) assert(font == nil or type(font) == "string", "CreateFontString: la plantilla debe ser una cadena"); local text = CreateFrame("FontString", nil, self); text.layer, text.font = layer, font; return text end
    function frame:SetTexture(value) self.texture = value end
    function frame:SetPoint(...)
        local point = { ... }
        self.point = point
        self.points = self.points or {}
        self.points[#self.points + 1] = point
    end
    function frame:ClearAllPoints() self.point = nil; self.points = nil end
    function frame:SetBlendMode(value) self.blend = value end
    function frame:Show() local changed = not self.shown; self.shown = true; if changed then self:RunScript("OnShow") end end
    function frame:Hide() local changed = self.shown; self.shown = false; if changed then self:RunScript("OnHide") end end
    function frame:GetWidth() return self.width or 150 end
    function frame:GetCenter() return self.centerX or 0, self.centerY or 0 end
    function frame:GetScale() return self.scale or 1 end
    function frame:GetEffectiveScale()
        local own = self.scale or 1
        if self.parent and self.parent.GetEffectiveScale then return own * self.parent:GetEffectiveScale() end
        return own
    end
    function frame:GetScript(name) return self.scripts[name] end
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
    if template == "ButtonFrameTemplate" then
        function frame:SetTitle(value) self.titleValue = value end
        function frame:SetPortraitToAsset(value) self.portraitAsset = value end
        frame.CloseButton = CreateFrame("Button", nil, frame)
        frame.TitleContainer = CreateFrame("Frame", nil, frame)
        frame.CloseButton.level, frame.TitleContainer.level = 510, 510
        frame.Inset = CreateFrame("Frame", nil, frame)
    end
    mock.frames[#mock.frames + 1] = frame
    if name then _G[name] = frame end
    return frame
end
UIParent = CreateFrame("Frame", "UIParent")
UISpecialFrames = {}
PlayerFrame = CreateFrame("Frame", "PlayerFrame")
MainMenuBarBackpackButton = CreateFrame("Button", "MainMenuBarBackpackButton")
CharacterBag1Slot = CreateFrame("Button", "CharacterBag1Slot")
C_Spell = {
    GetSpellName = function() return nil end,
    GetSpellTexture = function() return nil end,
    GetSpellDescription = function() return nil end,
    RequestLoadSpellData = function(id) mock.spellRequests[#mock.spellRequests + 1] = id end,
}
mock.spellRequests = {}
mock.itemRequests = {}
C_Item = {
    GetItemNameByID = function() return nil end,
    GetItemIconByID = function() return nil end,
    GetItemCount = function() return 0 end,
    RequestLoadItemDataByID = function(id) mock.itemRequests[#mock.itemRequests + 1] = id end,
}
C_CreatureInfo = { GetClassInfo = function() return nil end }
C_Container = {
    GetContainerNumFreeSlots = function() return 0, 0 end,
    GetContainerNumSlots = function() return 0 end,
}
function GetCoinTextureString(value) return tostring(value) end
Minimap = nil
mock.marks = {}
date = os.date
C_Map = {
    canSet = true,
    SetUserWaypoint = function(point) mock.marks[#mock.marks + 1] = point end,
}
function C_Map.CanSetUserWaypointOnMap() return C_Map.canSet end
function C_Map.GetBestMapForUnit() return nil end
function C_Map.GetMapInfo() return nil end
function C_Map.GetMapWorldSize() return nil end
function C_Map.GetPlayerMapPosition() return nil end
-- Minimapa: de fábrica sin radio ni giro; cada prueba los sustituye si los necesita.
C_Minimap = { GetViewRadius = function() return nil end }
function IsIndoors() return false end
function GetCVar() return "0" end
function GetPlayerFacing() return 0 end
UiMapPoint = {
    CreateFromCoordinates = function(uiMap, x, y) return { uiMap = uiMap, x = x, y = y } end,
}
-- Mapa del mundo: lo justo para abrir una zona y colgar de su lienzo el punto propio.
mock.mapOpened = nil
WorldMapFrame = CreateFrame("Frame", "WorldMapFrame")
WorldMapFrame.mapID = 0
function WorldMapFrame:GetMapID() return self.mapID end
function WorldMapFrame:SetMapID(uiMap) self.mapID = uiMap end
WorldMapFrame.ScrollContainer = CreateFrame("Frame", nil, WorldMapFrame)
WorldMapFrame.ScrollContainer.Child = CreateFrame("Frame", nil, WorldMapFrame.ScrollContainer)
WorldMapFrame.ScrollContainer.Child:SetSize(1000, 500)
WorldMapFrame:Hide()
function OpenWorldMap(uiMap)
    mock.mapOpened = uiMap
    WorldMapFrame:Show()
    WorldMapFrame:SetMapID(uiMap)
    return true
end
C_SuperTrack = {
    SetSuperTrackedUserWaypoint = function(value) mock.superTracked = value end,
}
GameTooltip = {
    lines = {},
    SetOwner = function(self, owner) self.owner = owner end,
    SetText = function(self, text) self.text = text end,
    AddLine = function(self, line) self.lines[#self.lines + 1] = line end,
    Show = function(self) self.shown = true end,
    Hide = function(self) self.shown = false end,
}
ItemRefTooltip = {
    lines = {},
    AddLine = function(self, line) self.lines[#self.lines + 1] = line end,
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
function ChatEdit_GetActiveWindow() return nil end
SlashCmdList = {}
function time() return 123 end
function GetLocale() return "enUS" end
function GetBuildInfo() return "1.0", "build-1", "today", 16001 end
function GetAddOnMetadata(_, key) if key == "Version" then return "0.1.0" elseif key == "Author" then return "WarCrafted" end end
function IsAddOnLoaded() return false end
C_AddOns = { IsAddOnLoaded = function() return false end }
C_QuestLog = {}
C_Timer = { queue = {} }
function C_Timer.After(seconds, fn) C_Timer.queue[#C_Timer.queue + 1] = { seconds = seconds, fn = fn } end
SLASH_OTHER1 = "/al"
function UnitExists() return false end
function UnitCanAttack() return false end
function UnitName(unit) if unit == "player" then return "Tester" end end
function UnitDetailedThreatSituation() end
function PlaySound() end
SOUNDKIT = { RAID_WARNING = 566 }
function UnitClass() return "Mage", "MAGE", 8 end
LOCALIZED_CLASS_NAMES_MALE = { MAGE = "Mage" }
function UnitLevel() return mock.playerLevel or 10 end
function UnitRace() return "Human", "Human", mock.raceID or 1 end
function UnitFactionGroup() return "Alliance" end
function GetRealmName() return "Realm" end
function IsPlayerSpell() return false end
C_SpellBook = { IsSpellKnown = function() return false end }
-- Monturas y mascotas: de fábrica no responden para que el estado sea desconocido y
-- cada prueba sustituya la vía que quiera comprobar.
C_MountJournal = {
    GetMountFromSpell = function() return nil end,
    GetMountInfoByID = function() return nil end,
}
C_PetJournal = {
    GetPetInfoByItemID = function() return nil end,
    GetNumCollectedInfo = function() return nil end,
}
function GetNumCompanions() return nil end
function GetCompanionInfo() return nil end
C_TradeSkillUI = {}
function GetProfessions() return nil end
function GetProfessionInfo() return nil end
function InCombatLockdown() return false end
mock.reloads = 0
function ReloadUI() mock.reloads = mock.reloads + 1 end
C_UI = { Reload = function() mock.reloads = mock.reloads + 1 end }
mock.now = 123
function GetTime() return mock.now end
function mock.loadAddon(name)
    local AR = {}
    local files = {}
    for line in io.lines("AllRounder.toc") do if line:match("%.lua$") then files[#files + 1] = line end end
    for _, path in ipairs(files) do assert(loadfile(path))(name, AR) end
    return AR.Learn, AR
end
function mock.event(event, ...) for _, frame in ipairs(mock.frames) do if frame.events[event] then frame.script(frame, event, ...) end end end
function mock.flushTimers()
    while #C_Timer.queue > 0 do
        local timer = table.remove(C_Timer.queue, 1)
        timer.fn()
    end
end
dofile("tests/settingsmock.lua")(mock)
return mock
