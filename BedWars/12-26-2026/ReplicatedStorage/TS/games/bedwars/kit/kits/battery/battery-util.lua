-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "BatteryUtil"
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

self.BATTERY_BLUE = Color3.fromRGB(95, 112, 207)
self.BATTERY_RED = Color3.fromRGB(172, 68, 76)
self.OVERLOAD_DURATION_SEC = 8
self.OVERLOAD_SPEED_MULT = 1.2
self.BATTERY_SHIELD = 14
self.BATTERY_DROP_COOLDOWN_SEC = 1
self.BATTERY_ACTIVATION_TIME_SEC = 0.75
self.BATTERY_LIFETIME_SEC = 30
self.OVERLOAD_DAMAGE_BOOST_ENABLED = false
self.OVERLOAD_DAMAGE_BOOST = 0.15
self.OVERLOAD_DAMAGE_REFLECT_ENABLED = true
self.OVERLOAD_DAMAGE_REFLECT_MULTIPLIER = 0.25

return {
    BatteryUtil = self
}
