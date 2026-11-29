local ADDON, AR = ...

AR.Data = AR.Data or {}
local Data = AR.Data

local TABLES = {
    "quests", "npcs", "objects", "classSpells", "classGuides", "professionSpells", "professionRecipes", "reagents",
    "professionZones", "fishingZones", "trainers", "vendors", "recipes", "dungeons", "bossLoot", "services",
    "objectives", "spots", "nodes", "books", "zones",
}

-- Nombre en el idioma activo; si falta, el otro. Los datos generados guardan { es = ..., en = ... }.
function Data:Name(entry)
    local name = type(entry) == "table" and entry.name or entry
    if type(name) ~= "table" then
        return type(name) == "string" and name or nil
    end
    local spanish = AR.L._active == AR.L._esES
    if spanish then
        return name.es or name.en
    end
    return name.en or name.es
end

-- Número de entradas de cada tabla generada; 0 si su archivo no se ha cargado.
function Data:Info()
    local result = {}
    for _, key in ipairs(TABLES) do
        local count = 0
        for _ in pairs(type(self[key]) == "table" and self[key] or {}) do
            count = count + 1
        end
        result[key] = count
    end
    return result
end
