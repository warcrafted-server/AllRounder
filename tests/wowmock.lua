local mock = { frames = {} }
Enum = { TooltipDataType = { Unit = 1 } }
TooltipDataProcessor = { callbacks = {}, registrations = 0 }
function TooltipDataProcessor.AddTooltipPostCall(kind, fn)
    TooltipDataProcessor.registrations = TooltipDataProcessor.registrations + 1
    -- El diario del explorador también añade su línea, después.
    TooltipDataProcessor.callbacks[kind] = TooltipDataProcessor.callbacks[kind] or fn
end
function IsShiftKeyDown() return mock.shiftDown == true end
mock.hooks = {}
function hooksecurefunc(name, fn)
    mock.hooks[name] = mock.hooks[name] or {}
    mock.hooks[name][#mock.hooks[name] + 1] = fn
end
mock.prints = {}
function print(message) mock.prints[#mock.prints + 1] = tostring(message) end
-- Lo que cuelga de un marco: sus textos y texturas, o los marcos de dentro (también el contenido de un desplazamiento).
local REGIONS = { FontString = true, Texture = true, MaskTexture = true }
function mock.inside(parent, regions)
    local found = {}
    for _, frame in ipairs(mock.frames) do
        if (frame.parent == parent or parent.scrollChild == frame) and (REGIONS[frame.type] or false) == regions then found[#found + 1] = frame end
    end
    return found
end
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
    function frame:SetToplevel(value) self.toplevel = value end
    function frame:SetMovable(value) self.movable = value end
    function frame:EnableMouse(value) self.mouseEnabled = value end
    function frame:StartMoving() self.moving = true end
    function frame:StopMovingOrSizing() self.moving = false end
    function frame:SetText(value) self.text = value end
    function frame:GetText() return self.text end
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
    -- En el juego, visible = mostrado y con el padre visible; el padre simulado cuenta salvo que se oculte.
    function frame:IsVisible() return self:IsShown() and not (self.parent and self.parent.shown == false) end
    function frame:RegisterForClicks(...) self.clicks = { ... } end
    function frame:SetParent(value) self.parent = value end
    function frame:SetAlpha(value) self.alpha = value end
    function frame:SetTexCoord(...) self.texCoord = { ... } end
    function frame:SetAtlas(atlas, useAtlasSize) self.atlas = atlas; self.atlasSize = useAtlasSize end
    function frame:SetDesaturated(value) self.desaturated = value and true or false end
    function frame:Enable() self.enabled = true end
    function frame:Disable() self.enabled = false end
    function frame:SetDrawLayer(value) self.drawLayer = value end
    function frame:SetEnabled(value) self.enabled = value end
    function frame:SetFrameStrata(value) self.strata = value end
    function frame:GetFrameStrata() return self.strata or "MEDIUM" end
    function frame:GetScale() return self.scale or 1 end
    function frame:GetRegions() return unpack(mock.inside(self, true)) end
    function frame:GetChildren() return unpack(mock.inside(self, false)) end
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
    function frame:SetPoint(...) self.point = { ... } end
    function frame:ClearAllPoints() self.point = nil end
    function frame:SetBlendMode(value) self.blend = value end
    function frame:Show() local changed = not self.shown; self.shown = true; if changed then self:RunScript("OnShow") end end
    function frame:Hide() local changed = self.shown; self.shown = false; if changed then self:RunScript("OnHide") end end
    function frame:SetShown(value) if value then self:Show() else self:Hide() end end
    function frame:GetWidth() return self.width or 150 end
    function frame:GetCenter() return self.centerX or 0, self.centerY or 0 end
    function frame:GetEffectiveScale() return 1 end
    -- Sin diseño real: la esquina es el desplazamiento del último SetPoint (o left/top fijados por la prueba).
    function frame:GetLeft() return self.left or (self.point and self.point[4]) or 0 end
    function frame:GetTop() return self.top or (self.point and self.point[5]) or 0 end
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
    if template == "InputBoxTemplate" then
        for _, method in ipairs({ "SetAutoFocus", "SetFocus", "HighlightText", "SetCursorPosition" }) do frame[method] = function() end end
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
C_Spell = { GetSpellName = function() return nil end, GetSpellTexture = function() return nil end }
C_Container = {
    GetContainerNumFreeSlots = function() return 0, 0 end,
    GetContainerNumSlots = function() return 0 end,
}
function GetCoinTextureString(value) return tostring(value) end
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
function ChatEdit_GetActiveWindow() return nil end
SlashCmdList = {}
function time() return 123 end
date = os.date
function GetLocale() return "enUS" end
function GetBuildInfo() return "1.0", "build-1", "today", 16001 end
function GetAddOnMetadata(_, key) if key == "Version" then return "0.1.0" end end
function IsInInstance() return false end
function IsAddOnLoaded() return false end
C_AddOns = { IsAddOnLoaded = function() return false end }
C_QuestLog = {}
C_Timer = { queue = {} }
function C_Timer.After(seconds, fn) C_Timer.queue[#C_Timer.queue + 1] = { seconds = seconds, fn = fn } end
SLASH_OTHER1 = "/ar"
function UnitExists() return false end
function UnitCanAttack() return false end
function UnitName() return nil end
function UnitDetailedThreatSituation() end
function PlaySound() end
SOUNDKIT = { RAID_WARNING = 566 }
function UnitClass() return "Mage", "MAGE" end
LOCALIZED_CLASS_NAMES_MALE = { MAGE = "Mage" }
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
OpenWorldMap = function() end
WorldMapFrame = { SetMapID = function() end }
C_UnitAuras = { GetAuraDataByIndex = function() return nil end }
function issecretvalue() return false end
function UnitGUID() return nil end
function GetCVar() return nil end
function SetCVar() end
C_CVar = {}
C_NamePlate = { GetNamePlateForUnit = function() return nil end }
function GetProfessions() return nil end
function GetProfessionInfo() return nil end
function IsPlayerSpell() return nil end
function IsSpellKnown() return nil end
GetInventoryItemLink = function() return nil end
GetInventoryItemID = function() return nil end
function GetItemCount() return 0 end
function GetFactionInfoByID() return nil end
FACTION_STANDING_LABEL5 = "Friendly"
FACTION_STANDING_LABEL6 = "Honored"
FACTION_STANDING_LABEL7 = "Revered"
FACTION_STANDING_LABEL8 = "Exalted"
C_SpellBook = { IsSpellKnown = function() return nil end }
C_ClassTalents = { HasUnspentTalentPoints = function() return false end }
C_Item = {
    GetItemInfo = function() return nil end,
    GetItemNameByID = function() return nil end,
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
    for line in io.lines(name == "AllRounderDev" and "AllRounderDev.toc" or "AllRounder.toc") do if line:match("%.lua$") then files[#files + 1] = line end end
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
dofile("tests/settingsmock.lua")(mock)
return mock
