local mock = dofile("tests/wowmock.lua")
AllRounderDB = nil
local names = { [19705] = "Well Fed", [1126] = "Mark of the Wild", [467] = "Thorns", [1229741] = "Camp" }
C_Spell.GetSpellName = function(id) return names[id] end
C_Spell.GetSpellTexture = function(id) return "icon-" .. id end
local freeSlots = { [0] = { 5, 0 }, [1] = { 0, 0 }, [2] = { 3, 8 } }
C_Container.GetContainerNumFreeSlots = function(bag) local v = freeSlots[bag]; if v then return v[1], v[2] end return 0, 0 end
C_Container.GetContainerNumSlots = function(bag) return bag == 5 and 0 or 16 end

local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
mock.event("PLAYER_LOGIN")

local known = { [1126] = true }
AR.State.spells.isKnown = function(id) return known[id] == true end
AR.State.char.class, AR.State.char.level, AR.State.char.resting = "DRUID", 12, false
AR.State.now = 100
AR.State.auras = { { name = "Thorns", spellId = 467, expirationTime = 160 } }

-- Comida, campamento y Marca de lo salvaje (conocida y sin poner); Espinas no la conoce: no cuenta.
local items = AR.BuffWatch:Items(AR.State)
local keys = {}
for _, item in ipairs(items) do keys[#keys + 1] = item.key end
assert(table.concat(keys, ",") == "food,camp,class1", table.concat(keys, ","))
known[467] = true
items = AR.BuffWatch:Items(AR.State)
assert(#items == 4 and items[4].key == "class2" and items[4].remaining == 60, "Espinas caduca en 1 minuto")
AR.State.auras = { { name = "Well Fed", expirationTime = 0 }, { spellId = 1229741, name = "Camp", expirationTime = 2000 },
    { name = "Mark of the Wild", expirationTime = 2000 }, { name = "Thorns", expirationTime = 2000 } }
assert(#AR.BuffWatch:Items(AR.State) == 0, "todo puesto: sin avisos")

-- El marco se muestra con los avisos, encima del marco del jugador, y se oculta descansando.
AR.State.auras = {}
AR.BuffWatch:Refresh()
local frame = AR.BuffWatch.frame
assert(frame:IsShown() and #frame.items == 4)
assert(frame.point[2] == PlayerFrame, "por defecto, encima del marco del jugador")
AR.State.char.resting = true
AR.BuffWatch:Refresh()
assert(not frame:IsShown())
AR.State.char.resting = false
AR.Settings:Set("screen.buffs", false)
AR.BuffWatch:Refresh()
assert(not frame:IsShown(), "desactivado en ajustes")
AR.Settings:Set("screen.buffs", true)

-- Arrastrar guarda la posición; Recolocar la borra y vuelve al sitio por defecto.
frame:RunScript("OnDragStart")
frame:SetPoint("CENTER", UIParent, "CENTER", 40, -20)
frame:RunScript("OnDragStop")
assert(AllRounderDB.positions.buffs.x == 40 and AllRounderDB.positions.buffs.y == -20)
assert(AR.Screen:ResetAll() and AllRounderDB.positions.buffs == nil and frame.point[2] == PlayerFrame)

-- Bolsas: generales (5 + 0), la de hierbas (familia 8) aparte y sin bolsa de componentes.
local general, reagent, special = AR.Bags.Count()
assert(general == 5 and reagent == nil and special[2] == 3)
AR.Bags:Refresh()
assert(AR.Bags.labels.general.text == "5" and AR.Bags.labels.general:IsShown())
assert(AR.Bags.labels.special[2].text == "3", "la bolsa de hierbas lleva su propio contador")
AR.Settings:Set("screen.bags", false)
assert(not AR.Bags.labels.general:IsShown())

-- Tooltip del botón de bolsa con el dinero.
AR.Settings:Set("screen.bags", true)
GetMoney = function() return 12345 end
GameTooltip.GetOwner = function() return MainMenuBarBackpackButton end
GameTooltip.lines = {}
MainMenuBarBackpackButton:RunScript("OnEnter")
assert(GameTooltip.lines[1] == string.format(AR.L.BAGS_MONEY, "12345"))
