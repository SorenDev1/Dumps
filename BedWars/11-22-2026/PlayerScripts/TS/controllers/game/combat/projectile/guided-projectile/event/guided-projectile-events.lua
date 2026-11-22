-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "GuidedProjectileDetonateEvent"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 14
    p1.guidedProjectileType = p2
    p1.position = p3
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "GuidedProjectileRemovedEvent"
    end
})

self2.__index = self2

function self2.new(...) -- line: 27
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p4, p5, p6) -- line: 31
    p4.guidedProjectileType = p5
    p4.model = p6
end

local self3 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 39
        return "GuidedProjectileDisablingEvent"
    end
})

self3.__index = self3

function self3.new(...) -- line: 44
    -- upvalues: self3 (copy)
    local self = setmetatable({}, self3)

    return self:constructor(...) or self
end

function self3.constructor(p7, p8, p9) -- line: 48
    p7.guidedProjectileType = p8
    p7.model = p9
end

local self4 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 56
        return "GuidedProjectileEnablingEvent"
    end
})

self4.__index = self4

function self4.new(...) -- line: 61
    -- upvalues: self4 (copy)
    local self = setmetatable({}, self4)

    return self:constructor(...) or self
end

function self4.constructor(p10, p11, p12) -- line: 65
    p10.guidedProjectileType = p11
    p10.model = p12
end

return {
    GuidedProjectileDetonateEvent = self,
    GuidedProjectileRemovedEvent = self2,
    GuidedProjectileDisablingEvent = self3,
    GuidedProjectileEnablingEvent = self4
}
