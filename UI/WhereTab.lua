local ADDON, AR = ...

local WhereTab = {}
AR.UI.Where = WhereTab

local DEFAULT_ICON = "Interface\\Icons\\INV_Misc_QuestionMark"
local KIND_ICONS = {
    kill = "Interface\\Icons\\INV_Sword_04",
    buy = "Interface\\Icons\\INV_Misc_Coin_01",
    gather = "Interface\\Icons\\INV_Misc_Bag_10",
    craft = "Interface\\Icons\\Trade_BlackSmithing",
}
local REFRESH_SECONDS = 0.5
local LIMIT = 8
local DEFAULT_GOAL = 20
local GROUPS = {
    { kind = "kill", title = "WHERE_SECTION_KILL" },
    { kind = "buy", title = "WHERE_SECTION_BUY" },
    { kind = "gather", title = "WHERE_SECTION_GATHER" },
    { kind = "craft", title = "WHERE_SECTION_CRAFT" },
}

local function inCombat()
    if AR.State and AR.State.inCombat then return true end
    if AR.Compat:has("InCombatLockdown") then
        local ok, value = AR.Compat:call(InCombatLockdown)
        return ok and value == true
    end
    return false
end

-- Lo que llevas en las bolsas (y el banco); si el cliente no responde, 0.
local function itemCount(item)
    local fn
    if type(C_Item) == "table" and type(C_Item.GetItemCount) == "function" then
        fn = C_Item.GetItemCount
    elseif type(GetItemCount) == "function" then
        fn = GetItemCount
    end
    if not fn then return 0 end
    local ok, value = pcall(fn, item, true)
    if not ok then ok, value = pcall(fn, item) end
    return ok and tonumber(value) or 0
end

-- El cliente puede no tener todavía el icono del objeto; se usa uno genérico.
local function itemIcon(itemID)
    local fn = type(C_Item) == "table" and C_Item.GetItemIconByID or nil
    if type(fn) ~= "function" then fn = _G.GetItemIcon end
    if type(fn) == "function" then
        local ok, value = pcall(fn, itemID)
        -- El cliente da el fileID (número); SetTexture acepta las dos formas.
        if ok and ((type(value) == "string" and value ~= "") or (type(value) == "number" and value > 0)) then return value end
    end
    return DEFAULT_ICON
end

local function zoneName(mapID)
    local zones = AR.Data and AR.Data.zones
    if not mapID or type(zones) ~= "table" then return nil end
    return AR.Data:Name(zones[mapID])
end

local function professionName(skillLine)
    for _, profession in ipairs(AR.State.professions or {}) do
        if tonumber(profession.skillLine) == tonumber(skillLine) then return profession.name end
    end
    return AR.L["CLASS_CAMP_SKILL_" .. tostring(skillLine)]
end

local function craftText(recipe)
    if recipe.canCraft then return AR.L.WHERE_CRAFT_OK end
    local name = professionName(recipe.skill) or string.format(AR.L.WHERE_CRAFT_PROFESSION, tonumber(recipe.skill) or 0)
    return string.format(AR.L.WHERE_CRAFT_NEED, name, tonumber(recipe.min) or 0)
end

local function sourceSubtitle(source)
    local parts = {}
    if source.zones then
        local count = #source.zones
        parts[#parts + 1] = string.format(count == 1 and AR.L.WHERE_NODE_ZONE_ONE or AR.L.WHERE_NODE_ZONES, count)
    else
        local zone = zoneName(source.map)
        if zone then parts[#parts + 1] = zone end
    end
    if source.pct then
        local format = source.observed and AR.L.WHERE_PCT or AR.L.WHERE_PCT_UNSEEN
        parts[#parts + 1] = string.format(format, tostring(source.pct))
    end
    if source.price then parts[#parts + 1] = AR.Engine.Providers.Money(source.price) end
    if source.recipe then parts[#parts + 1] = craftText(source.recipe) end
    return table.concat(parts, " · ")
end

-- Solo los puntos del mapa de la fuente: marcar los de otra zona llevaría al sitio equivocado.
local function mapPoints(source)
    local result = {}
    for _, point in ipairs(source.points or {}) do
        if point.mapID == source.map and point.x ~= nil and point.y ~= nil then
            result[#result + 1] = { x = point.x, y = point.y }
        end
    end
    local single = source.point
    if #result == 0 and single and single.mapID == source.map then
        result[1] = { x = single.x, y = single.y }
    end
    return result
end

local function sourceButtons(source, title)
    local points = mapPoints(source)
    if not source.map or #points == 0 then return nil end
    local destination = { mapID = source.map, points = points, title = title }
    local buttons = {
        { text = AR.L.WHERE_MARK, primary = true, onClick = function()
            if not inCombat() then AR.Waypoint:Mark(destination, { openMap = true }) end
        end },
    }
    if #points > 1 and AR.Waypoint:Provider() == "tomtom" then
        buttons[#buttons + 1] = { text = AR.L.WHERE_ROUTE, onClick = function()
            if not inCombat() then AR.Waypoint:MarkMany(destination, 5) end
        end }
    end
    return buttons
end

local function sourceRow(source)
    local title = source.name or tostring(source.id)
    local subtitle = sourceSubtitle(source)
    local blocks = {}
    if subtitle ~= "" then blocks[#blocks + 1] = { label = AR.L.WHERE_SOURCE_BLOCK, text = subtitle } end
    if source.zones then
        local steps = {}
        for _, mapID in ipairs(source.zones) do
            steps[#steps + 1] = { text = zoneName(mapID) or tostring(mapID) }
        end
        if #steps > 0 then blocks[#blocks + 1] = { label = AR.L.WHERE_ZONES_BLOCK, steps = steps } end
    end
    return {
        key = source.kind .. ":" .. tostring(source.id), title = title, subtitle = subtitle,
        icon = KIND_ICONS[source.kind] or DEFAULT_ICON, badge = source.here and AR.L.WHERE_BADGE_HERE or nil,
        detail = { title = title, subtitle = subtitle, blocks = blocks, buttons = sourceButtons(source, title) },
    }
end

local function goalFor(goals, itemID)
    for _, goal in ipairs(goals) do
        if goal.item == itemID then return goal end
    end
    return nil
end

local function focusRow(itemID, goal)
    local title = AR.Goals:Name(itemID)
    local have = itemCount(itemID)
    local count = goal and goal.count or DEFAULT_GOAL
    local parts = { string.format(AR.L.WHERE_HAVE, have) }
    if goal then parts[#parts + 1] = string.format(AR.L.WHERE_GOAL_PROGRESS, goal.have, goal.count) end
    local subtitle = table.concat(parts, " · ")
    local buttons = {}
    if goal then
        buttons[#buttons + 1] = { text = AR.L.WHERE_REMOVE_GOAL, primary = true, onClick = function()
            if inCombat() then return end
            AR.Goals:Remove(itemID)
            WhereTab:Refresh()
        end }
    else
        buttons[#buttons + 1] = { text = AR.L.WHERE_ADD_GOAL, primary = true, onClick = function()
            if inCombat() then return end
            AR.Goals:Add(itemID, count)
            WhereTab:Refresh()
        end }
    end
    buttons[#buttons + 1] = { text = AR.L.WHERE_UNFOCUS, onClick = function()
        if inCombat() then return end
        WhereTab.focus = nil
        WhereTab:Refresh()
    end }
    return {
        key = "item:" .. tostring(itemID), title = title, subtitle = subtitle, icon = itemIcon(itemID),
        detail = {
            title = title, subtitle = subtitle,
            blocks = { { label = AR.L.WHERE_PROGRESS_BLOCK, text = subtitle } }, buttons = buttons,
        },
    }
end

local function goalRow(goal)
    local subtitle = string.format(AR.L.WHERE_PROGRESS, goal.have, goal.count)
    return {
        key = "goal:" .. tostring(goal.item), title = goal.name, subtitle = subtitle,
        icon = itemIcon(goal.item), dim = goal.done or nil,
        detail = {
            title = goal.name, subtitle = subtitle,
            blocks = { { label = AR.L.WHERE_PROGRESS_BLOCK, text = subtitle } },
            buttons = {
                { text = AR.L.WHERE_SHOW, primary = true, onClick = function()
                    if not inCombat() then WhereTab:Show(goal.item) end
                end },
                { text = AR.L.WHERE_REMOVE, onClick = function()
                    if inCombat() then return end
                    AR.Goals:Remove(goal.item)
                    WhereTab:Refresh()
                end },
            },
        },
    }
end

-- Objetos que faltan para las misiones del registro: el id sale de los datos de objetivos.
local function missingItems()
    local result = {}
    for _, objective in ipairs(AR.State.quests and AR.State.quests.objectives or {}) do
        local need, have = tonumber(objective.need), tonumber(objective.have) or 0
        if objective.type == "item" and need and have < need then
            local known = AR.Data.objectives and AR.Data.objectives[objective.questID] or {}
            local item = known.i and known.i[objective.index] or nil
            local itemID = item and tonumber(item.id) or nil
            result[#result + 1] = {
                objective = objective, itemID = itemID, have = have, need = need,
                name = objective.itemName or (itemID and AR.Goals:Name(itemID)) or objective.text
                    or string.format(AR.L.WHERE_ITEM_FALLBACK, objective.questID, objective.index),
            }
        end
    end
    return result
end

local function missingRow(missing)
    local objective = missing.objective
    local title = string.format(AR.L.WHERE_MISSING_ROW, missing.name, missing.have, missing.need)
    local subtitle = string.format(AR.L.WHERE_QUEST_FOR, objective.questTitle or tostring(objective.questID))
    local buttons = {}
    if missing.itemID then
        buttons[1] = { text = AR.L.WHERE_SHOW, primary = true, onClick = function()
            if not inCombat() then WhereTab:Show(missing.itemID) end
        end }
    end
    return {
        key = "missing:" .. tostring(objective.questID) .. ":" .. tostring(objective.index),
        title = title, subtitle = subtitle,
        icon = missing.itemID and itemIcon(missing.itemID) or DEFAULT_ICON,
        detail = {
            title = title, subtitle = subtitle,
            blocks = {
                { label = AR.L.WHERE_PROGRESS_BLOCK, text = string.format(AR.L.WHERE_PROGRESS, missing.have, missing.need) },
                { label = AR.L.WHERE_QUEST_BLOCK, text = subtitle },
            },
            buttons = buttons,
        },
    }
end

function WhereTab:Build(parent)
    self.list = AR.UI.ListDetail.New(parent)
    self:Refresh()
end

function WhereTab:Refresh()
    if inCombat() or not self.list then return end
    local sections = {}
    local goals = AR.Goals:List()
    local missing = missingItems()
    local focus = tonumber(self.focus)
    if focus then
        local itemSection = {
            title = string.format(AR.L.WHERE_SECTION_ITEM, AR.Goals:Name(focus)),
            rows = { focusRow(focus, goalFor(goals, focus)) },
        }
        local sources = AR.Engine.Sources.ForItem(AR.Data, AR.State, focus, { limit = LIMIT })
        if sources.none then
            itemSection.rows[#itemSection.rows + 1] = {
                key = "item:none", title = AR.L.WHERE_NONE_ROW, icon = DEFAULT_ICON,
                detail = { title = AR.L.WHERE_NONE_ROW, blocks = {} },
            }
        end
        sections[#sections + 1] = itemSection
        local groups = {}
        for _, group in ipairs(GROUPS) do
            local rows = {}
            for _, source in ipairs(sources.groups[group.kind] or {}) do rows[#rows + 1] = sourceRow(source) end
            if #rows > 0 then groups[#groups + 1] = { title = AR.L[group.title], rows = rows } end
        end
        for _, section in ipairs(groups) do sections[#sections + 1] = section end
    end
    if #goals > 0 then
        local rows = {}
        for _, goal in ipairs(goals) do rows[#rows + 1] = goalRow(goal) end
        sections[#sections + 1] = { title = AR.L.WHERE_GOALS, rows = rows }
    end
    if #missing > 0 then
        local rows = {}
        for _, item in ipairs(missing) do rows[#rows + 1] = missingRow(item) end
        sections[#sections + 1] = { title = AR.L.WHERE_MISSING, rows = rows }
    end
    self.list:SetModel({
        sections = sections,
        empty = { title = AR.L.EMPTY_WHERE_TITLE, body = AR.L.EMPTY_WHERE_BODY, hint = AR.L.WHERE_EMPTY_HINT },
    })
end

function WhereTab:Show(itemID)
    itemID = tonumber(itemID)
    if not itemID then return false end
    self.focus = itemID
    -- Que el detalle muestre el objeto nuevo y no la fila que estuviera elegida.
    if self.list then self.list.selectedKey = "item:" .. tostring(itemID) end
    if inCombat() then return true end
    AR.UI.Main:Open()
    AR.UI.Main:SetTab("where")
    return true
end

AR.UI.Main:RegisterTab("where", WhereTab)
AR.Engine:OnChange(function()
    if AR.UI.Main:IsShown() and AR.UI.Main.selected == "where" and not inCombat() then AR.UI.Main:Refresh() end
end)

-- El cliente carga los datos del objeto después; hay que rehacer la pestaña, como mucho cada 0.5 s.
local refreshPending = false

local function refreshWhere()
    refreshPending = false
    if inCombat() then return end
    if not (AR.UI.Main:IsShown() and AR.UI.Main.selected == "where") then return end
    WhereTab:Refresh()
end

AR.Events:On("GET_ITEM_INFO_RECEIVED", function()
    if refreshPending or inCombat() then return end
    if not (AR.UI.Main:IsShown() and AR.UI.Main.selected == "where") then return end
    refreshPending = true
    if AR.Compat:has("C_Timer.After") then
        C_Timer.After(REFRESH_SECONDS, refreshWhere)
    else
        refreshWhere()
    end
end)
