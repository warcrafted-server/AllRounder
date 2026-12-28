local ADDON, AR = ...
local NS = AR.Learn
NS.UI = NS.UI or {}

local W = {}
NS.UI.Widgets = W
local theme = NS.UI.Theme
local WHEEL_STEP = 40

local inCombat = NS.InCombat

local function method(object, name, ...)
    if object and type(object[name]) == "function" then return pcall(object[name], object, ...) end
    return false
end

-- La paleta decide si el panel lleva textura (pergamino y borde dorado) o color liso.
local function backdropFor(color, border, textured)
    local textures = theme.textures
    local backgroundColor = color or theme.colors.backgroundDeep
    local borderColor = border or theme.colors.borderDim
    local bgFile, edgeFile = textures.white, textures.white
    local edgeSize = textures.borderSize or 1
    local insets, texturedBackground = nil, false
    if textured and textures.background then
        texturedBackground = true
        bgFile = textures.background
        backgroundColor = theme.colors.panelTint or backgroundColor
        if textures.border then
            edgeFile = textures.border
            edgeSize = textures.texturedBorderSize or textures.borderSize or 24
            borderColor = theme.colors.panelBorderTint or borderColor
            local inset = textures.borderInset or 0
            insets = { left = inset, right = inset, top = inset, bottom = inset }
        end
    end
    return { bgFile = bgFile, edgeFile = edgeFile, edgeSize = edgeSize, insets = insets },
        backgroundColor, borderColor, texturedBackground
end

function W.SetBackdrop(frame, color, border, textured)
    if not frame or inCombat() then return end
    local backdrop, backgroundColor, borderColor, texturedBackground = backdropFor(color, border, textured)
    if type(frame.SetBackdrop) == "function" then
        pcall(frame.SetBackdrop, frame, backdrop)
        method(frame, "SetBackdropColor", unpack(backgroundColor))
        method(frame, "SetBackdropBorderColor", unpack(borderColor))
    elseif type(frame.CreateTexture) == "function" then
        local bg = frame.learnBackground
        if not bg then
            bg = frame:CreateTexture(nil, "BACKGROUND")
            bg:SetAllPoints(frame)
            frame.learnBackground = bg
            frame.learnEdges = {}
            for index = 1, 4 do frame.learnEdges[index] = frame:CreateTexture(nil, "BORDER") end
            frame.learnEdges[1]:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
            frame.learnEdges[1]:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
            frame.learnEdges[1]:SetHeight(1)
            frame.learnEdges[2]:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 0, 0)
            frame.learnEdges[2]:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
            frame.learnEdges[2]:SetHeight(1)
            frame.learnEdges[3]:SetPoint("TOPLEFT", frame, "TOPLEFT", 0, 0)
            frame.learnEdges[3]:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 0, 0)
            frame.learnEdges[3]:SetWidth(1)
            frame.learnEdges[4]:SetPoint("TOPRIGHT", frame, "TOPRIGHT", 0, 0)
            frame.learnEdges[4]:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 0, 0)
            frame.learnEdges[4]:SetWidth(1)
        end
        if texturedBackground and bg.SetTexture then
            pcall(bg.SetTexture, bg, backdrop.bgFile)
        elseif bg.SetColorTexture then
            bg:SetColorTexture(unpack(backgroundColor))
        end
        for _, edge in ipairs(frame.learnEdges) do
            if edge.SetColorTexture then edge:SetColorTexture(unpack(border or theme.colors.borderDim)) end
        end
    end
end

-- Borde fino de 1 px en tinta: sustituye a los marcos oscuros del cliente sobre el papel.
local function addInkBorder(frame, color, inset)
    inset = inset or 0
    local edges = {}
    for index = 1, 4 do
        edges[index] = frame:CreateTexture(nil, "BORDER")
        if edges[index].SetColorTexture then edges[index]:SetColorTexture(unpack(color)) end
    end
    edges[1]:SetPoint("TOPLEFT", frame, "TOPLEFT", inset, -inset)
    edges[1]:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -inset, -inset)
    edges[1]:SetHeight(1)
    edges[2]:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", inset, inset)
    edges[2]:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -inset, inset)
    edges[2]:SetHeight(1)
    edges[3]:SetPoint("TOPLEFT", frame, "TOPLEFT", inset, -inset)
    edges[3]:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", inset, inset)
    edges[3]:SetWidth(1)
    edges[4]:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -inset, -inset)
    edges[4]:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -inset, inset)
    edges[4]:SetWidth(1)
    return edges
end

local function setEdgesColor(edges, color)
    if not edges then return end
    for _, edge in ipairs(edges) do
        if edge.SetColorTexture then edge:SetColorTexture(unpack(color)) end
    end
end

function W.SetAtlas(texture, atlas)
    if not texture or type(atlas) ~= "string" or type(texture.SetAtlas) ~= "function" then return false end
    return pcall(texture.SetAtlas, texture, atlas, false)
end

-- Icono de atlas sobre un botón (la marca del mapa), creado una sola vez.
function W.SetButtonIcon(button, atlas)
    if not button or type(button.CreateTexture) ~= "function" then return end
    if type(atlas) ~= "string" then
        if button.learnIcon then button.learnIcon:Hide() end
        return
    end
    local icon = button.learnIcon
    if not icon then
        icon = button:CreateTexture(nil, "ARTWORK")
        icon:SetSize(12, 12)
        icon:SetPoint("LEFT", button, "LEFT", button.inkStyle and 7 or 8, 0)
        button.learnIcon = icon
        local label = button.label or button.Text
        if label and label.ClearAllPoints then
            label:ClearAllPoints()
            label:SetPoint("CENTER", button, "CENTER", button.inkStyle and 7 or 6, 0)
        end
    end
    icon:Show()
    W.SetAtlas(icon, atlas)
    if button.inkStyle then
        if icon.SetDesaturated then pcall(icon.SetDesaturated, icon, true) end
        if icon.SetVertexColor then icon:SetVertexColor(unpack(theme.colors.gold)) end
    end
end

-- Flecha de tinta sobre papel para pasar de página; sin textura se queda el texto.
function W.SetPageButton(button, direction)
    if not button then return end
    local arrowTexture = theme.textures.pageArrow
    if not arrowTexture then return end
    button.plainIcon = true
    if button.edges then
        for _, edge in ipairs(button.edges) do edge:Hide() end
    end
    if button.bg then button.bg:Hide() end
    for _, part in ipairs({ "Left", "Middle", "Right" }) do
        if button[part] and button[part].Hide then button[part]:Hide() end
    end
    local arrow = button.pageArrow or button:CreateTexture(nil, "ARTWORK")
    arrow:SetSize(14, 14)
    arrow:ClearAllPoints()
    arrow:SetPoint("CENTER", button, "CENTER", 0, 0)
    if arrow.SetTexture then pcall(arrow.SetTexture, arrow, arrowTexture) end
    if arrow.SetDesaturated then pcall(arrow.SetDesaturated, arrow, true) end
    if arrow.SetVertexColor then arrow:SetVertexColor(unpack(theme.colors.inkSoft)) end
    -- La flecha original apunta a la derecha; se voltea en horizontal para la página anterior.
    if arrow.SetTexCoord then
        if direction == "prev" then
            arrow:SetTexCoord(1, 0, 0, 1)
        else
            arrow:SetTexCoord(0, 1, 0, 1)
        end
    end
    button.pageArrow = arrow
    W.SetButtonText(button, "")
end

-- Mayús+clic (o el modificador de enlazar que tenga el jugador) pega el enlace del hechizo en el chat.
function W.InsertSpellLink(spellID)
    if type(spellID) ~= "number" then return false end
    local modified = rawget(_G, "IsModifiedClick")
    if type(modified) ~= "function" or not modified("CHATLINK") then return false end
    local spellApi = rawget(_G, "C_Spell")
    local getLink = spellApi and spellApi.GetSpellLink or rawget(_G, "GetSpellLink")
    local insert = rawget(_G, "ChatEdit_InsertLink")
    if type(getLink) ~= "function" or type(insert) ~= "function" then return false end
    local ok, link = pcall(getLink, spellID)
    if not ok or type(link) ~= "string" then return false end
    return insert(link) and true or false
end

function W.TryCreateFrame(kind, name, parent, templates)
    if type(CreateFrame) ~= "function" then return nil end
    if type(templates) == "string" then templates = { templates } end
    local candidates = {}
    for _, template in ipairs(templates or {}) do candidates[#candidates + 1] = template end
    candidates[#candidates + 1] = false
    for _, template in ipairs(candidates) do
        local ok, frame
        if template then ok, frame = pcall(CreateFrame, kind, name, parent, template)
        else ok, frame = pcall(CreateFrame, kind, name, parent) end
        if ok and frame then
            frame.learnTemplate = template or nil
            return frame
        end
    end
    return nil
end

function W.SetButtonText(button, value)
    if button and type(button.SetText) == "function" then pcall(button.SetText, button, value or "") end
    if button and button.Text and button.Text.SetText then pcall(button.Text.SetText, button.Text, value or "") end
    if button and button.label and button.label.SetText then pcall(button.label.SetText, button.label, value or "") end
end

function W.CreateText(parent, fontKey, color, layer)
    local text = parent:CreateFontString(nil, layer or "OVERLAY", theme.fonts[fontKey] or theme.fonts.normal)
    if color then text:SetTextColor(color[1], color[2], color[3], color[4] or 1) end
    if theme.shadow == false and type(text.SetShadowColor) == "function" then
        pcall(text.SetShadowColor, text, 0, 0, 0, 0)
    end
    text:SetJustifyH("LEFT")
    return text
end

function W.CreateButton(parent, value, width, height, onClick)
    local ink = theme.style and theme.style.inkControls == true
    local button, native
    if ink then
        -- Sin plantilla roja de Blizzard: borde fino y texto en la letra del pergamino.
        button = W.TryCreateFrame("Button", nil, parent)
        native = false
    else
        button = W.TryCreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
        native = button ~= nil
        if not button then button = W.TryCreateFrame("Button", nil, parent, "BackdropTemplate") end
        if not button then button = W.TryCreateFrame("Button", nil, parent) end
    end
    if not button then return nil end
    if button.SetSize then button:SetSize(width or 24, height or 24) end
    if ink then
        button.inkStyle = true
        button.bg = button:CreateTexture(nil, "BACKGROUND")
        button.bg:SetAllPoints(button)
        button.bg:SetColorTexture(unpack(theme.colors.highlight))
        button.bg:Hide()
        button.edges = addInkBorder(button, theme.colors.borderDim, 0)
        button.label = W.CreateText(button, "small", theme.colors.ink)
        button.label:SetJustifyH("CENTER")
        button.label:SetPoint("CENTER", button, "CENTER", 0, 0)
        if button.SetFontString then pcall(button.SetFontString, button, button.label) end
        W.SetButtonText(button, value)
        if button.SetScript then
            button:SetScript("OnEnter", NS.Log:Wrap("UI:ButtonEnter", function(self)
                if inCombat() then return end
                if self.bg and not self.plainIcon then self.bg:Show() end
                setEdgesColor(self.edges, theme.colors.gold)
                if self.label then self.label:SetTextColor(unpack(theme.colors.gold)) end
                if self.pageArrow and self.pageArrow.SetVertexColor then
                    self.pageArrow:SetVertexColor(unpack(theme.colors.gold))
                end
            end))
            button:SetScript("OnLeave", NS.Log:Wrap("UI:ButtonLeave", function(self)
                if inCombat() then return end
                if self.bg then self.bg:Hide() end
                setEdgesColor(self.edges, theme.colors.borderDim)
                if self.label then self.label:SetTextColor(unpack(theme.colors.ink)) end
                if self.pageArrow and self.pageArrow.SetVertexColor then
                    self.pageArrow:SetVertexColor(unpack(theme.colors.inkSoft))
                end
            end))
        end
    else
        if not native then W.SetBackdrop(button, theme.colors.card, theme.colors.borderDim) end
        W.SetButtonText(button, value)
        if not native then
            button.label = W.CreateText(button, "small", theme.colors.text)
            button.label:SetText(value or "")
            if button.label and button.label.SetPoint then button.label:SetPoint("CENTER", button, "CENTER", 0, 0) end
        end
    end
    if button.SetScript then
        button:SetScript("OnClick", NS.Log:Wrap("UI:Button", function(self)
            if onClick and (self.combatSafe or not inCombat()) then onClick(self) end
        end))
    end
    return button
end

function W.CreateIconButton(parent, texture, size, tooltip, onClick)
    if type(size) ~= "number" then onClick, tooltip, size = tooltip, size, 23 end
    local button = W.TryCreateFrame("Button", nil, parent, "BackdropTemplate") or W.TryCreateFrame("Button", nil, parent)
    if not button then return nil end
    size = tonumber(size) or 23
    if button.SetSize then button:SetSize(size, size) end
    W.SetBackdrop(button, theme.colors.card, theme.colors.borderDim)
    local icon = button:CreateTexture(nil, "ARTWORK")
    if texture and type(icon.SetTexture) == "function" then pcall(icon.SetTexture, icon, texture) end
    icon:SetSize(math.floor(size * 0.64), math.floor(size * 0.64))
    icon:SetPoint("CENTER")
    button.icon = icon
    button.tooltipText = tooltip
    if button.SetScript then
        button:SetScript("OnEnter", NS.Log:Wrap("UI:IconEnter", function(self)
            if inCombat() then return end
            W.SetBackdrop(self, theme.colors.cardHover, theme.colors.gold)
            if self.tooltipText then W.ShowTooltip(self, self.tooltipText) end
        end))
        button:SetScript("OnLeave", NS.Log:Wrap("UI:IconLeave", function(self)
            if inCombat() then return end
            W.SetBackdrop(self, theme.colors.card, theme.colors.borderDim)
            W.HideTooltip()
        end))
        button:SetScript("OnClick", NS.Log:Wrap("UI:IconButton", function(self)
            if not inCombat() and onClick then onClick(self) end
        end))
    end
    return button
end

function W.CreateCheckButton(parent, value, checked, onClick)
    if type(value) == "boolean" then onClick, checked, value = checked, value, nil end
    local ink = theme.style and theme.style.inkControls == true
    local button
    if ink then
        -- Casilla en tinta sobre el papel para no traer el cuadrado oscuro ni la letra del cliente.
        button = W.TryCreateFrame("CheckButton", nil, parent)
    else
        button = W.TryCreateFrame("CheckButton", nil, parent, { "InterfaceOptionsCheckButtonTemplate", "UICheckButtonTemplate" })
        if not button then button = W.TryCreateFrame("CheckButton", nil, parent) end
    end
    if not button then return nil end
    if ink then
        button.inkStyle = true
        button:SetSize(18, 18)
        button.bg = button:CreateTexture(nil, "BACKGROUND")
        button.bg:SetPoint("TOPLEFT", button, "TOPLEFT", 2, -2)
        button.bg:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -2, 2)
        button.bg:SetColorTexture(unpack(theme.colors.highlight))
        button.bg:Hide()
        button.edges = addInkBorder(button, theme.colors.border, 2)
        local tick = button:CreateTexture(nil, "OVERLAY")
        tick:SetSize(12, 12)
        tick:SetPoint("CENTER", button, "CENTER", 0, 0)
        if theme.textures.checkMark and tick.SetTexture then pcall(tick.SetTexture, tick, theme.textures.checkMark) end
        if tick.SetDesaturated then pcall(tick.SetDesaturated, tick, true) end
        if tick.SetVertexColor then tick:SetVertexColor(unpack(theme.colors.gold)) end
        if button.SetCheckedTexture then pcall(button.SetCheckedTexture, button, tick) end
        button.checkMark = tick
        local label = W.CreateText(button, "small", theme.colors.text)
        label:SetPoint("LEFT", button, "RIGHT", 6, 0)
        label:SetText(value or "")
        button.label = label
        if button.SetScript then
            button:SetScript("OnEnter", NS.Log:Wrap("UI:CheckEnter", function(self)
                if inCombat() then return end
                if self.bg then self.bg:Show() end
                setEdgesColor(self.edges, theme.colors.gold)
            end))
            button:SetScript("OnLeave", NS.Log:Wrap("UI:CheckLeave", function(self)
                if inCombat() then return end
                if self.bg then self.bg:Hide() end
                setEdgesColor(self.edges, theme.colors.border)
            end))
        end
    else
        button:SetSize(24, 24)
        local label = button.Text or button.Label
        if not label then
            label = W.CreateText(button, "normal", theme.colors.text)
            label:SetPoint("LEFT", button, "RIGHT", 4, 0)
        else
            if label.SetTextColor then pcall(label.SetTextColor, label, unpack(theme.colors.text)) end
            if theme.shadow == false and type(label.SetShadowColor) == "function" then
                pcall(label.SetShadowColor, label, 0, 0, 0, 0)
            end
        end
        label:SetText(value or "")
        button.label = label
    end
    if button.SetChecked then button:SetChecked(checked == true) end
    if button.SetScript then
        button:SetScript("OnClick", NS.Log:Wrap("UI:CheckButton", function(self)
            if inCombat() then return end
            local current = self.GetChecked and self:GetChecked() or false
            if onClick then onClick(current == true) end
        end))
    end
    return button
end

local SEARCH_DELAY = 0.2

function W.CreateSearchBox(parent, placeholder, onChange)
    local underlined = theme.style and theme.style.underlineInputs == true
    local box = underlined and W.TryCreateFrame("Frame", nil, parent)
        or W.TryCreateFrame("Frame", nil, parent, "BackdropTemplate")
        or W.TryCreateFrame("Frame", nil, parent)
    if not box then return nil end
    if box.SetHeight then box:SetHeight(24) end
    local edit
    if underlined then
        box.underline = box:CreateTexture(nil, "ARTWORK")
        box.underline:SetPoint("BOTTOMLEFT", box, "BOTTOMLEFT", 0, 0)
        box.underline:SetPoint("BOTTOMRIGHT", box, "BOTTOMRIGHT", 0, 0)
        box.underline:SetHeight(1)
        box.underline:SetColorTexture(unpack(theme.colors.borderDim))
        -- Sin plantilla de caja para que el texto escrito vaya en tinta directa sobre el papel.
        edit = W.TryCreateFrame("EditBox", nil, box)
    else
        W.SetBackdrop(box, theme.colors.card, theme.colors.borderDim)
        edit = W.TryCreateFrame("EditBox", nil, box, { "InputBoxTemplate", "SearchBoxTemplate" })
            or W.TryCreateFrame("EditBox", nil, box)
    end
    if not edit then return nil end
    box.editBox = edit
    edit:SetPoint("TOPLEFT", box, "TOPLEFT", underlined and 2 or 5, -2)
    edit:SetPoint("BOTTOMRIGHT", box, "BOTTOMRIGHT", underlined and -2 or -5, underlined and 3 or 2)
    -- El marcador cuelga del propio EditBox: así queda por encima de su fondo y no tapa el texto.
    box.placeholder = W.CreateText(edit, "small", theme.colors.textDim)
    box.placeholder:SetWordWrap(false)
    box.placeholder:SetPoint("LEFT", edit, "LEFT", 2, 0)
    box.placeholder:SetPoint("RIGHT", edit, "RIGHT", -2, 0)
    box.placeholder:SetText(placeholder or "")
    -- Lo que no traiga la plantilla se intenta sin romper el marco.
    if edit.SetAutoFocus then pcall(edit.SetAutoFocus, edit, false) end
    if edit.SetFontObject then pcall(edit.SetFontObject, edit, theme.fonts.small) end
    if underlined then
        if edit.SetTextColor then pcall(edit.SetTextColor, edit, unpack(theme.colors.text)) end
        if theme.shadow == false and edit.SetShadowColor then pcall(edit.SetShadowColor, edit, 0, 0, 0, 0) end
    end
    if edit.SetTextInsets then pcall(edit.SetTextInsets, edit, 2, 2, 2, 2) end
    if edit.SetMaxLetters then pcall(edit.SetMaxLetters, edit, 120) end

    local suppressed, token = false, 0

    function box:GetValue()
        local ok, value = pcall(edit.GetText, edit)
        return ok and tostring(value or "") or ""
    end

    function box:SetValue(value)
        suppressed = true
        pcall(edit.SetText, edit, value == nil and "" or tostring(value))
        suppressed = false
        if self.placeholder then
            if self:GetValue() == "" then self.placeholder:Show() else self.placeholder:Hide() end
        end
        return self
    end

    function box:SetPlaceholder(value)
        if self.placeholder then
            self.placeholder:SetText(value or "")
            if self:GetValue() ~= "" then self.placeholder:Hide() end
        end
        return self
    end

    function box:SetFocus()
        if edit.SetFocus then pcall(edit.SetFocus, edit) end
    end

    function box:ClearFocus()
        if edit.ClearFocus then pcall(edit.ClearFocus, edit) end
    end

    local function refreshPlaceholder()
        if not box.placeholder then return end
        if box:GetValue() == "" then box.placeholder:Show() else box.placeholder:Hide() end
    end

    local function notify()
        if suppressed or inCombat() or type(onChange) ~= "function" then return end
        onChange(box:GetValue())
    end

    -- Solo el último valor escrito llega a onChange: cada pulsación invalida la espera anterior.
    local function schedule()
        if suppressed then return end
        if type(C_Timer) == "table" and type(C_Timer.After) == "function" then
            token = token + 1
            local mine = token
            C_Timer.After(SEARCH_DELAY, function()
                if mine == token then notify() end
            end)
        else
            notify()
        end
    end

    if edit.SetScript then
        edit:SetScript("OnTextChanged", NS.Log:Wrap("UI:SearchText", function()
            refreshPlaceholder()
            schedule()
        end))
        edit:SetScript("OnEscapePressed", NS.Log:Wrap("UI:SearchEscape", function(self)
            if self.ClearFocus then pcall(self.ClearFocus, self) end
        end))
        edit:SetScript("OnEnterPressed", NS.Log:Wrap("UI:SearchEnter", function(self)
            if self.ClearFocus then pcall(self.ClearFocus, self) end
        end))
        edit:SetScript("OnEditFocusGained", NS.Log:Wrap("UI:SearchFocus", function()
            if box.placeholder then box.placeholder:Hide() end
            if box.underline then box.underline:SetColorTexture(unpack(theme.colors.gold)) end
        end))
        edit:SetScript("OnEditFocusLost", NS.Log:Wrap("UI:SearchBlur", function()
            refreshPlaceholder()
            if box.underline then box.underline:SetColorTexture(unpack(theme.colors.borderDim)) end
        end))
    end
    return box
end

local DROPDOWN_ROW = 22
local DROPDOWN_MAX_HEIGHT = 228

function W.CreateDropdown(parent, width, onSelect)
    local underlined = theme.style and theme.style.underlineInputs == true
    local dropdown = underlined and W.TryCreateFrame("Button", nil, parent)
        or W.TryCreateFrame("Button", nil, parent, "BackdropTemplate")
        or W.TryCreateFrame("Button", nil, parent)
    if not dropdown then return nil end
    width = tonumber(width) or 150
    if dropdown.SetSize then dropdown:SetSize(width, 24) end
    if underlined then
        dropdown.underline = dropdown:CreateTexture(nil, "ARTWORK")
        dropdown.underline:SetPoint("BOTTOMLEFT", dropdown, "BOTTOMLEFT", 0, 0)
        dropdown.underline:SetPoint("BOTTOMRIGHT", dropdown, "BOTTOMRIGHT", 0, 0)
        dropdown.underline:SetHeight(1)
        dropdown.underline:SetColorTexture(unpack(theme.colors.borderDim))
    else
        W.SetBackdrop(dropdown, theme.colors.card, theme.colors.borderDim)
    end
    dropdown.width = width
    dropdown.options = {}
    dropdown.rows = {}
    dropdown.value = nil
    dropdown.label = W.CreateText(dropdown, "small", theme.colors.text)
    dropdown.label:SetPoint("LEFT", dropdown, "LEFT", underlined and 4 or 8, 0)
    dropdown.label:SetPoint("RIGHT", dropdown, "RIGHT", underlined and -16 or -18, 0)
    dropdown.label:SetWordWrap(false)
    if theme.textures.dropdownArrow then
        dropdown.arrow = dropdown:CreateTexture(nil, "ARTWORK")
        dropdown.arrow:SetSize(12, 12)
        dropdown.arrow:SetPoint("RIGHT", dropdown, "RIGHT", underlined and -3 or -5, 0)
        if dropdown.arrow.SetTexture then pcall(dropdown.arrow.SetTexture, dropdown.arrow, theme.textures.dropdownArrow) end
        if dropdown.arrow.SetDesaturated then pcall(dropdown.arrow.SetDesaturated, dropdown.arrow, true) end
        if dropdown.arrow.SetVertexColor then dropdown.arrow:SetVertexColor(unpack(theme.colors.inkSoft)) end
        -- Giro horario de 90 grados: la textura apunta a la derecha y aquí debe señalar hacia abajo.
        if dropdown.arrow.SetTexCoord then dropdown.arrow:SetTexCoord(0, 1, 1, 1, 0, 0, 1, 0) end
    else
        dropdown.arrow = W.CreateText(dropdown, "small", theme.colors.inkSoft)
        dropdown.arrow:SetPoint("RIGHT", dropdown, "RIGHT", underlined and -4 or -6, 0)
        dropdown.arrow:SetText(NS.L.DROPDOWN_ARROW)
    end

    -- La lista cuelga del botón pero en una capa superior: no la tapa el marco de la ventana.
    local list = W.TryCreateFrame("Frame", nil, dropdown, "BackdropTemplate") or W.TryCreateFrame("Frame", nil, dropdown)
    if not list then return dropdown end
    list:SetPoint("TOPLEFT", dropdown, "BOTTOMLEFT", 0, -2)
    list:SetWidth(width)
    if list.SetFrameStrata then list:SetFrameStrata("TOOLTIP") end
    W.SetBackdrop(list, theme.colors.backgroundDeep, theme.colors.border, true)
    list:Hide()
    dropdown.list = list
    local scroll = W.CreateScroll(list)
    scroll:ClearAllPoints()
    scroll:SetPoint("TOPLEFT", list, "TOPLEFT", 4, -4)
    scroll:SetPoint("BOTTOMRIGHT", list, "BOTTOMRIGHT", -4, 4)
    dropdown.scroll = scroll

    local function updateSelection()
        for _, row in ipairs(dropdown.rows) do
            row.selected = row.option ~= nil and row.option.value == dropdown.value
            if row.selected then
                row.bg:SetColorTexture(unpack(theme.colors.highlight))
                row.bg:Show()
                row.label:SetTextColor(unpack(theme.colors.gold))
            else
                row.bg:Hide()
                row.label:SetTextColor(unpack(theme.colors.text))
            end
        end
    end

    local function createRow()
        local row = W.TryCreateFrame("Button", nil, scroll.content)
        if not row then return nil end
        if row.SetHeight then row:SetHeight(DROPDOWN_ROW) end
        row.bg = row:CreateTexture(nil, "BACKGROUND")
        row.bg:SetAllPoints(row)
        row.bg:Hide()
        row.label = W.CreateText(row, "small", theme.colors.text)
        row.label:SetPoint("LEFT", row, "LEFT", 8, 0)
        row.label:SetPoint("RIGHT", row, "RIGHT", -6, 0)
        row.label:SetWordWrap(false)
        if row.SetScript then
            row:SetScript("OnEnter", NS.Log:Wrap("UI:DropdownEnter", function(self)
                if inCombat() or self.selected then return end
                self.bg:SetColorTexture(unpack(theme.colors.highlight))
                self.bg:Show()
            end))
            row:SetScript("OnLeave", NS.Log:Wrap("UI:DropdownLeave", function(self)
                if inCombat() or self.selected then return end
                self.bg:Hide()
            end))
            row:SetScript("OnClick", NS.Log:Wrap("UI:DropdownPick", function(self)
                if not inCombat() and self.option then dropdown:Choose(self.option) end
            end))
        end
        return row
    end

    function dropdown:UpdateLabel()
        local value, text = self.value, nil
        for _, option in ipairs(self.options) do
            if option.value == value then text = option.text; break end
        end
        self.label:SetText(text or (value ~= nil and tostring(value) or ""))
    end

    function dropdown:Choose(option)
        if not option then return end
        self.value = option.value
        self:UpdateLabel()
        updateSelection()
        self:CloseList()
        if not inCombat() and type(onSelect) == "function" then onSelect(option.value, option.text) end
    end

    function dropdown:SetOptions(options)
        local normalized = {}
        for _, entry in ipairs(options or {}) do
            if type(entry) == "table" then
                normalized[#normalized + 1] = { value = entry.value ~= nil and entry.value or entry[1], text = entry.text or entry[2] }
            end
        end
        self.options = normalized
        local found = false
        for _, option in ipairs(normalized) do
            if option.value == self.value then found = true; break end
        end
        if not found then self.value = normalized[1] and normalized[1].value or nil end
        for index, option in ipairs(normalized) do
            local row = self.rows[index]
            if not row then row = createRow(); self.rows[index] = row end
            if row then
                row.option = option
                row.label:SetText(option.text or tostring(option.value or ""))
                row:ClearAllPoints()
                row:SetPoint("TOPLEFT", scroll.content, "TOPLEFT", 0, -(index - 1) * DROPDOWN_ROW)
                row:SetWidth(scroll:SyncWidth(width - 8))
                row:Show()
            end
        end
        for index = #normalized + 1, #self.rows do self.rows[index]:Hide() end
        local contentHeight = math.max(DROPDOWN_ROW, #normalized * DROPDOWN_ROW)
        if list.SetHeight then list:SetHeight(math.min(contentHeight + 8, DROPDOWN_MAX_HEIGHT)) end
        scroll:SetContentHeight(contentHeight)
        self:UpdateLabel()
        updateSelection()
        return self
    end

    function dropdown:GetValue() return self.value end

    function dropdown:SetValue(value)
        self.value = value
        self:UpdateLabel()
        updateSelection()
        return self
    end

    function dropdown:OpenList()
        if inCombat() or not self.list or #self.options == 0 then return end
        self.list:Show()
        self.open = true
    end

    function dropdown:CloseList()
        if self.list then self.list:Hide() end
        self.open = false
    end

    function dropdown:ToggleList()
        if self.open then self:CloseList() else self:OpenList() end
    end

    list:SetScript("OnHide", NS.Log:Wrap("UI:DropdownListHide", function() dropdown.open = false end))
    if dropdown.SetScript then
        if underlined then
            dropdown:SetScript("OnEnter", NS.Log:Wrap("UI:DropdownBtnEnter", function(self)
                if inCombat() then return end
                self.underline:SetColorTexture(unpack(theme.colors.gold))
                self.label:SetTextColor(unpack(theme.colors.gold))
                if self.arrow and self.arrow.SetVertexColor then self.arrow:SetVertexColor(unpack(theme.colors.gold)) end
            end))
            dropdown:SetScript("OnLeave", NS.Log:Wrap("UI:DropdownBtnLeave", function(self)
                if inCombat() then return end
                self.underline:SetColorTexture(unpack(theme.colors.borderDim))
                self.label:SetTextColor(unpack(theme.colors.text))
                if self.arrow and self.arrow.SetVertexColor then self.arrow:SetVertexColor(unpack(theme.colors.inkSoft)) end
            end))
        end
        dropdown:SetScript("OnClick", NS.Log:Wrap("UI:DropdownToggle", function(self)
            if not inCombat() then self:ToggleList() end
        end))
        dropdown:SetScript("OnHide", NS.Log:Wrap("UI:DropdownHide", function(self)
            self:CloseList()
        end))
    end
    return dropdown
end

function W.CreateStatusBar(parent, color, height)
    local bar = W.TryCreateFrame("StatusBar", nil, parent)
    if not bar then return nil end
    if bar.SetHeight then bar:SetHeight(height or 7) end
    local texture = theme.textures.statusBar
    if texture and bar.SetStatusBarTexture then pcall(bar.SetStatusBarTexture, bar, texture) end
    if bar.SetStatusBarColor then bar:SetStatusBarColor(unpack(color or theme.colors.bar)) end
    if bar.SetMinMaxValues then bar:SetMinMaxValues(0, 1) end
    return bar
end

function W.CreateScroll(parent)
    local scroll
    local scrollBar
    if ScrollUtil and ScrollUtil.InitScrollFrameWithScrollBar then
        scroll = CreateFrame("ScrollFrame", nil, parent)
        -- MinimalScrollBar es una plantilla de EventFrame; creada como Slider se dibuja rota.
        local okBar, bar = pcall(CreateFrame, "EventFrame", nil, parent, "MinimalScrollBar")
        if okBar and bar then
            scroll:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, 0)
            scroll:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", -18, 0)
            bar:SetPoint("TOPLEFT", scroll, "TOPRIGHT", 6, -2)
            bar:SetPoint("BOTTOMLEFT", scroll, "BOTTOMRIGHT", 6, 2)
            scroll.ownsLayout = true
            local okInit = pcall(ScrollUtil.InitScrollFrameWithScrollBar, scroll, bar)
            if okInit then
                scrollBar = bar
            else
                scroll = nil
            end
        else
            scroll = nil
        end
    end
    if not scroll then
        local okPanel, panel = pcall(CreateFrame, "ScrollFrame", nil, parent, "UIPanelScrollFrameTemplate")
        if okPanel and panel then
            scroll = panel
            -- La barra de esta plantilla cuelga fuera, a la derecha del marco.
            scroll:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, 0)
            scroll:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", -24, 0)
        else
            scroll = CreateFrame("ScrollFrame", nil, parent)
            scroll:SetAllPoints(parent)
        end
    end

    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize(1, 1)
    scroll:SetScrollChild(content)
    scroll:EnableMouseWheel(true)
    scroll.content = content
    scroll.scrollBar = scrollBar

    scroll._lastScroll = 0
    scroll:SetScript("OnMouseWheel", function(self, delta)
        if inCombat() then
            return
        end
        local current = self:GetVerticalScroll() or 0
        local range = self:GetVerticalScrollRange() or 0
        local value = current - delta * WHEEL_STEP
        if value < 0 then
            value = 0
        elseif value > range then
            value = range
        end
        self._lastScroll = value
        self:SetVerticalScroll(value)
        if value ~= current and type(self.onScroll) == "function" then
            self.onScroll(value - current)
        end
    end)

    if scroll.HookScript then
        pcall(scroll.HookScript, scroll, "OnVerticalScroll", function(self, offset)
            local previous = self._lastScroll or 0
            local current = tonumber(offset) or 0
            self._lastScroll = current
            if self._suppressScrollNotify then
                return
            end
            local diff = current - previous
            if diff ~= 0 and type(self.onScroll) == "function" then
                self.onScroll(diff)
            end
        end)
    end

    scroll:SetScript("OnSizeChanged", function(self, width)
        if inCombat() then
            return
        end
        if width and width > 0 then
            local contentWidth = width
            if self.templateScrollBar then
                contentWidth = math.max(1, width - 20)
            end
            content:SetWidth(contentWidth)
        end
        if self.onResize then
            self.onResize(width)
        end
    end)

    function scroll:ResetScroll()
        self._suppressScrollNotify = true
        self._lastScroll = 0
        self:SetVerticalScroll(0)
        self._suppressScrollNotify = false
    end

    function scroll:SetContentHeight(height)
        if inCombat() then
            return
        end
        content:SetHeight(math.max(1, height))
        local range = self:GetVerticalScrollRange() or 0
        if (self:GetVerticalScroll() or 0) > range then
            self._suppressScrollNotify = true
            self._lastScroll = range
            self:SetVerticalScroll(range)
            self._suppressScrollNotify = false
        end
        if self.UpdateScrollChildRect then
            pcall(self.UpdateScrollChildRect, self)
        end
    end

    function scroll:SyncWidth(fallback)
        local width = self:GetWidth() or 0
        if width <= 0 then
            width = fallback or 1
        end
        if self.templateScrollBar then
            width = math.max(1, width - 20)
        end
        if not inCombat() then
            content:SetWidth(width)
        end
        return width
    end

    return scroll
end

function W.CreatePool(create, reset)
    local pool = { create = create, reset = reset, free = {}, used = {} }
    function pool:Acquire()
        local item = table.remove(self.free) or self.create()
        if not item then return nil end
        self.used[#self.used + 1] = item
        if item.Show then item:Show() end
        return item
    end
    function pool:ReleaseAll()
        for index = #self.used, 1, -1 do
            local item = self.used[index]
            if item.Hide then item:Hide() end
            if self.reset then self.reset(item) end
            self.free[#self.free + 1] = item
            self.used[index] = nil
        end
    end
    function pool:Count() return #self.used end
    return pool
end

function W.CreateSectionHeader(parent, value)
    local boxed = theme.style == nil or theme.style.panelBoxes ~= false
    local header = boxed and W.TryCreateFrame("Frame", nil, parent, "BackdropTemplate")
        or W.TryCreateFrame("Frame", nil, parent)
    if not header then return nil end
    header:SetHeight(theme.sizes.header)
    header.title = W.CreateText(header, "small", theme.colors.gold)
    header.title:SetText(value or "")
    if header.title then
        header.title:SetPoint("TOPLEFT", header, "TOPLEFT", 0, -3)
        header.title:SetPoint("TOPRIGHT", header, "TOPRIGHT", -60, -3)
        if header.title.SetWordWrap then header.title:SetWordWrap(false) end
    end
    header.count = W.CreateText(header, "small", theme.colors.inkSoft)
    if header.count then header.count:SetPoint("TOPRIGHT", header, "TOPRIGHT", 0, -3); header.count:SetJustifyH("RIGHT") end
    header.line = header:CreateTexture(nil, "BACKGROUND")
    header.line:SetPoint("BOTTOMLEFT", header, "BOTTOMLEFT", 0, 0)
    header.line:SetPoint("BOTTOMRIGHT", header, "BOTTOMRIGHT", 0, 0)
    header.line:SetHeight(theme.textures.dividerHeight or 1)
    if theme.textures.divider then
        if header.line.SetTexture then pcall(header.line.SetTexture, header.line, theme.textures.divider) end
    elseif header.line.SetColorTexture then
        header.line:SetColorTexture(unpack(theme.colors.borderDim))
    end
    function header:SetData(title, count)
        if self.title then self.title:SetText(title or "") end
        if self.count then self.count:SetText(count == nil and "" or tostring(count)); if count == nil or count == "" then self.count:Hide() else self.count:Show() end end
        return theme.sizes.header
    end
    return header
end

function W.CreateListRow(parent)
    local style = theme.style or {}
    local boxed = style.panelBoxes ~= false
    local rowHeight = style.rowHeight or theme.sizes.row
    local iconOffset = style.rowIconOffset or 0
    local titleOffset = style.rowTitleOffset or -4
    local subtitleOffset = style.rowSubtitleOffset or -21
    local metaOnSubtitle = style.rowMetaOnSubtitle == true
    local row = boxed and W.TryCreateFrame("Button", nil, parent, "BackdropTemplate")
        or W.TryCreateFrame("Button", nil, parent)
    if not row then return nil end
    if row.SetSize then row:SetSize(280, rowHeight) end
    if row.RegisterForClicks then pcall(row.RegisterForClicks, row, "LeftButtonUp") end
    row.bg = row:CreateTexture(nil, "BACKGROUND")
    row.bg:SetAllPoints(row)
    row.bg:Hide()
    if theme.textures.rowHighlight and row.SetHighlightTexture then
        pcall(row.SetHighlightTexture, row, theme.textures.rowHighlight, "ADD")
        row.texturedHighlight = true
    end
    row.selectedBar = row:CreateTexture(nil, "ARTWORK")
    row.selectedBar:SetPoint("TOPLEFT", row, "TOPLEFT", 0, 0)
    row.selectedBar:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 0, 0)
    row.selectedBar:SetWidth(2)
    row.selectedBar:Hide()
    row.badge = boxed and W.TryCreateFrame("Frame", nil, row, "BackdropTemplate")
        or W.TryCreateFrame("Frame", nil, row)
    if row.badge then
        row.badge:SetSize(26, 26)
        row.badge:SetPoint("LEFT", row, "LEFT", iconOffset, 0)
        if boxed then W.SetBackdrop(row.badge, theme.colors.card, theme.colors.borderDim) end
        row.badge.text = W.CreateText(row.badge, "small", theme.colors.gold)
        row.badge.text:SetPoint("CENTER", row.badge, "CENTER", 0, 0)
        row.badge:Hide()
    end
    row.icon = row:CreateTexture(nil, "ARTWORK")
    row.icon:SetSize(theme.sizes.icon, theme.sizes.icon)
    row.icon:SetPoint("LEFT", row, "LEFT", iconOffset, 0)
    local textLeft = iconOffset + 36
    row.title = W.CreateText(row, "body", theme.colors.rowTitle)
    row.title:SetPoint("TOPLEFT", row, "TOPLEFT", textLeft, titleOffset)
    row.title:SetPoint("TOPRIGHT", row, "TOPRIGHT", -8, titleOffset)
    row.subtitle = W.CreateText(row, "small", theme.colors.inkSoft)
    row.subtitle:SetPoint("TOPLEFT", row, "TOPLEFT", textLeft, subtitleOffset)
    row.subtitle:SetPoint("TOPRIGHT", row, "TOPRIGHT", -8, subtitleOffset)
    row.meta = W.CreateText(row, "small", theme.colors.ink)
    if metaOnSubtitle then
        row.meta:SetPoint("TOPRIGHT", row, "TOPRIGHT", -6, subtitleOffset)
        row.meta:SetWidth(86)
    else
        row.meta:SetPoint("RIGHT", row, "RIGHT", -4, 0)
        row.meta:SetWidth(78)
    end
    row.meta:SetJustifyH("RIGHT")
    for _, line in ipairs({ row.title, row.subtitle, row.meta }) do line:SetWordWrap(false) end
    row.help = W.TryCreateFrame("Frame", nil, row)
    if row.help then
        row.help:SetSize(14, 14)
        row.help:SetPoint("RIGHT", row, "RIGHT", 0, 0)
        row.help:EnableMouse(true)
        row.help.icon = row.help:CreateTexture(nil, "ARTWORK")
        row.help.icon:SetAllPoints(row.help)
        if theme.textures.help and type(row.help.icon.SetTexture) == "function" then
            pcall(row.help.icon.SetTexture, row.help.icon, theme.textures.help)
        end
        row.help:SetScript("OnEnter", NS.Log:Wrap("UI:ListRowHelpEnter", function(self)
            if not inCombat() and self.tip then W.ShowTooltip(self, self.tip) end
        end))
        row.help:SetScript("OnLeave", NS.Log:Wrap("UI:ListRowHelpLeave", function()
            if not inCombat() then W.HideTooltip() end
        end))
        row.help:Hide()
    end
    local function updateBackground(self)
        if self.selected then
            self.bg:SetColorTexture(unpack(theme.colors.rowSelected))
            self.bg:Show()
            if theme.style == nil or theme.style.rowSelectedBar ~= false then
                self.selectedBar:SetColorTexture(unpack(theme.colors.gold))
                self.selectedBar:Show()
            else
                self.selectedBar:Hide()
            end
        elseif self.hovered then
            if self.texturedHighlight then
                self.bg:Hide()
            else
                self.bg:SetColorTexture(unpack(theme.colors.highlight))
                self.bg:Show()
            end
            self.selectedBar:Hide()
        else
            local stripe = self.alt and theme.colors.rowAltB or theme.colors.rowAltA
            if stripe and (stripe[4] or 1) > 0 then
                self.bg:SetColorTexture(unpack(stripe))
                self.bg:Show()
            else
                self.bg:Hide()
            end
            self.selectedBar:Hide()
        end
    end
    if row.SetScript then
        row:SetScript("OnEnter", NS.Log:Wrap("UI:ListRowEnter", function(self)
            if inCombat() then return end
            self.hovered = true
            updateBackground(self)
            -- Si algún nombre largo sigue recortándose, el tooltip lo muestra entero al pasar el ratón.
            if metaOnSubtitle and self.title and self.title.IsTruncated and self.title:IsTruncated()
                and self.data and self.data.title and self.data.title ~= "" then
                W.ShowTooltip(self, self.data.title)
            end
        end))
        row:SetScript("OnLeave", NS.Log:Wrap("UI:ListRowLeave", function(self)
            if not inCombat() then self.hovered = false; updateBackground(self); W.HideTooltip() end
        end))
        row:SetScript("OnClick", NS.Log:Wrap("UI:ListRowClick", function(self)
            if W.InsertSpellLink(self.data and self.data.spellID) then return end
            if not inCombat() and self.onClick then self.onClick(self) end
        end))
    end
    function row:SetData(data)
        if inCombat() then return self end
        data = type(data) == "table" and data or {}
        self.data = data
        local hasBadge = data.badge ~= nil and tostring(data.badge) ~= ""
        local hasMeta = data.meta ~= nil and tostring(data.meta) ~= ""
        local hasHelp = data.unconfirmed == true
        local left = iconOffset + (hasBadge and 66 or 36)
        local titleRight, subRight
        if metaOnSubtitle then
            -- El estado baja a la línea del subtítulo para liberar todo el ancho superior al nombre.
            titleRight = hasHelp and 20 or 6
            subRight = hasMeta and 96 or (hasHelp and 20 or 6)
        else
            local right = hasMeta and 86 or (hasHelp and 20 or 8)
            titleRight, subRight = right, right
        end
        self.title:ClearAllPoints()
        self.title:SetPoint("TOPLEFT", self, "TOPLEFT", left, titleOffset)
        self.title:SetPoint("TOPRIGHT", self, "TOPRIGHT", -titleRight, titleOffset)
        self.title:SetText(data.title or "")
        self.subtitle:ClearAllPoints()
        self.subtitle:SetPoint("TOPLEFT", self, "TOPLEFT", left, subtitleOffset)
        self.subtitle:SetPoint("TOPRIGHT", self, "TOPRIGHT", -subRight, subtitleOffset)
        self.subtitle:SetText(data.subtitle or "")
        if self.meta then self.meta:SetText(data.meta or "") end
        if self.badge then
            if hasBadge then self.badge.text:SetText(tostring(data.badge)); self.badge:Show() else self.badge:Hide() end
        end
        if self.help then
            self.help.tip = hasHelp and tostring(data.unconfirmedTip or "") or nil
            self.help:ClearAllPoints()
            self.help:SetPoint("RIGHT", self, "RIGHT", hasMeta and -82 or 0, 0)
            if hasHelp then self.help:Show() else self.help:Hide() end
        end
        if self.icon and data.icon then self.icon:SetTexture(data.icon); self.icon:Show() elseif self.icon then self.icon:Hide() end
        if self.meta then if data.meta and data.meta ~= "" then self.meta:Show() else self.meta:Hide() end end
        if self.title then self.title:SetTextColor(unpack(data.titleColor or (data.dim and theme.colors.unconfirmed or theme.colors.rowTitle))) end
        if self.subtitle then self.subtitle:SetTextColor(unpack(data.dim and theme.colors.unconfirmed or theme.colors.inkSoft)) end
        if self.meta then self.meta:SetTextColor(unpack(data.metaColor or (data.dim and theme.colors.unconfirmed or theme.colors.ink))) end
        self.selected = data.selected == true
        self.alt = data.alt == true
        updateBackground(self)
        return self
    end
    function row:SetSelected(value)
        if inCombat() then return self end
        self.selected = value == true
        updateBackground(self)
        return self
    end
    return row
end

function W.ShowTooltip(owner, value)
    if not GameTooltip or inCombat() then return end
    GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
    GameTooltip:SetText(value or "", unpack(theme.colors.tooltipText))
    GameTooltip:Show()
end

function W.HideTooltip()
    if GameTooltip and not inCombat() then GameTooltip:Hide() end
end

function W.CreateEmptyState(parent)
    local frame = W.TryCreateFrame("Frame", nil, parent)
    if not frame then return nil end
    frame.title = W.CreateText(frame, "title", theme.colors.gold)
    frame.body = W.CreateText(frame, "body", theme.colors.text)
    frame.hint = W.CreateText(frame, "small", theme.colors.textDim)
    if frame.title then frame.title:SetPoint("CENTER", frame, "CENTER", 0, 72); frame.title:SetWidth(560); frame.title:SetJustifyH("CENTER") end
    if frame.body then frame.body:SetPoint("TOP", frame.title, "BOTTOM", 0, -14); frame.body:SetWidth(560); frame.body:SetJustifyH("CENTER"); frame.body:SetSpacing(3) end
    if frame.hint then frame.hint:SetPoint("TOP", frame.body, "BOTTOM", 0, -16); frame.hint:SetWidth(560); frame.hint:SetJustifyH("CENTER") end
    frame.icon = frame:CreateTexture(nil, "ARTWORK")
    frame.icon:SetTexture(theme.mediaIcon)
    frame.icon:SetSize(48, 48)
    frame.icon:SetPoint("BOTTOM", frame.title, "TOP", 0, 16)
    function frame:SetData(title, body, hint)
        if self.title then self.title:SetText(title or "") end
        if self.body then self.body:SetText(body or "") end
        if self.hint then self.hint:SetText(hint or "") end
    end
    return frame
end
