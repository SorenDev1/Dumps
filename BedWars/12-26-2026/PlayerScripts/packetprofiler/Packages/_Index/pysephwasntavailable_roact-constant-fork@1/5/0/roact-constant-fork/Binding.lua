-- https://lua.expert

local createSignal = require(script.Parent.createSignal)
local Symbol = require(script.Parent.Symbol)
local Type = require(script.Parent.Type)
local v1 = require(script.Parent.GlobalConfig).get()
local BindingImpl = Symbol.named("BindingImpl")
local t1 = {}
local t3 = {
    __index = {
        getValue = function(p1) -- getValue | line: 13
            -- upvalues: t1 (copy)
            return t1.getValue(p1)
        end,
        map = function(p2, p3) -- map | line: 17
            -- upvalues: t1 (copy)
            return t1.map(p2, p3)
        end
    },
    __tostring = function(p4) -- __tostring | line: 23
        return string.format("RoactBinding(%s)", (tostring(p4:getValue())))
    end
}

function t1.update(p5, p6) -- line: 28
    -- upvalues: BindingImpl (copy)
    return p5[BindingImpl].update(p6)
end

function t1.subscribe(p7, p8) -- line: 32
    -- upvalues: BindingImpl (copy)
    return p7[BindingImpl].subscribe(p8)
end

function t1.getValue(p9) -- line: 36
    -- upvalues: BindingImpl (copy)
    return p9[BindingImpl].getValue()
end

function t1.create(p10) -- line: 40
    -- upvalues: createSignal (copy), Type (copy), BindingImpl (copy), t3 (copy)
    local t4 = {
        value = p10,
        changeSignal = createSignal()
    }

    function t4.subscribe(p11) -- line: 46
        -- upvalues: t4 (copy)
        return t4.changeSignal:subscribe(p11)
    end

    function t4.update(p12) -- line: 50
        -- upvalues: t4 (copy)
        t4.value = p12
        t4.changeSignal:fire(p12)
    end

    function t4.getValue() -- line: 55
        -- upvalues: t4 (copy)
        return t4.value
    end

    return setmetatable({
        [Type] = Type.Binding,
        [BindingImpl] = t4
    }, t3), t4.update
end

function t1.map(p13, p14) -- line: 65
    -- upvalues: Type (copy), v1 (copy), BindingImpl (copy), t1 (copy), t3 (copy)
    if v1.typeChecks then
        assert(Type.of(p13) == Type.Binding, "Expected arg #1 to be a binding")
        assert(typeof(p14) == "function", "Expected arg #1 to be a function")
    end

    local t6 = {
        subscribe = function(p15) -- subscribe | line: 73
            -- upvalues: p13 (copy), p14 (copy), t1 (copy)
            return t1.subscribe(p13, function(p16) -- line: 74
                -- upvalues: p15 (copy), p14 (copy)
                p15(p14(p16))
            end)
        end,
        update = function(_) -- update | line: 79
            error("Bindings created by Binding:map(fn) cannot be updated directly", 2)
        end,
        getValue = function() -- getValue | line: 83
            -- upvalues: p13 (copy), p14 (copy)
            return p14(p13:getValue())
        end
    }

    return (setmetatable({
        [Type] = Type.Binding,
        [BindingImpl] = t6
    }, t3))
end

function t1.join(p18) -- line: 93
    -- upvalues: Type (copy), v1 (copy), BindingImpl (copy), t1 (copy), t3 (copy)
    if v1.typeChecks then
        assert(typeof(p18) == "table", "Expected arg #1 to be of type table")

        for v5, v6 in pairs(p18) do
            if Type.of(v6) ~= Type.Binding then
                local v7 = ("Expected arg #1 to contain only bindings, but key %q had a non-binding value"):format((tostring(v5)))

                error(v7, 2)
            end
        end
    end

    local t8 = {}

    local function getValue() -- line: 109
        -- upvalues: p18 (copy)
        local t9 = {}

        for v8, v9 in pairs(p18) do
            t9[v8] = v9:getValue()
        end

        return t9
    end

    function t8.subscribe(p19) -- line: 119
        -- upvalues: p18 (copy), getValue (copy), t1 (copy)
        local t10 = {}
        local t11 = t10

        for v10, v11 in pairs(p18) do
            t10[v10] = t1.subscribe(v11, function(_) -- line: 123
                -- upvalues: p19 (copy), getValue (copy)
                p19((getValue()))
            end)
        end

        return function() -- line: 128
            -- upvalues: t11 (ref)
            if t11 == nil then
                return
            end

            for _, v12 in pairs(t11) do
                v12()
            end

            t11 = nil
        end
    end

    function t8.update(_) -- line: 141
        error("Bindings created by joinBindings(...) cannot be updated directly", 2)
    end

    function t8.getValue() -- line: 145
        -- upvalues: getValue (copy)
        return (getValue())
    end

    return (setmetatable({
        [Type] = Type.Binding,
        [BindingImpl] = t8
    }, t3))
end

return t1
