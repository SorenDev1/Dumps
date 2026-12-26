-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "DebrisComponent"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_, p2) -- line: 14
    local DestroyAfter = p2:GetAttribute("DestroyAfter")

    if DestroyAfter == nil then
        DestroyAfter = 300
    end

    task.delay(DestroyAfter, function() -- line: 21
        -- upvalues: p2 (copy)
        p2:Destroy()
    end)
end

function self.Destroy(_) -- line: 25
end

self.Tag = "DebrisComponent"

return self
