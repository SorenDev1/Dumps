-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "EntityEquipArmorVisualsEvent"
    end
})

self.__index = self

function self.new(...) -- line: 10
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 14
    p1.entity = p2
    p1.item = p3
    p1.armorSlot = p4
end

return {
    EntityEquipArmorVisualsEvent = self
}
