local ADDON, AR = ...

local function collect(state)
    local char = state.char
    local function set(api, key, ...)
        if AR.Compat:has(api) then
            local fn = _G[api]
            if string.find(api, "%.") then
                local a, b = string.match(api, "^([^%.]+)%.(.+)$")
                fn = _G[a][b]
            end
            local ok, value = AR.Compat:call(fn, ...)
            if ok then
                char[key] = value
            end
        end
    end
    set("UnitLevel", "level", "player")
    set("UnitXP", "xp", "player")
    set("UnitXPMax", "xpMax", "player")
    set("GetXPExhaustion", "rested")
    set("IsResting", "resting")
    if AR.Compat:has("UnitClass") then
        local ok, _, token = AR.Compat:call(UnitClass, "player")
        if ok then char.class = token end
    end
    if AR.Compat:has("UnitRace") then
        local ok, _, token, raceID = AR.Compat:call(UnitRace, "player")
        if ok then
            char.race = token
            char.raceID = raceID
        end
    end
    set("UnitFactionGroup", "faction", "player")
    set("GetMoney", "money")
end

AR.StateManager:Register("char", collect, {
    "PLAYER_LEVEL_UP", "PLAYER_XP_UPDATE", "UPDATE_EXHAUSTION",
    "PLAYER_UPDATE_RESTING", "PLAYER_MONEY",
})
