-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "ElkConstants"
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

self.ELK_ENERGY_REGEN_RATE = 0.1
self.ELK_ENERGY_IDLE_DECAY_RATE = 0.1
self.ELK_ENERGY_MOVE_DECAY_RATE = 0.2
self.ELK_ENERGY_CHARGE_DECAY_RATE = 0.2
self.ELK_MINIMUM_THRESHOLD = 0.1
self.ELK_ENERGY_CHARGE_COST = 0.5
self.ELK_SUMMON_SPEED_MULTIPLIER = 1.5
self.ELK_SUMMON_JUMP_MULTIPLIER = 1.6
self.CHARGE_ARMOR_MULTIPLIER = 0.4
self.DAMAGE_TO_SPEED_RATIO_BLOCK_HIT = 0.6
self.CHARGE_DURATION = 5
self.CHARGE_COOLDOWN = 17
self.CHARGE_REQUEST_COOLDOWN_TOLERANCE = 2

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.ENTITY_HIT = "entity_hit"
t4.entity_hit = "ENTITY_HIT"
self2.BLOCK_HIT = "block_hit"
t4.block_hit = "BLOCK_HIT"
self2.DEATH = "death"
t4.death = "DEATH"

return {
    ElkConstants = self,
    ElkChargeEndReason = self2
}
