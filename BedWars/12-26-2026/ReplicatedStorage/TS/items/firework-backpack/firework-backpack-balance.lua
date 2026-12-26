-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "FireworkBackpackBalance"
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

self.COOLDOWN = 2
self.MAX_USES = 2
self.FLIGHT_DURATION = 1.7

return {
    FireworkBackpackBalance = self
}
