local ADDON, AR = ...

local NowTab = {}
local DEFAULT_ICON = "Interface\\Icons\\INV_Misc_Map_01"

local function inCombat()
    if AR.State and AR.State.inCombat then return true end
    if AR.Compat:has("InCombatLockdown") then
        local ok, value = AR.Compat:call(InCombatLockdown)
        return ok and value == true
    end
    return false
end

local function reasons(op)
    local ok, values = pcall(AR.Engine.FormatReasons, AR.Engine, op)
    if ok and type(values) == "table" then return values end
    return {}
end

-- Solo las recomendaciones que llevan el objeto consultable (objetivos de misión con objeto).
local function whereButton(op)
    local itemID = tonumber(op.itemID)
    if not itemID then return nil end
    return { text = AR.L.WHERE_BUTTON, onClick = function()
        if not inCombat() then AR.UI.Where:Show(itemID) end
    end }
end

local function rowFor(op, blocked)
    local title = AR.Engine:FormatTitle(op)
    local why = reasons(op)
    local row = {
        key = op.id,
        title = title,
        subtitle = why[1] or "",
        dim = blocked,
        icon = op.icon or DEFAULT_ICON,
        detail = { title = title, blocks = { { label = AR.L.NOW_WHY, text = table.concat(why, "\n") } } },
    }
    if blocked then
        local minimum = type(op.level) == "table" and tonumber(op.level.min)
        if minimum then row.meta = string.format(AR.L.NOW_LEVEL, minimum) end
    end
    local destination = op.location
    if not blocked and type(destination) == "table" and destination.mapID ~= nil
        and (destination.points or (destination.x ~= nil and destination.y ~= nil)) then
        local dest = { mapID = destination.mapID, x = destination.x, y = destination.y,
            points = destination.points, title = title }
        row.detail.buttons = {
            { text = AR.L.NOW_ROUTE, primary = true, onClick = function()
                if not inCombat() then AR.Waypoint:Mark(dest, { openMap = true }) end
            end },
            { text = AR.L.NOW_DISMISS, onClick = function()
                if not inCombat() then AR.Engine:Dismiss(op.id) end
            end },
        }
        if AR.Waypoint:Provider() == "tomtom" then row.detail.hint = AR.L.NOW_TOMTOM_HINT end
        local ok, advice = pcall(AR.Travel.Advice, AR.Travel, dest)
        if ok and type(advice) == "table" then
            local textOk, text = pcall(AR.Travel.Text, AR.Travel, advice)
            if textOk and type(text) == "string" and text ~= "" then
                row.detail.blocks[#row.detail.blocks + 1] = { label = AR.L.NOW_TRAVEL, text = text }
            end
        end
    else
        row.detail.buttons = { { text = AR.L.NOW_DISMISS, onClick = function()
            if not inCombat() then AR.Engine:Dismiss(op.id) end
        end } }
    end
    local where = whereButton(op)
    if where then row.detail.buttons[#row.detail.buttons + 1] = where end
    return row
end

function NowTab:Build(parent)
    self.list = AR.UI.ListDetail.New(parent)
    self:Refresh()
end

function NowTab:Refresh()
    if inCombat() or not self.list then return end
    local result = AR.Engine:Results()
    local top, rest, blocked = result.top or {}, result.rest or {}, result.blocked or {}
    local any = #top + #rest + #blocked > 0
    local sections = {
        { title = AR.L.NOW_SECTION_NOW, count = #top, rows = {} },
        { title = AR.L.NOW_SECTION_ALSO, rows = {} },
        { title = AR.L.NOW_SECTION_LATER, rows = {} },
    }
    for _, op in ipairs(top) do sections[1].rows[#sections[1].rows + 1] = rowFor(op, false) end
    for index = 1, math.min(10, #rest) do sections[2].rows[#sections[2].rows + 1] = rowFor(rest[index], false) end
    table.sort(blocked, function(a, b)
        local al, bl = tonumber(a.level and a.level.min) or 0, tonumber(b.level and b.level.min) or 0
        if al ~= bl then return al < bl end
        if (a.score or 0) ~= (b.score or 0) then return (a.score or 0) > (b.score or 0) end
        return a.id < b.id
    end)
    for index = 1, math.min(12, #blocked) do sections[3].rows[#sections[3].rows + 1] = rowFor(blocked[index], true) end
    self.list:SetModel({
        sections = any and sections or {},
        empty = { title = AR.L.EMPTY_NOW_TITLE, body = AR.L.NOW_EMPTY_BODY, hint = AR.L.NOW_EMPTY_HINT },
    })
end

AR.UI.Main:RegisterTab("now", NowTab)
AR.Engine:OnChange(function()
    if AR.UI.Main:IsShown() and AR.UI.Main.selected == "now" and not inCombat() then
        AR.UI.Main:Refresh()
    end
end)
