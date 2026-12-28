local ADDON, AR = ...
local NS = AR.Learn

-- Las fuentes de este bloque dan coordenadas de 0 a 100; la marca es la misma de todo el addon.
local Waypoint = {}
NS.Waypoint = Waypoint

local function mark(uiMap, x, y, name, openMap)
    if type(uiMap) ~= "number" or type(x) ~= "number" or type(y) ~= "number" then return false end
    return AR.Waypoint:Mark({ mapID = uiMap, x = x / 100, y = y / 100, title = name }, { openMap = openMap }) ~= nil
end

function Waypoint:Set(uiMap, x, y, name) return mark(uiMap, x, y, name, false) end
function Waypoint:Show(uiMap, x, y, name) return mark(uiMap, x, y, name, true) end
