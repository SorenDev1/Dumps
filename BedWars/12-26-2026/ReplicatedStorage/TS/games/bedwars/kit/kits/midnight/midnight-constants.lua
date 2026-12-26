-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "MidnightConstants"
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

self.MIDNIGHT_DURATION = 12
self.MIDNIGHT_SPEED_BOOST = 1.1
self.MIDNIGHT_PERSONAL_ARMOR_DEBUFF = 0.1
self.MIDNIGHT_DAMAGE_SCALE_PER_ATTACK = 0.3
self.MIDNIGHT_ARMOR_PIERCING_SCALE_PER_ATTACK = 0.15
self.MIDNIGHT_NUM_ATTACKS_TO_MAX_SCALING = 5
self.MIDNIGHT_PROGRESS_TIMEOUT_SECONDS = 10

return {
    MidnightConstants = self
}
