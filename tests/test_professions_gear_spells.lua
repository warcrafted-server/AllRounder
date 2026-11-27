local mock = dofile("tests/wowmock.lua")

GetProfessions = function() return 1, nil, 3, 4 end
GetProfessionInfo = function(index)
    local entries = {
        [1] = { "Alchemy", 50, 75, 171 },
        [3] = { "Fishing", 20, 150, 356 },
        [4] = { "Cooking", 30, 75, 185 },
    }
    local entry = entries[index]
    -- Orden del cliente: nombre, icono, nivel, máximo, hechizos, desplazamiento, línea de habilidad.
    return entry[1], 136240, entry[2], entry[3], 2, 0, entry[4]
end
C_TradeSkillUI.GetBaseProfessionInfo = function() return { professionID = 171 } end
C_TradeSkillUI.GetAllRecipeIDs = function() return { 101, 102 } end
C_TradeSkillUI.GetRecipeInfo = function(id) return { learned = id == 101 } end
C_TradeSkillUI.GetRecipeSchematic = function(id)
    return { reagentSlotSchematics = { { reagents = { { itemID = id == 101 and 900 or 901 }, { itemID = 902 } } } } }
end

local AR = mock.loadAddon("AllRounder")
AR.StateManager:Refresh("professions")
assert(#AR.State.professions == 3)
assert(AR.State.professions[2].name == "Fishing" and AR.Professions:Get(356).rank == 20)
assert(AR.Professions:Get(356).maximum == 150)
GetInventoryItemID = function() return nil end
assert(AR.Diag:Run().state.professions[2] == "Fishing 20/150 (356)")
mock.event("TRADE_SKILL_SHOW")
assert(AllRounderCharDB.recipes[171].scanned == 2)
assert(AR.Professions:KnownRecipes(171)[101] == true)
assert(AR.Professions:IsReagent(900) and AR.Professions:IsReagent(902))
assert(AR.Professions:IsFutureReagent(901))
mock.now = 124.5
mock.event("TRADE_SKILL_LIST_UPDATE")
assert(AllRounderCharDB.recipes[171].scanned == 2)
mock.now = 125.1
mock.event("TRADE_SKILL_LIST_UPDATE")
assert(AllRounderCharDB.recipes[171].scanned == 2)
mock.now = 127.2
InCombatLockdown = function() return true end
mock.event("TRADE_SKILL_LIST_UPDATE")
assert(AllRounderCharDB.recipes[171].scanned == 2)
InCombatLockdown = function() return false end
mock.now = 130
local allRecipes = C_TradeSkillUI.GetAllRecipeIDs
C_TradeSkillUI.GetAllRecipeIDs = function() return {} end
mock.event("TRADE_SKILL_LIST_UPDATE")
assert(AllRounderCharDB.recipes[171].scanned == 2)
C_TradeSkillUI.GetAllRecipeIDs = allRecipes

local requests = 0
C_Item.GetItemInfo = function(id)
    -- Orden del cliente: nombre, enlace, calidad, nivel de objeto, nivel requerido, tipo, subtipo,
    -- apilado, hueco, textura, precio, clase y subclase.
    if id == 700 then return "Ring", "link", 2, 40, 1, "Armor", "Misc", 1, "INVTYPE_FINGER", 1, 10, 4, 0 end
    if id == 701 then return "Leather", "link", 2, 100, 1, "Armor", "Leather", 1, "INVTYPE_CHEST", 1, 10, 4, 2 end
    if id == 703 then return "Meat", "link", 1, 5, 1, "Trade", "Cooking", 20, "", 1, 1, 7, 8 end
    return nil
end
C_Item.RequestLoadItemDataByID = function() requests = requests + 1 end
C_Item.IsEquippableItem = function() return true end
C_Item.GetDetailedItemLevelInfo = function(link) return link == "ring-low" and 20 or 50 end
GetInventoryItemLink = function(_, slot)
    if slot == 11 then return "ring-high" end
    if slot == 12 then return "ring-low" end
end
UnitClass = function() return "Mage", "MAGE" end
UnitLevel = function() return 60 end
local ring = AR.Gear:Upgrade(700)
assert(ring.slot == "GEAR_SLOT_FINGER" and ring.gain == 20)
assert(AR.Gear:Upgrade(701) == nil)
assert(AR.Gear:Upgrade(702) == nil and requests > 0)
local before = requests
assert(AR.Gear:Upgrade(703) == nil and requests == before)
mock.event("PLAYER_EQUIPMENT_CHANGED")

local calls = 0
IsPlayerSpell = function(id) calls = calls + 1; return id == 10 end
assert(AR.State.spells.isKnown(10) == true)
assert(AR.State.spells.isKnown(10) == true and calls == 1)
mock.event("SPELLS_CHANGED")
IsPlayerSpell = nil
C_SpellBook.IsSpellKnown = function(id) return id == 11 end
assert(AR.State.spells.isKnown(11) == true)
mock.event("SPELLS_CHANGED")
C_SpellBook.IsSpellKnown = nil
IsSpellKnown = function(id) return id == 12 end
assert(AR.State.spells.isKnown(12) == true)
mock.event("SPELLS_CHANGED")
IsSpellKnown = nil
assert(AR.State.spells.isKnown(12) == nil)
C_ClassTalents.HasUnspentTalentPoints = function() return true end
AR.StateManager:Refresh("spells")
assert(AR.State.talents.unspent == true)
InCombatLockdown = function() return true end
C_ClassTalents.HasUnspentTalentPoints = function() error("must not be called in combat") end
mock.event("PLAYER_TALENT_UPDATE")
assert(AR.State.talents.unspent == true)
