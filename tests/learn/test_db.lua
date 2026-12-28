local mock = dofile("tests/learn/wowmock.lua")
local NS, AR = mock.loadAddon("AllRounderDev")

local function ids(list)
    local out = {}
    for index, entry in ipairs(list) do out[index] = entry.id end
    return table.concat(out, ",")
end

local function buscar(list, campo, valor)
    for _, entry in ipairs(list) do
        if entry[campo] == valor then return entry end
    end
    return nil
end

-- Datos mínimos inyectados después de cargar: DB construye sus índices al primer uso.
local nombres = {
    [101] = "Elixir de poder", [102] = "Poción menor", [103] = "Espada de hierro",
    [104] = "Veneno mortal", [105] = "Capa de lino", [106] = "Receta de instructor",
    [107] = "Flecha de plata", [109] = "Receta huérfana",
    [201] = "Golpe heroico", [202] = "Torbellino", [301] = "Flecha de prueba",
}
C_Spell.GetSpellName = function(id) return nombres[id] end

NS.Data.classSpells = {
    [1] = { 201, 10, 100, 202, 40, 200 },
    [2] = { 301, 20, 50 },
}
NS.Data.itemSources = {
    [5001] = { v = { 9001, 5, 9003, 0 }, d = { 9001, 450, 9003, -1 }, dn = 2, q = { 7001 }, o = { 8001 }, src = "fr" },
    [5002] = { v = { 9001, 25 } },
    [5999] = { v = { 9999, 10 }, q = { 7999 }, o = { 8999 } },
}
NS.Data.npcs = {
    [9001] = { "Vendedor Alianza", "Alliance Vendor", "A", 1429, 40.5, 55.5 },
    [9002] = { "Instructora Horda", "Horde Trainer", "H", 1418, 10.0, 20.0 },
    [9003] = { "Comerciante neutral", "Neutral Trader", nil, 1431, 1.5, 2.5 },
}
NS.Data.quests = { [7001] = { "Misión de prueba", "Test Quest", 20 } }
NS.Data.objects = { [8001] = { "Cofre de prueba", "Test Chest" } }

-- DB.ClassSpells: forma, orden y filtros.
local hechizos = NS.DB.ClassSpells(1)
assert(#hechizos == 2 and ids(hechizos) == "201,202")
assert(hechizos[1].nivel == 10 and hechizos[1].coste == 100 and hechizos[1].class == 1)
assert(hechizos[1].name == "Golpe heroico")
assert(ids(NS.DB.ClassSpells(2)) == "301")
assert(#NS.DB.ClassSpells(99) == 0)
-- Lo que solo se enseña a otra raza no sale para el personaje de esa clase; al mirar otra clase no se filtra.
do
    local before = AR.Data.classSpells
    AR.Data.classSpells = { WARRIOR = { { id = 201 }, { id = 202, races = 4 } }, PALADIN = { { id = 301, races = 4 } } }
    assert(ids(NS.DB.ClassSpells(1, { char = { class = 1, race = 5 } })) == "201", "202 es solo de enanos")
    assert(ids(NS.DB.ClassSpells(1, { char = { class = 1, race = 3 } })) == "201,202")
    assert(ids(NS.DB.ClassSpells(2, { char = { class = 1, race = 5 } })) == "301", "otra clase: se enseña todo")
    AR.Data.classSpells = before
end
assert(ids(NS.DB.ClassSpells(1, { texto = "TORBE" })) == "202")
local charHechizos = { class = 1, level = 1, spells = { [201] = true } }
assert(ids(NS.DB.ClassSpells(1, { faltan = true, char = charHechizos })) == "202")

-- Fuentes de una montura o mascota: PNJ, misión y objeto, con su facción y el idioma activo.
NS.Data.collect = { [701] = { 1, 5001, 40, 75 }, [702] = { 2, 5999, 1, 0 } }
local montura, mascota = buscar(NS.DB.Collect(), "id", 701), buscar(NS.DB.Collect(), "id", 702)
local fuentes, total = NS.DB.CollectSources(montura)
assert(total == 2 and #fuentes == 6)
local vendedor = buscar(fuentes, "tipo", "vendor")
assert(vendedor.npc == 9001 and vendedor.nombre == "Alliance Vendor" and vendedor.fac == "A" and vendedor.precio == 5)
assert(vendedor.uiMap == 1429 and vendedor.x == 40.5)
assert(buscar(fuentes, "tipo", "drop").pct == 45)
local mision = buscar(fuentes, "tipo", "quest")
assert(mision.quest == 7001 and mision.nombre == "Test Quest" and mision.nivel == 20)
assert(buscar(fuentes, "tipo", "object").nombre == "Test Chest")
assert(buscar(NS.DB.CollectSources(montura, "H"), "npc", 9001) == nil and buscar(NS.DB.CollectSources(montura, "A"), "npc", 9001))
local anterior = NS.L._active
NS.L._active = NS.L._esES
assert(buscar(NS.DB.CollectSources(montura), "tipo", "quest").nombre == "Misión de prueba")
NS.L._active = anterior
-- Sin datos de PNJ, misión ni objeto: salen sin nombre y sin error.
local huerfanas = NS.DB.CollectSources(mascota)
assert(#huerfanas == 3)
for _, fuente in ipairs(huerfanas) do assert(fuente.nombre == nil) end

-- DB.Status de hechizos de clase: todos los estados.
local hechizo = hechizos[1]
assert(NS.DB.Status(hechizo, nil) == "unknown")
assert(NS.DB.Status(hechizo, { class = 2, level = 60, spells = {} }) == "locked")
assert(NS.DB.Status(hechizo, { class = 1, level = 60 }) == "unknown")
assert(NS.DB.Status(hechizo, { class = 1, level = 60, spells = { [201] = true } }) == "known")
assert(NS.DB.Status(hechizo, { class = 1, level = 10, spells = {} }) == "available")
assert(NS.DB.Status(hechizo, { class = 1, level = 6, spells = {} }) == "soon")
assert(NS.DB.Status(hechizo, { class = 1, level = 1, spells = {} }) == "locked")
assert(NS.DB.Status({ id = 201 }, { class = 1, level = 60, spells = {} }) == "unknown")
assert(NS.DB.Status(nil, charHechizos) == "unknown")

-- DB.WhoKnows: claves ordenadas.
local clases = {
    ["Aaa-Reino"] = { class = 1, level = 10, spells = {} },
    ["Bbb-Reino"] = { class = 1, level = 8, spells = {} },
    ["Ccc-Reino"] = { class = 2, level = 60, spells = {} },
    ["Ddd-Reino"] = { class = 1, level = 60, spells = { [201] = true } },
}
local hechiceros = NS.DB.WhoKnows(hechizo, clases)
assert(#hechiceros.known == 1 and hechiceros.known[1] == "Ddd-Reino")
assert(#hechiceros.canLearn == 1 and hechiceros.canLearn[1] == "Aaa-Reino")
local nadie = NS.DB.WhoKnows(hechizo, nil)
assert(#nadie.known == 0 and #nadie.canLearn == 0)

-- Un nombre que aún no está en caché se vuelve a pedir en la siguiente consulta.
local nombreEnCache
C_Spell = { GetSpellName = function() return nombreEnCache end }
NS.Data.classSpells = { [3] = { 901, 10, 100 } }
assert(NS.DB.ClassSpells(3)[1].name == nil)
nombreEnCache = "Cargado"
assert(NS.DB.ClassSpells(3)[1].name == "Cargado")

-- El primer rango lo da un talento: sin él, los siguientes no están disponibles aunque se tenga el nivel.
local nombres = { [901] = "Despelleje", [902] = "Despelleje", [903] = "Curar" }
C_Spell = { GetSpellName = function(id) return nombres[id] end }
NS.Data.classSpells = { [5] = { 902, 10, 100, 903, 10, 100 } }
NS.Data.talents = { [5] = { { node = 1, spell = 901, tree = 1, max = 1 } } }
local cura = { class = 5, level = 20, spells = {} }
local despelleje, curar = NS.DB.ClassSpells(5)[1], NS.DB.ClassSpells(5)[2]
assert(NS.DB.Status(despelleje, cura) == "locked" and NS.DB.NeedsTalent(despelleje, cura))
assert(NS.DB.Status(curar, cura) == "available")
cura.spells[901] = true
assert(NS.DB.Status(despelleje, cura) == "available")
