local ADDON, AR = ...
AR.Compat = { capabilities = {
    "C_Timer.After",
    "C_AddOns.GetAddOnMetadata",
    "C_QuestLog.GetInfo",
    "C_Map.GetBestMapForUnit",
    "C_Map.SetUserWaypoint",
    "C_Map.ClearUserWaypoint",
    "C_Map.GetUserWaypoint",
    "C_Map.GetMapInfo",
    "C_SuperTrack.SetSuperTrackedUserWaypoint",
    "UiMapPoint.CreateFromCoordinates",
    "TomTom.AddWaypoint",
    "TomTom.RemoveWaypoint",
    "OpenWorldMap",
    "WorldMapFrame.SetMapID",
    "C_TaxiMap.GetAllTaxiNodes",
    "C_Container.GetContainerNumSlots",
    "C_UnitAuras.GetAuraDataByIndex",
    "C_TradeSkillUI.GetRecipeInfo",
    "issecretvalue",
    "InCombatLockdown",
    "UnitDetailedThreatSituation",
    "UnitExists",
    "UnitCanAttack",
    "UnitName",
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
    "GetProfessions",
    "GetProfessionInfo",
    "C_TradeSkillUI.GetAllRecipeIDs",
    "C_TradeSkillUI.GetBaseProfessionInfo",
    "C_TradeSkillUI.GetRecipeInfo",
    "C_TradeSkillUI.GetRecipeSchematic",
    "C_TradeSkillUI.IsTradeSkillReady",
    "IsPlayerSpell",
    "C_SpellBook.IsSpellKnown",
    "IsSpellKnown",
    "C_ClassTalents.HasUnspentTalentPoints",
    "C_Item.GetItemInfo",
    "C_Item.RequestLoadItemDataByID",
    "C_Item.IsEquippableItem",
    "C_Item.GetDetailedItemLevelInfo",
    "C_Item.GetItemCount",
    "CreateFrame",
    "GetCursorPosition",
    "GetInventoryItemLink",
    "GetInventoryItemID",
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
