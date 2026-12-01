local ADDON, AR = ...

-- Destello sobre el objeto interactuable más cercano: menas, plantas, tesoros y objetos de misión.
-- Con las CVars de objetivo suave el juego crea una placa para la unidad «softinteract». Solo se lee
-- esa placa (posición e icono): no se crea nada dentro de ella ni se tocan su marco, sus texturas o
-- su alfa, que es lo que provoca el error de acción bloqueada del destello de FarmAdvisor.
local Glow = { active = false, blocked = false, pendingRestore = false }
AR.Glow = Glow

local CVARS = { "SoftTargetInteract", "SoftTargetIconGameObject", "SoftTargetInteractArc",
    "SoftTargetInteractOnlyInRange", "SoftTargetWorldtextSize", "SoftTargetInteractRange" }
local KINDS = { herb = "glow.herb", ore = "glow.ore", chest = "glow.chest", quest = "glow.quest" }

local frame, driver, textures = nil, nil, {}

local function global(name)
    return rawget(_G, name)
end
local function secret(value)
    local fn = global("issecretvalue")
    if type(fn) ~= "function" then return false end
    local ok, result = pcall(fn, value)
    return ok and result == true
end
local function inCombat()
    if AR.State and AR.State.inCombat then return true end
    local fn = global("InCombatLockdown")
    if type(fn) ~= "function" then return false end
    local ok, value = pcall(fn)
    return ok and value == true
end
local function cvarFunction(name)
    local container = global("C_CVar")
    if type(container) == "table" and type(container[name]) == "function" then return container[name] end
    return global(name)
end
local function cvarGet(name)
    local fn = cvarFunction("GetCVar")
    if type(fn) ~= "function" then return nil end
    local ok, value = pcall(fn, name)
    if not ok or secret(value) then return nil end
    if type(value) == "number" then return tostring(value) end
    if type(value) ~= "string" then return nil end
    return value
end
local function cvarSet(name, value)
    local fn = cvarFunction("SetCVar")
    if type(fn) ~= "function" then return false end
    return pcall(fn, name, tostring(value))
end
local function addonLoaded(name)
    local container = global("C_AddOns")
    local fn = type(container) == "table" and container.IsAddOnLoaded
    if type(fn) ~= "function" then fn = global("IsAddOnLoaded") end
    if type(fn) ~= "function" then return false end
    local ok, loaded = pcall(fn, name)
    return ok and loaded == true
end
-- El destello de FarmAdvisor (NodeGlow) sí toca las placas: mientras esté activo no se activa el nuestro.
local function farmGlowActive()
    if not addonLoaded("FarmAdvisor") then return false end
    local db = global("FarmAdvisorDB")
    if type(db) ~= "table" then return false end
    local ok, active = pcall(function()
        local options = db.options
        if type(options) ~= "table" then return false end
        return options.nodeGlow == true
    end)
    if not ok or secret(active) then return false end
    return active == true
end
local function plate()
    local container = global("C_NamePlate")
    local fn = type(container) == "table" and container.GetNamePlateForUnit
    if type(fn) ~= "function" then fn = global("GetNamePlateForUnit") end
    if type(fn) ~= "function" then return nil end
    local ok, result = pcall(fn, "softinteract")
    if not ok or type(result) ~= "table" then return nil end
    return result
end
local function softGUID()
    local fn = global("UnitGUID")
    if type(fn) ~= "function" then return nil end
    local ok, value = pcall(fn, "softinteract")
    if not ok or type(value) ~= "string" or secret(value) then return nil end
    return value
end
local function iconData(value)
    local ok, atlas, texture = pcall(function()
        local unitFrame = value.UnitFrame
        local soft = type(unitFrame) == "table" and unitFrame.SoftTargetFrame
        local icon = type(soft) == "table" and soft.Icon
        if type(icon) ~= "table" then return nil, nil end
        local foundAtlas, foundTexture
        if type(icon.GetAtlas) == "function" then
            local got, result = pcall(icon.GetAtlas, icon)
            if got and type(result) == "string" and not secret(result) then foundAtlas = result end
        end
        if type(icon.GetTexture) == "function" then
            local got, result = pcall(icon.GetTexture, icon)
            if got and type(result) == "string" and not secret(result) then foundTexture = result end
        end
        return foundAtlas, foundTexture
    end)
    if not ok then return nil, nil end
    return atlas, texture
end
local function kindOf(atlas, texture)
    for _, value in ipairs({ atlas, texture }) do
        if type(value) == "string" then
            local lower = value:lower()
            if lower:find("treasure", 1, true) or lower:find("chest", 1, true) then return "chest" end
            if lower:find("herb", 1, true) then return "herb" end
            if lower:find("mining", 1, true) or lower:find("mine", 1, true) then return "ore" end
            if lower:find("quest", 1, true) then return "quest" end
        end
    end
    return nil
end
local function decide(value)
    local atlas, texture = iconData(value)
    local guid = softGUID()
    local isObject = guid ~= nil and guid:sub(1, 11) == "GameObject-"
    if guid and not isObject then return nil end
    local kind = kindOf(atlas, texture)
    if AR.Settings:Get("glow.all") then
        if kind or isObject then return kind or "any" end
        return nil
    end
    if kind then
        if AR.Settings:Get(KINDS[kind]) == false then return nil end
        return kind
    end
    -- Sin icono (p. ej. con SoftTargetIconGameObject=0) no hay forma de saber de qué tipo es el
    -- objeto. Limitación: se destella todo GameObject si algún tipo está activo o si se activa
    -- «Cualquier objeto», sin poder distinguir una mena de una planta.
    if isObject and (AR.Settings:Get("glow.herb") or AR.Settings:Get("glow.ore")
        or AR.Settings:Get("glow.chest") or AR.Settings:Get("glow.quest")) then
        return "any"
    end
    return nil
end
local function pulse(region)
    if type(region.CreateAnimationGroup) ~= "function" then return end
    local ok, group = pcall(region.CreateAnimationGroup, region)
    if not ok or type(group) ~= "table" then return end
    if type(group.SetLooping) == "function" then pcall(group.SetLooping, group, "BOUNCE") end
    local created, animation = pcall(group.CreateAnimation, group, "Alpha")
    if not created or type(animation) ~= "table" then return end
    pcall(animation.SetFromAlpha, animation, 0.15)
    pcall(animation.SetToAlpha, animation, 1)
    pcall(animation.SetDuration, animation, 0.8)
    if type(group.Play) == "function" then pcall(group.Play, group) end
end
local function star(size)
    local region = frame:CreateTexture(nil, "BACKGROUND")
    region:SetTexture("Interface\\Cooldown\\star4")
    region:SetSize(size, size)
    region:SetPoint("CENTER", frame, "CENTER", 0, 0)
    region:SetBlendMode("ADD")
    region:SetAlpha(0.15)
    pulse(region)
    return region
end
local function makeFrame()
    if frame then return frame end
    if type(CreateFrame) ~= "function" then return nil end
    frame = CreateFrame("Frame", nil, UIParent)
    frame:SetSize(80, 80)
    frame:SetFrameStrata("LOW")
    frame:Hide()
    textures = { star(72), star(44) }
    Glow.frame, Glow.textures = frame, textures
    return frame
end
local function hide()
    if frame then frame:Hide() end
end
local function place(value)
    if not frame then return false end
    local ok, x, y = pcall(value.GetCenter, value)
    if not ok or type(x) ~= "number" or type(y) ~= "number" then return false end
    local gotPlate, plateScale = pcall(value.GetEffectiveScale, value)
    if not gotPlate or type(plateScale) ~= "number" or plateScale <= 0 then plateScale = 1 end
    local gotUI, uiScale = pcall(UIParent.GetEffectiveScale, UIParent)
    if not gotUI or type(uiScale) ~= "number" or uiScale <= 0 then uiScale = 1 end
    frame:ClearAllPoints()
    frame:SetPoint("CENTER", UIParent, "BOTTOMLEFT", x * plateScale / uiScale, y * plateScale / uiScale)
    return true
end
function Glow:Refresh()
    if not self.active or self.blocked then hide(); return end
    if inCombat() then hide(); return end
    local value = plate()
    if type(value) ~= "table" then hide(); return end
    local kind = decide(value)
    if not kind then hide(); return end
    if not makeFrame() then return end
    if not place(value) then hide(); return end
    self.kind = kind
    frame:SetAlpha(AR.Settings:Get("glow.brightness") or 1)
    frame:Show()
end
local function saveCVars()
    if type(AllRounderDB) ~= "table" then return end
    if type(AllRounderDB.glowSaved) == "table" then return end
    local saved = {}
    for _, name in ipairs(CVARS) do saved[name] = cvarGet(name) end
    AllRounderDB.glowSaved = saved
end
local function restoreCVars()
    if type(AllRounderDB) ~= "table" then return end
    local saved = AllRounderDB.glowSaved
    if type(saved) ~= "table" then return end
    for _, name in ipairs(CVARS) do
        local value = saved[name]
        if type(value) == "string" then cvarSet(name, value) end
    end
    AllRounderDB.glowSaved = nil
end
local function desired()
    return {
        SoftTargetInteract = "3",
        SoftTargetIconGameObject = AR.Settings:Get("glow.hideIcon") and "0" or "1",
        SoftTargetInteractArc = "2",
        SoftTargetInteractOnlyInRange = "0",
        SoftTargetWorldtextSize = "0",
        SoftTargetInteractRange = tostring(math.floor((AR.Settings:Get("glow.range") or 30) + 0.5)),
    }
end
function Glow:Apply()
    if not self.active or self.blocked then return false end
    if inCombat() then return false end
    saveCVars()
    local values = desired()
    for _, name in ipairs(CVARS) do cvarSet(name, values[name]) end
    return true
end
local function restore()
    if inCombat() then
        Glow.pendingRestore = true
        return false
    end
    Glow.pendingRestore = false
    restoreCVars()
    return true
end
function Glow:Diagnostics()
    local value = plate()
    local atlas, texture = iconData(value)
    local guid = softGUID()
    local cvars = {}
    for _, name in ipairs(CVARS) do
        local current = cvarGet(name)
        cvars[name] = current == nil and "unknown" or current
    end
    return {
        enabled = self.active and not self.blocked,
        blocked = self.blocked,
        combat = inCombat(),
        plate = type(value) == "table",
        kind = (type(value) == "table" and kindOf(atlas, texture)) or self.kind or "none",
        atlas = atlas or "none",
        texture = texture or "none",
        guid = guid and guid:match("^[^-]+") or "unknown",
        cvars = cvars,
    }
end

AR.Settings:Define({ key = "glow.enabled", type = "toggle", default = false, section = "glow", label = "GLOW_ENABLED", order = 1 })
AR.Settings:Define({ key = "glow.brightness", type = "number", min = 0.1, max = 1, step = 0.05, percent = true, default = 0.6, section = "glow", label = "GLOW_BRIGHTNESS", order = 2 })
AR.Settings:Define({ key = "glow.range", type = "number", min = 5, max = 30, step = 1, default = 30, section = "glow", label = "GLOW_RANGE", order = 3 })
AR.Settings:Define({ key = "glow.herb", type = "toggle", default = true, section = "glow", label = "GLOW_HERB", order = 4 })
AR.Settings:Define({ key = "glow.ore", type = "toggle", default = true, section = "glow", label = "GLOW_ORE", order = 5 })
AR.Settings:Define({ key = "glow.chest", type = "toggle", default = true, section = "glow", label = "GLOW_CHEST", order = 6 })
AR.Settings:Define({ key = "glow.quest", type = "toggle", default = true, section = "glow", label = "GLOW_QUEST", order = 7 })
AR.Settings:Define({ key = "glow.all", type = "toggle", default = false, section = "glow", label = "GLOW_ALL", order = 8 })
AR.Settings:Define({ key = "glow.hideIcon", type = "toggle", default = false, section = "glow", label = "GLOW_HIDEICON", order = 9 })

AR.Modules:Register("glow", {
    setting = "glow.enabled",
    OnEnable = function()
        if farmGlowActive() then
            Glow.active, Glow.blocked = false, true
            hide()
            if not Glow.warned then
                Glow.warned = true
                AR.Log:Info("Glow", AR.L.GLOW_CONFLICT)
            end
            return
        end
        Glow.blocked = false
        Glow.active = true
        makeFrame()
        Glow:Apply()
        if not driver then driver = CreateFrame("Frame") end
        driver:SetScript("OnUpdate", function()
            if not Glow.active or Glow.blocked then return end
            if inCombat() then hide(); return end
            if not frame or not frame:IsShown() then return end
            local value = plate()
            if not value or not place(value) then hide() end
        end)
        Glow:Refresh()
    end,
    OnDisable = function()
        Glow.active = false
        if driver then driver:SetScript("OnUpdate", nil) end
        hide()
        restore()
    end,
})

AR.Settings:OnChange(function(key)
    if type(key) ~= "string" or not key:match("^glow%.") then return end
    if key == "glow.range" or key == "glow.hideIcon" then
        Glow:Apply()
    end
    Glow:Refresh()
end)

local function refresh() Glow:Refresh() end
AR.Events:On("PLAYER_SOFT_INTERACT_CHANGED", refresh)
AR.Events:On("NAME_PLATE_UNIT_ADDED", refresh)
AR.Events:On("NAME_PLATE_UNIT_REMOVED", refresh)
AR.Events:On("PLAYER_REGEN_DISABLED", function() hide() end)
AR.Events:On("PLAYER_REGEN_ENABLED", function()
    if Glow.pendingRestore then restore() end
    if Glow.active and not Glow.blocked then Glow:Apply(); Glow:Refresh() end
end)
AR.Events:On("PLAYER_ENTERING_WORLD", function()
    if Glow.active and not Glow.blocked then Glow:Apply(); Glow:Refresh() end
end)
AR.Events:On("PLAYER_LOGOUT", function()
    if not inCombat() then restoreCVars() end
end)
