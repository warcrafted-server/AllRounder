local ADDON, AR = ...

AR.State.professions = {}
AR.Professions = {}

local MAX_RECIPES = 600
local lastScan

local function pack(...)
    return { n = select("#", ...), ... }
end

local function safe(value)
    if value == nil then
        return true
    end
    if AR.Compat:has("issecretvalue") then
        local ok, secret = AR.Compat:call(issecretvalue, value)
        if ok and secret == true then
            return false
        end
    end
    return true
end

local function collect(state)
    local professions = {}
    if AR.Compat:has("GetProfessions") and AR.Compat:has("GetProfessionInfo") then
        local packed = { n = 0 }
        local results = pack(AR.Compat:call(GetProfessions))
        if results[1] then
            for index = 2, results.n do
                packed.n = packed.n + 1
                packed[packed.n] = results[index]
            end
        end
        for index = 1, packed.n do
            local professionIndex = packed[index]
            if type(professionIndex) == "number" and safe(professionIndex) then
                local ok, name, _, rank, maximum, _, _, skillLine = AR.Compat:call(GetProfessionInfo, professionIndex)
                if ok and type(name) == "string" and safe(name) and type(skillLine) == "number" and safe(skillLine) then
                    professions[#professions + 1] = {
                        name = name,
                        skillLine = skillLine,
                        rank = type(rank) == "number" and safe(rank) and rank or nil,
                        maximum = type(maximum) == "number" and safe(maximum) and maximum or nil,
                    }
                end
            end
        end
    end
    state.professions = professions
end

local function addRecipes(counts, ids)
    for _, itemID in ipairs(ids) do
        counts[itemID] = (counts[itemID] or 0) + 1
    end
end

local function rebuildCounts()
    local reagents, future = {}, {}
    local database = AllRounderCharDB
    local professions = type(database) == "table" and database.recipes or nil
    for _, entry in pairs(type(professions) == "table" and professions or {}) do
        for itemID, count in pairs(type(entry) == "table" and entry.reagents or {}) do
            if type(itemID) == "number" and type(count) == "number" then
                reagents[itemID] = (reagents[itemID] or 0) + count
            end
        end
        for itemID, count in pairs(type(entry) == "table" and entry.futureReagents or {}) do
            if type(itemID) == "number" and type(count) == "number" then
                future[itemID] = (future[itemID] or 0) + count
            end
        end
    end
    return reagents, future
end

local function scanRecipes()
    if AR.Compat:has("InCombatLockdown") then
        local ok, combat = AR.Compat:call(InCombatLockdown)
        if ok and combat == true then
            return
        end
    end
    local okTime, now = AR.Compat:call(GetTime)
    if not okTime or type(now) ~= "number" or not safe(now) then
        return
    end
    if lastScan and now - lastScan < 2 then
        return
    end
    if not AR.Compat:has("C_TradeSkillUI.GetBaseProfessionInfo") or not AR.Compat:has("C_TradeSkillUI.GetAllRecipeIDs") then
        return
    end
    local okBase, base = AR.Compat:call(C_TradeSkillUI.GetBaseProfessionInfo)
    if not okBase or not safe(base) then
        return
    end
    local skillLine = type(base) == "table" and base.professionID or nil
    if type(skillLine) ~= "number" and type(base) == "table" then
        skillLine = base.skillLine
    end
    if not okBase or type(skillLine) ~= "number" or not safe(skillLine) then
        return
    end
    if AR.Compat:has("C_TradeSkillUI.IsTradeSkillReady") then
        local okReady, ready = AR.Compat:call(C_TradeSkillUI.IsTradeSkillReady)
        if not okReady or not safe(ready) or ready ~= true then
            return
        end
    end
    local okRecipes, recipeIDs = AR.Compat:call(C_TradeSkillUI.GetAllRecipeIDs)
    -- Una lista vacía significa que el cliente aún no la ha cargado: no debe pisar un escaneo anterior.
    if not okRecipes or not safe(recipeIDs) or type(recipeIDs) ~= "table" or #recipeIDs == 0 then
        return
    end
    local known, unknown, reagents, future = {}, {}, {}, {}
    local scanned = 0
    local limit = math.min(#recipeIDs, MAX_RECIPES)
    for index = 1, limit do
        local recipeID = recipeIDs[index]
        if type(recipeID) == "number" and safe(recipeID) then
            scanned = scanned + 1
            if AR.Compat:has("C_TradeSkillUI.GetRecipeInfo") then
                local okInfo, info = AR.Compat:call(C_TradeSkillUI.GetRecipeInfo, recipeID)
                if okInfo and type(info) == "table" and type(info.learned) == "boolean" and safe(info.learned) then
                    if info.learned then
                        known[recipeID] = true
                    else
                        unknown[recipeID] = true
                    end
                    if AR.Compat:has("C_TradeSkillUI.GetRecipeSchematic") then
                        local okSchematic, schematic = AR.Compat:call(C_TradeSkillUI.GetRecipeSchematic, recipeID, false)
                        if okSchematic then
                            local ids = AR.Parse.ReagentItemIDs(schematic)
                            addRecipes(info.learned and reagents or future, ids)
                        end
                    end
                end
            end
        end
    end
    AllRounderCharDB = type(AllRounderCharDB) == "table" and AllRounderCharDB or {}
    AllRounderCharDB.recipes = type(AllRounderCharDB.recipes) == "table" and AllRounderCharDB.recipes or {}
    AllRounderCharDB.recipes[skillLine] = {
        scanned = scanned,
        known = known,
        unknown = unknown,
        reagents = reagents,
        futureReagents = future,
    }
    lastScan = now
end

function AR.Professions:IsReagent(itemID)
    local reagents = rebuildCounts()
    return type(itemID) == "number" and (reagents[itemID] or 0) > 0
end

function AR.Professions:IsFutureReagent(itemID)
    local _, future = rebuildCounts()
    return type(itemID) == "number" and (future[itemID] or 0) > 0
end

function AR.Professions:KnownRecipes(skillLine)
    local entry = AllRounderCharDB and AllRounderCharDB.recipes and AllRounderCharDB.recipes[skillLine]
    return type(entry) == "table" and entry.known or {}
end

function AR.Professions:Get(skillLine)
    for _, profession in ipairs(AR.State.professions) do
        if profession.skillLine == skillLine then
            return profession
        end
    end
    return nil
end

AR.StateManager:Register("professions", collect, { "SKILL_LINES_CHANGED" })
AR.Events:On("TRADE_SKILL_SHOW", scanRecipes)
AR.Events:On("TRADE_SKILL_LIST_UPDATE", scanRecipes)
