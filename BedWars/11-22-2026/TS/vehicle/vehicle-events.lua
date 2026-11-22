-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "MountVehicleEvent"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 14
    p1.vehicle = p2
    p1.player = p3
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "DismountVehicleEvent"
    end
})

self2.__index = self2

function self2.new(...) -- line: 27
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p4, p5, p6) -- line: 31
    p4.vehicle = p5
    p4.player = p6
end

return {
    MountVehicleEvent = self,
    DismountVehicleEvent = self2
}
