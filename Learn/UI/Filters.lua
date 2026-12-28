local ADDON, AR = ...
local NS = AR.Learn

NS.UI = NS.UI or {}
local W, Theme = NS.UI.Widgets, NS.UI.Theme
local Filters = {}
NS.UI.Filters = Filters

local BAR_HEIGHT = 28

-- Barra de una línea para las pestañas: buscador, desplegable y casilla «solo lo que me falta».
function Filters.New(parent, opts)
    opts = opts or {}
    local underlined = Theme.style and Theme.style.underlineInputs == true
    local bar = W.TryCreateFrame("Frame", nil, parent)
    if not bar then return nil end
    if bar.SetHeight then bar:SetHeight(BAR_HEIGHT) end

    local function notify()
        if NS.InCombat() then return end
        if type(opts.onChange) == "function" then opts.onChange() end
    end

    local check
    if opts.noCheck ~= true then
        check = W.CreateCheckButton(bar, opts.checkLabel, false, notify)
        if check then
            check:SetPoint("RIGHT", bar, "RIGHT", 0, 0)
            if check.label then
                check.label:ClearAllPoints()
                check.label:SetPoint("RIGHT", bar, "RIGHT", 0, 0)
                if underlined then
                    -- Sin ancho fijo para que la casilla quede pegada a su texto y alineada en vertical.
                    if check.label.SetWordWrap then check.label:SetWordWrap(false) end
                    if check.label.SetJustifyV then check.label:SetJustifyV("MIDDLE") end
                    check:ClearAllPoints()
                    check:SetPoint("RIGHT", check.label, "LEFT", -6, 0)
                else
                    -- Sin ancho fijo: con 150 px y el texto a la derecha, la casilla caía encima
                    -- de la flecha del desplegable.
                    if check.label.SetWordWrap then check.label:SetWordWrap(false) end
                    check:ClearAllPoints()
                    check:SetPoint("RIGHT", check.label, "LEFT", -4, 0)
                end
            end
        end
    end

    local dropdown = W.CreateDropdown(bar, underlined and 150 or 140, notify)
    if dropdown then
        if underlined and check then
            -- En el estilo subrayado se separa del cuadro de la casilla para que la raya no la cruce.
            dropdown:SetPoint("RIGHT", check, "LEFT", -16, 0)
        elseif check then
            dropdown:SetPoint("RIGHT", check, "LEFT", -10, 0)
        else
            dropdown:SetPoint("RIGHT", bar, "RIGHT", -8, 0)
        end
    end

    -- Segundo desplegable a la izquierda del primero (p. ej. la clase con la categoría).
    local extra
    if opts.extraDropdown and dropdown then
        extra = W.CreateDropdown(bar, underlined and 150 or 140, notify)
        if extra then extra:SetPoint("RIGHT", dropdown, "LEFT", underlined and -16 or -8, 0) end
    end

    local search = W.CreateSearchBox(bar, opts.placeholder, notify)
    if search then
        search:SetPoint("TOPLEFT", bar, "TOPLEFT", 0, -2)
        local left = extra or dropdown
        if left then
            search:SetPoint("TOPRIGHT", left, "TOPLEFT", underlined and -20 or -8, 0)
        elseif check and check.label then
            search:SetPoint("TOPRIGHT", check.label, "TOPLEFT", -8, 0)
        end
    end

    bar.search, bar.dropdown, bar.dropdown2, bar.check = search, dropdown, extra, check

    function bar:State()
        local faltan = false
        if self.check and self.check.GetChecked then
            local ok, checked = pcall(self.check.GetChecked, self.check)
            faltan = ok and checked == true or false
        end
        return {
            texto = self.search and self.search:GetValue() or "",
            value = self.dropdown and self.dropdown:GetValue() or nil,
            faltan = faltan,
        }
    end

    function bar:SetOptions(options, value)
        if self.dropdown then
            self.dropdown:SetOptions(options)
            if value ~= nil then self.dropdown:SetValue(value) end
        end
        return self
    end

    function bar:SetTexts(placeholder, checkLabel)
        if self.search then self.search:SetPlaceholder(placeholder) end
        if self.check and self.check.label then self.check.label:SetText(checkLabel or "") end
        return self
    end

    -- Oculta o enseña el segundo desplegable y encoge el buscador hasta el que quede visible.
    function bar:SetExtraVisible(show)
        if not self.dropdown2 then return self end
        if show then self.dropdown2:Show() else self.dropdown2:Hide() end
        if self.search then
            self.search:ClearAllPoints()
            self.search:SetPoint("TOPLEFT", self, "TOPLEFT", 0, -2)
            local left = show and self.dropdown2 or self.dropdown
            if left then
                self.search:SetPoint("TOPRIGHT", left, "TOPLEFT", underlined and -20 or -8, 0)
            elseif self.check and self.check.label then
                self.search:SetPoint("TOPRIGHT", self.check.label, "TOPLEFT", -8, 0)
            end
        end
        return self
    end

    return bar
end
