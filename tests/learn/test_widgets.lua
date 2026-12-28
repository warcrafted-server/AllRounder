local mock = dofile("tests/learn/wowmock.lua")
local NS = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local W, Theme = NS.UI.Widgets, NS.UI.Theme

local parent = CreateFrame("Frame")

-- Colores de estado del tema.
for _, key in ipairs({ "statusKnown", "statusAvailable", "statusSoon", "statusFar", "statusUnknown",
                        "statusUnavailable", "statusMissing", "talentNew", "talentChanged" }) do
    local color = Theme.colors[key]
    assert(type(color) == "table" and #color >= 3, "falta el color " .. key)
end

-- Colores de dificultad de recetas y escapes de segmentos.
assert(Theme.colors.skillOptimal[1] == 1 and Theme.colors.skillOptimal[2] == 0.5 and Theme.colors.skillOptimal[3] == 0.25)
assert(Theme.colors.skillMedium[1] == 1 and Theme.colors.skillMedium[2] == 1 and Theme.colors.skillMedium[3] == 0)
assert(Theme.colors.skillEasy[1] == 0.25 and Theme.colors.skillEasy[2] == 0.75 and Theme.colors.skillEasy[3] == 0.25)
assert(Theme.colors.skillTrivial[1] == 0.5 and Theme.colors.skillTrivial[2] == 0.5 and Theme.colors.skillTrivial[3] == 0.5)
local segmentText = Theme.SegmentsText({ { text = "Habilidad" }, { text = " 50", color = Theme.colors.skillOptimal } })
assert(segmentText == "Habilidad" .. "|c" .. Theme.Hex(Theme.colors.skillOptimal) .. " 50|r")

-- Buscador: valor, marcador y aviso con retardo de solo el último texto.
local seen = {}
local box = assert(W.CreateSearchBox(parent, "Buscar", function(value) seen[#seen + 1] = value end))
assert(box.placeholder.text == "Buscar")
box:SetValue("hola")
assert(box:GetValue() == "hola" and box.placeholder.shown == false)
box:SetValue("")
assert(box:GetValue() == "" and box.placeholder.shown == true)
box.editBox:SetText("re")
box.editBox:RunScript("OnTextChanged", "re")
box.editBox:SetText("receta")
box.editBox:RunScript("OnTextChanged", "receta")
assert(#seen == 0)
mock.flushTimers()
assert(#seen == 1 and seen[1] == "receta")
local savedTimer = C_Timer
C_Timer = nil
box.editBox:SetText("sin espera")
box.editBox:RunScript("OnTextChanged", "sin espera")
assert(#seen == 2 and seen[2] == "sin espera")
C_Timer = savedTimer
box.editBox.focused = true
box.editBox:RunScript("OnEscapePressed")
assert(box.editBox.focused == false)
box.editBox.focused = true
box.editBox:RunScript("OnEnterPressed")
assert(box.editBox.focused == false)
box:SetPlaceholder("Otro")
assert(box.placeholder.text == "Otro")

-- Desplegable: opciones, valor, apertura y cierre.
local choices = {}
local dropdown = assert(W.CreateDropdown(parent, 150, function(value) choices[#choices + 1] = value end))
dropdown:SetOptions({ { "all", "Todas" }, { "alchemy", "Alquimia" }, { value = "mining", text = "Minería" } })
assert(dropdown:GetValue() == "all" and dropdown.label.text == "Todas")
assert(#dropdown.rows == 3 and dropdown.rows[1].selected == true)
dropdown:SetValue("mining")
assert(dropdown:GetValue() == "mining" and dropdown.label.text == "Minería")
dropdown:RunScript("OnClick")
assert(dropdown.list:IsShown() and dropdown.list.strata == "TOOLTIP")
dropdown:RunScript("OnClick")
assert(not dropdown.list:IsShown())
dropdown:RunScript("OnClick")
dropdown.rows[2]:RunScript("OnClick")
assert(choices[1] == "alchemy" and dropdown:GetValue() == "alchemy" and dropdown.label.text == "Alquimia")
assert(not dropdown.list:IsShown())
dropdown:RunScript("OnClick")
dropdown:Hide()
assert(not dropdown.list:IsShown())
dropdown:SetOptions({ { "a", "A" } })
assert(#dropdown.rows == 3 and dropdown.rows[2].shown == false)

-- Barra de filtros: estado, opciones, textos y aviso al cambiar cualquiera.
local changes = 0
local bar = assert(NS.UI.Filters.New(parent, {
    placeholder = "Buscar receta", checkLabel = "Solo lo que me falta",
    onChange = function() changes = changes + 1 end,
}))
local state = bar:State()
assert(state.texto == "" and state.faltan == false and state.value == nil)
bar:SetOptions({ { "all", "Todas" }, { "alchemy", "Alquimia" } }, "alchemy")
state = bar:State()
assert(state.value == "alchemy")
bar:SetTexts("Otra búsqueda", "Faltan")
assert(bar.search.placeholder.text == "Otra búsqueda" and bar.check.label.text == "Faltan")
bar.search.editBox:SetText("fuego")
bar.search.editBox:RunScript("OnTextChanged", "fuego")
assert(changes == 0)
mock.flushTimers()
assert(changes == 1 and bar:State().texto == "fuego")
bar.check.checked = true
bar.check:RunScript("OnClick")
assert(changes == 2 and bar:State().faltan == true)

-- Sin plantillas también se construyen las tres piezas.
mock.frameTemplatesUnavailable = true
assert(W.CreateSearchBox(CreateFrame("Frame"), nil, nil))
local bare = assert(W.CreateDropdown(CreateFrame("Frame"), 120))
bare:SetOptions({ { "a", "A" } })
assert(bare:GetValue() == "a")
assert(NS.UI.Filters.New(CreateFrame("Frame"), { onChange = function() end }))
mock.frameTemplatesUnavailable = false

-- Marca en el mapa: porcentajes a fracción, y falso si no se puede.
local waypoint = NS.Waypoint
assert(waypoint:Set(2026, 40, 60, "Vendedor") == true and #mock.marks == 1)
assert(mock.marks[1].uiMap == 2026 and mock.marks[1].x == 0.4 and mock.marks[1].y == 0.6)
assert(DEFAULT_CHAT_FRAME.messages[#DEFAULT_CHAT_FRAME.messages]:find("Vendedor", 1, true))
assert(waypoint:Show(1418, 10, 20, "Otro") == true and mock.mapOpened == 1418, "pulsar el nombre abre el mapa")
assert(waypoint:Set(1418, 120, 10, "") == false, "fuera del mapa")
InCombatLockdown = function() return true end
mock.mapOpened = nil
assert(waypoint:Show(1418, 10, 20, "Combate") == false and mock.mapOpened == nil)
InCombatLockdown = function() return false end
