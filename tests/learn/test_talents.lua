local mock = dofile("tests/learn/wowmock.lua")
local NS = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local L = NS.L

local real = {
    talents = NS.Data.talents, talentTrees = NS.Data.talentTrees,
    legacy = NS.Data.legacy, legacyTrees = NS.Data.legacyTrees,
}

local function rowsOf(model)
    local rows = {}
    for _, section in ipairs(model and model.sections or {}) do
        for _, row in ipairs(section.rows or {}) do rows[#rows + 1] = row end
    end
    return rows
end

local function keysOf(model)
    local out = {}
    for _, row in ipairs(rowsOf(model)) do out[#out + 1] = row.key end
    return table.concat(out, ",")
end

local function rowOf(model, key)
    for _, row in ipairs(rowsOf(model)) do
        if row.key == key then return row end
    end
    return nil
end

local function ids(list)
    local out = {}
    for index, entry in ipairs(list) do out[index] = entry.id end
    return table.concat(out, ",")
end

local function blockOf(detail, label)
    for _, block in ipairs(detail.blocks or {}) do
        if block.label == label then return block end
    end
    return nil
end

local nombres = {
    [501] = "Escarcha menor", [502] = "Bola de fuego mejorada", [503] = "Arcano menor",
    [504] = "Escarcha profunda", [505] = "Bola de fuego",
    [507] = "Furia", [508] = "Armas",
    [601] = "Estudio", [602] = "Regateo", [603] = "Alerta",
}
local descripciones = {
    [501] = "Aumenta el daño de Escarcha.",
    [502] = "Mejora tu Bola de fuego.",
    [504] = "Más daño de Escarcha.",
    [602] = "Vende más caro.",
    [603] = "Te avisa antes.",
}
C_Spell.GetSpellName = function(id) return nombres[id] end
C_Spell.GetSpellTexture = function(id) return "texture" .. id end
C_Spell.GetSpellDescription = function(id) return descripciones[id] end
C_CreatureInfo.GetClassInfo = function(id) if id == 8 then return { className = "Mago" } end end

NS.Data.talentTrees = {
    [1] = { "Armas", "Arms", "Furia", "Fury" },
    [8] = { "Arcano", "Arcane", "Fuego", "Fire", "Escarcha", "Frost" },
}
NS.Data.talents = {
    [1] = {
        { node = 2011, spell = 508, tree = 1, req = 0, max = 2, es = "Armas", en = "Arms" },
        { node = 2010, spell = 507, tree = 2, req = 5, max = 3, es = "Furia", en = "Fury" },
    },
    [8] = {
        { node = 2004, spell = 504, tree = 3, req = 10, prev = 2001, max = 2, ch = "changed",
          es = "Escarcha profunda", en = "Deep Frost" },
        { node = 2002, spell = 502, tree = 2, req = 5, prev = 2005, max = 3, ch = "changed",
          es = "Bola de fuego mejorada", en = "Improved Fireball" },
        { node = 2003, spell = 503, tree = 1, req = 0, max = 1, es = "Arcano menor", en = "Minor Arcane" },
        { node = 2001, spell = 501, tree = 3, req = 0, max = 5, ch = "new",
          es = "Escarcha menor", en = "Minor Frost" },
        { node = 2005, spell = 505, tree = 2, req = 0, max = 5, ch = "new", es = "Bola de fuego", en = "Fireball" },
    },
}
NS.Data.legacyTrees = { "Profesiones", "Professions", "Aventura", "Adventure", "Ingenio", "Resourcefulness" }
NS.Data.legacy = {
    { node = 3003, spell = 603, tree = 2, req = 5, max = 2, cost = 1, es = "Alerta", en = "High Alert" },
    { node = 3001, spell = 601, tree = 1, req = 0, max = 2, cost = 3, es = "Estudio", en = "Study" },
    { node = 3002, spell = 602, tree = 1, req = 5, prev = 3001, max = 1, cost = 3,
      es = "Regateo", en = "Bartering" },
}

-- Lista por rama y, dentro, por puntos requeridos; el buscador usa el nombre del cliente.
local mago = NS.DB.Talents(8)
assert(ids(mago) == "503,505,502,501,504", ids(mago))
assert(mago[2].req == 0 and mago[3].req == 5 and mago[5].req == 10)
assert(mago[2].change == "new" and mago[3].change == "changed" and mago[3].prev == 2005)
assert(ids(NS.DB.Talents(8, { texto = "escarcha" })) == "501,504")
nombres[504] = nil
assert(ids(NS.DB.Talents(8, { texto = "deep" })) == "504", "sin nombre del cliente se busca por el de respaldo")
nombres[504] = "Escarcha profunda"
assert(ids(NS.DB.Talents(8, { texto = "no existe" })) == "")
assert(ids(NS.DB.Talents(1)) == "508,507")

-- Ramas por índice: el nombre lo traduce el cliente activo (aquí, inglés).
local ramas = NS.DB.TalentBranches(8)
assert(#ramas == 3 and NS.UI.Common.Localized(ramas[1]) == "Arcane")
assert(NS.UI.Common.Localized(ramas[3]) == "Frost")
assert(NS.UI.Common.Localized(NS.DB.TalentBranches("legacy")[1]) == "Professions")

-- Legado: agrupado por árbol, con coste por rango y puntos previos.
local legado = NS.DB.Talents("legacy")
assert(ids(legado) == "601,602,603", ids(legado))
assert(legado[1].cost == 3 and legado[2].req == 5 and legado[2].prev == 3001)
assert(NS.DB.TalentByNode("legacy", 3001).id == 601)
assert(NS.DB.TalentByNode(8, 2005).id == 505)
assert(NS.DB.TalentByNode(8, 9999) == nil)

-- Ficha: descripción del cliente, rama, puntos, rangos, marca y talento previo.
local ficha = NS.UI.TalentDetail(mago[3])
assert(ficha.title == "Bola de fuego mejorada" and ficha.subtitle == "Mago")
local meta = blockOf(ficha, L.TALENT_META).text
assert(meta:find("Fire", 1, true))
assert(meta:find(string.format(L.TALENT_REQUIRED, 5), 1, true))
assert(meta:find(string.format(L.TALENT_RANKS, 3), 1, true))
assert(meta:find(L.TALENT_CHANGED, 1, true))
assert(blockOf(ficha, L.TALENT_DESCRIPTION).text == "Mejora tu Bola de fuego.")
assert(blockOf(ficha, L.TALENT_PREVIOUS).text == "Bola de fuego")
assert(blockOf(ficha, L.TALENT_NOTE) == nil)
assert(ficha.hint == nil)

-- Sin descripción todavía se avisa y se pide al cliente; un previo desconocido usa su número.
local sinTexto = NS.UI.TalentDetail(mago[1])
assert(blockOf(sinTexto, L.TALENT_DESCRIPTION).text == L.TALENT_NO_DESCRIPTION)
assert(blockOf(sinTexto, L.TALENT_PREVIOUS).text == L.TALENT_NONE)
assert(blockOf(sinTexto, L.TALENT_META).text:find(string.format(L.TALENT_RANK, 1), 1, true))
local pedidos = {}
for _, id in ipairs(mock.spellRequests) do pedidos[id] = true end
assert(pedidos[503], "la descripción que falta se pide al cliente")
local huerfano = NS.UI.TalentDetail({ id = 599, class = 8, tree = 1, req = 0, max = 1, prev = 9999 })
assert(blockOf(huerfano, L.TALENT_PREVIOUS).text == string.format(L.TALENT_NODE, 9999))

-- Ficha de Legado: coste por rango, puntos previos y aviso de lista incompleta.
local fichaLegado = NS.UI.TalentDetail(legado[2])
assert(fichaLegado.title == "Regateo" and fichaLegado.subtitle == L.TALENT_LEGACY)
local metaLegado = blockOf(fichaLegado, L.TALENT_META).text
assert(metaLegado:find("Professions", 1, true))
assert(metaLegado:find(string.format(L.LEGACY_COST, 3), 1, true))
assert(metaLegado:find(string.format(L.LEGACY_PREV_POINTS, 5), 1, true))
assert(blockOf(fichaLegado, L.TALENT_PREVIOUS).text == "Estudio")
assert(blockOf(fichaLegado, L.TALENT_NOTE).text == L.TALENT_INCOMPLETE)

-- Pestaña: después de Colección, con la clase del personaje por defecto y sin casilla «me falta».
NS.db.chars = { ["Tester-Realm"] = { class = 8, level = 60, fac = "A" } }
NS.charDB.talentsTab = nil
NS.UI.Main:SetTab("recipes"); NS.UI.Main:Open()
local main = NS.UI.Main
main:SetTab("talents")
local talents = main.modules.talents
assert(talents and talents.list and talents.bar)
assert(talents.bar.check == nil, "Talentos no lleva casilla de «me falta»")
assert(talents.bar:State().value == 8)
assert(talents.bar.dropdown.label.text == "Mago")
assert(keysOf(talents.list.model) == "t2003,t2005,t2002,t2001,t2004", keysOf(talents.list.model))
assert(#talents.list.model.sections == 3)
assert(talents.list.model.sections[1].title == "Arcane")
assert(talents.list.model.sections[2].title == "Fire")
assert(talents.list.model.sections[3].title == "Frost")
local fila = rowOf(talents.list.model, "t2002")
assert(fila.title == "Bola de fuego mejorada")
assert(fila.icon == "texture502")
assert(fila.meta == L.TALENT_CHANGED)
assert(fila.metaColor[1] == NS.UI.Theme.colors.talentChanged[1])
local nueva = rowOf(talents.list.model, "t2005")
assert(nueva.meta == L.TALENT_NEW)
assert(nueva.metaColor[1] == NS.UI.Theme.colors.talentNew[1])
assert(rowOf(talents.list.model, "t2003").metaColor == nil)

-- La ficha se pinta al elegir una fila.
talents.list:SetModel(talents.list.model)
assert(rowOf(talents.list.model, "t2002") ~= nil)
assert(main:IsShown())

-- Desplegable: Legado, y luego otra clase; se recuerda por personaje.
talents.bar.dropdown:Choose({ value = "legacy", text = L.TALENT_LEGACY })
assert(NS.charDB.talentsTab.class == "legacy")
assert(keysOf(talents.list.model) == "t3001,t3002,t3003", keysOf(talents.list.model))
assert(talents.list.model.sections[1].title == "Professions")
assert(talents.list.model.sections[2].title == "Adventure")
talents.bar.dropdown:Choose({ value = 1, text = NS.UI.Common.ClassName(1) })
assert(NS.charDB.talentsTab.class == 1)
assert(keysOf(talents.list.model) == "t2011,t2010")

-- Buscador: sin coincidencias la lista muestra su estado vacío.
talents.bar.search.editBox:SetText("no existe")
talents.bar.search.editBox:RunScript("OnTextChanged", "no existe")
mock.flushTimers()
assert(talents.list.empty:IsShown())
talents.bar.search.editBox:SetText("")
talents.bar.search.editBox:RunScript("OnTextChanged", "")
mock.flushTimers()
assert(not talents.list.empty:IsShown())

-- Sin personaje se empieza por la primera clase.
NS.db.chars = {}
talents:Refresh()
assert(talents.bar:State().value == 1)
assert(#rowsOf(talents.list.model) == 2)

-- Con los datos reales la pestaña lista talentos y Legado sin errores.
NS.Data.talents, NS.Data.talentTrees = real.talents, real.talentTrees
NS.Data.legacy, NS.Data.legacyTrees = real.legacy, real.legacyTrees
talents.bar.dropdown:Choose({ value = 8, text = "Mago" })
assert(#rowsOf(talents.list.model) > 40)
assert(#talents.list.model.sections == 3)
talents.bar.dropdown:Choose({ value = "legacy", text = L.TALENT_LEGACY })
assert(#rowsOf(talents.list.model) >= 20)
assert(#talents.list.model.sections == 3)
for _, entry in ipairs(AllRounderDB.log) do assert(entry.lvl ~= "error", entry.msg) end
