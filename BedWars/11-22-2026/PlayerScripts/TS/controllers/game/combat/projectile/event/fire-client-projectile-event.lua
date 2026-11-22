-- https://lua.expert

local CancellableEvent = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").CancellableEvent
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 8
        return "FireClientProjectileEvent"
    end,
    __index = CancellableEvent
})

self.__index = self

function self.new(...) -- line: 14
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5, p6, p7, p8, p9) -- line: 18
    -- upvalues: CancellableEvent (copy)
    CancellableEvent.constructor(p1)
    p1.projectileSource = p2
    p1.ammoType = p3
    p1.projectileType = p4
    p1.positionFrom = p5
    p1.projectileRefId = p6
    p1.initialVelocity = p7
    p1.launchData = p8
    p1.config = p9
end

return {
    FireClientProjectileEvent = self
}
