local mock = dofile("tests/wowmock.lua")
local done = {}
C_QuestLog.IsQuestFlaggedCompleted = function(questID) return done[questID] == true end
local inBags = {}
C_Item.GetItemCount = function(itemID) return inBags[itemID] and 1 or 0 end
local AR = mock.loadAddon("AllRounderDev")
mock.event("ADDON_LOADED", "AllRounderDev")

-- Cada libro lleva su misión de entrega: completada cuenta como entregado sin haberlo visto en la bolsa.
local antonidas = AR.Data.books[203754]
assert(antonidas.turnin == 79091, "misión de entrega de Antonidas")
local withTurnin = 0
for _, book in pairs(AR.Data.books) do if book.turnin then withTurnin = withTurnin + 1 end end
assert(withTurnin == 40, "los 40 libros tienen misión de entrega: " .. withTurnin)

done[79091] = true
inBags[203755] = true
AR.State.char.level = 22
AR.State.loc = { mapID = 1429, x = 0.5, y = 0.5 }
mock.event("BAG_UPDATE_DELAYED")
mock.flushTimers()
local library = AR.State.library
assert(library.turnedIn[203754] and library.owned[203754] and library.turnedInCount == 1)
assert(library.bags[203755] and not library.turnedIn[203755])

-- La pestaña se dibuja con sus grupos y elige un libro que falta.
AR.UI.Main:Open()
AR.UI.Main:SetView("collect", "library")
local tab = AR.UI.Main.modules.library
assert(tab.root, "pestaña construida")
-- Main envuelve Refresh en safeCall y se tragaría un error de dibujo: aquí se llama directo.
local okR, errR = pcall(tab.Refresh, tab)
assert(okR, tostring(errR))
local groups = {}
for index = 1, tab.headers.used or 0 do groups[tab.headers[index].group] = true end
assert(groups.safe and groups.bags and groups.done, "grupos de la lista")
assert(tab.selected and tab.selected ~= 203754 and tab.selected ~= 203755, "selecciona uno que falta")
assert(tab.summary.bar.text:GetText() == string.format(AR.L.LIB_BAR, 1, 40), tab.summary.bar.text:GetText())

-- «Ir al siguiente» guía al primero de tu nivel y pasa solo al siguiente al cogerlo.
local marked = {}
AR.Waypoint.Mark = function(_, destino) marked[#marked + 1] = destino; return { mapID = destino.mapID } end
tab:GuideNext()
local first = tab.guide
assert(first and marked[1] and marked[1].mapID, "marca el siguiente libro")
inBags[first] = true
mock.event("BAG_UPDATE_DELAYED")
mock.flushTimers()
assert(tab.guide and tab.guide ~= first and #marked == 2, "pasa al siguiente al coger el libro")

-- Plegar un grupo oculta sus filas.
local before = tab.rows.used
tab.collapsed.safe = true
tab:Refresh()
assert(tab.rows.used < before, "el grupo plegado no muestra filas")
