-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.UP = 0
t1[0] = "UP"
self.DOWN = 1
t1[1] = "DOWN"

local t4 = {}
local self2 = setmetatable({}, {
    __index = t4
})

self2.PRESS = 0
t4[0] = "PRESS"
self2.RELEASE = 1
t4[1] = "RELEASE"

local self3 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "MoveMountEvent"
    end
})

self3.__index = self3

function self3.new(...) -- line: 32
    -- upvalues: self3 (copy)
    local self = setmetatable({}, self3)

    return self:constructor(...) or self
end

function self3.constructor(p1, p2, p3) -- line: 36
    p1.direction = p2
    p1.inputActionType = p3
end

return {
    MoveMountDirection = self,
    InputActionType = self2,
    MoveMountEvent = self3
}
