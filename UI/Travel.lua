local ADDON, AR = ...

AR.Travel = {}
local Travel = AR.Travel

local function mapInfo(map)
    if not map or not AR.Compat:has("C_Map.GetMapInfo") then
        return nil
    end
    local ok, value = AR.Compat:call(C_Map.GetMapInfo, map)
    return ok and type(value) == "table" and value or nil
end

local function continent(map, info)
    if type(info) ~= "table" then
        return nil
    end
    local parent = tonumber(info.parentMapID)
    local parentInfo = parent and parent ~= 0 and mapInfo(parent) or nil
    return parentInfo and parentInfo.name or info.name
end

local function nearestNode(map, x, y)
    if not map or not AR.Compat:has("C_TaxiMap.GetAllTaxiNodes") then
        return nil
    end
    local ok, nodes = AR.Compat:call(C_TaxiMap.GetAllTaxiNodes, map)
    if not ok or type(nodes) ~= "table" then
        return nil
    end
    local best, distance
    for _, node in ipairs(nodes) do
        if type(node) == "table" then
            local nx = tonumber(node.x or (type(node.position) == "table" and node.position.x))
            local ny = tonumber(node.y or (type(node.position) == "table" and node.position.y))
            if nx and ny and nx >= 0 and nx <= 1 and ny >= 0 and ny <= 1 and type(node.name) == "string" then
                local current = (nx - x) ^ 2 + (ny - y) ^ 2
                if not distance or current < distance then
                    best = { name = node.name, x = nx, y = ny }
                    distance = current
                end
            end
        end
    end
    return best
end

function Travel:Advice(destino)
    if type(destino) ~= "table" then
        return nil
    end
    local target = tonumber(destino.mapID)
    local player = AR.State and AR.State.loc or {}
    local current = tonumber(player.mapID)
    if not target or not current or target == current then
        return nil
    end
    local info = mapInfo(target)
    if not info then
        return nil
    end
    local playerInfo = mapInfo(current)
    local targetContinent = continent(target, info)
    local playerContinent = continent(current, playerInfo)
    local advice = {
        zone = destino.zone or info.name,
        continent = targetContinent,
        sameContinent = targetContinent ~= nil and targetContinent == playerContinent,
    }
    if advice.sameContinent then
        advice.continent = nil
    end
    local targetPoint = AR.Waypoint:PickPoint(destino)
    if targetPoint then
        advice.node = nearestNode(targetPoint.mapID, targetPoint.x, targetPoint.y)
    end
    if not advice.node then
        local parent = tonumber(info.parentMapID)
        if parent and parent ~= 0 then
            advice.node = nearestNode(parent, 0.5, 0.5)
        end
    end
    return advice
end

function Travel:Text(advice)
    if type(advice) ~= "table" then
        return nil
    end
    local lines = {}
    if advice.sameContinent then
        lines[#lines + 1] = string.format(AR.L.TRAVEL_SAME_CONTINENT, tostring(advice.zone or ""))
    else
        lines[#lines + 1] = string.format(AR.L.TRAVEL_OTHER_CONTINENT, tostring(advice.zone or ""), tostring(advice.continent or ""))
    end
    if type(advice.node) == "table" and type(advice.node.name) == "string" then
        lines[#lines + 1] = string.format(AR.L.TRAVEL_FLIGHT_NODE, advice.node.name)
    end
    return table.concat(lines, "\n")
end
