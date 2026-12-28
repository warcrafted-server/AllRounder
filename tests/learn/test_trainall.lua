local mock = dofile("tests/learn/wowmock.lua")
local NS, AR = mock.loadAddon("AllRounderDev")
mock.event("ADDON_LOADED", "AllRounderDev")
AR = AR or _G.AllRounder

local TrainAll = NS.UI.TrainAll
local services = {
    { "Esencial", "available", "Rango 2", 100, 11 },
    { "Prescindible", "available", "Rango 1", 40, 12 },
    { "Opcional", "available", "", 30, 13 },
    { "Sin ID", "available", "", 20 },
    { "Ya sabido", "used", "", 0, 15 },
    { "Ignorado", "available", "", 5, 16 },
}
GetNumTrainerServices = function() return #services end
GetTrainerServiceStepIndex = function() return nil end
GetTrainerServiceInfo = function(i) local s = services[i]; return s[1], s[2], nil, nil, s[3] end
GetTrainerServiceCost = function(i) return services[i][4], false end
C_TooltipInfo = { GetTrainerService = function(i) return { id = services[i][5] } end }
NS.Ignore:Set(16, true)

local advice = { [11] = "learn", [12] = "skip", [13] = "optional" }
local byName = {}
local real = AR.UI.TrainAdvice
AR.UI.TrainAdvice = function(id, name) return advice[id] or byName[name] end

local function names(list)
    local out = {}
    for index, service in ipairs(list) do out[index] = services[service.index][1] end
    return table.concat(out, ",")
end
local list, cost, skipped = TrainAll:Services()
assert(names(list) == "Esencial,Opcional,Sin ID" and cost == 150, names(list) .. " " .. cost)
assert(#skipped == 1 and skipped[1] == "Prescindible (Rango 1)")

-- Sin ID en el tooltip decide el nombre.
byName["Sin ID"] = "skip"
list, cost, skipped = TrainAll:Services()
assert(names(list) == "Esencial,Opcional" and cost == 130 and #skipped == 2)

-- Sin guía se aprende todo.
AR.UI.TrainAdvice = function() return nil end
list, cost, skipped = TrainAll:Services()
assert(#list == 4 and cost == 190 and #skipped == 0)

-- Con los datos reales de cazador, por ID y por nombre dan lo mismo.
AR.UI.TrainAdvice = real
AR.State.char.class, AR.State.char.level = "HUNTER", 40
local skips = 0
for _, spell in ipairs(AR.Data.classSpells.HUNTER) do
    local name = AR.Data:Name(spell)
    assert(real(spell.id) == real(0, name), name)
    if real(spell.id) == "skip" then skips = skips + 1 end
end
assert(skips > 0)
