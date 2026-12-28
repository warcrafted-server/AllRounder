local mock = dofile("tests/learn/wowmock.lua")
local NS = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local L = NS.L

local real = {
    collect = NS.Data.collect, itemSources = NS.Data.itemSources, npcs = NS.Data.npcs,
    quests = NS.Data.quests, objects = NS.Data.objects,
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

local function idOf(list, id)
    for _, entry in ipairs(list) do
        if entry.id == id then return entry end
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

local nombres = {
    [101] = "Montura de prueba", [102] = "Montura de misión", [103] = "Montura de la Horda",
    [104] = "Montura de la Alianza", [201] = "Mascota de prueba", [202] = "Mascota sin origen",
}
C_Spell.GetSpellName = function(id) return nombres[id] end
C_Spell.GetSpellTexture = function(id) return "texture" .. id end
C_Item.GetItemNameByID = function(id) if id == 5004 then return "Objeto sin origen" end end
C_Map.GetBestMapForUnit = function() return 1418 end
C_Map.GetMapInfo = function(map) return { name = "Zona " .. map } end

NS.Data.npcs = {
    [9001] = { "Vendedor Alianza", "Alliance Vendor", "A", 1418, 10.0, 20.0 },
    [9002] = { "Vendedor Horda", "Horde Vendor", "H", 1419, 5.0, 6.0 },
    [9003] = { "Comerciante neutral", "Neutral Trader", nil, 1420, 1.0, 2.0 },
}
NS.Data.quests = { [7001] = { "Misión de prueba", "Test Quest", 20 } }
NS.Data.objects = { [8001] = { "Cofre de prueba", "Test Chest" } }
NS.Data.collect = {
    [101] = { 1, 5001, 40, 75 },
    [102] = { 1, 5002, 40, 75, q = { 7001 } },
    [103] = { 1, 5005, 60, 150 },
    [104] = { 1, 5006, 60, 150 },
    [201] = { 2, 5003, 20, 0 },
    [202] = { 2, 5004, 20, 0 },
}
NS.Data.itemSources = {
    [5001] = {
        v = { 9001, 5, 9002, 7, 9003, 0 }, d = { 9002, 450, 9003, -1 }, dn = 20,
        o = { 8001 },
    },
    [5003] = { v = { 9001, 25 }, d = { 9001, 120 }, dn = 1 },
    [5005] = { v = { 9002, 10 } },
    [5006] = { v = { 9001, 15 } },
}

-- Lista por tipo y orden por nivel; el filtro por facción oculta lo que solo vende la otra.
local todas = NS.DB.Collect()
assert(ids(todas) == "201,202,101,102,103,104", ids(todas))
assert(todas[1].tipo == 2 and todas[1].nivel == 20 and todas[1].habilidad == 0)
assert(todas[3].tipo == 1 and todas[3].habilidad == 75)
assert(ids(NS.DB.Collect({ tipo = 1 })) == "101,102,103,104")
assert(ids(NS.DB.Collect({ tipo = 2 })) == "201,202")
assert(ids(NS.DB.Collect({ texto = "MASCOTA" })) == "201,202")
assert(ids(NS.DB.Collect({ texto = "no existe" })) == "")
assert(ids(NS.DB.Collect({ fac = "A" })) == "201,202,101,102,104")
assert(ids(NS.DB.Collect({ fac = "H" })) == "202,101,102,103")
assert(ids(NS.DB.Collect({ fac = "A", tipo = 1, texto = "Horda" })) == "")

local entrada101 = idOf(todas, 101)
local entrada102 = idOf(todas, 102)
local entrada201 = idOf(todas, 201)
local entrada202 = idOf(todas, 202)

-- Fuentes: vendedores con precio, botín con %, cofres y la misión del propio compañero.
local fuentes, total = NS.DB.CollectSources(entrada101, "A")
assert(total == 20 and #fuentes == 4)
local vendedores, botines = {}, {}
for _, fuente in ipairs(fuentes) do
    if fuente.tipo == "vendor" then vendedores[#vendedores + 1] = fuente end
    if fuente.tipo == "drop" then botines[#botines + 1] = fuente end
end
assert(#vendedores == 2 and vendedores[1].npc == 9001 and vendedores[1].precio == 5)
assert(vendedores[2].npc == 9003 and vendedores[2].precio == nil)
assert(#botines == 1 and botines[1].npc == 9003 and botines[1].pct == nil)
assert(fuentes[1].tipo == "vendor" and fuentes[4].tipo == "object")
local mision, totalMision = NS.DB.CollectSources(entrada102, "A")
assert(totalMision == 0 and #mision == 1)
assert(mision[1].tipo == "quest" and mision[1].nombre == "Test Quest" and mision[1].nivel == 20)
assert(#NS.DB.CollectSources(entrada202) == 0)

-- Detección: montura por el diario (11.º retorno isCollected).
C_MountJournal.GetMountFromSpell = function(spell)
    if spell == 101 then return 11 elseif spell == 102 then return 12 end
end
C_MountJournal.GetMountInfoByID = function(mountID)
    if mountID == 11 then return 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, true end
    if mountID == 12 then return 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, false end
end
assert(NS.Known:CollectState(entrada101) == true)
assert(NS.DB.CollectStatus(entrada101) == "known")
assert(NS.Known:CollectState(entrada102) == false)
assert(NS.DB.CollectStatus(entrada102) == "missing")

-- Detección: mascota por el diario (13.º retorno speciesID y cuántas se tienen).
C_PetJournal.GetPetInfoByItemID = function(item)
    if item == 5003 then return 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777 end
    if item == 5004 then return 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 888 end
end
C_PetJournal.GetNumCollectedInfo = function(species)
    if species == 777 then return 1 end
    if species == 888 then return 0 end
    return nil
end
assert(NS.Known:CollectState(entrada201) == true)
assert(NS.DB.CollectStatus(entrada201) == "known")
assert(NS.Known:CollectState(entrada202) == false)

-- Respaldo: lista de compañeros del personaje (3.º retorno = hechizo).
C_MountJournal.GetMountFromSpell = function() return nil end
C_MountJournal.GetMountInfoByID = function() return nil end
C_PetJournal.GetPetInfoByItemID = function() return nil end
C_PetJournal.GetNumCollectedInfo = function() return nil end
GetNumCompanions = function(kind) if kind == "MOUNT" then return 2 elseif kind == "CRITTER" then return 1 end end
GetCompanionInfo = function(kind, index)
    if kind == "MOUNT" then return 0, "Compañero", index == 2 and 101 or 999 end
    return 0, "Mascota", 201
end
assert(NS.Known:CollectState(entrada101) == true)
assert(NS.Known:CollectState(entrada201) == true)
GetNumCompanions = function(kind) if kind == "MOUNT" then return 1 end end
GetCompanionInfo = function() return 0, "Otro", 999 end
assert(NS.Known:CollectState(entrada101) == false)

-- Respaldo final: IsPlayerSpell solo confirma que se tiene, un «no» no demuestra que falte.
GetNumCompanions = function() return nil end
IsPlayerSpell = function(id) return id == 102 end
assert(NS.Known:CollectState(entrada102) == true)
IsPlayerSpell = function() return false end
assert(NS.Known:CollectState(entrada102) == nil)

-- Sin ninguna API el estado es desconocido, no «falta».
C_MountJournal, C_PetJournal = nil, nil
GetNumCompanions, GetCompanionInfo, IsPlayerSpell = nil, nil, nil
assert(NS.DB.CollectStatus(entrada101) == "unknown")
assert(ids(NS.DB.Collect({ faltan = true })) == "201,202,101,102,103,104")

-- Con lo conseguido detectado, «solo lo que me falta» quita las conocidas.
C_MountJournal = {
    GetMountFromSpell = function(spell)
        if spell == 101 then return 11 elseif spell == 102 then return 12 end
    end,
    GetMountInfoByID = function(id)
        if id == 11 then return 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, true end
        if id == 12 then return 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, false end
    end,
}
C_PetJournal = {
    GetPetInfoByItemID = function(item)
        if item == 5003 then return 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 777 end
    end,
    GetNumCollectedInfo = function(species) if species == 777 then return 2 end return 0 end,
}
GetNumCompanions = function() return nil end
GetCompanionInfo = function() return nil end
IsPlayerSpell = function() return false end
assert(ids(NS.DB.Collect({ faltan = true })) == "202,102,103,104")

-- Ficha: nivel y equitación, fuentes de mi facción con Marcar, misión y origen desconocido.
NS.db.chars = { ["Tester-Realm"] = { fac = "A", class = 8, level = 60 } }
local ficha101 = NS.UI.CollectDetail(entrada101)
assert(ficha101.title == "Montura de prueba" and ficha101.subtitle == L.COLLECT_MOUNT)
local meta = blockOf(ficha101, L.COLLECT_META)
assert(meta.text:find(string.format(L.SPELL_LEVEL, 40), 1, true))
assert(meta.text:find(string.format(L.COLLECT_RIDING, 75), 1, true))
local vendedoresFicha = blockOf(ficha101, L.SOURCE_VENDORS)
assert(vendedoresFicha and #vendedoresFicha.lines == 2)
assert(vendedoresFicha.lines[1].text:find("Alliance Vendor", 1, true))
assert(vendedoresFicha.lines[1].text:find(string.format(L.SOURCE_PRICE, "5"), 1, true))
assert(not lineTextOf(ficha101, L.SOURCE_VENDORS):find("Horde Vendor", 1, true))
assert(vendedoresFicha.lines[1].button and vendedoresFicha.lines[1].button.text == L.MARK)
assert(type(vendedoresFicha.lines[1].onClick) == "function")
local botinesFicha = blockOf(ficha101, L.SOURCE_DROPS)
assert(botinesFicha and #botinesFicha.lines == 2, "el botín sin % también sale")
assert(lineTextOf(ficha101, L.SOURCE_DROPS):find(L.SOURCE_DROP_UNKNOWN, 1, true))
assert(lineTextOf(ficha101, L.SOURCE_OBJECTS):find("Test Chest", 1, true))
local ficha102 = NS.UI.CollectDetail(entrada102)
local misionesFicha = blockOf(ficha102, L.SOURCE_QUESTS)
assert(misionesFicha and #misionesFicha.lines == 1)
assert(misionesFicha.lines[1].text:find("Test Quest", 1, true))
assert(misionesFicha.lines[1].text:find(string.format(L.QUEST_LEVEL, 20), 1, true))
local ficha202 = NS.UI.CollectDetail(entrada202)
assert(blockOf(ficha202, L.SOURCES).text == L.COLLECT_UNKNOWN_ORIGIN)
assert(ficha202.title == "Mascota sin origen" and ficha202.subtitle == L.COLLECT_PET)

-- Notas escritas a mano: texto, objeto que la contiene y sitio donde se consigue.
local realNotes = NS.Data.collectNotes
NS.Data.collectNotes = { [202] = { note = "SING", box = 5003, uiMap = 1418, x = 10, y = 20 } }
ficha202 = NS.UI.CollectDetail(entrada202)
local how = blockOf(ficha202, L.SOURCES)
assert(how.lines[1].text == L.COLLECT_NOTE_SING and how.lines[2].button and blockOf(ficha202, L.COLLECT_CONTAINER))
NS.Data.collectNotes = realNotes
for id, note in pairs(realNotes) do
    assert(real.collect[id], id)
    assert(note.box or note.note, id)
    if note.note then
        local key = "COLLECT_NOTE_" .. note.note
        assert(rawget(L._esES, key) and rawget(L._enUS, key), key)
    end
end

-- Marcar pone un waypoint con el nombre del PNJ.
local marks = #mock.marks
vendedoresFicha.lines[1].button.onClick()
assert(#mock.marks == marks + 1)

-- Pestaña: desplegable de tipo, buscador, «me falta» y estado de cada fila.
NS.db.chars = { ["Tester-Realm"] = { fac = "A", class = 8, level = 60 } }
NS.charDB.collectTab = { type = "all", faltan = false }
NS.UI.Main:SetTab("spells"); NS.UI.Main:Open()
local main = NS.UI.Main
main:SetTab("collect")
local collect = main.modules.collect
assert(collect and collect.list and collect.bar)
assert(collect.bar:State().value == "all")
assert(collect.bar.dropdown.label.text == L.COLLECT_ALL)
assert(keysOf(collect.list.model) == "c201,c101,c102,c104,c103,c202")
assert(rowOf(collect.list.model, "c101").title == "Montura de prueba")
local lastSection = collect.list.model.sections[#collect.list.model.sections]
assert(lastSection.title == L.COLLECT_UNCONFIRMED and lastSection.collapsed and lastSection.rows[1].key == "c202")
local blocked = collect.list.model.sections[#collect.list.model.sections - 1]
assert(blocked.title == L.COLLECT_BLOCKED and blocked.collapsed and blocked.rows[1].key == "c103")
assert(blocked.rows[1].dim and blocked.rows[1].subtitle == L.COLLECT_ONLY_HORDE)
assert(NS.DB.CollectAllowed({ fac = "A" }, { fac = "A" }))
local function why(entry, char) local ok, reason = NS.DB.CollectAllowed(entry, char); return ok == false and reason end
assert(why({ cls = { 8 } }, { class = 3 }) == "class" and why({ razas = { 5 } }, { race = 1 }) == "race")
assert(rowOf(collect.list.model, "c101").meta == L.STATE_KNOWN)
assert(rowOf(collect.list.model, "c102").meta == L.STATE_MISSING)
assert(rowOf(collect.list.model, "c202").meta == L.STATE_UNKNOWN)
assert(collect.list.model.sections[1].title == string.format(L.SPELL_SECTION, 20))

collect.bar.dropdown:Choose({ value = 1, text = L.COLLECT_MOUNT })
assert(NS.charDB.collectTab.type == 1)
assert(keysOf(collect.list.model) == "c101,c102,c104,c103")
collect.bar.check.checked = true
collect.bar.check:RunScript("OnClick")
assert(NS.charDB.collectTab.faltan == true)
assert(keysOf(collect.list.model) == "c102,c104,c103")

collect.bar.dropdown:Choose({ value = "all", text = L.COLLECT_ALL })
collect.bar.check.checked = false
collect.bar.check:RunScript("OnClick")
collect.bar.search.editBox:SetText("Mascota")
collect.bar.search.editBox:RunScript("OnTextChanged", "Mascota")
mock.flushTimers()
assert(keysOf(collect.list.model) == "c201,c202")
collect.bar.search.editBox:SetText("no existe")
collect.bar.search.editBox:RunScript("OnTextChanged", "no existe")
mock.flushTimers()
assert(collect.list.empty:IsShown())
collect.bar.search.editBox:SetText("")
collect.bar.search.editBox:RunScript("OnTextChanged", "")
mock.flushTimers()
assert(not collect.list.empty:IsShown())

-- La lista también se pinta con los datos reales y sin API de detección.
NS.Data.collect, NS.Data.itemSources = real.collect, real.itemSources
NS.Data.npcs, NS.Data.quests, NS.Data.objects = real.npcs, real.quests, real.objects
C_MountJournal, C_PetJournal = nil, nil
GetNumCompanions, GetCompanionInfo, IsPlayerSpell = nil, nil, nil
collect:Refresh()
assert(#rowsOf(collect.list.model) > 50)
for _, entry in ipairs(AllRounderDB.log) do assert(entry.lvl ~= "error", entry.msg) end

-- Lo que el cliente no lleva no sale en la lista.
local total = #NS.DB.Collect()
local primero = NS.DB.Collect()[1].id
C_Spell.DoesSpellExist = function(id) return id ~= primero end
assert(#NS.DB.Collect() == total - 1)
