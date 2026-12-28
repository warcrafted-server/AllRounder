local ADDON, AR = ...

-- Ajustes, en las opciones del juego (Esc → Opciones → AddOns), con las filas del propio juego.
-- El nombre de una fila se corta a partir de unos 27 caracteres: lo largo va en su recuadro de ayuda (<etiqueta>_TIP).
AR.Coming = {
    es = { "Talentos en árbol", "Más consejos de jefes", "Equipo para tu clase" },
    en = { "Talent trees", "More boss tips", "Gear for your class" },
}

local category

local function tipFor(definition)
    local key = tostring(definition.label) .. "_TIP"
    return AR.L._enUS[key] and AR.L[key] or nil
end

local function valueText(definition, value)
    if definition.percent then return string.format(AR.L.PERCENT, math.floor(value * 100 + 0.5)) end
    return tostring(value)
end

local function addRow(page, definition)
    local key = definition.key
    local set = definition.write or function(value) AR.Settings:Set(key, value) end
    -- El cliente llama al que guarda con (valor) o con (ajuste, valor).
    local setting = Settings.RegisterProxySetting(page.category, "AllRounder_" .. key, type(definition.default), AR.L[definition.label],
        definition.default, definition.read or function() return AR.Settings:Get(key) end,
        function(first, value) if value == nil then value = first end set(value) end)
    if definition.type == "toggle" then
        Settings.CreateCheckbox(page.category, setting, tipFor(definition))
    elseif definition.type == "number" then
        local options = Settings.CreateSliderOptions(definition.min, definition.max, definition.step or 1)
        options:SetLabelFormatter(MinimalSliderWithSteppersMixin.Label.Right, function(value) return valueText(definition, value) end)
        Settings.CreateSlider(page.category, setting, options, tipFor(definition))
    else
        Settings.CreateDropdown(page.category, setting, function()
            local box = Settings.CreateControlTextContainer()
            for _, value in ipairs(definition.values) do box:Add(value, AR.L[definition.valueLabels[value]]) end
            return box:GetData()
        end, tipFor(definition))
    end
end

local function addSection(page, section)
    for _, definition in ipairs(AR.Settings:List()) do
        if definition.section == section and not definition.hidden then addRow(page, definition) end
    end
end

local function addButton(page, label, text, click, tip)
    page.layout:AddInitializer(CreateSettingsButtonInitializer(label, text, click, tip, true))
end

local function addHeader(page, text)
    page.layout:AddInitializer(CreateSettingsListSectionHeaderInitializer(text))
end

-- Con las opciones abiertas, lo que se abra quedaría detrás de ellas.
local function leavePanel()
    if SettingsPanel and SettingsPanel:IsShown() then SettingsPanel:Close(true) end
end

local function resetPositions()
    AR.UI.Main:ResetPosition()
    AR.MinimapButton:Reset()
    AR.Screen:ResetAll()
    AR.Say(AR.L.OPT_RESET_DONE)
end

local function restoreDismissed()
    AR.Engine:RestoreAll()
    AR.Say(AR.L.OPT_RESTORE_DONE)
end

local function build()
    local L = AR.L
    local main = {}
    main.category, main.layout = Settings.RegisterVerticalLayoutCategory("AllRounder")
    category = main.category
    local function subpage(title)
        local page = {}
        page.category, page.layout = Settings.RegisterVerticalLayoutSubcategory(category, title)
        return page
    end

    addButton(main, L.OPT_ABOUT, L.OPT_ABOUT_BUTTON, function()
        leavePanel()
        AR.OpenWeb("AllRounder", "allrounder")
    end)
    addButton(main, L.OPT_WINDOW, L.OPT_WINDOW_BUTTON, function()
        leavePanel()
        AR.UI.Main:Open()
    end)
    addButton(main, L.OPT_PROFESSIONS, "ProfessionWise", function()
        leavePanel()
        AR.UI.OpenMoved()
    end)
    addHeader(main, L.SETTINGS_SECTION_GENERAL)
    addRow(main, { key = "minimap", type = "toggle", default = true, label = "MINIMAP",
        read = function() return AR.MinimapButton:IsOn() end, write = function(value) AR.MinimapButton:SetOn(value) end })
    addSection(main, "general")
    addRow(main, { key = "updates", type = "toggle", default = true, label = "OPT_UPDATES",
        read = AR.Updates.IsEnabled, write = AR.Updates.SetEnabled })
    addButton(main, L.OPT_RESTORE, L.OPT_RESTORE_BUTTON, restoreDismissed, L.OPT_RESTORE_TIP)
    addButton(main, L.OPT_RESET, L.OPT_RESET_BUTTON, resetPositions, L.OPT_RESET_TIP)
    local diary = AR.Campfire.Texts()
    addHeader(main, diary.title)
    addButton(main, diary.openRow, diary.openButton, function() AR.CampfireDo.Open(1) end, diary.openTip)
    for _, option in ipairs(AR.Campfire.Options()) do
        Settings.CreateCheckbox(main.category, Settings.RegisterProxySetting(main.category, "AllRounder_" .. option[1], "boolean", option[2], true,
            option[4], function(first, value) if value == nil then value = first end option[5](value) end), option[3])
    end
    addHeader(main, L.SETTINGS_SECTION_CLASS)
    addSection(main, "class")
    addSection(main, "learn")

    local screen = subpage(L.SETTINGS_SECTION_SCREEN)
    addButton(screen, L.OPT_PREVIEW, L.OPT_PREVIEW_BUTTON, function()
        leavePanel()
        AR.Screen:SetPreview(true)
    end, L.OPT_PREVIEW_TIP)
    addSection(screen, "screen")
    addHeader(screen, L.SETTINGS_SECTION_THREAT)
    addSection(screen, "threat")

    addSection(subpage(L.SETTINGS_SECTION_GLOW), "glow")
    addSection(subpage(L.SETTINGS_SECTION_TOOLTIP), "tooltip")

    Settings.RegisterAddOnCategory(category)
end

AR.Events:On("PLAYER_LOGIN", build)

-- Las opciones del juego están protegidas: en combate no se pueden abrir desde un addon.
function AR.UI.OpenSettings()
    if AR.Screen.InCombat() then return AR.Say(AR.L.OPT_COMBAT) end
    if category then Settings.OpenToCategory(category:GetID()) end
end
