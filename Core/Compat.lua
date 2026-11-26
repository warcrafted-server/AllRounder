local ADDON, AR = ...
AR.Compat = {}
local paths = {
    ["C_Timer.After"] = { "C_Timer", "After" }, ["C_AddOns.GetAddOnMetadata"] = { "C_AddOns", "GetAddOnMetadata" },
    ["C_QuestLog.GetInfo"] = { "C_QuestLog", "GetInfo" }, ["C_Map.GetBestMapForUnit"] = { "C_Map", "GetBestMapForUnit" },
    ["C_Map.SetUserWaypoint"] = { "C_Map", "SetUserWaypoint" }, ["C_Container.GetContainerNumSlots"] = { "C_Container", "GetContainerNumSlots" },
    ["C_UnitAuras.GetAuraDataByIndex"] = { "C_UnitAuras", "GetAuraDataByIndex" }, ["C_TradeSkillUI.GetRecipeInfo"] = { "C_TradeSkillUI", "GetRecipeInfo" },
    issecretvalue = { false, "issecretvalue" }, InCombatLockdown = { false, "InCombatLockdown" },
}
function AR.Compat:has(name)
    local path = paths[name]
    if not path then return false end
    local root = path[1] and _G[path[1]] or _G
    return type(root) == "table" and type(root[path[2]]) == "function"
end
function AR.Compat:call(fn, ...)
    if type(fn) ~= "function" then return false, "function unavailable" end
    return pcall(fn, ...)
end
