-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "StickyFireworkConstants"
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

self.TIME_TO_LAUNCH_SEC = 0.2
self.LAUNCH_DURATION_SEC = 1.5
self.FIREWORK_VERTICAL_FORCE = 280

return {
    StickyFireworkConstants = self
}
