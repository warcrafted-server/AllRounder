local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounderDev")
mock.event("ADDON_LOADED", "AllRounderDev")

local realDungeons = AR.Data.dungeons

local doneQuests = { [99001] = true }
C_QuestLog.IsQuestFlaggedCompleted = function(questID) return doneQuests[questID] == true end

local requested = {}
local items = {
    [98001] = { "Espada azul", 3 },
    [98002] = { "Cota epica", 4 },
    [98003] = { "Anillo verde", 2 },
    [98005] = { "Botin comun azul", 3 },
    [98006] = { "Botin raro azul", 3 },
    [98007] = { "Otro azul", 3 },
}
C_Item.GetItemInfo = function(itemID)
    local item = items[itemID]
    if not item then return nil end
    return item[1], "|Hitem:" .. tostring(itemID) .. "|h", item[2]
end
C_Item.RequestLoadItemDataByID = function(itemID) requested[#requested + 1] = itemID end

local function rowsOf(sections)
    local rows = {}
    for _, section in ipairs(sections or {}) do
        for _, row in ipairs(section.rows or {}) do rows[row.key] = row end
    end
    return rows
end

local function sectionByTitle(model, title)
    for _, section in ipairs(model.sections or {}) do
        if section.title == title then return section end
    end
end

local function rowKeys(section)
    local keys = {}
    for _, row in ipairs(section and section.rows or {}) do keys[#keys + 1] = row.key end
    return table.concat(keys, ",")
end

-- Personaje de prueba: cazador humano de nivel 20.
AR.State.char.level, AR.State.char.raceID = 20, 1
AR.State.char.class, AR.State.char.faction = "HUNTER", "Alliance"
AR.State.quests.inLog = { [99002] = { title = "En registro", level = 18 } }

AR.Data.zones[99001] = { name = { es = "Zona Alianza", en = "Zona Alianza" }, min = 1, max = 60, faction = "Alliance" }
AR.Data.zones[99002] = { name = { es = "Zona Horda", en = "Zona Horda" }, min = 1, max = 60, faction = "Horde" }
AR.Data.zones[99003] = { name = { es = "Zona Neutra", en = "Zona Neutra" }, min = 1, max = 60 }

AR.Data.npcs[98050] = { name = { es = "Dador", en = "Dador" }, pos = { { m = 99001, x = 0.3, y = 0.3 } } }
AR.Data.npcs[98060] = { name = { es = "Sin ruta", en = "Sin ruta" } }
AR.Data.npcs[98011] = { name = { es = "Jefe Azul", en = "Jefe Azul" } }
AR.Data.npcs[98012] = { name = { es = "Jefe sin botin", en = "Jefe sin botin" } }
AR.Data.npcs[98013] = { name = { es = "Jefe Compartido", en = "Jefe Compartido" } }
AR.Data.bossLoot[98011] = { items = { 98001, 98007, 98002, 98003, 98004 }, pct = { [98002] = 10, [98003] = 80 } }
AR.Data.bossLoot[98013] = { items = { 98001, 98005, 98006 }, pct = { [98005] = 10, [98006] = 50 } }

AR.Data.quests[99001] = { name = { es = "Hecha", en = "Hecha" }, lvl = 18, req = 18, races = { 1 }, classes = { "HUNTER" } }
AR.Data.quests[99002] = { name = { es = "En registro", en = "En registro" }, lvl = 18, req = 18 }
AR.Data.quests[99003] = { name = { es = "Disponible", en = "Disponible" }, lvl = 18, req = 18, giver = { 98050 } }
AR.Data.quests[99004] = { name = { es = "Nivel alto", en = "Nivel alto" }, lvl = 25, req = 25 }
AR.Data.quests[99005] = { name = { es = "Con previa", en = "Con previa" }, lvl = 18, req = 18, prev = { 99006 } }
AR.Data.quests[99006] = { name = { es = "Previa", en = "Previa" }, lvl = 10 }
AR.Data.quests[99007] = { name = { es = "Otra raza", en = "Otra raza" }, lvl = 18, req = 18, races = { 2 } }
AR.Data.quests[99008] = { name = { es = "Otra clase", en = "Otra clase" }, lvl = 18, req = 18, classes = { "MAGE" } }
AR.Data.quests[99009] = { name = { es = "Con previa cualquiera", en = "Con previa cualquiera" }, lvl = 18, req = 18, prevAny = { 99006 } }
AR.Data.quests[99010] = { name = { es = "Sin nivel", en = "Sin nivel" } }
AR.Data.quests[99011] = { name = { es = "Con previa sin datos", en = "Con previa sin datos" }, lvl = 20, req = 18, prev = { 99999 } }
AR.Data.quests[99012] = { name = { es = "Sin ubicación", en = "Sin ubicación" }, lvl = 18, req = 18, giver = { 98060 } }
-- Variante de bando con el mismo nombre visible, pero bloqueada por nivel.
AR.Data.quests[99013] = { name = { es = "Disponible", en = "Disponible" }, lvl = 18, req = 25 }
-- Otra variante disponible con el mismo nombre: no debe sumar dos veces al recuento.
AR.Data.quests[99014] = { name = { es = "Sin ubicación", en = "Sin ubicación" }, lvl = 18, req = 18 }

local fakeDungeons = {}
fakeDungeons[98001] = {
    name = { es = "Mazmorra Cerca", en = "Mazmorra Cerca" }, kind = "dungeon", min = 18,
    range = { min = 18, max = 24 }, entry = { m = 99001, x = 0.4, y = 0.5 },
    bosses = { 98011, 98013, 98012 },
    quests = { 99001, 99002, 99003, 99004, 99005, 99007, 99008, 99009 },
}
fakeDungeons[98002] = {
    name = { es = "Mazmorra Zona Horda", en = "Mazmorra Zona Horda" }, kind = "dungeon", min = 18,
    range = { min = 18, max = 24 }, entry = { m = 99002, x = 0.1, y = 0.1 },
}
fakeDungeons[98003] = {
    name = { es = "Mazmorra Superada", en = "Mazmorra Superada" }, kind = "dungeon", min = 1,
    range = { min = 8, max = 12 }, entry = { m = 99001, x = 0.2, y = 0.2 },
}
fakeDungeons[98004] = { name = { es = "Sin Rango", en = "Sin Rango" }, kind = "dungeon", min = 10 }
fakeDungeons[98005] = { name = { es = "Mazmorra 25", en = "Mazmorra 25" }, kind = "dungeon", min = 25, range = { min = 25, max = 31 } }
fakeDungeons[98006] = { name = { es = "Mazmorra 24", en = "Mazmorra 24" }, kind = "dungeon", min = 24, range = { min = 24, max = 30 } }
fakeDungeons[98007] = { name = { es = "Mazmorra 26", en = "Mazmorra 26" }, kind = "dungeon", min = 26, range = { min = 26, max = 32 } }
fakeDungeons[98008] = { name = { es = "Mazmorra 27", en = "Mazmorra 27" }, kind = "dungeon", min = 27, range = { min = 27, max = 33 } }
fakeDungeons[98009] = {
    name = { es = "Mazmorra Orgrimmar", en = "Mazmorra Orgrimmar" }, kind = "dungeon", min = 18,
    range = { min = 18, max = 24 }, entry = { m = 1454, x = 0.5, y = 0.5 },
}
fakeDungeons[98010] = { name = { es = "Mazmorra 28", en = "Mazmorra 28" }, kind = "dungeon", min = 28, range = { min = 28, max = 34 } }
fakeDungeons[98012] = { name = { es = "Alfa 25", en = "Alfa 25" }, kind = "dungeon", min = 25, range = { min = 25, max = 31 } }
fakeDungeons[98014] = {
    name = { es = "Mazmorra Ventormenta", en = "Mazmorra Ventormenta" }, kind = "dungeon", min = 18,
    range = { min = 18, max = 24 }, entry = { m = 1453, x = 0.5, y = 0.5 },
}
fakeDungeons[98020] = {
    name = { es = "Banda Cercana", en = "Banda Cercana" }, kind = "raid", min = 18,
    range = { min = 18, max = 22 }, entry = { m = 99003, x = 0.5, y = 0.5 },
}
fakeDungeons[98021] = { name = { es = "Banda Lejana", en = "Banda Lejana" }, kind = "raid", min = 30, range = { min = 30, max = 35 } }
fakeDungeons[98022] = { name = { es = "Banda Justa", en = "Banda Justa" }, kind = "raid", min = 24, range = { min = 24, max = 30 } }
fakeDungeons[98030] = {
    name = { es = "Mazmorra de un nivel", en = "Mazmorra de un nivel" }, kind = "dungeon", min = 20,
    range = { min = 20, max = 20 }, entry = { m = 99001, x = 0.6, y = 0.6 }, quests = { 99012, 99003, 99011, 99013, 99014 },
}
fakeDungeons[98040] = {
    name = { es = "Mazmorra sin nivel", en = "Mazmorra sin nivel" }, kind = "dungeon", min = 20,
    range = { min = 20, max = 20 }, entry = { m = 99001, x = 0.7, y = 0.7 }, quests = { 99010 },
}
AR.Data.dungeons = fakeDungeons

AR.UI.Toggle()
AR.UI.Main:SetTab("dungeons")
local module = AR.UI.Main.modules.dungeons
local list = module.list
local model = list.model

local function detailOf(row)
    if type(row.detail) == "function" then return row.detail() end
    return row.detail
end

local function sectionKeys(m)
    local keys = {}
    for _, section in ipairs(m.sections or {}) do keys[#keys + 1] = section.key end
    return table.concat(keys, ",")
end

-- Una sección por mazmorra: las de tu nivel abiertas, las 4 siguientes plegadas y en gris, las bandas y,
-- al final, las de nivel inferior.
assert(sectionKeys(model) == "dungeon:98001,dungeon:98014,dungeon:98002,dungeon:98030,dungeon:98040,"
    .. "dungeon:98006,dungeon:98012,dungeon:98005,dungeon:98007,dungeon:98020,dungeon:98022,dungeon:98003", sectionKeys(model))
local sections = {}
for _, section in ipairs(model.sections) do sections[section.key] = section end
assert(sections["dungeon:98009"] == nil, "la entrada en una capital de la otra facción la descarta")
assert(sections["dungeon:98004"] == nil, "sin rango no sale")
assert(sections["dungeon:98003"].collapsed == true and sections["dungeon:98003"].color[1] == 0.5, "la superada, plegada y en gris")
assert(sections["dungeon:98001"].collapsed == false and sections["dungeon:98006"].collapsed == true)
assert(sections["dungeon:98006"].color == nil or sections["dungeon:98006"].color[1] == 0.5, "las siguientes, en gris")
assert(sections["dungeon:98001"].title == "Mazmorra Cerca" and sections["dungeon:98001"].count == string.format(AR.L.DUNGEON_LEVELS_SHORT, 18, 24))
assert(rowKeys(sections["dungeon:98001"]) == "dungeon:98001:summary,dungeon:98001:boss:98011,dungeon:98001:boss:98013,"
    .. "dungeon:98001:boss:98012,dungeon:98001:quest:99002,dungeon:98001:quest:99003,"
    .. "dungeon:98001:quest:99004,dungeon:98001:quest:99005,dungeon:98001:quest:99009,dungeon:98001:quests,dungeon:98001:loot", rowKeys(sections["dungeon:98001"]))

local rows = rowsOf(model.sections)
-- Resumen: modelo del último jefe junto al mapa de la entrada con la entrada y los dadores de esa zona.
local summary = detailOf(rows["dungeon:98001:summary"])
assert(summary.title == "Mazmorra Cerca" and summary.subtitle == string.format(AR.L.DUNGEON_LEVELS, 18, 24) .. " · Zona Alianza")
local scene = summary.blocks[1].scene
assert(scene.npc == 98012 and scene.map == 99001 and #scene.pins == 2 and scene.pins[2].kind == "giver")
assert(summary.blocks[1].text == string.format(AR.L.DUNGEON_LEVEL_TEXT, 18, 24, 18))
assert(summary.blocks[2].label == AR.L.DUNGEON_BOSSES_BLOCK and #summary.blocks[2].cards == 3)
assert(summary.blocks[2].cards[1].text == string.format(AR.L.DUNGEON_BOSS_N, 1, "Jefe Azul"))
assert(summary.blocks[3].text == string.format(AR.L.DUNGEON_QUESTS_COUNT, 2))
assert(#summary.buttons == 2 and summary.buttons[1].text == AR.L.DUNGEON_ENTRY and summary.buttons[1].primary == true)
local marked
AR.Waypoint.Mark = function(_, destination, opts) marked = { destination = destination, opts = opts } end
summary.buttons[1].onClick()
assert(marked and marked.destination.mapID == 99001 and marked.destination.x == 0.4 and marked.opts.openMap == true)
marked = nil
summary.buttons[2].onClick()
assert(marked and marked.destination.x == 0.3 and marked.destination.title == "Disponible")

-- Ficha de una misión: dador con su modelo y mapa (con la entrada si está en la misma zona), estado,
-- previas, qué pide, recompensas y botones «Ir al dador» y «Entrada».
AR.Data.quests[99003].rewards, AR.Data.quests[99003].choice = { 98001 }, { 98002, 98003 }
AR.Data.objectives = AR.Data.objectives or {}
AR.Data.objectives[99003] = { k = { 98011 }, i = { { id = 98004 } } }
local questCard = detailOf(rows["dungeon:98001:quest:99003"])
assert(questCard.title == "Disponible" and questCard.subtitle:find(AR.L.DUNGEON_STATUS_AVAILABLE, 1, true))
local giverBlock = questCard.blocks[1]
assert(giverBlock.label == string.format(AR.L.DUNGEON_QUEST_GIVER, "Dador") and giverBlock.scene.npc == 98050)
assert(giverBlock.scene.map == 99001 and #giverBlock.scene.pins == 2 and giverBlock.scene.pins[2].kind == "entrance")
local labels = {}
for _, block in ipairs(questCard.blocks) do labels[#labels + 1] = block.label or "" end
assert(table.concat(labels, "|"):find(AR.L.DUNGEON_QUEST_KILL .. "|" .. AR.L.DUNGEON_QUEST_ITEMS .. "|"
    .. AR.L.DUNGEON_REWARDS .. "|" .. AR.L.DUNGEON_QUEST_CHOICE, 1, true), table.concat(labels, "|"))
assert(questCard.buttons[1].text == AR.L.DUNGEON_QUEST_GO and questCard.buttons[1].primary == true)
assert(questCard.buttons[2].text == AR.L.DUNGEON_ENTRY and not questCard.buttons[2].primary)
local chained = detailOf(rows["dungeon:98001:quest:99005"])
assert(chained.blocks[2].label == AR.L.DUNGEON_QUEST_CHAIN and chained.blocks[2].cards[1].text == "Previa")
AR.Data.quests[99003].rewards, AR.Data.quests[99003].choice, AR.Data.objectives[99003] = nil, nil, nil

-- Franja de niveles de la guía: barra con tu nivel y su nombre.
fakeDungeons[98001].levels = { hard = 14, medium = 17, at = 19, easy = 24 }
summary = detailOf(rows["dungeon:98001:summary"])
assert(summary.blocks[1].bars[1].label == string.format(AR.L.DUNGEON_BAND_YOU, 20, AR.L.DUNGEON_BAND_AT))
assert(summary.blocks[1].bars[1].value == 6 and summary.blocks[1].bars[1].max == 10)
assert(summary.blocks[1].text == string.format(AR.L.DUNGEON_ENTER, 18))
fakeDungeons[98001].levels = nil

-- Jefe: modelo, consejo y botín verde o mejor sin los genéricos, por calidad y probabilidad.
AR.Data.bossTips = { [98011] = { tip = { es = "Interrumpe.", en = "Interrupt." } } }
local boss = detailOf(rows["dungeon:98001:boss:98011"])
assert(boss.title == "Jefe Azul" and boss.blocks[1].scene.npc == 98011)
assert(boss.subtitle == "Mazmorra Cerca · " .. string.format(AR.L.DUNGEON_BOSS_OF, 1, 3))
assert(boss.blocks[2].label == AR.L.DUNGEON_TIP and boss.blocks[2].text == AR.Data:Name({ name = AR.Data.bossTips[98011].tip }))
local loot = boss.blocks[3].cards
assert(boss.blocks[3].label == AR.L.DUNGEON_LOOT and #loot == 3)
assert(loot[1].item == 98002 and loot[1].meta == string.format(AR.L.DUNGEON_LOOT_META, "10") and loot[1].color[1] == 0.64)
assert(loot[2].item == 98007 and loot[2].meta == nil and loot[2].bar == nil)
assert(loot[3].item == 98003 and loot[3].bar.value == 80)
local shared = detailOf(rows["dungeon:98001:boss:98013"]).blocks[2].cards
assert(shared[1].item == 98006 and shared[2].item == 98005, "los porcentajes van de mayor a menor")
local asked = {}
for _, itemID in ipairs(requested) do asked[itemID] = true end
assert(asked[98004], "se pide el objeto sin datos y se omite")
assert(not asked[98001], "el objeto compartido por varios jefes no se llega a pedir")

-- Misiones: estado y orden (registro, disponibles, bloqueadas y hechas), solo de tu raza y clase.
local quests = detailOf(rows["dungeon:98001:quests"])
local cards = quests.blocks[1].cards
assert(quests.blocks[1].label == AR.L.DUNGEON_QUESTS_BLOCK and #cards == 6, "solo las de tu raza y clase")
assert(cards[1].text == "En registro" and cards[1].sub == AR.L.DUNGEON_QUEST_IN_LOG)
assert(cards[2].text == "Disponible" and cards[2].sub == string.format(AR.L.DUNGEON_QUEST_GIVER, "Dador") and cards[2].onClick)
assert(cards[3].text == "Nivel alto" and cards[3].sub == string.format(AR.L.DUNGEON_QUEST_REQ, 25) and cards[3].dim == true)
assert(cards[4].sub == string.format(AR.L.DUNGEON_QUEST_BEFORE, "Previa"))
assert(cards[5].sub == string.format(AR.L.DUNGEON_QUEST_BEFORE, "Previa"))
assert(cards[6].text == "Hecha" and cards[6].dim == true)
assert(rows["dungeon:98001:quests"].meta == "2")
-- Variantes con el mismo nombre: una sola, la de mejor estado; la previa sin datos no muestra su id.
local single = detailOf(rows["dungeon:98030:quests"]).blocks[1].cards
assert(#single == 3)
local duplicates = 0
for _, card in ipairs(single) do
    if card.text == "Disponible" then
        duplicates = duplicates + 1
        assert(card.sub == string.format(AR.L.DUNGEON_QUEST_GIVER, "Dador"))
    end
end
assert(duplicates == 1)
assert(single[3].sub == AR.L.DUNGEON_QUEST_BEFORE_OTHER)
assert(detailOf(rows["dungeon:98040:quests"]).blocks[1].cards[1].meta == nil, "sin nivel no se inventa")

-- Botín para ti: sin datos de equipo no hay mejoras que enseñar.
local yours = detailOf(rows["dungeon:98001:loot"])
assert(yours.blocks[1].text == AR.L.DUNGEON_LOOT_NONE)
-- Con equipo: el anillo de más nivel que lo que llevas es una mejora.
items[98003] = { "Anillo verde", 2, 30, "INVTYPE_FINGER" }
C_Item.GetItemInfo = function(itemID)
    local item = items[itemID]
    if not item then return nil end
    return item[1], "|Hitem:" .. tostring(itemID) .. "|h", item[2], item[3], nil, nil, nil, nil, item[4]
end
GetInventoryItemLink = function(_, slot) return slot == 11 and "ring" or nil end
GetDetailedItemLevelInfo = function() return 20 end
yours = detailOf(rows["dungeon:98001:loot"])
assert(#yours.blocks[1].cards == 1 and yours.blocks[1].cards[1].item == 98003, "mejora del hueco vacío o peor")
assert(yours.blocks[1].cards[1].sub:find(string.format(AR.L.DUNGEON_UPGRADE, 30), 1, true))
-- Lo que sueltan varios jefes también cuenta, en su propio bloque.
items[98001] = { "Anillo azul", 3, 40, "INVTYPE_FINGER" }
yours = detailOf(rows["dungeon:98001:loot"])
assert(#yours.blocks == 2 and yours.blocks[2].label == AR.L.DUNGEON_LOOT_SHARED and yours.blocks[2].cards[1].item == 98001)
assert(yours.blocks[2].cards[1].sub:find(string.format(AR.L.DUNGEON_LOOT_SHARED_BY, 2), 1, true))
GetInventoryItemLink, GetDetailedItemLevelInfo = nil, nil

-- Al llegar los datos de un objeto se rehace la pestaña, como mucho una vez cada 0.5 s y fuera de combate.
mock.flushTimers()
local beforeRefresh = list.model
mock.event("GET_ITEM_INFO_RECEIVED", 98004)
mock.event("GET_ITEM_INFO_RECEIVED", 98004)
assert(list.model == beforeRefresh, "el refresco espera al temporizador")
assert(#C_Timer.queue == 1, "varios avisos se agrupan en un solo refresco")
mock.flushTimers()
assert(list.model ~= beforeRefresh, "se refresca al llegar los datos del objeto")
AR.State.inCombat = true
mock.event("GET_ITEM_INFO_RECEIVED", 98004)
assert(#C_Timer.queue == 0, "en combate no se programa el refresco")
AR.State.inCombat = false

-- Sin mazmorras: estado vacío con sus textos.
AR.Data.dungeons = {}
module:Refresh()
assert(list.empty:IsShown())
assert(list.empty.title.text == AR.L.EMPTY_DUNGEONS_TITLE)
assert(list.empty.hint.text == AR.L.DUNGEON_EMPTY_HINT)

-- En combate no se reconstruye la lista ni se marca la ruta.
AR.Data.dungeons = fakeDungeons
module:Refresh()
local before = list.model
AR.State.inCombat = true
module:Refresh()
assert(list.model == before, "nada en combate")
marked = nil
detailOf(rowsOf(list.model.sections)["dungeon:98001:summary"]).buttons[1].onClick()
assert(marked == nil, "la ruta no se marca en combate")
AR.State.inCombat = false

-- La facción inversa: para la Horda se descarta la capital de la Alianza, no su zona.
AR.State.char.faction = "Horde"
module:Refresh()
sections = {}
for _, section in ipairs(list.model.sections) do sections[section.key] = section end
assert(sections["dungeon:98001"] and sections["dungeon:98009"] and not sections["dungeon:98014"])

-- Con los datos reales: cazador alianza de nivel 21 tiene las Minas de la Muerte a su nivel, con sus jefes en orden.
AR.Data.dungeons = realDungeons
AR.State.char.level, AR.State.char.raceID = 21, 1
AR.State.char.class, AR.State.char.faction = "HUNTER", "Alliance"
AR.State.quests.inLog = {}
module:Refresh()
sections = {}
for _, section in ipairs(list.model.sections) do sections[section.key] = section end
local deadmines = sections["dungeon:36"]
assert(deadmines and deadmines.collapsed == false, "Minas de la Muerte sale abierta a nivel 21")
assert(deadmines.rows[2].key == "dungeon:36:boss:644", "Rhahk'Zor primero")
assert(sections["dungeon:43"], "la Alianza no pierde Cuevas de los Lamentos por una zona deducida Horda")
assert(not sections["dungeon:389"], "la Sima Ígnea está en una capital de la Horda")
for _, section in ipairs(list.model.sections) do
    for _, row in ipairs(section.rows) do
        local detail = detailOf(row)
        assert(detail.title and detail.title ~= "", row.key)
    end
end

-- Diario: táctica, habilidades y marca de raro en el jefe; enemigos a vigilar en el resumen; qué hacer en la misión.
do
    local dungeon = fakeDungeons[98001]
    dungeon.qdo = { [99003] = { es = "Mata al jefe.", en = "Kill the boss." } }
    dungeon.qtip = { [99003] = { es = "Está al fondo.", en = "At the back." } }
    dungeon.trash = { { npc = 98013, t = { es = "Cuidado.", en = "Careful." } } }
    AR.Data.bossTips = { [98011] = { tactic = { es = "Táctica.", en = "Tactic." }, rare = true,
        ab = { { s = 6432, n = { es = "Pisotón", en = "Stomp" }, t = { es = "Aturde.", en = "Stuns." } }, { s = 674, n = { es = "Dos armas", en = "Dual" } } } } }
    local function blockOf(detail, label)
        for _, block in ipairs(detail.blocks) do if block.label == label then return block end end
    end
    local boss = detailOf(rows["dungeon:98001:boss:98011"])
    assert(blockOf(boss, AR.L.DUNGEON_TIP).text == AR.Data:Name({ name = { es = "Táctica.", en = "Tactic." } }))
    local abilities = blockOf(boss, AR.L.DUNGEON_ABILITIES)
    assert(#abilities.cards == 2 and abilities.cards[1].spell == 6432 and abilities.cards[2].sub == nil)
    assert(boss.subtitle:find(AR.L.DUNGEON_RARE, 1, true))
    local summary = detailOf(rows["dungeon:98001:summary"])
    local trash = blockOf(summary, AR.L.DUNGEON_TRASH)
    assert(trash and trash.cards[1].text == "Jefe Compartido")
    local quest = detailOf(rows["dungeon:98001:quest:99003"])
    assert(blockOf(quest, AR.L.DUNGEON_QUEST_DO).text == AR.Data:Name({ name = dungeon.qdo[99003] }))
    assert(blockOf(quest, AR.L.DUNGEON_QUEST_NOTE).text == AR.Data:Name({ name = dungeon.qtip[99003] }))
    dungeon.qdo, dungeon.qtip, dungeon.trash, AR.Data.bossTips = nil, nil, nil, nil
end
