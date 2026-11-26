local ADDON, AR = ...
AllRounder = AR
AR.Events = { handlers = {} }
local function say(message)
    if type(DEFAULT_CHAT_FRAME) == "table" and type(DEFAULT_CHAT_FRAME.AddMessage) == "function" then
        DEFAULT_CHAT_FRAME:AddMessage("|cff80d0ffAllRounder:|r " .. tostring(message))
    elseif type(print) == "function" then print("AllRounder: " .. tostring(message)) end
end
function AR.Events:On(event, handler)
    self.handlers[event] = self.handlers[event] or {}
    self.handlers[event][#self.handlers[event] + 1] = AR.Log:Wrap("Events:" .. event, handler)
    local ok, err = pcall(self.frame.RegisterEvent, self.frame, event)
    if not ok then AR.Log:Warn("Events", "No se pudo registrar", event, err) end
end
AR.Events.frame = CreateFrame("Frame")
AR.Events.frame:SetScript("OnEvent", function(_, event, ...)
    for _, handler in ipairs(AR.Events.handlers[event] or {}) do handler(event, ...) end
end)
local L = AR.L
local function help() say(L.HELP) end
local function command(input)
    local words = {}
    for word in tostring(input or ""):gmatch("%S+") do words[#words + 1] = string.lower(word) end
    local action = words[1]
    if action == "version" then
        local version = AR.version or "unknown"
        local build = "unknown"
        if type(GetBuildInfo) == "function" then local _, currentBuild = GetBuildInfo(); build = currentBuild or build end
        say(string.format(L.VERSION, version, build or "unknown"))
    elseif action == "log" then
        local mode = words[2]
        if mode == "on" then AllRounderDB.debug = true; say(L.LOG_ON)
        elseif mode == "off" then AllRounderDB.debug = false; say(L.LOG_OFF)
        elseif mode == "status" then say(string.format(L.LOG_STATUS, AllRounderDB.debug and L.LOG_ENABLED or L.LOG_DISABLED))
        elseif mode == "clear" then AllRounderDB.log = {}; AR.Log.pending = {}; say(L.LOG_CLEAR)
        else help() end
    elseif action == "diag" then AR.Diag:Run(); say(L.DIAG_SAVED)
    elseif action == nil or action == "help" then help()
    else help() end
end
SLASH_ALLROUNDER1, SLASH_ALLROUNDER2 = "/ar", "/allrounder"
SlashCmdList = SlashCmdList or {}
SlashCmdList.ALLROUNDER = AR.Log:Wrap("Commands", command)
AllRounder_OnCompartmentClick = function() help() end
local function initialize(_, loadedName)
    if loadedName ~= ADDON then return end
    AllRounderDB = AllRounderDB or {}
    AllRounderDB.log = AllRounderDB.log or {}
    AllRounderCharDB = AllRounderCharDB or {}
    AR.Log:Flush()
    local locale = type(GetLocale) == "function" and GetLocale() or "enUS"
    AR.L._active = (locale == "esES" or locale == "esMX") and AR.L._esES or AR.L._enUS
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
    if addon == ADDON then AR.Log:Error("Blocked", "Acción bloqueada", fn) end
end)
AR.Events:On("ADDON_ACTION_FORBIDDEN", function(_, addon, fn)
    if addon == ADDON then AR.Log:Error("Blocked", "Acción prohibida", fn) end
end)
