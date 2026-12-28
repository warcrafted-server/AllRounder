-- Opciones del juego simuladas: `mock.options` guarda cada fila por su variable y cada botón por su texto.
return function(mock)
    mock.options = { rows = {}, buttons = {}, pages = {}, names = {}, headers = {} }
    MinimalSliderWithSteppersMixin = { Label = { Right = 1 } }
    function CreateSettingsListSectionHeaderInitializer(name)
        assert(type(name) == "string")
        mock.options.headers[#mock.options.headers + 1] = name
        return {}
    end
    function CreateSettingsButtonInitializer(name, text, click, tip)
        assert(type(name) == "string" and type(text) == "string" and type(click) == "function")
        assert(tip == nil or type(tip) == "string")
        mock.options.names[#mock.options.names + 1] = name
        mock.options.buttons[name .. "|" .. text] = click
        return {}
    end
    local function row(_, setting, tip)
        assert(tip == nil or type(tip) == "string", setting.variable)
        mock.options.names[#mock.options.names + 1] = setting.name
        mock.options.rows[setting.variable] = setting
        return {}
    end
    local function page(name)
        mock.options.pages[#mock.options.pages + 1] = name
        return { GetID = function() return name end }, { AddInitializer = function(_, entry) assert(entry) end }
    end
    Settings = {
        RegisterVerticalLayoutCategory = page,
        RegisterVerticalLayoutSubcategory = function(parent, name) assert(parent) return page(name) end,
        RegisterProxySetting = function(_, variable, kind, name, default, get, set)
            assert(type(get()) == kind and type(default) == kind and type(name) == "string", variable)
            return { variable = variable, name = name, get = get, set = set }
        end,
        CreateCheckbox = row,
        CreateSlider = function(category, setting, options, tip) assert(options) return row(category, setting, tip) end,
        CreateSliderOptions = function(low, high, step)
            assert(low < high and step > 0)
            return { SetLabelFormatter = function(_, _, text) assert(type(text(low)) == "string" and type(text(high)) == "string") end }
        end,
        CreateDropdown = function(category, setting, options, tip) assert(#options() > 1) return row(category, setting, tip) end,
        CreateControlTextContainer = function()
            local data = {}
            return { Add = function(_, value, text) assert(text) data[#data + 1] = value end, GetData = function() return data end }
        end,
        RegisterAddOnCategory = function() mock.options.registered = true end,
        OpenToCategory = function(id) mock.options.opened = id end,
    }
end
