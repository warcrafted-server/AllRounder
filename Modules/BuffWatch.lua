local ADDON, AR = ...

-- Aviso de buffos: comida, campamento y buffos propios de la clase que el personaje conoce y no lleva.
-- Solo se recalcula fuera de combate y no se muestra descansando en ciudades y posadas (sí en el saco).
local BuffWatch = {}
AR.BuffWatch = BuffWatch

local ICON = 30 -- como los iconos de beneficios de Blizzard
local DOCKED_LABEL = 34
local DOCKED_ICON = 28 -- dentro de la barra secundaria de Uniframe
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
    PRIEST = { { 1243, 21562 }, { 588 }, { 14752, 27681 } },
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
    local function check(key, aura, name, icon, spellID)
        if not aura then
            items[#items + 1] = { key = key, name = name, icon = icon, missing = true, spellID = spellID }
        elseif aura.expirationTime and aura.expirationTime > 0 then
            local remaining = aura.expirationTime - now()
            if remaining > 0 and remaining <= EXPIRING then
                items[#items + 1] = { key = key, name = name, icon = icon, remaining = remaining, spellID = spellID }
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
            if name then
                local ids = ranksOf(id, name, char.class)
                if knows(ids) then known = known or { id = id, name = name } end
                for _, rank in ipairs(ids) do active = active or bySpell[rank] end
                active = active or byName[name]
            end
        end
        if known then check("class" .. index, active, known.name, spellIcon(known.id), known.id) end
    end
    -- Saco de dormir: solo con el objeto en la bolsa y fuera de reutilización; su beneficio caduca pronto.
    local level = tonumber(char.level) or 0
    if char.level ~= nil and level < 60 and itemCount(RESTED_ITEM) > 0 and not onCooldown(RESTED_ITEM, now()) then
        local rested = bySpell[RESTED_SPELL]
        if not rested then
            items[#items + 1] = { key = "rested", name = AR.L.BUFF_RESTED, icon = spellIcon(RESTED_SPELL), missing = true,
                itemID = RESTED_ITEM }
        elseif rested.expirationTime and rested.expirationTime > 0 then
            local remaining = rested.expirationTime - now()
            if remaining > 0 and remaining <= RESTED_EXPIRING then
                items[#items + 1] = { key = "rested", name = AR.L.BUFF_RESTED, icon = spellIcon(RESTED_SPELL), remaining = remaining,
                    itemID = RESTED_ITEM }
            end
        end
    end
    return items
end

local function shouldShow(state)
    local char = state.char or {}
    -- El saco de dormir también pone en descanso, pero ahí sigue haciendo falta ver los buffos.
    local resting = char.resting == true and not (AR.Nap and AR.Nap.bagRest)
    return AR.Settings:Get("screen.buffs") ~= false and char.level ~= nil and not resting
        and char.dead ~= true
end

local function format(seconds)
    seconds = math.max(0, math.floor(seconds))
    return string.format("%d:%02d", math.floor(seconds / 60), seconds % 60)
end

-- Comida que da «Bien alimentado» en las bolsas: la de la descripción que lo dice.
local WELL_FED_TEXT = { "alimentado", "well fed" }

-- Al entrar, la descripción de casi toda la comida aún no ha llegado del servidor: lo que se
-- sabe se guarda en la cuenta, y lo que falta se pide y se vuelve a mirar cuando llega.
local pending = {}
local function knownFoods()
    AllRounderDB = type(AllRounderDB) == "table" and AllRounderDB or {}
    AllRounderDB.wellFed = type(AllRounderDB.wellFed) == "table" and AllRounderDB.wellFed or {}
    return AllRounderDB.wellFed
end

local function givesWellFed(itemID)
    local known = knownFoods()
    if known[itemID] ~= nil then return known[itemID] end
    local api = rawget(_G, "C_TooltipInfo")
    local data = api and call(api.GetItemByID, itemID)
    local lines = type(data) == "table" and type(data.lines) == "table" and data.lines or {}
    for _, line in ipairs(lines) do
        local text = type(line.leftText) == "string" and string.lower(line.leftText) or ""
        for _, needle in ipairs(WELL_FED_TEXT) do
            if string.find(text, needle, 1, true) then known[itemID] = true; return true end
        end
    end
    -- Con solo el nombre (o nada) la descripción no ha llegado: no se decide todavía.
    if #lines < 3 then
        pending[itemID] = true
        local item = rawget(_G, "C_Item")
        if item then call(item.RequestLoadItemDataByID, itemID) end
        return false
    end
    known[itemID] = false
    return false
end

-- Se repinta cada segundo con una cuenta atrás: la lista se guarda hasta que cambian las bolsas.
function BuffWatch:Foods()
    if self.foodCache then return self.foodCache end
    local container = rawget(_G, "C_Container")
    local instant = rawget(_G, "C_Item") and C_Item.GetItemInfoInstant or rawget(_G, "GetItemInfoInstant")
    if not container or type(container.GetContainerNumSlots) ~= "function" then return {} end
    local seen, list = {}, {}
    for bag = 0, 4 do
        for slot = 1, (call(container.GetContainerNumSlots, bag) or 0) do
            local itemID = call(container.GetContainerItemID, bag, slot)
            if itemID and not seen[itemID] then
                seen[itemID] = true
                local icon, classID, subclassID
                if type(instant) == "function" then
                    local ok, _, _, _, _, texture, class, subclass = pcall(instant, itemID)
                    if ok then icon, classID, subclassID = texture, class, subclass end
                end
                if classID == 0 and subclassID == 5 and givesWellFed(itemID) then
                    list[#list + 1] = { itemID = itemID, icon = icon, count = itemCount(itemID),
                        name = call(rawget(_G, "C_Item") and C_Item.GetItemNameByID, itemID) or ("item:" .. itemID) }
                end
            end
        end
    end
    table.sort(list, function(a, b) return a.name < b.name end)
    self.foodCache = list
    return list
end

local function charDB()
    AllRounderCharDB = type(AllRounderCharDB) == "table" and AllRounderCharDB or {}
    return AllRounderCharDB
end

-- La comida elegida si sigue en las bolsas; si no, la primera que haya.
function BuffWatch:ChosenFood(foods)
    foods = foods or self:Foods()
    local chosen = charDB().buffFood
    for _, food in ipairs(foods) do
        if food.itemID == chosen then return food end
    end
    return foods[1]
end

local function showIconTooltip(icon)
    local item = icon.item
    if not item or not GameTooltip then return end
    GameTooltip:SetOwner(icon, "ANCHOR_BOTTOM")
    if item.spellID and GameTooltip.SetSpellByID then
        GameTooltip:SetSpellByID(item.spellID)
    elseif icon.food and GameTooltip.SetItemByID then
        GameTooltip:SetItemByID(icon.food.itemID)
    elseif item.itemID and GameTooltip.SetItemByID then
        GameTooltip:SetItemByID(item.itemID)
    else
        GameTooltip:SetText(item.name or "", 1, 1, 1)
    end
    GameTooltip:AddLine(" ")
    if item.missing then
        GameTooltip:AddLine(string.format(AR.L.BUFF_MISSING, item.name or ""), 1, 0.3, 0.3)
    elseif item.remaining then
        GameTooltip:AddLine(string.format(AR.L.BUFF_EXPIRES, item.name or "", format(item.remaining)), 1, 0.82, 0)
    end
    if item.key == "food" then
        GameTooltip:AddLine(icon.food and string.format(AR.L.BUFF_FOOD_LEFT, icon.food.name) or AR.L.BUFF_FOOD_NONE, 0.6, 0.8, 1)
        GameTooltip:AddLine(AR.L.BUFF_FOOD_RIGHT, 0.6, 0.8, 1)
    elseif item.spellID then
        GameTooltip:AddLine(AR.L.BUFF_CLICK_CAST, 0.6, 0.8, 1)
    elseif item.itemID then
        GameTooltip:AddLine(AR.L.BUFF_CLICK_USE, 0.6, 0.8, 1)
    end
    GameTooltip:Show()
end

local function chooseFood(itemID)
    if AR.Screen.InCombat() then return end
    charDB().buffFood = itemID
    BuffWatch:Refresh()
end

local function openFoodMenu(owner)
    if AR.Screen.InCombat() then return end
    local foods = BuffWatch:Foods()
    local menu = rawget(_G, "MenuUtil")
    if #foods == 0 then
        if DEFAULT_CHAT_FRAME then DEFAULT_CHAT_FRAME:AddMessage(AR.L.BUFF_FOOD_NONE) end
        return
    end
    if not menu or type(menu.CreateContextMenu) ~= "function" then
        -- Sin menús del cliente: cada clic derecho pasa a la siguiente comida.
        local current = BuffWatch:ChosenFood(foods)
        local index = 1
        for i, food in ipairs(foods) do if current and food.itemID == current.itemID then index = i end end
        chooseFood(foods[index % #foods + 1].itemID)
        return
    end
    local chosen = BuffWatch:ChosenFood(foods)
    menu.CreateContextMenu(owner, function(_, root)
        root:CreateTitle(AR.L.BUFF_FOOD_MENU)
        for _, food in ipairs(foods) do
            local label = string.format("|T%s:16|t %s (%d)", tostring(food.icon or ""), food.name, food.count or 0)
            local radio = root:CreateRadio(label, function() return chosen and chosen.itemID == food.itemID end,
                function() chooseFood(food.itemID) end)
            -- Tooltip del objeto al pasar por encima, para comparar qué da cada comida.
            if radio and type(radio.SetTooltip) == "function" then
                pcall(radio.SetTooltip, radio, function(tooltip)
                    if tooltip and tooltip.SetItemByID then tooltip:SetItemByID(food.itemID) end
                end)
            end
        end
    end)
end

-- Botón seguro: el clic izquierdo lanza el beneficio o usa el objeto (comida, saco); el derecho
-- en la comida abre la lista para elegir. Los atributos solo cambian fuera de combate.
local function iconAt(index)
    local icon = icons[index]
    if icon then return icon end
    icon = CreateFrame("Button", nil, frame, "SecureActionButtonTemplate")
    icon:SetSize(BuffWatch.docked and DOCKED_ICON or ICON, BuffWatch.docked and DOCKED_ICON or ICON)
    -- Con «Usar al pulsar la tecla» activo el botón seguro solo actúa al bajar; sin él, al
    -- soltar. Registrando los dos, actúa en el que toque según el ajuste del jugador.
    icon:RegisterForClicks("AnyUp", "AnyDown")
    icon.texture = icon:CreateTexture(nil, "ARTWORK")
    icon.texture:SetAllPoints(icon)
    icon.texture:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    if BuffWatch.docked then
        -- Borde fino y redondeado: el icono del juego se ve entero y sus esquinas quedan tapadas.
        icon.texture:ClearAllPoints()
        icon.texture:SetPoint("TOPLEFT", icon, "TOPLEFT", 2, -2)
        icon.texture:SetPoint("BOTTOMRIGHT", icon, "BOTTOMRIGHT", -2, 2)
        local border = AR.UI.Widgets.TryCreateFrame("Frame", nil, icon, "BackdropTemplate")
        if border and border.SetBackdrop then
            border:SetAllPoints(icon)
            border:SetBackdrop({ edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 10 })
            border:SetBackdropBorderColor(0.78, 0.63, 0.12, 1)
        end
    end
    icon:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    icon.cross = icon:CreateTexture(nil, "OVERLAY")
    icon.cross:SetSize(BuffWatch.docked and 10 or 12, BuffWatch.docked and 10 or 12)
    icon.cross:SetPoint("TOPRIGHT", icon, "TOPRIGHT", 2, 2)
    icon.cross:SetTexture("Interface\\Buttons\\UI-GroupLoot-Pass")
    icon.label = AR.UI.Widgets.CreateText(icon, "small", AR.UI.Theme.colors.text)
    if BuffWatch.docked then
        icon.label:SetPoint("LEFT", icon, "RIGHT", 3, 0)
    else
        icon.label:SetPoint("TOP", icon, "BOTTOM", 0, -1)
    end
    icon:SetScript("OnEnter", showIconTooltip)
    icon:SetScript("OnLeave", function(self)
        if GameTooltip and GameTooltip:IsOwned(self) then GameTooltip:Hide() end
    end)
    icon:HookScript("PostClick", function(self, button, down)
        if down then return end
        if button == "RightButton" and self.item and self.item.key == "food" then openFoodMenu(self) end
    end)
    icons[index] = icon
    return icon
end

local function setAction(icon, item)
    icon.food = nil
    if type(icon.SetAttribute) ~= "function" then return end
    icon:SetAttribute("type1", nil)
    icon:SetAttribute("spell1", nil)
    icon:SetAttribute("item1", nil)
    icon:SetAttribute("unit1", nil)
    if item.spellID then
        icon:SetAttribute("type1", "spell")
        icon:SetAttribute("spell1", item.name)
        icon:SetAttribute("unit1", "player")
    elseif item.key == "food" then
        icon.food = BuffWatch:ChosenFood()
        if icon.food then
            icon:SetAttribute("type1", "item")
            icon:SetAttribute("item1", "item:" .. icon.food.itemID)
        end
    elseif item.itemID then
        icon:SetAttribute("type1", "item")
        icon:SetAttribute("item1", "item:" .. item.itemID)
    end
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
    -- En Uniframe va en la barra secundaria, junto al oro por hora.
    local subBar = _G.Uniframe and _G.Uniframe.SubBar
    self.docked = subBar and subBar:Attach("allrounder-buffs", frame, { order = 20 }) == true or false
    self.frame = frame
    return frame
end

-- De muestra mientras se colocan los elementos en pantalla: sin acción al pulsarlos.
local function sample()
    if AR.Settings:Get("screen.buffs") == false then return {} end
    return { { key = "sample1", name = AR.L.BUFF_FOOD, missing = true, icon = "Interface\\Icons\\INV_Misc_Food_15" },
        { key = "sample2", name = AR.L.BUFF_CAMP, remaining = 245, icon = "Interface\\Icons\\Spell_Fire_Fire" } }
end

function BuffWatch:Refresh()
    if AR.Screen.InCombat() then return end
    if not frame and not self:Build() then return end
    local state = AR.State
    local items = AR.Screen.preview and sample() or shouldShow(state) and self:Items(state) or {}
    frame.items = items
    frame.ticking = false
    local x = 0
    for index, item in ipairs(items) do
        if item.remaining then frame.ticking = true end
        local icon = iconAt(index)
        icon:ClearAllPoints()
        if self.docked then
            icon:SetPoint("LEFT", frame, "LEFT", x, 0)
        else
            icon:SetPoint("TOPLEFT", frame, "TOPLEFT", GAP + (index - 1) * (ICON + GAP), -GAP)
        end
        icon.item = item
        setAction(icon, item)
        -- En color: la cruz ya dice que falta. La comida enseña la que se va a comer.
        icon.texture:SetTexture(item.key == "food" and icon.food and icon.food.icon or item.icon)
        if item.missing then icon.cross:Show() else icon.cross:Hide() end
        icon.label:SetText(item.missing and "" or format(item.remaining))
        -- La cuenta atrás va a la derecha del icono; el ancho es fijo para que no baile cada segundo.
        x = x + DOCKED_ICON + GAP + (item.missing and 0 or DOCKED_LABEL)
        icon:Show()
    end
    for index = #items + 1, #icons do icons[index]:Hide() end
    if #items == 0 then
        frame:Hide()
    elseif self.docked then
        frame:SetSize(x - GAP, DOCKED_ICON)
        frame:Show()
    else
        frame:SetSize(GAP + #items * (ICON + GAP), ICON + 16)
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
-- Al entrar en combate la muestra se quita aquí: Refresh ya no toca los botones seguros.
AR.Listen("PREVIEW_CHANGED", function(value)
    if not value and frame and not InCombatLockdown() then frame:Hide() end
    BuffWatch:Refresh()
end)
AR.Events:On("PLAYER_REGEN_ENABLED", function() BuffWatch:Refresh() end)
AR.Events:On("BAG_UPDATE_DELAYED", function()
    BuffWatch.foodCache = nil
    BuffWatch:Refresh()
end)
-- Llegan de una en una: se espera medio segundo para rehacer la lista una sola vez.
local recheck = false
local function itemArrived(_, itemID)
    if not pending[itemID] then return end
    pending[itemID] = nil
    if recheck then return end
    recheck = true
    local after = rawget(_G, "C_Timer") and C_Timer.After
    local function redo() recheck = false; BuffWatch.foodCache = nil; BuffWatch:Refresh() end
    if type(after) == "function" then after(0.5, redo) else redo() end
end
AR.Events:On("ITEM_DATA_LOAD_RESULT", itemArrived)
AR.Events:On("GET_ITEM_INFO_RECEIVED", itemArrived)
