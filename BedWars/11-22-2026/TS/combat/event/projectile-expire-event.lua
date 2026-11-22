-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "ProjectileExpiredEvent"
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
    p1.projectileType = p3
    p1.projectileModel = p4
    p1.projectileRefId = p5
end

return {
    ProjectileExpiredEvent = self
}
