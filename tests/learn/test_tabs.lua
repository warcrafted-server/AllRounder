local mock = dofile("tests/learn/wowmock.lua")
local NS, AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local L = NS.L

local real = {
    itemSources = NS.Data.itemSources, npcs = NS.Data.npcs, quests = NS.Data.quests,
    objects = NS.Data.objects, classSpells = NS.Data.classSpells, classTrainers = NS.Data.classTrainers,
}

local function rowsOf(model)
    local rows = {}
    for _, section in ipairs(model and model.sections or {}) do
        for _, row in ipairs(section.rows or {}) do rows[#rows + 1] = row end
    end
    return rows
end

local function rowOf(model, key)
    for _, row in ipairs(rowsOf(model)) do
        if row.key == key then return row end
    end
    return nil
end

local function blockOf(detail, label)
    for _, block in ipairs(detail.blocks or {}) do
        if block.label == label then return block end
    end
    return nil
end

local function lineTextOf(detail, label)
    local block = blockOf(detail, label)
    local lines = {}
    for _, line in ipairs(block and block.lines or {}) do lines[#lines + 1] = line.text end
    return table.concat(lines, "\n")
end

-- Datos mínimos para comprobar lista, ficha, filtros y marcas.
NS.db.chars = {}
NS.UI.Main:Open()
local main = NS.UI.Main
NS.Data.npcs = {
    [9001] = { "Vendedor Alianza", "Alliance Vendor", "A", 1418, 10.0, 20.0 },
    [9002] = { "Comerciante Horda", "Horde Trader", "H", 1419, 5.0, 6.0 },
    [9003] = { "Instructor neutral", "Neutral Trainer", nil, 1420, 1.0, 2.0 },
}
local spellNames = {}
C_Spell.GetSpellName = function(id) return spellNames[id] end
C_Spell.GetSpellTexture = function(id) return "texture" .. id end
C_Map.GetBestMapForUnit = function() return 1418 end
C_Map.GetMapInfo = function(map) return { name = "Zona " .. map } end

-- Hechizos: lista por nivel, ficha con instructores y marcas.
C_Spell.GetSpellName = function(id) return spellNames[id] end
C_Spell.GetSpellTexture = function(id) return "texture" .. id end
NS.Data.classSpells = { [8] = { 201, 10, 100, 202, 20, 200 }, [1] = { 301, 1, 10 } }
NS.Data.classTrainers = { [8] = { 9001, 9002, 9003 }, [1] = { 9003 } }
spellNames[201], spellNames[202], spellNames[301] = "Bola de fuego", "Escudo de hielo", "Carga"
C_CreatureInfo.GetClassInfo = function(id) if id == 8 then return { className = "Mago" } end end
NS.charDB.spellsTab = { class = 8, faltan = false }
NS.db.chars["Tester-Realm"] = { class = 8, level = 10, fac = "A", spells = { [201] = true } }
main:SetTab("spells")
local spells = main.modules.spells
assert(spells.bar:State().value == "class" and spells.bar.dropdown.label.text == L.CATEGORY_CLASS)
assert(spells.bar.dropdown2.label.text == "Mago")
local rows = rowsOf(spells.list.model)
assert(#rows == 2 and rowOf(spells.list.model, "s201") and rowOf(spells.list.model, "s202"))
assert(rowOf(spells.list.model, "s201").title == "Bola de fuego")
assert(rowOf(spells.list.model, "s201").meta == L.STATE_KNOWN)
assert(#spells.list.model.sections == 2)
local spellDetail = NS.UI.SpellDetail({ id = 201, nivel = 10, coste = 100, class = 8 })
assert(spellDetail.hint == nil)
assert(spells.list.detail and spells.list.detail.hint.text == "")
local spellHeads = {}
for _, head in ipairs(spells.list.heads.used) do spellHeads[head.text] = true end
assert(spellHeads[L.SPELL_META] and spellHeads[L.SOURCE_TRAINERS] and spellHeads[L.CHARACTERS])
assert(spells.list.detail.buttons[1]:IsShown() and spells.list.detail.buttons[1].text == L.IGNORE)
-- Lo ignorado nunca desaparece: con «Solo lo que me falta» sale en su sección, plegada y al final.
NS.Ignore:Set(202, true)
spells.bar.check:SetChecked(true)
spells:Changed()
local ignoredSection = spells.list.model.sections[#spells.list.model.sections]
assert(ignoredSection.collapsed == true and ignoredSection.rows[1].spellID == 202 and ignoredSection.rows[1].dim)
assert(ignoredSection.title:find(L.SPELL_GROUP_IGNORED, 1, true))
NS.Ignore:Set(202, false)
spells.bar.check:SetChecked(false)
spells:Changed()
-- Lo que la guía de la rama no pide va en su grupo, y la ficha dice por qué.
local realAdvice, realStatus = AR.UI.TrainAdvice, NS.DB.Status
AR.UI.TrainAdvice = function(id) return id == 202 and "skip" or "learn" end
NS.DB.Status = function(entry, ...) if entry.id == 202 then return "available" end return realStatus(entry, ...) end
spells:Refresh()
local skipRow = rowOf(spells.list.model, "s202")
assert(skipRow.dim and skipRow.subtitle:find(L.SPELL_SKIP, 1, true))
local skipSection
for _, section in ipairs(spells.list.model.sections) do if section.state == "skip" then skipSection = section end end
assert(skipSection and skipSection.title:find(L.SPELL_GROUP_SKIP, 1, true) and #skipSection.rows == 1)
assert(blockOf(skipRow.detail(skipRow), L.SPELL_ADVICE).text == L.SPELL_SKIP_WHY)
assert(table.concat(NS.TrainingSummary(), "|"):find(string.format(L.SUMMARY_SKIP, 1), 1, true))
AR.UI.TrainAdvice, NS.DB.Status = realAdvice, realStatus
spells:Refresh()
local spellTrainers = blockOf(spellDetail, L.SOURCE_TRAINERS)
assert(spellTrainers and #spellTrainers.lines == 2)
assert(spellTrainers.lines[1].text:find("Alliance Vendor", 1, true))
assert(not lineTextOf(spellDetail, L.SOURCE_TRAINERS):find("Horde Trader", 1, true))
assert(type(spellTrainers.lines[1].onClick) == "function")
mock.mapOpened = nil
spellTrainers.lines[1].onClick()
assert(mock.mapOpened == 1418)
-- La ventana propia no puede tapar el mapa: se cierra antes de abrirlo.
assert(not main:IsShown())
main:Open()
local before = #mock.marks
spellTrainers.lines[1].button.onClick()
assert(#mock.marks == before + 1)
assert(lineTextOf(spellDetail, L.CHARACTERS):find("Tester-Realm", 1, true))
spells.bar.dropdown2:Choose({ value = 1, text = "Warrior" })
rows = rowsOf(spells.list.model)
assert(#rows == 1 and rows[1].key == "s301")
NS.db.chars = {}
spells:Refresh()
assert(#rowsOf(spells.list.model) == 1 and rowOf(spells.list.model, "s301").meta == L.STATE_UNKNOWN)

-- Con los datos reales también se pinta.
NS.Data.itemSources, NS.Data.npcs = real.itemSources, real.npcs
NS.Data.quests, NS.Data.objects = real.quests, real.objects
NS.Data.classSpells, NS.Data.classTrainers = real.classSpells, real.classTrainers
C_Spell.GetSpellName, C_Spell.GetSpellTexture = function() return nil end, function() return nil end
spells:Refresh()
assert(#rowsOf(spells.list.model) > 20)
for _, entry in ipairs(AllRounderDB.log) do assert(entry.lvl ~= "error", entry.msg) end

-- Ordenar fuentes conserva el orden original dentro de cada grupo.
local fuentes = { { npc = 1 }, { npc = 2 }, { npc = 3, uiMap = 5, x = 1, y = 1 }, { npc = 4 } }
NS.UI.Common.SortSources(fuentes, 5)
assert(fuentes[1].npc == 3 and fuentes[2].npc == 1 and fuentes[3].npc == 2 and fuentes[4].npc == 4)
