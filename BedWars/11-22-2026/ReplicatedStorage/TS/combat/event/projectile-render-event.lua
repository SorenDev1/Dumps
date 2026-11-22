-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "ProjectileRenderEvent"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5, p6) -- line: 14
    p1.projectile = p2
    p1.projectileMeta = p3
    p1.cframe = p4
    p1.totalTime = p5
    p1.deltaTime = p6
end

return {
    ProjectileRenderEvent = self
}
