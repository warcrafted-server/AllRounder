local ADDON, AR = ...

-- Mezcla una probabilidad a priori con lo que ha visto el jugador. Pura: sin API del juego.
local Blend = {}
AR.Engine.Blend = Blend

-- p0 en 0..1 o nil, k muertes, n veces que cayó y seen si el colector observó al PNJ.
function Blend.Rate(p0, k, n, seen)
    k = tonumber(k) or 0
    n = tonumber(n) or 0
    if k < 0 then k = 0 end
    if n < 0 then n = 0 end
    if n > k then n = k end
    if type(p0) ~= "number" or p0 ~= p0 or p0 < 0 or p0 > 1 then p0 = nil end
    if k == 0 then
        if not p0 then return nil end
        return { p = p0, observed = seen == true }
    end
    local p
    if not p0 then
        p = (n + 0.5) / (k + 1)
    else
        -- Lo observado pesa más que un porcentaje ajeno.
        local weight = seen and 10 or 3
        p = (p0 * weight + n) / (weight + k)
    end
    return { p = p, observed = seen == true or k >= 3 }
end
