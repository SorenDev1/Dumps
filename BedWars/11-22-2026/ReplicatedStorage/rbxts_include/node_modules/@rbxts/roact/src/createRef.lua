-- https://lua.expert

local Binding = require(script.Parent.Binding)

local function createRef() -- line: 7
    -- upvalues: Binding (copy)
    local v1 = Binding.create(nil)
    local t1 = {}

    setmetatable(t1, {
        __index = function(_, p2) -- __index | line: 16
            -- upvalues: v1 (copy)
            if p2 == "current" then
                return v1:getValue()
            end

            return v1[p2]
        end,
        __newindex = function(_, p4, p5) -- __newindex | line: 23
            -- upvalues: v1 (copy)
            if p4 == "current" then
                error("Cannot assign to the 'current' property of refs", 2)
            end

            v1[p4] = p5
        end,
        __tostring = function(_) -- __tostring | line: 30
            -- upvalues: v1 (copy)
            return ("RoactRef(%s)"):format((tostring(v1:getValue())))
        end
    })

    return t1
end

return createRef
