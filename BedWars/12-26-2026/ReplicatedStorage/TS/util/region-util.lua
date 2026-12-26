-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "RegionUtil"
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

function self.createRegion3(_, p3, p4) -- line: 16
    local v6 = Vector3.new(math.min(p3.X, p4.X), math.min(p3.Y, p4.Y), (math.min(p3.Z, p4.Z)))
    local v10 = Vector3.new(math.max(p3.X, p4.X), math.max(p3.Y, p4.Y), (math.max(p3.Z, p4.Z)))

    return Region3.new(v6, v10)
end

return {
    RegionUtil = self
}
