-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "BedDamagedEvent"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5) -- line: 14
    p1.teamId = p2
    p1.bedHealth = p3
    p1.platingHealth = p4
    p1.platingDamaged = p5
end

return {
    BedDamagedEvent = self
}
