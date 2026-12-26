-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "GumdropLaunchPadConstants"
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

self.NON_FRIENDLY_BREAK_SPEED = 0.2
self.SIDE_LAUNCH_UPWARD = 0.5
self.SIDE_LAUNCH_HORIZONTAL = 0.85
self.SHIELD_CHAIN = {
    20, 12, 6, 3
}
self.SHIELD_DURATION = 5
self.SHIELD_COOLDOWN = 10

return {
    GumdropLaunchPadConstants = self
}
