local mock = dofile("tests/learn/wowmock.lua")
local NS = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local L = NS.L

local real = {
    otherSpells = NS.Data.otherSpells, npcs = NS.Data.npcs,
    itemSources = NS.Data.itemSources, classSpells = NS.Data.classSpells,
    classTrainers = NS.Data.classTrainers,
}

local function ids(list)
    local out = {}
    for index, entry in ipairs(list) do out[index] = entry.id end
    return table.concat(out, ",")
end

local function idOf(list, id)
    for _, entry in ipairs(list) do
        if entry.id == id then return entry end
    end
    return nil
end

local function rowsOf(model)
    local rows = {}
    for _, section in ipairs(model and model.sections or {}) do
        for _, row in ipairs(section.rows or {}) do rows[#rows + 1] = row end
    end
    return rows
end

-- Las armas van por zona y su clave lleva «@zona»: un arma con varios maestros sale una vez por zona.
local function keysOf(model)
    local out, seen = {}, {}
    for _, row in ipairs(rowsOf(model)) do
        local key = string.gsub(row.key, "@.*$", "")
        if not seen[key] then seen[key] = true; out[#out + 1] = key end
    end
    table.sort(out)
    return table.concat(out, ",")
end

local function rowOf(model, key)
    for _, row in ipairs(rowsOf(model)) do
        if row.key == key or string.gsub(row.key, "@.*$", "") == key then return row end
    end
    return nil
end

local function blockOf(detail, label)
    for _, block in ipairs(detail.blocks or {}) do
        if block.label == label then return block end
    end
    return nil
end

local function lineTextOf(detail, label)
    local block = blockOf(detail, label)
    local lines = {}
    for _, line in ipairs(block and block.lines or {}) do lines[#lines + 1] = line.text end
    return table.concat(lines, "\n")
end

-- Datos mínimos: una fila de cada categoría (con la máscara de clases de las armas).
local nombres = {
    [101] = "Espada de prueba", [102] = "Maza de prueba", [103] = "Daga de prueba",
    [201] = "Equitación de prueba", [301] = "Misión de prueba", [302] = "Misión orca",
    [303] = "Misión de brujo", [401] = "Portal de prueba",
    [501] = "Mordedura de prueba", [601] = "Grimorio de prueba",
}
C_Spell.GetSpellName = function(id) return nombres[id] end
C_Spell.GetSpellTexture = function(id) return "texture" .. id end
C_Item.GetItemNameByID = function(id) if id == 5001 then return "Grimorio de venta" end end
C_Map.GetBestMapForUnit = function() return 1418 end
C_Map.GetMapInfo = function(map) return { name = "Zona " .. map } end
C_CreatureInfo.GetClassInfo = function(id) if id == 8 then return { className = "Mago" } end end

NS.Data.npcs = {
    [9001] = { "Instructor Alianza", "Alliance Trainer", "A", 1418, 10.0, 20.0 },
    [9002] = { "Instructor Horda", "Horde Trainer", "H", 1419, 5.0, 6.0 },
    [9003] = { "Comerciante neutral", "Neutral Trader", nil, 1420, 1.0, 2.0 },
    [9004] = { "Jabalí", "Boar", nil },
    [9005] = { "Dador Horda", "Horde Giver", "H" },
}
NS.Data.itemSources = {
    [5001] = { v = { 9001, 25, 9003, 0 }, src = "fr" },
}
NS.Data.otherSpells = {
    weapon = {
        [101] = { 0, 1000, 0, t = { 9001, 9002 }, c = 5 },
        [102] = { 20, 10000, 0, t = { 9001 }, c = 2 },
        [103] = { 0, 1000, 0, t = { 9003 } },
    },
    riding = {
        [201] = { 1, 200000, 0, t = { 9001 } },
    },
    quest = {
        [301] = { 0, 0, 8, t = { 9005 }, r = { [8] = 10, [1] = 20 } },
        [302] = { 0, 0, 0, t = { 9003 }, r = { [2] = 5 } },
        [303] = { 30, 0, 9, t = { 9001 } },
    },
    portal = {
        [401] = { 20, 2000, 8, t = { 9001 } },
    },
    hunterPet = {
        [501] = { 10, 0, 0, t = { 9001 }, b = { 9004 } },
    },
    warlockPet = {
        [601] = { 20, 250, 0, item = 5001 },
    },
}

-- Cada categoría lista sus filas por nivel.
local armas = NS.DB.OtherSpells("weapon")
assert(ids(armas) == "101,103,102", ids(armas))
assert(armas[1].category == "weapon" and armas[1].nivel == 0 and armas[1].coste == 1000)
assert(armas[3].nivel == 20 and armas[3].class == nil)
assert(ids(NS.DB.OtherSpells("riding")) == "201")
assert(ids(NS.DB.OtherSpells("portal")) == "401")
assert(NS.DB.OtherSpells("portal")[1].class == 8)
assert(ids(NS.DB.OtherSpells("hunterPet")) == "501")
assert(ids(NS.DB.OtherSpells("warlockPet")) == "601")
assert(NS.DB.OtherSpells("hunterPet")[1].b[1] == 9004)
assert(NS.DB.OtherSpells("warlockPet")[1].item == 5001)
assert(#NS.DB.OtherSpells("noExiste") == 0)

-- Armas: la máscara de clases del desplegable solo deja las de la clase elegida.
assert(ids(NS.DB.OtherSpells("weapon", { class = 1 })) == "101,103")
assert(ids(NS.DB.OtherSpells("weapon", { class = 2 })) == "103,102")
assert(ids(NS.DB.OtherSpells("weapon", { class = 8 })) == "103")
assert(ids(NS.DB.OtherSpells("weapon", { texto = "MAZA" })) == "102")

-- Misiones: manda la raza del personaje y las de otra raza no salen.
local elfo = { class = 8, level = 10, race = 8, fac = "A", spells = {} }
local orco = { class = 1, level = 10, race = 2, fac = "H", spells = {} }
assert(ids(NS.DB.OtherSpells("quest", { char = elfo })) == "301,303")
assert(idOf(NS.DB.OtherSpells("quest", { char = elfo }), 301).nivel == 10)
assert(ids(NS.DB.OtherSpells("quest", { char = orco })) == "302,303")
assert(idOf(NS.DB.OtherSpells("quest", { char = orco }), 302).nivel == 5)
-- Sin raza conocida no se descarta ninguna fila.
assert(ids(NS.DB.OtherSpells("quest")) == "301,302,303")
-- La clase se suma a la raza: las de otra clase no salen.
assert(ids(NS.DB.OtherSpells("quest", { char = elfo, class = 8 })) == "301")
assert(ids(NS.DB.OtherSpells("quest", { char = orco, class = 9 })) == "302,303")

-- Estado: armas, equitación, misiones y portales se comprueban con el libro; mascota y grimorios con lo que apunta PetAbilities.
local guerrero = { class = 1, level = 10, race = 1, fac = "A", spells = { [101] = true } }
assert(NS.DB.Status(idOf(armas, 101), guerrero) == "known")
assert(NS.DB.Status(idOf(armas, 102), guerrero) == "locked")
assert(NS.DB.Status(idOf(armas, 103), guerrero) == "unknown")
assert(NS.DB.Status(idOf(armas, 102), { class = 2, level = 30, spells = {} }) == "available")
assert(NS.DB.Status(idOf(armas, 102), { class = 2, level = 18, spells = {} }) == "soon")
assert(NS.DB.Status(idOf(armas, 102), { class = 2, level = 10, spells = {} }) == "locked")
assert(NS.DB.Status(idOf(armas, 103), { class = 1, level = 10 }) == "unknown")
assert(NS.DB.Status(idOf(armas, 103), nil) == "unknown")
local mago = { class = 8, level = 10, race = 8, fac = "A", spells = {} }
assert(NS.DB.Status(idOf(NS.DB.OtherSpells("portal"), 401), mago) == "locked")
assert(NS.DB.Status(idOf(NS.DB.OtherSpells("portal"), 401), { class = 8, level = 25, spells = {} }) == "available")
assert(NS.DB.Status(idOf(NS.DB.OtherSpells("portal"), 401), guerrero) == "locked")
assert(NS.DB.Status(idOf(NS.DB.OtherSpells("quest", { char = elfo }), 301), elfo) == "available")
assert(NS.DB.Status(idOf(NS.DB.OtherSpells("hunterPet"), 501), mago) == "locked")
assert(NS.DB.Status(idOf(NS.DB.OtherSpells("warlockPet"), 601), mago) == "locked")
assert(NS.DB.Status(idOf(NS.DB.OtherSpells("hunterPet"), 501), { class = 3, level = 60, spells = {} }) == "unknown")
assert(NS.DB.Status(idOf(NS.DB.OtherSpells("hunterPet"), 501), { class = 3, level = 60, spells = {}, petSpells = { [501] = true } }) == "known")
assert(NS.DB.Status(idOf(NS.DB.OtherSpells("warlockPet"), 601), { class = 9, level = 60, spells = {}, petSpells = {} }) ~= "unknown")

-- «Solo lo que me falta» deja fuera lo conocido.
assert(ids(NS.DB.OtherSpells("weapon", { char = guerrero, faltan = true })) == "103,102")

-- Fuentes: quién lo enseña, quién da la misión, bestias y vendedores del grimorio; facción.
local fuentes = NS.DB.OtherSpellSources(idOf(armas, 101), "A")
assert(#fuentes == 1 and fuentes[1].tipo == "trainer" and fuentes[1].npc == 9001)
assert(fuentes[1].nombre == "Alliance Trainer" and fuentes[1].uiMap == 1418)
assert(#NS.DB.OtherSpellSources(idOf(armas, 101), "H") == 1)
local todas = NS.DB.OtherSpellSources(idOf(armas, 101))
assert(#todas == 2 and todas[2].npc == 9002 and todas[2].fac == "H")

local misiones = NS.DB.OtherSpellSources(idOf(NS.DB.OtherSpells("quest"), 301), "H")
assert(#misiones == 1 and misiones[1].tipo == "giver" and misiones[1].npc == 9005)
assert(#NS.DB.OtherSpellSources(idOf(NS.DB.OtherSpells("quest"), 301), "A") == 0)

local mascotaFuentes = NS.DB.OtherSpellSources(idOf(NS.DB.OtherSpells("hunterPet"), 501))
assert(#mascotaFuentes == 2)
assert(mascotaFuentes[1].tipo == "trainer" and mascotaFuentes[1].npc == 9001)
assert(mascotaFuentes[2].tipo == "beast" and mascotaFuentes[2].npc == 9004)
assert(mascotaFuentes[2].nombre == "Boar" and mascotaFuentes[2].uiMap == nil)

local grimorio = NS.DB.OtherSpellSources(idOf(NS.DB.OtherSpells("warlockPet"), 601), "H")
assert(#grimorio == 1 and grimorio[1].tipo == "vendor" and grimorio[1].npc == 9003)
assert(grimorio[1].precio == nil)
local grimorioAlianza = NS.DB.OtherSpellSources(idOf(NS.DB.OtherSpells("warlockPet"), 601), "A")
assert(#grimorioAlianza == 2 and grimorioAlianza[1].precio == 25)

-- Ficha: profesor con Marcar, dador de misión, bestias y grimorio con su vendedor y precio.
NS.db.chars = { ["Tester-Realm"] = mago }
local armasFicha = NS.UI.SpellDetail(idOf(armas, 101))
assert(armasFicha.subtitle == L.CATEGORY_WEAPON)
assert(blockOf(armasFicha, L.SPELL_META).text
    == L.SPELL_LEVEL_UNKNOWN .. "\n" .. string.format(L.SPELL_COST, NS.UI.Common.Money(1000)))
local profesores = blockOf(armasFicha, L.SOURCE_TRAINERS)
assert(profesores and #profesores.lines == 1)
assert(profesores.lines[1].text:find("Alliance Trainer", 1, true))
assert(not profesores.lines[1].text:find("Horde Trainer", 1, true), "no debe enseñar PNJ de la otra facción")
assert(profesores.lines[1].button and profesores.lines[1].button.text == L.MARK)
assert(type(profesores.lines[1].onClick) == "function")

local horda = { class = 8, level = 10, race = 8, fac = "H", spells = {} }
NS.db.chars = { ["Tester-Realm"] = horda }
local misionFicha = NS.UI.SpellDetail(idOf(NS.DB.OtherSpells("quest", { char = horda }), 301))
assert(misionFicha.subtitle == "Mago")
assert(lineTextOf(misionFicha, L.SOURCE_QUEST_GIVERS):find("Horde Giver", 1, true))
assert(lineTextOf(misionFicha, L.SOURCE_QUEST_GIVERS):find("Alliance Trainer", 1, true) == nil)
assert(blockOf(misionFicha, L.SPELL_META).text:find(string.format(L.SPELL_LEVEL, 10), 1, true))

NS.db.chars = { ["Tester-Realm"] = mago }
local mascotaFicha = NS.UI.SpellDetail(idOf(NS.DB.OtherSpells("hunterPet"), 501))
local bestias = blockOf(mascotaFicha, L.SOURCE_BEASTS)
assert(bestias and #bestias.lines == 1 and bestias.lines[1].text:find("Boar", 1, true))
assert(bestias.lines[1].button == nil, "una bestia sin posición no lleva Marcar")

local grimorioFicha = NS.UI.SpellDetail(idOf(NS.DB.OtherSpells("warlockPet"), 601))
assert(blockOf(grimorioFicha, L.SPELL_GRIMOIRE).text == "Grimorio de venta")
local vendedores = blockOf(grimorioFicha, L.SOURCE_VENDORS)
assert(vendedores and #vendedores.lines == 2)
assert(vendedores.lines[1].text:find("Alliance Trainer", 1, true))
assert(vendedores.lines[1].text:find(string.format(L.SOURCE_PRICE, NS.UI.Common.Money(25)), 1, true))
assert(vendedores.lines[2].text:find("Neutral Trader", 1, true))

-- El libro de hechizos lee armas, equitación, misiones y portales (no mascota ni grimorios).
local playerSpell = IsPlayerSpell
IsPlayerSpell = function(id) return id == 101 or id == 201 or id == 301 or id == 401 or id == 501 end
mock.raceID = 8
NS.Known:Scan()
local guardado = NS.db.chars["Tester-Realm"]
assert(guardado.spells[101] and guardado.spells[201] and guardado.spells[301] and guardado.spells[401])
assert(guardado.spells[501] == nil, "las habilidades de mascota no se pueden comprobar")
assert(guardado.race == 8, "la ficha de misión necesita la raza del personaje")
IsPlayerSpell = playerSpell

-- Pestaña: categoría, desplegable de clase (se oculta donde no manda), filtros y ficha.
NS.charDB.spellsTab = { class = 8, faltan = false }
NS.db.chars["Tester-Realm"] = { class = 8, level = 10, race = 8, fac = "A", spells = { [101] = true } }
NS.UI.Main:SetTab("recipes"); NS.UI.Main:Open()
local main = NS.UI.Main
main:SetTab("spells")
local spells = main.modules.spells
assert(spells.bar:State().value == "class")
assert(spells.bar.dropdown.label.text == L.CATEGORY_CLASS)
assert(spells.bar.dropdown2:IsShown() and spells.bar.dropdown2.label.text == "Mago")

spells.bar.dropdown:Choose({ value = "weapon", text = L.CATEGORY_WEAPON })
assert(NS.charDB.spellsTab.category == "weapon")
assert(spells.bar.dropdown2:IsShown(), "en armas sigue el desplegable de clase")
assert(keysOf(spells.list.model) == "s103")
spells.bar.dropdown2:Choose({ value = 1, text = "Guerrero" })
assert(keysOf(spells.list.model) == "s101,s103")
-- Con un personaje guerrero, el arma que ya sabe sale como conocida y desaparece al filtrar.
NS.db.chars["Tester-Realm"] = {
    class = 1, level = 10, race = 1, fac = "A", spells = { [101] = true },
}
spells:Refresh()
assert(keysOf(spells.list.model) == "s101,s103")
assert(rowOf(spells.list.model, "s101").meta == L.STATE_KNOWN)
assert(rowOf(spells.list.model, "s103").meta == L.STATE_UNKNOWN)
spells.bar.check.checked = true
spells.bar.check:RunScript("OnClick")
assert(keysOf(spells.list.model) == "s103")
assert(NS.charDB.spellsTab.faltan == true)

spells.bar.dropdown:Choose({ value = "portal", text = L.CATEGORY_PORTAL })
assert(not spells.bar.dropdown2:IsShown(), "en portales no hay desplegable de clase")
assert(NS.charDB.spellsTab.category == "portal")
assert(keysOf(spells.list.model) == "s401")
assert(rowOf(spells.list.model, "s401").meta == L.STATE_UNAVAILABLE)
spells.bar.check.checked = false
spells.bar.check:RunScript("OnClick")
assert(keysOf(spells.list.model) == "s401")
assert(rowOf(spells.list.model, "s401").meta == L.STATE_UNAVAILABLE)

spells.bar.dropdown:Choose({ value = "hunterPet", text = L.CATEGORY_HUNTER_PET })
assert(not spells.bar.dropdown2:IsShown())
assert(keysOf(spells.list.model) == "s501")
assert(rowOf(spells.list.model, "s501").meta == L.STATE_UNAVAILABLE, "la mascota de cazador no es de la clase del mago")

spells.bar.dropdown:Choose({ value = "quest", text = L.CATEGORY_QUEST })
assert(spells.bar.dropdown2:IsShown())
spells.bar.dropdown2:Choose({ value = 8, text = "Mago" })
assert(spells.bar.dropdown2.label.text == "Mago")
assert(spells.bar:State().value == "quest")
assert(keysOf(spells.list.model) == "s301")
assert(rowOf(spells.list.model, "s301").title == "Misión de prueba")
-- La raza del personaje manda: la misión de otra raza no sale.
NS.db.chars["Tester-Realm"].race = 2
spells:Refresh()
assert(keysOf(spells.list.model) == "s302")
NS.db.chars["Tester-Realm"].race = 8
spells:Refresh()
assert(keysOf(spells.list.model) == "s301")

-- Sin datos del personaje no falla y todo queda desconocido.
NS.db.chars = {}
spells.bar.dropdown:Choose({ value = "class", text = L.CATEGORY_CLASS })
spells:Refresh()
assert(#rowsOf(spells.list.model) > 0)

NS.Data.otherSpells, NS.Data.npcs = real.otherSpells, real.npcs
NS.Data.itemSources, NS.Data.classSpells = real.itemSources, real.classSpells
NS.Data.classTrainers = real.classTrainers
