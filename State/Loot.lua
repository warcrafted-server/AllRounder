local ADDON, AR = ...

-- Botín propio por cuenta: muertes de cada PNJ y en cuántas de ellas cayó cada objeto.
local Loot = {}
AR.Loot = Loot

local MAX_GUIDS = 200

-- GUID recientes (últimos 200): qué cadáveres ya se contaron y cuáles llegaron por PARTY_KILL.
local recent, order = {}, {}

local function secret(value)
    local fn = rawget(_G, "issecretvalue")
    if type(fn) ~= "function" then return false end
    local ok, result = pcall(fn, value)
    return ok and result == true
end

-- Igual que el tooltip: Creature-0-servidor-instancia-zona-vehículo-npcID-guid.
local function npcID(guid)
    if secret(guid) or type(guid) ~= "string" then return nil end
    local kind, id = guid:match("^([^-]+)%-[^-]+%-[^-]+%-[^-]+%-[^-]+%-(%d+)%-")
    if kind ~= "Creature" and kind ~= "Vehicle" then return nil end
    return tonumber(id)
end

local function track(guid)
    local record = recent[guid]
    if record then return record end
    record = {}
    recent[guid] = record
    order[#order + 1] = guid
    if #order > MAX_GUIDS then
        recent[table.remove(order, 1)] = nil
    end
    return record
end

local function database()
    if type(AllRounderDB) ~= "table" then AllRounderDB = {} end
    if type(AllRounderDB.obs) ~= "table" then AllRounderDB.obs = {} end
    return AllRounderDB.obs
end

local function entryFor(npc)
    local db = database()
    local entry = db[npc]
    if type(entry) ~= "table" then
        entry = { k = 0, i = {} }
        db[npc] = entry
    end
    entry.k = tonumber(entry.k) or 0
    if type(entry.i) ~= "table" then entry.i = {} end
    return entry
end

function Loot:RecordKill(npc)
    if AR.Settings:Get("loot.record") == false then return end
    npc = tonumber(npc)
    if not npc then return end
    local entry = entryFor(npc)
    entry.k = entry.k + 1
end

-- Cada cadáver cuenta una vez, aunque se reabra; si la muerte ya llegó por PARTY_KILL, no se suma otra vez.
function Loot:RecordCorpses(corpses)
    if AR.Settings:Get("loot.record") == false then return end
    if type(corpses) ~= "table" then return end
    for guid, corpse in pairs(corpses) do
        local npc = type(corpse) == "table" and tonumber(corpse.npcID) or nil
        if type(guid) == "string" and npc then
            local record = track(guid)
            if not record.seen then
                record.seen = true
                local entry = entryFor(npc)
                if not record.killed then entry.k = entry.k + 1 end
                local counted = {}
                local list = type(corpse.items) == "table" and corpse.items or {}
                for _, item in ipairs(list) do
                    item = tonumber(item)
                    if item and not counted[item] then
                        counted[item] = true
                        entry.i[item] = (entry.i[item] or 0) + 1
                    end
                end
            end
        end
    end
end

local function lootSources(slot)
    local fn = rawget(_G, "GetLootSourceInfo")
    if type(fn) ~= "function" then return nil end
    local ok, info = pcall(function() return { fn(slot) } end)
    if ok then return info end
    return nil
end

-- Lee la ventana de botín: agrupa cada ranura por el GUID del cadáver del que sale.
function Loot:ProcessLoot()
    if AR.Settings:Get("loot.record") == false then return end
    local countFn = rawget(_G, "GetNumLootItems")
    if type(countFn) ~= "function" then return end
    local okCount, total = pcall(countFn)
    if not okCount or type(total) ~= "number" then return end
    local linkFn = rawget(_G, "GetLootSlotLink")
    local corpses = {}
    for slot = 1, total do
        local item
        if type(linkFn) == "function" then
            local okLink, link = pcall(linkFn, slot)
            if okLink and type(link) == "string" then item = tonumber(link:match("item:(%d+)")) end
        end
        -- Las ranuras de monedas no traen objeto, pero su cadáver cuenta como muerte.
        local info = lootSources(slot)
        for index = 1, (info and #info or 0) - 1, 2 do
            local guid, quantity = info[index], tonumber(info[index + 1])
            local npc = type(guid) == "string" and npcID(guid) or nil
            if npc and quantity and quantity > 0 then
                local corpse = corpses[guid]
                if not corpse then
                    corpse = { npcID = npc, items = {} }
                    corpses[guid] = corpse
                end
                if item then corpse.items[#corpse.items + 1] = item end
            end
        end
    end
    if next(corpses) then self:RecordCorpses(corpses) end
end

function Loot:OnPartyKill(killerGUID, victimGUID)
    if AR.Settings:Get("loot.record") == false then return end
    if secret(killerGUID) or secret(victimGUID) then return end
    if type(killerGUID) ~= "string" then return end
    local get = rawget(_G, "UnitGUID")
    if type(get) ~= "function" then return end
    local ok, player = pcall(get, "player")
    if not ok or secret(player) or player ~= killerGUID then return end
    local npc = npcID(victimGUID)
    if not npc then return end
    local record = track(victimGUID)
    if record.killed then return end
    record.killed = true
    self:RecordKill(npc)
end

function Loot:Totals(npc, item)
    npc = tonumber(npc)
    local db = database()
    local entry = npc and db[npc] or nil
    if type(entry) ~= "table" then return 0, 0 end
    local k = tonumber(entry.k) or 0
    item = tonumber(item)
    local n = 0
    if item and type(entry.i) == "table" then n = tonumber(entry.i[item]) or 0 end
    return k, n
end

function Loot:Items(npc)
    local result = {}
    npc = tonumber(npc)
    local db = database()
    local entry = npc and db[npc] or nil
    if type(entry) == "table" and type(entry.i) == "table" then
        for item, n in pairs(entry.i) do
            item, n = tonumber(item), tonumber(n)
            if item and n then result[item] = n end
        end
    end
    return result
end

-- FarmAdvisor guarda lo mismo en FarmAdvisorDB.obs: se importa una sola vez y solo si aún no hay datos.
local function importFarmAdvisor()
    local db = AllRounderDB
    if type(db) ~= "table" or db.obsImported == true then return end
    local source = rawget(_G, "FarmAdvisorDB")
    if type(source) ~= "table" or type(source.obs) ~= "table" then return end
    local target = database()
    if next(target) == nil then
        for npc, entry in pairs(source.obs) do
            npc = tonumber(npc)
            if npc and type(entry) == "table" then
                local k = tonumber(entry.k)
                if k and k >= 0 then
                    local copy = { k = math.floor(k), i = {} }
                    if type(entry.i) == "table" then
                        for item, n in pairs(entry.i) do
                            item, n = tonumber(item), tonumber(n)
                            if item and n and n > 0 then copy.i[item] = math.floor(n) end
                        end
                    end
                    target[npc] = copy
                end
            end
        end
    end
    db.obsImported = true
end

AR.Events:On("LOOT_OPENED", function() Loot:ProcessLoot() end)
AR.Events:On("LOOT_READY", function() Loot:ProcessLoot() end)
AR.Events:On("PARTY_KILL", function(_, killerGUID, victimGUID) Loot:OnPartyKill(killerGUID, victimGUID) end)
AR.Events:On("PLAYER_LOGIN", importFarmAdvisor)

AR.Settings:Define({ key = "loot.record", type = "toggle", default = true, section = "tooltip", label = "LOOT_RECORD", order = 10 })
