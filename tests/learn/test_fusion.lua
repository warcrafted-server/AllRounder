local mock = dofile("tests/learn/wowmock.lua")
-- Datos de una versión anterior: se conserva lo que sigue usándose y se suelta lo de profesiones.
AllRounderDB = { settings = { learn = { spellGroups = false } }, learn = { ignored = { [7] = true },
    chars = { ["Tester-Realm"] = { class = 8, level = 12, recipes = { [1] = true }, scanned = { [171] = true }, profs = {} } } } }
local NS, AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
assert(NS.db == AllRounderDB.learn and NS.charDB == AllRounderCharDB.learn and NS.db.ignored[7] == true)
assert(NS.Settings:Get("general.spellGroups") == false and AR.Settings:Get("learn.spellGroups") == false)
mock.event("PLAYER_LOGIN")
local char = NS.db.chars["Tester-Realm"]
assert(char and char.recipes == nil and char.scanned == nil and char.profs == nil)

-- Vistas de cada pestaña: botones, vista recordada y paneles que no se mezclan.
local main = AR.UI.Main
assert(table.concat(main.tabs, ",") == "now,class,dungeons,collect")
main:SetTab("collect"); main:Open()
assert(main:ActiveView() == "collect" and main.panels.collect:IsShown())
assert(#main.viewButtons == 2 and main.viewButtons[2].view == "library" and main.viewButtons[1]:IsShown())
main.viewButtons[2]:RunScript("OnClick")
assert(main.selected == "collect" and main:ActiveView() == "library")
assert(main.panels.library:IsShown() and not main.panels.collect:IsShown())
main:SetTab("class")
assert(main:ActiveView() == "class" and #main.viewButtons == 3 and main.viewButtons[3]:IsShown())
for _, view in ipairs({ "spells", "talents" }) do
    assert(NS.UI.Main:SetTab(view) and main.selected == "class" and main.panels[view]:IsShown(), view)
end
main:SetTab("dungeons")
assert(not main.viewButtons[1]:IsShown(), "una sola vista: sin botones")
main:SetTab("collect")
assert(main:ActiveView() == "library", "cada pestaña recuerda su vista")
assert(not main:SetView("collect", "recipes") and not NS.UI.Main:SetTab("about"))
main:SetView("collect", "collect")

-- Los cambios de estado de AllRounder no repintan estas vistas; sus propios avisos, sí.
local refreshes, module = 0, main.modules.collect
local original = module.Refresh
module.Refresh = function(...) refreshes = refreshes + 1; return original(...) end
main:Refresh()
assert(refreshes == 0)
NS.UI.Main:Refresh()
assert(refreshes == 1)
main:SetTab("now"); NS.UI.Main:Refresh()
assert(refreshes == 1)

-- Órdenes e idioma comunes, y los ajustes de este bloque con los demás.
SlashCmdList.ALLROUNDER("eventos")
assert(main.selected == "collect" and SLASH_ALLROUNDER3 == "/al")
SlashCmdList.ALLROUNDER("scan")
assert(#NS.TrainingSummary() > 0)
AR.Settings:Set("general.language", "esES")
assert(NS.L.SCAN_DONE == NS.L._esES.SCAN_DONE and AR.L.TAB_NOW == AR.L._esES.TAB_NOW, "el idioma se aplica al momento")
for _, definition in ipairs(AR.Settings:List()) do
    if not definition.hidden then assert(not AR.L[definition.label]:find("[", 1, true), definition.key) end
end
AR.Diag:Run()
for _, entry in ipairs(AllRounderDB.log) do assert(entry.lvl ~= "error", entry.msg) end
