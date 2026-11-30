local mock = dofile("tests/wowmock.lua")
local AR = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
AllRounderCharDB.recipes = AllRounderCharDB.recipes or {}
local R = AR.ProfessionRoute
local EPS = 0.000000001

local function near(a, b)
    return math.abs(a - b) <= EPS
end

local function recipe(id, min, y, g, item, reagents)
    return { id = id, min = min, y = y, g = g, item = item, r = reagents, name = { en = "Recipe " .. id } }
end

local function setProfession(skillLine, rank, maximum)
    AR.State.professions = { { name = "Test", skillLine = skillLine, rank = rank, maximum = maximum } }
end

local function baseDeps(recipes, opts)
    opts = opts or {}
    return {
        recipes = function() return recipes end,
        known = opts.known or function() return true end,
        have = opts.have or function() return 0 end,
        weight = opts.weight or function() return 1 end,
        spellName = function(id) return "Spell " .. id end,
        itemName = function(id) return "Item " .. id end,
        bestSource = opts.bestSource or function(id) return { kind = "vendor", npc = id } end,
        isTrainer = opts.isTrainer,
    }
end

-- Colores y probabilidades en los límites.
local bounds = { min = 10, y = 40, g = 70 }
assert(R.Color(9, bounds) == nil, "por debajo del mínimo no hay color")
assert(R.Color(10, bounds) == "orange")
assert(R.Color(39, bounds) == "orange")
assert(R.Color(40, bounds) == "yellow")
assert(R.Color(54, bounds) == "yellow")
assert(R.Color(55, bounds) == "green")
assert(R.Color(69, bounds) == "green")
assert(R.Color(70, bounds) == "gray")
assert(R.Color(200, bounds) == "gray")
assert(R.Color(1, { min = 10, y = 20, g = 30 }) == nil)
assert(R.Color(1, { min = 1, y = 1, g = 1 }) == "gray", "y = g en el mínimo ya es gris")
assert(R.Chance("orange") == 1 and R.Chance("yellow") == 0.75)
assert(R.Chance("green") == 0.25 and R.Chance("gray") == 0)

-- Ruta que agrupa tramos y cuenta las fabricaciones esperadas.
local grouped = {
    recipe(1, 1, 100, 200, 10, { { 100, 1 } }),
    recipe(2, 1, 100, 200, 11, { { 101, 3 } }),
}
local groupedRoute = R.Build({ rank = 10, maximum = 300 }, baseDeps(grouped), { target = 13 })
assert(groupedRoute.done and groupedRoute.blockedAt == nil)
assert(groupedRoute.totalCrafts == 3 and #groupedRoute.segments == 1)
local segment = groupedRoute.segments[1]
assert(segment.spellID == 1 and segment.name == "Spell 1" and segment.createdItem == 10)
assert(segment.fromRank == 10 and segment.toRank == 13 and segment.crafts == 3 and segment.color == "orange")
assert(#groupedRoute.materials == 1)
local material = groupedRoute.materials[1]
assert(material.itemID == 100 and material.need == 3 and material.have == 0 and material.missing == 3)
assert(material.name == "Item 100" and material.source and material.source.npc == 100)

local expected = { recipe(3, 1, 11, 13, 12, { { 100, 1 } }) }
local expectedRoute = R.Build({ rank = 10, maximum = 300 }, baseDeps(expected), { target = 13 })
assert(#expectedRoute.segments == 1, "las tres subidas seguidas son un solo tramo")
local expectedSegment = expectedRoute.segments[1]
assert(expectedSegment.spellID == 3 and expectedSegment.fromRank == 10 and expectedSegment.toRank == 13)
-- Naranja 1, amarilla 1/0.75 y verde 1/0.25: 6,33 esperadas -> 7 fabricaciones.
assert(expectedSegment.crafts == 7, expectedSegment.crafts)
assert(expectedRoute.totalCrafts == 7 and expectedRoute.materials[1].need == 7)

-- Materiales con existencias: have recorta missing y no hay fuente si no falta nada.
local stocked = { recipe(4, 1, 100, 200, 13, { { 100, 1 }, { 101, 5 } }) }
local stockedRoute = R.Build({ rank = 10, maximum = 300 }, baseDeps(stocked, {
    have = function(id) return id == 100 and 2 or 5 end,
}), { target = 11 })
assert(stockedRoute.materials[1].itemID == 100 and stockedRoute.materials[1].have == 2)
assert(stockedRoute.materials[1].missing == 0 and stockedRoute.materials[1].source == nil)
assert(stockedRoute.materials[2].itemID == 101 and stockedRoute.materials[2].need == 5)
assert(stockedRoute.materials[2].have == 5 and stockedRoute.materials[2].missing == 0)

-- Prefiere la receta con menos materiales que faltan, aunque pida más en total.
local prefer = {
    recipe(900, 1, 100, 200, 20, { { 100, 4 } }),
    recipe(901, 1, 100, 200, 21, { { 101, 2 } }),
}
local preferRoute = R.Build({ rank = 10, maximum = 300 }, baseDeps(prefer, {
    have = function(id) return id == 100 and 3 or 0 end,
}), { target = 11 })
assert(preferRoute.segments[1].spellID == 900, "con 3 de 4 falta 1 y sale más barata que 2 de otra")

-- Bloqueo: sin receta conocida que dé puntos, propone hasta dos recetas nuevas cercanas.
local blockedList = {
    recipe(10, 1, 5, 9, 30, { { 100, 1 } }),      -- conocida y gris
    recipe(11, 12, 20, 30, 31, { { 100, 1 } }),   -- nueva, a 2 puntos
    recipe(12, 13, 20, 30, 32, { { 100, 1 } }),   -- nueva, del instructor
    recipe(13, 14, 20, 30, 33, { { 100, 1 } }),   -- nueva, tercera: no cabe
    recipe(14, 20, 30, 40, 34, { { 100, 1 } }),   -- nueva pero demasiado lejos
    recipe(15, 1, 5, 9, 35, { { 100, 1 } }),      -- nueva y ya gris
}
blockedList[2].learn = 111
local blockedRoute = R.Build({ rank = 10, maximum = 300 }, baseDeps(blockedList, {
    known = function(id) return id == 10 end,
    isTrainer = function(id) return id == 12 end,
}), { target = 20 })
assert(blockedRoute.blockedAt == 10 and blockedRoute.done == false)
assert(#blockedRoute.segments == 0 and #blockedRoute.materials == 0 and blockedRoute.totalCrafts == 0)
assert(#blockedRoute.next == 2, #blockedRoute.next)
assert(blockedRoute.next[1].spellID == 11 and blockedRoute.next[1].min == 12)
assert(blockedRoute.next[1].name == "Spell 11" and blockedRoute.next[1].learn == 111)
assert(blockedRoute.next[1].trainer == false)
assert(blockedRoute.next[2].spellID == 12 and blockedRoute.next[2].trainer == true)
assert(blockedRoute.next[2].learn == nil)
assert(R.Build({ rank = 10, maximum = 300 }, baseDeps(grouped), { target = 13 }).next == nil)

-- Con los datos reales: Peletería a 70 propone recetas de objeto y al menos una con vendedor.
AR.State.char.faction = "Alliance"
AR.State.loc = { mapID = 2 }
AR.State.spells.isKnown = function() return false end
setProfession(165, 70, 300)
local realKeys = R.KeyRecipes(165)
assert(type(realKeys) == "table" and #realKeys >= 1 and #realKeys <= 5, "recetas que te convienen reales")
local realVendor = false
for _, key in ipairs(realKeys) do
    assert(key.learn and key.learn > 0 and key.source and key.source.kind)
    if key.source.kind == "vendor" then realVendor = true end
end
assert(realVendor, "con los datos reales hay al menos una receta con vendedor")

-- Vendedor más cercano y peso 0,5 si el reactivo lo vende alguien.
AR.Data.professionRecipes[9998] = {
    recipe(9001, 1, 100, 200, 40, { { 700, 3 } }),
    recipe(9002, 1, 100, 200, 41, { { 702, 2 } }),
}
AR.Data.reagents[700] = { name = { en = "Bought Hide" } }
AR.Data.vendors = {
    [10] = { items = { { i = 700, p = 500 } } },
    [11] = { items = { { i = 700, p = 900 } } },
    [12] = { items = { { i = 701, p = 50 } } },
}
AR.Data.npcs = {
    [10] = { name = { en = "Far vendor" }, pos = { { m = 1, x = 0.1, y = 0.1 } } },
    [11] = { name = { en = "Near vendor" }, pos = { { m = 2, x = 0.2, y = 0.2 } } },
}
AR.State.loc = { mapID = 2 }
local countArgs
C_Item.GetItemCount = function(id, bank)
    countArgs = { id = id, bank = bank }
    return 0
end
AR.State.spells.isKnown = function() return true end
setProfession(9998, 10, 300)
R.SetTarget(9998, 5)
mock.now = mock.now + 3
local vendorRoute = R.Query(9998)
assert(vendorRoute and vendorRoute.target == 15)
-- 3 compras a peso 0,5 cuestan 1,5; 2 unidades no vendidas cuestan 2.
assert(vendorRoute.segments[1].spellID == 9001, "el reactivo de vendedor pesa menos")
assert(vendorRoute.segments[1].crafts == 5)
assert(#vendorRoute.materials == 1)
local bought = vendorRoute.materials[1]
assert(bought.itemID == 700 and bought.need == 15 and bought.missing == 15)
assert(bought.name == "Bought Hide")
assert(bought.source and bought.source.kind == "vendor" and bought.source.npc == 11)
assert(bought.source.price == 900)
assert(bought.source.location.mapID == 2 and near(bought.source.location.x, 0.2))
assert(countArgs.bank == true, "las existencias cuentan también el banco")

-- Con los datos reales: Peletería (165) de 70 a 80 con las recetas de min <= 70.
local knownLeather = {}
for _, entry in ipairs(AR.Data.professionRecipes[165]) do
    if entry.min <= 70 then
        knownLeather[entry.id] = true
    end
end
AR.State.spells.isKnown = function(id) return knownLeather[id] == true end
setProfession(165, 70, 300)
R.SetTarget(165, 10)
mock.now = mock.now + 3
local realRoute = R.Query(165)
assert(realRoute, "la ruta real no puede ser nil")
assert(realRoute.target == 80 and realRoute.done == true and realRoute.blockedAt == nil)
assert(#realRoute.segments >= 1 and realRoute.totalCrafts >= 1)
assert(realRoute.segments[1].fromRank == 70)
assert(realRoute.segments[#realRoute.segments].toRank == 80)
assert(#realRoute.materials >= 1)

-- Objetivo 5, 10 y tope, guardado por personaje y acotado al máximo.
AR.Data.professionRecipes[9999] = { recipe(9100, 1, 300, 400, 50, { { 703, 1 } }) }
AR.State.spells.isKnown = function() return true end
setProfession(9999, 70, 100)
assert(R.GetTarget(9999) == 10, "por defecto 10")
mock.now = mock.now + 3
assert(R.Query(9999).target == 80)
assert(R.SetTarget(9999, 5) and R.GetTarget(9999) == 5)
mock.now = mock.now + 3
assert(R.Query(9999).target == 75)
assert(R.SetTarget(9999, "max") and R.GetTarget(9999) == "max")
assert(AllRounderCharDB.routeTargets[9999] == "max")
mock.now = mock.now + 3
assert(R.Query(9999).target == 100)
setProfession(9999, 70, 75)
R.SetTarget(9999, 10)
mock.now = mock.now + 3
assert(R.Query(9999).target == 75, "el objetivo no pasa del máximo")
assert(R.SetTarget(9999, 7) == false and R.GetTarget(9999) == 10)
setProfession(9999, 10, 0)
R.SetTarget(9999, "max")
mock.now = mock.now + 3
assert(R.Query(9999).target == 20, "sin máximo conocido, el tope es el objetivo normal")

-- La ruta usa la receta conocida por el escaneo de la ventana de profesión aunque IsPlayerSpell no la vea.
AR.Data.professionRecipes[9996] = {
    { id = 9201, min = 1, y = 100, g = 200, item = 60, r = { { 704, 1 } } },
    { id = 9202, min = 1, y = 100, g = 200, item = 61, r = { { 705, 2 } } },
}
AR.State.spells.isKnown = function() return false end
AllRounderCharDB.recipes[9996] = { known = { [9201] = true } }
setProfession(9996, 10, 300)
R.SetTarget(9996, 5)
mock.now = mock.now + 3
local scannedRoute = R.Query(9996)
assert(scannedRoute and scannedRoute.segments[1] and scannedRoute.segments[1].spellID == 9201,
    "la receta conocida por el escaneo sirve para la ruta")

-- Recetas nuevas del instructor con su coste y la ubicación más cercana.
AR.Data.professionSpells[9997] = {
    { id = 1, skill = 1, tier = 1, name = { en = "New One" }, cost = 500 },
    { id = 2, skill = 25, name = { en = "New Two" }, cost = 100 },
    { id = 3, skill = 60, name = { en = "Too High" }, cost = 50 },
    { id = 4, skill = 1, name = { en = "Known" }, cost = 10 },
    { id = 5, skill = 1, name = { en = "Unknown" } },
    { id = 6, skill = 1, name = { en = "No Cost" } },
    { id = 7, skill = 1, tier = 2, name = { en = "Journeyman" }, cost = 1000 },
}
AR.Data.professionRecipes[9997] = {
    { id = 1, min = 1, y = 10, g = 20 }, { id = 2, min = 25, y = 40, g = 60 }, { id = 3, min = 60, y = 70, g = 80 },
    { id = 4, min = 1, y = 10, g = 20 }, { id = 5, min = 1, y = 10, g = 20 }, { id = 6, min = 1, y = 10, g = 20 },
}
AR.Data.trainers[9997] = { 20, 21 }
AR.Data.npcs[20] = { name = { en = "Near trainer" }, pos = { { m = 2, x = 0.3, y = 0.3 } } }
AR.Data.npcs[21] = { name = { en = "Far trainer" }, pos = { { m = 1, x = 0.4, y = 0.4 } } }
AR.State.loc = { mapID = 2 }
AR.State.spells.isKnown = function(id)
    if id == 4 then return true end
    if id == 5 then return nil end
    return false
end
setProfession(9997, 50, 300)
local trainer = R.NewTrainerSpells(9997)
assert(trainer and trainer.count == 3, trainer and trainer.count)
for _, spell in ipairs(trainer.spells) do assert(spell.spellID ~= 7, "los rangos no son recetas") end
assert(trainer.cost == 600 and trainer.partial == true, "a 6 le falta el coste")
assert(trainer.spells[1].spellID == 1 and trainer.spells[1].name == "New One")
assert(trainer.spells[2].spellID == 6 and trainer.spells[3].spellID == 2)
assert(trainer.location and trainer.location.npc == 20 and trainer.location.mapID == 2)
AR.Data.professionSpells[9997][6].cost = 50
trainer = R.NewTrainerSpells(9997)
assert(trainer.cost == 650 and trainer.partial == false, "con todos los costes, el total es exacto")
-- Aunque IsPlayerSpell no la vea, la receta del escaneo ya está aprendida y no cuenta como nueva.
AllRounderCharDB.recipes[9997] = { known = { [1] = true } }
trainer = R.NewTrainerSpells(9997)
assert(trainer.count == 2 and trainer.cost == 150, "la receta conocida por el escaneo no es nueva")
for _, spell in ipairs(trainer.spells) do assert(spell.spellID ~= 1, "fuera la receta del escaneo") end
AllRounderCharDB.recipes[9997] = nil

-- Tope del rango actual: hay que aprender el siguiente en el instructor.
assert(R.AtCap({ rank = 150, maximum = 150 }) == true)
assert(R.AtCap({ rank = 149, maximum = 150 }) == false)
assert(R.AtCap({ rank = 300, maximum = 300 }) == false, "300 es el tope de la profesión")
assert(R.AtCap({ rank = 0, maximum = 0 }) == false)
setProfession(9997, 75, 75)
assert(R.AtCap(9997) == true)
assert(R.AtCap({}) == false)

-- En combate no se consulta la ruta.
setProfession(165, 70, 300)
InCombatLockdown = function() return true end
mock.now = mock.now + 3
assert(R.Query(165) == nil)
InCombatLockdown = function() return false end
mock.now = mock.now + 3
assert(R.Query(165) ~= nil)

-- Recetas que se aprenden con un objeto: filtros, fuentes, prioridad y orden.
AR.State.char.faction = "Alliance"
AR.State.loc = { mapID = 1 }
AR.Data.npcs[30] = { name = { en = "Dropper A" }, pos = { { m = 1, x = 0.1, y = 0.1 } } }
AR.Data.npcs[31] = { name = { en = "Dropper B" }, pos = { { m = 1, x = 0.2, y = 0.2 } } }
AR.Data.npcs[32] = { name = { en = "Neutral vendor" }, pos = { { m = 1, x = 0.3, y = 0.3 } } }
AR.Data.npcs[50] = { name = { en = "Horde vendor" }, pos = { { m = 1, x = 0.4, y = 0.4 } }, side = "H" }
AR.Data.vendors[32] = { items = { { i = 9101, p = 1500 }, { i = 9102, p = 700 } } }
AR.Data.recipes[9101] = { spell = 101, vendor = { 50, 32 } }
AR.Data.recipes[9102] = { spell = 105, vendor = { 50 }, quest = { 5002 } }
AR.Data.recipes[9103] = { spell = 102, quest = { 5003, 5004 } }
AR.Data.recipes[9104] = { spell = 103, drop = { 30, 31, 777 }, dropCount = 8 }
AR.Data.recipes[9105] = { spell = 104, object = { 123, 456 } }
AR.Data.recipes[9106] = { spell = 106 }
AR.Data.quests[5002] = { name = { en = "A quest" } }
AR.Data.quests[5004] = { name = { en = "Named quest" } }
AR.Data.professionRecipes[9001] = {
    { id = 101, min = 10, y = 60, g = 100, learn = 9101, name = { en = "Key Vendor" } },
    { id = 102, min = 55, y = 70, g = 100, learn = 9103, name = { en = "Key Quest" } },
    { id = 103, min = 1, y = 60, g = 100, learn = 9104, name = { en = "Key Drop" } },
    { id = 104, min = 1, y = 60, g = 100, learn = 9105, name = { en = "Key Object" } },
    { id = 105, min = 1, y = 60, g = 100, learn = 9102, name = { en = "Key Fallback" } },
    { id = 106, min = 1, y = 60, g = 100, learn = 9106, name = { en = "Key No Source" } },
    { id = 107, min = 1, y = 60, g = 50, learn = 9101, name = { en = "Key Gray" } },
    { id = 108, min = 61, y = 70, g = 100, learn = 9101, name = { en = "Key Too Far" } },
    { id = 109, min = 1, y = 60, g = 100, name = { en = "Key Trainer" } },
    { id = 110, min = 1, y = 60, g = 100, learn = 9101, name = { en = "Key Known" } },
}
AR.State.spells.isKnown = function(id) return id == 110 end
setProfession(9001, 50, 300)
local keys = R.KeyRecipes(9001)
assert(type(keys) == "table" and #keys == 5, "conocida, gris, lejana, sin objeto y sin fuente quedan fuera")
local order = {}
for index, key in ipairs(keys) do order[index] = key.spellID end
assert(table.concat(order, ",") == "101,103,104,105,102", table.concat(order, ","))
assert(keys[1].name == "Key Vendor" and keys[1].color == "orange" and keys[1].min == 10)
assert(keys[1].source.kind == "vendor" and keys[1].source.npc == 32 and keys[1].source.price == 1500)
assert(keys[1].source.location.mapID == 1 and near(keys[1].source.location.x, 0.3))
assert(keys[2].source.kind == "drop" and keys[2].source.count == 8)
assert(#keys[2].source.names == 2 and keys[2].source.names[1] == "Dropper A"
    and keys[2].source.names[2] == "Dropper B", "el PNJ que no existe en npcs no da nombre")
assert(keys[3].source.kind == "object")
assert(keys[4].source.kind == "quest" and keys[4].source.quest == 5002
    and keys[4].source.questName == "A quest", "el vendedor del otro bando deja paso a la misión")
assert(keys[5].source.kind == "quest" and keys[5].source.quest == 5004
    and keys[5].source.questName == "Named quest", "la primera misión con nombre")
assert(keys[5].min == 55 and keys[5].color == nil, "aún no se puede usar")
assert(R.KeyRecipes(9001) ~= nil, "sin combate se puede consultar")
InCombatLockdown = function() return true end
assert(R.KeyRecipes(9001) == nil)
InCombatLockdown = function() return false end

-- Una receta conocida por el escaneo no sale como receta que te conviene, aunque IsPlayerSpell no la vea.
AllRounderCharDB.recipes[9001] = { known = { [101] = true } }
local scannedKeys = R.KeyRecipes(9001)
local scannedOrder = {}
for index, key in ipairs(scannedKeys or {}) do scannedOrder[index] = key.spellID end
assert(table.concat(scannedOrder, ",") == "103,104,105,102", table.concat(scannedOrder, ","))
AllRounderCharDB.recipes[9001] = nil
