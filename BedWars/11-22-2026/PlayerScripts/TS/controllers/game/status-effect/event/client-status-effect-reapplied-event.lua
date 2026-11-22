-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "ClientStatusEffectReappliedEvent"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 14
    p1.entityInstance = p2
    p1.statusEffect = p3
    p1.giver = p4
end

return {
    ClientStatusEffectReappliedEvent = self
}
