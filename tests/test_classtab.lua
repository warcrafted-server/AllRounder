local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounderDev")
mock.event("ADDON_LOADED", "AllRounderDev")

local function texts(lines, kind)
    local result = {}
    for _, line in ipairs(lines or {}) do
        if not kind or line.kind == kind then result[#result + 1] = line.text end
    end
    return result
end

local function find(lines, value)
    for _, line in ipairs(lines or {}) do if line.text == value then return line end end
    return nil
end

AR.State.char.class = "MAGE"
AR.State.char.level = 12
AR.State.spells.isKnown = function(id) return id == 100 or id == 102 end
AR.State.talents.unspent = true
AR.Data.classSpells.MAGE = {
    { id = 100, lvl = 1, name = { es = "Bola de fuego", en = "Fireball" } },
    { id = 102, lvl = 6, name = { es = "Rayo", en = "Bolt" } },
    { id = 103, lvl = 20, name = { es = "Nova", en = "Frost Nova" } },
}
local fire = { key = "fire", name = { es = "Fuego", en = "Fire" }, context = "subida", rotation = {
    { role = "dps", target = "uno", phase = "prioridad", steps = { { id = 100, also = { 102, 104 } }, { id = 103 } } },
    { role = "dps", target = "uno", phase = "prioridad", steps = { { id = 100, also = { 102, 104 } }, { id = 103 } } },
    { role = "dps", target = "varios", phase = "prioridad", steps = { { id = 102, note = "remate" }, { id = 104 } } },
}, talents = {
    { lvl = 10, node = 1, rank = 1, name = { es = "Talento", en = "Talent" } },
    { lvl = 11, node = 1, rank = 2, name = { es = "Talento", en = "Talent" } },
    { lvl = 12, node = 1, rank = 3, name = { es = "Talento", en = "Talent" } },
    { lvl = 13, node = 2, rank = 1, name = { es = "Otro", en = "Other" } },
    { lvl = 14, node = 3, rank = 1, name = { es = "Solo", en = "Solo" } },
}, stats = { "hit", "crit", "stamina", "haste" }, statsContext = "mazmorra" }
local frost = { key = "frost", name = { es = "Escarcha", en = "Frost" }, context = "subida", rotation = {
    { role = "dps", target = "uno", phase = "prioridad", steps = { { id = 100 } } },
}, talents = fire.talents, stats = fire.stats, statsContext = "mazmorra" }
AR.Data.classGuides.MAGE = { specs = { fire, frost }, spells = {
    [100] = { es = "Bola de fuego", en = "Fireball" }, [102] = { es = "Rayo", en = "Bolt" },
    [103] = { es = "Nova", en = "Frost Nova" }, [104] = { es = "Otro", en = "Other" },
} }
AR.Data.trainers.MAGE = { 42 }
AR.Engine.Providers.TrainableSpells = function(_, _, level)
    if level == 14 then return { { id = 200, lvl = 14, cost = 7, name = { es = "Rayo", en = "Bolt" } } } end
    if not level then return { { id = 103, lvl = 12, rank = 2, cost = 50, name = { es = "Nova", en = "Frost Nova" } } } end
    return {}
end
AR.Engine.Providers.Money = function(cost) return tostring(cost) end
AR.Engine.Providers.NpcLocation = function() return { mapID = 1, x = 0.2, y = 0.3 } end
AR.Engine.Providers.ClassQuests = function()
    return { { id = "classquest:1", titleText = "Class quest", reasons = { { "CLASS_WHY" } }, level = { min = 20 }, location = { mapID = 1, x = 0.4, y = 0.5 } } }
end
AR.Data.quests = {}
AR.State.quests.inLog = {}

AR.UI.Toggle()
AR.UI.Main:SetTab("class")
local tab = AR.UI.Main.modules.class
assert(tab.root, "pestaña construida")
-- Main envuelve Refresh en safeCall y se tragaría un error de dibujo: aquí se llama directo.
local function refresh()
    local ok, err = pcall(tab.Refresh, tab)
    assert(ok, tostring(err))
end
refresh()
assert(tab.ctx.spec.key == "frost", "sin rama guardada, la preferida de la clase")
AllRounderCharDB.spec = "fire"
refresh()
assert(tab.groups[1].key == "guide" and tab.groups[1].title == string.format(AR.L.CLASS_GUIDE, "Fire"))
assert(tab.list.summary.lines[1].text == AR.L.CLASS_UNSPENT, "aviso de talentos en el resumen")
assert(tab.list.selectedKey == "class:rotation:1", "elige la primera fila")
assert(#tab.list.entries.used > 0, "el detalle se dibuja")

-- Rotación: las dos listas iguales salen una vez; lo que conoces numerado y lo demás en «Más adelante».
assert(tab:Row("class:rotation:2") == nil, "lista repetida")
local rotation = tab:Row("class:rotation:1").detail()
local known = rotation.lines[2]
assert(known.kind == "entry" and known.text == "1. Fireball" and known.sub == string.format(AR.L.CLASS_WITH, "Bolt"), known.text)
assert(find(rotation.lines, AR.L.CLS_ROTATION_LATER).kind == "head")
local nova = find(rotation.lines, "Frost Nova")
assert(nova.dim and nova.meta == string.format(AR.L.CLS_AT_LEVEL, 20))
local aoe = tab:Row("class:rotation:3").detail()
assert(aoe.lines[2].text == "1. Bolt" and aoe.lines[2].sub == AR.L.CLASS_NOTE_REMATE)
assert(find(aoe.lines, "Other").meta == AR.L.CLS_TALENT_OR_QUEST, "sin nivel de instructor: talento o misión")

-- Talentos: lo que deberías llevar y los siguientes puntos.
local talents = tab:Row("class:talents").detail()
assert(talents.lines[1].text == AR.L.CLASS_UNSPENT)
assert(talents.subtitle == string.format(AR.L.CLASS_TALENT_NEXT, 13, "Other", 1))
local current = find(talents.lines, "Talent")
assert(current.meta == string.format(AR.L.CLS_RANK_OF, 3, 3))
assert(find(talents.lines, "Other").meta == string.format(AR.L.CLASS_LEVEL, 13))
assert(tab:Row("class:talents").meta == "!")

-- Estadísticas.
local stats = tab:Row("class:stats").detail()
assert(stats.subtitle == "Hit > Critical strike > Stamina", stats.subtitle)
assert(stats.lines[2].text == "1. Hit")

-- Instructor: sin lista de la guía, lo que no está en la rotación queda «sin indicación».
local trainer = tab:Row("class:trainer").detail()
assert(trainer.title == AR.L.CLS_TRAIN_NOW)
assert(trainer.lines[1].text == AR.L.CLS_TRAIN_LEARN .. " (1) · 50", trainer.lines[1].text)
assert(trainer.lines[2].text == "Frost Nova" .. string.format(AR.L.CLASS_RANK, 2) and trainer.lines[2].sub == AR.L.CLASS_IN_ROTATION)
assert(find(trainer.lines, AR.L.CLS_TRAIN_NO_LIST), "avisa de que la guía no dice qué saltarse")
assert(find(trainer.lines, string.format(AR.L.CLS_TRAIN_COST, "50")), "coste de lo recomendado")
local mark
AR.Waypoint.Mark = function(_, destination, opts) mark = { destination = destination, opts = opts } end
trainer.buttons[1].onClick()
assert(mark.destination.mapID == 1 and mark.opts.openMap == true)
assert(tab.list.summary.lines[2].text == string.format(AR.L.CLS_SUMMARY_TRAIN, 1, "50", 0), tab.list.summary.lines[2].text)

-- Próximos niveles con hechizos del instructor.
local level14 = tab:Row("class:level:14")
assert(level14 and level14.meta == string.format(AR.L.CLS_TRAIN_OF, 1, 1), level14 and level14.meta)
assert(tab:Row("class:level:13") == nil, "sin hechizos no hay fila")

-- Plan de oro: montura a 40 primero, la doble especialización según la clase y lo imprescindible del instructor.
_G.GetMoney = function() return 600000 end
refresh()
local goldRow = tab:Row("class:gold")
assert(goldRow and goldRow.meta == string.format(AR.L.CLASS_LEVEL, 40), "fila del plan de oro")
assert(tab.groups[2].rows[1].key == "class:gold", "el plan va primero en el instructor")
local gold = goldRow.detail()
assert(gold.lines[1].text == string.format(AR.L.CLS_GOLD_HAVE, "600000"))
assert(gold.lines[2].text == string.format(AR.L.CLS_GOLD_UNTIL, 40))
assert(gold.lines[3].text == "1. " .. AR.L.CLS_GOLD_RIDING40 and gold.lines[3].meta == "1000000" and gold.lines[3].spell == 33388)
assert(gold.lines[4].text == AR.L.CLS_GOLD_DUAL and gold.lines[4].dim, "el mago no necesita doble especialización")
assert(gold.lines[5].text == "2. " .. string.format(AR.L.CLS_GOLD_TRAIN, 2) and gold.lines[5].meta == "57", gold.lines[5].text)
assert(gold.lines[6].text == string.format(AR.L.CLS_GOLD_TOTAL, "1000057") .. ".\n" .. string.format(AR.L.CLS_GOLD_MISSING, "400057"), gold.lines[6].text)
assert(gold.lines[7].text == string.format(AR.L.CLS_GOLD_UNTIL, 60))
assert(gold.lines[8].meta == "10000000", "el hito de 60 no vuelve a contar el instructor hasta 40")
AR.State.char.class = "PALADIN"
AR.Data.classSpells.PALADIN = {}
refresh()
gold = tab:Row("class:gold").detail()
assert(gold.lines[3].text == "1. " .. AR.L.CLS_GOLD_DUAL, "paladín: doble especialización antes que la montura gratis")
assert(gold.lines[4].text == "2. " .. AR.L.CLS_GOLD_CLASS_MOUNT and gold.lines[4].meta == AR.L.CLS_GOLD_FREE)
AR.State.char.class = "MAGE"
_G.GetMoney = nil
refresh()

-- Consumibles: el mejor de cada tipo para tu nivel y el siguiente si llega en menos de diez niveles.
fire.consumables = { { i = 1, c = "food", l = 5 }, { i = 2, c = "food", l = 10 }, { i = 3, c = "food", l = 20 },
    { i = 4, c = "potion", l = 40 }, { i = 5, c = "elixir", l = 12, r = true } }
AR.Data.classGuides.MAGE.items = { [2] = { es = "Pescado", en = "Fish" } }
refresh()
local consRow = tab:Row("class:consumables")
assert(consRow and consRow.meta == "2", "dos tipos para tu nivel")
local cons = consRow.detail()
assert(cons.lines[1].text == AR.L.CLS_CONS_NOW and cons.lines[2].text == "Fish" and cons.lines[2].item == 2)
assert(cons.lines[2].sub == AR.L.CLS_CONS_FOOD and cons.lines[3].item == 5, "el elixir de banda vale si ya puedes usarlo")
assert(cons.lines[4].text == AR.L.CLS_CONS_NEXT and cons.lines[5].item == 3 and cons.lines[5].dim)
assert(#cons.lines == 5, "la poción de nivel 40 queda lejos")
fire.consumables = nil
refresh()

-- Misiones de clase por encima de tu nivel: en gris y sin poder marcarlas.
local quest = tab:Row("classquest:1")
assert(quest.meta == string.format(AR.L.CLASS_LEVEL, 20))
local questDetail = quest.detail()
assert(questDetail.lines[1].text == string.format(AR.L.CLS_QUEST_BLOCKED, 20))
assert(questDetail.buttons[1].enabled == false)

-- Cambiar de rama.
tab:ChangeSpec()
assert(AllRounderCharDB.spec == "frost" and tab.ctx.spec.key == "frost")
AllRounderCharDB.spec = "fire"
refresh()

-- Lista de la guía: imprescindibles, si sobra oro, para subir solo y lo que se puede saltar.
AR.Engine.Providers.TrainableSpells = function(_, _, level)
    if level then return {} end
    return {
        { id = 200, lvl = 4, cost = 10, name = { es = "Opcional", en = "Optional Spell" } },
        { id = 201, lvl = 3, cost = 20, name = { es = "Imprescindible", en = "Must Spell" } },
        { id = 202, lvl = 2, cost = 30, name = { es = "Rotación", en = "Rotation Spell" } },
        { id = 203, lvl = 5, cost = 40, name = { es = "Solitario", en = "Solo Spell" } },
        { id = 204, lvl = 1, cost = 5, name = { es = "Otra", en = "Other Spell" } },
    }
end
fire.rotation = { { role = "dps", target = "uno", phase = "prioridad", steps = { { id = 202 } } } }
fire.train = { must = { 201 }, optional = { 200 }, solo = { 203 } }
local spells = AR.Data.classGuides.MAGE.spells
spells[200] = { es = "Opcional", en = "Optional Spell" }
spells[201] = { es = "Imprescindible", en = "Must Spell" }
spells[202] = { es = "Rotación", en = "Rotation Spell" }
spells[203] = { es = "Solitario", en = "Solo Spell" }
refresh()
trainer = tab:Row("class:trainer").detail()
local heads = texts(trainer.lines, "head")
assert(heads[1] == AR.L.CLS_TRAIN_LEARN .. " (3) · 90" and heads[2] == AR.L.CLS_TRAIN_IF_GOLD .. " (1) · 10"
    and heads[3] == AR.L.CLS_TRAIN_SKIPPABLE .. " (1) · 5", table.concat(heads, " | "))
local entries = texts(trainer.lines, "entry")
assert(entries[1] == "Rotation Spell" and entries[2] == "Must Spell" and entries[3] == "Solo Spell", table.concat(entries, ", "))
assert(entries[4] == "Optional Spell" and entries[5] == "Other Spell")
assert(find(trainer.lines, "Must Spell").sub == AR.L.CLS_TRAIN_MUST)
assert(find(trainer.lines, "Solo Spell").sub == AR.L.CLASS_TRAIN_SOLO)
assert(find(trainer.lines, "Other Spell").dim == true and find(trainer.lines, "Other Spell").sub == AR.L.CLS_TRAIN_SKIP)
assert(find(trainer.lines, string.format(AR.L.CLS_TRAIN_COST, "90") .. "\n" .. string.format(AR.L.CLS_TRAIN_SAVE, "15")))
assert(find(trainer.lines, AR.L.CLS_TRAIN_NO_LIST) == nil)
-- La ficha de Ahora enseña el mismo reparto.
local forNow = texts(AR.UI.TrainLines(AR.Engine.Providers.TrainableSpells(AR.Data, AR.State)), "head")
assert(forNow[1] == heads[1] and forNow[3] == heads[3])
assert(type(AR.UI.CampLines) == "function")
assert(AR.UI.TrainAdvice(0, "Hechizo ajeno") == nil, "lo que no es de tu clase no se salta")
assert(tab.list.summary.lines[2].text == string.format(AR.L.CLS_SUMMARY_TRAIN, 3, "90", 2), tab.list.summary.lines[2].text)

-- Consejos: por nivel, solo con el hechizo conocido y del más nuevo al más viejo; el ajuste los quita.
AR.State.spells.isKnown = function(id) return id == 102 or id == 104 end
fire.tips = {
    { lvl = 1, text = { es = "Uno", en = "One" } },
    { lvl = 8, spell = 102, text = { es = "Dos", en = "Two" } },
    { lvl = 8, spell = 103, text = { es = "Tres", en = "Three" } },
    { lvl = 12, text = { es = "Cinco", en = "Five" } },
    { lvl = 20, text = { es = "Seis", en = "Six" } },
}
refresh()
local tips = tab:Row("class:tips").detail()
assert(table.concat(texts(tips.lines), "|") == "• Five|• Two|• One", table.concat(texts(tips.lines), "|"))
assert(tips.lines[1].color[1] == 1 and tips.lines[1].color[2] == 0.82, "el de tu nivel, en dorado")
AR.Settings:Set("class.tips", false)
assert(tab:Row("class:tips") == nil, "sin consejos con el ajuste desactivado")
AR.Settings:Set("class.tips", true)

-- Campamento: pícaro de combate con Desuello y el buffo que no se acumula puesto.
AR.State.char.class = "ROGUE"
AR.State.char.level = 20
AllRounderCharDB.spec = "combat"
AR.State.professions = { { name = "Skinning", skillLine = 393 } }
AR.State.auras = { { spellId = 17007, name = "Leader of the Pack" } }
C_Spell.GetSpellName = function(id) if id == 17007 then return "Leader of the Pack" end end
refresh()
assert(tab.groups[3] and tab.groups[3].key == "camp", "el campamento va tras guía e instructor")
local camp = tab:Row("class:camp").detail()
local chair = AR.Data.campFeatures[279979]
local first = camp.lines[3]
assert(first.text == "1. " .. AR.Data:Name({ name = chair.buff }), first.text)
assert(first.meta == AR.Data:Name(chair) and first.item == 279979)
assert(first.sub:find(AR.L.CLASS_CAMP_PLACE, 1, true) and first.sub:find(string.format(AR.L.CLASS_CAMP_STACKS, "Leader of the Pack"), 1, true), first.sub)

-- Druida restauración: el Laúd encantado va aparte, sin número y en gris.
AR.State.char.class = "DRUID"
AllRounderCharDB.spec = "restoration"
AR.State.professions, AR.State.auras = {}, {}
refresh()
camp = tab:Row("class:camp").detail()
local lute = AR.Data:Name({ name = AR.Data.campFeatures[279976].buff })
assert(find(camp.lines, AR.L.CLS_CAMP_AVOID), "sección de las que no convienen")
assert(find(camp.lines, lute).dim == true, "sin número y en gris")
AR.State.char.level = 4
refresh()
assert(tab:Row("class:camp") == nil, "por debajo del nivel 5 no sale")

-- Rangos de curación: con rama de curación, nivel 20 o más y el ajuste activo.
AR.State.char.class = "PRIEST"
AR.State.char.level = 60
AllRounderCharDB.spec = "holy"
AR.Data.classGuides.PRIEST = { specs = { { key = "holy", name = { es = "Sagrado", en = "Holy" }, context = "subida",
    rotation = { { role = "curacion", target = "uno", phase = "prioridad", steps = {} } } } }, spells = {} }
AR.Data.classSpells.PRIEST = {
    { id = 1000, lvl = 1, rank = 1, name = { en = "Lesser Heal" } },
    { id = 1001, lvl = 43, rank = 2, name = { en = "Lesser Heal" } },
    { id = 1004, lvl = 58, rank = 1, name = { en = "Greater Heal" } },
}
AR.State.spells.isKnown = function(id) return id >= 1000 and id <= 1004 end
refresh()
local ranks = tab:Row("class:ranks").detail()
assert(ranks.subtitle == string.format(AR.L.CLASS_RANKS_BELOW, 1), ranks.subtitle)
assert(ranks.lines[1].text == "Lesser Heal" and ranks.lines[2].meta == "10%" and ranks.lines[2].sub == AR.L.CLASS_RANKS_LOW)
assert(ranks.lines[3].meta == "100%" and ranks.lines[3].metaColor[2] == 1)
AR.Settings:Set("class.ranks", false)
assert(tab:Row("class:ranks") == nil, "el ajuste quita la fila")
AR.Settings:Set("class.ranks", true)

-- Un talento repartido en dos tandas sale una vez, con el rango que toca y el final.
do
    local char, guides = AR.State.char, AR.Data.classGuides.MAGE
    AR.State.char = { class = "MAGE", level = 13 }
    AllRounderCharDB.spec = "fire"
    AR.Data.classGuides.MAGE = { specs = { { key = "fire", rotation = {}, stats = {}, talents = {
        { lvl = 10, node = 1, rank = 1, name = { es = "Uno", en = "One" } },
        { lvl = 11, node = 2, rank = 1, name = { es = "Dos", en = "Two" } },
        { lvl = 12, node = 1, rank = 2, name = { es = "Uno", en = "One" } },
        { lvl = 14, node = 1, rank = 3, name = { es = "Uno", en = "One" } },
    } } }, spells = {} }
    refresh()
    local seen = {}
    for _, line in ipairs(tab:Row("class:talents").detail().lines) do
        if line.meta and line.meta:find("/") then seen[#seen + 1] = line.text .. " " .. line.meta end
    end
    assert(table.concat(seen, "|") == "One rank 2/3|Two rank 1/1", table.concat(seen, "|"))
    AR.State.char, AR.Data.classGuides.MAGE = char, guides
end

-- «desde» y «hasta» eligen la lista del tramo de nivel.
AR.State.char.class, AllRounderCharDB.spec = "MAGE", "frost"
AR.State.spells.isKnown = function() return true end
AR.Data.classGuides.MAGE = { specs = { { key = "frost", context = "subida", rotation = {
    { role = "dps", target = "uno", phase = "prioridad", hasta = 40, steps = { { id = 102 } } },
    { role = "dps", target = "uno", phase = "prioridad", desde = 41, steps = { { id = 103 } } },
} } }, spells = { [102] = { es = "Rayo", en = "Bolt" }, [103] = { es = "Nova", en = "Frost Nova" } } }
for level, expected in pairs({ [40] = { "class:rotation:1", "1. Bolt" }, [41] = { "class:rotation:2", "1. Frost Nova" } }) do
    AR.State.char.level = level
    refresh()
    local row = tab:Row(expected[1])
    assert(row and row.detail().lines[2].text == expected[2], level)
end

-- Sin guía quedan instructor y misiones; sin clase, el aviso.
AR.Data.classGuides.MAGE = nil
refresh()
assert(tab.groups[1].key == "trainer", "sin guía: primero el instructor")
AR.State.char.class = nil
refresh()
assert(#tab.groups == 0 and tab.list.empty:IsShown())
