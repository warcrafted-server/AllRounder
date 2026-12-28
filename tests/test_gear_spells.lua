local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")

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
