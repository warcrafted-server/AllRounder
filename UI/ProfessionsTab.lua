local ADDON, AR = ...

local ProfessionsTab = {}
local ICONS = {
    route = "Interface\\Icons\\INV_Misc_Note_01",
    trainer = "Interface\\Icons\\INV_Misc_Book_09",
    cap = "Interface\\Icons\\INV_Misc_Book_09",
    zones = "Interface\\Icons\\INV_Misc_Map_01",
    recipes = "Interface\\Icons\\INV_Scroll_03",
    empty = "Interface\\Icons\\INV_Misc_Bag_10",
}
local SIDES = { Alliance = "A", Horde = "H" }
-- Herboristería, desuello y pesca solo traen recetas sueltas de campamento: no tienen ruta de fabricación.
local GATHERING = { [182] = true, [393] = true, [356] = true }
local FISHING = 356
local FISH_SUBTITLE = 3
local FISH_NEXT = 4
local COLOR_KEYS = { orange = "PROF_COLOR_ORANGE", yellow = "PROF_COLOR_YELLOW", green = "PROF_COLOR_GREEN" }
local TARGET_NEXT = { [5] = 10, [10] = "max" }
local TARGET_LABELS = { [5] = "PROF_TARGET_5", [10] = "PROF_TARGET_10", max = "PROF_TARGET_MAX" }
local WHERE_LIMIT = 3

local function inCombat()
    if AR.State and AR.State.inCombat then return true end
    if AR.Compat:has("InCombatLockdown") then
        local ok, value = AR.Compat:call(InCombatLockdown)
        return ok and value == true
    end
    return false
end

local function name(entry)
    return AR.Data:Name(entry)
end

local function routeButton(location, title)
    if type(location) ~= "table" or location.mapID == nil or location.x == nil or location.y == nil then return nil end
    return { text = AR.L.PROF_ROUTE_BUTTON, primary = true, onClick = function()
        if not inCombat() then
            AR.Waypoint:Mark({ mapID = location.mapID, x = location.x, y = location.y, title = title }, { openMap = true })
        end
    end }
end

local function addRoute(detail, location, title)
    local button = routeButton(location, title)
    if button then detail.buttons[#detail.buttons + 1] = button end
end

local function targetButton(skillLine)
    local value = AR.ProfessionRoute.GetTarget(skillLine)
    return { text = AR.L[TARGET_LABELS[value] or TARGET_LABELS[10]], onClick = function()
        if inCombat() then return end
        AR.ProfessionRoute.SetTarget(skillLine, TARGET_NEXT[value] or 5)
        ProfessionsTab:Refresh()
    end }
end

local function materialName(material)
    if material.name then return material.name end
    local reagent = AR.Data.reagents and AR.Data.reagents[material.itemID]
    return name(reagent) or tostring(material.itemID)
end

local function vendorText(source, missing)
    if type(source) ~= "table" or source.kind ~= "vendor" then return nil end
    local npc = source.npc and AR.Data.npcs and AR.Data.npcs[source.npc]
    local npcName = name(npc)
    if not npcName then return nil end
    local text = string.format(AR.L.PROF_MATERIAL_MISSING, missing)
    if source.price then
        return text .. " · " .. string.format(AR.L.PROF_MATERIAL_VENDOR, npcName, AR.Engine.Providers.Money(source.price))
    end
    return text .. " · " .. string.format(AR.L.PROF_MATERIAL_VENDOR_ONLY, npcName)
end

-- Un botón «Dónde» por material que falte: primero los que más faltan y como mucho tres.
local function addWhereButtons(detail, materials)
    local list = {}
    for _, material in ipairs(materials or {}) do
        local itemID = tonumber(material.itemID)
        if itemID and (material.missing or 0) > 0 then
            list[#list + 1] = { itemID = itemID, name = materialName(material), missing = material.missing or 0 }
        end
    end
    table.sort(list, function(a, b)
        if a.missing ~= b.missing then return a.missing > b.missing end
        return a.itemID < b.itemID
    end)
    for index, entry in ipairs(list) do
        if index > WHERE_LIMIT then break end
        detail.buttons[#detail.buttons + 1] = {
            text = string.format(AR.L.WHERE_BUTTON_MATERIAL, entry.name),
            onClick = function()
                if not inCombat() then AR.UI.Where:Show(entry.itemID) end
            end,
        }
    end
end

local function routeRow(profession, prefix)
    local skillLine = profession.skillLine
    local recipes = AR.Data.professionRecipes and AR.Data.professionRecipes[skillLine]
    if GATHERING[skillLine] or type(recipes) ~= "table" or #recipes == 0 or AR.ProfessionRoute.AtCap(profession) then return nil end
    local route = AR.ProfessionRoute.Query(skillLine)
    if type(route) ~= "table" then return nil end
    local blocked = route.blockedAt
    local title, subtitle
    if blocked then
        title = string.format(AR.L.PROF_ROUTE_BLOCKED, blocked)
        subtitle = AR.L.PROF_ROUTE_BLOCKED_SUBTITLE
    else
        title = string.format(AR.L.PROF_ROUTE_TITLE, route.target or 0)
        local missing = 0
        for _, material in ipairs(route.materials or {}) do
            if (material.missing or 0) > 0 then missing = missing + 1 end
        end
        subtitle = missing > 0 and string.format(AR.L.PROF_ROUTE_SUBTITLE, route.totalCrafts or 0, missing)
            or AR.L.PROF_ROUTE_ALL
    end
    local detail = { title = title, subtitle = subtitle, blocks = {}, buttons = { targetButton(skillLine) } }
    local steps = {}
    for index, segment in ipairs(route.segments or {}) do
        steps[#steps + 1] = {
            text = string.format(AR.L.PROF_STEP, segment.crafts or 0, segment.name or tostring(segment.spellID),
                segment.fromRank or 0, segment.toRank or 0),
            state = index == 1 and "now" or "next",
            sub = COLOR_KEYS[segment.color] and AR.L[COLOR_KEYS[segment.color]] or nil,
        }
    end
    if #steps > 0 then detail.blocks[#detail.blocks + 1] = { label = AR.L.PROF_STEPS, steps = steps } end
    local materials = {}
    for _, material in ipairs(route.materials or {}) do
        local missing = material.missing or 0
        materials[#materials + 1] = {
            text = string.format(AR.L.PROF_MATERIAL, materialName(material), material.have or 0, material.need or 0),
            sub = missing > 0 and vendorText(material.source, missing) or nil,
        }
    end
    if #materials > 0 then detail.blocks[#detail.blocks + 1] = { label = AR.L.PROF_MATERIALS, steps = materials } end
    if blocked then
        local nextRows = {}
        for _, recipe in ipairs(route.next or {}) do
            nextRows[#nextRows + 1] = {
                text = string.format(AR.L.PROF_NEXT_RECIPE, recipe.name or tostring(recipe.spellID), recipe.min or 0),
                sub = recipe.trainer and AR.L.PROF_NEXT_TRAINER or AR.L.PROF_NEXT_OTHER,
            }
        end
        if #nextRows > 0 then detail.blocks[#detail.blocks + 1] = { label = AR.L.PROF_NEXT_RECIPES, steps = nextRows } end
    else
        for _, material in ipairs(route.materials or {}) do
            local source = material.source
            if (material.missing or 0) > 0 and type(source) == "table" and source.kind == "vendor" then
                local button = routeButton(source.location, title)
                if button then
                    detail.buttons[#detail.buttons + 1] = button
                    break
                end
            end
        end
    end
    addWhereButtons(detail, route.materials)
    return { key = prefix .. ":route", title = title, subtitle = subtitle, icon = ICONS.route, detail = detail }
end

local function trainerRow(trainer, prefix)
    if type(trainer) ~= "table" or (trainer.count or 0) <= 0 then return nil end
    local title = string.format(AR.L.PROF_INSTRUCTOR_TITLE, trainer.count)
    local subtitle
    if trainer.partial and (trainer.cost or 0) == 0 then
        subtitle = AR.L.PROF_COST_UNKNOWN
    elseif trainer.partial then
        subtitle = string.format(AR.L.PROF_COST_AT_LEAST, AR.Engine.Providers.Money(trainer.cost))
    else
        subtitle = string.format(AR.L.PROF_COST, AR.Engine.Providers.Money(trainer.cost or 0))
    end
    local steps = {}
    for _, spell in ipairs(trainer.spells or {}) do
        steps[#steps + 1] = {
            text = spell.name or tostring(spell.spellID),
            sub = spell.skill and string.format(AR.L.PROF_SKILL, spell.skill) or nil,
        }
    end
    local detail = { title = title, subtitle = subtitle, blocks = {}, buttons = {} }
    if #steps > 0 then detail.blocks[1] = { label = AR.L.PROF_INSTRUCTOR_LIST, steps = steps } end
    addRoute(detail, trainer.location, title)
    return { key = prefix .. ":trainer", title = title, subtitle = subtitle, icon = ICONS.trainer, detail = detail }
end

local function capRow(profession, trainer, prefix)
    if not AR.ProfessionRoute.AtCap(profession) then return nil end
    local title = string.format(AR.L.PROF_CAP, profession.maximum or 0)
    local detail = { title = title, subtitle = AR.L.PROF_CAP_SUBTITLE, blocks = {}, buttons = {} }
    addRoute(detail, trainer and trainer.location, title)
    return { key = prefix .. ":cap", title = title, subtitle = AR.L.PROF_CAP_SUBTITLE, icon = ICONS.cap, detail = detail }
end

-- Distancia del rango de niveles de la zona al nivel del personaje: 0 si está dentro.
local function levelDistance(zone, level)
    local minimum, maximum = tonumber(zone.min), tonumber(zone.max)
    if not (level and minimum and maximum) then return math.huge end
    if level < minimum then return minimum - level end
    if level > maximum then return level - maximum end
    return 0
end

-- Pesca: zonas donde ya no se escapan peces y desde qué habilidad se abren las siguientes.
local function fishingZoneRow(profession, prefix)
    local fishing = AR.Data.fishingZones
    if type(fishing) ~= "table" or next(fishing) == nil then return nil end
    local rank = tonumber(profession.rank) or 0
    local faction = AR.State.char and AR.State.char.faction or nil
    local level = tonumber(AR.State.char and AR.State.char.level)
    local calm, later = {}, {}
    local bestMin, nextSafe
    for mapID, entry in pairs(fishing) do
        local zone = AR.Data.zones and AR.Data.zones[mapID]
        local minimum, safe = tonumber(entry.min), tonumber(entry.safe)
        if type(zone) == "table" and not zone.dungeon and minimum and safe
                and (not zone.faction or zone.faction == faction) then
            local data = { mapID = mapID, min = minimum, safe = safe, distance = levelDistance(zone, level) }
            -- Las zonas de mínimo 1 son las más fáciles aunque aún no lleguen a la habilidad segura.
            if minimum <= rank and (safe <= rank or minimum <= 1) then
                calm[#calm + 1] = data
                if not bestMin or minimum > bestMin then bestMin = minimum end
            else
                later[#later + 1] = data
                if not nextSafe or safe < nextSafe then nextSafe = safe end
            end
        end
    end
    if #calm == 0 then return nil end
    local closest = function(a, b)
        if a.distance ~= b.distance then return a.distance < b.distance end
        return a.mapID < b.mapID
    end
    local function stepsOf(list, limit)
        local steps = {}
        for index, data in ipairs(list) do
            if limit and index > limit then break end
            local zone = AR.Data.zones[data.mapID]
            local minimum, maximum = tonumber(zone.min), tonumber(zone.max)
            steps[#steps + 1] = {
                text = name(zone) or tostring(data.mapID),
                sub = minimum and maximum and string.format(AR.L.PROF_ZONE_LEVEL, minimum, maximum) or nil,
            }
        end
        return steps
    end
    local names, tranquil = {}, {}
    for _, data in ipairs(calm) do
        if data.min == bestMin then tranquil[#tranquil + 1] = data end
    end
    table.sort(tranquil, closest)
    for index, data in ipairs(tranquil) do
        if index > FISH_SUBTITLE then break end
        names[#names + 1] = name(AR.Data.zones[data.mapID]) or tostring(data.mapID)
    end
    local allSafe = true
    for _, data in ipairs(tranquil) do if data.safe > rank then allSafe = false end end
    local blocks = { { label = allSafe and AR.L.PROF_FISH_SAFE or AR.L.PROF_FISH_FEWER, steps = stepsOf(tranquil) } }
    if nextSafe then
        local following = {}
        for _, data in ipairs(later) do
            if data.safe == nextSafe then following[#following + 1] = data end
        end
        table.sort(following, closest)
        blocks[#blocks + 1] = { label = string.format(AR.L.PROF_FISH_FROM, nextSafe),
                                steps = stepsOf(following, FISH_NEXT) }
    end
    blocks[#blocks + 1] = { text = AR.L.PROF_FISH_HARDER }
    local subtitle = table.concat(names, ", ")
    return {
        key = prefix .. ":zones", title = AR.L.PROF_FISH_TITLE, subtitle = subtitle, icon = ICONS.zones,
        detail = { title = AR.L.PROF_FISH_TITLE, subtitle = subtitle, blocks = blocks },
    }
end

local function zoneRow(profession, prefix)
    if profession.skillLine == FISHING then
        local fishing = fishingZoneRow(profession, prefix)
        if fishing then return fishing end
    end
    local zones = AR.Data.professionZones and AR.Data.professionZones[profession.skillLine]
    if type(zones) ~= "table" then return nil end
    local rank = tonumber(profession.rank) or 0
    local side = SIDES[AR.State.char and AR.State.char.faction or ""]
    local names, steps, seen = {}, {}, {}
    for _, zone in ipairs(zones) do
        local from, to = tonumber(zone.from), tonumber(zone.to)
        if from and to and from <= rank and rank < to and (not zone.side or (side and zone.side == side)) then
            local mapID = zone.m
            local entry = AR.Data.zones and AR.Data.zones[mapID]
            local zoneName = name(entry) or tostring(mapID)
            if mapID and not seen[mapID] then
                seen[mapID] = true
                if #names < 3 then names[#names + 1] = zoneName end
                local minimum, maximum = entry and tonumber(entry.min), entry and tonumber(entry.max)
                steps[#steps + 1] = {
                    text = zoneName,
                    sub = minimum and maximum and string.format(AR.L.PROF_ZONE_LEVEL, minimum, maximum) or nil,
                }
            end
        end
    end
    if #names == 0 then return nil end
    local subtitle = table.concat(names, ", ")
    return {
        key = prefix .. ":zones", title = AR.L.PROF_ZONES, subtitle = subtitle, icon = ICONS.zones,
        detail = { title = AR.L.PROF_ZONES, subtitle = subtitle, blocks = { { label = AR.L.PROF_ZONES, steps = steps } } },
    }
end

local function keySub(source)
    if type(source) ~= "table" then return nil end
    if source.kind == "vendor" then
        local npc = source.npc and AR.Data.npcs and AR.Data.npcs[source.npc]
        local npcName = name(npc)
        if not npcName then return nil end
        if source.price then
            return string.format(AR.L.PROF_KEY_VENDOR, npcName, AR.Engine.Providers.Money(source.price))
        end
        return string.format(AR.L.PROF_KEY_VENDOR_ONLY, npcName)
    end
    if source.kind == "quest" then
        return source.questName and string.format(AR.L.PROF_KEY_QUEST, source.questName) or nil
    end
    if source.kind == "drop" then
        local names = source.names or {}
        if #names == 0 then return nil end
        local text = table.concat(names, ", ")
        if (source.count or 0) > #names then
            text = text .. string.format(AR.L.PROF_KEY_MORE, source.count - #names)
        end
        return string.format(AR.L.PROF_KEY_DROP, text)
    end
    if source.kind == "object" then
        return AR.L.PROF_KEY_OBJECT
    end
    return nil
end

local function keyShort(source)
    if type(source) ~= "table" then return nil end
    if source.kind == "vendor" then
        local npc = source.npc and AR.Data.npcs and AR.Data.npcs[source.npc]
        local npcName = name(npc)
        return npcName and string.format(AR.L.PROF_KEY_SHORT_VENDOR, npcName) or nil
    end
    if source.kind == "quest" then return AR.L.PROF_KEY_SHORT_QUEST end
    if source.kind == "drop" then return AR.L.PROF_KEY_SHORT_DROP end
    if source.kind == "object" then return AR.L.PROF_KEY_SHORT_OBJECT end
    return nil
end

local function keyRow(profession, prefix)
    local skillLine = profession.skillLine
    if GATHERING[skillLine] then return nil end
    local recipes = AR.ProfessionRoute.KeyRecipes(skillLine)
    if type(recipes) ~= "table" or #recipes == 0 then return nil end
    local title = AR.L.PROF_KEY_TITLE
    local first = recipes[1]
    local subtitle = (first.name or tostring(first.spellID)) .. (keyShort(first.source) or "")
    local steps, routeLocation, routeTitle = {}, nil, nil
    for _, recipe in ipairs(recipes) do
        steps[#steps + 1] = {
            text = string.format(AR.L.PROF_NEXT_RECIPE, recipe.name or tostring(recipe.spellID), recipe.min or 0),
            sub = keySub(recipe.source),
        }
        if not routeLocation and type(recipe.source) == "table" and recipe.source.kind == "vendor"
                and recipe.source.location then
            routeLocation = recipe.source.location
            routeTitle = recipe.name or title
        end
    end
    local detail = { title = title, subtitle = subtitle, blocks = { { label = AR.L.PROF_KEY_LIST, steps = steps } }, buttons = {} }
    addRoute(detail, routeLocation, routeTitle)
    return { key = prefix .. ":recipes", title = title, subtitle = subtitle, icon = ICONS.recipes, detail = detail }
end

local function buildRows(profession, prefix)
    local rows = {}
    local route = routeRow(profession, prefix)
    if route then rows[#rows + 1] = route end
    local trainer = AR.ProfessionRoute.NewTrainerSpells(profession.skillLine)
    local trainerEntry = trainerRow(trainer, prefix)
    if trainerEntry then rows[#rows + 1] = trainerEntry end
    local keyRecipes = keyRow(profession, prefix)
    if keyRecipes then rows[#rows + 1] = keyRecipes end
    local cap = capRow(profession, trainer, prefix)
    if cap then rows[#rows + 1] = cap end
    local zones = zoneRow(profession, prefix)
    if zones then rows[#rows + 1] = zones end
    if #rows == 0 then
        rows[1] = {
            key = prefix .. ":empty", title = AR.L.PROF_NOTHING, dim = true, icon = ICONS.empty,
            detail = { title = AR.L.PROF_NOTHING },
        }
    end
    return rows
end

function ProfessionsTab:Build(parent)
    self.list = AR.UI.ListDetail.New(parent)
    self:Refresh()
end

function ProfessionsTab:Refresh()
    if inCombat() or not self.list then return end
    local professions = AR.State.professions or {}
    local empty = { title = AR.L.EMPTY_PROFESSIONS_TITLE, body = AR.L.EMPTY_PROFESSIONS_BODY, hint = AR.L.PROF_EMPTY_HINT }
    if #professions == 0 then
        self.list:SetModel({ sections = {}, empty = empty })
        return
    end
    local sections = {}
    for index, profession in ipairs(professions) do
        local prefix = "prof:" .. tostring(profession.skillLine or index)
        local title = string.format(AR.L.PROF_SECTION, profession.name or "?", tonumber(profession.rank) or 0,
            tonumber(profession.maximum) or 0)
        sections[#sections + 1] = { title = title, rows = buildRows(profession, prefix) }
    end
    self.list:SetModel({ sections = sections, empty = empty })
end

AR.UI.Main:RegisterTab("professions", ProfessionsTab)
AR.Engine:OnChange(function()
    if AR.UI.Main:IsShown() and AR.UI.Main.selected == "professions" and not inCombat() then AR.UI.Main:Refresh() end
end)
AR.Events:OnThrottled("BAG_UPDATE_DELAYED", function()
    if AR.UI.Main:IsShown() and AR.UI.Main.selected == "professions" and not inCombat() then AR.UI.Main:Refresh() end
end, 1)
