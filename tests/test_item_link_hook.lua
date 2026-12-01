local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")

-- El hook se engancha con hooksecurefunc, sin reemplazar la función del cliente.
local hooks = mock.hooks.HandleModifiedItemClick
assert(type(hooks) == "table" and #hooks == 1, "HookSecure: Mayús+clic registra un enganche")
local click = hooks[1]

local shown
AR.UI.Where.Show = function(_, itemID) shown = itemID end
local function clickLink(link)
    shown = nil
    click(link)
    return shown
end

local link = "|cff9d9d9d|Hitem:2589::::::::1:::::|h[Paño de lino]|h|r"

-- Mayús+clic con la pestaña Dónde abierta consulta el objeto del enlace.
AR.UI.Main:Open()
AR.UI.Main:SetTab("where")
mock.shiftDown = true
assert(clickLink(link) == 2589, "Mayús+clic consulta el objeto")

-- Sin Mayús, con otra pestaña, con el chat activo o con la ventana cerrada, no.
mock.shiftDown = false
assert(clickLink(link) == nil, "sin Mayús no consulta")
mock.shiftDown = true
AR.UI.Main:SetTab("now")
assert(clickLink(link) == nil, "con otra pestaña no consulta")
AR.UI.Main:SetTab("where")
ChatEdit_GetActiveWindow = function() return { } end
assert(clickLink(link) == nil, "escribiendo en el chat no consulta")
ChatEdit_GetActiveWindow = function() return nil end
assert(clickLink(link) == 2589, "sin el chat activo vuelve a consultar")
AR.UI.Main:Close()
assert(clickLink(link) == nil, "con la ventana cerrada no consulta")

-- Un texto que no es un enlace de objeto no cambia la consulta.
AR.UI.Main:Open()
AR.UI.Main:SetTab("where")
assert(clickLink(AR.L.WHERE_BUTTON) == nil, "un texto sin enlace no consulta")
assert(clickLink(nil) == nil, "sin enlace no consulta")
