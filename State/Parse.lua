local ADDON, AR = ...

AR.Parse = {}

local COLOR = "|c%x%x%x%x%x%x%x%x"

function AR.Parse.ObjectiveItemName(text)
    if type(text) ~= "string" then
        return nil
    end
    text = string.gsub(text, COLOR, "")
    text = string.gsub(text, "|r", "")
    local name = string.match(text, "^(.-)%s*:%s*%d+%s*/%s*%d+%s*$")
    if not name then
        name = string.match(text, "^%s*%d+%s*/%s*%d+%s+(.+)$")
    end
    if not name then
        name = string.match(text, "^(.-)%s*:%s*%d+%s+de%s+%d+%s*$")
    end
    if not name then
        name = string.match(text, "^%s*%d+%s+de%s+%d+%s+(.+)$")
    end
    if type(name) ~= "string" then
        return nil
    end
    name = string.match(name, "^%s*(.-)%s*$")
    return name ~= "" and name or nil
end

function AR.Parse.NormalizeName(name)
    if type(name) ~= "string" then
        return ""
    end
    return (string.match(string.gsub(string.lower(name), "%s+", " "), "^%s*(.-)%s*$"))
end

function AR.Parse.ReagentItemIDs(schematic)
    local itemIDs = {}
    local seen = {}
    local slots = type(schematic) == "table" and schematic.reagentSlotSchematics or nil
    if type(slots) ~= "table" then
        return itemIDs
    end
    for _, slot in pairs(slots) do
        local reagents = type(slot) == "table" and slot.reagents or nil
        if type(reagents) == "table" then
            for _, reagent in pairs(reagents) do
                local itemID = type(reagent) == "table" and reagent.itemID or nil
                if type(itemID) == "number" and itemID > 0 and not seen[itemID] then
                    seen[itemID] = true
                    itemIDs[#itemIDs + 1] = itemID
                end
            end
        end
    end
    return itemIDs
end
