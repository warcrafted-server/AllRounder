local ADDON, AR = ...

AR.State.library = { owned = {}, bags = {}, turnedIn = {}, ownedCount = 0, bagCount = 0, turnedInCount = 0, total = 0 }

local function secret(value)
    if AR.Compat:has("issecretvalue") then
        local ok, result = AR.Compat:call(issecretvalue, value)
        return ok and result == true
    end
    return false
end

local function countKeys(entries)
    local count = 0
    for _ in pairs(entries) do count = count + 1 end
    return count
end

local function questCompleted(questID)
    if not questID then return false end
    local api
    if AR.Compat:has("C_QuestLog.IsQuestFlaggedCompleted") then
        api = C_QuestLog.IsQuestFlaggedCompleted
    elseif AR.Compat:has("IsQuestFlaggedCompleted") then
        api = IsQuestFlaggedCompleted
    end
    if not api then return false end
    local ok, value = AR.Compat:call(api, questID)
    return ok and value == true
end

-- Cada libro tiene su misión de entrega: si está completada, el libro ya está en la biblioteca aunque se
-- entregara antes de instalar el addon. Además se recuerda lo que se ha tenido alguna vez en la bolsa.
local function collect(state)
    local books = AR.Data and AR.Data.books or {}
    AllRounderCharDB = type(AllRounderCharDB) == "table" and AllRounderCharDB or {}
    AllRounderCharDB.library = type(AllRounderCharDB.library) == "table" and AllRounderCharDB.library or {}
    local database = AllRounderCharDB.library
    database.owned = type(database.owned) == "table" and database.owned or {}
    local remembered = database.owned

    local api
    if AR.Compat:has("C_Item.GetItemCount") then
        api = C_Item.GetItemCount
    elseif AR.Compat:has("GetItemCount") then
        api = GetItemCount
    end

    local owned, bags, turnedIn, total = {}, {}, {}, 0
    for itemID, book in pairs(books) do
        total = total + 1
        local count = 0
        if api then
            local ok, value = AR.Compat:call(api, itemID, true)
            if ok and type(value) == "number" and not secret(value) then
                count = value
            end
        end
        if count > 0 then
            remembered[itemID] = true
            bags[itemID] = true
        end
        if questCompleted(tonumber(type(book) == "table" and book.turnin)) then
            turnedIn[itemID] = true
            remembered[itemID] = true
        end
        if remembered[itemID] == true then
            owned[itemID] = true
        end
    end

    state.library = {
        owned = owned,
        bags = bags,
        turnedIn = turnedIn,
        ownedCount = countKeys(owned),
        bagCount = countKeys(bags),
        turnedInCount = countKeys(turnedIn),
        total = total,
    }
end

AR.StateManager:Register("library", collect, { "BAG_UPDATE_DELAYED", "PLAYER_ENTERING_WORLD", "QUEST_TURNED_IN" })
