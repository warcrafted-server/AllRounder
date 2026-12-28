local ADDON, AR = ...
local NS = AR.Learn

-- Monturas y mascotas que el personaje actual aún no tiene y puede conseguir durante los eventos activos.
NS.EventRewards = { announced = {} }
local EventRewards = NS.EventRewards

local NOTICE_DELAY = 3
local CHANGE_DELAY = 1

local function levelOf(char)
    return tonumber(char and char.level) or 0
end

local function sourceHoliday(source)
    local id = tonumber(type(source) == "table" and source.holiday)
    if not id then return nil end
    if id == 264 then id = 263 end
    return id
end

local function sourceReachable(source, level)
    local holiday = sourceHoliday(source)
    if not holiday or not NS.Holidays:IsActive(holiday) then return nil end
    local data = type(NS.Data) == "table" and NS.Data or {}
    if source.tipo == "drop" then
        local levels = data.eventNpcLevels
        local npc = tonumber(source.npc)
        local npcLevel = type(levels) == "table" and npc and tonumber(levels[npc]) or nil
        if npcLevel and npcLevel > 0 and npcLevel > level + 5 then return nil end
    elseif source.tipo == "quest" then
        local questID = tonumber(source.quest)
        local quests = data.quests
        local quest = type(quests) == "table" and questID and quests[questID] or nil
        local questLevel = type(quest) == "table" and tonumber(quest[3]) or nil
        if questLevel and questLevel > 0 and questLevel > level + 5 then return nil end
    end
    return holiday
end

local function eventHolidays(sources, level)
    local seen, list = {}, {}
    for _, source in ipairs(sources or {}) do
        local holiday = sourceReachable(source, level)
        if holiday and not seen[holiday] then
            seen[holiday] = true
            list[#list + 1] = holiday
        end
    end
    table.sort(list)
    return list
end

-- Lista agrupada por evento activo: { id, name, collect, count }.
function EventRewards.List()
    local char = NS.Known and NS.Known:Current()
    if type(char) ~= "table" or #NS.Holidays:ActiveList() == 0 then return {} end
    local level = levelOf(char)
    local fac = char.fac
    local groups, byHoliday = {}, {}
    local function groupFor(holiday)
        local group = byHoliday[holiday]
        if not group then
            group = { id = holiday, name = NS.Holidays:Name(holiday), collect = {}, count = 0 }
            byHoliday[holiday] = group
            groups[#groups + 1] = group
        end
        return group
    end

    for _, entry in ipairs(NS.DB.Collect({ fac = fac })) do
        if (tonumber(entry.nivel) or 0) <= level and NS.DB.CollectStatus(entry) ~= "known" then
            local sources = NS.DB.CollectSources(entry, fac)
            for _, holiday in ipairs(eventHolidays(sources, level)) do
                local group = groupFor(holiday)
                group.collect[#group.collect + 1] = entry
                group.count = group.count + 1
            end
        end
    end

    table.sort(groups, function(a, b) return a.id < b.id end)
    return groups
end

local scheduleToken = 0
local function scheduleCheck(delay)
    scheduleToken = scheduleToken + 1
    local mine = scheduleToken
    local function run()
        if mine ~= scheduleToken then return end
        EventRewards:Check()
    end
    if type(C_Timer) == "table" and type(C_Timer.After) == "function" then
        C_Timer.After(delay, run)
    else
        run()
    end
end

function EventRewards:Check()
    if NS.InCombat() then
        self.pending = true
        return
    end
    self.pending = false
    if not NS.Settings:Get("general.eventNotice") then return end
    for _, group in ipairs(self.List()) do
        if group.count > 0 and not self.announced[group.id] then
            self.announced[group.id] = true
            NS.Say(string.format(NS.L.EVENT_NOTICE_TEXT, group.name, group.count))
        end
    end
end

function EventRewards:HolidaysChanged()
    scheduleCheck(CHANGE_DELAY)
end

NS.Events:On("PLAYER_LOGIN", function()
    scheduleCheck(NOTICE_DELAY)
end)

NS.Events:On("PLAYER_REGEN_ENABLED", function()
    if EventRewards.pending then
        EventRewards.pending = false
        EventRewards:Check()
    end
end)
