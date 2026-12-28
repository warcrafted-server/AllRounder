local ADDON, AR = ...
local NS = AR.Learn

-- Los ajustes de este bloque son los de AllRounder con la clave cambiada: «general.trainAll» se guarda
-- como «learn.trainAll». Idioma, tamaño y registro son comunes.
local SHARED = { ["general.language"] = true, ["general.scale"] = true, ["general.debug"] = true, ["general.minimap"] = true }
local Settings = {}
NS.Settings = Settings

local function outer(key)
    if SHARED[key] then return key end
    return (tostring(key):gsub("^general%.", "learn."))
end

function Settings:Define(definition)
    if SHARED[definition.key] then return end
    local label = "LEARN_" .. definition.label
    AR.L._enUS[label], AR.L._esES[label] = NS.L._enUS[definition.label], NS.L._esES[definition.label]
    local tip = definition.label .. "_TIP"
    AR.L._enUS[label .. "_TIP"], AR.L._esES[label .. "_TIP"] = NS.L._enUS[tip], NS.L._esES[tip]
    local copy = {}
    for key, value in pairs(definition) do copy[key] = value end
    copy.key, copy.section, copy.label = outer(definition.key), "learn", label
    AR.Settings:Define(copy)
end

function Settings:Get(key) return AR.Settings:Get(outer(key)) end
function Settings:Set(key, value) return AR.Settings:Set(outer(key), value) end

Settings:Define({ key = "general.tooltip", type = "toggle", default = true, label = "TOOLTIP", order = 1 })
Settings:Define({ key = "general.eventNotice", type = "toggle", default = true, label = "EVENT_NOTICE", order = 6 })
Settings:Define({ key = "general.trainAll", type = "toggle", default = true, label = "TRAIN_ALL_SETTING", order = 7 })
Settings:Define({ key = "general.spellGroups", type = "toggle", default = true, label = "SPELL_GROUPS", order = 8 })
