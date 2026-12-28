local ADDON, AR = ...
local NS = AR.Learn

-- Grimorios de brujo en el mercader: los que el demonio ya sabe llevan una marca verde (y su
-- tooltip lo dice, desde UI/Tooltip.lua), para no comprarlos dos veces. Se dibuja encima de los botones del mercader
-- sin tocar su lógica (no son marcos protegidos).
local Marks = {}
NS.UI = NS.UI or {}
NS.UI.MerchantMarks = Marks

local WARLOCK = 9
local byItem

local function grimoires()
    if byItem then return byItem end
    byItem = {}
    local rows = type(NS.Data) == "table" and type(NS.Data.otherSpells) == "table" and NS.Data.otherSpells.warlockPet
    for spellID, row in pairs(type(rows) == "table" and rows or {}) do
        if type(row) == "table" and type(row.item) == "number" then byItem[row.item] = spellID end
    end
    return byItem
end

local function knownGrimoire(itemID)
    local char = NS.Known and NS.Known:Current()
    if type(char) ~= "table" or char.class ~= WARLOCK or type(char.petSpells) ~= "table" then return false end
    local spellID = grimoires()[itemID]
    return spellID ~= nil and char.petSpells[spellID] == true
end

local function markFor(button)
    if button.learnMark then return button.learnMark end
    local mark = button:CreateTexture(nil, "OVERLAY")
    mark:SetSize(16, 16)
    mark:SetPoint("TOPRIGHT", button, "TOPRIGHT", 2, 2)
    mark:SetTexture(NS.UI.Theme.textures.knownMark)
    button.learnMark = mark
    return mark
end

function Marks:Update()
    local perPage = tonumber(rawget(_G, "MERCHANT_ITEMS_PER_PAGE")) or 10
    local merchant = rawget(_G, "MerchantFrame")
    local page = merchant and tonumber(merchant.page) or 1
    local getID = rawget(_G, "GetMerchantItemID")
    local buyback = merchant and merchant.selectedTab == 2
    for i = 1, perPage do
        local button = rawget(_G, "MerchantItem" .. i .. "ItemButton")
        if button then
            local itemID
            if not buyback and type(getID) == "function" then
                local ok, value = pcall(getID, (page - 1) * perPage + i)
                if ok then itemID = value end
            end
            local known = type(itemID) == "number" and knownGrimoire(itemID)
            if known then markFor(button):Show()
            elseif button.learnMark then button.learnMark:Hide() end
        end
    end
end

local hooked = false
local function hook()
    if hooked or type(hooksecurefunc) ~= "function" then return end
    if type(rawget(_G, "MerchantFrame_UpdateMerchantInfo")) ~= "function" then return end
    hooked = true
    hooksecurefunc("MerchantFrame_UpdateMerchantInfo", function()
        local ok, err = pcall(Marks.Update, Marks)
        if not ok and NS.Log then NS.Log:Error("MerchantMarks", err) end
    end)
end

-- UI/Tooltip.lua lo usa para avisar también en las bolsas y los enlaces.
function Marks:IsKnown(itemID)
    return knownGrimoire(itemID)
end

NS.Events:On("MERCHANT_SHOW", function()
    local char = NS.Known and NS.Known:Current()
    if type(char) ~= "table" or char.class ~= WARLOCK then return end
    hook()
    pcall(Marks.Update, Marks)
end)
