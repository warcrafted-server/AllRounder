local ADDON, AR = ...
local NS = AR.Learn
NS.DB = {}
NS.CLASS_TOKENS = {
    [1] = "WARRIOR", [2] = "PALADIN", [3] = "HUNTER", [4] = "ROGUE", [5] = "PRIEST",
    [7] = "SHAMAN", [8] = "MAGE", [9] = "WARLOCK", [11] = "DRUID",
}

local EMPTY = {}
-- Los índices se construyen al primer uso; se rehacen si cambian los datos (las pruebas los inyectan).
local indices = { classes = {}, others = {}, races = {}, collect = { source = false, list = {} } }

local function spellName(id)
    if type(C_Spell) == "table" and type(C_Spell.GetSpellName) == "function" then
        local ok, name = pcall(C_Spell.GetSpellName, id)
        if ok then return name end
    end
    return nil
end

-- El cliente puede no tener aún el nombre en caché: se vuelve a pedir mientras falte.
local function named(entry)
    if entry.name == nil then entry.name = spellName(entry.id) end
    return entry.name
end

local function classList(classID)
    local source = (NS.Data and NS.Data.classSpells) or EMPTY
    local cached = indices.classes[classID]
    if not cached or cached.source ~= source then
        local list = {}
        local flat = source[classID]
        if type(flat) == "table" then
            for index = 1, #flat - 2, 3 do
                local id = flat[index]
                list[#list + 1] = {
                    id = id,
                    nivel = flat[index + 1],
                    coste = flat[index + 2],
                    class = classID,
                }
            end
        end
        table.sort(list, function(a, b)
            if (a.nivel or 0) ~= (b.nivel or 0) then return (a.nivel or 0) < (b.nivel or 0) end
            return a.id < b.id
        end)
        cached = { source = source, list = list }
        indices.classes[classID] = cached
    end
    return cached.list
end

-- Otra categoría de hechizos (armas, equitación, misiones, portales, mascota, grimorios).
-- Se indexa aparte y se ordena por nivel como los de clase.
local function otherList(category)
    local source = (((NS.Data and NS.Data.otherSpells) or EMPTY)[category])
    local cached = indices.others[category]
    if not cached or cached.source ~= source then
        local list = {}
        if type(source) == "table" then
            for id, row in pairs(source) do
                if type(row) == "table" then
                    list[#list + 1] = {
                        id = id,
                        category = category,
                        nivel = tonumber(row[1]) or 0,
                        coste = tonumber(row[2]) or 0,
                        class = type(row[3]) == "number" and row[3] > 0 and row[3] or nil,
                        c = row.c,
                        r = row.r,
                        item = row.item,
                        t = row.t,
                        b = row.b,
                    }
                end
            end
            table.sort(list, function(a, b)
                if (a.nivel or 0) ~= (b.nivel or 0) then return (a.nivel or 0) < (b.nivel or 0) end
                return a.id < b.id
            end)
        end
        cached = { source = source, list = list }
        indices.others[category] = cached
    end
    return cached.list
end

-- La clase k ocupa el bit 1<<(k-1); sin máscara no hay restricción de clase.
local function classAllowed(mask, classID)
    if type(mask) ~= "number" or mask <= 0 then return true end
    if type(classID) ~= "number" then return false end
    local bit = 2 ^ (classID - 1)
    return math.floor(mask / bit) % 2 == 1
end

local function copyEntry(entry)
    local copy = {}
    for key, value in pairs(entry) do copy[key] = value end
    return copy
end

local function contains(text, needle)
    if not needle or needle == "" then return true end
    if type(text) ~= "string" then return false end
    return text:lower():find(needle:lower(), 1, true) ~= nil
end

local function localized(row)
    if type(row) ~= "table" then return nil end
    local active = NS.L and NS.L._active
    local spanish = NS.L and NS.L._esES
    if spanish and active == spanish then
        return row[1] or row[2]
    end
    return row[2] or row[1]
end

local function eventFor(mapName, id)
    id = tonumber(id)
    if not id then return nil end
    local data = NS.Data or EMPTY
    local map = data[mapName]
    if type(map) ~= "table" then return nil end
    local holiday = tonumber(map[id])
    if holiday and holiday ~= 0 then return holiday end
    return nil
end

local function applyHoliday(entry, questID, itemID, objectID)
    if entry.holiday == nil then
        local holiday = eventFor("eventQuests", questID) or eventFor("eventItems", itemID)
            or eventFor("eventItems", objectID)
        if holiday then entry.holiday = holiday end
    end
    return entry
end

local function npcEntry(tipo, npcID)
    local npc = (((NS.Data and NS.Data.npcs) or EMPTY)[npcID])
    local entry = { tipo = tipo, npc = npcID }
    local holiday = eventFor("eventNpcs", npcID)
    if holiday then entry.holiday = holiday end
    if type(npc) == "table" then
        entry.nombre = localized(npc)
        entry.fac = npc[3]
        entry.uiMap, entry.x, entry.y = npc[4], npc[5], npc[6]
    end
    return entry
end

local function factionAllows(fac, wanted)
    if wanted ~= "A" and wanted ~= "H" then return true end
    return fac == nil or fac == wanted
end

-- Hechizos cuyo primer rango lo da un talento: sin él, el instructor no enseña los siguientes.
local talentRanks = {}

local function ranksByTalent(classID)
    local talents = ((NS.Data and NS.Data.talents) or EMPTY)[classID] or EMPTY
    local list = classList(classID)
    local cached = talentRanks[classID]
    local now = type(GetTime) == "function" and GetTime() or 0
    if cached and cached.talents == talents and cached.list == list and (cached.complete or cached.at == now) then return cached.byName end
    local byName, complete = {}, true
    for _, talent in ipairs(talents) do
        local name = spellName(talent.spell)
        if name then byName[name] = { talent.spell } else complete = false end
    end
    for _, entry in ipairs(list) do
        local name = named(entry)
        if not name then complete = false elseif byName[name] then table.insert(byName[name], entry.id) end
    end
    -- Con nombres sin llegar todavía solo vale para este fotograma.
    talentRanks[classID] = { talents = talents, list = list, byName = byName, complete = complete, at = now }
    return byName
end

function NS.DB.NeedsTalent(entry, char)
    if type(entry) ~= "table" or type(char) ~= "table" or entry.category or entry.class == nil
        or entry.class ~= char.class or type(char.spells) ~= "table" then return false end
    local ranks = ranksByTalent(entry.class)[named(entry) or false]
    if not ranks then return false end
    for _, id in ipairs(ranks) do if char.spells[id] then return false end end
    return true
end

local function spellStatus(entry, char)
    if char.class == nil then return "unknown" end
    if char.class ~= entry.class then return "locked" end
    if type(char.spells) ~= "table" then return "unknown" end
    if char.spells[entry.id] then return "known" end
    if NS.DB.NeedsTalent(entry, char) then return "locked" end
    local nivel, level = entry.nivel, char.level
    if type(nivel) ~= "number" or type(level) ~= "number" then return "unknown" end
    if level >= nivel then return "available" end
    if nivel - level <= 5 then return "soon" end
    return "locked"
end

-- Mascota de cazador y grimorios de brujo: se marcan al verlos o aprenderlos (PetAbilities);
-- si aún no se han leído, su estado queda desconocido.
local PET_CLASS = { hunterPet = 3, warlockPet = 9 }

local function otherSpellStatus(entry, char)
    local category = entry.category
    local petClass = PET_CLASS[category]
    if petClass then
        if type(char.petSpells) == "table" and char.petSpells[entry.id] == true then return "known" end
        if char.class == nil then return "unknown" end
        if char.class ~= petClass then return "locked" end
        if type(char.petSpells) ~= "table" then return "unknown" end
        local nivel, level = entry.nivel, char.level
        if type(nivel) ~= "number" or nivel <= 0 or type(level) ~= "number" then return "unknown" end
        if level >= nivel then return "available" end
        if nivel - level <= 5 then return "soon" end
        return "locked"
    end
    if char.class == nil then return "unknown" end
    if category == "weapon" then
        if not classAllowed(entry.c, char.class) then return "locked" end
    elseif entry.class ~= nil and entry.class ~= char.class then
        return "locked"
    end
    if type(char.spells) ~= "table" then return "unknown" end
    if char.spells[entry.id] then return "known" end
    local nivel, level = entry.nivel, char.level
    if type(nivel) ~= "number" or nivel <= 0 or type(level) ~= "number" then return "unknown" end
    if level >= nivel then return "available" end
    if nivel - level <= 5 then return "soon" end
    return "locked"
end

-- Hechizos de clase que solo aprende alguna raza: id -> máscara. Solo se mira la clase del personaje.
local function raceMasks(classID)
    local token = NS.CLASS_TOKENS and NS.CLASS_TOKENS[classID]
    local source = token and AR.Data and AR.Data.classSpells and AR.Data.classSpells[token]
    if type(source) ~= "table" then return EMPTY end
    if indices.races.source ~= source then
        local masks = {}
        for _, spell in ipairs(source) do masks[spell.id] = spell.races end
        indices.races = { source = source, masks = masks }
    end
    return indices.races.masks
end

function NS.DB.ClassSpells(classID, filtro)
    if type(filtro) ~= "table" then filtro = {} end
    local texto = type(filtro.texto) == "string" and filtro.texto or nil
    local char = filtro.char
    local own = type(char) == "table" and char.class == classID and type(char.race) == "number"
    local masks = own and raceMasks(classID) or EMPTY
    local result = {}
    for _, entry in ipairs(classList(classID)) do
        -- Los que enseñan a otra raza no salen: este personaje no podrá aprenderlos nunca.
        local keep = (not masks[entry.id] or AR.Engine.Providers.RaceAllowed(masks[entry.id], char.race))
            and contains(named(entry), texto)
        if keep and filtro.faltan then keep = NS.DB.Status(entry, filtro.char) ~= "known" end
        if keep then result[#result + 1] = entry end
    end
    return result
end

function NS.DB.OtherSpells(category, filtro)
    if type(filtro) ~= "table" then filtro = {} end
    local texto = type(filtro.texto) == "string" and filtro.texto or nil
    local char = filtro.char
    local race = type(char) == "table" and char.race or nil
    local result = {}
    for _, entry in ipairs(otherList(category)) do
        local row, keep = entry, true
        -- Las misiones con nivel por raza: las de otra raza no salen y el nivel es el suyo.
        if type(entry.r) == "table" and type(race) == "number" then
            local nivelRaza = entry.r[race]
            if type(nivelRaza) ~= "number" then
                keep = false
            elseif nivelRaza ~= entry.nivel then
                row = copyEntry(entry)
                row.nivel = nivelRaza
            end
        end
        if keep and filtro.class ~= nil then
            if category == "weapon" then
                keep = classAllowed(entry.c, filtro.class)
            else
                keep = entry.class == nil or entry.class == filtro.class
            end
        end
        if keep then keep = contains(named(row), texto) end
        if keep and filtro.faltan then keep = NS.DB.Status(row, char) ~= "known" end
        if keep then result[#result + 1] = row end
    end
    return result
end

-- Origen normalizado de un hechizo que no es de clase: quién lo enseña, quién da la
-- misión, qué bestias lo enseñan y quién vende el grimorio.
function NS.DB.OtherSpellSources(entry, fac)
    local list = {}
    if type(entry) ~= "table" then return list end
    local trainerTipo = entry.category == "quest" and "giver" or "trainer"
    local function add(tipo, npcID)
        local source = npcEntry(tipo, npcID)
        if factionAllows(source.fac, fac) then list[#list + 1] = source end
    end
    if type(entry.t) == "table" then
        for _, npcID in ipairs(entry.t) do add(trainerTipo, npcID) end
    end
    if type(entry.b) == "table" then
        for _, npcID in ipairs(entry.b) do add("beast", npcID) end
    end
    local sources = type(entry.item) == "number" and
        (((NS.Data and NS.Data.itemSources) or EMPTY)[entry.item]) or nil
    if type(sources) == "table" and type(sources.v) == "table" then
        for index = 1, #sources.v, 2 do
            local source = npcEntry("vendor", sources.v[index])
            if factionAllows(source.fac, fac) then
                local precio = sources.v[index + 1]
                if type(precio) == "number" and precio > 0 then source.precio = precio end
                applyHoliday(source, nil, entry.item, nil)
                list[#list + 1] = source
            end
        end
    end
    return list
end

-- Monturas (tipo 1) y mascotas (tipo 2): todos los datos vienen de NS.Data.collect.
local function collectList()
    local source = (NS.Data and NS.Data.collect) or EMPTY
    local cached = indices.collect
    if cached.source ~= source then
        local list = {}
        for id, row in pairs(source) do
            if type(row) == "table" then
                list[#list + 1] = {
                    id = id,
                    tipo = tonumber(row[1]) or 0,
                    item = tonumber(row[2]) or 0,
                    nivel = tonumber(row[3]) or 0,
                    habilidad = tonumber(row[4]) or 0,
                    q = row.q,
                    fac = row.fac,
                    cls = row.cls,
                    razas = row.razas,
                }
            end
        end
        table.sort(list, function(a, b)
            if (a.nivel or 0) ~= (b.nivel or 0) then return (a.nivel or 0) < (b.nivel or 0) end
            return a.id < b.id
        end)
        cached.source, cached.list = source, list
    end
    return cached.list
end

-- Un objeto de montura o mascota se oculta solo si tiene fuentes y todas son PNJ de la
-- otra facción; una misión no es de ninguna facción y no lo oculta.
local function onlyOtherCollectFaction(entry, fac)
    if fac ~= "A" and fac ~= "H" then return false end
    local sources = NS.DB.CollectSources(entry)
    if #sources == 0 then return false end
    for _, source in ipairs(sources) do
        if source.tipo == "quest" or source.fac == nil or source.fac == fac then return false end
    end
    return true
end

local function includes(list, value)
    if type(list) ~= "table" or value == nil then return true end
    for _, candidate in ipairs(list) do if candidate == value then return true end end
    return false
end

-- Si este personaje puede conseguirla; si no, qué se lo impide: "fac", "class" o "race".
function NS.DB.CollectAllowed(entry, char)
    if type(entry) ~= "table" or type(char) ~= "table" then return true end
    if (entry.fac and char.fac and entry.fac ~= char.fac) or onlyOtherCollectFaction(entry, char.fac) then
        return false, "fac"
    end
    if not includes(entry.cls, char.class) then return false, "class" end
    if not includes(entry.razas, char.race) then return false, "race" end
    return true
end

-- Los datos traen alguna que el cliente no lleva: saldría sin nombre ni icono.
local function inClient(id)
    if type(C_Spell) ~= "table" or type(C_Spell.DoesSpellExist) ~= "function" then return true end
    local ok, exists = pcall(C_Spell.DoesSpellExist, id)
    return not ok or exists ~= false
end

function NS.DB.Collect(filtro)
    if type(filtro) ~= "table" then filtro = {} end
    local texto = type(filtro.texto) == "string" and filtro.texto or nil
    local tipo = tonumber(filtro.tipo)
    local result = {}
    for _, entry in ipairs(collectList()) do
        local keep = (tipo == nil or entry.tipo == tipo) and inClient(entry.id)
        if keep then keep = contains(named(entry), texto) end
        if keep and filtro.faltan then keep = NS.DB.CollectStatus(entry) ~= "known" end
        if keep and filtro.fac then keep = not onlyOtherCollectFaction(entry, filtro.fac) end
        if keep then result[#result + 1] = entry end
    end
    return result
end

-- Origen de una montura o mascota: la misión que la da y las fuentes del objeto que la
-- enseña (vendedores con precio, botín con % y cofres). Devuelve también el total de PNJ
-- con botín para el «y N más».
function NS.DB.CollectSources(entry, fac)
    local list = {}
    local total = 0
    if type(entry) ~= "table" then return list, total end
    local itemID = type(entry.item) == "number" and entry.item > 0 and entry.item or nil
    local seenQuest = {}
    if type(entry.q) == "table" then
        for _, questID in ipairs(entry.q) do
            local quest = (((NS.Data and NS.Data.quests) or EMPTY)[questID])
            local source = { tipo = "quest", quest = questID }
            if type(quest) == "table" then
                source.nombre = localized(quest)
                source.nivel = quest[3]
            end
            applyHoliday(source, questID, itemID, nil)
            seenQuest[questID] = true
            list[#list + 1] = source
        end
    end
    local sources = type(entry.item) == "number" and entry.item > 0
        and (((NS.Data and NS.Data.itemSources) or EMPTY)[entry.item]) or nil
    if type(sources) == "table" then
        total = tonumber(sources.dn) or 0
        if type(sources.v) == "table" then
            for index = 1, #sources.v, 2 do
                local source = npcEntry("vendor", sources.v[index])
                if factionAllows(source.fac, fac) then
                    local precio = sources.v[index + 1]
                    if type(precio) == "number" and precio > 0 then source.precio = precio end
                    applyHoliday(source, nil, itemID, nil)
                    list[#list + 1] = source
                end
            end
        end
        if type(sources.d) == "table" then
            for index = 1, #sources.d, 2 do
                local source = npcEntry("drop", sources.d[index])
                if factionAllows(source.fac, fac) then
                    local pct10 = sources.d[index + 1]
                    if type(pct10) == "number" and pct10 >= 0 then source.pct = pct10 / 10 end
                    applyHoliday(source, nil, itemID, nil)
                    list[#list + 1] = source
                end
            end
        end
        if type(sources.q) == "table" then
            for _, questID in ipairs(sources.q) do
                if not seenQuest[questID] then
                    local quest = (((NS.Data and NS.Data.quests) or EMPTY)[questID])
                    local source = { tipo = "quest", quest = questID }
                    if type(quest) == "table" then
                        source.nombre = localized(quest)
                        source.nivel = quest[3]
                    end
                    applyHoliday(source, questID, itemID, nil)
                    list[#list + 1] = source
                end
            end
        end
        if type(sources.o) == "table" then
            for _, objectID in ipairs(sources.o) do
                local object = (((NS.Data and NS.Data.objects) or EMPTY)[objectID])
                local source = { tipo = "object", objeto = objectID }
                if type(object) == "table" then source.nombre = localized(object) end
                applyHoliday(source, nil, itemID, objectID)
                list[#list + 1] = source
            end
        end
    end
    return list, total
end

-- El cliente dice si la montura o la mascota ya se tienen; si ninguna vía responde, desconocido.
function NS.DB.CollectStatus(entry)
    if type(entry) ~= "table" then return "unknown" end
    local state = NS.Known and NS.Known.CollectState and NS.Known:CollectState(entry)
    if state == true then return "known" end
    if state == false then return "missing" end
    return "unknown"
end

-- Talentos de cada clase y ventajas de Legado ("legacy"): nodos agrupados por rama y, dentro,
-- por puntos requeridos. El nombre del hechizo lo da el cliente; el de los datos es respaldo.
local talentIndex = {}

local function talentSource(classID)
    if classID == "legacy" then return (NS.Data and NS.Data.legacy) or EMPTY end
    local talents = (NS.Data and NS.Data.talents) or EMPTY
    return talents[classID] or EMPTY
end

local function talentList(classID)
    local source = talentSource(classID)
    local cached = talentIndex[classID]
    if not cached or cached.source ~= source then
        local list, byNode = {}, {}
        for _, row in ipairs(source) do
            if type(row) == "table" then
                local entry = {
                    id = tonumber(row.spell) or 0,
                    node = tonumber(row.node) or 0,
                    tree = tonumber(row.tree) or 0,
                    req = tonumber(row.req) or 0,
                    max = tonumber(row.max) or 0,
                    change = row.ch,
                    cost = tonumber(row.cost),
                    class = classID,
                    name = { row.es, row.en },
                }
                local prev = tonumber(row.prev)
                if prev and prev > 0 then entry.prev = prev end
                if entry.id > 0 and entry.node > 0 then
                    list[#list + 1] = entry
                    byNode[entry.node] = entry
                end
            end
        end
        table.sort(list, function(a, b)
            if a.tree ~= b.tree then return a.tree < b.tree end
            if a.req ~= b.req then return a.req < b.req end
            if a.id ~= b.id then return a.id < b.id end
            return a.node < b.node
        end)
        cached = { source = source, list = list, byNode = byNode }
        talentIndex[classID] = cached
    end
    return cached
end

local function talentName(entry)
    if type(entry) ~= "table" then return nil end
    return spellName(entry.id) or localized(entry.name)
end

NS.DB.TalentName = talentName

-- Una rama por par es/en; el índice es el que usa `tree` en cada nodo.
function NS.DB.TalentBranches(classID)
    local flat
    if classID == "legacy" then
        flat = (NS.Data and NS.Data.legacyTrees) or EMPTY
    else
        flat = (((NS.Data and NS.Data.talentTrees) or EMPTY)[classID]) or EMPTY
    end
    local list = {}
    for index = 1, #flat - 1, 2 do
        list[#list + 1] = { flat[index], flat[index + 1] }
    end
    return list
end

function NS.DB.Talents(classID, filtro)
    if type(filtro) ~= "table" then filtro = {} end
    local texto = type(filtro.texto) == "string" and filtro.texto or nil
    local result = {}
    for _, entry in ipairs(talentList(classID).list) do
        if contains(talentName(entry), texto) then result[#result + 1] = entry end
    end
    return result
end

function NS.DB.TalentByNode(classID, nodeID)
    if type(nodeID) ~= "number" then return nil end
    return talentList(classID).byNode[nodeID]
end

-- Lo que se sabe de una montura o mascota sin fuentes: profesión que la fabrica y nota escrita a mano.
function NS.DB.CollectNote(entry)
    if type(entry) ~= "table" then return nil end
    local data = NS.Data or EMPTY
    local craft = (data.collectCraft or EMPTY)[entry.item]
    return craft and { prof = craft[1], req = craft[2] } or nil, (data.collectNotes or EMPTY)[entry.id]
end

function NS.DB.Status(entry, char)
    if type(entry) ~= "table" or type(char) ~= "table" then return "unknown" end
    if entry.category ~= nil then return otherSpellStatus(entry, char) end
    if entry.class ~= nil then return spellStatus(entry, char) end
    return "unknown"
end

function NS.DB.WhoKnows(entry, chars)
    local known, canLearn = {}, {}
    if type(chars) == "table" then
        for key, char in pairs(chars) do
            local state = NS.DB.Status(entry, char)
            if state == "known" then
                known[#known + 1] = tostring(key)
            elseif state == "available" then
                canLearn[#canLearn + 1] = tostring(key)
            end
        end
        table.sort(known)
        table.sort(canLearn)
    end
    return { known = known, canLearn = canLearn }
end
