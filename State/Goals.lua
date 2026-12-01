local ADDON, AR = ...

-- Objetivos de farmeo por personaje: «quiero N unidades del objeto X», con el progreso de las bolsas.
local Goals = {}
AR.Goals = Goals

AR.Settings:Define({ key = "where.goalAlert", type = "toggle", default = true, section = "where", label = "GOAL_ALERT_SETTING", order = 1 })

local function database()
    AllRounderCharDB = AllRounderCharDB or {}
    if type(AllRounderCharDB.goals) ~= "table" then AllRounderCharDB.goals = {} end
    return AllRounderCharDB.goals
end

local function trim(text)
    return (tostring(text or ""):gsub("^%s+", ""):gsub("%s+$", ""))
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

-- Nombre del objeto: de los datos, del cliente o, si aún no lo tiene, «item:ID».
function Goals:Name(item)
    local entry = type(AR.Data) == "table" and type(AR.Data.itemSources) == "table" and AR.Data.itemSources[item] or nil
    local name = entry and AR.Data:Name(entry) or nil
    if type(name) == "string" and name ~= "" then return name end
    local byID = type(C_Item) == "table" and C_Item.GetItemNameByID or nil
    if type(byID) == "function" then
        local ok, value = pcall(byID, item)
        if ok and type(value) == "string" and value ~= "" then return value end
    end
    if type(GetItemInfo) == "function" then
        local ok, value = pcall(GetItemInfo, item)
        if ok and type(value) == "string" and value ~= "" then return value end
    end
    return "item:" .. tostring(item)
end

-- Quita el enlace de objeto del texto y devuelve su id; los enlaces distinguen mayúsculas y llevan espacios.
local function takeLink(text)
    local link = text:match("|c%x+|Hitem:[^|]*|h%[.-%]|h|r") or text:match("|Hitem:[^|]*|h%[.-%]|h|r")
    if not link then return text, nil end
    local itemID = tonumber(link:match("item:(%d+)"))
    local start, finish = string.find(text, link, 1, true)
    if not start then return text, itemID end
    return text:sub(1, start - 1) .. " " .. text:sub(finish + 1), itemID
end

-- Enlace, item:ID, número o nombre (FindByName) y, al final, la cantidad.
function Goals:Parse(text)
    local rest = trim(text)
    if rest == "" then return nil, nil, "GOAL_PARSE" end
    local itemID
    rest, itemID = takeLink(rest)
    if not itemID then
        local idText, after = rest:match("item:(%d+)(.*)$")
        if idText then
            itemID = tonumber(idText)
            rest = after
        end
    end
    if not itemID then
        local number, after = rest:match("^(%d+)(.*)$")
        if number then
            itemID = tonumber(number)
            rest = after
        end
    end
    if not itemID then
        local ids = AR.Engine.Sources.FindByName(AR.Data, rest)
        if #ids > 0 then
            itemID = ids[1]
            rest = ""
        else
            local name, amount = rest:match("^(.-)%s+(%-?%d+)$")
            if not name then return nil, nil, "GOAL_PARSE" end
            ids = AR.Engine.Sources.FindByName(AR.Data, name)
            if #ids == 0 then return nil, nil, "GOAL_PARSE" end
            itemID = ids[1]
            rest = amount
        end
    end
    local amountText = trim(rest)
    local count = 1
    if amountText ~= "" then
        if not amountText:match("^%d+$") then return nil, nil, "GOAL_AMOUNT" end
        count = tonumber(amountText)
        if not count or count < 1 then return nil, nil, "GOAL_AMOUNT" end
    end
    return itemID, count
end

-- Añade el objetivo o actualiza su cantidad si ya existe.
function Goals:Add(item, count)
    item = tonumber(item)
    if not item then return false end
    count = math.floor(tonumber(count) or 1)
    if count < 1 then count = 1 end
    local goals = database()
    for _, goal in ipairs(goals) do
        if goal.item == item then
            goal.count = count
            return true
        end
    end
    goals[#goals + 1] = { item = item, count = count }
    return true
end

function Goals:Remove(item)
    item = tonumber(item)
    local goals = database()
    for index, goal in ipairs(goals) do
        if goal.item == item then
            table.remove(goals, index)
            return true
        end
    end
    return false
end

function Goals:List()
    local result = {}
    for _, goal in ipairs(database()) do
        local count = tonumber(goal.count) or 1
        local have = itemCount(goal.item)
        result[#result + 1] = {
            item = goal.item,
            count = count,
            have = have,
            done = have >= count,
            name = self:Name(goal.item),
        }
    end
    return result
end

-- Avisa una sola vez por objetivo al completarlo; si vuelve a faltar, podrá avisar otra vez.
local function checkGoals()
    local alert = AR.Settings:Get("where.goalAlert") ~= false
    for _, goal in ipairs(database()) do
        local count = tonumber(goal.count) or 1
        if itemCount(goal.item) >= count then
            if not goal.notified then
                goal.notified = true
                if alert then
                    AR.Say(string.format(AR.L.GOAL_DONE, Goals:Name(goal.item)))
                    pcall(PlaySound, SOUNDKIT and SOUNDKIT.UI_QUEST_COMPLETE or 618)
                end
            end
        else
            goal.notified = nil
        end
    end
end

AR.Events:OnThrottled("BAG_UPDATE_DELAYED", checkGoals, 1)
