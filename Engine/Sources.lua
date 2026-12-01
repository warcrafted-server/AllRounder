local ADDON, AR = ...

-- Fuentes de un objeto a partir de AR.Data (docs/DATOS.md): matar, comprar, recoger y fabricar.
-- Funciones puras: solo leen datos y estado, sin llamar a la API del juego.
local Sources = {}
AR.Engine.Sources = Sources

local Providers = AR.Engine.Providers
local SIDES = { Alliance = "A", Horde = "H" }
local DEFAULT_LIMIT = 8
local FOUND_LIMIT = 10
local INFINITY = math.huge

local function allowedSide(entry, side)
    return not side or not entry or not entry.side or entry.side == "AH" or entry.side == side
end

local function contains(list, value)
    for index = 1, #(list or {}) do
        if list[index] == value then return true end
    end
    return false
end

local function copyList(list)
    local copy = {}
    for index = 1, #(list or {}) do copy[index] = list[index] end
    return copy
end

local function cleanPoints(points)
    local result = {}
    for _, point in ipairs(points or {}) do
        result[#result + 1] = { mapID = point.mapID, x = point.x, y = point.y }
    end
    return result
end

local function pointsOf(data, ids, negative)
    local points = {}
    Providers.PlacesOf(data, ids, negative, points)
    return points
end

-- Punto más cercano en el mapa del jugador (o el primero), con «aquí» y la distancia en ese mapa.
local function locate(state, points)
    local point = Providers.Nearest(points, state)
    if not point then return nil, false, nil end
    local loc = state.loc or {}
    local here = point.mapID ~= nil and loc.mapID ~= nil and point.mapID == loc.mapID
    local distance
    if here and loc.x and loc.y then
        distance = math.sqrt((point.x - loc.x) ^ 2 + (point.y - loc.y) ^ 2)
    end
    return { mapID = point.mapID, x = point.x, y = point.y }, here, distance
end

local function entryName(data, id, negative)
    local entry = data.spots and data.spots[negative and -id or id]
    if not negative and data.npcs then entry = data.npcs[id] or entry end
    return entry and AR.Data:Name(entry) or nil
end

-- Índice inverso objeto -> { npc, price }, construido una sola vez por tabla de vendedores.
local vendorIndex, vendorSource = {}, nil

function Sources.VendorIndex(data)
    local vendors = type(data) == "table" and data.vendors or nil
    if vendorSource ~= vendors then
        vendorIndex, vendorSource = {}, vendors
        for npcID, vendor in pairs(vendors or {}) do
            for _, item in ipairs(type(vendor) == "table" and vendor.items or {}) do
                local itemID = tonumber(item.i)
                if itemID then
                    local list = vendorIndex[itemID]
                    if not list then
                        list = {}
                        vendorIndex[itemID] = list
                    end
                    local repeated = false
                    for index = 1, #list do
                        if list[index].npc == npcID then repeated = true break end
                    end
                    if not repeated then
                        list[#list + 1] = { npc = npcID, price = tonumber(item.p) }
                    end
                end
            end
        end
    end
    return vendorIndex
end

-- Matar: los PNJ que lo sueltan, sin los del otro bando.
local function killSources(data, state, entry, side)
    local result = {}
    local seen = entry.seen or {}
    for _, npcID in ipairs(entry.drop or {}) do
        local npc = data.npcs and data.npcs[npcID]
        if allowedSide(npc, side) then
            local points = pointsOf(data, { npcID }, false)
            local point, here, distance = locate(state, points)
            result[#result + 1] = {
                kind = "kill", id = npcID, name = entryName(data, npcID, false),
                pct = entry.pct and entry.pct[npcID] or nil,
                observed = contains(seen, npcID) or nil,
                map = point and point.mapID or nil, point = point, points = cleanPoints(points),
                here = here, distance = distance,
            }
        end
    end
    -- Primero los de tu zona: una probabilidad alta en la otra punta del mundo sirve menos para farmear.
    table.sort(result, function(a, b)
        if a.here ~= b.here then return a.here == true end
        if a.observed ~= b.observed then return a.observed == true end
        if (a.pct or -1) ~= (b.pct or -1) then return (a.pct or -1) > (b.pct or -1) end
        if (a.distance or INFINITY) ~= (b.distance or INFINITY) then return (a.distance or INFINITY) < (b.distance or INFINITY) end
        return a.id < b.id
    end)
    return result
end

-- Comprar: índice inverso de vendedores, sin los del otro bando.
local function buySources(data, state, itemID, side)
    local result = {}
    for _, vendor in ipairs(Sources.VendorIndex(data)[itemID] or {}) do
        local npc = data.npcs and data.npcs[vendor.npc]
        if allowedSide(npc, side) then
            local points = pointsOf(data, { vendor.npc }, false)
            local point, here, distance = locate(state, points)
            result[#result + 1] = {
                kind = "buy", id = vendor.npc, name = entryName(data, vendor.npc, false),
                price = vendor.price,
                map = point and point.mapID or nil, point = point, points = cleanPoints(points),
                here = here, distance = distance,
            }
        end
    end
    table.sort(result, function(a, b)
        if a.here ~= b.here then return a.here == true end
        if (a.distance or INFINITY) ~= (b.distance or INFINITY) then return (a.distance or INFINITY) < (b.distance or INFINITY) end
        if (a.price or INFINITY) ~= (b.price or INFINITY) then return (a.price or INFINITY) < (b.price or INFINITY) end
        return a.id < b.id
    end)
    return result
end

-- Recoger: nodos de recolección (solo zonas) u objetos del mundo con puntos.
local function gatherSources(data, state, entry)
    local result = {}
    local loc = state.loc or {}
    for _, objectID in ipairs(entry.obj or {}) do
        local node = data.nodes and data.nodes[objectID]
        local source = { kind = "gather", id = objectID, points = {} }
        if node then
            source.name = AR.Data:Name(node)
            source.zones = node.maps and copyList(node.maps) or nil
            source.here = contains(node.maps, loc.mapID)
        else
            local points = pointsOf(data, { objectID }, true)
            local point, here, distance = locate(state, points)
            source.name = entryName(data, objectID, true)
            source.map = point and point.mapID or nil
            source.point = point
            source.points = cleanPoints(points)
            source.here = here
            source.distance = distance
        end
        result[#result + 1] = source
    end
    table.sort(result, function(a, b)
        if a.here ~= b.here then return a.here == true end
        if (a.distance or INFINITY) ~= (b.distance or INFINITY) then return (a.distance or INFINITY) < (b.distance or INFINITY) end
        return a.id < b.id
    end)
    return result
end

local function professionOf(state, skillLine)
    for _, profession in ipairs(state.professions or {}) do
        if tonumber(profession.skillLine) == skillLine then return profession end
    end
    return nil
end

-- Fabricar: recetas de todas las profesiones que crean el objeto.
local function craftSources(data, state, itemID)
    local result = {}
    for skillLine, recipes in pairs(data.professionRecipes or {}) do
        for _, recipe in ipairs(recipes) do
            if tonumber(recipe.item) == itemID then
                local profession = professionOf(state, tonumber(skillLine))
                local rank = profession and tonumber(profession.rank) or 0
                local min = tonumber(recipe.min) or 0
                result[#result + 1] = {
                    kind = "craft", id = recipe.id, name = AR.Data:Name(recipe),
                    points = {},
                    recipe = {
                        id = recipe.id, min = recipe.min, skill = skillLine,
                        known = profession ~= nil, canCraft = profession ~= nil and rank >= min,
                    },
                    here = false,
                }
            end
        end
    end
    table.sort(result, function(a, b)
        local recipeA, recipeB = a.recipe, b.recipe
        if recipeA.canCraft ~= recipeB.canCraft then return recipeA.canCraft == true end
        if recipeA.known ~= recipeB.known then return recipeA.known == true end
        if (recipeA.min or 0) ~= (recipeB.min or 0) then return (recipeA.min or 0) < (recipeB.min or 0) end
        return (recipeA.id or 0) < (recipeB.id or 0)
    end)
    return result
end

local GROUPS = { "kill", "buy", "gather", "craft" }

-- Fuentes de un objeto: los cuatro grupos, ordenados y recortados a opts.limit (8 por defecto).
function Sources.ForItem(data, state, itemID, opts)
    state = state or {}
    local entries = type(data) == "table" and data.itemSources or nil
    local entry = entries and entries[itemID] or {}
    local side = SIDES[state.char and state.char.faction or ""]
    local result = {
        id = itemID,
        name = AR.Data:Name(entry),
        groups = {
            kill = killSources(data, state, entry, side),
            buy = buySources(data, state, itemID, side),
            gather = gatherSources(data, state, entry),
            craft = craftSources(data, state, itemID),
        },
    }
    local limit = tonumber(opts and opts.limit) or DEFAULT_LIMIT
    if limit < 0 then limit = 0 end
    local none = true
    for _, kind in ipairs(GROUPS) do
        local list = result.groups[kind]
        while #list > limit do list[#list] = nil end
        if #list > 0 then none = false end
    end
    result.none = none or nil
    return result
end

-- Quita tildes simples y mayúsculas para buscar por nombre.
local ACCENTS = {
    ["á"] = "a", ["à"] = "a", ["ä"] = "a", ["â"] = "a", ["ã"] = "a",
    ["é"] = "e", ["è"] = "e", ["ë"] = "e", ["ê"] = "e",
    ["í"] = "i", ["ì"] = "i", ["ï"] = "i", ["î"] = "i",
    ["ó"] = "o", ["ò"] = "o", ["ö"] = "o", ["ô"] = "o", ["õ"] = "o",
    ["ú"] = "u", ["ù"] = "u", ["ü"] = "u", ["û"] = "u",
    ["ñ"] = "n", ["ç"] = "c",
    ["Á"] = "a", ["À"] = "a", ["Ä"] = "a",
    ["É"] = "e", ["È"] = "e", ["Ë"] = "e", ["Ê"] = "e",
    ["Í"] = "i", ["Ì"] = "i", ["Ï"] = "i", ["Î"] = "i",
    ["Ó"] = "o", ["Ò"] = "o", ["Ö"] = "o", ["Ô"] = "o", ["Õ"] = "o",
    ["Ú"] = "u", ["Ù"] = "u", ["Ü"] = "u", ["Û"] = "u",
    ["Ñ"] = "n", ["Ç"] = "c",
}

-- Minúsculas solo de ASCII: string.lower puede tocar los bytes UTF-8 que quedan.
local function lowerAscii(text)
    return (string.gsub(text, "[A-Z]", function(char) return string.lower(char) end))
end

local function normalize(text)
    text = tostring(text or "")
    for accent, plain in pairs(ACCENTS) do
        text = string.gsub(text, accent, plain)
    end
    return lowerAscii(text)
end

-- Busca objetos de itemSources por nombre (es o en), sin mayúsculas ni tildes.
-- Devuelve hasta 10 ids: primero los exactos, después los que empiezan por el texto y luego el resto.
function Sources.FindByName(data, text)
    local needle = normalize(text)
    if needle == "" then return {} end
    local found = {}
    for itemID, entry in pairs(type(data) == "table" and data.itemSources or {}) do
        local name = type(entry) == "table" and entry.name or nil
        local spanish, english = normalize(name and name.es), normalize(name and name.en)
        local rank
        if spanish == needle or english == needle then
            rank = 1
        elseif spanish:sub(1, #needle) == needle or english:sub(1, #needle) == needle then
            rank = 2
        elseif string.find(spanish, needle, 1, true) or string.find(english, needle, 1, true) then
            rank = 3
        end
        if rank then found[#found + 1] = { id = itemID, rank = rank } end
    end
    table.sort(found, function(a, b)
        if a.rank ~= b.rank then return a.rank < b.rank end
        return a.id < b.id
    end)
    local result = {}
    for index = 1, math.min(FOUND_LIMIT, #found) do result[index] = found[index].id end
    return result
end
