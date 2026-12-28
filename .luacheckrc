-- Análisis estático del Lua del addon. Lo ejecuta el CI (tests.yml); en local: luacheck .
std = "lua51"
max_line_length = false
-- La API del juego la pone el cliente; las pruebas y las herramientas no son código del addon.
exclude_files = { "tests/", "tools/", "dist/", ".git/" }
ignore = {
    "212", -- argumento sin usar (los manejadores de eventos reciben los que da el cliente)
    "213", -- variable de bucle sin usar
    "432/self", -- los manejadores dentro de un método usan su propio self
    "211/ADDON", -- el nombre del addon que el cliente pasa a cada archivo no siempre se usa
}
-- Globales que el addon crea.
globals = {
    "AllRounder", "AllRounderDB", "AllRounderCharDB", "AllRounder_OnCompartmentClick",
    "SlashCmdList", "SLASH_ALLROUNDER1", "SLASH_ALLROUNDER2", "SLASH_ALLROUNDER3", "SLASH_ALLROUNDER4",
}
-- Globales del cliente que el addon solo lee.
read_globals = {
    "CreateFrame", "UIParent", "GameTooltip", "Minimap", "UISpecialFrames", "InCombatLockdown", "GetCursorPosition", "GetLocale", "GetTime",
    "time", "date", "C_Timer", "C_AddOns", "C_AuctionHouse", "C_ChatInfo", "C_Item", "C_Texture", "C_TradeSkillUI", "AuctionHouseFrame", "Enum",
    "GetProfessions", "GetProfessionInfo", "UnitFactionGroup", "IsPlayerSpell", "GetRealmName", "GetRealZoneText", "IsModifiedClick",
    "ChatEdit_InsertLink", "PlaySound", "SOUNDKIT", "ScrollUtil", "Settings", "SettingsPanel", "CreateSettingsButtonInitializer",
    "hooksecurefunc", "debugprofilestop", "geterrorhandler", "issecretvalue", "IsControlKeyDown", "IsMetaKeyDown",
    "IsInInstance", "IsInGroup", "IsInRaid", "IsInGuild", "GetNumGroupMembers",
    "ButtonFrameTemplate_HideButtonBar", "BuyTrainerService", "CANCEL", "CLASS_ICON_TCOORDS", "C_Calendar", "C_ClassTalents", "C_CreatureInfo",
    "C_DateAndTime", "C_EventUtils", "C_Map", "C_MountJournal", "C_PetJournal", "C_QuestLog", "C_Spell", "C_SpellBook", "C_SuperTrack", "C_TaxiMap",
    "C_TooltipInfo", "C_Trainer", "C_UnitAuras", "CreateSettingsListSectionHeaderInitializer", "DEFAULT_CHAT_FRAME", "ERR_LEARN_SPELL_S",
    "GetAddOnMetadata", "GetBuildInfo", "GetCoinTextureString", "GetCompanionInfo", "GetCraftInfo", "GetDetailedItemLevelInfo", "GetInventoryItemID",
    "GetInventoryItemLink", "GetItemCount", "GetItemIcon", "GetItemInfo", "GetMoney", "GetMoneyString", "GetNumCompanions", "GetNumCrafts",
    "GetNumTrainerServices", "GetQuestDifficultyColor", "GetRelativeDifficultyColor", "GetSpellBookItemInfo", "GetSpellBookItemName", "GetSpellDescription", "GetSpellInfo",
    "GetSpellSubtext", "GetSpellTexture", "GetTrainerServiceCost", "GetTrainerServiceInfo", "GetTrainerServiceStepIndex",
    "GetTrainerServiceTypeFilter", "HasPetSpells", "IsAddOnLoaded", "IsQuestFlaggedCompleted", "IsShiftKeyDown", "IsSpellKnown",
    "IsTradeskillTrainer", "ItemRefTooltip", "LOCALIZED_CLASS_NAMES_MALE", "MenuUtil", "MinimalSliderWithSteppersMixin", "OpenWorldMap",
    "SetTrainerServiceTypeFilter", "ToggleWorldMap", "TooltipDataProcessor", "UiMapPoint", "UnitClass", "UnitLevel", "UnitName", "UnitRace",
    "WorldMapFrame", "debugstack", "tinsert",
}
