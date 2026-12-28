local ADDON, AR = ...
local NS = AR.Learn

-- Pestaña Colección: monturas y mascotas, agrupadas por nivel requerido, con la ficha
-- de cómo se consiguen (vendedores, botín, misiones y cofres) y cuáles faltan.
local CollectTab = {}
local Common = NS.UI.Common
local L = NS.L

local TYPES = { "all", "event", 1, 2 }

local function saved()
    NS.charDB = type(NS.charDB) == "table" and NS.charDB or {}
    NS.charDB.collectTab = type(NS.charDB.collectTab) == "table" and NS.charDB.collectTab or {}
    return NS.charDB.collectTab
end

local function isType(value)
    for _, candidate in ipairs(TYPES) do
        if candidate == value then return true end
    end
    return false
end

local function typeOptions()
    return {
        { value = "all", text = L.COLLECT_ALL },
        { value = "event", text = L.COLLECT_EVENT },
        { value = 1, text = L.COLLECT_MOUNT },
        { value = 2, text = L.COLLECT_PET },
    }
end

local function collectTitle(entry)
    return Common.SpellName(entry and entry.id)
        or Common.ItemName(entry and entry.item)
        or string.format(L.COLLECT_FALLBACK, entry and entry.id or 0)
end

local function collectIcon(entry)
    return Common.SpellTexture(entry and entry.id) or Common.ItemIcon(entry and entry.item)
end

local function sourceInfo(source)
    if source.tipo == "vendor" then
        local price = Common.Money(source.precio)
        return price and string.format(L.SOURCE_PRICE, price) or nil
    elseif source.tipo == "drop" then
        if type(source.pct) == "number" then return string.format(L.SOURCE_DROP, tostring(source.pct)) end
        return L.SOURCE_DROP_UNKNOWN
    elseif source.tipo == "quest" then
        if type(source.nivel) == "number" and source.nivel > 0 then
            return string.format(L.QUEST_LEVEL, source.nivel)
        end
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

local function sourceBlock(label, list, limit, currentMap, extra)
    if #list == 0 then return nil end
    -- Sin mapa (botín) se respeta el orden de los datos, de mayor a menor porcentaje.
    if currentMap ~= false then Common.SortSources(list, currentMap)
    else Common.EventLast(list) end
    local lines = {}
    for index = 1, math.min(#list, limit) do lines[#lines + 1] = sourceLine(list[index]) end
    if extra and extra > 0 then lines[#lines + 1] = { text = string.format(L.SOURCE_MORE, extra) } end
    return { label = label, lines = lines }
end

function NS.UI.CollectDetail(entry)
    entry = type(entry) == "table" and entry or {}
    local char = NS.Known:Current()
    local fac = char and char.fac or nil
    local blocks = {}

    local meta = {
        type(entry.nivel) == "number" and entry.nivel > 0
            and string.format(L.SPELL_LEVEL, entry.nivel) or L.SPELL_LEVEL_UNKNOWN,
    }
    if type(entry.habilidad) == "number" and entry.habilidad > 0 then
        meta[#meta + 1] = string.format(L.COLLECT_RIDING, entry.habilidad)
    end
    local blocked = NS.UI.CollectBlocked(entry, char)
    if blocked then meta[#meta + 1] = blocked end
    blocks[#blocks + 1] = { label = L.COLLECT_META, text = table.concat(meta, "\n") }

    local sources, dropTotal = NS.DB.CollectSources(entry, fac)
    local vendors, drops, quests, objects = {}, {}, {}, {}
    for _, source in ipairs(sources) do
        if source.tipo == "vendor" then
            vendors[#vendors + 1] = source
        elseif source.tipo == "drop" then
            drops[#drops + 1] = source
        elseif source.tipo == "quest" then
            quests[#quests + 1] = source
        elseif source.tipo == "object" then
            objects[#objects + 1] = source
        end
    end
    local currentMap = Common.CurrentMap()
    local found = false
    local block = sourceBlock(L.SOURCE_VENDORS, vendors, 8, currentMap)
    if block then blocks[#blocks + 1] = block; found = true end
    block = sourceBlock(L.SOURCE_DROPS, drops, 10, false, dropTotal - #drops)
    if block then blocks[#blocks + 1] = block; found = true end
    block = sourceBlock(L.SOURCE_QUESTS, quests, 8, currentMap)
    if block then blocks[#blocks + 1] = block; found = true end
    block = sourceBlock(L.SOURCE_OBJECTS, objects, 8, currentMap)
    if block then blocks[#blocks + 1] = block; found = true end
    local craft, note = NS.DB.CollectNote(entry)
    if craft then
        local prof = Common.ProfessionName(craft.prof) or ""
        blocks[#blocks + 1] = { label = L.COLLECT_CRAFT, text = craft.req > 0
            and string.format(L.MATERIAL_CRAFT, prof, craft.req) or string.format(L.MATERIAL_CRAFT_UNKNOWN, prof) }
        found = true
    end
    if note and note.box then
        Common.RequestItem(note.box)
        blocks[#blocks + 1] = { label = L.COLLECT_CONTAINER,
            text = Common.ItemName(note.box) or string.format(L.ITEM_FALLBACK, note.box) }
        found = true
    end
    if note and note.note then
        local lines = { { text = L["COLLECT_NOTE_" .. note.note] } }
        if note.uiMap then
            local title, uiMap, x, y = collectTitle(entry), note.uiMap, note.x, note.y
            lines[2] = { text = Common.SourcePosition(note),
                button = { text = L.MARK, mark = true, onClick = function() NS.Waypoint:Set(uiMap, x, y, title) end },
                onClick = function() NS.Waypoint:Show(uiMap, x, y, title) end }
        end
        blocks[#blocks + 1] = { label = L.SOURCES, lines = lines }
        found = true
    end
    if not found then
        blocks[#blocks + 1] = { label = L.SOURCES, text = L.COLLECT_UNKNOWN_ORIGIN }
    end

    return {
        title = collectTitle(entry),
        subtitle = entry.tipo == 1 and L.COLLECT_MOUNT or L.COLLECT_PET,
        blocks = blocks,
    }
end

function CollectTab:Build(parent)
    self.bar = NS.UI.Filters.New(parent, {
        placeholder = L.SEARCH_COLLECT,
        checkLabel = L.FILTER_MISSING,
        onChange = function() self:Changed() end,
    })
    if self.bar then
        self.bar:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -2)
        self.bar:SetPoint("TOPRIGHT", parent, "TOPRIGHT", 0, -2)
        local state = saved()
        if self.bar.check and self.bar.check.SetChecked then
            self.bar.check:SetChecked(state.faltan == true)
        end
    end
    self.list = NS.UI.NativeList.New(parent, { top = 34, card = "collect" })
    self:Refresh()
end

function CollectTab:Changed()
    if self.bar then
        local state = self.bar:State()
        local memory = saved()
        if isType(state.value) then memory.type = state.value end
        memory.faltan = state.faltan
    end
    self:Refresh()
end

local function classNames(list)
    local names = {}
    for index, class in ipairs(list or {}) do names[index] = Common.ClassName(class) end
    return table.concat(names, ", ")
end

local function raceNames(list)
    local names = {}
    for _, race in ipairs(list or {}) do
        local ok, info = pcall(function() return C_CreatureInfo.GetRaceInfo(race) end)
        if ok and type(info) == "table" and info.raceName then names[#names + 1] = info.raceName end
    end
    return #names > 0 and table.concat(names, ", ") or nil
end

-- Por qué no puede tenerla este personaje («Solo Horda», «Solo Mago»…); nil si puede.
function NS.UI.CollectBlocked(entry, char)
    local allowed, why = NS.DB.CollectAllowed(entry, char)
    if allowed then return nil end
    if why == "fac" then return char.fac == "A" and L.COLLECT_ONLY_HORDE or L.COLLECT_ONLY_ALLIANCE end
    local names = why == "class" and classNames(entry.cls) or raceNames(entry.razas)
    return names and string.format(L.COLLECT_ONLY, names) or L.COLLECT_ONLY_RACE
end

-- Nadie sabe aún cómo se consigue y no se tiene: va en un grupo aparte, al final y plegado.
local function unconfirmed(entry, shown)
    if shown == "known" or #(NS.DB.CollectSources(entry)) > 0 then return false end
    local craft, note = NS.DB.CollectNote(entry)
    return not craft and not note
end

local function buildModel(list, key, char)
    local sections, map = {}, {}
    for _, entry in ipairs(list) do
        local stateText, stateColor, shown = Common.StateInfo(entry)
        local level = entry.nivel
        local blocked = shown ~= "known" and NS.UI.CollectBlocked(entry, char) or nil
        local last = blocked and "blocked" or (unconfirmed(entry, shown) and "unconfirmed") or nil
        local mapKey = last or tostring(level)
        local section = map[mapKey]
        if not section then
            local title = type(level) == "number" and level > 0
                and string.format(L.SPELL_SECTION, level) or L.SPELL_LEVEL_UNKNOWN
            if last then title = last == "blocked" and L.COLLECT_BLOCKED or L.COLLECT_UNCONFIRMED end
            section = { key = "level:" .. mapKey, title = title, rows = {}, collapsed = last and true or nil }
            map[mapKey] = section
            if not last then sections[#sections + 1] = section end
        end
        section.rows[#section.rows + 1] = {
            key = "c" .. tostring(entry.id),
            spellID = entry.id,
            title = collectTitle(entry),
            subtitle = blocked,
            dim = blocked and true or nil,
            meta = stateText,
            metaColor = stateColor,
            icon = collectIcon(entry),
            entry = entry,
            detail = function(row) return NS.UI.CollectDetail(row.entry) end,
        }
    end
    for _, last in ipairs({ "blocked", "unconfirmed" }) do
        if map[last] then sections[#sections + 1] = map[last] end
    end
    for _, section in ipairs(sections) do section.count = #section.rows end
    return {
        key = key,
        sections = sections,
        empty = { title = L.EMPTY_COLLECT_TITLE, body = L.EMPTY_COLLECT_BODY, hint = L.EMPTY_HINT },
    }
end

local function eventModel(groups, filter, key)
    filter = type(filter) == "string" and filter ~= "" and filter:lower() or nil
    local function matches(title)
        if not filter or type(title) ~= "string" then return not filter end
        return title:lower():find(filter, 1, true) ~= nil
    end
    local sections = {}
    for _, group in ipairs(groups or {}) do
        local rows = {}
        for _, entry in ipairs(group.collect or {}) do
            local title = collectTitle(entry)
            if matches(title) then
                local stateText, stateColor = Common.StateInfo(entry)
                rows[#rows + 1] = {
                    key = string.format("e%dc%d", group.id, entry.id),
                    title = title,
                    meta = stateText,
                    metaColor = stateColor,
                    icon = collectIcon(entry),
                    entry = entry,
                    detail = function(row) return NS.UI.CollectDetail(row.entry) end,
                }
            end
        end
        if #rows > 0 then
            sections[#sections + 1] = { key = "event:" .. tostring(group.name), title = group.name, count = #rows, rows = rows }
        end
    end
    return {
        key = key,
        sections = sections,
        empty = { title = L.EMPTY_EVENT_TITLE, body = L.EMPTY_EVENT_BODY, hint = L.EMPTY_HINT },
    }
end

function CollectTab:SetEvent()
    saved().type = "event"
    if self.bar and self.bar.dropdown then
        self.bar.dropdown:SetValue("event")
        if not NS.InCombat() then self:Refresh() end
    end
end

function CollectTab:Refresh()
    if NS.InCombat() or not self.list or not self.bar then return end
    self.bar:SetTexts(L.SEARCH_COLLECT, L.FILTER_MISSING)
    local memory = saved()
    local state = self.bar:State()
    local chosen = isType(state.value) and state.value
        or (isType(memory.type) and memory.type) or "all"
    self.bar:SetOptions(typeOptions(), chosen)
    state = self.bar:State()

    local char = NS.Known:Current()
    if chosen == "event" then
        local groups = NS.EventRewards and NS.EventRewards.List() or {}
        for _, group in ipairs(groups) do
            for _, entry in ipairs(group.collect) do
                Common.RequestSpellEntry(entry)
                Common.RequestItem(entry.item)
            end
        end
        self.list:SetModel(eventModel(groups, state.texto, "event|" .. (state.texto or "")))
        return
    end

    local list = NS.DB.Collect({
        tipo = chosen ~= "all" and chosen or nil,
        texto = state.texto,
        faltan = state.faltan,
    })

    for index = 1, math.min(#list, 100) do
        local entry = list[index]
        Common.RequestSpellEntry(entry)
        Common.RequestItem(entry.item)
    end

    local key = string.format("%s|%s|%s", tostring(chosen), state.texto or "",
        state.faltan and "1" or "0")
    self.list:SetModel(buildModel(list, key, char))
end

NS.UI.CollectTab = CollectTab
NS.UI.Main:RegisterTab("collect", CollectTab)
