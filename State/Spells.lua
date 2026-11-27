local ADDON, AR = ...

AR.State.spells = {}
AR.State.talents = { unspent = nil }

local spellCache = {}

local function secret(value)
    if AR.Compat:has("issecretvalue") then
        local ok, result = AR.Compat:call(issecretvalue, value)
        return ok and result == true
    end
    return false
end

local function knownSpell(spellID)
    if type(spellID) ~= "number" or secret(spellID) then
        return nil
    end
    if spellCache[spellID] ~= nil then
        return spellCache[spellID]
    end
    local fn
    if AR.Compat:has("IsPlayerSpell") then
        fn = IsPlayerSpell
    elseif AR.Compat:has("C_SpellBook.IsSpellKnown") then
        fn = C_SpellBook.IsSpellKnown
    elseif AR.Compat:has("IsSpellKnown") then
        fn = IsSpellKnown
    else
        return nil
    end
    local ok, value = AR.Compat:call(fn, spellID)
    if not ok or type(value) ~= "boolean" or secret(value) then
        return nil
    end
    spellCache[spellID] = value
    return value
end

AR.State.spells.isKnown = knownSpell

local function collect()
    local talents = AR.State.talents
    if not AR.Compat:has("C_ClassTalents.HasUnspentTalentPoints") then
        talents.unspent = nil
        return
    end
    if AR.Compat:has("InCombatLockdown") then
        local okCombat, combat = AR.Compat:call(InCombatLockdown)
        if okCombat and combat == true then
            return
        end
    end
    local ok, unspent = AR.Compat:call(C_ClassTalents.HasUnspentTalentPoints)
    if ok and type(unspent) == "boolean" and not secret(unspent) then
        talents.unspent = unspent
    else
        talents.unspent = nil
    end
end

local function clearSpellCache()
    spellCache = {}
end

AR.StateManager:Register("spells", collect, {
    "PLAYER_TALENT_UPDATE", "TRAIT_CONFIG_UPDATED", "PLAYER_LEVEL_UP",
    "SPELLS_CHANGED", "LEARNED_SPELL_IN_TAB",
})

AR.Events:On("SPELLS_CHANGED", clearSpellCache)
AR.Events:On("LEARNED_SPELL_IN_TAB", clearSpellCache)
