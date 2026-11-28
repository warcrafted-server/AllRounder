local ADDON, AR = ...

AR.Range = {}
local Range = AR.Range

local ITEM_RANGES = { { 5, 3912 }, { 10, 9606 }, { 15, 4559 }, { 20, 1191 }, { 30, 835 }, { 35, 1399 }, { 40, 4945 } }
local ATTACKS = {
    HUNTER = { 75 }, MAGE = { 133, 116 }, WARLOCK = { 686, 5019 }, PRIEST = { 585, 5019 },
    SHAMAN = { 403 }, DRUID = { 5176 }, PALADIN = { 879, 20271 }, WARRIOR = { 2480, 7918, 7919, 2764 },
    ROGUE = { 2480, 7918, 7919, 2764 },
}
local AUTO_SHOT = 75
local WIDEST_BAND = 15
local COLORS = { ready = { 0.2, 1, 0.2 }, far = { 1, 0.85, 0.2 }, close = { 1, 0.2, 0.2 } }
local frame, updater
local elapsed = 0
local requested = {}

local function secret(value)
    local fn = rawget(_G, "issecretvalue")
    if type(fn) ~= "function" then return false end
    local ok, result = pcall(fn, value)
    return ok and result == true
end

local function safe(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, value = pcall(fn, ...)
    if not ok or secret(value) then return nil end
    return value
end

local function api(containerName, functionName)
    local container = rawget(_G, containerName)
    return type(container) == "table" and container[functionName] or nil
end

local function number(value, fallback)
    if type(value) ~= "number" or secret(value) then return fallback end
    return value
end

local function bool(value)
    if type(value) ~= "boolean" or secret(value) then return nil end
    return value
end

local function rangeCall(fn, ...)
    if type(fn) ~= "function" then return nil, "error" end
    local ok, value = pcall(fn, ...)
    if not ok then return nil, "error" end
    if secret(value) then return nil, "secreto" end
    if type(value) ~= "boolean" then return nil, "nil" end
    return value, value and "true" or "false"
end

function Range.Evaluate(main, refs)
    if type(main) ~= "table" or type(main.max) ~= "number" or type(main.inRange) ~= "boolean" then return nil end
    if main.inRange then return { state = "ready" } end
    if (main.min or 0) > 0 then
        for _, ref in ipairs(refs or {}) do
            if ref.inRange == true and (ref.max < main.max or (ref.min < main.min and ref.max <= main.max)) then
                return { state = "close" }
            end
        end
    end
    local low, high
    for _, ref in ipairs(refs or {}) do
        if ref.inRange == false and ref.max >= main.max and (not low or ref.max > low) then low = ref.max end
    end
    for _, ref in ipairs(refs or {}) do
        if ref.inRange == true and low and ref.max > low and (not high or ref.max < high) then high = ref.max end
    end
    low = low or main.max
    return { state = "far", low = low - main.max, high = high and high - main.max or nil }
end

function Range.Format(result)
    if not result then return nil end
    if result.state == "ready" then return AR.L.RANGE_READY end
    if result.state == "close" then return AR.L.RANGE_CLOSE end
    if result.state == "far" then
        -- Sin una referencia cercana por arriba el máximo no orienta (p. ej. 5-65 m): se dice solo el mínimo.
        if result.high and result.high - result.low <= WIDEST_BAND then
            if result.low == 0 then return string.format(AR.L.RANGE_NEAR_UNDER, result.high) end
            return string.format(AR.L.RANGE_NEAR_BETWEEN, result.low, result.high)
        end
        if result.low > 0 then return string.format(AR.L.RANGE_NEAR_OVER, result.low) end
        return AR.L.RANGE_OUT
    end
end

local function spellInfo(id)
    local info = safe(api("C_Spell", "GetSpellInfo"), id)
    if type(info) ~= "table" then return nil end
    local max = number(info.maxRange)
    if not max then return nil end
    return { max = max > 0 and max or 5, min = number(info.minRange, 0), melee = max == 0 }
end

local function knownHighest(id, class)
    local base = spellInfo(id)
    if not base then return nil end
    local name = safe(api("C_Spell", "GetSpellName"), id)
    local known = AR.State.spells and AR.State.spells.isKnown
    if type(name) ~= "string" or type(known) ~= "function" then
        if type(known) == "function" and bool(safe(known, id)) == true then return id, base end
        return nil
    end
    local selected, selectedRank
    for _, spell in ipairs(AR.Data.classSpells and AR.Data.classSpells[class] or {}) do
        local same = spell.name and (spell.name.en == name or spell.name.es == name)
        if same and bool(safe(known, spell.id)) == true then
            local rank = number(spell.rank, 0)
            if not selected or rank >= selectedRank then selected, selectedRank = spell.id, rank end
        end
    end
    -- Disparo automático lo tiene todo cazador, aunque el cliente no lo dé como «conocido».
    if not selected and (id == AUTO_SHOT or bool(safe(known, id)) == true) then selected = id end
    if not selected then return nil end
    local info = spellInfo(selected)
    return info and selected or nil, info
end

-- Hechizos de la clase agrupados por alcance. Se guardan hasta que cambian los hechizos: se consultan
-- varias veces por segundo y recorrer todo el libro cada vez es un gasto inútil.
local cache

local function spellCache(class)
    if cache and cache.class == class then return cache end
    local built = { class = class, attacks = {}, groups = {} }
    local chosen, byRange = {}, {}
    for _, id in ipairs(ATTACKS[class] or {}) do
        local actual, info = knownHighest(id, class)
        if actual and not chosen[actual] then
            chosen[actual] = true
            built.attacks[#built.attacks + 1] = { id = actual, max = info.max, min = info.min }
        end
    end
    local isKnown = AR.State.spells and AR.State.spells.isKnown
    for _, spell in ipairs(AR.Data.classSpells and AR.Data.classSpells[class] or {}) do
        -- Fuera los hechizos que no son de ataque: los de mascota responden «a tiro» respecto a la mascota.
        local harmful = bool(safe(api("C_Spell", "IsSpellHarmful"), spell.id))
        if not chosen[spell.id] and harmful ~= false and bool(safe(isKnown, spell.id)) == true then
            local info = spellInfo(spell.id)
            -- Los de cuerpo a cuerpo no sirven: Golpe de raptor responde «a tiro» a cualquier distancia.
            -- Ese tramo ya lo cubre el objeto de 5 m.
            if info and not info.melee then
                local key = info.min .. ":" .. info.max
                if not byRange[key] then
                    byRange[key] = { max = info.max, min = info.min, ids = {} }
                    built.groups[#built.groups + 1] = byRange[key]
                end
                byRange[key].ids[#byRange[key].ids + 1] = spell.id
            end
        end
    end
    cache = built
    return built
end

local function spellRef(id, max, min)
    local result, resultState = rangeCall(api("C_Spell", "IsSpellInRange"), id, "target")
    return { max = max, min = min, inRange = result, kind = "spell", id = id, result = resultState }
end

-- Con all (diagnóstico) se comprueban todos los hechizos; si no, de cada alcance basta el primero que responda.
local function spellRefs(class, all)
    local spells, refs, main = spellCache(class), {}, nil
    for _, attack in ipairs(spells.attacks) do
        local ref = spellRef(attack.id, attack.max, attack.min)
        refs[#refs + 1] = ref
        if ref.inRange ~= nil then main = main or ref end
    end
    for _, group in ipairs(spells.groups) do
        for _, id in ipairs(group.ids) do
            local ref = spellRef(id, group.max, group.min)
            refs[#refs + 1] = ref
            if ref.inRange ~= nil and not all then break end
        end
    end
    return refs, main
end

local function collect(all)
    local refs, main = spellRefs(AR.State.char and AR.State.char.class or "", all)
    for _, entry in ipairs(ITEM_RANGES) do
        local max, id = entry[1], entry[2]
        if not requested[id] then
            requested[id] = true
            safe(api("C_Item", "RequestLoadItemDataByID"), id)
        end
        local result, resultState = rangeCall(api("C_Item", "IsItemInRange"), id, "target")
        refs[#refs + 1] = { max = max, min = 0, inRange = result, kind = "item", id = id, result = resultState }
    end
    local result = Range.Evaluate(main, refs)
    return result, refs, main
end

local function targetState()
    local exists = bool(safe(rawget(_G, "UnitExists"), "target"))
    local dead = bool(safe(rawget(_G, "UnitIsDead"), "target"))
    local attack = bool(safe(rawget(_G, "UnitCanAttack"), "player", "target"))
    return exists == true, dead == true, attack == true
end

function Range:Probe()
    local target, dead, attack = targetState()
    local inCombat = AR.State.inCombat == true
    if not inCombat then inCombat = bool(safe(rawget(_G, "InCombatLockdown"))) == true end
    local out = { target = target, combat = inCombat, refs = {} }
    if not target or dead or not attack then return out end
    local _, refs = collect(true)
    for _, ref in ipairs(refs) do
        out.refs[#out.refs + 1] = { kind = ref.kind, id = ref.id, max = ref.max,
            result = ref.result or "nil" }
    end
    return out
end

-- Muestra para calibrar: qué responde cada consulta a una distancia que el jugador describe.
local MAX_SAMPLES = 30
function Range:Sample(label)
    local sample = self:Probe()
    sample.label = label
    local result = collect()
    sample.text = self.Format(result)
    sample.interact = {}
    -- CheckInteractDistance está protegida en combate.
    if not sample.combat then
        for index = 1, 4 do
            local _, state = rangeCall(rawget(_G, "CheckInteractDistance"), "target", index)
            sample.interact[index] = state
        end
    end
    local position = rawget(_G, "UnitPosition")
    if type(position) == "function" then
        sample.position = safe(position, "target") ~= nil and "disponible" or "no disponible"
    end
    AllRounderDB = type(AllRounderDB) == "table" and AllRounderDB or {}
    AllRounderDB.rangeLog = type(AllRounderDB.rangeLog) == "table" and AllRounderDB.rangeLog or {}
    local log = AllRounderDB.rangeLog
    log[#log + 1] = sample
    while #log > MAX_SAMPLES do table.remove(log, 1) end
    return sample, #log
end

local function defaultPosition(target)
    target:SetPoint("CENTER", UIParent, "CENTER", 0, -110)
end

local function build()
    if frame then return end
    frame = CreateFrame("Frame", nil, UIParent)
    frame:SetSize(240, 30)
    frame:SetFrameStrata("MEDIUM")
    frame.text = AR.UI.Widgets.CreateText(frame, "normal", COLORS.far)
    frame.text:SetPoint("CENTER", frame, "CENTER", 0, 0)
    AR.Screen:Register("range", frame, defaultPosition)
    frame:Hide()
    frame:SetScale(AR.Settings:Get("screen.rangeScale") or 1)
    updater = CreateFrame("Frame", nil, UIParent)
    updater:SetScript("OnUpdate", function(_, delta)
        elapsed = elapsed + (delta or 0)
        if elapsed >= 0.2 then elapsed = 0; Range:Refresh() end
    end)
    updater:Show()
    Range.frame = frame
end

function Range:Refresh()
    if not frame then build() end
    local target, dead, attack = targetState()
    if AR.Settings:Get("screen.range") == false or not target or dead or not attack then frame:Hide(); return end
    local result = collect()
    if not result or (result.state == "ready" and AR.Settings:Get("screen.rangeReady") == false) then frame:Hide(); return end
    frame.text:SetText(self.Format(result) or "")
    frame.text:SetTextColor(unpack(COLORS[result.state] or COLORS.far))
    frame:Show()
end

AR.Settings:Define({ key = "screen.range", type = "toggle", default = true, section = "screen", label = "SCREEN_RANGE", order = 3 })
AR.Settings:Define({ key = "screen.rangeReady", type = "toggle", default = true, section = "screen", label = "SCREEN_RANGE_READY", order = 4 })
AR.Settings:Define({ key = "screen.rangeScale", type = "number", min = 0.8, max = 2, step = 0.1, percent = true, default = 1, section = "screen", label = "SCREEN_RANGE_SCALE", order = 5,
    apply = function(value) if frame then frame:SetScale(value) end end })

AR.Modules:Register("range", { setting = "screen.range", OnEnable = function() build(); Range:Refresh() end,
    OnDisable = function() if frame then frame:Hide() end end })
AR.StateManager:OnChange(function() Range:Refresh() end)
for _, event in ipairs({ "SPELLS_CHANGED", "PLAYER_ENTERING_WORLD" }) do
    AR.Events:On(event, function() cache = nil end)
end
AR.Settings:OnChange(function() Range:Refresh() end)
AR.Events:On("PLAYER_REGEN_ENABLED", function() Range:Refresh() end)
