local ADDON, AR = ...

-- Huecos libres sobre los botones de bolsa reales (estén donde estén) y el dinero en su tooltip.
-- Las bolsas especiales (munición, hierbas…) llevan su propio contador; la de componentes, el suyo.
local Bags = { labels = { special = {} } }
AR.Bags = Bags

local GENERAL = { { "Backpack", 0 }, { "Bag_1", 1 }, { "Bag_2", 2 }, { "Bag_3", 3 }, { "Bag_4", 4 } }
local SLOTS = { { "Bag_1", 1, "CharacterBag0Slot" }, { "Bag_2", 2, "CharacterBag1Slot" },
    { "Bag_3", 3, "CharacterBag2Slot" }, { "Bag_4", 4, "CharacterBag3Slot" } }
local BUTTONS = { "MainMenuBarBackpackButton", "CharacterBag0Slot", "CharacterBag1Slot", "CharacterBag2Slot",
    "CharacterBag3Slot", "CharacterReagentBag0Slot" }

local function secret(value)
    local fn = rawget(_G, "issecretvalue")
    if type(fn) ~= "function" then return false end
    local ok, result = pcall(fn, value)
    return ok and result == true
end

local function number(value)
    if type(value) ~= "number" or secret(value) then return nil end
    return value
end

local function bagIndex(name, fallback)
    local enum = rawget(_G, "Enum")
    local value = type(enum) == "table" and type(enum.BagIndex) == "table" and enum.BagIndex[name]
    if type(value) == "number" and not secret(value) then return value end
    return fallback
end

local function api(name)
    local container = rawget(_G, "C_Container")
    return type(container) == "table" and container[name] or nil
end

local function free(bag)
    local fn = api("GetContainerNumFreeSlots")
    if type(fn) ~= "function" then return nil, nil end
    local ok, slots, family = pcall(fn, bag)
    if not ok then return nil, nil end
    return number(slots), number(family)
end

-- Devuelve huecos libres generales, de la bolsa de componentes (nil si no hay) y por bolsa especial.
function Bags.Count()
    local general, special = 0, {}
    for index, entry in ipairs(GENERAL) do
        local bag = bagIndex(entry[1], entry[2])
        local slots, family = free(bag)
        if index > 1 and family and family ~= 0 then
            special[bag] = math.max(0, slots or 0)
        elseif slots and slots > 0 then
            general = general + slots
        end
    end
    local reagentBag = bagIndex("ReagentBag", 5)
    local numSlots = api("GetContainerNumSlots")
    local ok, size = false, nil
    if type(numSlots) == "function" then ok, size = pcall(numSlots, reagentBag) end
    if not ok or not number(size) or size <= 0 then return general, nil, special end
    return general, free(reagentBag) or 0, special
end

local function label(button)
    if not button or type(button.CreateFontString) ~= "function" then return nil end
    local ok, text = pcall(button.CreateFontString, button, nil, "OVERLAY", "NumberFontNormal")
    if not ok or not text then return nil end
    text:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -2, 2)
    text:SetJustifyH("RIGHT")
    return text
end

local function set(text, value, show)
    if not text then return end
    if show then
        text:SetText(tostring(value))
        if value == 0 then text:SetTextColor(1, 0.2, 0.2) else text:SetTextColor(1, 1, 1) end
        text:Show()
    else
        text:Hide()
    end
end

function Bags:Refresh()
    local enabled = AR.Settings:Get("screen.bags") ~= false
    local general, reagent, special = Bags.Count()
    local labels = self.labels
    labels.general = labels.general or label(rawget(_G, "MainMenuBarBackpackButton"))
    labels.reagent = labels.reagent or label(rawget(_G, "CharacterReagentBag0Slot"))
    set(labels.general, general, enabled)
    set(labels.reagent, reagent or 0, enabled and reagent ~= nil)
    for _, entry in ipairs(SLOTS) do
        local bag = bagIndex(entry[1], entry[2])
        labels.special[bag] = labels.special[bag] or label(rawget(_G, entry[3]))
        set(labels.special[bag], special[bag] or 0, enabled and special[bag] ~= nil)
    end
end

local function money()
    local amount
    local fn = rawget(_G, "GetMoney")
    if type(fn) == "function" then
        local ok, value = pcall(fn)
        if ok then amount = number(value) end
    end
    if not amount then return nil end
    for _, name in ipairs({ "GetMoneyString", "GetCoinTextureString" }) do
        local format = rawget(_G, name)
        if type(format) == "function" then
            local ok, text = pcall(format, amount, true)
            if ok and type(text) == "string" and text ~= "" then return text end
        end
    end
    return nil
end

-- El tooltip del juego ya describe la bolsa: se le añade una línea con el dinero.
local hooked = {}
local function hook(button)
    if type(button) ~= "table" or hooked[button] or type(button.HookScript) ~= "function" then return end
    hooked[button] = true
    button:HookScript("OnEnter", function(self)
        if AR.Settings:Get("screen.bags") == false then return end
        local tooltip = rawget(_G, "GameTooltip")
        if type(tooltip) ~= "table" or type(tooltip.GetOwner) ~= "function" or tooltip:GetOwner() ~= self then return end
        local text = money()
        if text then
            tooltip:AddLine(string.format(AR.L.BAGS_MONEY, text))
            tooltip:Show()
        end
    end)
end

AR.Settings:Define({ key = "screen.bags", type = "toggle", default = true, section = "screen", label = "SCREEN_BAGS", order = 2 })

AR.Modules:Register("bags", {
    setting = "screen.bags",
    OnEnable = function()
        for _, name in ipairs(BUTTONS) do hook(rawget(_G, name)) end
        Bags:Refresh()
    end,
    OnDisable = function() Bags:Refresh() end,
})

for _, event in ipairs({ "BAG_UPDATE_DELAYED", "PLAYER_ENTERING_WORLD" }) do
    AR.Events:On(event, function() Bags:Refresh() end)
end
