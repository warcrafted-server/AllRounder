local mock = dofile("tests/learn/wowmock.lua")
local NS = mock.loadAddon("AllRounder")
mock.event("ADDON_LOADED", "AllRounder")
local W = NS.UI.Widgets

local parent = CreateFrame("Frame")

-- Buscador nativo: plantilla SearchBoxTemplate con texto guía en Instructions y HookScript.
local savedCreateFrame = CreateFrame
local templateTextCalls = 0
CreateFrame = function(kind, name, parentFrame, template)
    local frame = savedCreateFrame(kind, name, parentFrame, template)
    if template == "SearchBoxTemplate" then
        frame.Instructions = savedCreateFrame("FontString", nil, frame)
        frame:SetScript("OnTextChanged", function() templateTextCalls = templateTextCalls + 1 end)
    end
    return frame
end
local nativeSeen = {}
local nativeBox = assert(W.CreateSearchBox(parent, "Buscar nativo", function(value) nativeSeen[#nativeSeen + 1] = value end))
CreateFrame = savedCreateFrame
assert(nativeBox.editBox.learnTemplate == "SearchBoxTemplate")
assert(nativeBox.backdrop == nil and nativeBox.editBox.height == 20)
assert(nativeBox.placeholder == nativeBox.editBox.Instructions)
assert(nativeBox.placeholder.text == "Buscar nativo")
nativeBox:SetValue("x")
assert(nativeBox:GetValue() == "x" and nativeBox.placeholder.shown == false)
nativeBox:SetValue("")
assert(nativeBox.placeholder.shown == true)
nativeBox.editBox:SetText("re")
nativeBox.editBox:RunScript("OnTextChanged", "re")
assert(templateTextCalls == 1 and #nativeSeen == 0)
mock.flushTimers()
assert(#nativeSeen == 1 and nativeSeen[1] == "re")

-- Desplegable nativo: MenuUtil y WowStyle1DropdownTemplate con SetupMenu y GenerateMenu.
local savedMenuUtil = MenuUtil
local setupCalls, generateCalls, openCalls, closeCalls = 0, 0, 0, 0
CreateFrame = function(kind, name, parentFrame, template)
    local frame = savedCreateFrame(kind, name, parentFrame, template)
    if kind == "DropdownButton" and template == "WowStyle1DropdownTemplate" then
        function frame:SetupMenu(generator)
            setupCalls = setupCalls + 1
            self.menuGenerator = generator
        end
        function frame:GenerateMenu()
            generateCalls = generateCalls + 1
            if not self.menuGenerator then return end
            local items = {}
            local root = {}
            function root:CreateRadio(text, isSelected, setSelected, value)
                local item = { text = text, isSelected = isSelected, setSelected = setSelected, value = value }
                items[#items + 1] = item
                return item
            end
            self.menuGenerator(self, root)
            self.menuItems = items
        end
        function frame:OpenMenu() openCalls = openCalls + 1 end
        function frame:CloseMenu() closeCalls = closeCalls + 1 end
    end
    return frame
end
MenuUtil = {}
local nativeChoices = {}
local nativeDropdown = assert(W.CreateDropdown(parent, 180, function(value, text)
    nativeChoices[#nativeChoices + 1] = { value = value, text = text }
end))
CreateFrame = savedCreateFrame
assert(nativeDropdown.learnTemplate == "WowStyle1DropdownTemplate")
assert(nativeDropdown.width == 180 and nativeDropdown.open == false)
nativeDropdown:SetOptions({ { "all", "Todas" }, { value = "mining", text = "Minería" } })
assert(setupCalls == 1 and generateCalls >= 1)
assert(#nativeDropdown.menuItems == 2 and nativeDropdown.menuItems[1].text == "Todas" and nativeDropdown.menuItems[1].value == "all")
assert(nativeDropdown:GetValue() == "all")
assert(nativeDropdown.menuItems[1].isSelected() == true and nativeDropdown.menuItems[2].isSelected() == false)
nativeDropdown.menuItems[2].setSelected()
assert(nativeChoices[1].value == "mining" and nativeChoices[1].text == "Minería")
assert(nativeDropdown:GetValue() == "mining")
local beforeGenerate = generateCalls
nativeDropdown:SetValue("all")
assert(nativeDropdown:GetValue() == "all" and generateCalls > beforeGenerate)
assert(nativeDropdown.menuItems[1].isSelected() == true and nativeDropdown.menuItems[2].isSelected() == false)
nativeDropdown:OpenList()
assert(nativeDropdown.open == true and openCalls == 1)
nativeDropdown:ToggleList()
assert(nativeDropdown.open == false and closeCalls == 2)
nativeDropdown:ToggleList()
assert(nativeDropdown.open == true and openCalls == 2)
nativeDropdown:CloseList()
assert(nativeDropdown.open == false and closeCalls == 3)
MenuUtil = savedMenuUtil
