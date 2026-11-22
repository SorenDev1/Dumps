-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 5
        return "HalloweenStageConfig"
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

self.STAGE1_CRYSTAL_AMOUNT = 6
self.STAGE1_GUARD_ALERTED_ATTRIBUTE = "GuardAlerted"
self.STAGE2_CRYSTAL_AMOUNT = 100

return {
    HalloweenStageConfig = self
}
