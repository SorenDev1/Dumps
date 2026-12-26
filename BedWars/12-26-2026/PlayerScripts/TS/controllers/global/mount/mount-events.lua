-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "GenericMountMounted"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5) -- line: 14
    p1.player = p2
    p1.mountType = p3
    p1.model = p4
    p1.character = p5
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "GenericMountDismounted"
    end
})

self2.__index = self2

function self2.new(...) -- line: 29
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p6, p7, p8) -- line: 33
    p6.player = p7
    p6.mountType = p8
end

return {
    GenericMountMounted = self,
    GenericMountDismounted = self2
}
