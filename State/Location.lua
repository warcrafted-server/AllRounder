local ADDON, AR = ...

local function collect(state)
    local loc = state.loc
    loc.mapID = nil
    loc.x = nil
    loc.y = nil
    if AR.Compat:has("C_Map.GetBestMapForUnit") then
        local ok, mapID = AR.Compat:call(C_Map.GetBestMapForUnit, "player")
        if ok then loc.mapID = mapID end
    end
    if loc.mapID and AR.Compat:has("C_Map.GetPlayerMapPosition") then
        local ok, position = AR.Compat:call(C_Map.GetPlayerMapPosition, loc.mapID, "player")
        if ok and position ~= nil and type(position.GetXY) == "function" then
            local okXY, x, y = AR.Compat:call(position.GetXY, position)
            if okXY then
                if type(x) == "number" then loc.x = x end
                if type(y) == "number" then loc.y = y end
            end
        end
    end
    if AR.Compat:has("GetRealZoneText") then
        local ok, zone = AR.Compat:call(GetRealZoneText)
        if ok then loc.zoneName = zone end
    end
end

AR.StateManager:Register("loc", collect, {
    "ZONE_CHANGED_NEW_AREA", "ZONE_CHANGED", "ZONE_CHANGED_INDOORS",
})
