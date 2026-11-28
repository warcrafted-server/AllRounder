local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounderDev")
mock.event("ADDON_LOADED", "AllRounderDev")
AR.State.char.class = "MAGE"
AR.State.char.level = 10
AR.State.spells.isKnown = function(id) return id == 100 end
AR.State.talents.unspent = true
AR.Data.classSpells.MAGE = {
    { id = 100, lvl = 1, name = { es = "Bola de fuego", en = "Fireball" } },
    { id = 101, lvl = 20, name = { es = "Nova", en = "Frost Nova" } },
}
AR.Data.classGuides.MAGE = { specs = {
    { key = "fire", name = { es = "Fuego", en = "Fire" }, context = "subida", rotation = {
        { role = "dps", target = "uno", phase = "prioridad", steps = { { id = 100 }, { id = 101 } } },
    }, talents = {
        { lvl = 10, node = 1, rank = 1, name = { es = "Talento", en = "Talent" } },
        { lvl = 11, node = 1, rank = 2, name = { es = "Talento", en = "Talent" } },
        { lvl = 12, node = 1, rank = 3, name = { es = "Talento", en = "Talent" } },
        { lvl = 13, node = 2, rank = 1, name = { es = "Otro", en = "Other" } },
    }, stats = { "hit", "crit", "stamina", "haste" }, statsContext = "mazmorra" },
    { key = "frost", name = { es = "Escarcha", en = "Frost" } },
}, spells = { [100] = { es = "Bola de fuego", en = "Fireball" }, [101] = { es = "Nova", en = "Frost Nova" } } }
AR.Data.trainers.MAGE = { 42 }
AR.Engine.Providers.TrainableSpells = function(_, _, level)
    if level == 11 then return { { id = 200, lvl = 11, name = { es = "Rayo", en = "Bolt" } } } end
    return { { id = 101, lvl = 20, rank = 2, cost = 50, name = { es = "Nova", en = "Frost Nova" } } }
end
AR.Engine.Providers.Money = function(cost) return tostring(cost) end
AR.Engine.Providers.NpcLocation = function() return { mapID = 1, x = 0.2, y = 0.3 } end
AR.Engine.Providers.ClassQuests = function()
    return { { id = "classquest:1", titleText = "Class quest", reasons = { { "CLASS_WHY" } }, level = { min = 20 }, location = { mapID = 1, x = 0.4, y = 0.5 } } }
end
AR.Data.quests = {}
AR.State.quests.inLog = {}
AR.UI.Toggle()
AR.UI.Main:SetTab("class")
local list = AR.UI.Main.modules.class.list
assert(list.model.sections[1].title == string.format(AR.L.CLASS_GUIDE, "Frost"))
AllRounderCharDB.spec = "fire"
AR.UI.Main.modules.class:Refresh()
local model = list.model
assert(model.sections[1].title == string.format(AR.L.CLASS_GUIDE, "Fire"))
local rows = {}
for _, section in ipairs(model.sections) do for _, row in ipairs(section.rows) do rows[row.key] = row end end
assert(rows["class:rotation"].detail.blocks[1].steps[1].state == "done")
assert(rows["class:rotation"].detail.blocks[1].steps[2].state == "next")
assert(rows["class:rotation"].detail.blocks[1].steps[2].sub == string.format(AR.L.CLASS_LEARN_AT, 20))
assert(rows["class:talents"].meta == "!")
local talentSteps = rows["class:talents"].detail.blocks[2].steps
assert(#talentSteps == 2 and talentSteps[1].text:find("Levels 10–12", 1, true))
assert(talentSteps[1].state == "now" and talentSteps[2].state == "next")
assert(rows["class:stats"].subtitle == "Hit > Critical strike > Stamina")
assert(rows["class:trainer"].detail.buttons[1].text == AR.L.CLASS_ROUTE)
assert(rows["classquest:1"].dim == true and rows["classquest:1"].meta == string.format(AR.L.NOW_LEVEL, 20))
assert(rows["classquest:1"].detail.buttons == nil)
assert(rows["class:level:11"] ~= nil)
local mark
AR.Waypoint.Mark = function(_, destination, opts) mark = { destination = destination, opts = opts } end
rows["class:trainer"].detail.buttons[1].onClick()
assert(mark.destination.mapID == 1 and mark.opts.openMap == true)
rows["class:spec"].detail.buttons[1].onClick()
assert(AllRounderCharDB.spec == "frost" and list.model.sections[1].rows[1].title == string.format(AR.L.CLASS_BRANCH, "Frost"))
AR.Engine.Providers.TrainableSpells = function() return {} end
AR.UI.Main.modules.class:Refresh()
assert(list.model.sections[2].rows[1].title == AR.L.CLASS_ALL_LEARNED)
assert(list.model.sections[2].rows[1].detail.buttons == nil)
AR.Data.classGuides.MAGE = nil
AR.UI.Main.modules.class:Refresh()
assert(not list.empty:IsShown() and list.model.sections[1].rows[1].key == "class:trainer", "sin guía: quedan instructor y misiones")
AR.State.char.class = nil
AR.UI.Main.modules.class:Refresh()
assert(list.empty:IsShown() and list.empty.body.text == AR.L.CLASS_EMPTY_BODY)
