-- https://lua.expert

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 6
        return "CancelEmoteClientEvent"
    end
})

self.__index = self

function self.new(...) -- line: 11
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 15
end

return {
    CancelEmoteClientEvent = self
}
