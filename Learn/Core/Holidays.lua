local ADDON, AR = ...
local NS = AR.Learn

-- Fiestas activas del calendario del cliente y utilidades para saber a qué evento pertenece
-- cada PNJ, misión u objeto de los datos generados.
NS.Holidays = { active = {}, titles = {}, today = {}, revision = 0 }
local Holidays = NS.Holidays

local PERIOD = 300

local function nowTable()
    if type(C_DateAndTime) ~= "table" or type(C_DateAndTime.GetCurrentCalendarTime) ~= "function" then
        return nil
    end
    local ok, a, b, c, d, e = pcall(C_DateAndTime.GetCurrentCalendarTime)
    if not ok then return nil end
    if type(a) == "table" then return a end
    if type(a) == "number" then
        return { year = a, month = b, day = c, hour = d, minute = e }
    end
    return nil
end

-- CalendarTime del cliente llama monthDay al día.
local function dayOf(t)
    return tonumber(t and (t.monthDay or t.day))
end

local function epochFromTable(t)
    local year, month, day = tonumber(t and t.year), tonumber(t and t.month), dayOf(t)
    if not (year and month and day) then return nil end
    local hour = tonumber(t.hour) or 0
    local minute = tonumber(t.minute) or 0
    local second = tonumber(t.second) or 0
    if month <= 2 then
        year = year - 1
        month = month + 12
    end
    local a = math.floor(year / 100)
    local b = 2 - a + math.floor(a / 4)
    local jd = math.floor(365.25 * (year + 4716)) + math.floor(30.6001 * (month + 1))
        + day + b - 1524
    return (jd - 2440588) * 86400 + hour * 3600 + minute * 60 + second
end

local function tableValue(t, isEnd)
    if type(t) ~= "table" then return nil end
    local year, month, day = tonumber(t.year), tonumber(t.month), dayOf(t)
    if not (year and month and day) then return nil end
    local hour = tonumber(t.hour) or (isEnd and 23 or 0)
    local minute = tonumber(t.minute) or (isEnd and 59 or 0)
    return (((year * 13 + month) * 32 + day) * 24 + hour) * 60 + minute
end

local function eventActive(event, now)
    local startTime, endTime = event.startTime, event.endTime
    if startTime == nil and endTime == nil then return true end
    local nowOrdinal = tableValue(now, false)
    local nowEpoch = epochFromTable(now)
    local function outOfRange(bound, isEnd)
        if bound == nil then return false end
        if type(bound) == "table" then
            local value = tableValue(bound, isEnd)
            if not value or not nowOrdinal then return false end
            if isEnd then return nowOrdinal > value end
            return nowOrdinal < value
        end
        if type(bound) == "number" and nowEpoch then
            if isEnd then return nowEpoch > bound end
            return nowEpoch < bound
        end
        return false
    end
    return not outOfRange(startTime, false) and not outOfRange(endTime, true)
end

local function monthInfo()
    if type(C_Calendar) ~= "table" or type(C_Calendar.GetMonthInfo) ~= "function" then
        return nil
    end
    local ok, a, b, c, d = pcall(C_Calendar.GetMonthInfo, 0)
    if not ok then return nil end
    if type(a) == "table" then return a end
    if type(a) == "number" then
        return { month = a, year = b, numDays = c, firstWeekday = d }
    end
    return nil
end

local function sameActive(a, b)
    for id in pairs(a) do
        if not b[id] then return false end
    end
    for id in pairs(b) do
        if not a[id] then return false end
    end
    return true
end

local function notifyChanged()
    if NS.UI and NS.UI.Main and type(NS.UI.Main.Refresh) == "function" then
        pcall(NS.UI.Main.Refresh, NS.UI.Main)
    end
    if NS.UI and NS.UI.Common and type(NS.UI.Common.ScheduleRefresh) == "function" then
        pcall(NS.UI.Common.ScheduleRefresh, 0)
    end
    if NS.EventRewards and type(NS.EventRewards.HolidaysChanged) == "function" then
        pcall(NS.EventRewards.HolidaysChanged, NS.EventRewards)
    end
end

function Holidays:Apply(active, titles, today)
    local changed = not sameActive(self.active, active)
    self.active = active
    self.titles = titles
    self.today = today
    self.lastRefresh = type(GetTime) == "function" and GetTime() or time()
    if changed then
        self.revision = (self.revision or 0) + 1
        notifyChanged()
    end
    return changed
end

function Holidays:Refresh()
    self.opened = self.opened or false
    self.calendarRef = type(C_Calendar) == "table" and C_Calendar or nil
    if type(C_Calendar) ~= "table" or type(C_DateAndTime) ~= "table" then
        self.lastRefresh = type(GetTime) == "function" and GetTime() or time()
        return self:Apply({}, {}, {})
    end

    if not self.opened and type(C_Calendar.OpenCalendar) == "function" then
        local ok = pcall(C_Calendar.OpenCalendar)
        if ok then self.opened = true end
    end

    local now = nowTable()
    if not now then return self:Apply({}, {}, {}) end

    local active, titles, today = {}, {}, {}
    local function readCalendar()
        local info = monthInfo()
        if not info then return false end
        local calMonth, calYear = tonumber(info.month), tonumber(info.year)
        if not calMonth or not calYear then return false end
        local nowMonth, nowYear = tonumber(now.month), tonumber(now.year)
        local day = dayOf(now)
        if not nowMonth or not nowYear or not day then return false end
        -- El calendario puede estar abierto en otro mes: se pide el día en su desplazamiento.
        local offset = (nowYear - calYear) * 12 + (nowMonth - calMonth)
        if type(C_Calendar.GetNumDayEvents) ~= "function"
            or type(C_Calendar.GetDayEvent) ~= "function" then
            return false
        end
        local okCount, count = pcall(C_Calendar.GetNumDayEvents, offset, day)
        if not okCount or type(count) ~= "number" then return false end
        for index = 1, count do
            local okEvent, event = pcall(C_Calendar.GetDayEvent, offset, day, index)
            if okEvent and type(event) == "table" then
                local eventID = tonumber(event.eventID)
                local holidayID = eventID == 264 and 263 or eventID
                local calendarType = event.calendarType
                local isActive = calendarType == "HOLIDAY" and eventID ~= nil
                    and eventActive(event, now) or false
                today[#today + 1] = {
                    eventID = eventID or event.eventID,
                    title = event.title,
                    calendarType = calendarType,
                    active = isActive,
                }
                if calendarType == "HOLIDAY" and holidayID then
                    if type(event.title) == "string" and event.title ~= "" then
                        titles[holidayID] = event.title
                        titles[eventID] = event.title
                    end
                    if isActive then active[holidayID] = true end
                end
            end
        end
        return true
    end

    local ok, read = pcall(readCalendar)
    if not ok or read ~= true then
        return self:Apply({}, {}, {})
    end
    return self:Apply(active, titles, today)
end

function Holidays:EnsureFresh()
    local calendar = type(C_Calendar) == "table" and C_Calendar or nil
    if self.lastRefresh == nil or self.calendarRef ~= calendar then
        self:Refresh()
    end
end

function Holidays:IsActive(id)
    self:EnsureFresh()
    id = tonumber(id)
    if id == 264 then id = 263 end
    return id ~= nil and self.active[id] == true
end

function Holidays:ActiveList()
    self:EnsureFresh()
    local list = {}
    for id in pairs(self.active) do list[#list + 1] = id end
    table.sort(list)
    return list
end

local function localizedDataName(id)
    local events = type(NS.Data) == "table" and NS.Data.events or nil
    local row = type(events) == "table" and events[id] or nil
    if type(row) ~= "table" then return nil end
    local spanish = NS.L and NS.L._active == NS.L._esES
    local name = spanish and row[1] or row[2]
    name = name or row[1] or row[2]
    if type(name) == "string" and name ~= "" then return name end
    return nil
end

function Holidays:Name(id)
    id = tonumber(id)
    if not id then return "" end
    if id == 264 then id = 263 end
    self:EnsureFresh()
    local title = self.titles and self.titles[id]
    if type(title) == "string" and title ~= "" then return title end
    local key = "HOLIDAY_" .. tostring(id)
    local active = NS.L and rawget(NS.L, "_active")
    if type(active) == "table" then
        local value = rawget(active, key)
        if type(value) == "string" and value ~= "" then return value end
    end
    local name = localizedDataName(id)
    if name then return name end
    if NS.L and NS.L.HOLIDAY_FALLBACK then
        return string.format(NS.L.HOLIDAY_FALLBACK, id)
    end
    return tostring(id)
end

function Holidays:Revision()
    return self.revision or 0
end

local function dataValue(name, id)
    id = tonumber(id)
    if not id then return nil end
    local data = type(NS.Data) == "table" and NS.Data or nil
    local map = data and data[name] or nil
    if type(map) ~= "table" then return nil end
    local holiday = tonumber(map[id])
    if holiday and holiday ~= 0 then return holiday end
    return nil
end

function Holidays.ForNpc(id) return dataValue("eventNpcs", id) end
function Holidays.ForQuest(id) return dataValue("eventQuests", id) end
function Holidays.ForItem(id) return dataValue("eventItems", id) end

function Holidays:TodayEvents()
    local copy = {}
    for index, event in ipairs(self.today or {}) do
        copy[index] = {
            eventID = event.eventID,
            title = event.title,
            calendarType = event.calendarType,
            active = event.active,
        }
    end
    return copy
end

function Holidays:Diagnostics()
    local list = self:TodayEvents()
    list.events = self:TodayEvents()
    list.active = self:ActiveList()
    return list
end

if NS.Diag and type(NS.Diag.Extend) == "function" then
    NS.Diag:Extend("holidays", function() return NS.Holidays:Diagnostics() end)
    NS.Diag:Extend("calendar", function() return NS.Holidays:TodayEvents() end)
end

local function startTicker()
    if Holidays.ticker or Holidays.driver then return end
    if type(C_Timer) == "table" and type(C_Timer.NewTicker) == "function" then
        local ok, ticker = pcall(C_Timer.NewTicker, PERIOD, function()
            if NS.Holidays then NS.Holidays:Refresh() end
        end)
        if ok and ticker then Holidays.ticker = ticker; return end
    end
    if type(CreateFrame) == "function" and not NS.InCombat() then
        local ok, frame = pcall(CreateFrame, "Frame", nil, UIParent)
        if ok and type(frame) == "table" then
            local elapsed = 0
            frame:SetScript("OnUpdate", function(_, delta)
                elapsed = elapsed + (tonumber(delta) or 0)
                if elapsed >= PERIOD then
                    elapsed = 0
                    Holidays:Refresh()
                end
            end)
            Holidays.driver = frame
        end
    end
end

NS.Events:On("ADDON_LOADED", function(_, loadedName)
    if loadedName == ADDON then
        startTicker()
        Holidays:Refresh()
    end
end)
NS.Events:On("PLAYER_LOGIN", function()
    startTicker()
    Holidays:Refresh()
end)
NS.Events:On("CALENDAR_UPDATE_EVENT_LIST", function()
    Holidays:Refresh()
end)
