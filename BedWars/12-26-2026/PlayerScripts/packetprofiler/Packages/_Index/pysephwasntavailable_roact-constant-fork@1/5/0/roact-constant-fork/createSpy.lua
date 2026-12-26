-- https://lua.expert

local assertDeepEqual = require(script.Parent.assertDeepEqual)

local function createSpy(p1) -- line: 11
    -- upvalues: assertDeepEqual (copy)
    local t1 = {
        callCount = 0,
        values = {},
        valuesLength = 0
    }

    t1.value = function(...) -- line: 16
        -- upvalues: p1 (copy), t1 (copy)
        t1.callCount += 1
        t1.values = { ... }
        t1.valuesLength = select("#", ...)

        if p1 == nil then
            return nil
        end

        return p1(...)
    end

    t1.assertCalledWith = function(_, ...) -- line: 27
        -- upvalues: t1 (copy)
        local v1 = select("#", ...)

        if t1.valuesLength ~= v1 then
            error(("Expected %d arguments, but was called with %d arguments"):format(t1.valuesLength, v1), 2)
        end

        for i = 1, v1 do
            local v2 = select(i, ...)

            assert(t1.values[i] == v2, "value differs")
        end
    end

    t1.assertCalledWithDeepEqual = function(_, ...) -- line: 41
        -- upvalues: t1 (copy), assertDeepEqual (copy)
        local v4 = select("#", ...)

        if t1.valuesLength ~= v4 then
            error(("Expected %d arguments, but was called with %d arguments"):format(t1.valuesLength, v4), 2)
        end

        for i = 1, v4 do
            local v5 = select(i, ...)

            assertDeepEqual(t1.values[i], v5)
        end
    end

    t1.captureValues = function(_, ...) -- line: 55
        -- upvalues: t1 (copy)
        local v6 = select("#", ...)
        local t2 = {}

        assert(t1.valuesLength == v6, "length of expected values differs from stored values")

        for i = 1, v6 do
            t2[select(i, ...)] = t1.values[i]
        end

        return t2
    end

    setmetatable(t1, {
        __index = function(_, p6) -- __index | line: 70
            error(("%q is not a valid member of spy"):format(p6))
        end
    })

    return t1
end

return createSpy
