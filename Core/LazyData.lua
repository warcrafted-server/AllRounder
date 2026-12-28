local ADDON, AR = ...

-- Tablas grandes generadas como texto: cada registro se convierte al pedirlo.
local vistas = setmetatable({}, { __mode = "k" })

function AR.LazyTable(raw)
    raw = raw or {}
    local cache = setmetatable({}, { __mode = "v" })
    local vista = setmetatable({}, {
        __index = function(_, clave)
            local valor = cache[clave]
            if valor ~= nil then return valor end
            valor = raw[clave]
            if valor == nil then return nil end
            if type(valor) == "string" then
                local chunk = loadstring("return " .. valor)
                if not chunk then return nil end
                setfenv(chunk, {})
                valor = chunk()
            end
            cache[clave] = valor
            return valor
        end,
        __newindex = function(_, clave, valor)
            cache[clave] = nil
            raw[clave] = valor
        end,
    })
    vistas[vista] = raw
    return vista
end

function AR.DataPairs(tabla)
    local raw = tabla ~= nil and vistas[tabla] or nil
    if not raw then return pairs(tabla) end
    return function(_, clave)
        local k = next(raw, clave)
        if k == nil then return nil end
        return k, tabla[k]
    end, tabla, nil
end
