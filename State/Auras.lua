local ADDON, AR = ...

local function isSecret(value)
    if not AR.Compat:has("issecretvalue") then return false end
    local ok, secret = AR.Compat:call(issecretvalue, value)
    return ok and secret == true
end

local function field(aura, name)
    local value = aura[name]
    if isSecret(value) then return nil end
    return value
end

local function collect(state)
    if state.inCombat then return end
    local auras = {}
    if AR.Compat:has("C_UnitAuras.GetAuraDataByIndex") then
        for index = 1, 40 do
            local ok, aura = AR.Compat:call(C_UnitAuras.GetAuraDataByIndex, "player", index, "HELPFUL")
            if not ok or type(aura) ~= "table" then break end
            local spellId = field(aura, "spellId")
            local name = field(aura, "name")
            local expirationTime = field(aura, "expirationTime")
            local applications = field(aura, "applications")
            if spellId ~= nil or name ~= nil or expirationTime ~= nil then
                auras[#auras + 1] = {
                    spellId = spellId,
                    name = name,
                    expirationTime = expirationTime,
                    applications = applications,
                }
            end
        end
    end
    state.auras = auras
end

AR.StateManager:Register("auras", collect, {
    "UNIT_AURA", "PLAYER_REGEN_ENABLED", "PLAYER_REGEN_DISABLED",
})
