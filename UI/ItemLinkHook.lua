local ADDON, AR = ...

-- Mayús+clic en un enlace de objeto lo consulta si la pestaña Dónde está abierta y no estás escribiendo en el chat.
local function itemIDFromLink(link)
    if type(link) ~= "string" then return nil end
    return tonumber(link:match("item:(%d+)"))
end

local function chatActive()
    if type(ChatEdit_GetActiveWindow) ~= "function" then return false end
    local ok, window = pcall(ChatEdit_GetActiveWindow)
    return ok and window ~= nil
end

local function onModifiedItemClick(link)
    local ok, handled = pcall(function()
        if type(IsShiftKeyDown) ~= "function" or not IsShiftKeyDown() then return false end
        if not (AR.UI.Main:IsShown() and AR.UI.Main.selected == "where") then return false end
        if chatActive() then return false end
        local itemID = itemIDFromLink(link)
        if not itemID then return false end
        AR.UI.Where:Show(itemID)
        return true
    end)
    return ok and handled == true
end

-- hooksecurefunc engancha sin reemplazar la función del cliente (no contamina).
if type(hooksecurefunc) == "function" then
    pcall(hooksecurefunc, "HandleModifiedItemClick", onModifiedItemClick)
end
