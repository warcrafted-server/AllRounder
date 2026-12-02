local ADDON, AR = ...
AllRounder = AR
local function say(message)
    if type(DEFAULT_CHAT_FRAME) == "table" and type(DEFAULT_CHAT_FRAME.AddMessage) == "function" then
        DEFAULT_CHAT_FRAME:AddMessage("|cff80d0ffAllRounder:|r " .. tostring(message))
    elseif type(print) == "function" then print("AllRounder: " .. tostring(message)) end
end
AR.Say = say
local L = AR.L
function AR.SetLocale()
    local language = AR.Settings:Get("general.language")
    if language == "auto" then
        local locale = type(GetLocale) == "function" and GetLocale() or "enUS"
        language = (locale == "esES" or locale == "esMX") and "esES" or "enUS"
    end
    AR.L._active = language == "esES" and AR.L._esES or AR.L._enUS
end
local function help() say(L.HELP) end

-- Texto original tras la palabra de acción: los enlaces distinguen mayúsculas y llevan espacios.
local function restOf(text)
    return (text:match("^%s*%S+%s*(.-)%s*$") or "")
end

local WHERE_GROUPS = { "kill", "buy", "gather", "craft" }

local function secret(value)
    local fn = rawget(_G, "issecretvalue")
    if type(fn) ~= "function" then return false end
    local ok, result = pcall(fn, value)
    return ok and result == true
end

-- PNJ del objetivo, con la misma forma de GUID que usa el tooltip.
local function targetNpcID()
    local get = rawget(_G, "UnitGUID")
    if type(get) ~= "function" then return nil end
    local ok, guid = pcall(get, "target")
    if not ok or secret(guid) or type(guid) ~= "string" then return nil end
    local kind, id = guid:match("^([^-]+)%-[^-]+%-[^-]+%-[^-]+%-[^-]+%-(%d+)%-")
    if kind ~= "Creature" and kind ~= "Vehicle" then return nil end
    return tonumber(id)
end

local function zoneOf(source)
    local zones = AR.Data and AR.Data.zones
    if source.map and zones and zones[source.map] then
        local zone = AR.Data:Name(zones[source.map])
        if zone then return zone end
    end
    if source.zones then return string.format(L.WHERE_ZONES, #source.zones) end
    return nil
end

local function whereLine(source)
    local name = source.name or ("item:" .. tostring(source.id))
    local details = {}
    local zone = zoneOf(source)
    if zone then details[#details + 1] = zone end
    if source.pct then
        details[#details + 1] = string.format(source.observed and L.WHERE_PCT or L.WHERE_PCT_UNSEEN, tostring(source.pct))
    end
    if source.price then details[#details + 1] = AR.Engine.Providers.Money(source.price) end
    if source.here then details[#details + 1] = L.WHERE_HERE end
    if #details == 0 then return "  " .. name end
    return string.format(L.WHERE_LINE, name, table.concat(details, " · "))
end

-- Mientras no exista la pestaña Dónde, las tres mejores fuentes de cada grupo van al chat.
local function whereChat(itemID)
    local sources = AR.Engine.Sources.ForItem(AR.Data, AR.State, itemID, { limit = 3 })
    say(string.format(L.WHERE_TITLE, sources.name or AR.Goals:Name(itemID)))
    if sources.none then
        say(L.WHERE_NONE)
        return
    end
    for _, kind in ipairs(WHERE_GROUPS) do
        local list = sources.groups[kind]
        if #list > 0 then
            say(L["WHERE_" .. string.upper(kind)])
            for _, source in ipairs(list) do say(whereLine(source)) end
        end
    end
end

-- Botín propio del PNJ objetivo: muertes y hasta 10 objetos, los más frecuentes primero.
local function lootChat()
    local npc = targetNpcID()
    local k = npc and AR.Loot:Totals(npc) or 0
    if not npc or k == 0 then
        say(L.LOOT_EMPTY)
        return
    end
    local name = tostring(npc)
    local getName = rawget(_G, "UnitName")
    if type(getName) == "function" then
        local ok, value = pcall(getName, "target")
        if ok and not secret(value) and type(value) == "string" and value ~= "" then name = value end
    end
    say(string.format(L.LOOT_TITLE, name, k))
    local list = {}
    for item, count in pairs(AR.Loot:Items(npc)) do
        list[#list + 1] = { item = item, count = count }
    end
    table.sort(list, function(a, b)
        if a.count ~= b.count then return a.count > b.count end
        return a.item < b.item
    end)
    for index = 1, math.min(10, #list) do
        local row = list[index]
        local pct = math.floor(row.count / k * 100 + 0.5)
        say(string.format(L.LOOT_LINE, AR.Goals:Name(row.item), row.count, pct))
    end
end

local function command(input)
    local text = tostring(input or "")
    local words = {}
    for word in text:gmatch("%S+") do words[#words + 1] = string.lower(word) end
    local action = words[1]
    if action == "version" then
        local version = AR.version or "unknown"
        local build = "unknown"
        if type(GetBuildInfo) == "function" then local _, currentBuild = GetBuildInfo(); build = currentBuild or build end
        say(string.format(L.VERSION, version, build or "unknown"))
    elseif action == "log" then
        local mode = words[2]
        if mode == "on" then AR.Settings:Set("general.debug", true); say(L.LOG_ON)
        elseif mode == "off" then AR.Settings:Set("general.debug", false); say(L.LOG_OFF)
        elseif mode == "status" then say(string.format(L.LOG_STATUS, AR.Settings:Get("general.debug") and L.LOG_ENABLED or L.LOG_DISABLED))
        elseif mode == "clear" then AllRounderDB.log = {}; AR.Log.pending = {}; say(L.LOG_CLEAR)
        else help() end
    elseif action == "diag" then AR.Diag:Run(); say(L.DIAG_SAVED)
    elseif action == "minimap" then
        local visible = not AR.Settings:Get("general.minimap")
        AR.Settings:Set("general.minimap", visible)
        say(visible and L.MINIMAP_ON or L.MINIMAP_OFF)
    elseif action == "reset" then
        if AR.MinimapButton then AR.MinimapButton:Reset() end
        if AR.UI.Main then AR.UI.Main:ResetPosition() end
        if AR.Screen then AR.Screen:ResetAll() end
        say(L.MINIMAP_RESET)
    elseif action == "where" then
        local itemID, _, errorKey = AR.Goals:Parse(restOf(text))
        if not itemID then
            say(L[errorKey])
        elseif type(AR.UI) == "table" and type(AR.UI.Where) == "table" and type(AR.UI.Where.Show) == "function" then
            AR.UI.Where:Show(itemID)
        else
            whereChat(itemID)
        end
    elseif action == "goal" then
        local rest = restOf(text)
        local removed = rest:match("^%s*[Rr][Ee][Mm][Oo][Vv][Ee]%s+(.*)$")
        if removed then
            local itemID, _, errorKey = AR.Goals:Parse(removed)
            if not itemID then
                say(L[errorKey])
            elseif AR.Goals:Remove(itemID) then
                say(string.format(L.GOAL_REMOVED, AR.Goals:Name(itemID)))
            else
                say(string.format(L.GOAL_NOT_FOUND, AR.Goals:Name(itemID)))
            end
        elseif rest == "" then
            say(L.GOAL_PARSE)
        else
            local itemID, count, errorKey = AR.Goals:Parse(rest)
            if not itemID then
                say(L[errorKey])
            else
                AR.Goals:Add(itemID, count)
                say(string.format(L.GOAL_ADDED, count, AR.Goals:Name(itemID)))
            end
        end
    elseif action == "goals" then
        local goals = AR.Goals:List()
        if #goals == 0 then
            say(L.GOAL_LIST_EMPTY)
        else
            for _, goal in ipairs(goals) do
                say(string.format(goal.done and L.GOAL_LIST_DONE or L.GOAL_LIST_ITEM, goal.name, goal.have, goal.count))
            end
        end
    elseif action == "loot" then lootChat()
    elseif action == "help" then help()
    elseif action == nil then
        if type(AR.UI.Toggle) == "function" then AR.UI.Toggle() else help() end
    else help() end
end
SLASH_ALLROUNDER1, SLASH_ALLROUNDER2 = "/ar", "/allrounder"
SlashCmdList = SlashCmdList or {}
SlashCmdList.ALLROUNDER = AR.Log:Wrap("Commands", command)
AllRounder_OnCompartmentClick = function()
    if AR.Compat:has("InCombatLockdown") then
        local ok, locked = AR.Compat:call(InCombatLockdown)
        if ok and locked then
            return
        end
    end
    if type(AR.UI) == "table" and type(AR.UI.Toggle) == "function" then
        AR.UI.Toggle()
    else
        help()
    end
end
local function initialize(_, loadedName)
    if loadedName ~= ADDON then return end
    AllRounderDB = AllRounderDB or {}
    AllRounderDB.log = AllRounderDB.log or {}
    local settings = AllRounderDB.settings
    local general = type(settings) == "table" and settings.general
    if AllRounderDB.debug ~= nil and (type(general) ~= "table" or general.debug == nil) then
        AR.Settings:Set("general.debug", AllRounderDB.debug)
    end
    AllRounderDB.debug = nil
    AllRounderDB.settings = AllRounderDB.settings or {}
    AllRounderCharDB = AllRounderCharDB or {}
    AR.Log:Flush()
    AR.SetLocale()
    local version = "unknown"
    if C_AddOns and C_AddOns.GetAddOnMetadata then version = C_AddOns.GetAddOnMetadata(ADDON, "Version") end
    if (not version or version == "unknown") and type(GetAddOnMetadata) == "function" then version = GetAddOnMetadata(ADDON, "Version") end
    AR.version = version or "unknown"
    local _, build = "unknown", "unknown"
    if type(GetBuildInfo) == "function" then _, build = GetBuildInfo() end
    AR.Log:Info("Core", "Versión", AR.version, "compilación", build or "unknown")
end
AR.Events:On("ADDON_LOADED", initialize)
AR.Events:On("ADDON_ACTION_BLOCKED", function(_, addon, fn)
    -- La pila dice qué llamada del addon se bloqueó: el cliente a veces solo da «UNKNOWN()».
    if addon == ADDON then
        AR.Log:Error("Blocked", "Acción bloqueada", fn, "\n" .. tostring(type(debugstack) == "function" and debugstack() or ""))
    end
end)
AR.Events:On("ADDON_ACTION_FORBIDDEN", function(_, addon, fn)
    if addon == ADDON then AR.Log:Error("Blocked", "Acción prohibida", fn) end
end)
