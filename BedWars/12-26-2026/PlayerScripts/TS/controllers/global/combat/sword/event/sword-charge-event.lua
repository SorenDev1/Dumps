-- https://lua.expert

local CancellableEvent = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").CancellableEvent
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 9
        return "SwordChargeEvent"
    end,
    __index = CancellableEvent
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 19
    -- upvalues: CancellableEvent (copy)
    CancellableEvent.constructor(p1)
    p1.chargeState = p2
    p1.itemType = p3
    p1.refId = p4
end

return {
    SwordChargeEvent = self
}
