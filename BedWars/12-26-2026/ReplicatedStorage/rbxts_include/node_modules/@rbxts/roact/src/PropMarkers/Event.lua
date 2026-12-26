-- https://lua.expert

local Type = require(script.Parent.Parent.Type)
local t1 = {}
local t2 = {
    __tostring = function(p1) -- __tostring | line: 21
        return ("RoactHostEvent(%s)"):format(p1.name)
    end
}

setmetatable(t1, {
    __index = function(_, p3) -- __index | line: 27
        -- upvalues: Type (copy), t1 (copy), t2 (copy)
        local t4 = {
            [Type] = Type.HostEvent,
            name = p3
        }

        setmetatable(t4, t2)
        t1[p3] = t4

        return t4
    end
})

return t1
