local ADDON, AR = ...

local ClassTab = {}
local DEFAULT_ICON = "Interface\\Icons\\INV_Misc_Book_09"
local ICONS = {
    spec = "Interface\\Icons\\INV_Misc_Book_11",
    rotation = "Interface\\Icons\\Ability_DualWield",
    talents = "Interface\\Icons\\Ability_Marksmanship",
    stats = "Interface\\Icons\\INV_Misc_Note_01",
    quest = "Interface\\GossipFrame\\AvailableQuestIcon",
    active = "Interface\\GossipFrame\\ActiveQuestIcon",
    level = "Interface\\Icons\\INV_Misc_PocketWatch_01",
}
local PREFERRED = { DRUID = "feral", HUNTER = "beast-mastery", MAGE = "frost", PALADIN = "retribution", PRIEST = "shadow", ROGUE = "combat", SHAMAN = "enhancement", WARLOCK = "affliction", WARRIOR = "arms" }

local function inCombat()
    if AR.State and AR.State.inCombat then return true end
    if AR.Compat:has("InCombatLockdown") then
        local ok, value = AR.Compat:call(InCombatLockdown)
        return ok and value == true
    end
    return false
end

local function name(entry)
    return AR.Data:Name(entry)
end

local function specName(spec)
    return name(spec) or spec.key
end

local function selectedSpec(class, guide)
    local specs = guide and guide.specs or {}
    if #specs == 0 then return nil end
    local saved = AllRounderCharDB and AllRounderCharDB.spec
    if type(saved) == "string" then
        for _, spec in ipairs(specs) do if spec.key == saved then return spec end end
    end
    local preferred = PREFERRED[class]
    for _, spec in ipairs(specs) do if spec.key == preferred then return spec end end
    return specs[1]
end

local function spellName(guide, id)
    local value = guide.spells and guide.spells[id]
    if value then return name({ name = value }) or tostring(id) end
    if AR.Compat:has("C_Spell.GetSpellName") then
        local ok, result = AR.Compat:call(C_Spell.GetSpellName, id)
        if ok and type(result) == "string" and result ~= "" then return result end
    end
    return tostring(id)
end

local function sameSpell(a, b)
    if a == b then return true end
    local lower = string.lower
    return lower(a or "") == lower(b or "")
end

local function spellState(class, label, ids, level)
    local data = AR.Data.classSpells and AR.Data.classSpells[class] or {}
    local minimum
    for _, spell in ipairs(data) do
        if sameSpell(name(spell), label) then
            minimum = not minimum and spell.lvl or math.min(minimum, spell.lvl)
            if AR.State.spells.isKnown(spell.id) == true then return "done", nil end
        end
    end
    for _, id in ipairs(ids) do
        if AR.State.spells.isKnown(id) == true then return "done", nil end
    end
    if minimum and minimum > level then return "next", string.format(AR.L.CLASS_LEARN_AT, minimum) end
    return "next", AR.L.CLASS_NOT_HAVE
end

local function rotationLabel(rotation)
    local labels = {}
    local parts = {}
    if rotation.role then parts[#parts + 1] = AR.L["CLASS_ROLE_" .. string.upper(rotation.role)] end
    if rotation.target then parts[#parts + 1] = AR.L["CLASS_TARGET_" .. string.upper(rotation.target)] end
    if rotation.phase then parts[#parts + 1] = AR.L["CLASS_PHASE_" .. string.upper(rotation.phase)] end
    if rotation.situation and rotation.situation:match("^dano_") then
        parts[#parts + 1] = AR.L["CLASS_" .. string.upper(rotation.situation)]
    end
    if rotation.min or rotation.max then
        parts[#parts + 1] = string.format(AR.L.CLASS_LEVEL_RANGE, rotation.min or 1, rotation.max or 60)
    end
    for _, part in ipairs(parts) do if part and part ~= "" then labels[#labels + 1] = part end end
    local result = table.concat(labels, " · ")
    if result == "" then return AR.L.CLASS_ROTATION end
    return result
end

local function rotationBlocks(spec, class, guide, level)
    local blocks, counts, rows = {}, {}, {}
    local first = spec.context ~= "subida"
    if first then
        local context = AR.L["CLASS_CONTEXT_" .. string.upper(spec.context or "mazmorra")] or AR.L.CLASS_CONTEXT_MAZMORRA
        blocks[#blocks + 1] = { text = string.format(AR.L.CLASS_NO_LEVEL_GUIDE, context) }
    end
    for _, rotation in ipairs(spec.rotation or {}) do
        local label = rotationLabel(rotation)
        counts[label] = (counts[label] or 0) + 1
        if counts[label] > 1 then label = label .. " " .. counts[label] end
        local steps = {}
        for index, step in ipairs(rotation.steps or {}) do
            local primary = spellName(guide, step.id)
            local ids, additions, seen = { step.id }, {}, { [primary] = true }
            for _, id in ipairs(step.also or {}) do
                local alt = spellName(guide, id)
                ids[#ids + 1] = id
                if not seen[alt] then seen[alt] = true; if alt ~= primary then additions[#additions + 1] = alt end end
            end
            local text = tostring(index) .. ". " .. primary
            if #additions > 0 then text = text .. " (" .. string.format(AR.L.CLASS_WITH, table.concat(additions, ", ")) .. ")" end
            local state, sub = spellState(class, primary, ids, level)
            steps[#steps + 1] = { text = text, state = state, sub = sub }
        end
        rows[#rows + 1] = { label = label, steps = steps }
    end
    for _, row in ipairs(rows) do blocks[#blocks + 1] = { label = row.label, steps = row.steps } end
    return blocks
end

local function talentGroups(talents)
    local groups = {}
    for _, talent in ipairs(talents or {}) do
        local last = groups[#groups]
        if last and last.node == talent.node then
            last.max, last.rank = talent.lvl, talent.rank
        else
            groups[#groups + 1] = { node = talent.node, name = talent.name, min = talent.lvl, max = talent.lvl, rank = talent.rank }
        end
    end
    return groups
end

local function addRoute(row, location)
    if not location or location.mapID == nil or location.x == nil or location.y == nil then return end
    row.detail.buttons = { { text = AR.L.CLASS_ROUTE, primary = true, onClick = function()
        if not inCombat() then AR.Waypoint:Mark({ mapID = location.mapID, x = location.x, y = location.y, title = row.title }, { openMap = true }) end
    end } }
end

local function buildGuide(rows, class, guide, spec, level)
    if not spec then return end
    local specLabel = specName(spec)
    local switch = { key = "class:spec", title = string.format(AR.L.CLASS_BRANCH, specLabel), subtitle = "", icon = ICONS.spec,
        detail = { title = string.format(AR.L.CLASS_BRANCH, specLabel), blocks = { { text = AR.L.CLASS_BRANCH_INFO } } } }
    if #guide.specs > 1 then
        switch.detail.buttons = { { text = AR.L.CLASS_CHANGE, primary = true, onClick = function()
            if inCombat() then return end
            local nextIndex = 1
            for index, item in ipairs(guide.specs) do if item.key == spec.key then nextIndex = index % #guide.specs + 1; break end end
            AllRounderCharDB = type(AllRounderCharDB) == "table" and AllRounderCharDB or {}
            AllRounderCharDB.spec = guide.specs[nextIndex].key
            ClassTab:Refresh()
        end } }
    end
    rows[#rows + 1] = switch
    if #(spec.rotation or {}) > 0 then
        rows[#rows + 1] = { key = "class:rotation", title = AR.L.CLASS_ROTATION, icon = ICONS.rotation,
            detail = { title = AR.L.CLASS_ROTATION, blocks = rotationBlocks(spec, class, guide, level) } }
    end
    if #(spec.talents or {}) > 0 then
        local groups, steps, nextLevel = talentGroups(spec.talents), {}, AR.L.CLASS_COMPLETE
        local nextIndex
        for index, group in ipairs(groups) do
            if group.max > level then nextLevel, nextIndex = group.min, index; break end
        end
        for index, group in ipairs(groups) do
            local talentName = name({ name = group.name }) or ""
            local text
            if group.min == group.max then
                text = string.format(AR.L.CLASS_TALENT_SINGLE, group.min, talentName, group.rank)
            else
                text = string.format(AR.L.CLASS_TALENT_RANGE, group.min, group.max, talentName, group.rank)
            end
            steps[#steps + 1] = { text = text, state = group.max <= level and "done" or (index == nextIndex and "now" or "next") }
        end
        local blocks = {}
        if AR.State.talents and AR.State.talents.unspent == true then blocks[#blocks + 1] = { text = AR.L.CLASS_UNSPENT } end
        blocks[#blocks + 1] = { label = AR.L.CLASS_TALENT_ORDER, steps = steps }
        local talentSubtitle = nextLevel == AR.L.CLASS_COMPLETE and nextLevel or string.format(AR.L.CLASS_LEVEL, nextLevel)
        rows[#rows + 1] = { key = "class:talents", title = AR.L.CLASS_TALENTS, subtitle = talentSubtitle,
            meta = AR.State.talents and AR.State.talents.unspent == true and "!" or nil,
            icon = ICONS.talents, detail = { title = AR.L.CLASS_TALENTS, subtitle = tostring(nextLevel), blocks = blocks } }
    end
    if #(spec.stats or {}) > 0 then
        local top = {}
        for index = 1, math.min(3, #spec.stats) do
            local stat = spec.stats[index]
            top[#top + 1] = AR.L["STAT_" .. string.upper(stat)] or stat
        end
        local steps = {}
        for index, stat in ipairs(spec.stats) do
            steps[#steps + 1] = { text = tostring(index) .. ". " .. (AR.L["STAT_" .. string.upper(stat)] or stat) }
        end
        local context = AR.L["CLASS_CONTEXT_" .. string.upper(spec.statsContext or "mazmorra")] or AR.L.CLASS_CONTEXT_MAZMORRA
        rows[#rows + 1] = { key = "class:stats", title = AR.L.CLASS_STATS, subtitle = table.concat(top, " > "), icon = ICONS.stats,
            detail = { title = AR.L.CLASS_STATS, subtitle = table.concat(top, " > "), blocks = {
                { label = AR.L.CLASS_STATS_ORDER, steps = steps },
                { label = string.format(AR.L.CLASS_STATS_FOR, context) },
            } } }
    end
end

local function buildTrainers(rows, class, spec)
    local spells = AR.Engine.Providers.TrainableSpells(AR.Data, AR.State) or {}
    local rotationNames = {}
    for _, rotation in ipairs(spec and spec.rotation or {}) do
        for _, step in ipairs(rotation.steps or {}) do rotationNames[spellName(AR.Data.classGuides[class] or {}, step.id)] = true end
    end
    table.sort(spells, function(a, b)
        local aName, bName = name(a) or tostring(a.id), name(b) or tostring(b.id)
        if (rotationNames[aName] == true) ~= (rotationNames[bName] == true) then return rotationNames[aName] == true end
        return (a.lvl or 0) < (b.lvl or 0)
    end)
    local title = #spells > 0 and string.format(AR.L.CLASS_TRAINABLE, #spells) or AR.L.CLASS_ALL_LEARNED
    local steps = {}
    for _, spell in ipairs(spells) do
        local spellLabel = name(spell) or tostring(spell.id)
        local text = spellLabel .. (spell.rank and string.format(AR.L.CLASS_RANK, spell.rank) or "")
        steps[#steps + 1] = { text = text, sub = spell.cost and string.format(AR.L.CLASS_COST, AR.Engine.Providers.Money(spell.cost)) or nil }
        if rotationNames[spellLabel] then steps[#steps].sub = (steps[#steps].sub and steps[#steps].sub .. " · " or "") .. AR.L.CLASS_IN_ROTATION end
    end
    if #spells == 0 and not (AR.Data.classSpells and AR.Data.classSpells[class]) then return end
    local row = { key = "class:trainer", title = title, icon = DEFAULT_ICON, detail = { title = title, blocks = #steps > 0 and { { label = AR.L.CLASS_TRAINER, steps = steps } } or {} } }
    local location = #spells > 0 and AR.Engine.Providers.NpcLocation(AR.Data, AR.Data.trainers and AR.Data.trainers[class], AR.State)
    addRoute(row, location)
    rows[#rows + 1] = row
end

local function questRows(rows, class, level)
    local sections = { inLog = {}, available = {} }
    for id, entry in pairs(AR.State.quests.inLog or {}) do
        local quest = AR.Data.quests and AR.Data.quests[id]
        for _, questClass in ipairs(quest and quest.classes or {}) do
            if questClass == class then
                local done = entry.isComplete == true
                sections.inLog[#sections.inLog + 1] = { key = "class:quest:log:" .. id, title = entry.title or name(quest) or tostring(id),
                    subtitle = done and AR.L.CLASS_COMPLETED or AR.L.CLASS_IN_PROGRESS, icon = ICONS.active, order = id,
                    detail = { title = entry.title or name(quest) or tostring(id), subtitle = done and AR.L.CLASS_COMPLETED or AR.L.CLASS_IN_PROGRESS } }
                break
            end
        end
    end
    local opportunities = AR.Engine.Providers.ClassQuests(AR.State, AR.Data) or {}
    local function questLevel(op)
        local quest = AR.Data.quests and AR.Data.quests[tonumber(tostring(op.id):match("(%d+)$"))]
        return quest and (quest.req or quest.lvl) or tonumber(op.level and op.level.min) or 0
    end
    table.sort(opportunities, function(a, b)
        local ab = (tonumber(a.level and a.level.min) or 0) > level
        local bb = (tonumber(b.level and b.level.min) or 0) > level
        if ab ~= bb then return not ab end
        local al, bl = questLevel(a), questLevel(b)
        if al ~= bl then return al < bl end
        return tostring(a.id) < tostring(b.id)
    end)
    for _, op in ipairs(opportunities) do
        local reasons = AR.Engine:FormatReasons(op)
        local title = AR.Engine:FormatTitle(op)
        local minimum = tonumber(op.level and op.level.min)
        local blocked = minimum and minimum > level
        local row = { key = op.id, title = title, subtitle = reasons[1] or "", dim = blocked, icon = ICONS.quest,
            detail = { title = title, subtitle = reasons[1] or "", blocks = { { label = AR.L.CLASS_WHY, text = table.concat(reasons, "\n") } } } }
        if blocked then row.meta = string.format(AR.L.NOW_LEVEL, minimum) else addRoute(row, op.location) end
        sections.available[#sections.available + 1] = row
    end
    table.sort(sections.inLog, function(a, b) return a.order < b.order end)
    for _, row in ipairs(sections.inLog) do rows[#rows + 1] = row end
    for _, row in ipairs(sections.available) do rows[#rows + 1] = row end
end

local function upcomingRows(rows, class, level, spec)
    local candidates = {}
    for nextLevel = level + 1, 60 do
        local spells = AR.Engine.Providers.TrainableSpells(AR.Data, AR.State, nextLevel) or {}
        local talents = {}
        for _, talent in ipairs(spec and spec.talents or {}) do if talent.lvl == nextLevel then talents[#talents + 1] = name({ name = talent.name }) or "" end end
        if #spells + #talents > 0 then
            local labels = {}
            for _, spell in ipairs(spells) do labels[#labels + 1] = name(spell) or tostring(spell.id) end
            for _, talent in ipairs(talents) do labels[#labels + 1] = talent end
            candidates[#candidates + 1] = { level = nextLevel, labels = labels }
            if #candidates == 3 then break end
        end
    end
    for _, candidate in ipairs(candidates) do
        rows[#rows + 1] = { key = "class:level:" .. candidate.level, title = string.format(AR.L.CLASS_LEVEL, candidate.level),
            subtitle = string.format(AR.L.CLASS_UPCOMING_COUNT, #candidate.labels), icon = ICONS.level,
            detail = { title = string.format(AR.L.CLASS_LEVEL, candidate.level), blocks = { { label = AR.L.CLASS_UPCOMING, steps = (function()
                local result = {}; for _, label in ipairs(candidate.labels) do result[#result + 1] = { text = label } end; return result
            end)() } } } }
    end
end

function ClassTab:Build(parent)
    self.list = AR.UI.ListDetail.New(parent)
    self:Refresh()
end

function ClassTab:Refresh()
    if inCombat() or not self.list then return end
    local class = AR.State.char and AR.State.char.class
    local guide = class and AR.Data.classGuides and AR.Data.classGuides[class]
    local spec = guide and selectedSpec(class, guide)
    local level = tonumber(AR.State.char and AR.State.char.level) or 0
    if not class then
        self.list:SetModel({ sections = {}, empty = { title = AR.L.EMPTY_CLASS_TITLE, body = AR.L.CLASS_EMPTY_BODY, hint = AR.L.CLASS_EMPTY_HINT } })
        return
    end
    local sections = {}
    local function section(title, rows)
        if #rows > 0 then sections[#sections + 1] = { title = title, rows = rows } end
    end
    local rows = {}
    if spec then
        buildGuide(rows, class, guide, spec, level)
        section(string.format(AR.L.CLASS_GUIDE, specName(spec)), rows)
    end
    rows = {}; buildTrainers(rows, class, spec); section(AR.L.CLASS_TRAINER_SECTION, rows)
    rows = {}; questRows(rows, class, level); section(AR.L.CLASS_QUESTS, rows)
    rows = {}; upcomingRows(rows, class, level, spec); section(AR.L.CLASS_UPCOMING, rows)
    self.list:SetModel({ sections = sections, empty = { title = AR.L.EMPTY_CLASS_TITLE, body = AR.L.CLASS_EMPTY_BODY, hint = AR.L.CLASS_EMPTY_HINT } })
end

AR.UI.Main:RegisterTab("class", ClassTab)
AR.Engine:OnChange(function()
    if AR.UI.Main:IsShown() and AR.UI.Main.selected == "class" and not inCombat() then AR.UI.Main:Refresh() end
end)
