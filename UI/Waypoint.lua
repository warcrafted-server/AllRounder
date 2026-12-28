local ADDON, AR = ...

AR.Waypoint = {}
local Waypoint = AR.Waypoint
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

-- El grupo con más puntos; a igualdad, el de más arriba a la izquierda, para que no cambie.
local function densest(destino)
    local best
    for _, group in ipairs(groups(destino)) do
        if not best or group.count > best.count or (group.count == best.count
            and (group.cx < best.cx or (group.cx == best.cx and group.cy < best.cy))) then best = group end
    end
    return best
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
    local best = densest(destino)
    return best and { mapID = map, x = best.x, y = best.y } or nil
end

local function clearNative()
    if nativeSet and AR.Compat:has("C_Map.ClearUserWaypoint") then
        local ownsWaypoint = true
        if AR.Compat:has("C_Map.GetUserWaypoint") then
            local ok, current = AR.Compat:call(C_Map.GetUserWaypoint)
            ownsWaypoint = false
            if ok and type(current) == "table" and type(nativePoint) == "table" then
                local position = type(current.position) == "table" and current.position or {}
                local x, y = tonumber(position.x), tonumber(position.y)
                ownsWaypoint = x and y and current.uiMapID == nativePoint.mapID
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
    local had = nativeSet
    clearNative()
    return had
end

local FLASH = 6      -- segundos
-- Un aro dorado que se cierra sobre el sitio varias veces: en un mapa lleno de marcas, la nueva no se encuentra sola.
local ring
local function flash(shown, x, y)
    local world = _G.WorldMapFrame
    local canvas = world and type(world.GetCanvas) == "function" and world:GetCanvas()
    if not canvas or not world:IsShown() or world:GetMapID() ~= shown then return end
    if not ring then
        ring = CreateFrame("Frame", nil, canvas)
        ring:SetFrameStrata("HIGH")
        local art = ring:CreateTexture(nil, "OVERLAY")
        art:SetAllPoints()
        art:SetTexture("Interface\\Minimap\\Ping\\ping4")
        art:SetBlendMode("ADD")
        art:SetVertexColor(1, 0.82, 0)
        ring:SetScript("OnUpdate", function(self, elapsed)
            self.time = self.time + elapsed
            if self.time > FLASH or world:GetMapID() ~= self.shown then return self:Hide() end
            local beat = self.time % 1
            local size = (150 - 105 * beat) * UIParent:GetEffectiveScale() / canvas:GetEffectiveScale()
            self:SetSize(size, size)
            self:SetAlpha(math.min(1, 0.35 + beat))
        end)
    end
    ring.time, ring.shown = 0, shown
    ring:SetSize(1, 1)
    ring:ClearAllPoints()
    ring:SetPoint("CENTER", canvas, "TOPLEFT", canvas:GetWidth() * x, -canvas:GetHeight() * y)
    ring:Show()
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
    if not setNative(point) then
        AR.Say(AR.L.WAYPOINT_FAILED)
        return nil, "map"
    end
    nativeSet = true
    nativePoint = { mapID = point.mapID, x = point.x, y = point.y }
    AR.Say(string.format(AR.L.WAYPOINT_SET, title))
    if type(opts) == "table" and opts.openMap == true then
        -- La ventana taparía el mapa.
        if AR.UI.Main and AR.UI.Main:IsShown() then AR.UI.Main:Close() end
        if openMap(point.mapID) and C_Timer then
            C_Timer.After(0, function() flash(point.mapID, point.x, point.y) end)
        end
    end
    return { mapID = point.mapID, x = point.x, y = point.y, title = title }
end
