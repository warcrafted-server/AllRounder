local ADDON, AR = ...
AR.Diag = {}
local function metadata(key)
    if C_AddOns and C_AddOns.GetAddOnMetadata then return C_AddOns.GetAddOnMetadata(ADDON, key) end
    if type(GetAddOnMetadata) == "function" then return GetAddOnMetadata(ADDON, key) end
    return "unknown"
end
function AR.Diag:Run()
    local version = metadata("Version") or "unknown"
    local clientVersion, build, date, interface = "unknown", "unknown", "unknown", "unknown"
    if type(GetBuildInfo) == "function" then clientVersion, build, date, interface = GetBuildInfo() end
    local locale = type(GetLocale) == "function" and GetLocale() or "unknown"
    local class, classFile = "unknown", "unknown"
    if type(UnitClass) == "function" then class, classFile = UnitClass("player") end
    local level = type(UnitLevel) == "function" and UnitLevel("player") or nil
    local faction = type(UnitFactionGroup) == "function" and UnitFactionGroup("player") or nil
    local caps = {}
    for name in pairs({ ["C_Timer.After"]=true, ["C_AddOns.GetAddOnMetadata"]=true, ["C_QuestLog.GetInfo"]=true, ["C_Map.GetBestMapForUnit"]=true, ["C_Map.SetUserWaypoint"]=true, ["C_Container.GetContainerNumSlots"]=true, ["C_UnitAuras.GetAuraDataByIndex"]=true, ["C_TradeSkillUI.GetRecipeInfo"]=true, issecretvalue=true, InCombatLockdown=true }) do caps[name] = AR.Compat:has(name) end
    local addons = {}
    for _, name in ipairs({ "TomTom", "QuestieDB", "Questie", "Lorewake", "FarmAdvisor", "ForeverDungeonJournal" }) do
        local loaded = false
        if C_AddOns and type(C_AddOns.IsAddOnLoaded) == "function" then loaded = C_AddOns.IsAddOnLoaded(name)
        elseif type(IsAddOnLoaded) == "function" then loaded = IsAddOnLoaded(name) end
        addons[name] = not not loaded
    end
    local conflicts = {}
    for name, value in pairs(_G) do
        if type(name) == "string" and name:match("^SLASH_") and name ~= "SLASH_ALLROUNDER1" and name ~= "SLASH_ALLROUNDER2" and (value == "/ar" or value == "/allrounder") then conflicts[#conflicts + 1] = name end
    end
    table.sort(conflicts)
    local errors = {}
    for _, entry in ipairs(AllRounderDB and AllRounderDB.log or {}) do if entry.lvl == "error" then errors[#errors + 1] = entry end end
    while #errors > 20 do table.remove(errors, 1) end
    local saved = { t = type(time) == "function" and time() or 0, version = version, addon = ADDON,
        client = { version = clientVersion or "unknown", build = build or "unknown", interface = interface or "unknown" }, locale = locale,
        character = { class = class or classFile or "unknown", level = level, faction = faction }, capabilities = caps, addons = addons, conflicts = conflicts, errors = errors }
    if AllRounderDB then AllRounderDB.diag = saved end
    return saved
end
