local mock = dofile("tests/learn/wowmock.lua")
local NS = mock.loadAddon("AllRounderDev")
mock.event("ADDON_LOADED", "AllRounderDev")
assert(type(NS.Known) == "table" and type(NS.db.chars) == "table")

local function total(entries)
    local count = 0
    for _ in pairs(entries or {}) do count = count + 1 end
    return count
end

NS.Data.classSpells = { [8] = { 101, 10, 100, 102, 20, 200, 103, 30, 300 } }

-- Hechizos: se combinan las dos APIs disponibles y solo se guardan los conocidos.
IsPlayerSpell = function(id) return id == 101 end
C_SpellBook.IsSpellKnown = function(id) return id == 102 end

mock.event("PLAYER_LOGIN")
local char = NS.Known:Current()
assert(char ~= nil and NS.Known:Characters()["Tester-Realm"] == char)
assert(char.class == 8 and char.level == 10 and char.fac == "A" and char.seen == 123)
assert(char.spells[101] and char.spells[102] and not char.spells[103])
assert(total(char.spells) == 2)
assert(char.profs == nil)

-- Subida de nivel: el nivel nuevo es el primer argumento del evento.
mock.playerLevel = 20
mock.event("PLAYER_LEVEL_UP", 20)
assert(char.level == 20)

-- «scan» guarda lo que lee ahora y lo dice.
assert(NS.Known:Scan() == 2)
SlashCmdList.ALLROUNDER("scan")
assert(DEFAULT_CHAT_FRAME.messages[#DEFAULT_CHAT_FRAME.messages]:find(string.format(NS.L.SCAN_DONE, 2), 1, true))

-- El diagnóstico incluye nivel, clase y recuento.
local diag = NS.Diag:Run()
assert(diag.extra.known.level == 20 and diag.extra.known.class == 8 and diag.extra.known.spells == 2)

-- Sin ninguna API no falla y no inventa hechizos.
NS.db.chars = {}
IsPlayerSpell, C_SpellBook = nil, nil
assert(NS.Known:Scan() == 0)
local bare = NS.db.chars["Tester-Realm"]
assert(bare ~= nil and bare.spells == nil)
assert(NS.Known:Current() == bare)

-- Sin nombre no se guarda nada.
local savedName = UnitName
UnitName = function() return nil end
NS.db.chars = {}
assert(NS.Known:Scan() == 0)
assert(next(NS.db.chars) == nil)
UnitName = savedName

-- Forever: apellido aparte y reino vacío.
local realmName = GetRealmName
GetRealmName = function() return "" end
UnitName = function() return "Falta", "Intelecto" end
NS.db.chars = {}
NS.Known:Scan()
assert(NS.db.chars["Falta Intelecto"] ~= nil)
UnitName = function() return "Falta" end
NS.db.chars = {}
NS.Known:Scan()
assert(NS.db.chars["Falta"] ~= nil)
UnitName, GetRealmName = savedName, realmName
