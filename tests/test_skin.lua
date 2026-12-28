local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local Skin = AR.UI.Skin

-- Sin la API de atlas el cliente conserva su fondo liso.
C_Texture = nil
local plain = CreateFrame("Frame", nil, UIParent)
assert(Skin.Frame(plain) == false and Skin.Background(plain) == false)

C_Texture = {
    GetAtlasInfo = function(name)
        if name:find("alchemy", 1, true) then return nil end
        return { width = 400, height = 200, leftTexCoord = 0, rightTexCoord = 1, topTexCoord = 0, bottomTexCoord = 1 }
    end,
}
local frame = CreateFrame("Frame", nil, UIParent)
frame:SetWidth(360)
assert(Skin.Frame(frame) == true)
assert(frame.allrounderSkin.background.texCoord[2] == 0.4, "el fondo usa solo la parte izquierda del atlas")
assert(Skin.Frame(frame) == true, "no se vuelve a pintar")

-- La profesión puede venir del dock o, si no, de la receta abierta.
Skin.Card(frame, nil, 165)
local card = frame.allrounderSkin.card
assert(card and card.atlasName == "Profession-background-card-leatherworking" and card:IsShown())
assert(card.height == card.width / 2, "la ilustración conserva su proporción")
Skin.Card(frame, 171)
assert(not frame.allrounderSkin.card:IsShown(), "sin atlas del oficio no se muestra ilustración")
Skin.Card(frame, nil, nil)
assert(not frame.allrounderSkin.card:IsShown())

-- La pestaña plegada no lleva marco: su fondo no se recorta.
local tab = CreateFrame("Button", nil, UIParent)
assert(Skin.Background(tab) == true)

-- Los iconos de material van dentro del marco de ranura del juego.
local icon = CreateFrame("Frame", nil, UIParent)
assert(Skin.SlotFrame(icon) == true and icon.allrounderSlot.atlas == "Professions-Slot-Frame")

-- Con la plantilla NineSlice del juego el marco usa sus desplazamientos y el fondo apenas se mete.
local applied
NineSliceUtil = { ApplyLayoutByName = function(frame, layout) applied = { frame = frame, layout = layout } end }
local nine = CreateFrame("Frame", nil, UIParent)
nine:SetWidth(360)
assert(Skin.Frame(nine) == true and nine.allrounderSkin.method == "nineslice")
assert(applied and applied.layout == "ButtonFrameTemplateNoPortrait" and applied.frame == nine.allrounderSkin.border)
NineSliceUtil = { ApplyLayoutByName = function() error("sin plantilla") end }
local fallback = CreateFrame("Frame", nil, UIParent)
assert(Skin.Frame(fallback) == true and fallback.allrounderSkin.method == "manual", "si la plantilla falla, piezas sueltas")
NineSliceUtil = nil

print("skin: correcto")

-- Fondos propios de las pestañas (Media/Cards).
local N = AR.UI.Native
for _, key in ipairs({ "now", "class", "dungeons", "library" }) do
    assert(N.CARD_FILES[key], "falta el fondo " .. key)
end
local l, r, t, b = N.CoverCoords(484, 360)
assert(l == 0 and r == 1 and b == 1 and math.abs(t - (1 - (360 / 484) * 360 / 484)) < 1e-9, "panel ancho: se ve la parte de abajo")
l, r, t, b = N.CoverCoords(360, 484)
assert(math.abs(l) < 1e-9 and math.abs(r - 1) < 1e-9 and t == 0 and b == 1, "misma proporción: entero")
-- Con un atlas, el recorte cae dentro de su región de la textura.
l, r, t, b = N.CoverCoords(200, 100, 1, { 0.5, 0.75, 0, 0.5 })
assert(l == 0.5 and r == 0.75 and math.abs(t - 0.25) < 1e-9 and b == 0.5, "recorte dentro de la región del atlas")
C_Texture = nil
