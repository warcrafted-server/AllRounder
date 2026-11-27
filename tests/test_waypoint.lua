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

assert(AR.Waypoint:Provider() == "native")
TomTom = { AddWaypoint = function(_, map, x, y, options)
    assert(map == 10 and x >= 0 and x <= 1 and y >= 0 and y <= 1)
    assert(options.from == "AllRounder" and options.persistent == false)
    return "tomtom-id"
end, RemoveWaypoint = function() end }
assert(AR.Waypoint:Provider() == "tomtom")
local marked = AR.Waypoint:Mark(destination)
assert(marked.provider == "tomtom" and marked.mapID == 10)
assert(AR.Waypoint:Clear())

TomTom.AddWaypoint = function() error("failed") end
local nativeCalls = 0
C_Map.SetUserWaypoint = function(point)
    nativeCalls = nativeCalls + 1
    assert(point.mapID == 10)
end
marked = AR.Waypoint:Mark(destination)
assert(marked.provider == "native" and nativeCalls == 1)
assert(AR.Waypoint:Clear())

TomTom.AddWaypoint = nil
TomTom.RemoveWaypoint = nil
assert(AR.Waypoint:Mark(destination).provider == "native")
C_Map.SetUserWaypoint = nil
UiMapPoint.CreateFromCoordinates = nil
assert(AR.Waypoint:Provider() == nil)
marked = AR.Waypoint:Mark(destination)
assert(marked.provider == nil and marked.x >= 0 and marked.x <= 1)

local nearest = AR.Waypoint:PickPoint(destination, 10, 0.13, 0.13)
assert(nearest.x == 0.14 and nearest.y == 0.13)
local grouped = AR.Waypoint:PickPoint(destination, 11)
assert(grouped.x < 0.2 and grouped.y < 0.2)
local many = AR.Waypoint:PickPoints(destination, 2, 10, 0.8, 0.8)
assert(#many == 2 and many[1].x > 0.8)

TomTom = { AddWaypoint = function(_, map, x, y) return tostring(map) .. ":" .. tostring(x) end, RemoveWaypoint = function() end }
local route = AR.Waypoint:MarkMany(destination, 2)
assert(route.provider == "tomtom" and #route.points == 2)
assert(AR.Waypoint:Clear())

C_Map.GetBestMapForUnit = function() return 10 end
C_Map.GetPlayerMapPosition = function() return { GetXY = function() return 0.8, 0.8 end } end
assert(AR.Waypoint:Mark(destination).x > 0.8)
C_Map.GetPlayerMapPosition = function() return { GetXY = function() return 0.1, 0.1 end } end
assert(AR.Waypoint:Mark(destination).x < 0.2)
assert(AR.Waypoint:Clear())

local mapCalls = 0
InCombatLockdown = function() return true end
TomTom.AddWaypoint = function() mapCalls = mapCalls + 1 end
assert(AR.Waypoint:Mark(destination) == nil)
assert(AR.Waypoint:MarkMany(destination, 2) == nil)
assert(not AR.Waypoint:Clear() and mapCalls == 0)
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
