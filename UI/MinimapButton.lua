local ADDON, AR = ...

AR.UI = AR.UI or {}

local DEFAULT_ANGLE = 220
local ICON = "Interface\\AddOns\\" .. ADDON .. "\\Media\\MinimapIcon"
local button

AR.Settings:Define({ key = "general.minimap", type = "toggle", default = true, section = "general", label = "MINIMAP", order = 2 })

local function inCombat()
    if not AR.Compat:has("InCombatLockdown") then
        return false
    end
    local ok, value = AR.Compat:call(InCombatLockdown)
    return ok and value == true
end

local function settings()
    AllRounderDB = type(AllRounderDB) == "table" and AllRounderDB or {}
    AllRounderDB.minimap = type(AllRounderDB.minimap) == "table" and AllRounderDB.minimap or {}
    local angle = tonumber(AllRounderDB.minimap.angle) or DEFAULT_ANGLE
    AllRounderDB.minimap.angle = angle % 360
    return AllRounderDB.minimap
end

local function position()
    -- El botón es propio y no protegido: se coloca también en combate para que no quede suelto tras recargar.
    if not button or not Minimap then
        return
    end
    local width = type(Minimap.GetWidth) == "function" and Minimap:GetWidth() or 150
    local angle = math.rad(settings().angle)
    local radius = width / 2 + 5
    button:ClearAllPoints()
    button:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * radius, math.sin(angle) * radius)
end

local function help()
    local command = SlashCmdList and SlashCmdList.ALLROUNDER
    if type(command) == "function" then
        command("help")
    end
end

local function click(mouseButton)
    if inCombat() then
        return
    end
    if mouseButton == "RightButton" then
        if type(AR.UI.OpenSettings) == "function" then
            AR.UI.OpenSettings()
        else
            help()
        end
    elseif type(AR.UI.Toggle) == "function" then
        AR.UI.Toggle()
    else
        help()
    end
end

local function tooltip(owner)
    if not GameTooltip or inCombat() then
        return
    end
    GameTooltip:SetOwner(owner, "ANCHOR_LEFT")
    GameTooltip:AddLine("AllRounder", 1, 0.82, 0, true)
    local results = AR.Engine:Results()
    local top = type(results) == "table" and results.top or {}
    if #top == 0 then
        GameTooltip:AddLine(AR.L.MINIMAP_NONE, 0.8, 0.8, 0.8, true)
    else
        for index = 1, math.min(#top, 3) do
            GameTooltip:AddLine(AR.Engine:FormatTitle(top[index]), 1, 1, 1, true)
        end
    end
    GameTooltip:AddLine(AR.L.MINIMAP_LEFT, 0.6, 0.8, 1, true)
    GameTooltip:AddLine(AR.L.MINIMAP_RIGHT, 0.6, 0.8, 1, true)
    GameTooltip:Show()
end

local function drag(self)
    if inCombat() or not self.dragging or not Minimap or not AR.Compat:has("GetCursorPosition") then
        return
    end
    local ok, x, y = AR.Compat:call(GetCursorPosition)
    if not ok then
        return
    end
    local scale = type(Minimap.GetEffectiveScale) == "function" and Minimap:GetEffectiveScale() or 1
    local cx, cy = Minimap:GetCenter()
    if not cx or not cy then
        return
    end
    local angle = math.deg(math.atan2(y / scale - cy, x / scale - cx))
    settings().angle = angle % 360
    position()
end

local function createButton()
    if button then
        button:Show()
        position()
        return
    end
    if not Minimap or type(CreateFrame) ~= "function" then
        return
    end
    button = CreateFrame("Button", nil, Minimap)
    button:SetSize(31, 31)
    button:SetFrameStrata("MEDIUM")
    button:SetFrameLevel(8)
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    button:RegisterForDrag("LeftButton")
    local background = button:CreateTexture(nil, "BACKGROUND")
    background:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
    background:SetSize(20, 20)
    background:SetPoint("CENTER", button, "CENTER", 0, 0)
    local icon = button:CreateTexture(nil, "ARTWORK")
    icon:SetTexture(ICON)
    icon:SetSize(20, 20)
    icon:SetPoint("CENTER", button, "CENTER", 0, 0)
    local border = button:CreateTexture(nil, "OVERLAY")
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    border:SetSize(53, 53)
    border:SetPoint("TOPLEFT", button, "TOPLEFT", 0, 0)
    local highlight = button:CreateTexture(nil, "HIGHLIGHT")
    highlight:SetTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    highlight:SetBlendMode("ADD")
    highlight:SetSize(31, 31)
    highlight:SetPoint("TOPLEFT", button, "TOPLEFT", 0, 0)
    button:SetScript("OnEnter", AR.Log:Wrap("Minimap:Tooltip", tooltip))
    button:SetScript("OnLeave", function()
        if GameTooltip and not inCombat() then
            GameTooltip:Hide()
        end
    end)
    button:SetScript("OnClick", AR.Log:Wrap("Minimap:Click", function(_, mouseButton)
        click(mouseButton)
    end))
    button:SetScript("OnDragStart", function(self)
        if not inCombat() then
            self.dragging = true
            self:SetScript("OnUpdate", AR.Log:Wrap("Minimap:Drag", drag))
        end
    end)
    button:SetScript("OnDragStop", function(self)
        self.dragging = false
        self:SetScript("OnUpdate", nil)
        position()
    end)
    position()
    button:Show()
end

local function reset()
    if inCombat() then
        return
    end
    settings().angle = DEFAULT_ANGLE
    position()
end

AR.Modules:Register("minimap", {
    requires = { "CreateFrame" },
    setting = "general.minimap",
    OnEnable = createButton,
    OnDisable = function()
        if button then
            button:Hide()
        end
    end,
})

AR.MinimapButton = { Reset = reset }
