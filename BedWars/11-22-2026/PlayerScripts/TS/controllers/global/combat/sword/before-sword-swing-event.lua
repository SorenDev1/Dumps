-- https://lua.expert

local CancellableEvent = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").CancellableEvent
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "BeforeSwordSwingEvent"
    end,
    __index = CancellableEvent
})

self.__index = self

function self.new(...) -- line: 14
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 18
    -- upvalues: CancellableEvent (copy)
    CancellableEvent.constructor(p1)
    p1.swordType = p2
    p1.weaponMetaClone = p3
end

function self.bufferAttack(p4, p5) -- line: 23
    local bufferTime = p4.bufferTime

    if bufferTime == 0 or bufferTime ~= bufferTime then
        bufferTime = false
    end

    if not bufferTime or p5 < p4.bufferTime then
        p4.bufferTime = p5
    end
end

return {
    BeforeSwordSwingEvent = self
}
