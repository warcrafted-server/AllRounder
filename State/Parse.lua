local ADDON, AR = ...

AR.Parse = {}

local COLOR = "|c%x%x%x%x%x%x%x%x"

function AR.Parse.ObjectiveItemName(text)
    if type(text) ~= "string" then
        return nil
    end
    text = string.gsub(text, COLOR, "")
    text = string.gsub(text, "|r", "")
    local name = string.match(text, "^(.-)%s*:%s*%d+%s*/%s*%d+%s*$")
    if not name then
        name = string.match(text, "^%s*%d+%s*/%s*%d+%s+(.+)$")
    end
    if not name then
        name = string.match(text, "^(.-)%s*:%s*%d+%s+de%s+%d+%s*$")
    end
    if not name then
        name = string.match(text, "^%s*%d+%s+de%s+%d+%s+(.+)$")
    end
    if type(name) ~= "string" then
        return nil
    end
    name = string.match(name, "^%s*(.-)%s*$")
    return name ~= "" and name or nil
end

function AR.Parse.NormalizeName(name)
    if type(name) ~= "string" then
        return ""
    end
    return (string.match(string.gsub(string.lower(name), "%s+", " "), "^%s*(.-)%s*$"))
end

