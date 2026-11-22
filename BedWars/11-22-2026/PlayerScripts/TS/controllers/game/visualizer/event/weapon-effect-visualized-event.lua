-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "WeaponEffectVisualizedEvent"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5) -- line: 14
    p1.visualizerMaid = p2
    p1.fromEntity = p3
    p1.effect = p4
    p1.handItem = p5
end

return {
    WeaponEffectVisualizedEvent = self
}
