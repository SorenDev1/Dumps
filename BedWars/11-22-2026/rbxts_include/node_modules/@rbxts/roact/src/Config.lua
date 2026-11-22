-- https://lua.expert

local t1 = {
    internalTypeChecks = false,
    typeChecks = false,
    elementTracing = false,
    propValidation = false
}
local t2 = {}

for v1 in pairs(t1) do
    table.insert(t2, v1)
end

local t3 = {}

function t3.new() -- line: 35
    -- upvalues: t1 (copy), t2 (copy), t3 (copy)
    local t4 = {}

    t4._currentConfig = setmetatable({}, {
        __index = function(_, p2) -- __index | line: 39
            -- upvalues: t2 (copy)
            local v2 = ("Invalid global configuration key %q. Valid configuration keys are: %s"):format(tostring(p2), table.concat(t2, ", "))

            error(v2, 3)
        end
    })

    t4.set = function(...) -- line: 52
        -- upvalues: t4 (copy), t3 (copy)
        return t3.set(t4, ...)
    end

    t4.get = function(...) -- line: 56
        -- upvalues: t4 (copy), t3 (copy)
        return t3.get(t4, ...)
    end

    t4.scoped = function(...) -- line: 60
        -- upvalues: t4 (copy), t3 (copy)
        return t3.scoped(t4, ...)
    end

    t4.set(t1)

    return t4
end

function t3.set(p3, p4) -- line: 69
    -- upvalues: t1 (copy), t2 (copy)
    for v3, v4 in pairs(p4) do
        if t1[v3] == nil then
            local v5 = ("Invalid global configuration key %q (type %s). Valid configuration keys are: %s"):format(tostring(v3), typeof(v3), table.concat(t2, ", "))

            error(v5, 3)
        end

        if typeof(v4) ~= "boolean" then
            local v6 = ("Invalid value %q (type %s) for global configuration key %q. Valid values are: true, false"):format(tostring(v4), typeof(v4), (tostring(v3)))

            error(v6, 3)
        end

        p3._currentConfig[v3] = v4
    end
end

function t3.get(p5) -- line: 96
    return p5._currentConfig
end

function t3.scoped(p6, p7, p8) -- line: 100
    local t7 = {}

    for v7, v8 in pairs(p6._currentConfig) do
        t7[v7] = v8
    end

    p6.set(p7)

    local ok, result = pcall(p8)

    p6.set(t7)
    assert(ok, result)
end

return t3
