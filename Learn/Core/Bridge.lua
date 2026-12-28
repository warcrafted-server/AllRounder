local ADDON, AR = ...

-- «Aprender»: catálogo de recetas, hechizos, talentos, colección y bolsas (antes, el addon AllLearn).
-- Tiene su propio espacio de nombres y usa los servicios de AllRounder. Sus datos guardados viven en
-- AllRounderDB.learn y AllRounderCharDB.learn; NS.db y NS.charDB apuntan ahí desde ADDON_LOADED.
local NS = {}
AR.Learn = NS
NS.Compat, NS.Log, NS.Events, NS.Modules, NS.Say = AR.Compat, AR.Log, AR.Events, AR.Modules, AR.Say

-- Solo los idiomas que tiene AllRounder; el resto del cliente ve los textos en inglés.
NS.L = setmetatable({}, { __index = function(t, key)
    local active = rawget(t, "_active")
    local value = active and rawget(active, key)
    if value ~= nil then return value end
    local english = rawget(t, "_enUS")
    return (english and rawget(english, key)) or ("[" .. tostring(key) .. "]")
end })

function NS.SetLocale()
    local spanish = AR.L._active ~= nil and AR.L._active == AR.L._esES
    NS.L._active = spanish and NS.L._esES or NS.L._enUS
end
