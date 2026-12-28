local mock = dofile("tests/learn/wowmock.lua")
local NS = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local L, Common = NS.L, NS.UI.Common

local function sameColor(color, expected)
    if type(color) ~= "table" then return false end
    for index = 1, 3 do
        if math.abs((color[index] or 0) - expected[index]) > 0.0001 then return false end
    end
    return true
end

-- Color de cada estado, también sobre fondo oscuro.
local DARK = {
    available = { 0.30, 0.95, 0.30 },
    soon = { 1.00, 0.88, 0.20 },
    far = { 1.00, 0.55, 0.15 },
    known = { 0.62, 0.62, 0.62 },
    unknown = { 0.95, 0.95, 0.95 },
    unavailable = { 0.50, 0.48, 0.45 },
}
local PLAIN = {}
for state, color in pairs(DARK) do PLAIN[state] = color end
PLAIN.unavailable = { 0.50, 0.50, 0.52 }
for state, expected in pairs(DARK) do
    assert(sameColor(Common.StateColor(state), PLAIN[state]), state)
    assert(sameColor(Common.StateColor(state, true), expected), "cuadro oscuro: " .. state)
end

local char = {
    class = 8, level = 10, fac = "A", spells = { [107] = true },
}

local function spell(id, nivel, classID)
    return { id = id, class = classID or 8, nivel = nivel }
end

local function check(entry, expectedText, expectedState, expectedColor)
    local text, color, state = Common.StateInfo(entry, char)
    assert(text == expectedText, text)
    assert(state == expectedState, state)
    assert(sameColor(color, expectedColor), state)
end

-- Hechizos de clase: el requisito es el nivel.
check(spell(107, 10), L.STATE_KNOWN, "known", PLAIN.known)
check(spell(101, 10), L.STATE_AVAILABLE, "available", PLAIN.available)
check(spell(102, 14), string.format(L.STATE_SOON_LEVEL, 14), "soon", PLAIN.soon)
check(spell(103, 20), string.format(L.STATE_FAR_LEVEL, 20), "far", PLAIN.far)
check(spell(104, nil), L.STATE_UNKNOWN, "unknown", PLAIN.unknown)
-- Otra clase nunca puede aprenderlo: «No disponible».
check(spell(105, 10, 1), L.STATE_UNAVAILABLE, "unavailable", PLAIN.unavailable)
-- Un rango del instructor cuyo primer rango da un talento que no se tiene.
C_Spell.GetSpellName = function(id) return id >= 9000 and "Piroexplosión" or "Hechizo " .. id end
NS.Data.talents[8] = { { node = 1, spell = 9000, tree = 1, max = 1 } }
check(spell(9001, 10), L.TALENT_META, "unavailable", PLAIN.unavailable)
char.spells[9000] = true
check(spell(9001, 10), L.STATE_AVAILABLE, "available", PLAIN.available)

for _, entry in ipairs(AllRounderDB.log) do assert(entry.lvl ~= "error", entry.msg) end
