local ADDON, AR = ...

-- Consejo que no sale de una misión: campo de batalla en el tope de tu tramo.
local Advice = {}
AR.Engine.Advice = Advice

function Advice.Provider(state)
    local level = tonumber(state.char and state.char.level)
    if not level or level < 19 or level >= 60 or level % 10 ~= 9 then return {} end
    -- Tramos de 10 niveles; el primero empieza en 1.
    local low = level == 19 and 1 or level - 9
    return { { id = "advice:pvp:" .. level, kind = "pvp", conf = "HC", category = "xp",
        icon = "Interface\\Icons\\INV_BannerPVP_02", titleText = string.format(AR.L.ADVICE_PVP_TITLE, low, level),
        reasons = { { "ADVICE_PVP_WHY", level, low, level } } } }
end

AR.Engine:Register("advice", Advice.Provider, "xp")
