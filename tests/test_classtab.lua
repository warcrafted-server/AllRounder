local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounderDev")
mock.event("ADDON_LOADED", "AllRounderDev")
AR.State.char.class = "MAGE"
AR.State.char.level = 12
AR.State.spells.isKnown = function(id) return id == 100 or id == 102 end
AR.State.talents.unspent = true
AR.Data.classSpells.MAGE = {
    { id = 100, lvl = 1, name = { es = "Bola de fuego", en = "Fireball" } },
    { id = 102, lvl = 6, name = { es = "Rayo", en = "Bolt" } },
    { id = 103, lvl = 20, name = { es = "Nova", en = "Frost Nova" } },
}
local fire = { key = "fire", name = { es = "Fuego", en = "Fire" }, context = "subida", rotation = {
    { role = "dps", target = "uno", phase = "prioridad", steps = { { id = 100, also = { 102, 104 } }, { id = 103 } } },
    { role = "dps", target = "uno", phase = "prioridad", steps = { { id = 100, also = { 102, 104 } }, { id = 103, also = { 102, 103 } }, { id = 104 } } },
    { role = "dps", target = "uno", phase = "prioridad", steps = { { id = 100, also = { 102, 104 } }, { id = 103, also = { 102, 103 } }, { id = 104 } } },
    { role = "tanque", target = "uno", phase = "apertura", steps = { { id = 103 } } },
}, talents = {
    { lvl = 10, node = 1, rank = 1, name = { es = "Talento", en = "Talent" } },
    { lvl = 11, node = 1, rank = 2, name = { es = "Talento", en = "Talent" } },
    { lvl = 12, node = 1, rank = 3, name = { es = "Talento", en = "Talent" } },
    { lvl = 13, node = 2, rank = 1, name = { es = "Otro", en = "Other" } },
    { lvl = 14, node = 3, rank = 1, name = { es = "Solo", en = "Solo" } },
}, stats = { "hit", "crit", "stamina", "haste" }, statsContext = "mazmorra" }
local frost = { key = "frost", name = { es = "Escarcha", en = "Frost" }, context = "subida", rotation = {
    { role = "dps", target = "uno", phase = "prioridad", steps = { { id = 100 } } },
}, talents = fire.talents, stats = fire.stats, statsContext = "mazmorra" }
AR.Data.classGuides.MAGE = { specs = { fire, frost }, spells = {
    [100] = { es = "Bola de fuego", en = "Fireball" }, [102] = { es = "Rayo", en = "Bolt" },
    [103] = { es = "Nova", en = "Frost Nova" }, [104] = { es = "Otro", en = "Other" },
} }
AR.Data.trainers.MAGE = { 42 }
AR.Engine.Providers.TrainableSpells = function(_, _, level)
    if level == 13 then return { { id = 200, lvl = 13, name = { es = "Rayo", en = "Bolt" } } } end
    if not level or level == 20 then return { { id = 103, lvl = 20, rank = 2, cost = 50, name = { es = "Nova", en = "Frost Nova" } } } end
    return {}
end
AR.Engine.Providers.Milestones = function()
    return { { need = 20, id = "milestone:20", title = "Milestone", titleText = "Milestone" } }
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
assert(rows["class:spec"] == nil, "sin fila Rama")
assert(rows["class:rotation"].subtitle == string.format(AR.L.CLASS_ROTATION_LEVEL, 12))
local rotation = rows["class:rotation"].detail.blocks
assert(#rotation == 2 and rotation[1].label:find("Priority", 1, true) and rotation[2].label:find("Priority 2", 1, true))
assert(#rotation[1].steps == 1 and rotation[1].steps[1].text == "1. Fireball (with: Bolt)")
assert(rotation[2].steps[1].text == "1. Fireball (with: Bolt)" and rotation[2].steps[2].text == "2. Bolt")
assert(rotation[2].steps[2].state == "next" and rotation[2].steps[2].sub == nil)
assert(rows["class:rotation"].detail.buttons[1].text == AR.L.CLASS_CHANGE and rows["class:rotation"].detail.buttons[1].primary == true)
assert(rows["class:talents"].subtitle == string.format(AR.L.CLASS_TALENT_NEXT, 13, "Other", 1))
assert(rows["class:talents"].detail.subtitle == rows["class:talents"].subtitle)
local talentBlocks = rows["class:talents"].detail.blocks
assert(talentBlocks[2].label == AR.L.CLASS_TALENTS_CURRENT and talentBlocks[2].text == string.format(AR.L.CLASS_TALENT_CURRENT, "Talent", 3))
assert(talentBlocks[3].label == AR.L.CLASS_TALENT_ORDER)
assert(talentBlocks[3].steps[1].state == "done" and talentBlocks[3].steps[2].state == "now")
assert(rows["class:talents"].detail.buttons[1].text == AR.L.CLASS_CHANGE)
assert(rows["class:stats"].detail.buttons[1].text == AR.L.CLASS_CHANGE)
assert(rows["class:stats"].subtitle == "Hit > Critical strike > Stamina")
assert(rows["class:trainer"].detail.buttons[1].text == AR.L.CLASS_ROUTE)
assert(rows["classquest:1"].dim == true and rows["classquest:1"].meta == string.format(AR.L.NOW_LEVEL, 20))
assert(rows["classquest:1"].detail.buttons == nil)
assert(rows["class:level:13"] ~= nil)
local level13 = rows["class:level:13"]
assert(level13.subtitle == string.format(AR.L.CLASS_UPCOMING_SPELLS, 1) .. " · " .. string.format(AR.L.CLASS_UPCOMING_TALENT, "Other"))
assert(level13.icon == "Interface\\Icons\\INV_Misc_PocketWatch_01")
assert(#level13.detail.blocks == 2 and level13.detail.blocks[1].label == AR.L.CLASS_UPCOMING_SPELLS_DETAIL and level13.detail.blocks[2].label == AR.L.CLASS_UPCOMING_TALENT_DETAIL)
assert(level13.detail.blocks[2].steps[1].text == string.format(AR.L.CLASS_TALENT_CURRENT, "Other", 1))
local level14 = rows["class:level:14"]
assert(level14.subtitle == string.format(AR.L.CLASS_UPCOMING_TALENT, "Solo") and level14.icon == "Interface\\Icons\\Ability_Marksmanship")
assert(#level14.detail.blocks == 1 and level14.detail.blocks[1].label == AR.L.CLASS_UPCOMING_TALENT_DETAIL)
local level20 = rows["class:level:20"]
assert(level20.subtitle == string.format(AR.L.CLASS_UPCOMING_SPELLS, 1) .. " · " .. string.format(AR.L.CLASS_UPCOMING_OTHER, 1))
assert(#level20.detail.blocks == 2 and level20.detail.blocks[2].label == AR.L.CLASS_UPCOMING_OTHER_DETAIL and level20.detail.blocks[2].steps[1].text == "Milestone")
local mark
AR.Waypoint.Mark = function(_, destination, opts) mark = { destination = destination, opts = opts } end
rows["class:trainer"].detail.buttons[1].onClick()
assert(mark.destination.mapID == 1 and mark.opts.openMap == true)
list.selectedKey = "class:rotation"
rows["class:rotation"].detail.buttons[1].onClick()
assert(AllRounderCharDB.spec == "frost" and list.selectedKey == "class:rotation")
AllRounderCharDB.spec = "fire"
AR.UI.Main.modules.class:Refresh()
rows = {}
for _, section in ipairs(list.model.sections) do for _, row in ipairs(section.rows) do rows[row.key] = row end end
for _, key in ipairs({ "class:talents", "class:stats" }) do
    list.selectedKey = key
    rows[key].detail.buttons[1].onClick()
    assert(AllRounderCharDB.spec == "frost" and list.selectedKey == key)
    AllRounderCharDB.spec = "fire"
    AR.UI.Main.modules.class:Refresh()
    rows = {}
    for _, section in ipairs(list.model.sections) do for _, row in ipairs(section.rows) do rows[row.key] = row end end
end
AR.State.spells.isKnown = function() return false end
AR.UI.Main.modules.class:Refresh()
rows = {}
for _, section in ipairs(list.model.sections) do for _, row in ipairs(section.rows) do rows[row.key] = row end end
local emptyRotation = rows["class:rotation"].detail.blocks
assert(#emptyRotation == 1 and emptyRotation[1].text == AR.L.CLASS_ROTATION_EMPTY)
AR.State.char.level = 9
AR.UI.Main.modules.class:Refresh()
rows = {}
for _, section in ipairs(list.model.sections) do for _, row in ipairs(section.rows) do rows[row.key] = row end end
assert(rows["class:talents"].subtitle == string.format(AR.L.CLASS_TALENT_NEXT, 10, "Talent", 1))
assert(rows["class:talents"].detail.blocks[2].text == AR.L.CLASS_TALENTS_START)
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

local function campOf(model)
    for index, section in ipairs(model.sections) do
        if section.title == AR.L.CLASS_CAMP_SECTION then return section, index end
    end
end

-- Campamentos: pícaro nivel 20, rama combate, con Desuello y el buffo de clase puesto.
AR.State.char.class = "ROGUE"
AR.State.char.level = 20
AllRounderCharDB.spec = "combat"
AR.State.professions = { { name = "Skinning", skillLine = 393 } }
AR.State.auras = { { spellId = 17007, name = "Leader of the Pack" } }
C_Spell.GetSpellName = function(id) if id == 17007 then return "Leader of the Pack" end end
AR.UI.Main.modules.class:Refresh()
local camp, campIndex = campOf(list.model)
assert(camp and campIndex == 2, "el campamento va justo después de la guía de la rama")
assert(camp.intro == AR.L.CLASS_CAMP_INTRO)
local chair = AR.Data.campFeatures[279979]
assert(camp.rows[1].title == "1. " .. AR.Data:Name(chair), camp.rows[1].title)
assert(camp.rows[1].subtitle:find(AR.L.CLASS_CAMP_PLACE, 1, true), camp.rows[1].subtitle)
assert(camp.rows[1].subtitle:find(string.format(AR.L.CLASS_CAMP_STACKS, "Leader of the Pack"), 1, true), camp.rows[1].subtitle)
assert(camp.rows[1].detail.blocks[1].text == AR.Data:Name({ name = chair.buff }))
assert(camp.rows[1].detail.blocks[2].text == AR.L.CLASS_CAMP_SKILL_393)
assert(camp.rows[1].detail.blocks[3].text == "Leader of the Pack")
assert(camp.rows[1].detail.blocks[4].text == AR.L.CLASS_CAMP_FIXED)

-- Druida restauración: el Laúd encantado va el último, sin número y con el aviso de evitarla.
AR.State.char.class = "DRUID"
AllRounderCharDB.spec = "restoration"
AR.State.professions = {}
AR.State.auras = {}
AR.UI.Main.modules.class:Refresh()
camp = campOf(list.model)
assert(camp, "druida restauración tiene campamento")
local lute = camp.rows[#camp.rows]
assert(lute.title == AR.Data:Name(AR.Data.campFeatures[279976]), lute.title)
assert(lute.subtitle == AR.L.CLASS_CAMP_AVOID and lute.dim == true)
assert(lute.title:find("^%d+%.") == nil)
assert(camp.rows[1].subtitle:find(AR.L.CLASS_CAMP_PLACE, 1, true) == nil)

-- Por debajo del nivel 5 no sale la sección.
AR.State.char.level = 4
AR.UI.Main.modules.class:Refresh()
assert(campOf(list.model) == nil)

-- Una rama sin prioridad de campamento no muestra la sección.
AR.State.char.level = 20
AllRounderCharDB.spec = "balance"
AR.UI.Main.modules.class:Refresh()
assert(campOf(list.model) == nil)
