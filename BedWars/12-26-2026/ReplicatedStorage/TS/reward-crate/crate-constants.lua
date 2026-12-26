-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "CrateConstants"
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

self.CRATE_OPEN_DECAY_SECONDS = 10
self.CRATE_MAX_ACTIVATION_DISTANCE = 10
self.CRATE_ALTAR_ACTIVE_MAX_SECONDS = 20
self.CRATE_UPGRADE_USAGE_COST = 3000

return {
    CrateConstants = self
}
