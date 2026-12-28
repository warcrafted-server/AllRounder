local ADDON, AR = ...
local NS = AR.Learn
local L = NS.L

-- Órdenes propias de este bloque dentro de /ar. Devuelve true si la orden era suya.
function NS.Command(action, words)
    if action == "scan" then
        local spells = NS.Known:Scan()
        NS.UI.Main:Refresh()
        NS.Say(string.format(L.SCAN_DONE, spells))
    elseif action == "uidump" then
        local count, host = NS.Diag:UIDump(words[2])
        NS.Say(count .. " líneas guardadas, ventana: " .. host)
    elseif action == "eventos" or action == "events" then
        NS.UI.CollectTab:SetEvent()
        NS.UI.Main:SetTab("collect")
        if not NS.UI.Main:IsShown() then NS.UI.Main:Open() end
    else
        return false
    end
    return true
end

-- Resumen para el icono de la barra: hechizos de clase que se pueden entrenar ya y los de los próximos niveles.
function NS.TrainingSummary()
    local char = NS.Known:Current()
    if type(char) ~= "table" or type(char.class) ~= "number" then return {} end
    local now, soon, cost, skip = 0, 0, 0, 0
    for _, entry in ipairs(NS.DB.ClassSpells(char.class, { faltan = true, char = char })) do
        if not NS.Ignore:Is(entry.id) then
            local _, _, shown = NS.UI.Common.StateInfo(entry, char)
            if shown == "available" and AR.UI.TrainAdvice and AR.UI.TrainAdvice(entry.id) == "skip" then
                skip = skip + 1
            elseif shown == "available" then
                now = now + 1
                cost = cost + (tonumber(entry.coste) or 0)
            elseif shown == "soon" then
                soon = soon + 1
            end
        end
    end
    local lines = {}
    if now > 0 then
        lines[1] = string.format(L.SUMMARY_AVAILABLE, now, NS.UI.Common.Money(cost) or "0")
    else
        lines[1] = L.SUMMARY_NONE
    end
    if skip > 0 then lines[#lines + 1] = string.format(L.SUMMARY_SKIP, skip) end
    if soon > 0 then lines[#lines + 1] = string.format(L.SUMMARY_SOON, soon) end
    return lines
end

local function child(parent, key)
    parent[key] = type(parent[key]) == "table" and parent[key] or {}
    return parent[key]
end

NS.Events:On("ADDON_LOADED", function(_, loadedName)
    if loadedName ~= ADDON then return end
    NS.db, NS.charDB = child(AllRounderDB, "learn"), child(AllRounderCharDB, "learn")
    child(NS.db, "chars")
    NS.SetLocale()
    NS.UI.TrainAll:Init()
end)
