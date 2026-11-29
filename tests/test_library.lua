local mock = dofile("tests/wowmock.lua")
local inBags = {}
C_Item.GetItemCount = function(itemID) return inBags[itemID] and 1 or 0 end
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")

-- Datos reales: 40 libros, contador y recuerdo de los que ya no se llevan encima.
mock.event("BAG_UPDATE_DELAYED")
mock.flushTimers()
assert(AR.State.library.total == 40, "los 40 libros del juego")
assert(AR.State.library.ownedCount == 0 and AR.State.library.bagCount == 0)

AR.State.char.level = 22
AR.State.loc = { mapID = 1429, x = 0.5, y = 0.5 }
local realLibrary
for _, op in ipairs(AR.Engine.Providers.Library(AR.State, AR.Data)) do
    if op.kind == "library" then realLibrary = op end
end
assert(realLibrary, "con libros pendientes hay oportunidad")
assert(realLibrary.titleText == string.format(AR.L.LIB_BOOKS_TITLE, 0, 40))
assert(realLibrary.reasons[1][1] == "LIB_NEXT" and realLibrary.reasons[1][3] == "Elwynn Forest")
assert(realLibrary.location and realLibrary.location.mapID == 1429, "ruta al libro seguro de Elwynn")
assert(type(realLibrary.location.x) == "number" and type(realLibrary.location.y) == "number")

local function refresh()
    mock.event("BAG_UPDATE_DELAYED")
    mock.flushTimers()
end
inBags[203755] = true
refresh()
assert(AR.State.library.bagCount == 1 and AR.State.library.ownedCount == 1)
inBags[203755] = nil
refresh()
assert(AR.State.library.bagCount == 0 and AR.State.library.ownedCount == 1, "recuerda el libro entregado")
inBags[203754] = true
mock.event("PLAYER_ENTERING_WORLD")
mock.flushTimers()
assert(AR.State.library.bagCount == 1 and AR.State.library.ownedCount == 2, "también recoge al entrar al mundo")
inBags[203754] = nil
refresh()

-- Datos de prueba: orden por mapa actual, seguridad y nivel.
local QUESTS = {
    { quest = 100, books = 10, rewards = { 1 } },
    { quest = 200, books = 20, rewards = { 2 } },
    { quest = 300, books = nil, rewards = { 3 } },
}
local data = {
    books = {
        [10] = { name = { en = "Far here" }, pos = { m = 2, x = 0.1, y = 0.1 }, zoneLvl = { min = 40, max = 45 }, quests = QUESTS },
        [11] = { name = { en = "Near here" }, pos = { m = 2, x = 0.55, y = 0.45 }, zoneLvl = { min = 35, max = 40 }, quests = QUESTS },
        [12] = { name = { en = "Far safe" }, pos = { m = 3, x = 0.2, y = 0.2 }, zoneLvl = { min = 24, max = 30 }, quests = QUESTS },
        [13] = { name = { en = "Close safe" }, pos = { m = 4, x = 0.3, y = 0.3 }, zoneLvl = { min = 22, max = 30 }, quests = QUESTS },
        [14] = { name = { en = "Danger low" }, pos = { m = 5, x = 0.4, y = 0.4 }, zoneLvl = { min = 35, max = 40 }, quests = QUESTS },
        [15] = { name = { en = "Danger high" }, pos = { m = 6, x = 0.5, y = 0.5 }, zoneLvl = { min = 50, max = 55 }, quests = QUESTS },
    },
    zones = {
        [2] = { name = { en = "Home" } }, [3] = { name = { en = "Far" } }, [4] = { name = { en = "Near" } },
        [5] = { name = { en = "Low" } }, [6] = { name = { en = "High" } },
    },
    quests = {
        [100] = { name = { en = "First" }, req = 1, giver = { 7 } },
        [200] = { name = { en = "Second" }, req = 20, prevAny = { 100 }, giver = { 7 } },
        [300] = { name = { en = "Last" } },
    },
    npcs = { [7] = { name = { en = "Librarian" }, pos = { { m = 2, x = 0.2, y = 0.3 } } } },
}

local function byKind(list, kind)
    for _, op in ipairs(list) do if op.kind == kind then return op end end
end

local state = { char = { level = 22 }, loc = { mapID = 2, x = 0.5, y = 0.5 }, library = { owned = {}, ownedCount = 0, bagCount = 0, total = 6 } }
local books = byKind(AR.Engine.Providers.Library(state, data), "library")
assert(books, "oportunidad de libros")
assert(books.reasons[1][1] == "LIB_NEXT" and books.reasons[1][2] == "Near here", "primero el del mapa actual más cercano")
assert(books.location.mapID == 4 and books.location.x == 0.3, "ruta al primer libro seguro")
assert(books.reasons[2][1] == "LIB_PRIZE" and books.reasons[2][2] == 10 and books.reasons[2][3] == 10)
assert(books.reasons[3][2] == "Close safe" and books.reasons[3][3] == "Near")
assert(books.reasons[4][2] == "Far safe" and #books.reasons == 4, "hasta tres líneas de libros cerca")

-- Sin libros en el mapa actual, primero los seguros por cercanía de nivel.
state.loc = { mapID = 99, x = 0.5, y = 0.5 }
local ordered = byKind(AR.Engine.Providers.Library(state, data), "library")
assert(ordered.reasons[1][2] == "Close safe", "el seguro más cercano a tu nivel va antes que los peligrosos")
state.loc = { mapID = 2, x = 0.5, y = 0.5 }

-- Sin libros seguros la oportunidad queda bloqueada por nivel y sin ruta.
local blockedData = {
    books = {
        [20] = { name = { en = "Too high" }, pos = { m = 2, x = 0.5, y = 0.5 }, zoneLvl = { min = 30, max = 40 }, quests = QUESTS },
        [21] = { name = { en = "Higher" }, pos = { m = 3, x = 0.5, y = 0.5 }, zoneLvl = { min = 40, max = 50 }, quests = QUESTS },
    },
    zones = {}, quests = {}, npcs = {},
}
local blocked = byKind(AR.Engine.Providers.Library(
    { char = { level = 20 }, loc = { mapID = 9 }, library = { owned = {}, ownedCount = 0, bagCount = 0, total = 2 } },
    blockedData), "library")
assert(blocked.level and blocked.level.min == 28 and not blocked.location, "bloqueada por el libro peligroso más bajo")

-- Entrega al bibliotecario: previas, libros suficientes y nivel.
local done = {}
C_QuestLog.IsQuestFlaggedCompleted = function(id) return done[id] == true end
state.library.bagCount = 3
state.char.level = 12
assert(not byKind(AR.Engine.Providers.Library(state, data), "librarian"), "con pocos libros no hay entrega")

state.library.bagCount = 10
local turnIn = byKind(AR.Engine.Providers.Library(state, data), "librarian")
assert(turnIn, "entrega con libros suficientes")
assert(turnIn.id == "library:librarian:100")
assert(turnIn.titleText == string.format(AR.L.LIB_TURNIN_TITLE, 10))
assert(turnIn.reasons[1][2] == "First" and turnIn.reasons[2][2] == "Librarian")
assert(turnIn.location and turnIn.location.mapID == 2 and turnIn.location.npc == 7)

state.library.bagCount = 20
done[100] = true
state.char.level = 12
local blockedTurnIn = byKind(AR.Engine.Providers.Library(state, data), "librarian")
assert(blockedTurnIn.id == "library:librarian:200" and blockedTurnIn.level.min == 20 and not blockedTurnIn.location)

state.char.level = 25
turnIn = byKind(AR.Engine.Providers.Library(state, data), "librarian")
assert(turnIn.id == "library:librarian:200" and turnIn.location.mapID == 2)

-- La misión sin número de libros pide al menos uno.
done[200] = true
state.library.bagCount = 0
assert(not byKind(AR.Engine.Providers.Library(state, data), "librarian"))
state.library.bagCount = 1
turnIn = byKind(AR.Engine.Providers.Library(state, data), "librarian")
assert(turnIn and turnIn.id == "library:librarian:300")

-- Una misión con previas sin completar no se ofrece.
local prevData = { books = { [30] = { name = { en = "Book" }, pos = { m = 1 }, quests = { { quest = 400, books = 10 } } } },
    quests = { [400] = { name = { en = "Locked" }, req = 1, prevAny = { 399 }, giver = { 7 } } }, npcs = {} }
done[100] = false
assert(not byKind(AR.Engine.Providers.Library(
    { char = { level = 30 }, loc = { mapID = 1 }, library = { owned = {}, ownedCount = 0, bagCount = 10, total = 1 } },
    prevData), "librarian"))

-- Sin API de conteo no falla y conserva el total.
C_Item.GetItemCount = nil
local noAPI = mock.loadAddon("NoAPI")
mock.event("ADDON_LOADED", "NoAPI")
mock.event("BAG_UPDATE_DELAYED")
mock.flushTimers()
assert(noAPI.State.library.total == 40 and noAPI.State.library.ownedCount == 2 and noAPI.State.library.bagCount == 0)
local noAPIBooks = byKind(noAPI.Engine.Providers.Library(noAPI.State, noAPI.Data), "library")
assert(noAPIBooks and noAPIBooks.titleText == string.format(noAPI.L.LIB_BOOKS_TITLE, 2, 40))
