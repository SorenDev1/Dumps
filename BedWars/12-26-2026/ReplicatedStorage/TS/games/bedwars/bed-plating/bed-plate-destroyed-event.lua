-- https://lua.expert

local CancellableEvent = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").CancellableEvent
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "BedPlateDestroyedEvent"
    end,
    __index = CancellableEvent
})

self.__index = self

function self.new(...) -- line: 14
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5) -- line: 18
    -- upvalues: CancellableEvent (copy)
    CancellableEvent.constructor(p1)
    p1.destroyer = p2
    p1.bed = p3
    p1.blockData = p4
    p1.diamondRewardAmount = p5
end

return {
    BedPlateDestroyedEvent = self
}
