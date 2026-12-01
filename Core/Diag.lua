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
    for _, name in ipairs(AR.Compat.capabilities) do caps[name] = AR.Compat:has(name) end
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
        character = { class = class or classFile or "unknown", level = level, faction = faction }, capabilities = caps, addons = addons, conflicts = conflicts, errors = errors, modules = AR.Modules:Status() }
    if AR.Engine then saved.engine = AR.Engine:Diagnostics() end
    if AR.Data and AR.Data.Info then saved.data = AR.Data:Info() end
    if AR.Waypoint then saved.waypoint = AR.Waypoint:Provider() end
    if AR.Threat then saved.threat = AR.Threat:Diagnostics() end
    if AR.Glow then saved.glow = AR.Glow:Diagnostics() end
    local state = AR.State
    if type(state) == "table" then
        local questCount, itemCount, auraCount = 0, 0, 0
        for _ in pairs(state.quests and state.quests.inLog or {}) do questCount = questCount + 1 end
        for _, item in ipairs(state.quests and state.quests.items or {}) do
            if (tonumber(item.missing) or 0) > 0 then itemCount = itemCount + 1 end
        end
        for _ in pairs(state.auras or {}) do auraCount = auraCount + 1 end
        local professions = {}
        for _, profession in ipairs(state.professions or {}) do
            professions[#professions + 1] = string.format("%s %s/%s (%s)", profession.name,
                tostring(profession.rank), tostring(profession.maximum), tostring(profession.skillLine))
        end
        local scannedRecipes = 0
        for _, entry in pairs(AllRounderCharDB and AllRounderCharDB.recipes or {}) do
            if type(entry) == "table" and type(entry.scanned) == "number" then
                scannedRecipes = scannedRecipes + entry.scanned
            end
        end
        saved.state = {
            level = state.char and state.char.level,
            class = state.char and state.char.class,
            mapID = state.loc and state.loc.mapID,
            quests = questCount,
            missingItems = itemCount,
            auras = auraCount,
            professions = professions,
            chest = AR.Gear and AR.Gear:Describe(5),
            scannedRecipes = scannedRecipes,
            unspentTalents = state.talents and state.talents.unspent,
        }
    end
    if AllRounderDB then AllRounderDB.diag = saved end
    return saved
end
