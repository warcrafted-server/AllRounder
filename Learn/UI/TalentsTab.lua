local ADDON, AR = ...
local NS = AR.Learn

-- Pestaña Talentos: los talentos de cada clase y las ventajas de Legado, agrupados por rama
-- y, dentro, por puntos requeridos. Es solo consulta: no se puede saber con fiabilidad
-- cuáles tiene el personaje.
local TalentsTab = {}
local Common = NS.UI.Common
local Theme = NS.UI.Theme
local L = NS.L

local CLASSES = { 1, 2, 3, 4, 5, 7, 8, 9, 11 }
local LEGACY = "legacy"
local CHANGE_KEYS = { new = "TALENT_NEW", changed = "TALENT_CHANGED" }

local function saved()
    NS.charDB = type(NS.charDB) == "table" and NS.charDB or {}
    NS.charDB.talentsTab = type(NS.charDB.talentsTab) == "table" and NS.charDB.talentsTab or {}
    return NS.charDB.talentsTab
end

local function isClass(value)
    if value == LEGACY then return true end
    for _, classID in ipairs(CLASSES) do
        if classID == value then return true end
    end
    return false
end

local function defaultClass()
    local char = NS.Known:Current()
    if char and char.class then
        for _, classID in ipairs(CLASSES) do
            if classID == char.class then return classID end
        end
    end
    return CLASSES[1]
end

local function options()
    local list = {}
    for _, classID in ipairs(CLASSES) do
        list[#list + 1] = { value = classID, text = Common.ClassName(classID) }
    end
    list[#list + 1] = { value = LEGACY, text = L.TALENT_LEGACY }
    return list
end

local function branchName(classID, index)
    local branch = NS.DB.TalentBranches(classID)[index]
    if not branch then return L.TALENT_BRANCH_UNKNOWN end
    return Common.Localized(branch) or branch[2] or L.TALENT_BRANCH_UNKNOWN
end

local function talentTitle(entry)
    return NS.DB.TalentName(entry) or string.format(L.TALENT_FALLBACK, entry and entry.id or 0)
end

local function ranksLabel(entry)
    local count = type(entry.max) == "number" and entry.max or 0
    return string.format(count == 1 and L.TALENT_RANK or L.TALENT_RANKS, count)
end

local function changeLabel(entry)
    local key = CHANGE_KEYS[entry.change]
    return key and L[key] or nil
end

local function changeColor(entry)
    if entry.change == "new" then return Theme.colors.talentNew end
    if entry.change == "changed" then return Theme.colors.talentChanged end
    return nil
end

function NS.UI.TalentDetail(entry)
    entry = type(entry) == "table" and entry or {}
    local legacy = entry.class == LEGACY
    local blocks = {}

    local meta = { branchName(entry.class, entry.tree) }
    if legacy then
        meta[#meta + 1] = string.format(L.LEGACY_COST, entry.cost or 0)
        meta[#meta + 1] = string.format(L.LEGACY_PREV_POINTS, entry.req or 0)
    else
        meta[#meta + 1] = string.format(L.TALENT_REQUIRED, entry.req or 0)
    end
    meta[#meta + 1] = ranksLabel(entry)
    local change = changeLabel(entry)
    if change then meta[#meta + 1] = change end
    blocks[#blocks + 1] = { label = L.TALENT_META, text = table.concat(meta, "\n") }

    local description = Common.SpellDescription(entry.id)
    -- La descripción puede llegar después del nombre: se pide siempre, no solo si falta el nombre.
    Common.RequestSpell(entry.id)
    blocks[#blocks + 1] = {
        label = L.TALENT_DESCRIPTION,
        text = description or L.TALENT_NO_DESCRIPTION,
    }

    local previous = entry.prev and NS.DB.TalentByNode(entry.class, entry.prev)
    local previousName
    if previous then
        previousName = talentTitle(previous)
        Common.RequestSpell(previous.id)
    elseif entry.prev then
        previousName = string.format(L.TALENT_NODE, entry.prev)
    end
    blocks[#blocks + 1] = { label = L.TALENT_PREVIOUS, text = previousName or L.TALENT_NONE }
    if legacy then
        blocks[#blocks + 1] = { label = L.TALENT_NOTE, text = L.TALENT_INCOMPLETE }
    end

    return {
        title = talentTitle(entry),
        subtitle = legacy and L.TALENT_LEGACY or Common.ClassName(entry.class) or "",
        blocks = blocks,
    }
end

function TalentsTab:Build(parent)
    self.bar = NS.UI.Filters.New(parent, {
        placeholder = L.SEARCH_TALENTS,
        noCheck = true,
        onChange = function() self:Changed() end,
    })
    if self.bar then
        self.bar:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -2)
        self.bar:SetPoint("TOPRIGHT", parent, "TOPRIGHT", 0, -2)
    end
    self.list = NS.UI.NativeList.New(parent, { top = 34, card = "talents" })
    self:Refresh()
end

function TalentsTab:Changed()
    if self.bar then
        local state = self.bar:State()
        if isClass(state.value) then saved().class = state.value end
    end
    self:Refresh()
end

local function buildModel(classID, list, key)
    local sections, map = {}, {}
    for _, entry in ipairs(list) do
        local mapKey = tostring(entry.tree)
        local section = map[mapKey]
        if not section then
            section = { key = "tree:" .. mapKey, title = branchName(classID, entry.tree), rows = {} }
            map[mapKey] = section
            sections[#sections + 1] = section
        end
        section.rows[#section.rows + 1] = {
            key = "t" .. tostring(entry.node),
            title = talentTitle(entry),
            meta = changeLabel(entry) or ranksLabel(entry),
            metaColor = changeColor(entry),
            icon = Common.SpellTexture(entry.id),
            entry = entry,
            detail = function(row) return NS.UI.TalentDetail(row.entry) end,
        }
    end
    for _, section in ipairs(sections) do section.count = #section.rows end
    return {
        key = key,
        sections = sections,
        empty = { title = L.EMPTY_TALENTS_TITLE, body = L.EMPTY_TALENTS_BODY, hint = L.EMPTY_HINT },
    }
end

function TalentsTab:Refresh()
    if NS.InCombat() or not self.list or not self.bar then return end
    self.bar:SetTexts(L.SEARCH_TALENTS)
    local memory = saved()
    local state = self.bar:State()
    local chosen = isClass(state.value) and state.value
        or (isClass(memory.class) and memory.class) or defaultClass()
    self.bar:SetOptions(options(), chosen)
    state = self.bar:State()

    local list = NS.DB.Talents(chosen, { texto = state.texto })
    for index = 1, math.min(#list, 100) do
        Common.RequestSpell(list[index].id)
    end

    local key = string.format("%s|%s", tostring(chosen), state.texto or "")
    self.list:SetModel(buildModel(chosen, list, key))
end

NS.UI.Main:RegisterTab("talents", TalentsTab)
