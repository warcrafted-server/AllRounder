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

-- Secciones por nivel: para tu nivel, más adelante (4 como mucho) y bandas.
assert(#model.sections == 3, "secciones por nivel")
assert(model.sections[1].title == AR.L.DUNGEON_SECTION_LEVEL)
assert(model.sections[2].title == AR.L.DUNGEON_SECTION_LATER)
assert(model.sections[3].title == AR.L.DUNGEON_SECTION_RAIDS)
assert(rowKeys(model.sections[1]) == "dungeon:98001,dungeon:98014,dungeon:98002,dungeon:98030,dungeon:98040",
    "las de tu nivel y las de una zona de la otra facción que no es capital")
assert(rowKeys(model.sections[2]) == "dungeon:98006,dungeon:98012,dungeon:98005,dungeon:98007",
    "las 4 siguientes por nivel y nombre")
assert(rowKeys(model.sections[3]) == "dungeon:98020,dungeon:98022", "bandas a tu alcance")

local rows = rowsOf(model.sections)
assert(rows["dungeon:98002"] ~= nil, "la zona de la otra facción que no es capital no descarta la mazmorra")
assert(rows["dungeon:98014"] ~= nil, "la capital de la propia facción no descarta la mazmorra")
assert(rows["dungeon:98009"] == nil, "la mazmorra con entrada en una capital de la otra facción se descarta")
assert(rows["dungeon:98003"] == nil, "la mazmorra superada no sale")
assert(rows["dungeon:98004"] == nil, "la mazmorra sin rango no sale")
assert(rows["dungeon:98008"] == nil and rows["dungeon:98010"] == nil, "solo las 4 siguientes")
assert(rows["dungeon:98021"] == nil, "banda fuera de alcance")

-- Fila: nombre, niveles, zona de la entrada y misiones.
local near = rows["dungeon:98001"]
assert(near.title == "Mazmorra Cerca")
assert(near.icon == "Interface\\Icons\\INV_Misc_Key_03")
assert(near.subtitle == string.format(AR.L.DUNGEON_LEVELS, 18, 24) .. " · Zona Alianza · "
    .. string.format(AR.L.DUNGEON_QUESTS_COUNT, 2))
assert(near.dim == nil, "la de tu nivel no va atenuada")
assert(rows["dungeon:98006"].dim == true, "las siguientes van atenuadas")
assert(rows["dungeon:98006"].subtitle == string.format(AR.L.DUNGEON_LEVELS, 24, 30),
    "sin entrada no hay zona ni misiones")

-- Un solo nivel se dice en singular; la previa sin datos no muestra su id.
local single = rows["dungeon:98030"]
assert(single.subtitle == string.format(AR.L.DUNGEON_LEVEL_ONE, 20) .. " · Zona Alianza · "
    .. string.format(AR.L.DUNGEON_QUESTS_COUNT, 2))
assert(single.detail.blocks[1].text == string.format(AR.L.DUNGEON_LEVEL_TEXT_ONE, 20, 20))
assert(#single.detail.blocks[2].steps == 3)
assert(single.detail.blocks[2].steps[1].sub == string.format(AR.L.DUNGEON_QUEST_GIVER, "Sin ruta"))
assert(single.detail.blocks[2].steps[3].sub == AR.L.DUNGEON_QUEST_BEFORE_OTHER,
    "la previa sin nombre no muestra su id")
assert(#single.detail.buttons == 2, "la misión con dador sin ruta no quita el botón")
-- Dos variantes con el mismo nombre visible: solo la de mejor estado, contada una vez.
local duplicates = 0
for _, step in ipairs(single.detail.blocks[2].steps) do
    if step.text == string.format(AR.L.DUNGEON_QUEST_STEP, "Disponible", 18) then
        duplicates = duplicates + 1
        assert(step.sub == string.format(AR.L.DUNGEON_QUEST_GIVER, "Dador"),
            "se queda la variante disponible, no la bloqueada")
    end
end
assert(duplicates == 1, "las misiones con el mismo nombre se muestran una sola vez")

-- Una misión sin nivel en los datos sale sin nivel inventado.
local unknown = rows["dungeon:98040"]
assert(unknown.subtitle == string.format(AR.L.DUNGEON_LEVEL_ONE, 20) .. " · Zona Alianza · "
    .. string.format(AR.L.DUNGEON_QUESTS_COUNT_ONE, 1))
assert(unknown.detail.blocks[1].text == string.format(AR.L.DUNGEON_LEVEL_TEXT_ONE, 20, 20))
assert(unknown.detail.blocks[2].steps[1].text == "Sin nivel", "sin nivel no se inventa")

-- Detalle: nivel recomendado y para entrar.
local blocks = near.detail.blocks
assert(blocks[1].label == AR.L.DUNGEON_LEVEL_BLOCK)
assert(blocks[1].text == string.format(AR.L.DUNGEON_LEVEL_TEXT, 18, 24, 18))

-- Misiones: estado y orden (registro, disponibles, bloqueadas y hechas).
local quests = blocks[2]
assert(quests.label == AR.L.DUNGEON_QUESTS_BLOCK and #quests.steps == 6, "solo las de tu raza y clase")
assert(quests.steps[1].text == string.format(AR.L.DUNGEON_QUEST_STEP, "En registro", 18))
assert(quests.steps[1].state == "now" and quests.steps[1].sub == AR.L.DUNGEON_QUEST_IN_LOG)
assert(quests.steps[2].text == string.format(AR.L.DUNGEON_QUEST_STEP, "Disponible", 18))
assert(quests.steps[2].state == "next"
    and quests.steps[2].sub == string.format(AR.L.DUNGEON_QUEST_GIVER, "Dador"))
assert(quests.steps[3].text == string.format(AR.L.DUNGEON_QUEST_STEP, "Nivel alto", 25))
assert(quests.steps[3].state == "next" and quests.steps[3].sub == string.format(AR.L.DUNGEON_QUEST_REQ, 25))
assert(quests.steps[4].text == string.format(AR.L.DUNGEON_QUEST_STEP, "Con previa", 18))
assert(quests.steps[4].sub == string.format(AR.L.DUNGEON_QUEST_BEFORE, "Previa"))
assert(quests.steps[5].text == string.format(AR.L.DUNGEON_QUEST_STEP, "Con previa cualquiera", 18))
assert(quests.steps[5].sub == string.format(AR.L.DUNGEON_QUEST_BEFORE, "Previa"))
assert(quests.steps[6].text == string.format(AR.L.DUNGEON_QUEST_STEP, "Hecha", 18))
assert(quests.steps[6].state == "done" and quests.steps[6].sub == nil)
for _, step in ipairs(quests.steps) do
    assert(step.text ~= string.format(AR.L.DUNGEON_QUEST_STEP, "Otra raza", 18), "filtra por raza")
    assert(step.text ~= string.format(AR.L.DUNGEON_QUEST_STEP, "Otra clase", 18), "filtra por clase")
end

-- Jefes: botín verde o mejor con su porcentaje y sin los objetos sin datos ni los genéricos.
local bosses = blocks[3]
assert(bosses.label == AR.L.DUNGEON_BOSSES_BLOCK and #bosses.steps == 3, "un jefe sin nombre se omite")
assert(bosses.steps[1].text == "Jefe Azul")
assert(bosses.steps[1].sub == string.format(AR.L.DUNGEON_BOSS_LOOT, "Cota epica"
    .. string.format(AR.L.DUNGEON_LOOT_PCT, "10") .. ", Otro azul, Anillo verde"
    .. string.format(AR.L.DUNGEON_LOOT_PCT, "80")),
    "fuera el objeto compartido; primero la calidad, luego el porcentaje y luego el orden")
assert(bosses.steps[2].text == "Jefe Compartido")
assert(bosses.steps[2].sub == string.format(AR.L.DUNGEON_BOSS_LOOT, "Botin raro azul"
    .. string.format(AR.L.DUNGEON_LOOT_PCT, "50") .. ", Botin comun azul"
    .. string.format(AR.L.DUNGEON_LOOT_PCT, "10")), "los porcentajes van de mayor a menor")
assert(bosses.steps[3].text == "Jefe sin botin" and bosses.steps[3].sub == nil)
local asked = {}
for _, itemID in ipairs(requested) do asked[itemID] = true end
assert(asked[98004], "se pide el objeto sin datos y se omite")
assert(not asked[98001], "el objeto compartido por varios jefes no se llega a pedir")
assert(not asked[98002] and not asked[98003] and not asked[98005] and not asked[98006] and not asked[98007],
    "los objetos conocidos no se piden")

-- Botones: entrada y misión disponible con su ruta.
assert(#near.detail.buttons == 2)
assert(near.detail.buttons[1].text == AR.L.DUNGEON_ENTRY and near.detail.buttons[1].primary == true)
assert(near.detail.buttons[2].text == AR.L.DUNGEON_QUEST and near.detail.buttons[2].primary ~= true)
local marked
AR.Waypoint.Mark = function(_, destination, opts) marked = { destination = destination, opts = opts } end
near.detail.buttons[1].onClick()
assert(marked and marked.destination.mapID == 99001 and marked.destination.x == 0.4
    and marked.destination.y == 0.5 and marked.opts.openMap == true)
marked = nil
near.detail.buttons[2].onClick()
assert(marked and marked.destination.mapID == 99001 and marked.destination.x == 0.3
    and marked.destination.y == 0.3 and marked.destination.title == "Disponible")
-- Si el primer dador disponible no tiene ruta, se usa el siguiente que sí la tiene.
marked = nil
single.detail.buttons[2].onClick()
assert(marked and marked.destination.x == 0.3 and marked.destination.y == 0.3
    and marked.destination.title == "Disponible")
assert(rows["dungeon:98006"].detail.buttons == nil or #rows["dungeon:98006"].detail.buttons == 0,
    "sin entrada ni misión disponible no hay botones")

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
assert(list.empty.body.text == AR.L.EMPTY_DUNGEONS_BODY)
assert(list.empty.hint.text == AR.L.DUNGEON_EMPTY_HINT)

-- En combate no se reconstruye la lista ni se marca la ruta.
AR.Data.dungeons = fakeDungeons
module:Refresh()
local before = list.model
AR.State.inCombat = true
module:Refresh()
assert(list.model == before, "nada en combate")
marked = nil
rowsOf(list.model.sections)["dungeon:98001"].detail.buttons[1].onClick()
assert(marked == nil, "la ruta no se marca en combate")
AR.State.inCombat = false
module:Refresh()

-- La facción inversa: para la Horda se descarta la capital de la Alianza, no su zona.
AR.State.char.faction = "Horde"
module:Refresh()
rows = rowsOf(list.model.sections)
assert(rows["dungeon:98001"] ~= nil, "una zona de la Alianza que no es capital no descarta la mazmorra para la Horda")
assert(rows["dungeon:98009"] ~= nil, "la capital de la propia facción no descarta la mazmorra")
assert(rows["dungeon:98014"] == nil, "la capital de la otra facción descarta la mazmorra para la Horda")

-- Con los datos reales: cazador alianza de nivel 21 tiene las Minas de la Muerte a su nivel.
AR.Data.dungeons = realDungeons
AR.State.char.level, AR.State.char.raceID = 21, 1
AR.State.char.class, AR.State.char.faction = "HUNTER", "Alliance"
AR.State.quests.inLog = {}
module:Refresh()
model = list.model
local levelSection = sectionByTitle(model, AR.L.DUNGEON_SECTION_LEVEL)
assert(levelSection and #levelSection.rows >= 1)
local deadmines, present = nil, {}
for _, row in ipairs(levelSection.rows) do
    present[row.key] = true
    if row.key == "dungeon:36" then deadmines = row end
end
assert(deadmines, "Minas de la Muerte sale para la Alianza a nivel 21")
assert(deadmines.title == AR.Data:Name(AR.Data.dungeons[36]))
assert(deadmines.detail.buttons[1].text == AR.L.DUNGEON_ENTRY and deadmines.detail.buttons[1].primary == true)
assert(present["dungeon:43"], "la Alianza no pierde Cuevas de los Lamentos por una zona deducida Horda")
assert(not present["dungeon:389"], "la Sima Ígnea está en una capital de la Horda")
assert(sectionByTitle(model, AR.L.DUNGEON_SECTION_RAIDS) == nil, "sin bandas a nivel 21")

-- A nivel 60 no se inventa el nivel de los registros que no lo traen y una sola misión va en singular.
AR.State.char.level = 60
module:Refresh()
model = list.model
local molten
for _, section in ipairs(model.sections or {}) do
    for _, row in ipairs(section.rows) do
        for _, block in ipairs(row.detail.blocks) do
            for _, step in ipairs(block.steps or {}) do
                assert(not step.text:find("(level 0)", 1, true), "sin niveles inventados en " .. row.title)
            end
        end
        if row.key == "dungeon:409" then molten = row end
    end
end
assert(molten and molten.subtitle:find(string.format(AR.L.DUNGEON_QUESTS_COUNT_ONE, 1), 1, true),
    "una sola misión en singular")

-- Una mazmorra de un solo nivel no repite el nivel en el detalle (Sima Ígnea, Horda).
AR.State.char.level, AR.State.char.raceID = 16, 2
AR.State.char.class, AR.State.char.faction = "SHAMAN", "Horde"
module:Refresh()
model = list.model
local ragefire
for _, row in ipairs((sectionByTitle(model, AR.L.DUNGEON_SECTION_LEVEL) or {}).rows or {}) do
    if row.key == "dungeon:389" then ragefire = row end
end
assert(ragefire and ragefire.detail.blocks[1].text == string.format(AR.L.DUNGEON_LEVEL_TEXT_ONE, 16, 10))
