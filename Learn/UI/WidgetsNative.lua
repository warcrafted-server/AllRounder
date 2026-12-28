-- Sustituye al buscar y al desplegable de UI/Widgets.lua cuando el cliente trae sus plantillas nativas.
local ADDON, AR = ...
local NS = AR.Learn
local W = NS.UI.Widgets
local theme = NS.UI.Theme
local inCombat = NS.InCombat

local baseCreateSearchBox = W.CreateSearchBox
local baseCreateDropdown = W.CreateDropdown
local SEARCH_DELAY = 0.2

local function createNativeSearchBox(parent, placeholder, onChange)
    if theme.style and theme.style.underlineInputs == true then return nil end
    local box = W.TryCreateFrame("Frame", nil, parent, "BackdropTemplate")
        or W.TryCreateFrame("Frame", nil, parent)
    if not box then return nil end
    local edit = W.TryCreateFrame("EditBox", nil, box, "SearchBoxTemplate")
    if not edit or edit.learnTemplate ~= "SearchBoxTemplate" then return nil end
    if box.SetHeight then box:SetHeight(24) end
    box.editBox = edit
    edit:SetPoint("LEFT", box, "LEFT", 0, 0)
    edit:SetPoint("RIGHT", box, "RIGHT", 0, 0)
    if edit.SetHeight then edit:SetHeight(20) end
    if edit.Instructions then
        box.placeholder = edit.Instructions
    else
        box.placeholder = W.CreateText(edit, "small", theme.colors.textDim)
        box.placeholder:SetWordWrap(false)
        box.placeholder:SetPoint("LEFT", edit, "LEFT", 2, 0)
        box.placeholder:SetPoint("RIGHT", edit, "RIGHT", -2, 0)
    end
    box.placeholder:SetText(placeholder or "")
    if edit.SetAutoFocus then pcall(edit.SetAutoFocus, edit, false) end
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

    local function bind(script, module, handler)
        local wrapped = NS.Log:Wrap(module, handler)
        if type(edit.HookScript) == "function" then
            edit:HookScript(script, wrapped)
        elseif edit.SetScript then
            edit:SetScript(script, wrapped)
        end
    end
    bind("OnTextChanged", "UI:SearchText", function()
        refreshPlaceholder()
        schedule()
    end)
    bind("OnEscapePressed", "UI:SearchEscape", function(self)
        if self.ClearFocus then pcall(self.ClearFocus, self) end
    end)
    bind("OnEnterPressed", "UI:SearchEnter", function(self)
        if self.ClearFocus then pcall(self.ClearFocus, self) end
    end)
    bind("OnEditFocusGained", "UI:SearchFocus", function()
        if box.placeholder then box.placeholder:Hide() end
        if box.underline then box.underline:SetColorTexture(unpack(theme.colors.gold)) end
    end)
    bind("OnEditFocusLost", "UI:SearchBlur", function()
        refreshPlaceholder()
        if box.underline then box.underline:SetColorTexture(unpack(theme.colors.borderDim)) end
    end)
    return box
end

function W.CreateSearchBox(parent, placeholder, onChange)
    local box = createNativeSearchBox(parent, placeholder, onChange)
    if box then return box end
    return baseCreateSearchBox(parent, placeholder, onChange)
end

local function createNativeDropdown(parent, width, onSelect)
    if type(MenuUtil) ~= "table" then return nil end
    local ok, dropdown = pcall(function()
        local button = W.TryCreateFrame("DropdownButton", nil, parent, "WowStyle1DropdownTemplate")
        if not button or button.learnTemplate ~= "WowStyle1DropdownTemplate"
            or type(button.SetupMenu) ~= "function" then
            return nil
        end
        width = tonumber(width) or 150
        button:SetWidth(width)
        button.width = width
        button.options = {}
        button.value = nil
        button.open = false

        function button:GetValue() return self.value end

        function button:UpdateLabel()
            if type(self.GenerateMenu) == "function" then pcall(self.GenerateMenu, self) end
        end

        function button:Choose(option)
            if not option then return end
            self.value = option.value
            self:UpdateLabel()
            self:CloseList()
            if not inCombat() and type(onSelect) == "function" then onSelect(option.value, option.text) end
        end

        function button:SetOptions(options)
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
            self:SetupMenu(function(_, root)
                for _, option in ipairs(self.options) do
                    local optionValue = option.value
                    local text = option.text or tostring(optionValue or "")
                    root:CreateRadio(text,
                        function() return self.value == optionValue end,
                        function() self:Choose(option) end,
                        optionValue)
                end
            end)
            self:UpdateLabel()
            return self
        end

        function button:SetValue(value)
            self.value = value
            self:UpdateLabel()
            return self
        end

        function button:OpenList()
            if inCombat() or #self.options == 0 then return end
            if type(self.OpenMenu) == "function" then pcall(self.OpenMenu, self) end
            self.open = true
        end

        function button:CloseList()
            if type(self.CloseMenu) == "function" then pcall(self.CloseMenu, self) end
            self.open = false
        end

        function button:ToggleList()
            if self.open then self:CloseList() else self:OpenList() end
        end
        return button
    end)
    if ok then return dropdown end
    return nil
end

function W.CreateDropdown(parent, width, onSelect)
    local native = createNativeDropdown(parent, width, onSelect)
    if native then return native end
    return baseCreateDropdown(parent, width, onSelect)
end
