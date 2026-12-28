local ADDON, AR = ...
local NS = AR.Learn
NS.PetAbilities = {}
local PetAbilities = NS.PetAbilities

local function categoryRows(category)
    local data = type(NS.Data) == "table" and NS.Data.otherSpells
    local rows = type(data) == "table" and data[category]
    return type(rows) == "table" and rows or nil
end

local function inCategory(category, spellID)
    local rows = categoryRows(category)
    return rows ~= nil and type(rows[spellID]) == "table"
end

local function refreshUI()
    local main = NS.UI and NS.UI.Main
    if main and main.IsShown and main:IsShown() and main.selected then
        pcall(main._renderTab, main, main.selected)
    end
end

-- Se guarda por personaje porque el libro de mascotas y los entrenadores son suyos.
function PetAbilities:Mark(spellID)
    spellID = tonumber(spellID)
    if not spellID then return false end
    local char = NS.Known and NS.Known:Current()
    if type(char) ~= "table" then return false end
    if type(char.petSpells) ~= "table" then char.petSpells = {} end
    if char.petSpells[spellID] then return false end
    char.petSpells[spellID] = true
    refreshUI()
    return true
end

function PetAbilities:Scanned(char)
    return type(char) == "table" and type(char.petSpells) == "table"
end

local function spellName(id)
    if type(C_Spell) == "table" and type(C_Spell.GetSpellInfo) == "function" then
        local ok, info = pcall(C_Spell.GetSpellInfo, id)
        if ok and type(info) == "table" then return info.name end
    end
    if type(GetSpellInfo) == "function" then
        local ok, name = pcall(GetSpellInfo, id)
        if ok then return name end
    end
end

local function spellRank(id)
    local getter = type(C_Spell) == "table" and C_Spell.GetSpellSubtext or GetSpellSubtext
    if type(getter) ~= "function" then return nil end
    local ok, rank = pcall(getter, id)
    if ok and type(rank) == "string" and rank ~= "" then return rank end
end

local function rankNumber(rank)
    return type(rank) == "string" and tonumber(string.match(rank, "(%d+)")) or nil
end

-- Sin id en el tooltip del servicio se busca por nombre y rango entre las habilidades conocidas.
local function byNameAndRank(rows)
    local map = {}
    for id in pairs(rows) do
        local name = spellName(id)
        if name then map[name .. "|" .. (spellRank(id) or "")] = id end
    end
    return map
end

local function serviceSpellID(index, name, rank, rows, map)
    if type(C_TooltipInfo) == "table" and type(C_TooltipInfo.GetTrainerService) == "function" then
        local ok, data = pcall(C_TooltipInfo.GetTrainerService, index)
        local id = ok and type(data) == "table" and tonumber(data.id) or nil
        if id and type(rows[id]) == "table" then return id end
    end
    if type(name) ~= "string" then return nil end
    return map[name .. "|" .. (type(rank) == "string" and rank or "")] or map[name .. "|"]
end

-- El instructor de bestias lista todas las habilidades y muestra en gris («used») las que el
-- cazador ya sabe: solo esas se marcan. Se reconoce por sus servicios, no por el tipo de
-- instructor, que Forever no da. Misma lectura de GetTrainerServiceInfo que TrainAll.
local scanning = false

-- Con el filtro «Usado» apagado el instructor no lista lo ya aprendido: se enciende mientras se
-- lee y se deja como estaba. El TRAINER_UPDATE que provoca se ignora con scanning.
local function withUsedFilter(read)
    local getFilter, setFilter = GetTrainerServiceTypeFilter, SetTrainerServiceTypeFilter
    local restore = false
    if type(getFilter) == "function" and type(setFilter) == "function" then
        local ok, on = pcall(getFilter, "used")
        if ok and not on then restore = pcall(setFilter, "used", 1) end
    end
    scanning = true
    local ok, err = pcall(read)
    if restore then pcall(setFilter, "used", 0) end
    scanning = false
    if not ok and NS.Compat and NS.Compat.ReportError then NS.Compat.ReportError(err) end
end

local function readTrainer()
    local rows = categoryRows("hunterPet")
    local counted, count = pcall(GetNumTrainerServices)
    if not counted or type(count) ~= "number" or count <= 0 then return end
    local map = byNameAndRank(rows)
    local matched, known, lowest = {}, {}, {}
    for index = 1, count do
        local ok, name, serviceType, _, _, rank = pcall(GetTrainerServiceInfo, index)
        if ok and name then
            local id = serviceSpellID(index, name, rank, rows, map)
            if id then
                matched[#matched + 1] = id
                if serviceType == "used" then
                    known[#known + 1] = id
                else
                    local number = rankNumber(rank)
                    if number and (not lowest[name] or number < lowest[name]) then lowest[name] = number end
                end
            end
        end
    end
    if #matched == 0 then return end
    -- El instructor de Forever no lista lo aprendido ni con el filtro «Usado»: solo ofrece desde el
    -- rango siguiente («Bramido (Rango 5)» pide el 4), así que los rangos por debajo ya se saben.
    for id in pairs(rows) do
        local name = spellName(id)
        local number = rankNumber(spellRank(id))
        if name and number and lowest[name] and number < lowest[name] then known[#known + 1] = id end
    end
    local char = NS.Known and NS.Known:Current()
    if type(char) ~= "table" then return end
    if type(char.petSpells) ~= "table" then char.petSpells = {} end
    char.petScan = { t = time(), services = count, matched = #matched, known = #known }
    for _, id in ipairs(known) do PetAbilities:Mark(id) end
    refreshUI()
end

local function scanTrainer()
    if scanning then return end
    local _, _, classID = UnitClass("player")
    if classID ~= 3 or not categoryRows("hunterPet") then return end
    if type(GetNumTrainerServices) ~= "function" or type(GetTrainerServiceInfo) ~= "function" then return end
    withUsedFilter(readTrainer)
end

-- «Adiestramiento de bestias» solo lista lo que el cazador sabe (lo domesticado incluido), así
-- que todo lo que coincide con una habilidad de mascota se marca.
local function scanBeastTraining()
    local _, _, classID = UnitClass("player")
    if classID ~= 3 or type(GetNumCrafts) ~= "function" or type(GetCraftInfo) ~= "function" then return end
    local rows = categoryRows("hunterPet")
    if not rows then return end
    local ok, count = pcall(GetNumCrafts)
    if not ok or type(count) ~= "number" or count <= 0 then return end
    local map = byNameAndRank(rows)
    local found = {}
    for index = 1, count do
        local good, name, rank = pcall(GetCraftInfo, index)
        if good and type(name) == "string" then
            local id = map[name .. "|" .. (type(rank) == "string" and rank or "")] or map[name .. "|"]
            if id then found[#found + 1] = id end
        end
    end
    if #found == 0 then return end
    local char = NS.Known and NS.Known:Current()
    if type(char) ~= "table" then return end
    if type(char.petSpells) ~= "table" then char.petSpells = {} end
    char.petCraftScan = { t = time(), crafts = count, known = #found }
    for _, id in ipairs(found) do PetAbilities:Mark(id) end
    refreshUI()
end

-- Forever manda el hechizo aprendido como enlace, así que el id sale de la marca |Hspell:.
local function onChatSystem(_, message)
    if issecretvalue and issecretvalue(message) then return end
    if type(message) ~= "string" or type(ERR_LEARN_SPELL_S) ~= "string" then return end
    local pattern = string.gsub(ERR_LEARN_SPELL_S, "%%s", "(.+)")
    local text = string.match(message, pattern)
    if not text then return end
    local id = tonumber(string.match(text, "|Hspell:(%d+)"))
    if id and (inCategory("hunterPet", id) or inCategory("warlockPet", id)) then
        PetAbilities:Mark(id)
    end
end

local function spellIDInReturns(rows, result)
    for index = 2, #result do
        local value = result[index]
        if type(value) == "table" then
            local nested = tonumber(value.spellID or value.id)
            if nested and type(rows[nested]) == "table" then return nested end
        elseif type(value) == "number" and type(rows[value]) == "table" then
            return value
        end
    end
    return nil
end

-- Solo se añaden hechizos: cada demonio invocado enseña los suyos y no se desmarca nada.
local function scanPetBook()
    local rows = categoryRows("warlockPet")
    if not rows then return end
    local book = type(C_SpellBook) == "table" and C_SpellBook or nil
    if book and type(book.HasPetSpells) == "function" and type(book.GetSpellBookItemInfo) == "function" then
        local bank = type(Enum) == "table" and type(Enum.SpellBookSpellBank) == "table"
            and Enum.SpellBookSpellBank.Pet or nil
        local ok, count = pcall(book.HasPetSpells)
        if not ok then return end
        count = tonumber(count) or 0
        for index = 1, count do
            local good, info = pcall(book.GetSpellBookItemInfo, index, bank)
            if good and type(info) == "table" then
                local id = tonumber(info.spellID or info.id)
                if id and type(rows[id]) == "table" then PetAbilities:Mark(id) end
            end
        end
        return
    end
    local has = type(HasPetSpells) == "function" and HasPetSpells
        or (book and type(book.HasPetSpells) == "function" and book.HasPetSpells) or nil
    if not has then return end
    local ok, count = pcall(has)
    if not ok then return end
    count = tonumber(count) or 0
    for index = 1, count do
        local id
        if type(GetSpellBookItemInfo) == "function" then
            local result = { pcall(GetSpellBookItemInfo, index, "pet") }
            if result[1] then id = spellIDInReturns(rows, result) end
        end
        if not id and type(GetSpellBookItemName) == "function" then
            local result = { pcall(GetSpellBookItemName, index, "pet") }
            if result[1] then id = spellIDInReturns(rows, result) end
        end
        if id then PetAbilities:Mark(id) end
    end
end

NS.Events:On("TRAINER_SHOW", scanTrainer)
NS.Events:On("TRAINER_UPDATE", scanTrainer)
NS.Events:On("CHAT_MSG_SYSTEM", onChatSystem)
-- Registrar un evento que el cliente no conoce da error: solo si existe la ventana de oficios antigua.
local function eventExists(event)
    if type(C_EventUtils) == "table" and type(C_EventUtils.IsEventValid) == "function" then
        return C_EventUtils.IsEventValid(event) == true
    end
    return type(GetNumCrafts) == "function"
end
for _, event in ipairs({ "CRAFT_SHOW", "CRAFT_UPDATE" }) do
    if eventExists(event) then NS.Events:On(event, scanBeastTraining) end
end
NS.Events:On("UNIT_PET", function(_, unit)
    if unit == "player" then scanPetBook() end
end)
NS.Events:On("PET_BAR_UPDATE", scanPetBook)
NS.Events:OnThrottled("SPELLS_CHANGED", scanPetBook)
