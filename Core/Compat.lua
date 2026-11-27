local ADDON, AR = ...
AR.Compat = { capabilities = {
    "C_Timer.After",
    "C_AddOns.GetAddOnMetadata",
    "C_QuestLog.GetInfo",
    "C_Map.GetBestMapForUnit",
    "C_Map.SetUserWaypoint",
    "C_Container.GetContainerNumSlots",
    "C_UnitAuras.GetAuraDataByIndex",
    "C_TradeSkillUI.GetRecipeInfo",
    "issecretvalue",
    "InCombatLockdown",
} }
function AR.Compat:has(path)
    local value = _G
    for part in tostring(path or ""):gmatch("[^%.]+") do
        if type(value) ~= "table" then return false end
        value = value[part]
    end
    return type(value) == "function"
end
function AR.Compat:call(fn, ...)
    if type(fn) ~= "function" then return false, "function unavailable" end
    return pcall(fn, ...)
end
