local ADDON, AR = ...

-- Pestaña Clase: rotación, talentos, estadísticas, qué aprender en el instructor (y qué saltarse para ahorrar oro),
-- mejoras del campamento y misiones de clase. Resumen arriba, lista a la izquierda y detalle a la derecha, con las
-- piezas nativas de UI/Native.lua.
local N = AR.UI.Native
local ClassTab = { native = true }
local UPCOMING_LEVELS = 4
local ICONS = {
    rotation = "Interface\\Icons\\Ability_DualWield",
    talents = "Interface\\Icons\\Ability_Marksmanship",
    stats = "Interface\\Icons\\INV_Misc_Note_01",
    ranks = "Interface\\Icons\\Spell_Holy_Heal",
    tips = "Interface\\Icons\\INV_Misc_Note_02",
    trainer = "Interface\\Icons\\INV_Misc_Book_09",
    level = "Interface\\Icons\\INV_Misc_PocketWatch_01",
    camp = "Interface\\Icons\\Spell_Fire_Fire",
    quest = "Interface\\GossipFrame\\AvailableQuestIcon",
    active = "Interface\\GossipFrame\\ActiveQuestIcon",
    class = "Interface\\Icons\\INV_Misc_Book_11",
    gold = "Interface\\Icons\\INV_Misc_Coin_01",
    consumable = "Interface\\Icons\\INV_Potion_51",
}
local GOLD, WHITE, GREY, GREEN, RED, ORANGE = { 1, 0.82, 0 }, { 1, 1, 1 }, { 0.5, 0.5, 0.5 }, { 0.1, 1, 0.1 }, { 1, 0.3, 0.3 }, { 1, 0.5, 0.25 }
local PREFERRED = { DRUID = "feral", HUNTER = "beast-mastery", MAGE = "frost", PALADIN = "retribution", PRIEST = "shadow", ROGUE = "combat", SHAMAN = "enhancement", WARLOCK = "affliction", WARRIOR = "arms" }
local HEALING_RANKS = { "Lesser Heal", "Heal", "Greater Heal", "Flash Heal", "Renew", "Prayer of Healing" }
local GROUPS = { "guide", "trainer", "camp", "quests" }

AR.Settings:Define({ key = "class.tips", type = "toggle", default = true, section = "class", label = "SETTINGS_CLASS_TIPS", order = 1 })
AR.Settings:Define({ key = "class.ranks", type = "toggle", default = true, section = "class", label = "SETTINGS_CLASS_RANKS", order = 2 })

local function L(key, ...)
    local value = AR.L[key] or key
    if select("#", ...) > 0 then return string.format(value, ...) end
    return value
end

local function inCombat()
    if AR.State and AR.State.inCombat then return true end
    if type(InCombatLockdown) == "function" then
        local ok, value = pcall(InCombatLockdown)
        return ok and value == true
    end
    return false
end

local function name(entry) return AR.Data:Name(entry) end
local function money(cost) return AR.Engine.Providers.Money(cost) end

local function sameSpell(a, b)
    return string.lower(a or "") == string.lower(b or "")
end

-- Datos de la clase ---------------------------------------------------------------------------------------------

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
    local value = guide and guide.spells and guide.spells[id]
    if value then return name({ name = value }) or tostring(id) end
    if C_Spell and type(C_Spell.GetSpellName) == "function" then
        local ok, result = pcall(C_Spell.GetSpellName, id)
        if ok and type(result) == "string" and result ~= "" then return result end
    end
    return tostring(id)
end

local function classSpells(class)
    return AR.Data.classSpells and AR.Data.classSpells[class] or {}
end

-- Conoce el hechizo por id o por cualquier rango del mismo nombre; devuelve también el id conocido, para el icono.
local function spellKnown(class, label, id)
    local isKnown = AR.State.spells and AR.State.spells.isKnown
    if type(isKnown) ~= "function" then return false end
    if isKnown(id) == true then return true, id end
    for _, spell in ipairs(classSpells(class)) do
        if sameSpell(name(spell), label) and isKnown(spell.id) == true then return true, spell.id end
    end
    return false
end

-- Primer nivel en que el instructor enseña un hechizo con ese nombre; nil si no lo enseña (talento, misión…).
local function learnLevel(class, label)
    local level
    for _, spell in ipairs(classSpells(class)) do
        if sameSpell(name(spell), label) and (not level or (spell.lvl or 0) < level) then level = spell.lvl end
    end
    return level
end

local function playerLevel()
    return tonumber(AR.State.char and AR.State.char.level) or 0
end

local function className(class)
    local names = LOCALIZED_CLASS_NAMES_MALE
    return type(names) == "table" and names[class] or class
end

local function specName(spec)
    return spec and (name(spec) or spec.key) or ""
end

local function rotationLabel(rotation)
    local parts = {}
    if rotation.role then parts[#parts + 1] = AR.L["CLASS_ROLE_" .. string.upper(rotation.role)] end
    if rotation.target then parts[#parts + 1] = AR.L["CLASS_TARGET_" .. string.upper(rotation.target)] end
    if rotation.phase and rotation.phase ~= "prioridad" then parts[#parts + 1] = AR.L["CLASS_PHASE_" .. string.upper(rotation.phase)] end
    if rotation.situation and rotation.situation:match("^dano_") then
        parts[#parts + 1] = AR.L["CLASS_" .. string.upper(rotation.situation)]
    end
    if rotation.min or rotation.max then
        parts[#parts + 1] = L("CLASS_LEVEL_RANGE", rotation.min or 1, rotation.max or 60)
    end
    local labels = {}
    for _, part in ipairs(parts) do if part and part ~= "" then labels[#labels + 1] = part end end
    local result = table.concat(labels, " · ")
    if result == "" then return L("CLASS_ROTATION") end
    return result
end

-- Pasos de una lista de rotación: los que conoces en blanco y numerados; los que aún no, en gris con su nivel.
local function rotationSteps(class, guide, rotation, level)
    if (rotation.desde and level < rotation.desde) or (rotation.hasta and level > rotation.hasta) then return nil end
    local steps, seen, number = {}, {}, 0
    for _, step in ipairs(rotation.steps or {}) do
        -- «alt» sustituye al hechizo principal mientras no se conoce; «also» lo acompaña.
        local id = step.id
        if step.alt and not spellKnown(class, spellName(guide, id), id) then
            for _, other in ipairs(step.alt) do
                if spellKnown(class, spellName(guide, other), other) then id = other; break end
            end
        end
        local primary = spellName(guide, id)
        local known, knownID = spellKnown(class, primary, id)
        local extras = {}
        for _, other in ipairs(step.also or {}) do
            local label = spellName(guide, other)
            local otherKnown, otherID = spellKnown(class, label, other)
            if otherKnown then extras[#extras + 1] = { name = label, id = otherID } end
        end
        if not known and #extras > 0 then
            primary, known, knownID = extras[1].name, true, extras[1].id
            table.remove(extras, 1)
        end
        if not seen[primary] then
            seen[primary] = true
            local names = {}
            for _, extra in ipairs(extras) do if extra.name ~= primary then names[#names + 1] = extra.name end end
            local note = step.note and AR.L["CLASS_NOTE_" .. string.upper(step.note)] or nil
            local sub
            if #names > 0 then sub = L("CLASS_WITH", table.concat(names, ", ")) end
            if note then sub = sub and (note .. " · " .. sub) or note end
            if known then
                number = number + 1
                steps[#steps + 1] = { text = number .. ". " .. primary, sub = sub, spell = knownID or id,
                    icon = N.SpellIcon(knownID or id) or ICONS.rotation, known = true }
            else
                local at = learnLevel(class, primary)
                steps[#steps + 1] = { text = primary, sub = sub, spell = id, icon = N.SpellIcon(id) or ICONS.rotation,
                    dim = true, meta = at and L("CLS_AT_LEVEL", at) or L("CLS_TALENT_OR_QUEST") }
            end
        end
    end
    return steps, number
end

-- Rotaciones de la rama sin repetir las listas que, a tu nivel, quedan iguales.
local function rotations(class, guide, spec, level)
    local result, counts = {}, {}
    for index, rotation in ipairs(spec.rotation or {}) do
        local steps, known = rotationSteps(class, guide, rotation, level)
        if steps and #steps > 0 then
            local label = rotationLabel(rotation)
            local signature = label
            for _, step in ipairs(steps) do signature = signature .. "|" .. step.text end
            local duplicate = false
            for _, other in ipairs(result) do if other.signature == signature then duplicate = true; break end end
            if not duplicate then
                counts[label] = (counts[label] or 0) + 1
                local title = counts[label] > 1 and (label .. " " .. counts[label]) or label
                result[#result + 1] = { key = "class:rotation:" .. index, title = title, steps = steps, known = known, signature = signature }
            end
        end
    end
    return result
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

-- Un renglón por talento, aunque la guía reparta sus puntos en varias tandas: rango que toca a tu nivel y el final.
local function talentsAtLevel(talents, level)
    local rows, byNode = {}, {}
    for _, talent in ipairs(talents or {}) do
        local row = byNode[talent.node]
        if not row and talent.lvl <= level then
            row = { name = talent.name, rank = 0, final = 0 }
            byNode[talent.node], rows[#rows + 1] = row, row
        end
        if row then
            if talent.lvl <= level then row.rank = math.max(row.rank, talent.rank) end
            row.final = math.max(row.final, talent.rank)
        end
    end
    return rows
end

local function nextTalent(spec, level)
    for _, talent in ipairs(spec and spec.talents or {}) do
        if talent.lvl > level then return talent end
    end
    return nil
end

-- Instructor: «must» y la rotación se aprenden; «optional», si sobra oro; «solo» sirve para subir en solitario.
-- Si la guía de la rama trae lista y un hechizo no sale en ella, se puede saltar.
local function trainPlan(guide, spec)
    local plan = { rotation = {}, must = {}, optional = {}, solo = {}, hasList = spec and spec.train ~= nil }
    for _, rotation in ipairs(spec and spec.rotation or {}) do
        for _, step in ipairs(rotation.steps or {}) do
            plan.rotation[spellName(guide, step.id)] = true
            for _, other in ipairs(step.alt or {}) do plan.rotation[spellName(guide, other)] = true end
            for _, other in ipairs(step.also or {}) do plan.rotation[spellName(guide, other)] = true end
        end
    end
    for group, ids in pairs(spec and spec.train or {}) do
        if plan[group] then
            for _, id in ipairs(ids) do plan[group][spellName(guide, id)] = true end
        end
    end
    return plan
end

local function classify(plan, label)
    if plan.rotation[label] then return "learn", L("CLASS_IN_ROTATION") end
    if plan.must[label] then return "learn", L("CLS_TRAIN_MUST") end
    if plan.solo[label] then return "learn", L("CLASS_TRAIN_SOLO") end
    if plan.optional[label] then return "optional", L("CLS_TRAIN_OPTIONAL") end
    if plan.hasList then return "skip", L("CLS_TRAIN_SKIP") end
    return "unknown", nil
end

-- Qué dice la guía de tu rama sobre un hechizo de tu clase: «learn», «optional», «skip» o «unknown», y el porqué.
-- Lo usan Ahora, la vista Hechizos y «Entrenar todo». nil si no hay guía o el hechizo no es de tu clase.
-- spellLabel vale cuando el ID no se conoce: el instructor puede dar el del hechizo que enseña.
local advicePlan = {}
function AR.UI.TrainAdvice(spellID, spellLabel)
    local class = AR.State.char and AR.State.char.class
    local guide = class and AR.Data.classGuides and AR.Data.classGuides[class]
    local spec = guide and selectedSpec(class, guide)
    if not spec then return nil end
    if advicePlan.spec ~= spec then
        advicePlan = { spec = spec, plan = trainPlan(guide, spec), labels = {}, names = {} }
        for _, spell in ipairs(classSpells(class)) do
            local label = name(spell)
            advicePlan.labels[spell.id] = label
            if label then advicePlan.names[label] = label end
        end
    end
    local label = advicePlan.labels[spellID] or advicePlan.names[spellLabel]
    if not label then return nil end
    return classify(advicePlan.plan, label)
end

-- El mismo rango puede venir dos veces (con y sin precio): se queda uno, el que lo tiene.
local function trainable(level)
    return AR.Engine.Providers.TrainableSpells(AR.Data, AR.State, level) or {}
end

local function trainEntries(plan, spells)
    local buckets = { learn = {}, optional = {}, skip = {}, unknown = {} }
    local cost = { learn = 0, optional = 0, skip = 0, unknown = 0 }
    local unpriced = { learn = 0, optional = 0, skip = 0, unknown = 0 }
    for _, spell in ipairs(spells) do
        local label = name(spell) or tostring(spell.id)
        local bucket, why = classify(plan, label)
        local text = label .. (spell.rank and L("CLASS_RANK", spell.rank) or "")
        buckets[bucket][#buckets[bucket] + 1] = { text = text, sub = why, spell = spell.id, lvl = spell.lvl,
            icon = N.SpellIcon(spell.id) or ICONS.trainer, meta = spell.cost and money(spell.cost) or "?",
            dim = bucket == "skip" or nil }
        if spell.cost then cost[bucket] = cost[bucket] + spell.cost else unpriced[bucket] = unpriced[bucket] + 1 end
    end
    for _, list in pairs(buckets) do
        table.sort(list, function(a, b)
            if (a.lvl or 0) ~= (b.lvl or 0) then return (a.lvl or 0) < (b.lvl or 0) end
            return a.text < b.text
        end)
    end
    return buckets, cost, unpriced
end

local function trainerLocation(class)
    return AR.Engine.Providers.NpcLocation(AR.Data, AR.Data.trainers and AR.Data.trainers[class], AR.State)
end

local function healingSpec(spec)
    for _, rotation in ipairs(spec and spec.rotation or {}) do
        if rotation.role == "curacion" then return true end
    end
    return false
end

local function unlockedTips(spec, class, guide, level)
    local list = {}
    for index, tip in ipairs(spec and spec.tips or {}) do
        if (tip.lvl or 0) <= level and (not tip.spell or spellKnown(class, spellName(guide, tip.spell), tip.spell)) then
            list[#list + 1] = { tip = tip, index = index }
        end
    end
    table.sort(list, function(a, b)
        local aLevel, bLevel = a.tip.lvl or 0, b.tip.lvl or 0
        if aLevel ~= bLevel then return aLevel > bLevel end
        return a.index < b.index
    end)
    local result = {}
    for index, item in ipairs(list) do result[index] = item.tip end
    return result
end

local function campProfession(skill)
    if not skill then return nil end
    local label = AR.L["CLASS_CAMP_SKILL_" .. tostring(skill)]
    if type(label) == "string" and not label:match("^%[") then return label end
    return nil
end

local function campHasProfession(skill)
    if not skill then return false end
    local label = campProfession(skill)
    for _, profession in ipairs(AR.State.professions or {}) do
        if profession.skillLine == skill then return true end
        if label and sameSpell(profession.name, label) then return true end
    end
    return false
end

local function spellLabel(id)
    local function try(fn)
        if type(fn) ~= "function" then return nil end
        local ok, result = pcall(fn, id)
        if ok and type(result) == "string" and result ~= "" then return result end
        return nil
    end
    return try(C_Spell and C_Spell.GetSpellName) or try(C_Spell and C_Spell.GetSpellInfo) or try(GetSpellInfo)
end

local function auraActive(label)
    for _, aura in ipairs(AR.State.auras or {}) do
        if sameSpell(aura.name, label) then return true end
    end
    return false
end

-- Contenido de cada fila: { icon, title, subtitle, subtitleColor, lines, buttons } ------------------------------
-- lines: { kind = "head"|"entry"|"text", ... }; buttons: { { text, onClick, enabled } }.

local function head(lines, text) lines[#lines + 1] = { kind = "head", text = text } end
local function text(lines, value, color) lines[#lines + 1] = { kind = "text", text = value, color = color } end
local function entry(lines, data) data.kind = "entry"; lines[#lines + 1] = data end

local function rotationDetail(ctx, block)
    local lines = {}
    if ctx.spec.context and ctx.spec.context ~= "subida" then
        local context = AR.L["CLASS_CONTEXT_" .. string.upper(ctx.spec.context)] or L("CLASS_CONTEXT_MAZMORRA")
        text(lines, L("CLASS_NO_LEVEL_GUIDE", context), ORANGE)
    end
    head(lines, L("CLS_ROTATION_ORDER"))
    local pending = {}
    for _, step in ipairs(block.steps) do
        if step.known then entry(lines, step) else pending[#pending + 1] = step end
    end
    if block.known == 0 then text(lines, L("CLASS_ROTATION_EMPTY"), GREY) end
    if #pending > 0 then
        head(lines, L("CLS_ROTATION_LATER"))
        for _, step in ipairs(pending) do entry(lines, step) end
    end
    return { icon = ICONS.rotation, title = L("CLASS_ROTATION") .. ": " .. block.title,
        subtitle = L("CLS_ROTATION_SUB", ctx.level, block.known), lines = lines }
end

local function talentsDetail(ctx)
    local lines, groups = {}, talentGroups(ctx.spec.talents)
    if AR.State.talents and AR.State.talents.unspent == true then text(lines, L("CLASS_UNSPENT"), RED) end
    head(lines, L("CLASS_TALENTS_CURRENT"))
    if ctx.level < 10 then
        text(lines, L("CLASS_TALENTS_START"), GREY)
    else
        local rows = talentsAtLevel(ctx.spec.talents, ctx.level)
        for _, row in ipairs(rows) do
            entry(lines, { text = name({ name = row.name }) or "", meta = L("CLS_RANK_OF", row.rank, row.final),
                metaColor = row.rank >= row.final and GREEN or GOLD, icon = ICONS.talents })
        end
        if #rows == 0 then text(lines, L("CLASS_TALENTS_START"), GREY) end
    end
    local upcoming = false
    for _, group in ipairs(groups) do
        if group.max > ctx.level then
            if not upcoming then head(lines, L("CLS_TALENTS_NEXT")); upcoming = true end
            local from = math.max(group.min, ctx.level + 1)
            entry(lines, { text = name({ name = group.name }) or "", icon = ICONS.talents,
                meta = from == group.max and L("CLASS_LEVEL", group.max) or L("CLS_LEVELS", from, group.max),
                sub = L("CLS_UP_TO_RANK", group.rank) })
        end
    end
    local nextOne = nextTalent(ctx.spec, ctx.level)
    local subtitle = nextOne and L("CLASS_TALENT_NEXT", nextOne.lvl, name({ name = nextOne.name }) or "", nextOne.rank) or L("CLASS_COMPLETE")
    return { icon = ICONS.talents, title = L("CLASS_TALENTS"), subtitle = subtitle, lines = lines }
end

local function statName(stat) return AR.L["STAT_" .. string.upper(stat)] or stat end

local function statsDetail(ctx)
    local lines = {}
    local context = AR.L["CLASS_CONTEXT_" .. string.upper(ctx.spec.statsContext or "mazmorra")] or L("CLASS_CONTEXT_MAZMORRA")
    head(lines, L("CLASS_STATS_FOR", context))
    for index, stat in ipairs(ctx.spec.stats) do
        entry(lines, { text = index .. ". " .. statName(stat), color = index <= 3 and GOLD or WHITE })
    end
    text(lines, L("CLS_STATS_HOW"), GREY)
    local top = {}
    for index = 1, math.min(3, #ctx.spec.stats) do top[#top + 1] = statName(ctx.spec.stats[index]) end
    return { icon = ICONS.stats, title = L("CLASS_STATS"), subtitle = table.concat(top, " > "), lines = lines }
end

local function ranksDetail(ctx)
    local spells = classSpells(ctx.class)
    local isKnown = AR.State.spells and AR.State.spells.isKnown
    if type(isKnown) ~= "function" then return nil end
    local order = {}
    for index, english in ipairs(HEALING_RANKS) do order[english] = index end
    local groups = {}
    for _, spell in ipairs(spells) do
        local index = spell.name and spell.name.en and order[spell.name.en]
        if index and isKnown(spell.id) == true then
            groups[index] = groups[index] or { spell = spell, ranks = {} }
            table.insert(groups[index].ranks, { spell = spell, bonus = AR.Engine.Providers.RankBonus(spell.lvl, ctx.level) })
        end
    end
    local lines, below, all100, any = {}, 0, true, false
    for index = 1, #HEALING_RANKS do
        local group = groups[index]
        if group then
            any = true
            table.sort(group.ranks, function(a, b) return (a.spell.rank or 1) < (b.spell.rank or 1) end)
            head(lines, name(group.spell) or group.spell.name.en)
            for _, rank in ipairs(group.ranks) do
                if rank.bonus < 50 then below = below + 1 end
                if rank.bonus ~= 100 then all100 = false end
                entry(lines, { text = L("CLS_RANK_N", rank.spell.rank or 1), meta = rank.bonus .. "%", spell = rank.spell.id,
                    icon = N.SpellIcon(rank.spell.id) or ICONS.ranks,
                    metaColor = rank.bonus == 100 and GREEN or (rank.bonus < 50 and RED or GOLD),
                    sub = rank.bonus < 50 and L("CLASS_RANKS_LOW") or nil })
            end
        end
    end
    if not any then return nil end
    text(lines, L("CLASS_RANKS_TIP"), GREY)
    local subtitle
    if below > 0 then subtitle = L("CLASS_RANKS_BELOW", below)
    elseif all100 then subtitle = L("CLASS_RANKS_ALL")
    else subtitle = L("CLASS_RANKS_SOME") end
    return { icon = ICONS.ranks, title = L("CLASS_RANKS"), subtitle = subtitle, lines = lines }
end

local function tipsDetail(ctx, tips)
    local lines = {}
    for _, tip in ipairs(tips) do
        text(lines, "• " .. (name({ name = tip.text }) or ""), (tip.lvl or 0) >= ctx.level - 1 and GOLD or WHITE)
    end
    return { icon = ICONS.tips, title = L("CLASS_TIPS"), subtitle = L("CLS_TIPS_SUB"), lines = lines }
end

local function routeButton(label, location, title)
    return { text = label, enabled = location ~= nil, onClick = function()
        if location and not inCombat() then
            AR.Waypoint:Mark({ mapID = location.mapID, x = location.x, y = location.y, title = title }, { openMap = true })
        end
    end }
end

local function trainLines(plan, spells)
    local lines = {}
    local buckets, cost, unpriced = trainEntries(plan, spells)
    local sections = {
        { key = "learn", label = L("CLS_TRAIN_LEARN") },
        { key = "optional", label = L("CLS_TRAIN_IF_GOLD") },
        { key = "skip", label = L("CLS_TRAIN_SKIPPABLE") },
        { key = "unknown", label = L("CLS_TRAIN_NO_GUIDE") },
    }
    for _, section in ipairs(sections) do
        local list = buckets[section.key]
        if #list > 0 then
            head(lines, section.label .. " (" .. #list .. ")"
                .. (cost[section.key] > 0 and " · " .. money(cost[section.key]) or ""))
            for _, item in ipairs(list) do entry(lines, item) end
        end
    end
    return lines, cost, unpriced
end

-- Los hechizos del instructor repartidos en líneas de ficha: los que convienen, los opcionales y los prescindibles,
-- cada grupo con su coste. Al pasar el ratón, cada uno enseña su descripción del juego.
function AR.UI.TrainLines(spells)
    local class = AR.State.char and AR.State.char.class
    local guide = class and AR.Data.classGuides and AR.Data.classGuides[class]
    return trainLines(trainPlan(guide, selectedSpec(class, guide)), spells)
end

local function trainerDetail(ctx, spells, title, subtitle)
    local lines, cost, unpriced = trainLines(ctx.plan, spells)
    if #spells == 0 then text(lines, L("CLASS_ALL_LEARNED"), GREY) end
    if #spells > 0 then
        local summary = cost.learn > 0 and L("CLS_TRAIN_COST", money(cost.learn)) or ""
        if unpriced.learn > 0 then summary = summary .. " " .. L("CLS_TRAIN_UNPRICED", unpriced.learn) end
        local saved = cost.optional + cost.skip
        if saved > 0 then summary = summary .. "\n" .. L("CLS_TRAIN_SAVE", money(saved)) end
        summary = summary:match("^%s*(.-)$")
        if summary ~= "" then text(lines, summary, GOLD) end
        if not ctx.plan.hasList then text(lines, L("CLS_TRAIN_NO_LIST"), GREY) end
    end
    local location = trainerLocation(ctx.class)
    return { icon = ICONS.trainer, title = title, subtitle = subtitle, lines = lines,
        buttons = { routeButton(L("CLS_BTN_TRAINER"), location, L("CLASS_TRAINER_SECTION")) } }
end

local campDetail

-- Mejoras del campamento que aconseja la guía de tu rama, en líneas de ficha; nil si no hay.
function AR.UI.CampLines()
    local class = AR.State.char and AR.State.char.class
    local guide = class and AR.Data.classGuides and AR.Data.classGuides[class]
    local spec = guide and selectedSpec(class, guide)
    if not (spec and spec.camp and #spec.camp > 0) then return nil end
    return campDetail({ class = class, guide = guide, spec = spec, level = playerLevel() }).lines
end

function campDetail(ctx)
    local lines, number = {}, 0
    text(lines, L("CLASS_CAMP_INTRO"), GREY)
    local function add(item, avoid)
        local feature = AR.Data.campFeatures and AR.Data.campFeatures[item]
        if not feature then return end
        local profession = campProfession(feature.skill) or "?"
        local sub = L("CLS_CAMP_PROFESSION", profession)
        local subColor
        if not avoid and campHasProfession(feature.skill) then sub, subColor = sub .. " · " .. L("CLASS_CAMP_PLACE"), GREEN end
        local conflict = feature.conflicts and spellLabel(feature.conflicts) or nil
        if not avoid and conflict and auraActive(conflict) then
            sub, subColor = sub .. L("CLASS_CAMP_STACKS", conflict), ORANGE
        end
        local label = name({ name = feature.buff }) or ""
        if not avoid then number = number + 1; label = number .. ". " .. label end
        entry(lines, { text = label, meta = name(feature) or tostring(item), sub = sub, subColor = subColor,
            item = item, icon = N.ItemIcon(item) or ICONS.camp, dim = avoid or nil,
            color = (not avoid and number <= 3) and GOLD or nil })
    end
    head(lines, L("CLS_CAMP_BEST"))
    for _, mejora in ipairs(ctx.spec.camp) do if not mejora.avoid then add(mejora.item, false) end end
    local avoidAny = false
    for _, mejora in ipairs(ctx.spec.camp) do
        if mejora.avoid then
            if not avoidAny then head(lines, L("CLS_CAMP_AVOID")); avoidAny = true end
            add(mejora.item, true)
        end
    end
    head(lines, L("CLASS_CAMP_HOW"))
    text(lines, L("CLASS_CAMP_FIXED"), WHITE)
    return { icon = ICONS.camp, title = L("CLASS_CAMP_SECTION"), subtitle = L("CLS_CAMP_SUB", specName(ctx.spec)), lines = lines }
end

-- Plan de oro: qué pagar primero en cada hito. Precios de la guía de Wowhead «Unlocking Riding Skill & Mounts»
-- de Forever; el de la doble especialización no lo da ninguna fuente y no se inventa.
local RIDING = {
    { level = 40, spell = 33388, cost = 1000000, label = "CLS_GOLD_RIDING40" },
    { level = 60, spell = 33391, cost = 10000000, label = "CLS_GOLD_RIDING60" },
}
-- Instructores de equitación por raceID, según la misma guía.
local RIDING_TRAINERS = {
    [1] = { mapID = 1429, x = 0.842, y = 0.650 }, [2] = { mapID = 1454, x = 0.692, y = 0.132 },
    [3] = { mapID = 1426, x = 0.638, y = 0.502 }, [4] = { mapID = 1457, x = 0.386, y = 0.160 },
    [5] = { mapID = 1420, x = 0.600, y = 0.526 }, [6] = { mapID = 1412, x = 0.468, y = 0.618 },
    [7] = { mapID = 1426, x = 0.492, y = 0.480 }, [8] = { mapID = 1411, x = 0.552, y = 0.756 },
}
local CLASS_MOUNT = { PALADIN = true, WARLOCK = true }
-- Clases híbridas que cambian de papel: la doble especialización les sirve desde el primer día.
local DUAL_SPEC = { PRIEST = "HIGH", PALADIN = "HIGH", DRUID = "HIGH", SHAMAN = "HIGH", WARRIOR = "MID" }
local DUAL_SPEC_LEVEL, TRAVEL_FORM_LEVEL = 40, 30

local function playerMoney()
    if not AR.Compat:has("GetMoney") then return nil end
    local ok, value = AR.Compat:call(GetMoney)
    return ok and tonumber(value) or nil
end

local function isKnown(id)
    local check = AR.State.spells and AR.State.spells.isKnown
    return type(check) == "function" and check(id) == true
end

-- Coste de lo imprescindible y de lo opcional del instructor desde ahora hasta el nivel indicado.
local function trainerCost(ctx, fromLevel, untilLevel)
    local result = { learn = 0, optional = 0, nLearn = 0, nOptional = 0, unpriced = 0 }
    local function add(spells)
        local buckets, cost, unpriced = trainEntries(ctx.plan, spells)
        result.learn = result.learn + cost.learn + cost.unknown
        result.optional = result.optional + cost.optional
        result.nLearn = result.nLearn + #buckets.learn + #buckets.unknown
        result.nOptional = result.nOptional + #buckets.optional
        result.unpriced = result.unpriced + unpriced.learn + unpriced.unknown
    end
    if fromLevel == ctx.level then add(trainable()) end
    for nextLevel = fromLevel + 1, untilLevel do add(trainable(nextLevel)) end
    return result
end

-- Hitos que quedan: el de nivel 40 hasta que se tiene la equitación de aprendiz, el de 60 siempre después.
local function goldMilestones(ctx)
    local list = {}
    for _, riding in ipairs(RIDING) do
        if not isKnown(riding.spell) and ctx.level < riding.level + 10 then list[#list + 1] = riding end
    end
    return list
end

local function goldDetail(ctx, milestones)
    local lines = {}
    local have = playerMoney()
    if have then text(lines, L("CLS_GOLD_HAVE", money(have)), WHITE) end
    local from = ctx.level
    for _, riding in ipairs(milestones) do
        head(lines, riding.level > ctx.level and L("CLS_GOLD_UNTIL", riding.level) or L("CLS_GOLD_NOW"))
        local items, total, dualPending = {}, 0, false
        if CLASS_MOUNT[ctx.class] then
            items[#items + 1] = { text = L("CLS_GOLD_CLASS_MOUNT"), meta = L("CLS_GOLD_FREE"), metaColor = GREEN,
                sub = L("CLS_GOLD_CLASS_MOUNT_SUB", riding.level), icon = N.SpellIcon(riding.spell) or ICONS.quest }
        else
            local sub = L("CLS_GOLD_RIDING_SUB")
            if ctx.class == "DRUID" and riding.level == 40 then sub = L("CLS_GOLD_TRAVEL", TRAVEL_FORM_LEVEL) end
            items[#items + 1] = { text = L(riding.label), meta = money(riding.cost), sub = sub, spell = riding.spell,
                icon = N.SpellIcon(riding.spell) or ICONS.level }
            total = total + riding.cost
        end
        local dual = DUAL_SPEC[ctx.class]
        if riding.level == DUAL_SPEC_LEVEL then
            local dualEntry = { text = L("CLS_GOLD_DUAL"), meta = dual and "?" or "", icon = ICONS.talents,
                sub = L("CLS_GOLD_DUAL_" .. (dual or "NONE")), dim = not dual or nil }
            -- Con travel form o montura de clase gratis, la doble especialización pasa por delante de la montura.
            if dual == "HIGH" and (CLASS_MOUNT[ctx.class] or ctx.class == "DRUID") then
                table.insert(items, 1, dualEntry)
            else
                items[#items + 1] = dualEntry
            end
            dualPending = dual ~= nil
        end
        local cost = trainerCost(ctx, from, math.max(from, riding.level))
        if cost.nLearn > 0 then
            items[#items + 1] = { text = L("CLS_GOLD_TRAIN", cost.nLearn), meta = money(cost.learn), icon = ICONS.trainer,
                sub = cost.unpriced > 0 and L("CLS_TRAIN_UNPRICED", cost.unpriced) or nil }
            total = total + cost.learn
        end
        local number = 0
        for _, item in ipairs(items) do
            if not item.dim then number = number + 1; item.text = number .. ". " .. item.text end
            entry(lines, item)
        end
        if cost.nOptional > 0 then
            entry(lines, { text = L("CLS_GOLD_OPTIONAL", cost.nOptional), meta = money(cost.optional), icon = ICONS.trainer, dim = true })
        end
        local summary = L("CLS_GOLD_TOTAL", money(total)) .. (dualPending and L("CLS_GOLD_TOTAL_DUAL") or ".")
        if have then
            if have >= total then
                text(lines, summary .. "\n" .. L("CLS_GOLD_ENOUGH", money(have - total)), GREEN)
            else
                text(lines, summary .. "\n" .. L("CLS_GOLD_MISSING", money(total - have)), ORANGE)
            end
            have = math.max(0, have - total)
        else
            text(lines, summary, GOLD)
        end
        from = math.max(from, riding.level)
    end
    local raceID = AR.State.char and AR.State.char.raceID
    local trainer = not CLASS_MOUNT[ctx.class] and RIDING_TRAINERS[raceID] or nil
    local first = milestones[1]
    return { icon = ICONS.gold, title = L("CLS_GOLD_ROW"), subtitle = L("CLS_GOLD_SUB", first.level), lines = lines,
        buttons = { routeButton(L("CLS_BTN_RIDING"), trainer, L(first.label)) } }
end

-- Filas de la lista ---------------------------------------------------------------------------------------------

local function guideRows(ctx)
    local rows = {}
    if not ctx.spec then return rows end
    for _, block in ipairs(rotations(ctx.class, ctx.guide, ctx.spec, ctx.level)) do
        rows[#rows + 1] = { key = block.key, icon = ICONS.rotation, title = L("CLASS_ROTATION") .. ": " .. block.title,
            meta = tostring(block.known), detail = function() return rotationDetail(ctx, block) end }
    end
    if #(ctx.spec.talents or {}) > 0 then
        local unspent = AR.State.talents and AR.State.talents.unspent == true
        local nextOne = nextTalent(ctx.spec, ctx.level)
        rows[#rows + 1] = { key = "class:talents", icon = ICONS.talents, title = L("CLASS_TALENTS"),
            meta = unspent and "!" or (nextOne and L("CLASS_LEVEL", nextOne.lvl) or ""), color = unspent and RED or nil,
            detail = function() return talentsDetail(ctx) end }
    end
    if #(ctx.spec.stats or {}) > 0 then
        rows[#rows + 1] = { key = "class:stats", icon = ICONS.stats, title = L("CLASS_STATS"),
            meta = statName(ctx.spec.stats[1]), detail = function() return statsDetail(ctx) end }
    end
    if AR.Settings:Get("class.ranks") ~= false and ctx.level >= 20 and healingSpec(ctx.spec) then
        local detail = ranksDetail(ctx)
        if detail then
            rows[#rows + 1] = { key = "class:ranks", icon = ICONS.ranks, title = L("CLASS_RANKS"),
                detail = function() return detail end }
        end
    end
    if AR.Settings:Get("class.tips") ~= false then
        local tips = unlockedTips(ctx.spec, ctx.class, ctx.guide, ctx.level)
        if #tips > 0 then
            rows[#rows + 1] = { key = "class:tips", icon = ICONS.tips, title = L("CLASS_TIPS"), meta = tostring(#tips),
                detail = function() return tipsDetail(ctx, tips) end }
        end
    end
    return rows
end

local function trainerRows(ctx)
    local rows = {}
    if not (AR.Data.classSpells and AR.Data.classSpells[ctx.class]) then return rows end
    local now = trainable()
    local buckets = trainEntries(ctx.plan, now)
    ctx.trainNow = { spells = now, buckets = buckets }
    local label = #now > 0 and L("CLASS_TRAINABLE", #now) or L("CLASS_ALL_LEARNED")
    rows[#rows + 1] = { key = "class:trainer", icon = ICONS.trainer, title = label,
        meta = #now > 0 and L("CLS_TRAIN_OF", #buckets.learn, #now) or "", color = #buckets.learn > 0 and GREEN or nil,
        detail = function() return trainerDetail(ctx, now, L("CLS_TRAIN_NOW"), label) end }
    local milestones = goldMilestones(ctx)
    if #milestones > 0 then
        table.insert(rows, 1, { key = "class:gold", icon = ICONS.gold, title = L("CLS_GOLD_ROW"),
            meta = L("CLASS_LEVEL", milestones[1].level), detail = function() return goldDetail(ctx, milestones) end })
    end
    local found = 0
    for nextLevel = ctx.level + 1, 60 do
        local spells = trainable(nextLevel)
        if #spells > 0 then
            found = found + 1
            local levelBuckets = trainEntries(ctx.plan, spells)
            local title = L("CLASS_LEVEL", nextLevel)
            rows[#rows + 1] = { key = "class:level:" .. nextLevel, icon = ICONS.level, title = title,
                meta = L("CLS_TRAIN_OF", #levelBuckets.learn, #spells),
                detail = function() return trainerDetail(ctx, spells, title, L("CLASS_UPCOMING_SPELLS", #spells)) end }
            if found == UPCOMING_LEVELS then break end
        end
    end
    return rows
end

-- Consumibles que citan las guías de la rama: el mejor de cada tipo que ya puedes usar, el siguiente que llega en
-- menos de diez niveles y, a partir del 58, los de banda.
local CONSUMABLE_TYPES = { "food", "potion", "elixir", "flask", "scroll", "kit", "other" }
local RAID_LEVEL, NEXT_WINDOW, RAID_PER_TYPE = 58, 10, 3

local function consumablePicks(ctx)
    local byType = {}
    for _, item in ipairs(ctx.spec and ctx.spec.consumables or {}) do
        byType[item.c] = byType[item.c] or {}
        table.insert(byType[item.c], item)
    end
    local now, upcoming, raid = {}, {}, {}
    for _, kind in ipairs(CONSUMABLE_TYPES) do
        local best, nextOne, raidList = nil, nil, {}
        for _, item in ipairs(byType[kind] or {}) do
            if item.l <= ctx.level then
                -- A igual nivel, mejor lo de subida que lo de banda.
                if not best or item.l > best.l or (item.l == best.l and best.r and not item.r) then best = item end
                if item.r then raidList[#raidList + 1] = item end
            elseif item.l <= ctx.level + NEXT_WINDOW and (not nextOne or item.l < nextOne.l) then
                nextOne = item
            end
        end
        if best then now[#now + 1] = best end
        if nextOne then upcoming[#upcoming + 1] = nextOne end
        if ctx.level >= RAID_LEVEL then
            table.sort(raidList, function(a, b) if a.l ~= b.l then return a.l > b.l end return a.i < b.i end)
            for _, item in ipairs(raidList) do
                if item ~= best then
                    local count = 0
                    for _, other in ipairs(raid) do if other.c == kind then count = count + 1 end end
                    if count < RAID_PER_TYPE then raid[#raid + 1] = item end
                end
            end
        end
    end
    return now, upcoming, raid
end

local function consumableEntry(ctx, item, dim)
    local value = ctx.guide and ctx.guide.items and ctx.guide.items[item.i]
    return { text = value and name({ name = value }) or tostring(item.i), item = item.i,
        icon = N.ItemIcon(item.i) or ICONS.consumable, sub = L("CLS_CONS_" .. string.upper(item.c)),
        meta = dim and L("CLASS_LEVEL", item.l) or nil, dim = dim or nil, color = N.QualityColor(item.i) }
end

local function consumablesDetail(ctx, now, upcoming, raid)
    local lines = {}
    if #now > 0 then
        head(lines, L("CLS_CONS_NOW"))
        for _, item in ipairs(now) do entry(lines, consumableEntry(ctx, item, false)) end
    end
    if #upcoming > 0 then
        head(lines, L("CLS_CONS_NEXT"))
        for _, item in ipairs(upcoming) do entry(lines, consumableEntry(ctx, item, true)) end
    end
    if #raid > 0 then
        head(lines, L("CLS_CONS_RAID"))
        for _, item in ipairs(raid) do entry(lines, consumableEntry(ctx, item, false)) end
    end
    return { icon = ICONS.consumable, title = L("CLS_CONS_ROW"), subtitle = L("CLS_CONS_SUB", specName(ctx.spec)), lines = lines }
end

local function campRows(ctx)
    local rows = {}
    local now, upcoming, raid = consumablePicks(ctx)
    if #now + #upcoming + #raid > 0 then
        rows[#rows + 1] = { key = "class:consumables", icon = ICONS.consumable, title = L("CLS_CONS_ROW"),
            meta = tostring(#now), detail = function() return consumablesDetail(ctx, now, upcoming, raid) end }
    end
    if ctx.spec and ctx.spec.camp and #ctx.spec.camp > 0 and ctx.level >= 5 then
        rows[#rows + 1] = { key = "class:camp", icon = ICONS.camp, title = L("CLS_CAMP_ROW"),
            detail = function() return campDetail(ctx) end }
    end
    return rows
end

local function questRows(ctx)
    local rows = {}
    local inLog = {}
    for id, logEntry in pairs(AR.State.quests and AR.State.quests.inLog or {}) do
        local quest = AR.Data.quests and AR.Data.quests[id]
        for _, questClass in ipairs(quest and quest.classes or {}) do
            if questClass == ctx.class then
                local done = logEntry.isComplete == true
                local title = logEntry.title or name(quest) or tostring(id)
                local status = done and L("CLASS_COMPLETED") or L("CLASS_IN_PROGRESS")
                inLog[#inLog + 1] = { key = "class:quest:log:" .. id, order = id, icon = ICONS.active, title = title,
                    meta = status, color = done and GREEN or GOLD,
                    detail = function() return { icon = ICONS.active, title = title, subtitle = status, lines = {} } end }
                break
            end
        end
    end
    table.sort(inLog, function(a, b) return a.order < b.order end)
    for _, row in ipairs(inLog) do rows[#rows + 1] = row end
    local opportunities = AR.Engine.Providers.ClassQuests(AR.State, AR.Data) or {}
    table.sort(opportunities, function(a, b)
        local am, bm = tonumber(a.level and a.level.min) or 0, tonumber(b.level and b.level.min) or 0
        if am ~= bm then return am < bm end
        return tostring(a.id) < tostring(b.id)
    end)
    -- Las variantes por raza de una misión (6074-6076) llegan sin raza en los datos: sale una por título.
    local titles = {}
    for _, row in ipairs(rows) do titles[row.title] = true end
    for _, op in ipairs(opportunities) do
        local reasons = AR.Engine:FormatReasons(op)
        local title = AR.Engine:FormatTitle(op)
        if not titles[title] then
            titles[title] = true
            local minimum = tonumber(op.level and op.level.min)
            local blocked = minimum and minimum > ctx.level
            local r, g, b = N.DifficultyColor(minimum or ctx.level)
            rows[#rows + 1] = { key = op.id, icon = ICONS.quest, title = title,
                meta = minimum and L("CLASS_LEVEL", minimum) or "", color = blocked and GREY or { r, g, b },
                detail = function()
                    local lines = {}
                    if blocked then text(lines, L("CLS_QUEST_BLOCKED", minimum), ORANGE) end
                    head(lines, L("CLASS_WHY"))
                    for _, reason in ipairs(reasons) do text(lines, reason, WHITE) end
                    return { icon = ICONS.quest, title = title, subtitle = reasons[1] or "", lines = lines,
                        buttons = { routeButton(L("CLS_BTN_MAP"), not blocked and op.location or nil, title) } }
                end }
        end
    end
    return rows
end

-- Interfaz ------------------------------------------------------------------------------------------------------

function ClassTab:ChangeSpec()
    local ctx = self.ctx
    if inCombat() or not ctx or not ctx.guide or #ctx.guide.specs <= 1 then return end
    local nextIndex = 1
    for index, item in ipairs(ctx.guide.specs) do
        if item.key == ctx.spec.key then nextIndex = index % #ctx.guide.specs + 1; break end
    end
    AllRounderCharDB = type(AllRounderCharDB) == "table" and AllRounderCharDB or {}
    AllRounderCharDB.spec = ctx.guide.specs[nextIndex].key
    self:Refresh()
end

function ClassTab:Build(panel)
    self.root = panel
    self.list = AR.UI.NativeList.New(panel, { card = "class" })
end

local function summaryFor(self, ctx)
    local coords = type(CLASS_ICON_TCOORDS) == "table" and CLASS_ICON_TCOORDS[ctx.class]
    local title = className(ctx.class)
    if ctx.spec then title = title .. " · " .. specName(ctx.spec) end
    local lines = {}
    if AR.State.talents and AR.State.talents.unspent == true then
        lines[1] = { text = L("CLASS_UNSPENT"), color = RED }
    else
        local nextOne = nextTalent(ctx.spec, ctx.level)
        lines[1] = { text = nextOne and L("CLS_SUMMARY_TALENT", nextOne.lvl, name({ name = nextOne.name }) or "") or "" }
    end
    local now = ctx.trainNow
    if now and #now.spells > 0 then
        local cost = 0
        for _, item in ipairs(now.buckets.learn) do
            for _, spell in ipairs(now.spells) do if spell.id == item.spell and spell.cost then cost = cost + spell.cost end end
        end
        lines[2] = { text = L("CLS_SUMMARY_TRAIN", #now.buckets.learn, cost > 0 and money(cost) or "?", #now.buckets.optional + #now.buckets.skip), color = GREEN }
    else
        lines[2] = { text = L("CLS_SUMMARY_TRAINED"), color = GREY }
    end
    local location = trainerLocation(ctx.class)
    local buttons = { routeButton(L("CLS_BTN_TRAINER"), location, L("CLASS_TRAINER_SECTION")) }
    if ctx.guide and #(ctx.guide.specs or {}) > 1 then
        buttons[2] = { text = L("CLASS_CHANGE"), onClick = function() self:ChangeSpec() end }
    end
    return { icon = coords and "Interface\\Glues\\CharacterCreate\\UI-CharacterCreate-Classes" or ICONS.class,
        iconCoords = coords or nil, title = title .. "  |cffffffff" .. L("CLASS_LEVEL", ctx.level) .. "|r",
        lines = lines, buttons = buttons }
end

function ClassTab:Refresh()
    if not self.list or inCombat() then return end
    local class = AR.State.char and AR.State.char.class
    local empty = { title = L("EMPTY_CLASS_TITLE"), body = L("CLASS_EMPTY_BODY") }
    if not class then
        self.ctx, self.groups = nil, {}
        self.list:SetModel({ sections = {}, empty = empty })
        return
    end
    local guide = AR.Data.classGuides and AR.Data.classGuides[class]
    local spec = guide and selectedSpec(class, guide)
    local ctx = { class = class, guide = guide, spec = spec, level = playerLevel() }
    ctx.plan = trainPlan(guide, spec)
    self.ctx = ctx
    local builders = { guide = guideRows, trainer = trainerRows, camp = campRows, quests = questRows }
    local labels = { guide = spec and L("CLASS_GUIDE", specName(spec)) or L("CLASS_GUIDE", className(class)),
        trainer = L("CLASS_TRAINER_SECTION"), camp = L("CLS_UPGRADES_SECTION"), quests = L("CLASS_QUESTS") }
    local groups = {}
    for _, key in ipairs(GROUPS) do
        local rows = builders[key](ctx)
        if #rows > 0 then groups[#groups + 1] = { key = key, title = labels[key], rows = rows } end
    end
    self.groups = groups
    self.list:SetModel({ summary = summaryFor(self, ctx), sections = groups, empty = empty })
end

-- Fila por clave, para las pruebas y para seleccionar desde fuera.
function ClassTab:Row(key)
    for _, group in ipairs(self.groups or {}) do
        for _, row in ipairs(group.rows) do if row.key == key then return row end end
    end
    return nil
end

AR.UI.ClassTab = ClassTab
AR.UI.Main:RegisterTab("class", ClassTab)
AR.Settings:OnChange(function(key)
    if key == "class.tips" or key == "class.ranks" then ClassTab:Refresh() end
end)
AR.Engine:OnChange(function()
    if AR.UI.Main:IsShown() and AR.UI.Main.selected == "class" and not inCombat() then AR.UI.Main:Refresh() end
end)
