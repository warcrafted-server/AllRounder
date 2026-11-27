local ADDON, AR = ...

AR.Waypoint = {}
local Waypoint = AR.Waypoint
local tomtomIDs = {}
local nativeSet = false
local nativePoint

local function combat()
    if not AR.Compat:has("InCombatLockdown") then
        return false
    end
    local ok, value = AR.Compat:call(InCombatLockdown)
    return ok and value == true
end

local function mapID(destino)
    if type(destino) ~= "table" then
        return nil
    end
    local value = tonumber(destino.mapID)
    return value and value > 0 and value or nil
end

local function points(destino)
    local result = {}
    if type(destino) ~= "table" then
        return result
    end
    if type(destino.points) == "table" then
        for _, point in ipairs(destino.points) do
            if type(point) == "table" then
                local x = tonumber(point.x or point[1])
                local y = tonumber(point.y or point[2])
                if x and y and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
                    result[#result + 1] = { x = x, y = y }
                end
            end
        end
    else
        local x = tonumber(destino.x)
        local y = tonumber(destino.y)
        if x and y and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
            result[1] = { x = x, y = y }
        end
    end
    return result
end

local function groups(destino)
    local cells, order = {}, {}
    for _, point in ipairs(points(destino)) do
        local cx, cy = math.floor(point.x * 10), math.floor(point.y * 10)
        local key = cx .. ":" .. cy
        local cell = cells[key]
        if not cell then
            cell = { cx = cx, cy = cy, count = 0, x = 0, y = 0 }
            cells[key] = cell
            order[#order + 1] = key
        end
        cell.count = cell.count + 1
        cell.x = cell.x + point.x
        cell.y = cell.y + point.y
    end
    local result = {}
    for _, key in ipairs(order) do
        local cell = cells[key]
        result[#result + 1] = {
            x = cell.x / cell.count,
            y = cell.y / cell.count,
            count = cell.count,
            cx = cell.cx,
            cy = cell.cy,
        }
    end
    return result
end

local function orderedGroups(destino, playerMap, px, py)
    local result = groups(destino)
    local close = tonumber(playerMap) == mapID(destino) and tonumber(px) and tonumber(py)
    table.sort(result, function(a, b)
        if close then
            local da = (a.x - px) ^ 2 + (a.y - py) ^ 2
            local db = (b.x - px) ^ 2 + (b.y - py) ^ 2
            if da ~= db then
                return da < db
            end
        end
        if a.count ~= b.count then
            return a.count > b.count
        end
        if a.cx ~= b.cx then
            return a.cx < b.cx
        end
        return a.cy < b.cy
    end)
    return result
end

function Waypoint:Provider()
    if AR.Compat:has("TomTom.AddWaypoint") then
        return "tomtom"
    end
    if AR.Compat:has("C_Map.SetUserWaypoint") and AR.Compat:has("UiMapPoint.CreateFromCoordinates") then
        return "native"
    end
    return nil
end

function Waypoint:PickPoint(destino, playerMap, px, py)
    local map = mapID(destino)
    local choices = points(destino)
    if not map or #choices == 0 then
        return nil
    end
    if tonumber(playerMap) == map and tonumber(px) and tonumber(py) then
        local best, distance
        for _, point in ipairs(choices) do
            local current = (point.x - px) ^ 2 + (point.y - py) ^ 2
            if not distance or current < distance then
                best, distance = point, current
            end
        end
        return { mapID = map, x = best.x, y = best.y }
    end
    local best = orderedGroups(destino)[1]
    return best and { mapID = map, x = best.x, y = best.y } or nil
end

function Waypoint:PickPoints(destino, n, playerMap, px, py)
    local result = {}
    local choices = orderedGroups(destino, playerMap, px, py)
    n = math.max(1, math.floor(tonumber(n) or 1))
    for i = 1, math.min(n, #choices) do
        result[#result + 1] = { mapID = mapID(destino), x = choices[i].x, y = choices[i].y }
    end
    return result
end

local function clearTomTom()
    if AR.Compat:has("TomTom.RemoveWaypoint") then
        for _, id in ipairs(tomtomIDs) do
            AR.Compat:call(TomTom.RemoveWaypoint, TomTom, id)
        end
    end
    tomtomIDs = {}
end

local function clearNative()
    if nativeSet and AR.Compat:has("C_Map.ClearUserWaypoint") then
        local ownsWaypoint = true
        if AR.Compat:has("C_Map.GetUserWaypoint") then
            local ok, current = AR.Compat:call(C_Map.GetUserWaypoint)
            ownsWaypoint = false
            if ok and type(current) == "table" and type(nativePoint) == "table" then
                local okMap, currentMap = AR.Compat:call(current.GetUiMapID, current)
                local okXY, x, y = AR.Compat:call(current.GetXY, current)
                x, y = tonumber(x), tonumber(y)
                ownsWaypoint = okMap and okXY and x and y and currentMap == nativePoint.mapID
                    and math.abs(x - nativePoint.x) < 0.000001 and math.abs(y - nativePoint.y) < 0.000001
            end
        end
        if ownsWaypoint then
            AR.Compat:call(C_Map.ClearUserWaypoint)
        end
    end
    nativeSet = false
    nativePoint = nil
end

function Waypoint:Clear()
    if combat() then
        return false
    end
    local had = #tomtomIDs > 0 or nativeSet
    clearTomTom()
    clearNative()
    return had
end

local function openMap(map)
    if AR.Compat:has("OpenWorldMap") then
        local ok = AR.Compat:call(OpenWorldMap, map)
        if ok then
            return true
        end
    end
    if AR.Compat:has("WorldMapFrame.SetMapID") then
        local ok = AR.Compat:call(WorldMapFrame.SetMapID, WorldMapFrame, map)
        return ok
    end
    return false
end

-- La posición guardada solo cambia al cambiar de zona: para elegir el punto cercano hay que releerla.
local function playerPosition()
    AR.StateManager:Refresh("loc")
    local loc = AR.State.loc
    return loc.mapID, loc.x, loc.y
end

local function setTomTom(destino, point, title)
    if not AR.Compat:has("TomTom.AddWaypoint") then
        return nil
    end
    local ok, id = AR.Compat:call(TomTom.AddWaypoint, TomTom, point.mapID, point.x, point.y, {
        title = title,
        from = "AllRounder",
        persistent = false,
        minimap = true,
        world = true,
    })
    if ok and id ~= nil and id ~= false then
        return id
    end
    return nil
end

local function setNative(point)
    if not AR.Compat:has("C_Map.SetUserWaypoint") or not AR.Compat:has("UiMapPoint.CreateFromCoordinates") then
        return false
    end
    local okPoint, userPoint = AR.Compat:call(UiMapPoint.CreateFromCoordinates, point.mapID, point.x, point.y)
    if not okPoint or not userPoint then
        return false
    end
    local okSet = AR.Compat:call(C_Map.SetUserWaypoint, userPoint)
    if not okSet then
        return false
    end
    if AR.Compat:has("C_SuperTrack.SetSuperTrackedUserWaypoint") then
        AR.Compat:call(C_SuperTrack.SetSuperTrackedUserWaypoint, true)
    end
    return true
end

function Waypoint:Mark(destino, opts)
    if combat() then
        return nil, "combat"
    end
    local point = self:PickPoint(destino, playerPosition())
    if not point then
        return nil, "coordinates"
    end
    local title = type(destino.title) == "string" and destino.title or "AllRounder"
    self:Clear()
    local provider
    local id = setTomTom(destino, point, title)
    if id then
        tomtomIDs = { id }
        provider = "tomtom"
    elseif setNative(point) then
        nativeSet = true
        nativePoint = { mapID = point.mapID, x = point.x, y = point.y }
        provider = "native"
    end
    if type(opts) == "table" and opts.openMap == true then
        openMap(point.mapID)
    end
    return { provider = provider, mapID = point.mapID, x = point.x, y = point.y, title = title }
end

function Waypoint:MarkMany(destino, n)
    if combat() then
        return nil, "combat"
    end
    if not mapID(destino) then
        return nil, "coordinates"
    end
    if not AR.Compat:has("TomTom.AddWaypoint") then
        return self:Mark(destino)
    end
    local chosen = self:PickPoints(destino, n, playerPosition())
    if #chosen == 0 then
        return self:Mark(destino)
    end
    self:Clear()
    local ids = {}
    for i, point in ipairs(chosen) do
        local title = tostring(destino.title or "AllRounder") .. " (" .. i .. "/" .. #chosen .. ")"
        local id = setTomTom(destino, point, title)
        if id then
            ids[#ids + 1] = id
        end
    end
    if #ids == 0 then
        return self:Mark(destino)
    end
    tomtomIDs = ids
    return { provider = "tomtom", points = chosen }
end
