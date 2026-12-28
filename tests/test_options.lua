-- Las páginas en las opciones del juego: están todos los ajustes, caben en su fila y lo que se cambia se aplica.
local mock = dofile("tests/wowmock.lua")
mock.setupMinimap()
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
mock.event("PLAYER_LOGIN")
local rows, buttons = mock.options.rows, mock.options.buttons
assert(mock.options.registered and #mock.options.pages == 4)
for key, definition in pairs(AR.Settings.definitions) do
    assert(definition.hidden or rows["AllRounder_" .. key], key)
end
assert(rows.AllRounder_minimap and rows.AllRounder_updates and not rows["AllRounder_general.debug"])

-- El cliente guarda con (valor) o con (ajuste, valor).
rows["AllRounder_class.tips"].set(false)
assert(AR.Settings:Get("class.tips") == false and rows["AllRounder_class.tips"].get() == false)
rows["AllRounder_threat.scale"].set({}, 1.2)
assert(AR.Settings:Get("threat.scale") == 1.2)
rows.AllRounder_updates.set(false)
assert(AR.Updates.IsEnabled() == false)
rows.AllRounder_minimap.set(false)
assert(not AllRounderMinimapButton:IsShown() and rows.AllRounder_minimap.get() == false)

-- Los botones que abren algo cierran antes las opciones, que lo taparían.
local L, closed = AR.L, 0
SettingsPanel = { IsShown = function() return true end, Close = function() closed = closed + 1 end }
buttons[L.OPT_WINDOW .. "|" .. L.OPT_WINDOW_BUTTON]()
assert(closed == 1 and AR.UI.Main:IsShown())
local about
AR.OpenWeb = function(name, page) about = name .. "/" .. page end
buttons[L.OPT_ABOUT .. "|" .. L.OPT_ABOUT_BUTTON]()
assert(closed == 2 and about == "AllRounder/allrounder")
buttons[L.OPT_PREVIEW .. "|" .. L.OPT_PREVIEW_BUTTON]()
assert(closed == 3 and AR.Screen.preview == true)
AR.Screen:SetPreview(false)
AllRounderCharDB.dismissed = { algo = true }
buttons[L.OPT_RESTORE .. "|" .. L.OPT_RESTORE_BUTTON]()
assert(next(AllRounderCharDB.dismissed) == nil)
AllRounderDB.minimap.angle = 10
buttons[L.OPT_RESET .. "|" .. L.OPT_RESET_BUTTON]()
assert(AllRounderDB.minimap.angle == 220)
SettingsPanel = nil

-- En combate el juego no deja abrirlas: se dice y no se intenta.
mock.options.opened = nil
mock.event("PLAYER_REGEN_DISABLED")
AR.UI.OpenSettings()
assert(mock.options.opened == nil)
mock.event("PLAYER_REGEN_ENABLED")
AR.UI.OpenSettings()
assert(mock.options.opened == "AllRounder")
for _, entry in ipairs(AllRounderDB.log) do assert(entry.lvl ~= "error", entry.msg) end

-- El diario del explorador (sus pruebas están en addon-kit): en las opciones y en su pestaña de la ventana.
local diary = AR.Campfire.Texts()
assert(AllRounderDB.campfire and AR.Campfire.Options()[1][4]() == true)
AR.UI.Main:Open()
assert(AllRounderFrameTab5.tooltip == diary.title and not AllRounderFrameTab5.selected:IsShown())

for _, lines in pairs(AR.Coming) do
    assert(#lines > 0 and #lines <= 5)
    for _, line in ipairs(lines) do
        local _, words = line:gsub("%S+", "")
        assert(words >= 2 and words <= 4, line)
    end
end

-- El juego corta con «…» el nombre que no cabe en su fila.
for _, locale in ipairs({ "enUS", "esES" }) do
    local other = dofile("tests/wowmock.lua")
    GetLocale = function() return locale end
    AllRounderDB, AllRounderCharDB, AllRounderFrame = nil, nil, nil
    other.loadAddon("AllRounder")
    other.event("ADDON_LOADED", "AllRounder")
    other.event("PLAYER_LOGIN")
    assert(#other.options.names > 25)
    for _, name in ipairs(other.options.names) do
        local _, letters = name:gsub("[^\128-\191]", "")
        assert(letters <= 27, locale .. ": " .. name)
    end
end
