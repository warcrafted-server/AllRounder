local ADDON, AR = ...
local NS = AR.Learn
NS.Known = {}

local function countValues(entries)
    local total = 0
    if type(entries) == "table" then
        for _ in pairs(entries) do total = total + 1 end
    end
    return total
end

local function storedChars()
    if type(NS.db) ~= "table" then return nil end
    return NS.db.chars
end

-- En Forever UnitName devuelve el apellido aparte y el reino llega vacío a ratos: con apellido
-- la clave es «Nombre Apellido»; sin él, «Nombre-Reino», o solo el nombre si no hay reino.
local function charKey()
    local name, surname, realm
    if type(UnitName) == "function" then
        local ok, value, second = pcall(UnitName, "player")
        if ok and type(value) == "string" and value ~= "" then name = value end
        if ok and type(second) == "string" and second ~= "" then surname = second end
    end
    if not name then return nil end
    if type(GetRealmName) == "function" then
        local ok, value = pcall(GetRealmName)
        if ok and type(value) == "string" and value ~= "" then realm = value end
    end
    if surname and surname ~= realm then return name .. " " .. surname end
    if realm then return name .. "-" .. realm end
    return name
end

local function currentChar()
    local key = charKey()
    local chars = storedChars()
    if not key or not chars then return nil end
    local char = chars[key]
    if type(char) ~= "table" then return nil end
    return char
end

local function ensureChar()
    local key = charKey()
    local chars = storedChars()
    if not key or not chars then return nil end
    local char = chars[key]
    if type(char) ~= "table" then
        char = {}
        chars[key] = char
    end
    char.scanned, char.recipes, char.profs = nil, nil, nil
    return char
end

-- Sube con cada lectura del personaje: las cachés de quien consulta lo sabido se vacían al cambiar.
NS.Known.revision = 0

local function touch(char)
    NS.Known.revision = NS.Known.revision + 1
    if type(time) == "function" then
        local ok, stamp = pcall(time)
        if ok and type(stamp) == "number" then char.seen = stamp end
    end
end

local function readIdentity(char)
    if type(UnitClass) == "function" then
        local ok, _, _, classID = pcall(UnitClass, "player")
        if ok and type(classID) == "number" then char.class = classID end
    end
    if type(UnitLevel) == "function" then
        local ok, level = pcall(UnitLevel, "player")
        if ok and type(level) == "number" then char.level = level end
    end
    if type(UnitRace) == "function" then
        local ok, _, _, raceID = pcall(UnitRace, "player")
        if ok and type(raceID) == "number" then char.race = raceID end
    end
    if type(UnitFactionGroup) == "function" then
        local ok, group = pcall(UnitFactionGroup, "player")
        if ok then
            if group == "Alliance" then char.fac = "A"
            elseif group == "Horde" then char.fac = "H" end
        end
    end
end

local function spellKnownCheckers()
    local checkers = {}
    if type(IsPlayerSpell) == "function" then
        checkers[#checkers + 1] = function(id)
            local ok, known = pcall(IsPlayerSpell, id)
            return ok and known == true
        end
    end
    if type(C_SpellBook) == "table" and type(C_SpellBook.IsSpellKnown) == "function" then
        checkers[#checkers + 1] = function(id)
            local ok, known = pcall(C_SpellBook.IsSpellKnown, id)
            return ok and known == true
        end
    end
    return checkers
end

-- Sin ninguna de las dos funciones del cliente no se sabe nada: spells se queda como estaba.
local READABLE_CATEGORIES = { "weapon", "riding", "quest", "portal" }

local function readSpells(char)
    local checkers = spellKnownCheckers()
    if #checkers == 0 then return end
    local known = {}
    local function read(id)
        if type(id) ~= "number" then return end
        for _, checker in ipairs(checkers) do
            if checker(id) then
                known[id] = true
                return
            end
        end
    end
    local classSpells = type(NS.Data) == "table" and NS.Data.classSpells
    local flat = type(classSpells) == "table" and classSpells[char.class]
    if type(flat) == "table" then
        for index = 1, #flat - 2, 3 do read(flat[index]) end
    end
    -- El primer rango de algunos hechizos lo da un talento y no el instructor.
    local talents = type(NS.Data) == "table" and type(NS.Data.talents) == "table" and NS.Data.talents[char.class]
    for _, talent in ipairs(type(talents) == "table" and talents or {}) do read(talent.spell) end
    -- Armas, equitación, misiones y portales se pueden comprobar con el libro de hechizos;
    -- las mascotas de cazador y los grimorios de brujo no, y su estado queda desconocido.
    local otherSpells = type(NS.Data) == "table" and NS.Data.otherSpells
    if type(otherSpells) == "table" then
        for _, category in ipairs(READABLE_CATEGORIES) do
            local rows = otherSpells[category]
            if type(rows) == "table" then
                for id in pairs(rows) do read(id) end
            end
        end
    end
    char.spells = known
end

-- Monturas y mascotas: el cliente dice si se tienen, pero cada versión expone una vía
-- distinta. Se prueban todas y se deja en el registro cuáles existen para diagnosticar.
local collectApis
local function collectSupport()
    if collectApis then return collectApis end
    local mount = type(C_MountJournal) == "table" and C_MountJournal or nil
    local pet = type(C_PetJournal) == "table" and C_PetJournal or nil
    collectApis = {
        mountFromSpell = mount and type(mount.GetMountFromSpell) == "function",
        mountInfo = mount and type(mount.GetMountInfoByID) == "function",
        petInfo = pet and type(pet.GetPetInfoByItemID) == "function",
        petCount = pet and type(pet.GetNumCollectedInfo) == "function",
        companions = type(GetNumCompanions) == "function" and type(GetCompanionInfo) == "function",
        playerSpell = type(IsPlayerSpell) == "function",
    }
    NS.Log:Info("Colección", "funciones del cliente:",
        "C_MountJournal.GetMountFromSpell=" .. tostring(collectApis.mountFromSpell),
        "C_MountJournal.GetMountInfoByID=" .. tostring(collectApis.mountInfo),
        "C_PetJournal.GetPetInfoByItemID=" .. tostring(collectApis.petInfo),
        "C_PetJournal.GetNumCollectedInfo=" .. tostring(collectApis.petCount),
        "GetNumCompanions/GetCompanionInfo=" .. tostring(collectApis.companions),
        "IsPlayerSpell=" .. tostring(collectApis.playerSpell))
    return collectApis
end

-- La tabla devuelta lleva el ok de pcall en [1]; los retornos empiezan en [2].
local function callReturns(fn, ...)
    if type(fn) ~= "function" then return nil end
    local result = { pcall(fn, ...) }
    if result[1] ~= true then return nil end
    return result
end

-- Devuelve true (se tiene), false (el cliente confirma que no) o nil (no se puede saber).
function NS.Known:CollectState(entry)
    if type(entry) ~= "table" then return nil end
    local tipo = tonumber(entry.tipo)
    local spellID = tonumber(entry.id)
    local itemID = tonumber(entry.item)
    local apis = collectSupport()
    local mount = type(C_MountJournal) == "table" and C_MountJournal or nil
    local pet = type(C_PetJournal) == "table" and C_PetJournal or nil

    if tipo == 1 and mount and type(mount.GetMountFromSpell) == "function"
        and type(mount.GetMountInfoByID) == "function" then
        local info = callReturns(mount.GetMountFromSpell, spellID)
        local mountID = info and tonumber(info[2])
        if mountID and mountID > 0 then
            local details = callReturns(mount.GetMountInfoByID, mountID)
            -- El 11.º retorno es isCollected.
            if details and type(details[12]) == "boolean" then return details[12] end
        end
    elseif tipo == 2 and pet and type(pet.GetPetInfoByItemID) == "function"
        and type(pet.GetNumCollectedInfo) == "function" then
        local info = callReturns(pet.GetPetInfoByItemID, itemID)
        -- El 13.º retorno es speciesID.
        local speciesID = info and tonumber(info[14])
        if speciesID and speciesID > 0 then
            local count = callReturns(pet.GetNumCollectedInfo, speciesID)
            if count and type(count[2]) == "number" then return count[2] > 0 end
        end
    end

    -- Respaldo: la lista de compañeros del personaje (3.º retorno = hechizo).
    if apis.companions then
        local kind = tipo == 1 and "MOUNT" or (tipo == 2 and "CRITTER" or nil)
        if kind then
            local total = callReturns(GetNumCompanions, kind)
            local count = total and tonumber(total[2])
            if count then
                for index = 1, count do
                    local info = callReturns(GetCompanionInfo, kind, index)
                    if info and info[4] == spellID then return true end
                end
                return false
            end
        end
    end

    -- IsPlayerSpell solo confirma que se tiene; un «no» no demuestra que falte.
    if apis.playerSpell and spellID then
        local known = callReturns(IsPlayerSpell, spellID)
        if known and known[2] == true then return true end
    end
    return nil
end

function NS.Known:Current()
    return currentChar()
end

function NS.Known:Characters()
    return storedChars() or {}
end

-- Lee todo lo que se pueda ahora y devuelve cuántos hechizos quedan guardados.
function NS.Known:Scan()
    local char = ensureChar()
    if not char then return 0 end
    readIdentity(char)
    readSpells(char)
    touch(char)
    return countValues(char.spells)
end

NS.Events:On("PLAYER_LOGIN", function()
    local char = ensureChar()
    if not char then return end
    readIdentity(char)
    readSpells(char)
    touch(char)
end)

NS.Events:OnThrottled("SPELLS_CHANGED", function()
    local char = ensureChar()
    if not char then return end
    readSpells(char)
    touch(char)
end)

NS.Events:OnThrottled("LEARNED_SPELL_IN_SKILL_LINE", function()
    local char = ensureChar()
    if not char then return end
    readSpells(char)
    touch(char)
end)

NS.Events:On("PLAYER_LEVEL_UP", function(_, level)
    local char = ensureChar()
    if not char then return end
    if type(level) == "number" then char.level = level end
    readSpells(char)
    touch(char)
end)

NS.Diag:Extend("known", function()
    local char = currentChar()
    local report = { spells = 0 }
    if not char then return report end
    report.level = char.level
    report.class = char.class
    report.spells = countValues(char.spells)
    return report
end)
