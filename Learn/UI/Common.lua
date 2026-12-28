local ADDON, AR = ...
local NS = AR.Learn

-- Piezas que comparten hechizos, talentos y colección: nombres del cliente,
-- estados de la fila, carga diferida de datos y refresco de la pestaña visible.
NS.UI = NS.UI or {}
local Common = {}
NS.UI.Common = Common

local L, Theme = NS.L, NS.UI.Theme
local requested = { items = {}, spells = {} }
local CLASS_TOKENS = NS.CLASS_TOKENS

local function callFirst(owner, names, ...)
    if type(owner) ~= "table" then return nil end
    for _, name in ipairs(names) do
        local fn = owner[name]
        if type(fn) == "function" then
            local ok, value = pcall(fn, ...)
            if ok and value ~= nil then return value end
        end
    end
    return nil
end

local function stringValue(value)
    if type(value) == "string" and value ~= "" then return value end
    return nil
end

function Common.ItemName(itemID)
    if type(itemID) ~= "number" or itemID <= 0 then return nil end
    local name = stringValue(callFirst(C_Item, { "GetItemNameByID" }, itemID))
    if name then return name end
    if type(GetItemInfo) == "function" then
        local ok, value = pcall(GetItemInfo, itemID)
        if ok then return stringValue(value) end
    end
    return nil
end

function Common.ItemIcon(itemID)
    if type(itemID) ~= "number" or itemID <= 0 then return nil end
    local icon = callFirst(C_Item, { "GetItemIconByID" }, itemID)
    if icon ~= nil and icon ~= 0 then return icon end
    if type(GetItemIcon) == "function" then
        local ok, value = pcall(GetItemIcon, itemID)
        if ok and value ~= nil and value ~= 0 then return value end
    end
    return nil
end

function Common.SpellName(spellID)
    if type(spellID) ~= "number" or spellID <= 0 then return nil end
    local name = stringValue(callFirst(C_Spell, { "GetSpellName" }, spellID))
    if name then return name end
    if type(GetSpellInfo) == "function" then
        local ok, value = pcall(GetSpellInfo, spellID)
        if ok then return stringValue(value) end
    end
    return nil
end

function Common.SpellTexture(spellID)
    if type(spellID) ~= "number" or spellID <= 0 then return nil end
    local icon = callFirst(C_Spell, { "GetSpellTexture" }, spellID)
    if icon == nil and type(GetSpellTexture) == "function" then
        local ok, value = pcall(GetSpellTexture, spellID)
        icon = ok and value or nil
    end
    if icon ~= nil and icon ~= 0 then return icon end
    return nil
end

-- La descripción del cliente puede llegar más tarde: se pide igual que el nombre.
function Common.SpellDescription(spellID)
    if type(spellID) ~= "number" or spellID <= 0 then return nil end
    local text = stringValue(callFirst(C_Spell, { "GetSpellDescription" }, spellID))
    if text then return text end
    if type(GetSpellDescription) == "function" then
        local ok, value = pcall(GetSpellDescription, spellID)
        if ok then return stringValue(value) end
    end
    return nil
end

-- La tabla de nombres del cliente llega en pares es/en, como las de NS.Data.
function Common.Localized(row)
    if type(row) ~= "table" then return nil end
    local spanish = NS.L._active == NS.L._esES
    if spanish then return row[1] or row[2] end
    return row[2] or row[1]
end

function Common.ProfessionName(profID)
    local meta = NS.Data and NS.Data.meta and NS.Data.meta.profesiones
    local name = Common.Localized(meta and meta[profID])
    if name then return name end
    if type(profID) ~= "number" then return nil end
    return string.format(L.PROFESSION_FALLBACK, profID)
end

function Common.ClassName(classID)
    if type(classID) ~= "number" then return nil end
    local info = callFirst(C_CreatureInfo, { "GetClassInfo" }, classID)
    if type(info) == "table" and stringValue(info.className) then return info.className end
    local token = CLASS_TOKENS[classID]
    local names = token and LOCALIZED_CLASS_NAMES_MALE
    if type(names) == "table" and stringValue(names[token]) then return names[token] end
    return string.format(L.CLASS_FALLBACK, classID)
end

function Common.ZoneName(uiMap)
    if type(uiMap) ~= "number" then return nil end
    local info = callFirst(C_Map, { "GetMapInfo" }, uiMap)
    if type(info) == "table" and stringValue(info.name) then return info.name end
    return nil
end

function Common.CurrentMap()
    if type(C_Map) ~= "table" or type(C_Map.GetBestMapForUnit) ~= "function" then return nil end
    local ok, map = pcall(C_Map.GetBestMapForUnit, "player")
    if ok and type(map) == "number" then return map end
    return nil
end

function Common.Money(value)
    if type(value) ~= "number" or value <= 0 then return nil end
    return AR.Engine.Providers.Money(value)
end

-- "Zona (x, y)" con la zona del cliente; solo si la fuente trae la posición completa.
function Common.SourcePosition(source)
    if type(source) ~= "table" then return nil end
    if type(source.uiMap) ~= "number" or type(source.x) ~= "number" or type(source.y) ~= "number" then return nil end
    local zone = Common.ZoneName(source.uiMap) or string.format(L.MAP_FALLBACK, source.uiMap)
    return string.format(L.SOURCE_COORDS, zone, source.x, source.y)
end

local function sourcePriority(source, currentMap)
    if type(currentMap) == "number" and source.uiMap == currentMap then return 0 end
    if Common.SourcePosition(source) then return 1 end
    return 2
end

local function isEventSource(source)
    return type(source) == "table" and source.holiday ~= nil
end

-- table.sort no es estable: el índice original conserva el orden de los datos en cada grupo.
-- Las fuentes de evento van al final de la lista.
function Common.SortSources(list, currentMap)
    local order = {}
    for index, source in ipairs(list) do order[source] = index end
    table.sort(list, function(a, b)
        local ea, eb = isEventSource(a), isEventSource(b)
        if ea ~= eb then return not ea end
        local pa, pb = sourcePriority(a, currentMap), sourcePriority(b, currentMap)
        if pa ~= pb then return pa < pb end
        return order[a] < order[b]
    end)
    return list
end

function Common.EventLast(list)
    if type(list) ~= "table" then return list end
    local normal, events = {}, {}
    for _, source in ipairs(list) do
        if isEventSource(source) then events[#events + 1] = source
        else normal[#normal + 1] = source end
    end
    for index = 1, #list do list[index] = nil end
    for _, source in ipairs(normal) do list[#list + 1] = source end
    for _, source in ipairs(events) do list[#list + 1] = source end
    return list
end

function Common.EventLabel(source)
    if not isEventSource(source) then return nil end
    local Holidays = NS.Holidays
    local name = Holidays and Holidays:Name(source.holiday) or tostring(source.holiday)
    local active = Holidays and Holidays:IsActive(source.holiday) or false
    local key = active and "EVENT_ACTIVE" or "EVENT_ONLY"
    return string.format(L[key] or tostring(name), name)
end

function Common.SourceName(source)
    if type(source) ~= "table" then return "" end
    if source.nombre then return source.nombre end
    if source.tipo == "quest" then return string.format(L.SOURCE_QUEST_NAME, source.quest or 0) end
    if source.tipo == "object" then return string.format(L.SOURCE_OBJECT_NAME, source.objeto or 0) end
    return string.format(L.SOURCE_NPC_NAME, source.npc or 0)
end

local STATE_COLOR_KEYS = {
    known = "statusKnown",
    available = "statusAvailable",
    soon = "statusSoon",
    far = "statusFar",
    locked = "statusUnavailable",
    unavailable = "statusUnavailable",
    unknown = "statusUnknown",
    missing = "statusMissing",
}

function Common.StateLabel(state)
    local key = "STATE_" .. string.upper(tostring(state or "unknown"))
    return L[key]
end

function Common.StateColor(state, onDark)
    local colors = Theme and Theme.colors or {}
    local shown = state == "locked" and "unavailable" or state
    if onDark and type(colors.statusOnDark) == "table" then
        return colors.statusOnDark[shown] or colors.statusOnDark.unknown
    end
    local key = STATE_COLOR_KEYS[shown]
    return key and colors[key] or colors.statusUnknown
end

-- La clase k ocupa el bit 1<<(k-1); sin máscara no hay restricción de clase.
local function classAllowed(mask, classID)
    if type(mask) ~= "number" or mask <= 0 then return true end
    if type(classID) ~= "number" then return false end
    local bit = 2 ^ (classID - 1)
    return math.floor(mask / bit) % 2 == 1
end

-- Solo se puede llegar a lo bloqueado por habilidad o nivel; el resto es «no disponible».
local function canReach(entry, char)
    if type(char) ~= "table" then return false end
    if entry.category ~= nil then
        if entry.category == "weapon" then return classAllowed(entry.c, char.class) end
        if entry.category == "hunterPet" then return char.class == 3 end
        if entry.category == "warlockPet" then return char.class == 9 end
        return entry.class == nil or entry.class == char.class
    end
    return entry.class ~= nil and entry.class == char.class
end

-- Texto y color de una entrada en cualquier sitio; el tercer valor es el estado mostrado.
function Common.StateInfo(entry, char, onDark)
    if type(entry) ~= "table" then
        return Common.StateLabel("unknown"), Common.StateColor("unknown", onDark), "unknown"
    end
    local learning = entry.category ~= nil or entry.class ~= nil
    local state
    if learning then
        state = NS.DB.Status(entry, char)
    elseif type(NS.DB.CollectStatus) == "function" then
        state = NS.DB.CollectStatus(entry)
    else
        state = "unknown"
    end
    local shown = state
    local talent = state == "locked" and learning and NS.DB.NeedsTalent(entry, char)
    if state == "locked" then
        shown = not talent and canReach(entry, char) and "far" or "unavailable"
    end
    local text
    if shown == "soon" or shown == "far" then
        local level = tonumber(entry.nivel)
        if level and level > 0 then
            text = string.format(L["STATE_" .. string.upper(shown) .. "_LEVEL"], math.floor(level))
        else
            text = Common.StateLabel(shown)
        end
    elseif talent then
        text = L.TALENT_META
    elseif shown == "unavailable" then
        text = L.STATE_UNAVAILABLE or Common.StateLabel(shown)
    else
        text = Common.StateLabel(shown)
    end
    return text, Common.StateColor(shown, onDark), shown
end

function Common.SpellTitle(entry)
    return Common.SpellName(entry and entry.id) or string.format(L.SPELL_FALLBACK, entry and entry.id or 0)
end

-- Solo se pide cada id una vez, aunque el cliente tarde en tenerlo.
function Common.RequestItem(itemID)
    if type(itemID) ~= "number" or itemID <= 0 or requested.items[itemID] then return end
    requested.items[itemID] = true
    if type(C_Item) == "table" and type(C_Item.RequestLoadItemDataByID) == "function" then
        pcall(C_Item.RequestLoadItemDataByID, itemID)
    end
end

function Common.RequestSpell(spellID)
    if type(spellID) ~= "number" or spellID <= 0 or requested.spells[spellID] then return end
    requested.spells[spellID] = true
    if type(C_Spell) == "table" and type(C_Spell.RequestLoadSpellData) == "function" then
        pcall(C_Spell.RequestLoadSpellData, spellID)
    end
end

function Common.RequestSpellEntry(entry)
    if type(entry) ~= "table" then return end
    if not Common.SpellName(entry.id) then Common.RequestSpell(entry.id) end
end

-- Varios eventos de datos pueden llegar seguidos: solo se refresca la última vez.
local refreshToken = 0
function Common.ScheduleRefresh(delay)
    -- Sin una vista de este bloque a la vista no hay nada que repintar.
    if not NS.UI.Main or not NS.UI.Main:IsVisible() then return end
    local function run() NS.UI.Main:Refresh() end
    if type(C_Timer) ~= "table" or type(C_Timer.After) ~= "function" then
        run()
        return
    end
    refreshToken = refreshToken + 1
    local mine = refreshToken
    C_Timer.After(delay or 0.1, function()
        if mine == refreshToken then run() end
    end)
end

for _, event in ipairs({ "ITEM_DATA_LOAD_RESULT", "GET_ITEM_INFO_RECEIVED", "SPELL_DATA_LOAD_RESULT" }) do
    NS.Events:On(event, function() Common.ScheduleRefresh(0.1) end)
end

for _, event in ipairs({ "SPELLS_CHANGED", "PLAYER_LEVEL_UP" }) do
    NS.Events:OnThrottled(event, function() Common.ScheduleRefresh(0.2) end)
end
