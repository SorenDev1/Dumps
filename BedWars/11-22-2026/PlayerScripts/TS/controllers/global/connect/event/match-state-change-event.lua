-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "MatchStateChangeEvent"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 14
    p1.matchState = p2
    p1.startTime = p3
    p1.customMatch = p4
end

return {
    MatchStateChangeEvent = self
}
