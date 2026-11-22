-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "DragonSlayerConstants"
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

self.MAX_STACKS = 3
self.STACK_DECAY_SEC = 12
self.PUNCH_SCALING = {
    {
        maxDistanceStuds = 8,
        wallDamage = 10,
        openFieldDamage = 5,
        cooldownSec = 4
    },
    {
        maxDistanceStuds = 14,
        wallDamage = 20,
        openFieldDamage = 8,
        cooldownSec = 5
    },
    {
        maxDistanceStuds = 20,
        wallDamage = 30,
        openFieldDamage = 10,
        cooldownSec = 6
    }
}
self.PUNCH_SPLASH_DAMAGE = 6
self.PUNCH_ANIMATION_SPEED = 2.5
self.PUNCH_IMPACT_DELAY_SEC = 0.13333333333333333
self.PUNCH_MOVEMENT_LOCK_SEC = 0.18
self.PUNCH_SPEED_STUD_PER_SEC = 180
self.VICTIM_COOLDOWN_SEC = 8
self.KALIYAH_PUNCHED_MAX_STUDS = 20
self.KALIYAH_FIRE_EXPLOSION_RADIUS_STUDS = 21

return {
    DragonSlayerConstants = self
}
