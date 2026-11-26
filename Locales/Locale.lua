local ADDON, AR = ...
AR.L = setmetatable({}, { __index = function(t, key)
    local active = rawget(t, "_active")
    local value = active and rawget(active, key)
    if value ~= nil then return value end
    local english = rawget(t, "_enUS")
    return (english and rawget(english, key)) or ("[" .. tostring(key) .. "]")
end })
