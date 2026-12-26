-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "NumberSequenceBuilder"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 14
    p1.keypoints = {}
end

function self.addKeypoint(p2, p3, p4) -- line: 17
    table.insert(p2.keypoints, (NumberSequenceKeypoint.new(p3, p4)))

    return p2
end

function self.build(p5) -- line: 23
    if #p5.keypoints == 1 then
        return NumberSequence.new(p5.keypoints[1].Value)
    end

    return NumberSequence.new(p5.keypoints)
end

return {
    NumberSequenceBuilder = self
}
