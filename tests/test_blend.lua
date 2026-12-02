local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
local Rate = AR.Engine.Blend.Rate

local function close(value, expected)
    return type(value) == "number" and math.abs(value - expected) < 1e-9
end

-- Sin muertes: la probabilidad a priori o nada.
assert(Rate(nil, 0, 0, false) == nil, "sin muertes ni probabilidad no hay nada")
local rate = Rate(0.4, 0, 0, false)
assert(rate.p == 0.4 and rate.observed == false)
rate = Rate(0.4, 0, 0, true)
assert(rate.p == 0.4 and rate.observed == true, "observado por el colector")

-- Sin probabilidad a priori: (n + 0,5) / (k + 1).
rate = Rate(nil, 2, 1, false)
assert(close(rate.p, 1.5 / 3) and rate.observed == false)
rate = Rate(nil, 3, 1, false)
assert(close(rate.p, 1.5 / 4) and rate.observed == true)

-- Con probabilidad: (p0 * K + n) / (K + k), con K = 10 si se observó y 3 si no.
rate = Rate(0.2, 8, 2, false)
assert(close(rate.p, (0.2 * 3 + 2) / 11) and rate.observed == true)
rate = Rate(0.2, 8, 2, true)
assert(close(rate.p, (0.2 * 10 + 2) / 18) and rate.observed == true)

-- Normalización: n no pasa de k y los negativos y las probabilidades fuera de 0..1 a su límite.
rate = Rate(0.5, 2, 10, false)
assert(close(rate.p, (0.5 * 3 + 2) / 5) and rate.observed == false, "n se recorta a k")
rate = Rate(0.5, 4, -3, false)
assert(close(rate.p, (0.5 * 3 + 0) / 7), "n negativo cuenta 0")
rate = Rate(1.5, 4, 1, false)
assert(close(rate.p, 1.5 / 5), "p0 mayor que 1 se ignora")
rate = Rate(-0.2, 4, 1, false)
assert(close(rate.p, 1.5 / 5), "p0 negativo se ignora")
rate = Rate(0.3, -2, -1, false)
assert(rate.p == 0.3 and rate.observed == false, "k negativo cuenta 0")
