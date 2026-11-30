local ADDON, AR = ...

-- Ruta de subida de una profesión con el mínimo de materiales: portada de
-- FarmAdvisor LevelRoute.Build, sin las mejoras de equipo.
local ProfessionRoute = {}
AR.ProfessionRoute = ProfessionRoute

local DEFAULT_TARGET = 10
local DEFAULT_MAX_STEPS = 400
local MAX_NEXT = 2
local EPSILON = 0.000000001
local CACHE_SECONDS = 2

local CHANCES = { orange = 1, yellow = 0.75, green = 0.25, gray = 0 }

local function cleanName(value)
    if type(value) == "string" and value ~= "" then
        return value
    end
    return nil
end

local function rawName(value)
    local name = cleanName(value)
    if name then
        return name
    end
    if type(value) == "table" then
        return cleanName(value.es) or cleanName(value.en)
    end
    return nil
end

local function ceilCrafts(value)
    local crafts = math.ceil(value - EPSILON)
    if crafts < 1 then
        crafts = 1
    end
    return crafts
end

-- Color de una receta para el rango `rank`: nil si aún no se puede usar.
function ProfessionRoute.Color(rank, recipe)
    if type(rank) ~= "number" or type(recipe) ~= "table" then
        return nil
    end
    local minimo = tonumber(recipe.min or recipe.minimo)
    local amarillo = tonumber(recipe.y or recipe.verde)
    local gris = tonumber(recipe.g or recipe.gris)
    if not minimo or not amarillo or not gris then
        return nil
    end
    if rank < minimo then
        return nil
    end
    if rank < amarillo then
        return "orange"
    end
    if rank < (amarillo + gris) / 2 then
        return "yellow"
    end
    if rank < gris then
        return "green"
    end
    return "gray"
end

function ProfessionRoute.Chance(color)
    return CHANCES[color]
end

local function normalizeList(list)
    local recipes = {}
    if type(list) ~= "table" then
        return recipes
    end
    for index = 1, #list do
        local raw = list[index]
        if type(raw) == "table" then
            local spellID = tonumber(raw.id or raw.spellID)
            local minimo = tonumber(raw.min or raw.minimo)
            local amarillo = tonumber(raw.y or raw.verde)
            local gris = tonumber(raw.g or raw.gris)
            if spellID and minimo and amarillo and gris then
                local reagents, units = {}, 0
                local entries = type(raw.r) == "table" and raw.r or raw.reagents
                if type(entries) == "table" then
                    for i = 1, #entries do
                        local entry = entries[i]
                        if type(entry) == "table" then
                            local itemID = tonumber(entry.itemID) or tonumber(entry[1])
                            local need = tonumber(entry.need) or tonumber(entry[2])
                            if itemID and itemID > 0 and need and need > 0 then
                                reagents[#reagents + 1] = { itemID = itemID, need = need }
                                units = units + need
                            end
                        end
                    end
                end
                recipes[#recipes + 1] = {
                    spellID = spellID,
                    min = minimo,
                    y = amarillo,
                    g = gris,
                    learn = tonumber(raw.learn),
                    createdItem = tonumber(raw.item) or tonumber(raw.createdItem) or 0,
                    name = rawName(raw.name),
                    reagents = reagents,
                    units = units,
                }
            end
        end
    end
    table.sort(recipes, function(a, b)
        return a.spellID < b.spellID
    end)
    return recipes
end

-- Ruta de subida entre `profession.rank` y `opts.target` con el mínimo de
-- materiales. Todo lo del cliente y del estado entra por `deps`.
function ProfessionRoute.Build(profession, deps, opts)
    if type(profession) ~= "table" then
        return nil
    end
    deps = type(deps) == "table" and deps or {}
    opts = type(opts) == "table" and opts or {}

    local rank = math.max(0, math.floor(tonumber(profession.rank) or 0))
    local maximum = math.max(0, math.floor(tonumber(profession.maximum) or 0))
    local target = opts.target
    if target == "max" then
        target = maximum > 0 and maximum or rank + DEFAULT_TARGET
    end
    target = tonumber(target) or rank + DEFAULT_TARGET
    target = math.max(0, math.floor(target))
    if maximum > 0 and target > maximum then
        target = maximum
    end
    local maxSteps = math.floor(tonumber(opts.maxSteps) or DEFAULT_MAX_STEPS)
    if maxSteps < 0 then
        maxSteps = 0
    end

    local result = {
        rank = rank,
        target = target,
        segments = {},
        materials = {},
        totalCrafts = 0,
        blockedAt = nil,
        done = rank >= target,
    }
    if rank >= target then
        return result
    end

    local recipes = normalizeList(type(deps.recipes) == "function" and deps.recipes() or nil)
    local recipeByID = {}
    for index = 1, #recipes do
        recipeByID[recipes[index].spellID] = recipes[index]
        recipes[index].known = type(deps.known) == "function" and deps.known(recipes[index].spellID) == true
    end

    local inventory = {}
    local haveCache, weightCache = {}, {}

    local function have(itemID)
        local value = haveCache[itemID]
        if value == nil then
            value = type(deps.have) == "function" and tonumber(deps.have(itemID)) or 0
            if not value or value < 0 then
                value = 0
            end
            haveCache[itemID] = value
        end
        return value
    end

    local function weight(itemID)
        local value = weightCache[itemID]
        if value == nil then
            value = type(deps.weight) == "function" and tonumber(deps.weight(itemID)) or nil
            if not value or value < 0 then
                value = 1
            end
            weightCache[itemID] = value
        end
        return value
    end

    local function stock(itemID)
        if inventory[itemID] == nil then
            inventory[itemID] = have(itemID)
        end
        return inventory[itemID]
    end

    local function craftCost(recipe)
        local cost = 0
        for i = 1, #recipe.reagents do
            local reagent = recipe.reagents[i]
            local missing = reagent.need - stock(reagent.itemID)
            if missing > 0 then
                cost = cost + missing * weight(reagent.itemID)
            end
        end
        return cost
    end

    local function consume(recipe, crafts)
        for i = 1, #recipe.reagents do
            local reagent = recipe.reagents[i]
            inventory[reagent.itemID] = math.max(0, stock(reagent.itemID) - reagent.need * crafts)
        end
    end

    local function colorAt(recipe, rankValue)
        return ProfessionRoute.Color(rankValue, recipe)
    end

    local function recipeName(recipe)
        local name = type(deps.spellName) == "function" and cleanName(deps.spellName(recipe.spellID)) or nil
        return name or recipe.name
    end

    local function bestRecipe(rankValue)
        local best, bestCost, bestChance, bestUnits
        for i = 1, #recipes do
            local recipe = recipes[i]
            if recipe.known then
                local color = colorAt(recipe, rankValue)
                local chance = color and CHANCES[color] or nil
                if chance and chance > 0 then
                    local cost = craftCost(recipe) / chance
                    local better = false
                    if not best then
                        better = true
                    elseif cost < bestCost - EPSILON then
                        better = true
                    elseif math.abs(cost - bestCost) <= EPSILON then
                        if chance > bestChance then
                            better = true
                        elseif chance == bestChance then
                            if recipe.units < bestUnits then
                                better = true
                            elseif recipe.units == bestUnits and recipe.spellID < best.spellID then
                                better = true
                            end
                        end
                    end
                    if better then
                        best = recipe
                        bestCost = cost
                        bestChance = chance
                        bestUnits = recipe.units
                    end
                end
            end
        end
        return best
    end

    local segments = {}
    local lastSegment = nil
    local rankNow = rank
    local blocked = nil

    local function addCraft(recipe, expected, rankValue, color)
        if lastSegment and lastSegment.spellID == recipe.spellID and lastSegment.toRank == rankValue then
            lastSegment.expected = lastSegment.expected + expected
            lastSegment.toRank = rankValue + 1
        else
            lastSegment = {
                spellID = recipe.spellID,
                name = recipeName(recipe),
                createdItem = recipe.createdItem,
                fromRank = rankValue,
                toRank = rankValue + 1,
                expected = expected,
                color = color,
            }
            segments[#segments + 1] = lastSegment
        end
        consume(recipe, expected)
    end

    local steps = 0
    while rankNow < target and steps < maxSteps do
        steps = steps + 1
        local recipe = bestRecipe(rankNow)
        if not recipe then
            blocked = rankNow
            break
        end
        local color = colorAt(recipe, rankNow)
        addCraft(recipe, 1 / CHANCES[color], rankNow, color)
        rankNow = rankNow + 1
    end

    local finalSegments = {}
    local totals = {}
    local totalCrafts = 0
    for i = 1, #segments do
        local segment = segments[i]
        local crafts = ceilCrafts(segment.expected)
        totalCrafts = totalCrafts + crafts
        finalSegments[#finalSegments + 1] = {
            spellID = segment.spellID,
            name = segment.name,
            createdItem = segment.createdItem,
            fromRank = segment.fromRank,
            toRank = segment.toRank,
            crafts = crafts,
            color = segment.color,
        }
        local recipe = recipeByID[segment.spellID]
        if recipe then
            for j = 1, #recipe.reagents do
                local reagent = recipe.reagents[j]
                totals[reagent.itemID] = (totals[reagent.itemID] or 0) + reagent.need * crafts
            end
        end
    end

    local materials = {}
    for itemID, need in pairs(totals) do
        local total = math.ceil(need - EPSILON)
        local stocked = have(itemID)
        local missing = total - stocked
        if missing < 0 then
            missing = 0
        end
        local source = nil
        if missing > 0 and type(deps.bestSource) == "function" then
            source = deps.bestSource(itemID)
            if type(source) ~= "table" then
                source = nil
            end
        end
        materials[#materials + 1] = {
            itemID = itemID,
            name = type(deps.itemName) == "function" and cleanName(deps.itemName(itemID)) or nil,
            need = total,
            have = stocked,
            missing = missing,
            source = source,
        }
    end
    table.sort(materials, function(a, b)
        if a.missing ~= b.missing then
            return a.missing > b.missing
        end
        return a.itemID < b.itemID
    end)

    result.segments = finalSegments
    result.materials = materials
    result.totalCrafts = totalCrafts
    result.blockedAt = blocked
    result.done = blocked == nil and rankNow >= target

    if blocked then
        local nextRecipes = {}
        for i = 1, #recipes do
            local recipe = recipes[i]
            if not recipe.known and recipe.min <= blocked + 5 then
                local color = colorAt(recipe, math.max(blocked, recipe.min))
                local chance = color and CHANCES[color] or nil
                if chance and chance > 0 then
                    nextRecipes[#nextRecipes + 1] = {
                        spellID = recipe.spellID,
                        name = recipeName(recipe),
                        min = recipe.min,
                        learn = recipe.learn,
                        trainer = type(deps.isTrainer) == "function" and deps.isTrainer(recipe.spellID) == true or false,
                    }
                end
            end
        end
        table.sort(nextRecipes, function(a, b)
            if a.min ~= b.min then
                return a.min < b.min
            end
            return a.spellID < b.spellID
        end)
        while #nextRecipes > MAX_NEXT do
            nextRecipes[#nextRecipes] = nil
        end
        result.next = nextRecipes
    end

    return result
end

local vendorIndex = nil
local cache = {}

-- Índice inverso reactivo -> vendedores, construido una sola vez.
local function vendorsFor(itemID)
    if not vendorIndex then
        vendorIndex = {}
        for npcID, vendor in pairs(AR.Data.vendors or {}) do
            for _, entry in ipairs(type(vendor) == "table" and vendor.items or {}) do
                local item = tonumber(entry.i)
                if item then
                    local list = vendorIndex[item]
                    if not list then
                        list = {}
                        vendorIndex[item] = list
                    end
                    list[#list + 1] = { npc = npcID, price = tonumber(entry.p) }
                end
            end
        end
    end
    return vendorIndex[itemID] or {}
end

local function isSecret(value)
    if type(value) ~= "number" then
        return false
    end
    if not AR.Compat:has("issecretvalue") then
        return false
    end
    local ok, secret = AR.Compat:call(issecretvalue, value)
    return ok and secret == true
end

local function itemCount(itemID)
    if type(itemID) ~= "number" or isSecret(itemID) then
        return 0
    end
    if not AR.Compat:has("C_Item.GetItemCount") then
        return 0
    end
    local ok, count = AR.Compat:call(C_Item.GetItemCount, itemID, true)
    if not ok or type(count) ~= "number" or isSecret(count) then
        return 0
    end
    return count > 0 and math.floor(count) or 0
end

local function professionNow()
    if AR.Compat:has("GetTime") then
        local ok, value = AR.Compat:call(GetTime)
        if ok and type(value) == "number" then
            return value
        end
    end
    return nil
end

local function inCombat()
    if AR.Compat:has("InCombatLockdown") then
        local ok, value = AR.Compat:call(InCombatLockdown)
        if ok and value == true then
            return true
        end
    end
    return false
end

local function professionOf(skillLine)
    for _, profession in ipairs(AR.State.professions or {}) do
        if profession.skillLine == skillLine then
            return profession
        end
    end
    return nil
end

-- IsPlayerSpell no ve todas las recetas de profesión; la ventana de profesión sí.
local function recipeKnown(skillLine, spellID)
    if AR.Professions and type(AR.Professions.KnownRecipes) == "function" then
        local known = AR.Professions:KnownRecipes(skillLine)
        if type(known) == "table" and known[spellID] == true then
            return true
        end
    end
    local isKnown = AR.State.spells and AR.State.spells.isKnown
    if type(isKnown) ~= "function" then
        return nil
    end
    local ok, known = pcall(isKnown, spellID)
    if not ok then
        return nil
    end
    if known == true then
        return true
    end
    if known == false then
        return false
    end
    return nil
end

local function routeTargets()
    AllRounderCharDB = type(AllRounderCharDB) == "table" and AllRounderCharDB or {}
    AllRounderCharDB.routeTargets = type(AllRounderCharDB.routeTargets) == "table" and AllRounderCharDB.routeTargets or {}
    return AllRounderCharDB.routeTargets
end

-- Objetivo guardado por personaje: 5, 10 (puntos que subir) o "max" (tope).
function ProfessionRoute.GetTarget(skillLine)
    local value = routeTargets()[skillLine]
    if value == "max" then
        return "max"
    end
    value = tonumber(value)
    if value == 5 or value == 10 then
        return value
    end
    return DEFAULT_TARGET
end

function ProfessionRoute.SetTarget(skillLine, value)
    if value ~= 5 and value ~= 10 and value ~= "max" then
        return false
    end
    routeTargets()[skillLine] = value
    cache = {}
    return true
end

local function resolveTarget(profession, value)
    local rank = math.max(0, math.floor(tonumber(profession.rank) or 0))
    local maximum = math.max(0, math.floor(tonumber(profession.maximum) or 0))
    local target
    if value == "max" then
        target = maximum > 0 and maximum or rank + DEFAULT_TARGET
    else
        target = rank + (tonumber(value) or DEFAULT_TARGET)
    end
    if maximum > 0 and target > maximum then
        target = maximum
    end
    return target
end

local function dependencies(skillLine)
    local list = AR.Data.professionRecipes and AR.Data.professionRecipes[skillLine] or nil
    local bySpell = {}
    for _, entry in ipairs(type(list) == "table" and list or {}) do
        if entry.id and not bySpell[entry.id] then
            bySpell[entry.id] = entry
        end
    end
    local trainerSpells = {}
    for _, spell in ipairs(AR.Data.professionSpells and AR.Data.professionSpells[skillLine] or {}) do
        if spell.id then
            trainerSpells[spell.id] = true
        end
    end
    local function spellName(spellID)
        local entry = bySpell[spellID]
        if entry then
            return AR.Data:Name(entry)
        end
        if not isSecret(spellID) and AR.Compat:has("C_Spell.GetSpellName") then
            local ok, name = AR.Compat:call(C_Spell.GetSpellName, spellID)
            if ok and type(name) == "string" then
                return name
            end
        end
        return nil
    end
    local function itemName(itemID)
        local entry = AR.Data.reagents and AR.Data.reagents[itemID]
        if entry then
            return AR.Data:Name(entry)
        end
        if not isSecret(itemID) and AR.Compat:has("C_Item.GetItemInfo") then
            local ok, name = AR.Compat:call(C_Item.GetItemInfo, itemID)
            if ok and type(name) == "string" then
                return name
            end
        end
        return nil
    end
    local function bestSource(itemID)
        local vendors = vendorsFor(itemID)
        if #vendors == 0 then
            return nil
        end
        local ids, prices = {}, {}
        for index = 1, #vendors do
            local vendor = vendors[index]
            ids[index] = vendor.npc
            prices[vendor.npc] = prices[vendor.npc] or vendor.price
        end
        local location = AR.Engine.Providers.NpcLocation(AR.Data, ids, AR.State)
        local npc = location and location.npc or vendors[1].npc
        return { kind = "vendor", npc = npc, price = prices[npc], location = location }
    end
    return {
        recipes = function()
            return list
        end,
        known = function(spellID)
            return recipeKnown(skillLine, spellID) == true
        end,
        have = itemCount,
        weight = function(itemID)
            return #vendorsFor(itemID) > 0 and 0.5 or 1
        end,
        spellName = spellName,
        itemName = itemName,
        bestSource = bestSource,
        isTrainer = function(spellID)
            return trainerSpells[spellID] == true
        end,
    }
end

-- Ruta de la profesión con el estado actual; nil en combate o si no la tienes.
function ProfessionRoute.Query(skillLine)
    if inCombat() then
        return nil
    end
    local profession = professionOf(skillLine)
    if not profession then
        return nil
    end
    local targetValue = ProfessionRoute.GetTarget(skillLine)
    local target = resolveTarget(profession, targetValue)
    local key = tostring(skillLine) .. ":" .. tostring(targetValue)
    local now = professionNow()
    local hit = cache[key]
    if now and hit and now < hit.expires then
        return hit.value
    end
    local result = ProfessionRoute.Build(profession, dependencies(skillLine), { target = target })
    if now then
        cache[key] = { value = result, expires = now + CACHE_SECONDS }
    end
    return result
end

-- Hechizos de la profesión que el instructor tiene y aún no conoces.
function ProfessionRoute.NewTrainerSpells(skillLine)
    local profession = professionOf(skillLine)
    if not profession then
        return nil
    end
    local rank = tonumber(profession.rank) or 0
    local spells, cost, partial = {}, 0, false
    -- Solo recetas: los rangos y la propia profesión no están en professionRecipes, y su habilidad es la real.
    local minimum = {}
    for _, recipe in ipairs(AR.Data.professionRecipes and AR.Data.professionRecipes[skillLine] or {}) do
        minimum[recipe.id] = tonumber(recipe.min)
    end
    for _, spell in ipairs(AR.Data.professionSpells and AR.Data.professionSpells[skillLine] or {}) do
        local skill = minimum[spell.id]
        if spell.id and skill and skill <= rank and recipeKnown(skillLine, spell.id) == false then
            local price = tonumber(spell.cost)
            if price then
                cost = cost + price
            else
                partial = true
            end
            spells[#spells + 1] = {
                spellID = spell.id,
                name = AR.Data:Name(spell),
                skill = skill,
                tier = spell.tier,
                cost = price,
            }
        end
    end
    table.sort(spells, function(a, b)
        if a.skill ~= b.skill then
            return a.skill < b.skill
        end
        return a.spellID < b.spellID
    end)
    return {
        spells = spells,
        count = #spells,
        cost = cost,
        partial = partial,
        location = AR.Engine.Providers.NpcLocation(AR.Data, AR.Data.trainers and AR.Data.trainers[skillLine], AR.State),
    }
end

local MAX_KEY_RECIPES = 5

local function vendorPrice(npcID, itemID)
    local vendor = AR.Data.vendors and AR.Data.vendors[npcID]
    for _, entry in ipairs(type(vendor) == "table" and vendor.items or {}) do
        if tonumber(entry.i) == itemID then
            return tonumber(entry.p)
        end
    end
    return nil
end

-- Mejor fuente de una receta de objeto, por orden: vendedor alcanzable, misión, botín y mundo.
local function keySource(learn)
    local info = AR.Data.recipes and AR.Data.recipes[learn]
    if type(info) ~= "table" then
        return nil
    end
    local location = AR.Engine.Providers.NpcLocation(AR.Data, info.vendor, AR.State)
    if location then
        return {
            kind = "vendor",
            npc = location.npc,
            price = vendorPrice(location.npc, learn),
            location = location,
        }
    end
    for _, questID in ipairs(info.quest or {}) do
        local quest = AR.Data.quests and AR.Data.quests[questID]
        local questName = quest and AR.Data:Name(quest)
        if questName then
            return { kind = "quest", quest = questID, questName = questName }
        end
    end
    local names = {}
    for _, npcID in ipairs(info.drop or {}) do
        local npc = AR.Data.npcs and AR.Data.npcs[npcID]
        local npcName = npc and AR.Data:Name(npc)
        if npcName and #names < 2 then
            names[#names + 1] = npcName
        end
    end
    if #names > 0 then
        return { kind = "drop", names = names, count = tonumber(info.dropCount) or #(info.drop or {}) }
    end
    if type(info.object) == "table" and #info.object > 0 then
        return { kind = "object" }
    end
    return nil
end

-- Recetas de objeto que aún no conoces, que dan puntos o están a punto, y dónde conseguirlas.
function ProfessionRoute.KeyRecipes(skillLine)
    if inCombat() then
        return nil
    end
    local profession = professionOf(skillLine)
    if not profession then
        return nil
    end
    local rank = math.max(0, math.floor(tonumber(profession.rank) or 0))
    local result = {}
    for _, recipe in ipairs(AR.Data.professionRecipes and AR.Data.professionRecipes[skillLine] or {}) do
        local spellID = tonumber(recipe.id)
        local learn = tonumber(recipe.learn)
        local minimo = tonumber(recipe.min)
        local gris = tonumber(recipe.g)
        if spellID and learn and minimo and gris and minimo <= rank + 10 and rank < gris
                and recipeKnown(skillLine, spellID) == false then
            local source = keySource(learn)
            if source then
                result[#result + 1] = {
                    spellID = spellID,
                    name = AR.Data:Name(recipe) or rawName(recipe.name),
                    min = minimo,
                    learn = learn,
                    color = ProfessionRoute.Color(rank, recipe),
                    source = source,
                }
            end
        end
    end
    table.sort(result, function(a, b)
        local usableA, usableB = a.min <= rank, b.min <= rank
        if usableA ~= usableB then
            return usableA
        end
        local vendorA, vendorB = a.source.kind == "vendor", b.source.kind == "vendor"
        if vendorA ~= vendorB then
            return vendorA
        end
        local chanceA, chanceB = CHANCES[a.color] or 0, CHANCES[b.color] or 0
        if chanceA ~= chanceB then
            return chanceA > chanceB
        end
        if a.min ~= b.min then
            -- Entre las que ya puedes usar, las más avanzadas; entre las próximas, las más cercanas.
            if usableA then
                return a.min > b.min
            end
            return a.min < b.min
        end
        return a.spellID < b.spellID
    end)
    while #result > MAX_KEY_RECIPES do
        result[#result] = nil
    end
    return result
end

-- En el tope del rango actual hay que aprender el siguiente en el instructor.
function ProfessionRoute.AtCap(profession)
    if type(profession) == "number" then
        profession = professionOf(profession)
    end
    if type(profession) ~= "table" then
        return false
    end
    local rank = tonumber(profession.rank)
    local maximum = tonumber(profession.maximum)
    return rank ~= nil and maximum ~= nil and maximum > 0 and maximum < 300 and rank >= maximum
end
