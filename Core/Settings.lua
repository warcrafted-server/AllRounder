local ADDON, AR = ...
AR.Settings = { definitions = {}, listeners = {} }
local function parts(key)
    local result = {}
    for part in tostring(key):gmatch("[^%.]+") do
        result[#result + 1] = part
    end
    return result
end
local function stored(key, create)
    local node = AllRounderDB and AllRounderDB.settings
    if not node and create then
        AllRounderDB = AllRounderDB or {}
        AllRounderDB.settings = {}
        node = AllRounderDB.settings
    end
    local path = parts(key)
    for index = 1, #path - 1 do
        if type(node) ~= "table" then
            return nil
        end
        if not node[path[index]] and create then
            node[path[index]] = {}
        end
        node = node and node[path[index]]
    end
    return node, path[#path]
end
function AR.Settings:Define(definition)
    self.definitions[definition.key] = definition
end
function AR.Settings:Get(key)
    local node, last = stored(key, false)
    local value
    if type(node) == "table" then
        value = node[last]
    end
    if value == nil and self.definitions[key] then
        return self.definitions[key].default
    end
    return value
end
local function valid(definition, value)
    if definition.type == "toggle" then
        return type(value) == "boolean"
    end
    if definition.type == "choice" then
        if type(definition.values) ~= "table" then
            return false
        end
        for _, option in ipairs(definition.values) do
            if option == value then
                return true
            end
        end
        return false
    end
    if definition.type == "number" then
        return type(value) == "number" and value == value
            and (not definition.min or value >= definition.min)
            and (not definition.max or value <= definition.max)
    end
    return false
end
function AR.Settings:Set(key, value)
    local definition = self.definitions[key]
    if not definition or not valid(definition, value) then
        return false
    end
    local node, last = stored(key, true)
    node[last] = value
    if definition.apply then
        pcall(definition.apply, value)
    end
    for _, listener in ipairs(self.listeners) do
        pcall(listener, key, value)
    end
    AR.Modules:Refresh()
    return true
end
function AR.Settings:OnChange(fn)
    self.listeners[#self.listeners + 1] = fn
end
function AR.Settings:List()
    local result = {}
    for _, definition in pairs(self.definitions) do
        result[#result + 1] = definition
    end
    table.sort(result, function(a, b)
        if a.section ~= b.section then
            return tostring(a.section) < tostring(b.section)
        end
        return (a.order or 0) < (b.order or 0)
    end)
    return result
end
AR.Settings:Define({ key = "general.debug", type = "toggle", default = false, section = "general", label = "DEBUG", order = 1, hidden = true })
AR.Settings:Define({ key = "general.language", type = "choice", default = "auto", values = { "auto", "enUS", "esES" }, valueLabels = { auto = "LANGUAGE_AUTO", enUS = "LANGUAGE_ENUS", esES = "LANGUAGE_ESES" }, section = "general", label = "LANGUAGE", order = 4,
    apply = function() AR.SetLocale(); AR.UI.Main:RefreshLanguage() end })
