local ADDON, AR = ...

-- Aviso de buffos: comida, campamento y buffos propios de la clase que el personaje conoce y no lleva.
-- Solo se recalcula fuera de combate y no se muestra descansando (ciudades y posadas).
local BuffWatch = {}
AR.BuffWatch = BuffWatch

local ICON = 26
local GAP = 4
local EXPIRING = 120
local RESTED_EXPIRING = 600
local RESTED_ITEM = 211527
local RESTED_SPELL = 429959
local CAMP_SPELL = 1229741
local FOOD_SPELL = 19705
local FOOD_NAMES = { ["Well Fed"] = true, ["Bien alimentado"] = true }
local FOOD_ICON = "Interface\\Icons\\INV_Misc_Food_14"
local CAMP_ICON = "Interface\\Icons\\INV_Misc_Bag_10"

-- Por clase, grupos de hechizos de los que basta con llevar uno (p. ej. una sola armadura de mago).
BuffWatch.CLASS_BUFFS = {
    DRUID = { { 1126 }, { 467 } },
    PRIEST = { { 1243 }, { 588 } },
    MAGE = { { 1459 }, { 168, 7302, 6117 } },
    WARLOCK = { { 687, 706 } },
    HUNTER = { { 13165, 13163 } },
    PALADIN = { { 19740, 19742 }, { 465, 7294, 19746 } },
    SHAMAN = { { 324 } },
}

local frame, icons = nil, {}

local function call(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, value = pcall(fn, ...)
    if ok then return value end
    return nil
end

local function spellName(id)
    local api = rawget(_G, "C_Spell")
    return call(api and api.GetSpellName, id) or call(rawget(_G, "GetSpellInfo"), id)
end

local function spellIcon(id)
    local api = rawget(_G, "C_Spell")
    return call(api and api.GetSpellTexture, id) or "Interface\\Icons\\INV_Misc_QuestionMark"
end

local function now()
    return tonumber(AR.State and AR.State.now) or call(rawget(_G, "GetTime")) or 0
end

-- Objetos: si la API falla se da por hecho que no hay objeto o que no está en reutilización.
local function itemCount(id)
    local api = rawget(_G, "C_Item")
    local fn = api and api.GetItemCount or rawget(_G, "GetItemCount")
    local ok, value = pcall(fn, id)
    if ok and tonumber(value) then return tonumber(value) end
    return 0
end

local function onCooldown(id, at)
    local api = rawget(_G, "C_Container")
    local fn = api and api.GetItemCooldown or rawget(_G, "GetItemCooldown")
    if type(fn) ~= "function" then return false end
    local ok, start, duration = pcall(fn, id)
    if not ok then return false end
    start, duration = tonumber(start), tonumber(duration)
    return start ~= nil and duration ~= nil and start > 0 and start + duration > at
end

-- Hechizos del mismo nombre (todos los rangos) según los datos de clase, para saber si lo conoce.
local function ranksOf(id, name, class)
    local ids = { id }
    for _, spell in ipairs(AR.Data.classSpells and AR.Data.classSpells[class] or {}) do
        if spell.name and (spell.name.en == name or spell.name.es == name) then ids[#ids + 1] = spell.id end
    end
    return ids
end

local function knows(ids)
    local isKnown = AR.State.spells and AR.State.spells.isKnown
    if type(isKnown) ~= "function" then return false end
    for _, id in ipairs(ids) do
        if isKnown(id) == true then return true end
    end
    return false
end

local function auraByName(auras)
    local byName, bySpell = {}, {}
    for _, aura in ipairs(auras or {}) do
        if aura.name then byName[aura.name] = aura end
        if aura.spellId then bySpell[aura.spellId] = aura end
    end
    return byName, bySpell
end

-- Lista de avisos: { key, name, icon, missing = true } o { ..., expires } si caduca pronto.
function BuffWatch:Items(state)
    state = state or AR.State
    local char = state.char or {}
    local items = {}
    local byName, bySpell = auraByName(state.auras)
    local function check(key, aura, name, icon)
        if not aura then
            items[#items + 1] = { key = key, name = name, icon = icon, missing = true }
        elseif aura.expirationTime and aura.expirationTime > 0 then
            local remaining = aura.expirationTime - now()
            if remaining > 0 and remaining <= EXPIRING then
                items[#items + 1] = { key = key, name = name, icon = icon, remaining = remaining }
            end
        end
    end
    local food
    local foodName = spellName(FOOD_SPELL)
    for name, aura in pairs(byName) do
        if FOOD_NAMES[name] or name == foodName then food = aura end
    end
    check("food", food, AR.L.BUFF_FOOD, FOOD_ICON)
    if (char.level or 0) >= 5 then
        check("camp", bySpell[CAMP_SPELL], AR.L.BUFF_CAMP, CAMP_ICON)
    end
    for index, group in ipairs(self.CLASS_BUFFS[char.class or ""] or {}) do
        local known, active
        for _, id in ipairs(group) do
            local name = spellName(id)
            if name and knows(ranksOf(id, name, char.class)) then
                known = known or { id = id, name = name }
                active = active or byName[name]
            end
        end
        if known then check("class" .. index, active, known.name, spellIcon(known.id)) end
    end
    -- Saco de dormir: solo con el objeto en la bolsa y fuera de reutilización; su beneficio caduca pronto.
    local level = tonumber(char.level) or 0
    if char.level ~= nil and level < 60 and itemCount(RESTED_ITEM) > 0 and not onCooldown(RESTED_ITEM, now()) then
        local rested = bySpell[RESTED_SPELL]
        if not rested then
            items[#items + 1] = { key = "rested", name = AR.L.BUFF_RESTED, icon = spellIcon(RESTED_SPELL), missing = true }
        elseif rested.expirationTime and rested.expirationTime > 0 then
            local remaining = rested.expirationTime - now()
            if remaining > 0 and remaining <= RESTED_EXPIRING then
                items[#items + 1] = { key = "rested", name = AR.L.BUFF_RESTED, icon = spellIcon(RESTED_SPELL), remaining = remaining }
            end
        end
    end
    return items
end

local function shouldShow(state)
    local char = state.char or {}
    return AR.Settings:Get("screen.buffs") ~= false and char.level ~= nil and char.resting ~= true
        and char.dead ~= true
end

local function format(seconds)
    seconds = math.max(0, math.floor(seconds))
    return string.format("%d:%02d", math.floor(seconds / 60), seconds % 60)
end

local function iconAt(index)
    local icon = icons[index]
    if icon then return icon end
    icon = CreateFrame("Frame", nil, frame)
    icon:SetSize(ICON, ICON)
    icon.texture = icon:CreateTexture(nil, "ARTWORK")
    icon.texture:SetAllPoints(icon)
    icon.cross = icon:CreateTexture(nil, "OVERLAY")
    icon.cross:SetSize(12, 12)
    icon.cross:SetPoint("TOPRIGHT", icon, "TOPRIGHT", 2, 2)
    icon.cross:SetTexture("Interface\\Buttons\\UI-GroupLoot-Pass")
    icon.label = AR.UI.Widgets.CreateText(icon, "small", AR.UI.Theme.colors.text)
    icon.label:SetPoint("TOP", icon, "BOTTOM", 0, -1)
    icons[index] = icon
    return icon
end

local function defaultPosition(target)
    local player = rawget(_G, "PlayerFrame")
    if player then
        target:SetPoint("BOTTOMLEFT", player, "TOPLEFT", 90, 4)
    else
        target:SetPoint("CENTER", UIParent, "CENTER", -260, -180)
    end
end

function BuffWatch:Build()
    if frame or AR.Screen.InCombat() then return frame end
    frame = AR.UI.Widgets.TryCreateFrame("Frame", nil, UIParent, "BackdropTemplate") or CreateFrame("Frame", nil, UIParent)
    frame:SetSize(ICON + 2 * GAP, ICON + 18)
    frame:SetFrameStrata("MEDIUM")
    AR.UI.Widgets.SetBackdrop(frame, { 0, 0, 0, 0.55 }, AR.UI.Theme.colors.border)
    frame:SetScript("OnEnter", function(self)
        local names = {}
        for _, item in ipairs(self.items or {}) do names[#names + 1] = item.name end
        AR.UI.Widgets.ShowTooltip(self, AR.L.BUFF_TITLE .. "\n" .. table.concat(names, "\n"))
    end)
    frame:SetScript("OnLeave", function() AR.UI.Widgets.HideTooltip() end)
    -- La cuenta atrás de lo que caduca solo avanza si se repinta: una vez por segundo mientras haya alguno.
    local elapsedTotal = 0
    frame:SetScript("OnUpdate", function(self, elapsed)
        if not self.ticking then return end
        elapsedTotal = elapsedTotal + (elapsed or 0)
        if elapsedTotal >= 1 then
            elapsedTotal = 0
            BuffWatch:Refresh()
        end
    end)
    AR.Screen:Register("buffs", frame, defaultPosition)
    frame:Hide()
    self.frame = frame
    return frame
end

function BuffWatch:Refresh()
    if AR.Screen.InCombat() then return end
    if not frame and not self:Build() then return end
    local state = AR.State
    local items = shouldShow(state) and self:Items(state) or {}
    frame.items = items
    frame.ticking = false
    for index, item in ipairs(items) do
        if item.remaining then frame.ticking = true end
        local icon = iconAt(index)
        icon:ClearAllPoints()
        icon:SetPoint("TOPLEFT", frame, "TOPLEFT", GAP + (index - 1) * (ICON + GAP), -GAP)
        icon.texture:SetTexture(item.icon)
        if icon.texture.SetDesaturated then icon.texture:SetDesaturated(item.missing == true) end
        if item.missing then icon.cross:Show() else icon.cross:Hide() end
        icon.label:SetText(item.missing and "" or format(item.remaining))
        icon:Show()
    end
    for index = #items + 1, #icons do icons[index]:Hide() end
    if #items == 0 then
        frame:Hide()
    else
        frame:SetSize(GAP + #items * (ICON + GAP), ICON + 18)
        frame:Show()
    end
end

AR.Settings:Define({ key = "screen.buffs", type = "toggle", default = true, section = "screen", label = "SCREEN_BUFFS", order = 1 })

AR.Modules:Register("buffwatch", {
    setting = "screen.buffs",
    OnEnable = function()
        BuffWatch:Build()
        BuffWatch:Refresh()
    end,
    OnDisable = function()
        if frame then frame:Hide() end
    end,
})

AR.StateManager:OnChange(function() BuffWatch:Refresh() end)
AR.Events:On("PLAYER_REGEN_ENABLED", function() BuffWatch:Refresh() end)
