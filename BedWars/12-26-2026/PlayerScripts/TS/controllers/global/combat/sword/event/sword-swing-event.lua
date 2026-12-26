-- https://lua.expert

local CancellableEvent = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").CancellableEvent
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "SwordSwingEvent"
    end,
    __index = CancellableEvent
})

self.__index = self

function self.new(...) -- line: 14
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5, p6) -- line: 18
    -- upvalues: CancellableEvent (copy)
    CancellableEvent.constructor(p1)
    p1.targetEntity = p2
    p1.swordType = p3
    p1.attackSpeed = p4
    p1.chargedAttack = p5
    p1.config = p6
end

function self.bufferAttack(p7, p8) -- line: 26
    local bufferTime = p7.bufferTime

    if bufferTime == 0 or bufferTime ~= bufferTime then
        bufferTime = false
    end

    if not bufferTime or p8 < p7.bufferTime then
        p7.bufferTime = p8
    end
end

return {
    SwordSwingEvent = self
}
