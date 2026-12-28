local ADDON, AR = ...
local NS = AR.Learn

-- Descripción emergente de los grimorios de brujo: dice si tu demonio ya sabe la habilidad.
local L = NS.L

local function isItemTooltip(tooltip)
    if tooltip == nil then return false end
    if tooltip == GameTooltip then return true end
    return ItemRefTooltip ~= nil and tooltip == ItemRefTooltip
end

local function idFromTooltip(tooltip)
    if type(tooltip) ~= "table" or type(tooltip.GetItem) ~= "function" then return nil end
    local ok, _, link = pcall(tooltip.GetItem, tooltip)
    if not ok or type(link) ~= "string" then return nil end
    return tonumber(link:match("item:(%d+)"))
end

local addLines = NS.Log:Wrap("UI:Tooltip", function(tooltip, itemID)
    if type(itemID) ~= "number" or itemID <= 0 then return end
    if type(tooltip) ~= "table" or type(tooltip.AddLine) ~= "function" then return end
    -- Al volver a pasar por el mismo objeto no se repiten las líneas.
    if tooltip.learnItem == itemID then return end
    if NS.Settings:Get("general.tooltip") == false then return end
    local marks = NS.UI.MerchantMarks
    if marks and marks:IsKnown(itemID) then
        tooltip.learnItem = itemID
        tooltip:AddLine(L.GRIMOIRE_KNOWN, 0.25, 0.9, 0.25)
    end
end)

local function hookCleared(tooltip)
    if type(tooltip) == "table" and type(tooltip.HookScript) == "function" then
        pcall(tooltip.HookScript, tooltip, "OnTooltipCleared", function(self)
            self.learnItem = nil
        end)
    end
end

local function install()
    -- Dentro de Uniframe se usa su repartidor común de tooltips: un solo gancho para todos.
    local central = rawget(_G, "Uniframe") and _G.Uniframe.Tooltip
    if type(central) == "table" and type(central.Register) == "function" then
        central:Register("allrounder:learn", { kind = "item", priority = 40, handler = function(tooltip, context)
            local data = context and context.data
            if isItemTooltip(tooltip) and type(data) == "table" then addLines(tooltip, data.id) end
        end })
        return
    end
    local processor = TooltipDataProcessor
    local dataType = type(Enum) == "table" and type(Enum.TooltipDataType) == "table" and Enum.TooltipDataType.Item
    if type(processor) == "table" and type(processor.AddTooltipPostCall) == "function" and dataType ~= nil then
        local ok = pcall(processor.AddTooltipPostCall, dataType, function(tooltip, data)
            if not isItemTooltip(tooltip) or type(data) ~= "table" then return end
            addLines(tooltip, data.id)
        end)
        if ok then return end
    end
    -- Sin TooltipDataProcessor, el enlace del objeto es la única fuente del id.
    for _, tooltip in ipairs({ GameTooltip, ItemRefTooltip }) do
        if type(tooltip) == "table" and type(tooltip.HookScript) == "function" then
            pcall(tooltip.HookScript, tooltip, "OnTooltipSetItem", function(self)
                addLines(self, idFromTooltip(self))
            end)
        end
    end
end

hookCleared(GameTooltip)
hookCleared(ItemRefTooltip)
install()
