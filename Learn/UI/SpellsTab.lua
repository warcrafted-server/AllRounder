local ADDON, AR = ...
local NS = AR.Learn

-- Pestaña Hechizos: categoría (clase, armas, equitación, misiones, portales, mascota y
-- grimorios), buscador, «solo lo que me falta», lista por nivel y ficha con nivel, coste,
-- quién lo enseña, quién da la misión, qué bestia lo enseña o quién vende el grimorio.
local SpellsTab = {}
local Common = NS.UI.Common
local L = NS.L

local CLASSES = { 1, 2, 3, 4, 5, 7, 8, 9, 11 }
local CATEGORIES = { "class", "weapon", "riding", "quest", "portal", "hunterPet", "warlockPet" }
-- Categorías en las que manda la clase del personaje: ahí el desplegable de clase sigue.
local CLASS_CATEGORIES = { class = true, weapon = true, quest = true }
local CATEGORY_KEYS = {
    class = "CATEGORY_CLASS",
    weapon = "CATEGORY_WEAPON",
    riding = "CATEGORY_RIDING",
    quest = "CATEGORY_QUEST",
    portal = "CATEGORY_PORTAL",
    hunterPet = "CATEGORY_HUNTER_PET",
    warlockPet = "CATEGORY_WARLOCK_PET",
}

local function saved()
    NS.charDB = type(NS.charDB) == "table" and NS.charDB or {}
    NS.charDB.spellsTab = type(NS.charDB.spellsTab) == "table" and NS.charDB.spellsTab or {}
    return NS.charDB.spellsTab
end

local function isClass(value)
    for _, classID in ipairs(CLASSES) do
        if classID == value then return true end
    end
    return false
end

local function isCategory(value)
    for _, category in ipairs(CATEGORIES) do
        if category == value then return true end
    end
    return false
end

local function defaultClass()
    local char = NS.Known:Current()
    if char and isClass(char.class) then return char.class end
    return CLASSES[1]
end

local function optionsFor()
    local options = {}
    for _, classID in ipairs(CLASSES) do
        options[#options + 1] = { value = classID, text = Common.ClassName(classID) }
    end
    return options
end

local function categoryOptions()
    local options = {}
    for _, category in ipairs(CATEGORIES) do
        options[#options + 1] = { value = category, text = L[CATEGORY_KEYS[category]] }
    end
    return options
end

local function sourceInfo(source)
    if source.tipo == "vendor" then
        local price = Common.Money(source.precio)
        return price and string.format(L.SOURCE_PRICE, price) or nil
    end
    return nil
end

local function sourceLine(source)
    local base = Common.SourceName(source)
    local parts = { base }
    local position = Common.SourcePosition(source)
    if position then parts[#parts + 1] = position end
    local info = sourceInfo(source)
    if info then parts[#parts + 1] = info end
    local eventText = Common.EventLabel(source)
    if eventText then parts[#parts + 1] = eventText end
    local line = { text = table.concat(parts, L.SOURCE_SEPARATOR) }
    if position then
        local uiMap, x, y = source.uiMap, source.x, source.y
        line.button = { text = L.MARK, mark = true, onClick = function() NS.Waypoint:Set(uiMap, x, y, base) end }
        line.onClick = function() NS.Waypoint:Show(uiMap, x, y, base) end
    end
    return line
end

local function sourceBlock(label, list, limit)
    if #list == 0 then return nil end
    limit = limit or 8
    Common.SortSources(list, Common.CurrentMap())
    local lines = {}
    for index = 1, math.min(#list, limit) do lines[#lines + 1] = sourceLine(list[index]) end
    if #list > limit then lines[#lines + 1] = { text = string.format(L.SOURCE_MORE, #list - limit) } end
    return { label = label, lines = lines }
end

local function trainerBlock(entry, fac)
    local classTrainers = NS.Data and NS.Data.classTrainers
    local npcs = NS.Data and NS.Data.npcs
    local ids
    if type(classTrainers) == "table" then ids = classTrainers[entry.class] end
    if type(ids) ~= "table" then return nil end
    local list = {}
    for _, npcID in ipairs(ids) do
        local npc = nil
        if type(npcs) == "table" then npc = npcs[npcID] end
        if type(npc) == "table" then
            local npcFac = npc[3]
            if npcFac == nil or fac == nil or npcFac == fac then
                local holiday = NS.Holidays and NS.Holidays.ForNpc
                    and NS.Holidays.ForNpc(npcID) or nil
                list[#list + 1] = {
                    tipo = "trainer", npc = npcID, nombre = Common.Localized(npc),
                    fac = npcFac, uiMap = npc[4], x = npc[5], y = npc[6],
                    holiday = holiday,
                }
            end
        end
    end
    return sourceBlock(L.SOURCE_TRAINERS, list, 8)
end

local function characterBlock(entry)
    local who = NS.DB.WhoKnows(entry, NS.Known:Characters())
    local lines = {}
    if #who.known > 0 then
        lines[#lines + 1] = { text = string.format(L.CHARACTERS_KNOW, table.concat(who.known, ", ")) }
    end
    if #who.canLearn > 0 then
        lines[#lines + 1] = { text = string.format(L.CHARACTERS_CAN, table.concat(who.canLearn, ", ")) }
    end
    if #lines == 0 then lines[1] = { text = L.CHARACTERS_NONE } end
    return { label = L.CHARACTERS, lines = lines }
end

-- Ficha de un hechizo que no es de clase: profesores, dadores de misión, bestias o grimorio.
local function otherBlocks(entry, fac, blocks)
    local sources = NS.DB.OtherSpellSources(entry, fac) or {}
    local trainers, beasts, vendors = {}, {}, {}
    for _, source in ipairs(sources) do
        if source.tipo == "beast" then
            beasts[#beasts + 1] = source
        elseif source.tipo == "vendor" then
            vendors[#vendors + 1] = source
        else
            trainers[#trainers + 1] = source
        end
    end
    local category = entry.category
    if category == "warlockPet" then
        local itemID = entry.item
        local name = Common.ItemName(itemID)
        if name then Common.RequestItem(itemID) end
        blocks[#blocks + 1] = {
            label = L.SPELL_GRIMOIRE,
            text = name or string.format(L.ITEM_FALLBACK, itemID or 0),
        }
        blocks[#blocks + 1] = sourceBlock(L.SOURCE_VENDORS, vendors, 8)
            or { label = L.SOURCE_VENDORS, text = L.SOURCE_NONE }
        return
    end

    local label = category == "quest" and L.SOURCE_QUEST_GIVERS or L.SOURCE_TRAINERS
    local trainerList = sourceBlock(label, trainers, 8)
    -- En mascota de cazador el profesor puede no existir: solo se enseña si lo hay.
    if trainerList then
        blocks[#blocks + 1] = trainerList
    elseif category ~= "hunterPet" then
        blocks[#blocks + 1] = { label = label, text = L.SOURCE_NONE }
    end
    if category == "hunterPet" then
        blocks[#blocks + 1] = sourceBlock(L.SOURCE_BEASTS, beasts, 10)
            or { label = L.SOURCE_BEASTS, text = L.SOURCE_NONE }
    end
end

-- Consejo de la guía para los hechizos de tu clase: solo interesa lo opcional y lo que se puede saltar.
local function advice(entry, char)
    if entry.category or not char or entry.class ~= char.class or not AR.UI.TrainAdvice then return nil end
    local bucket = AR.UI.TrainAdvice(entry.id)
    return (bucket == "skip" or bucket == "optional") and bucket or nil
end

function NS.UI.SpellDetail(entry)
    entry = type(entry) == "table" and entry or {}
    local char = NS.Known:Current()
    local fac = char and char.fac or nil
    local className = entry.class ~= nil and Common.ClassName(entry.class) or nil
    local category = entry.category
    local blocks = {}

    local description = Common.SpellDescription(entry.id)
    if description then blocks[#blocks + 1] = { label = L.SPELL_WHAT, text = description }
    else Common.RequestSpell(entry.id) end

    local meta = {
        type(entry.nivel) == "number" and entry.nivel > 0
            and string.format(L.SPELL_LEVEL, entry.nivel) or L.SPELL_LEVEL_UNKNOWN,
    }
    local cost = Common.Money(entry.coste)
    if cost then meta[#meta + 1] = string.format(L.SPELL_COST, cost) end
    blocks[#blocks + 1] = { label = L.SPELL_META, text = table.concat(meta, "\n") }
    local tip = NS.DB.Status(entry, char) ~= "known" and advice(entry, char) or nil
    if tip then
        blocks[#blocks + 1] = { label = L.SPELL_ADVICE, text = tip == "skip" and L.SPELL_SKIP_WHY or L.SPELL_OPTIONAL_WHY }
    end

    if category then
        otherBlocks(entry, fac, blocks)
    else
        blocks[#blocks + 1] = trainerBlock(entry, fac)
            or { label = L.SOURCE_TRAINERS, text = L.SOURCE_NONE }
    end
    blocks[#blocks + 1] = characterBlock(entry)

    local buttons = {}
    if type(entry.id) == "number" then
        local ignored = NS.Ignore:Is(entry.id)
        buttons[1] = {
            text = ignored and L.UNIGNORE or L.IGNORE,
            onClick = function()
                NS.Ignore:Toggle(entry.id)
                SpellsTab:Refresh()
            end,
        }
    end
    return {
        title = Common.SpellTitle(entry),
        subtitle = className or (category and L[CATEGORY_KEYS[category]]) or "",
        blocks = blocks,
        buttons = buttons,
    }
end

function SpellsTab:Build(parent)
    self.bar = NS.UI.Filters.New(parent, {
        placeholder = L.SEARCH_SPELLS,
        checkLabel = L.FILTER_MISSING,
        extraDropdown = true,
        onChange = function() self:Changed() end,
    })
    if self.bar then
        self.bar:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -2)
        self.bar:SetPoint("TOPRIGHT", parent, "TOPRIGHT", 0, -2)
        local state = saved()
        if self.bar.check and self.bar.check.SetChecked then self.bar.check:SetChecked(state.faltan == true) end
    end
    self.list = NS.UI.NativeList.New(parent, { top = 34, card = "spells" })
    self:Refresh()
end

function SpellsTab:Changed()
    if self.bar then
        local state = self.bar:State()
        local memory = saved()
        if isCategory(state.value) then memory.category = state.value end
        local chosen = self.bar.dropdown2 and self.bar.dropdown2:GetValue()
        if isClass(chosen) then memory.class = chosen end
        memory.faltan = state.faltan
    end
    self:Refresh()
end

-- Por disponibilidad: lo que se puede aprender ya arriba, con el coste de cada bloque.
local STATE_GROUPS = { "available", "skip", "soon", "far", "unavailable", "unknown", "known", "ignored" }
local STATE_GROUP_KEYS = {
    available = "SPELL_GROUP_AVAILABLE", skip = "SPELL_GROUP_SKIP", soon = "SPELL_GROUP_SOON", far = "SPELL_GROUP_FAR",
    unavailable = "SPELL_GROUP_UNAVAILABLE", unknown = "SPELL_GROUP_UNKNOWN",
    known = "SPELL_GROUP_KNOWN", ignored = "SPELL_GROUP_IGNORED",
}

local function levelText(level)
    return type(level) == "number" and level > 0 and string.format(L.SPELL_SECTION, level) or L.SPELL_LEVEL_UNKNOWN
end

-- Armas: un bloque por zona con maestro de armas; un arma que enseñan
-- varios maestros sale en cada uno. Las que no tienen maestro conocido van al final.
local function weaponModel(list, char, key, faltan)
    local fac = char and char.fac or nil
    local sections, map, none = {}, {}, nil
    local function sectionFor(mapKey, title)
        local section = map[mapKey]
        if not section then
            section = { key = "zone:" .. mapKey, title = title, rows = {} }
            map[mapKey] = section
            if mapKey ~= "none" then sections[#sections + 1] = section else none = section end
        end
        return section
    end
    for _, entry in ipairs(list) do
        local stateText, stateColor = Common.StateInfo(entry, char)
        local ignored = NS.Ignore:Is(entry.id)
        if ignored then stateText, stateColor = L.IGNORED, nil end
        local places, seen = {}, {}
        for _, source in ipairs(NS.DB.OtherSpellSources(entry, fac)) do
            if type(source.uiMap) == "number" and not seen[source.uiMap] then
                seen[source.uiMap] = true
                places[#places + 1] = source
            end
        end
        if #places == 0 then places[1] = false end
        if ignored and faltan then places = { false } end
        for _, source in ipairs(places) do
            local mapKey = source and tostring(source.uiMap) or "none"
            local title = source and (Common.ZoneName(source.uiMap) or string.format(L.MAP_FALLBACK, source.uiMap))
                or L.SPELL_GROUP_UNKNOWN
            if ignored and faltan then mapKey, title = "ignored", L[STATE_GROUP_KEYS.ignored] end
            local section = sectionFor(mapKey, title)
            section.rows[#section.rows + 1] = {
                key = "s" .. tostring(entry.id) .. "@" .. mapKey,
                spellID = entry.id,
                title = Common.SpellTitle(entry),
                subtitle = source and source.nombre or nil,
                meta = stateText,
                metaColor = stateColor,
                icon = Common.SpellTexture(entry.id),
                entry = entry,
                dim = ignored or nil,
                detail = function(row) return NS.UI.SpellDetail(row.entry) end,
            }
        end
    end
    local hidden = map.ignored
    if hidden then
        hidden.collapsed = true
        for index, section in ipairs(sections) do
            if section == hidden then table.remove(sections, index); break end
        end
    end
    table.sort(sections, function(a, b) return a.title < b.title end)
    if none then sections[#sections + 1] = none end
    if hidden then sections[#sections + 1] = hidden end
    for _, section in ipairs(sections) do section.count = #section.rows end
    return {
        key = key,
        sections = sections,
        empty = { title = L.EMPTY_SPELLS_TITLE, body = L.EMPTY_SPELLS_BODY, hint = L.EMPTY_HINT },
    }
end

local PRICED = { available = true, skip = true, soon = true, far = true }

local function buildModel(list, char, key, faltan)
    local byState = NS.Settings:Get("general.spellGroups") ~= false
    local sections, map = {}, {}
    for _, entry in ipairs(list) do
        local stateText, stateColor, shown = Common.StateInfo(entry, char)
        local ignored = NS.Ignore:Is(entry.id)
        if ignored then stateText, stateColor = L.IGNORED, nil end
        local tip = shown ~= "known" and advice(entry, char) or nil
        local subtitle = byState and levelText(entry.nivel) or nil
        if tip then
            local text = tip == "skip" and L.SPELL_SKIP or L.SPELL_OPTIONAL
            subtitle = subtitle and (subtitle .. L.SOURCE_SEPARATOR .. text) or text
        end
        local mapKey, title
        if byState then
            mapKey = ignored and "ignored" or (STATE_GROUP_KEYS[shown] and shown or "unknown")
            if mapKey == "available" and tip == "skip" then mapKey = "skip" end
            title = L[STATE_GROUP_KEYS[mapKey]]
        elseif ignored and faltan then
            mapKey, title = "ignored", L[STATE_GROUP_KEYS.ignored]
        else
            mapKey = tostring(entry.nivel)
            title = levelText(entry.nivel)
        end
        local section = map[mapKey]
        if not section then
            section = { key = "state:" .. mapKey, title = title, rows = {}, cost = 0, state = mapKey,
                collapsed = mapKey == "ignored" or nil }
            map[mapKey] = section
            sections[#sections + 1] = section
        end
        -- Agrupado por estado, la cabecera ya dice cuál es: a la derecha, lo que cuesta o el nivel que pide.
        local meta = stateText
        if mapKey == "available" or mapKey == "skip" then meta = Common.Money(entry.coste) or stateText
        elseif byState and (mapKey == "soon" or mapKey == "far") then meta = levelText(entry.nivel) end
        if type(entry.coste) == "number" then section.cost = section.cost + entry.coste end
        section.rows[#section.rows + 1] = {
            key = "s" .. tostring(entry.id),
            spellID = entry.id,
            title = Common.SpellTitle(entry),
            subtitle = subtitle,
            meta = meta,
            metaColor = stateColor,
            icon = Common.SpellTexture(entry.id),
            entry = entry,
            dim = ignored or tip == "skip" or nil,
            detail = function(row) return NS.UI.SpellDetail(row.entry) end,
        }
    end
    if byState then
        local order = {}
        for index, state in ipairs(STATE_GROUPS) do order[state] = index end
        table.sort(sections, function(a, b) return order[a.state] < order[b.state] end)
    end
    -- Por nivel, lo ignorado va siempre al final.
    if not byState and map.ignored then
        for index, section in ipairs(sections) do
            if section == map.ignored then table.remove(sections, index); break end
        end
        sections[#sections + 1] = map.ignored
    end
    for _, section in ipairs(sections) do
        local cost = PRICED[section.state] and Common.Money(section.cost)
        section.count = cost and #section.rows .. L.SOURCE_SEPARATOR .. cost or #section.rows
    end
    return {
        key = key,
        sections = sections,
        empty = { title = L.EMPTY_SPELLS_TITLE, body = L.EMPTY_SPELLS_BODY, hint = L.EMPTY_HINT },
    }
end

function SpellsTab:Refresh()
    if NS.InCombat() or not self.list or not self.bar then return end
    self.bar:SetTexts(L.SEARCH_SPELLS, L.FILTER_MISSING)
    local memory = saved()
    local state = self.bar:State()
    local category = isCategory(state.value) and state.value
        or (isCategory(memory.category) and memory.category) or "class"
    self.bar:SetOptions(categoryOptions(), category)

    local usesClass = CLASS_CATEGORIES[category] == true
    self.bar:SetExtraVisible(usesClass)
    local classValue
    if usesClass and self.bar.dropdown2 then
        local chosen = self.bar.dropdown2:GetValue()
        classValue = isClass(chosen) and chosen or (isClass(memory.class) and memory.class) or defaultClass()
        self.bar.dropdown2:SetOptions(optionsFor())
        self.bar.dropdown2:SetValue(classValue)
    end
    state = self.bar:State()

    local char = NS.Known:Current()
    local filtro = { texto = state.texto, faltan = state.faltan, char = char }
    local list
    if category == "class" then
        list = NS.DB.ClassSpells(classValue or defaultClass(), filtro)
    else
        if usesClass then filtro.class = classValue end
        list = NS.DB.OtherSpells(category, filtro)
    end

    local requestCount = math.min(#list, 100)
    for index = 1, requestCount do Common.RequestSpellEntry(list[index]) end

    local key = string.format("%s|%s|%s|%s", tostring(category), tostring(classValue),
        state.texto or "", state.faltan and "1" or "0")
    self.list:SetModel((category == "weapon" and weaponModel or buildModel)(list, char, key, state.faltan))
end

NS.UI.Main:RegisterTab("spells", SpellsTab)
