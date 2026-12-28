local mock = dofile("tests/learn/wowmock.lua")
local NS = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local L = NS.L
local Holidays = NS.Holidays
local Rewards = NS.EventRewards

local now = { year = 2026, month = 12, monthDay = 14, hour = 12, minute = 0 }
C_DateAndTime = { GetCurrentCalendarTime = function() return now end }

local function fecha(day, hour, minute)
    return { year = 2026, month = 12, monthDay = day, hour = hour or 0, minute = minute or 0 }
end

local dayEvents = {}
C_Calendar = {
    OpenCalendar = function() end,
    GetMonthInfo = function() return { month = 12, year = 2026, numDays = 31, firstWeekday = 1 } end,
    GetNumDayEvents = function(_, day)
        if day ~= now.monthDay then return 0 end
        return #dayEvents
    end,
    GetDayEvent = function(_, day, index)
        if day ~= now.monthDay then return nil end
        return dayEvents[index]
    end,
}

local function activate(events)
    dayEvents = events or {}
    mock.event("CALENDAR_UPDATE_EVENT_LIST")
end

activate({
    { eventID = 141, title = "Feast of Winter Veil", calendarType = "HOLIDAY",
        startTime = fecha(14, 0), endTime = fecha(14, 23, 59) },
})

local names = {
    [201] = "Montura de nivel alto", [202] = "Mascota alcanzable", [203] = "Montura conseguida",
    [204] = "Mascota de botín lejano", [205] = "Mascota de misión lejana",
    [206] = "Mascota de nivel alto", [207] = "Mascota de evento inactivo",
    [208] = "Montura de cofre",
}
C_Spell.GetSpellName = function(id) return names[id] end
C_Spell.GetSpellTexture = function() return nil end
C_Spell.RequestLoadSpellData = function() end
C_Item.GetItemNameByID = function() return nil end
C_Item.GetItemIconByID = function() return nil end
C_Item.RequestLoadItemDataByID = function() end

NS.Data.itemSources = {
    [6001] = { v = { 100, 5 } },
    [6002] = { v = { 100, 5 } },
    [6003] = { v = { 100, 5 } },
    [6004] = { d = { 101, 450 }, dn = 1 },
    [6005] = { q = { 701 } },
    [6006] = { v = { 100, 5 } },
    [6007] = { v = { 103, 5 } },
    [6008] = { o = { 801 } },
}
NS.Data.npcs = {
    [100] = { "Vendedor de evento", "Event Vendor", "A", 1429, 10.0, 20.0 },
    [101] = { "Bicho lejano", "Far Beast", "A", 1429, 11.0, 21.0 },
    [102] = { "Bicho cercano", "Near Beast", "A", 1429, 12.0, 22.0 },
    [103] = { "Vendedor de otro evento", "Other Event Vendor", "A", 1429, 13.0, 23.0 },
    [104] = { "Instructor de evento", "Event Trainer", "A", 1429, 14.0, 24.0 },
}
NS.Data.quests = {
    [701] = { "Misión lejana", "Far Quest", 36 },
    [702] = { "Misión cercana", "Near Quest", 35 },
}
NS.Data.objects = { [801] = { "Cofre de evento", "Event Chest" } }
NS.Data.collect = {
    [201] = { 1, 6001, 40, 75 },
    [202] = { 2, 6002, 20, 0 },
    [203] = { 1, 6003, 30, 75 },
    [204] = { 2, 6004, 20, 0 },
    [205] = { 2, 6005, 20, 0 },
    [206] = { 2, 6006, 35, 0 },
    [207] = { 2, 6007, 20, 0 },
    [208] = { 1, 6008, 30, 75 },
}
NS.Data.eventNpcs = { [100] = 141, [101] = 141, [102] = 141, [103] = 263, [104] = 141 }
NS.Data.eventQuests = { [701] = 141, [702] = 141 }
NS.Data.eventItems = { [801] = 141 }
NS.Data.eventNpcLevels = { [101] = 40, [102] = 35 }
NS.Data.events = {
    [141] = { "El festín del Festival de Invierno", "Feast of Winter Veil" },
    [263] = { "Feria de la Luna Negra", "Darkmoon Faire" },
}

local oldCollectState = NS.Known.CollectState
NS.Known.CollectState = function(_, entry)
    if entry.id == 203 then return true end
    return false
end

mock.playerLevel = 30
NS.db.chars["Tester-Realm"] = {
    class = 8, level = 30, fac = "A",
}

local function ids(list)
    local out = {}
    for _, entry in ipairs(list or {}) do out[#out + 1] = entry.id end
    table.sort(out)
    return table.concat(out, ",")
end

-- Lista de cosas alcanzables agrupadas por evento activo.
Holidays:Refresh()
C_Timer.queue = {}
local groups = Rewards.List()
assert(#groups == 1 and groups[1].id == 141)
assert(groups[1].name == "Feast of Winter Veil")
assert(ids(groups[1].collect) == "202,208", ids(groups[1].collect))
assert(groups[1].count == 2)

-- /ar eventos abre Colección en «Evento actual» agrupado por evento y con ficha.
SlashCmdList.ALLROUNDER("eventos")
local main = NS.UI.Main
local collect = main.modules.collect
assert(main.selected == "collect" and main:IsShown())
assert(collect.bar:State().value == "event")
assert(collect.list.model.sections and #collect.list.model.sections == 1)
assert(collect.list.model.sections[1].title == "Feast of Winter Veil")
assert(#collect.list.model.sections[1].rows == 2)
local rows = collect.list.model.sections[1].rows
local collectRow
for _, row in ipairs(rows) do if row.key == "e141c202" then collectRow = row end end
assert(collectRow and collectRow.detail(collectRow).title == names[202])
main:Close()
main:SetTab("spells")
SlashCmdList.ALLROUNDER("events")
assert(main.selected == "collect" and main:IsShown())
assert(collect.bar:State().value == "event")
main:Close()

-- Aviso: una vez por sesión y evento cuando hay cosas alcanzables.
local said = {}
local oldSay = NS.Say
NS.Say = function(message) said[#said + 1] = message end
Rewards.announced, Rewards.pending = {}, false
C_Timer.queue = {}
mock.event("PLAYER_LOGIN")
mock.flushTimers()
assert(#said == 1 and said[1] == string.format(L.EVENT_NOTICE_TEXT, "Feast of Winter Veil", 2))
Rewards:Check()
assert(#said == 1)

-- Sin evento activo no avisa.
Rewards.announced = {}
said = {}
C_Timer.queue = {}
activate({})
mock.flushTimers()
assert(#said == 0)

-- Con un evento activo sin nada alcanzable no avisa.
activate({
    { eventID = 324, title = "Hallow's End", calendarType = "HOLIDAY",
        startTime = fecha(14, 0), endTime = fecha(14, 23, 59) },
})
mock.flushTimers()
assert(#said == 0)

-- Con el ajuste apagado no avisa.
activate({
    { eventID = 141, title = "Feast of Winter Veil", calendarType = "HOLIDAY",
        startTime = fecha(14, 0), endTime = fecha(14, 23, 59) },
})
assert(NS.Settings:Get("general.eventNotice") == true)
NS.Settings:Set("general.eventNotice", false)
Rewards.announced = {}
said = {}
C_Timer.queue = {}
Rewards:Check()
mock.flushTimers()
assert(#said == 0 and Rewards.announced[141] == nil)
NS.Settings:Set("general.eventNotice", true)

-- En combate no avisa; al salir, sí una vez.
Rewards.announced = {}
said = {}
mock.event("PLAYER_REGEN_DISABLED")
Rewards:Check()
assert(#said == 0 and Rewards.pending == true)
mock.event("PLAYER_REGEN_ENABLED")
assert(#said == 1 and Rewards.pending == false)

-- Combate simulado con InCombatLockdown también bloquea el aviso.
Rewards.announced = {}
said = {}
InCombatLockdown = function() return true end
Rewards:Check()
assert(#said == 0)
InCombatLockdown = function() return false end
Rewards:Check()
assert(#said == 1)

NS.Known.CollectState = oldCollectState
NS.Say = oldSay
