local ADDON, AR = ...

AR.Gear = {}

local slots = {
    INVTYPE_HEAD = { { 1 }, "GEAR_SLOT_HEAD" },
    INVTYPE_NECK = { { 2 }, "GEAR_SLOT_NECK" },
    INVTYPE_SHOULDER = { { 3 }, "GEAR_SLOT_SHOULDER" },
    INVTYPE_CHEST = { { 5 }, "GEAR_SLOT_CHEST" },
    INVTYPE_ROBE = { { 5 }, "GEAR_SLOT_CHEST" },
    INVTYPE_WAIST = { { 6 }, "GEAR_SLOT_WAIST" },
    INVTYPE_LEGS = { { 7 }, "GEAR_SLOT_LEGS" },
    INVTYPE_FEET = { { 8 }, "GEAR_SLOT_FEET" },
    INVTYPE_WRIST = { { 9 }, "GEAR_SLOT_WRIST" },
    INVTYPE_HAND = { { 10 }, "GEAR_SLOT_HAND" },
    INVTYPE_FINGER = { { 11, 12 }, "GEAR_SLOT_FINGER" },
    INVTYPE_TRINKET = { { 13, 14 }, "GEAR_SLOT_TRINKET" },
    INVTYPE_CLOAK = { { 15 }, "GEAR_SLOT_CLOAK" },
    INVTYPE_WEAPON = { { 16 }, "GEAR_SLOT_ONEHAND" },
    INVTYPE_WEAPONMAINHAND = { { 16 }, "GEAR_SLOT_MAINHAND" },
    INVTYPE_2HWEAPON = { { 16 }, "GEAR_SLOT_TWOHAND" },
    INVTYPE_SHIELD = { { 17 }, "GEAR_SLOT_SHIELD" },
    INVTYPE_WEAPONOFFHAND = { { 17 }, "GEAR_SLOT_OFFHAND" },
    INVTYPE_HOLDABLE = { { 17 }, "GEAR_SLOT_OFFHAND" },
    INVTYPE_RANGED = { { 18 }, "GEAR_SLOT_RANGED" },
    INVTYPE_RANGEDRIGHT = { { 18 }, "GEAR_SLOT_RANGED" },
}

local cache = {}

local function secret(value)
    if AR.Compat:has("issecretvalue") then
        local ok, result = AR.Compat:call(issecretvalue, value)
        return ok and result == true
    end
    return false
end

local function cachedInfo(itemID)
    if not AR.Compat:has("C_Item.GetItemInfo") then
        return nil
    end
    local values = { n = 0 }
    local function save(...)
        values.n = select("#", ...)
        for index = 1, values.n do
            values[index] = select(index, ...)
        end
    end
    local ok = AR.Compat:call(function(id)
        save(C_Item.GetItemInfo(id))
    end, itemID)
    if not ok then
        return nil
    end
    local name, itemLevel, required, equipLoc = values[1], values[4], values[5], values[9]
    local classID, subclassID = values[12], values[13]
    if type(name) ~= "string" or name == "" or secret(name)
        or type(itemLevel) ~= "number" or secret(itemLevel)
        or type(equipLoc) ~= "string" or secret(equipLoc) then
        if AR.Compat:has("C_Item.RequestLoadItemDataByID") then
            AR.Compat:call(C_Item.RequestLoadItemDataByID, itemID)
        end
        return nil
    end
    return {
        itemLevel = itemLevel,
        required = type(required) == "number" and not secret(required) and required or 0,
        equipLoc = equipLoc,
        classID = type(classID) == "number" and not secret(classID) and classID or nil,
        subclassID = type(subclassID) == "number" and not secret(subclassID) and subclassID or nil,
    }
end

local function armorAllowed(class, armorType, level)
    if armorType == 1 then
        return true
    elseif armorType == 2 then
        return class ~= "MAGE" and class ~= "PRIEST" and class ~= "WARLOCK"
    elseif armorType == 3 then
        return class == "WARRIOR" or class == "PALADIN"
            or ((class == "HUNTER" or class == "SHAMAN") and level >= 40)
    elseif armorType == 4 then
        return (class == "WARRIOR" or class == "PALADIN") and level >= 40
    elseif armorType == 6 then
        return class == "WARRIOR" or class == "PALADIN" or class == "SHAMAN"
    end
    return true
end

local function inventoryLevel(slot)
    if AR.Compat:has("GetInventoryItemLink") and AR.Compat:has("C_Item.GetDetailedItemLevelInfo") then
        local okLink, link = AR.Compat:call(GetInventoryItemLink, "player", slot)
        if okLink and type(link) == "string" and link ~= "" and not secret(link) then
            local okLevel, level = AR.Compat:call(C_Item.GetDetailedItemLevelInfo, link)
            if okLevel and type(level) == "number" and not secret(level) then
                return level
            end
        end
    end
    return 0
end

local function equippedWorst(slotList)
    local worst
    for _, slot in ipairs(slotList) do
        local level = inventoryLevel(slot)
        if worst == nil or level < worst then
            worst = level
        end
    end
    return worst or 0
end

local function compute(itemID)
    local info = cachedInfo(itemID)
    if not info then
        return nil
    end
    if not AR.Compat:has("C_Item.IsEquippableItem") then
        return nil
    end
    local okEquippable, equippable = AR.Compat:call(C_Item.IsEquippableItem, itemID)
    if not okEquippable or secret(equippable) or equippable ~= true then
        return nil
    end
    local class, level
    if AR.Compat:has("UnitClass") then
        local okClass, _, token = AR.Compat:call(UnitClass, "player")
        if okClass and type(token) == "string" and not secret(token) then
            class = string.upper(token)
        end
    end
    if AR.Compat:has("UnitLevel") then
        local okLevel, value = AR.Compat:call(UnitLevel, "player")
        if okLevel and type(value) == "number" and not secret(value) then
            level = value
        end
    end
    if not class or not level or info.required > level then
        return nil
    end
    if info.classID == 4 and info.subclassID and info.subclassID >= 1 and info.subclassID <= 6
        and info.subclassID ~= 5 and not armorAllowed(class, info.subclassID, level) then
        return nil
    end
    local slot = slots[info.equipLoc]
    if not slot then
        return nil
    end
    local gain = info.itemLevel - equippedWorst(slot[1])
    if gain <= 0 then
        return nil
    end
    return { slot = slot[2], gain = gain }
end

function AR.Gear:Upgrade(itemID)
    if secret(itemID) then
        return nil
    end
    itemID = tonumber(itemID)
    if type(itemID) ~= "number" or secret(itemID) or itemID <= 0 then
        return nil
    end
    if cache[itemID] ~= nil then
        return cache[itemID] or nil
    end
    local result = compute(itemID)
    if result then
        cache[itemID] = result
    elseif cachedInfo(itemID) then
        cache[itemID] = false
    end
    return result
end

-- Para el diagnóstico: permite comprobar en el juego cómo se lee el objeto equipado en un hueco.
function AR.Gear:Describe(slot)
    if not AR.Compat:has("GetInventoryItemID") then
        return nil
    end
    local ok, itemID = AR.Compat:call(GetInventoryItemID, "player", slot)
    if not ok or type(itemID) ~= "number" or secret(itemID) then
        return nil
    end
    local info = cachedInfo(itemID) or {}
    info.itemID = itemID
    return info
end

local function clearCache()
    cache = {}
end

AR.Events:On("PLAYER_EQUIPMENT_CHANGED", clearCache)
AR.Events:On("PLAYER_LEVEL_UP", clearCache)
AR.Events:On("GET_ITEM_INFO_RECEIVED", clearCache)
