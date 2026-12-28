local ADDON, AR = ...

local Providers = AR.Engine.Providers
local BOOK_ICON = "Interface\\Icons\\INV_Misc_Book_07"
local TURNIN_ICON = "Interface\\Icons\\INV_Misc_Book_11"
local SAFE_MARGIN = 2
local NEAR_LIMIT = 3

local function completed(questID)
    local fn = C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted or _G.IsQuestFlaggedCompleted
    if type(fn) ~= "function" then return false end
    local ok, value = pcall(fn, questID)
    return ok and value == true
end

local function zoneName(data, mapID)
    local zone = mapID and data.zones and data.zones[mapID]
    return zone and AR.Data:Name(zone) or nil
end

local function npcName(data, location, ids)
    local id = location and location.npc or (ids and ids[1])
    local npc = id and data.npcs and data.npcs[id]
    return npc and AR.Data:Name(npc) or nil
end

-- La lista de misiones de la biblioteca es la misma en todos los libros.
local function questsList(data)
    local books = data.books or {}
    local firstID
    for itemID in pairs(books) do
        if not firstID or itemID < firstID then firstID = itemID end
    end
    return firstID and books[firstID].quests or {}
end

local function distanceTo(pos, state)
    local loc = state.loc or {}
    if not pos or pos.m == nil or loc.mapID ~= pos.m then return nil end
    local x, y = tonumber(pos.x), tonumber(pos.y)
    local px, py = tonumber(loc.x), tonumber(loc.y)
    if not x or not y or not px or not py then return nil end
    return (x - px) ^ 2 + (y - py) ^ 2
end

-- Libros que faltan: primero los del mapa actual por distancia; luego los seguros por cercanía
-- de nivel y al final los peligrosos por nivel mínimo de la zona.
local function missingBooks(data, state, owned)
    local level = tonumber(state.char and state.char.level) or 0
    local loc = state.loc or {}
    local missing = {}
    for itemID, book in pairs(data.books or {}) do
        if not owned[itemID] then
            local pos = book.pos
            local minimum = book.zoneLvl and tonumber(book.zoneLvl.min)
            missing[#missing + 1] = {
                itemID = itemID,
                name = AR.Data:Name(book) or tostring(itemID),
                pos = pos,
                mapID = pos and pos.m,
                min = minimum,
                current = loc.mapID ~= nil and pos ~= nil and pos.m == loc.mapID,
                distance = distanceTo(pos, state),
                safe = minimum == nil or minimum <= level + SAFE_MARGIN,
                offset = math.abs((minimum or level) - level),
            }
        end
    end
    table.sort(missing, function(a, b)
        if a.current ~= b.current then return a.current end
        if a.current then
            local ad, bd = a.distance or math.huge, b.distance or math.huge
            if ad ~= bd then return ad < bd end
        elseif a.safe ~= b.safe then
            return a.safe
        elseif a.safe then
            if a.offset ~= b.offset then return a.offset < b.offset end
        elseif (a.min or math.huge) ~= (b.min or math.huge) then
            return (a.min or math.huge) < (b.min or math.huge)
        end
        if a.name ~= b.name then return a.name < b.name end
        return a.itemID < b.itemID
    end)
    local safe = {}
    for _, book in ipairs(missing) do
        if book.safe then safe[#safe + 1] = book end
    end
    return missing, safe
end

-- La pestaña Biblioteca usa el mismo orden y la misma idea de «seguro» que la recomendación.
Providers.LibraryMissing = missingBooks
Providers.LibraryQuests = questsList

local function booksOpportunity(state, data)
    local library = state.library or {}
    local owned = library.owned or {}
    local ownedCount = tonumber(library.ownedCount) or 0
    local total = tonumber(library.total) or 0
    if total == 0 or ownedCount >= total then return nil end
    local missing, safe = missingBooks(data, state, owned)
    if #missing == 0 then return nil end

    local nextBook = missing[1]
    local zone = zoneName(data, nextBook.mapID)
    local reasons = { zone and { "LIB_NEXT", nextBook.name, zone } or { "LIB_NEXT_ONLY", nextBook.name } }

    for _, entry in ipairs(questsList(data)) do
        local books = tonumber(entry.books)
        if books and books > ownedCount then
            reasons[#reasons + 1] = { "LIB_PRIZE", books - ownedCount, books }
            break
        end
    end

    local shown = 0
    for _, book in ipairs(safe) do
        if book ~= nextBook and shown < NEAR_LIMIT then
            local nearZone = zoneName(data, book.mapID)
            reasons[#reasons + 1] = nearZone and { "LIB_NEAR", book.name, nearZone }
                or { "LIB_NEAR_ONLY", book.name }
            shown = shown + 1
        end
    end

    local opportunity = {
        id = "library:books", kind = "library", conf = "CJ", category = "collect",
        titleText = string.format(AR.L.LIB_BOOKS_TITLE, ownedCount, total),
        reasons = reasons, icon = BOOK_ICON,
    }
    if #safe > 0 then
        local pos = safe[1].pos
        if pos then
            opportunity.location = { mapID = pos.m, x = pos.x, y = pos.y }
        end
    else
        local minimum
        for _, book in ipairs(missing) do
            if book.min and (not minimum or book.min < minimum) then minimum = book.min end
        end
        if minimum then
            opportunity.level = { min = minimum - SAFE_MARGIN }
        end
    end
    return opportunity
end

local function librarianOpportunity(state, data)
    local library = state.library or {}
    local bagCount = tonumber(library.bagCount) or 0
    local level = tonumber(state.char and state.char.level) or 0
    local quests = questsList(data)

    local questID, required
    for _, entry in ipairs(quests) do
        local id = tonumber(entry.quest)
        if id and not completed(id) then questID, required = id, tonumber(entry.books) break end
    end
    if not questID then return nil end
    local quest = data.quests and data.quests[questID] or {}

    local previous = quest.prevAny
    if previous then
        local any = false
        for _, id in ipairs(previous) do
            if completed(id) then any = true break end
        end
        if not any then return nil end
    end

    if bagCount < (required or 1) then return nil end

    local location = Providers.NpcLocation(data, quest.giver, state)
    local reasons = { { "LIB_QUEST", AR.Data:Name(quest) or tostring(questID) } }
    local who = npcName(data, location, quest.giver)
    if who then reasons[#reasons + 1] = { "LIB_LIBRARIAN", who } end

    local opportunity = {
        id = "library:librarian:" .. questID, kind = "librarian", conf = "CJ", category = "collect",
        titleText = string.format(AR.L.LIB_TURNIN_TITLE, bagCount),
        reasons = reasons, icon = TURNIN_ICON,
    }
    local minimum = tonumber(quest.req)
    if minimum and level < minimum then
        opportunity.level = { min = minimum }
    else
        opportunity.location = location
    end
    return opportunity
end

function Providers.Library(state, data)
    if type(data.books) ~= "table" then return {} end
    local result = {}
    local books = booksOpportunity(state, data)
    if books then result[#result + 1] = books end
    local librarian = librarianOpportunity(state, data)
    if librarian then result[#result + 1] = librarian end
    return result
end

AR.Engine:Register("library", Providers.Library, "collect")
