-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "StartBedBreakEffectPreview"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5, p6) -- line: 14
    p1.effectType = p2
    p1.player = p3
    p1.cframe = p4
    p1.teamId = p5
    p1.centerBedPosition = p6
end

return {
    StartBedBreakEffectPreview = self
}
