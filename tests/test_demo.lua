-- El personaje de muestra y las capturas de la copia de desarrollo: recorre las hojas y devuelve los datos del jugador intactos.
local mock = dofile("tests/wowmock.lua")
mock.setupMinimap()
local shots, cvar = {}, "jpeg"
C_CVar = { GetCVar = function() return cvar end, SetCVar = function(_, value) cvar = value end }
C_Item = C_Item or {}
C_Item.RequestLoadItemDataByID = function() end
C_Item.GetItemNameByID = function(id) return "Objeto " .. id end
C_Item.GetItemSubClassInfo = function(class, sub) return "Tipo " .. class .. "-" .. sub end
C_Spell = C_Spell or {}
C_Spell.GetSpellName = function(id) return "Hechizo " .. id end
C_Spell.GetSpellDescription = function(id) return "Descripción de " .. id .. " con 18 y 3" end
C_Spell.RequestLoadSpellData = function() end
C_Map = C_Map or {}
C_Map.GetMapInfo = function(id) return { name = "Zona " .. id } end
LOCALIZED_CLASS_NAMES_MALE = { PRIEST = "Sacerdote" }
SettingsPanel = CreateFrame("Frame")
SettingsPanel.Close = SettingsPanel.Hide
local AR = mock.loadAddon("AllRounderDev")
GetLocale = function() return "esES" end

local function read(frame, out)
    for _, region in ipairs({ frame:GetRegions() }) do
        local text = region:IsShown() and region.GetText and region:GetText()
        if text and text ~= "" then out[#out + 1] = text end
    end
    for _, child in ipairs({ frame:GetChildren() }) do if child:IsShown() then read(child, out) end end
    return out
end
function Screenshot()
    assert(cvar == "png")
    local frame = AR.UI.Main.frame
    shots[#shots + 1] = frame and frame:IsShown() and table.concat(read(frame, {}), "\n") or "opciones"
end

mock.event("ADDON_LOADED", "AllRounderDev")
mock.event("PLAYER_LOGIN")
AllRounderCharDB.spec = "holy"
local kept, state, window = AllRounderCharDB, AR.State.char, AllRounderDB.window
AR.Demo.Shoot()
for _ = 1, 200 do mock.flushTimers() end
assert(#shots == 21 and shots[21] == "opciones", #shots)
assert(AllRounderCharDB == kept and kept.spec == "holy" and kept.dismissed == nil or next(kept.dismissed or {}) == nil, "ha tocado los datos")
assert(AR.State.char == state and cvar == "jpeg" and AR.L._active == AR.L._esES)
local function has(index, ...)
    for _, text in ipairs({ ... }) do assert(shots[index]:find(text, 1, true), index .. ": falta " .. text .. "\n" .. shots[index]) end
end
local dump = os.getenv("ALLROUNDER_SHOTS")
if dump then local file = io.open(dump, "w"); file:write(table.concat(shots, "\n=========\n")); file:close() end
has(1, "Haz esto ahora", "Tuercespina")
has(2, "Misiones de clase", "Instructor: ", "Apréndelos")
has(3, "Deberías llevar a tu nivel", "Siguientes puntos")
has(4, "Disponibles ahora")
has(6, "Monasterio Escarlata", "Interrogador Vishas")
has(7, "Cómo se lucha", "Herod")
has(10, "Libros de la biblioteca", "Dónde se entrega")
has(11, "Do this now", "Stranglethorn Vale")
has(12, "Class quests", "Trainer: ", "Learn these")
has(13, "You should have at your level")
has(16, "Scarlet Monastery", "Interrogator Vishas")
has(17, "How to fight")
has(20, "Library books", "Where to hand it in")
for index, shot in ipairs(shots) do
    assert(not shot:find("<NYI>", 1, true) and not shot:find("(123)", 1, true), index .. ": misión sin terminar")
    assert(not shot:find("%f[%d]0[gco]%f[%A]"), index .. ": precio a cero\n" .. shot)
end
-- En inglés no puede quedar nada en español: ni rótulos fijados al crear la vista ni nombres de datos.
for index = 11, 20 do
    for _, letter in ipairs({ "ñ", "¿", "¡", "ó", "í", "á", "é", "ú" }) do
        local at = shots[index]:find(letter, 1, true)
        assert(not at, index .. ": español en inglés: " .. shots[index]:sub(math.max(1, (at or 1) - 40), (at or 1) + 40))
    end
    -- En la 14 el simulador inventa un nombre por rango; en el juego todos los rangos comparten el del diccionario.
    for _, word in ipairs({ "Hechizo ", "Objeto ", "Nivel ", " de la ", " para " }) do
        assert(index == 14 and word == "Hechizo " or not shots[index]:find(word, 1, true), index .. ": español en inglés: " .. word)
    end
end
-- Un renglón por talento y nunca por encima de su máximo.
for rank, max in shots[13]:gmatch("rank (%d)/(%d)") do assert(tonumber(rank) <= tonumber(max), rank .. "/" .. max) end
Minimap, Screenshot, SettingsPanel = nil, nil, nil
