local ADDON, AR = ...
local NS = AR.Learn

-- La ventana es la de AllRounder: cada apartado de este bloque es una vista de una de sus pestañas.
local TAB_OF = { spells = "class", talents = "class", collect = "collect" }
local Window = AR.UI.Main
local Main = { modules = Window.modules }
NS.UI.Main = setmetatable(Main, { __index = function(_, key)
    if key == "selected" then return Window:ActiveView() end
    if key == "frame" then return Window.frame end
end })

function Main:RegisterTab(key, module)
    -- Se repinta con sus propios eventos: no hace falta repetirlo con cada cambio de estado de AllRounder.
    module.ownRefresh = true
    Window:RegisterView(TAB_OF[key], key, module)
end
function Main:SetTab(key) return TAB_OF[key] ~= nil and Window:SetView(TAB_OF[key], key) end
function Main:Open() Window:Open() end
function Main:Close() Window:Close() end
function Main:IsShown() return Window:IsShown() end
-- ¿Se está viendo alguna de las vistas de este bloque?
function Main:IsVisible()
    local module = Window:ActiveModule()
    return Window:IsShown() and module ~= nil and module.ownRefresh == true
end
function Main:Refresh() if self:IsVisible() then Window:Refresh(true) end end
