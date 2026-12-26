-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "SwordPressUpEvent"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 14
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "SwordPressDownEvent"
    end
})

self2.__index = self2

function self2.new(...) -- line: 25
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(_) -- line: 29
end

return {
    SwordPressUpEvent = self,
    SwordPressDownEvent = self2
}
