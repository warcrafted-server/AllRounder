local ADDON, AR = ...
local NS = AR.Learn

-- Botón «Entrenar todo» en el instructor de clase: compra de una vez todo lo disponible
-- menos lo que la guía de la rama elegida dice que se puede saltar.
-- No se ancla ni se emparenta a los marcos de Blizzard (taint): sigue al botón nativo desde UIParent.
local L = NS.L
local TrainAll = {}
NS.UI = NS.UI or {}
NS.UI.TrainAll = TrainAll

local button, dialog, observer, pending, timer

local function trainerFrame()
    return _G.ClassTrainerFrame
end

local function active()
    local frame = trainerFrame()
    if NS.Settings:Get("general.trainAll") == false then return false end
    if not frame or not frame:IsVisible() then return false end
    if type(InCombatLockdown) == "function" and InCombatLockdown() then return false end
    if type(IsTradeskillTrainer) == "function" and IsTradeskillTrainer() then return false end
    if type(C_Trainer) == "table" and type(C_Trainer.GetTrainerType) == "function"
        and type(Enum) == "table" and Enum.TrainerType and Enum.TrainerType.General ~= nil then
        return C_Trainer.GetTrainerType() == Enum.TrainerType.General
    end
    return true
end

-- Identidad estable de un servicio: los índices se desplazan al aprender.
local function serviceKey(index, name, rank)
    if type(C_TooltipInfo) == "table" and type(C_TooltipInfo.GetTrainerService) == "function" then
        local ok, data = pcall(C_TooltipInfo.GetTrainerService, index)
        if ok and type(data) == "table" and data.id then return data.id end
    end
    return tostring(name) .. "|" .. tostring(rank or "")
end

local function skippable(key, name)
    local advice = AR.UI and AR.UI.TrainAdvice
    return advice ~= nil and advice(type(key) == "number" and key or 0, name) == "skip"
end

-- Lista de lo que se puede comprar ahora, sin profesiones (necesitan el aviso de hueco de Blizzard). El tercer valor
-- son los nombres de lo que se deja fuera por la guía.
function TrainAll:Services()
    local list, cost, skipped = {}, 0, {}
    if type(GetNumTrainerServices) ~= "function" then return list, cost, skipped end
    local step = type(GetTrainerServiceStepIndex) == "function" and GetTrainerServiceStepIndex() or nil
    for index = 1, GetNumTrainerServices() do
        local name, serviceType, _, _, rank = GetTrainerServiceInfo(index)
        if name and serviceType == "available" and index ~= step then
            local price, isProfession = GetTrainerServiceCost(index)
            local key = serviceKey(index, name, rank)
            local ignored = NS.Ignore and NS.Ignore:Is(key)
            if not isProfession and not ignored and skippable(key, name) then
                skipped[#skipped + 1] = rank and rank ~= "" and name .. " (" .. rank .. ")" or name
            elseif not isProfession and not ignored then
                list[#list + 1] = { index = index, key = key, cost = price or 0 }
                cost = cost + (price or 0)
            end
        end
    end
    return list, cost, skipped
end

local function money(value)
    if type(GetMoneyString) == "function" then return GetMoneyString(value) end
    return tostring(value)
end

local function refresh()
    if not button then return end
    if not active() then
        button:Hide()
        if dialog then dialog:Hide() end
        return
    end
    if pending then
        button:SetEnabled(false)
    else
        local list, cost = TrainAll:Services()
        button:SetEnabled(#list > 0 and GetMoney() >= cost)
    end
end

local function finish()
    if not pending then return end
    local done = pending
    pending = nil
    if timer then timer:Cancel(); timer = nil end
    local still = {}
    for _, service in ipairs((TrainAll:Services())) do still[service.key] = true end
    local learned, spent = 0, 0
    for _, service in ipairs(done) do
        if not still[service.key] then
            learned = learned + 1
            spent = spent + service.cost
        end
    end
    if learned > 0 then
        print(string.format(L.TRAIN_ALL_DONE, learned, money(spent)))
    end
    refresh()
end

local function restartTimer()
    if timer then timer:Cancel() end
    -- Si el servidor rechaza alguna compra no llega más TRAINER_UPDATE: se cierra igualmente.
    timer = C_Timer.NewTimer(5, finish)
end

-- Solo compra exactamente el lote que el jugador confirmó.
local function purchase(confirmed)
    if pending or not active() or type(confirmed) ~= "table" then return end
    local list, cost = TrainAll:Services()
    if #list == 0 or #list ~= #confirmed or GetMoney() < cost then return end
    for index, service in ipairs(list) do
        local quoted = confirmed[index]
        if service.key ~= quoted.key or service.index ~= quoted.index or service.cost ~= quoted.cost then return end
    end
    pending = list
    restartTimer()
    refresh()
    -- Al revés: al aprender, las filas de abajo no cambian de índice.
    for index = #list, 1, -1 do BuyTrainerService(list[index].index) end
end

local function createDialog()
    local frame = CreateFrame("Frame", "AllRounderTrainAllDialog", UIParent, "BackdropTemplate")
    frame:Hide()
    frame:SetFrameStrata("DIALOG")
    frame:SetToplevel(true)
    frame:SetClampedToScreen(true)
    frame:SetPoint("TOP", UIParent, "TOP", 0, -135)
    frame:SetWidth(320)
    frame:EnableMouse(true)
    frame:SetBackdrop({
        bgFile = NS.UI.Theme.textures.dialogBackground,
        edgeFile = NS.UI.Theme.textures.dialogBorder,
        tile = true, tileSize = 32, edgeSize = 32,
        insets = { left = 11, right = 12, top = 12, bottom = 11 },
    })
    frame.text = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    frame.text:SetPoint("TOP", 0, -20)
    frame.text:SetWidth(280)
    local accept = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
    accept:SetSize(120, 22)
    accept:SetPoint("BOTTOMRIGHT", frame, "BOTTOM", -5, 16)
    accept:SetText(L.TRAIN_ALL)
    accept:SetScript("OnClick", function()
        local confirmed = frame.confirmed
        frame:Hide()
        purchase(confirmed)
    end)
    local cancel = CreateFrame("Button", nil, frame, "UIPanelButtonTemplate")
    cancel:SetSize(120, 22)
    cancel:SetPoint("BOTTOMLEFT", frame, "BOTTOM", 5, 16)
    cancel:SetText(CANCEL or "Cancel")
    cancel:SetScript("OnClick", function() frame:Hide() end)
    frame:SetScript("OnHide", function(self) self.confirmed = nil end)
    -- Escape cierra el diálogo.
    tinsert(UISpecialFrames, "AllRounderTrainAllDialog")
    return frame
end

local function showTooltip()
    if dialog:IsShown() then return end
    local list, cost, skipped = TrainAll:Services()
    local text = money(cost)
    local red = rawget(_G, "RED_FONT_COLOR")
    if GetMoney() < cost and red and red.WrapTextInColorCode then text = red:WrapTextInColorCode(text) end
    GameTooltip:SetOwner(button, "ANCHOR_RIGHT")
    if #list == 0 then
        GameTooltip:SetText(L.TRAIN_ALL_NONE)
    else
        GameTooltip:SetText(string.format(L.TRAIN_ALL_FORMAT, #list, text))
    end
    if #skipped > 0 then
        GameTooltip:AddLine(string.format(L.TRAIN_ALL_SKIPPED, #skipped), 0.6, 0.6, 0.6, true)
        for _, name in ipairs(skipped) do GameTooltip:AddLine(name, 1, 1, 1) end
    end
    GameTooltip:Show()
end

local function onClick()
    if pending or dialog:IsShown() or not active() then return end
    local list, cost, skipped = TrainAll:Services()
    if #list == 0 or GetMoney() < cost then return end
    GameTooltip:Hide()
    dialog.confirmed = list
    dialog.text:SetText(string.format(L.TRAIN_ALL_CONFIRM, #list, money(cost))
        .. (#skipped > 0 and "\n\n" .. string.format(L.TRAIN_ALL_SKIPPED, #skipped) or ""))
    dialog:SetHeight(dialog.text:GetStringHeight() + 70)
    dialog:Show()
end

-- Sigue al botón «Entrenar» nativo a su izquierda, con su escala, sin tocarlo.
local function follow()
    local frame = trainerFrame()
    local native = frame and frame.TrainButton
    if not native or not active() then button:Hide(); return end
    local left, bottom, _, height = native:GetRect()
    if not left or not bottom then button:Hide(); return end
    local scale = native:GetEffectiveScale() / UIParent:GetEffectiveScale()
    if button.x ~= left or button.y ~= bottom or button.scale ~= scale then
        button.x, button.y, button.scale = left, bottom, scale
        button:SetScale(scale)
        button:ClearAllPoints()
        button:SetPoint("RIGHT", UIParent, "BOTTOMLEFT", left - 6, bottom + height / 2)
    end
    local level = native:GetFrameLevel() + 1
    if button:GetFrameLevel() ~= level then button:SetFrameLevel(level) end
    if not button:IsShown() then refresh(); button:Show() end
end

local function onEvent(_, event)
    if event == "TRAINER_CLOSED" or event == "PLAYER_LEAVING_WORLD" then
        finish()
        button:Hide()
        dialog:Hide()
        observer:Hide()
        return
    end
    if event == "TRAINER_SHOW" then observer:Show() end
    if pending and (event == "TRAINER_UPDATE" or event == "SPELLS_CHANGED") then
        local still = {}
        for _, service in ipairs((TrainAll:Services())) do still[service.key] = true end
        local left = false
        for _, service in ipairs(pending) do
            if still[service.key] then left = true; break end
        end
        if left then restartTimer() else finish() end
    end
    refresh()
end

local function build()
    if button then return end
    dialog = createDialog()
    button = CreateFrame("Button", "AllRounderTrainAllButton", UIParent, "UIPanelButtonTemplate")
    -- La lista del instructor está en HIGH.
    button:SetFrameStrata("DIALOG")
    button:SetSize(100, 22)
    button:SetText(L.TRAIN_ALL)
    button:SetMotionScriptsWhileDisabled(true)
    button:SetScript("OnClick", NS.Log:Wrap("UI:TrainAll", onClick))
    button:SetScript("OnEnter", showTooltip)
    button:SetScript("OnLeave", function() if GameTooltip:IsOwned(button) then GameTooltip:Hide() end end)
    button:SetScript("OnHide", function()
        if GameTooltip:IsOwned(button) then GameTooltip:Hide() end
        dialog:Hide()
    end)
    button:Hide()
    observer = CreateFrame("Frame")
    observer:SetScript("OnUpdate", follow)
    observer:SetScript("OnEvent", NS.Log:Wrap("UI:TrainAll", onEvent))
    for _, event in ipairs({ "TRAINER_SHOW", "TRAINER_UPDATE", "TRAINER_CLOSED", "PLAYER_MONEY",
        "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED", "PLAYER_LEAVING_WORLD", "SPELLS_CHANGED" }) do
        observer:RegisterEvent(event)
    end
    -- El TRAINER_SHOW que cargó Blizzard_TrainerUI ya pasó: empieza visible.
    refresh()
end

function TrainAll:Init()
    if type(C_AddOns) == "table" and type(C_AddOns.IsAddOnLoaded) == "function"
        and C_AddOns.IsAddOnLoaded("Blizzard_TrainerUI") then
        build()
        return
    end
    local waiter = CreateFrame("Frame")
    waiter:RegisterEvent("ADDON_LOADED")
    waiter:SetScript("OnEvent", function(self, _, name)
        if name ~= "Blizzard_TrainerUI" then return end
        self:UnregisterEvent("ADDON_LOADED")
        build()
    end)
end
