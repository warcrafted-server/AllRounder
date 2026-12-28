local mock = dofile("tests/learn/wowmock.lua")
local NS = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local L = NS.L
local Holidays = NS.Holidays

local now = { year = 2026, month = 12, monthDay = 14, hour = 12, minute = 0 }
C_DateAndTime = { GetCurrentCalendarTime = function() return now end }

local openCount, requestedOffset, setMonthCalled = 0, nil, false
local monthInfo = { month = 12, year = 2026, numDays = 31, firstWeekday = 1 }
local dayEvents = {}
C_Calendar = {
    OpenCalendar = function() openCount = openCount + 1 end,
    SetMonth = function() setMonthCalled = true; error("no se debe llamar a SetMonth") end,
    GetMonthInfo = function(offset)
        assert(offset == 0)
        return monthInfo
    end,
    GetNumDayEvents = function(offset, day)
        requestedOffset = offset
        if day ~= now.monthDay then return 0 end
        return #dayEvents
    end,
    GetDayEvent = function(offset, day, index)
        if offset ~= requestedOffset or day ~= now.monthDay then return nil end
        return dayEvents[index]
    end,
}

function SetCVar() error("no se cambia la configuración del cliente") end

local function fecha(day, hour, minute)
    return { year = 2026, month = 12, monthDay = day, hour = hour or 0, minute = minute or 0 }
end

local function evento(id, title, kind, startT, endT)
    return {
        eventID = id, title = title, calendarType = kind or "HOLIDAY",
        startTime = startT, endTime = endT,
    }
end

dayEvents = {
    evento(141, "Feast of Winter Veil", "HOLIDAY", fecha(14, 0), fecha(14, 23, 59)),
    evento(263, "Darkmoon Faire", "HOLIDAY", fecha(15, 0), fecha(21, 23, 59)),
    evento(324, "Hallow's End", "HOLIDAY", fecha(13, 0), fecha(14, 10, 0)),
    evento(999, "Algo del cliente", "EVENT", fecha(14, 0), fecha(14, 23, 59)),
}
mock.event("CALENDAR_UPDATE_EVENT_LIST")
assert(openCount == 1, "OpenCalendar una sola vez")
assert(not setMonthCalled)
assert(requestedOffset == 0)
mock.event("CALENDAR_UPDATE_EVENT_LIST")
assert(openCount == 1, "no se reabre en cada refresco")

assert(Holidays:IsActive(141) == true)
assert(Holidays:IsActive(263) == false, "aún no empieza")
assert(Holidays:IsActive(324) == false, "ya terminó hoy")
assert(Holidays:IsActive(264) == false)
local activos = Holidays:ActiveList()
assert(#activos == 1 and activos[1] == 141)
assert(Holidays:Name(141) == "Feast of Winter Veil")
assert(Holidays:Name(263) == "Darkmoon Faire")

-- Diagnóstico: lista de eventos de hoy tal como los da el calendario.
local diag = NS.Diag:Run()
local extra = diag.extra.holidays
assert(extra and #extra == 4 and extra.active[1] == 141)
local porId = {}
for _, entry in ipairs(extra) do porId[entry.eventID] = entry end
assert(porId[141].title == "Feast of Winter Veil" and porId[141].calendarType == "HOLIDAY"
    and porId[141].active == true)
assert(porId[263].active == false and porId[324].active == false and porId[999].active == false)
assert(diag.extra.calendar and #diag.extra.calendar == 4)

-- Desplazamiento de mes si GetMonthInfo(0) devuelve otro mes que el actual.
monthInfo = { month = 11, year = 2026, numDays = 30, firstWeekday = 1 }
local offsetEsperado
local originalNum = C_Calendar.GetNumDayEvents
C_Calendar.GetNumDayEvents = function(offset, day)
    offsetEsperado = offset
    if offset ~= 1 then return 0 end
    return originalNum(offset, day)
end
mock.event("CALENDAR_UPDATE_EVENT_LIST")
assert(offsetEsperado == 1 and Holidays:IsActive(141))
C_Calendar.GetNumDayEvents = originalNum
monthInfo = { month = 12, year = 2026, numDays = 31, firstWeekday = 1 }

-- Datos mínimos para filtro de mapa y fichas.
C_Map.GetBestMapForUnit = function() return 1429 end
C_Map.GetMapInfo = function(id) if id == 1429 then return { name = "Bosque de Elwynn" } end end
C_Spell.GetSpellName = function(id)
    if id == 301 then return "Receta normal" end
    if id == 302 then return "Receta de evento" end
    if id == 701 then return "Montura de evento" end
    if id == 801 then return "Grimorio de evento" end
    if id == 901 then return "Hechizo de prueba" end
    return nil
end
C_Spell.GetSpellTexture = function() return nil end
C_Item.GetItemNameByID = function(id) if id == 6001 then return "Elixir" end return nil end
C_Item.GetItemCount = function() return 0 end

NS.Data.meta = { profesiones = { [171] = { "Alquimia", "Alchemy" } } }
NS.Data.recipes = {
    [301] = { 171, 0, 0, 0, 0, 0, 0, 6001 },
    [302] = { 171, 0, 0, 0, 0, 0, 0, 6002 },
}
NS.Data.reagents = {}
NS.Data.trainerSpells = {}
NS.Data.itemSources = {
    [6001] = { v = { 101, 5, 102, 7 } },
    [6002] = { v = { 102, 7 } },
    [7001] = { v = { 101, 5, 102, 7 } },
}
NS.Data.npcs = {
    [101] = { "Vendedor normal", "Normal Vendor", "A", 1429, 40.0, 50.0 },
    [102] = { "Wulmort Calderilla", "Wulmort Jinglepocket", nil, 1429, 33.7, 67.2 },
}
NS.Data.quests, NS.Data.objects = {}, {}
NS.Data.collect = { [701] = { 1, 7001, 40, 75 } }
NS.Data.otherSpells = { ["warlockPet"] = { [801] = { 20, 250, 0, item = 7001 } } }
NS.Data.classSpells = { [1] = { 901, 10, 100 } }
NS.Data.classTrainers = { [1] = { 101, 102 } }
NS.Data.eventNpcs = { [102] = 141 }
NS.Data.eventQuests = {}
NS.Data.eventItems = {}
NS.Data.events = { [141] = { "El festín del Festival de Invierno", "Feast of Winter Veil" } }
NS.db.chars = {}

-- La fuente de evento va al final y dice si la fiesta está activa.
local function eventLine()
    for _, block in ipairs(NS.UI.CollectDetail(NS.DB.Collect()[1]).blocks) do
        if block.label == L.SOURCE_VENDORS then return block.lines[#block.lines] end
    end
end
local line = eventLine()
assert(line.text:find(string.format(L.EVENT_ACTIVE, Holidays:Name(141)), 1, true))
assert(line.button and line.button.text == L.MARK)
dayEvents = {}
mock.event("CALENDAR_UPDATE_EVENT_LIST")
line = eventLine()
assert(line.text:find(string.format(L.EVENT_ONLY, Holidays:Name(141)), 1, true))

-- Fichas de colección y hechizos: mismas marcas.
dayEvents = {}
mock.event("CALENDAR_UPDATE_EVENT_LIST")
local collectDetail = NS.UI.CollectDetail(NS.DB.Collect()[1])
local collectVendors
for _, block in ipairs(collectDetail.blocks) do
    if block.label == L.SOURCE_VENDORS then collectVendors = block end
end
assert(collectVendors and #collectVendors.lines == 2)
assert(collectVendors.lines[2].text:find(string.format(L.EVENT_ONLY, Holidays:Name(141)), 1, true))

local spellDetail = NS.UI.SpellDetail(NS.DB.OtherSpells("warlockPet")[1])
local spellVendors
for _, block in ipairs(spellDetail.blocks) do
    if block.label == L.SOURCE_VENDORS then spellVendors = block end
end
assert(spellVendors and #spellVendors.lines == 2)
assert(spellVendors.lines[2].text:find(string.format(L.EVENT_ONLY, Holidays:Name(141)), 1, true))

local classDetail = NS.UI.SpellDetail({ id = 901, nivel = 10, coste = 100, class = 1 })
local trainers
for _, block in ipairs(classDetail.blocks) do
    if block.label == L.SOURCE_TRAINERS then trainers = block end
end
assert(trainers and #trainers.lines == 2)
assert(trainers.lines[2].text:find(string.format(L.EVENT_ONLY, Holidays:Name(141)), 1, true))
