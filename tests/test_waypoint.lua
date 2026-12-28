local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
local destination = {
    title = "Ruins",
    zone = "Desert",
    mapID = 10,
    points = {
        { 0.11, 0.11 },
        { 0.12, 0.12 },
        { 0.14, 0.13 },
        { 0.81, 0.81 },
    },
}

local nativeCalls = 0
C_Map.SetUserWaypoint = function(point)
    nativeCalls = nativeCalls + 1
    assert(point.mapID == 10)
end
local marked = AR.Waypoint:Mark(destination)
assert(marked.mapID == 10 and marked.title == "Ruins" and nativeCalls == 1)
-- El juego devuelve la marca como { uiMapID, position = { x, y } }: solo se quita la propia.
local cleared = 0
C_Map.ClearUserWaypoint = function() cleared = cleared + 1 end
C_Map.GetUserWaypoint = function() return { uiMapID = marked.mapID, position = { x = marked.x, y = marked.y } } end
assert(AR.Waypoint:Clear() and cleared == 1)
marked = AR.Waypoint:Mark(destination)
C_Map.GetUserWaypoint = function() return { uiMapID = 99, position = { x = 0.5, y = 0.5 } } end
assert(AR.Waypoint:Clear() and cleared == 1, "la del jugador se respeta")
C_Map.GetUserWaypoint, C_Map.ClearUserWaypoint = nil, nil

-- Sin marcador en el cliente lo dice, en vez de darlo por marcado.
local setWaypoint, createPoint = C_Map.SetUserWaypoint, UiMapPoint.CreateFromCoordinates
C_Map.SetUserWaypoint, UiMapPoint.CreateFromCoordinates = nil, nil
local nothing, why = AR.Waypoint:Mark(destination)
assert(nothing == nil and why == "map")
C_Map.SetUserWaypoint, UiMapPoint.CreateFromCoordinates = setWaypoint, createPoint

local nearest = AR.Waypoint:PickPoint(destination, 10, 0.13, 0.13)
assert(nearest.x == 0.14 and nearest.y == 0.13)
local grouped = AR.Waypoint:PickPoint(destination, 11)
assert(grouped.x < 0.2 and grouped.y < 0.2)

C_Map.GetBestMapForUnit = function() return 10 end
C_Map.GetPlayerMapPosition = function() return { GetXY = function() return 0.8, 0.8 end } end
assert(AR.Waypoint:Mark(destination).x > 0.8)
C_Map.GetPlayerMapPosition = function() return { GetXY = function() return 0.1, 0.1 end } end
assert(AR.Waypoint:Mark(destination).x < 0.2)
assert(AR.Waypoint:Clear())

nativeCalls = 0
InCombatLockdown = function() return true end
assert(AR.Waypoint:Mark(destination) == nil)
assert(not AR.Waypoint:Clear() and nativeCalls == 0)
InCombatLockdown = function() return false end

AR.State.loc = { mapID = 1 }
C_Map.GetMapInfo = function(map)
    local maps = {
        [1] = { name = "Zone A", parentMapID = 100 },
        [10] = { name = "Desert", parentMapID = 100 },
        [20] = { name = "Other", parentMapID = 200 },
        [100] = { name = "Kalimdor" },
        [200] = { name = "Eastern Kingdoms" },
    }
    return maps[map]
end
C_TaxiMap.GetAllTaxiNodes = function(map)
    if map == 10 then
        return { { name = "Desert Flight", x = 0.2, y = 0.2 } }
    end
    return {}
end
local sameMap = AR.Travel:Advice({ mapID = 1 })
assert(sameMap == nil)
local travel = AR.Travel:Advice(destination)
assert(travel.zone == "Desert" and travel.sameContinent and travel.node.name == "Desert Flight")
assert(AR.Travel:Text(travel):find("Desert", 1, true))
local other = AR.Travel:Advice({ mapID = 20 })
assert(other.zone == "Other" and other.continent == "Eastern Kingdoms" and not other.sameContinent)
C_Map.GetMapInfo = nil
assert(AR.Travel:Advice(destination) == nil)
C_TaxiMap.GetAllTaxiNodes = nil
AR.State.loc = { mapID = 1 }
C_Map.GetMapInfo = function(map)
    if map == 1 then return { name = "Zone A", parentMapID = 100 } end
    if map == 10 then return { name = "Desert", parentMapID = 100 } end
    if map == 100 then return { name = "Kalimdor" } end
end
travel = AR.Travel:Advice(destination)
assert(travel and travel.node == nil)
