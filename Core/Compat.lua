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
    "GetTime",
    "UnitLevel",
    "UnitXP",
    "UnitXPMax",
    "GetXPExhaustion",
    "IsResting",
    "UnitClass",
    "UnitRace",
    "UnitFactionGroup",
    "GetMoney",
    "C_Map.GetPlayerMapPosition",
    "GetRealZoneText",
    "C_QuestLog.GetNumQuestLogEntries",
    "C_QuestLog.GetQuestObjectives",
    "C_QuestLog.GetTitleForQuestID",
    "C_QuestLog.IsQuestFlaggedCompleted",
    "C_Spell.GetSpellName",
    "C_Spell.GetSpellInfo",
    "GetSpellInfo",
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
