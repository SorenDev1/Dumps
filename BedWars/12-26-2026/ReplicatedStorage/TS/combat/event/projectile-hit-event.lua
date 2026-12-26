-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local CancellableEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").CancellableEvent
local ProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-meta").ProjectileMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 9
        return "ProjectileHitEvent"
    end,
    __index = CancellableEvent
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16) -- line: 19
    -- upvalues: CancellableEvent (copy), ProjectileMeta (copy)
    CancellableEvent.constructor(p1)
    p1.shooter = p2
    p1.projectileType = p3
    p1.projectileModel = p4
    p1.projectileRefId = p5
    p1.source = p6
    p1.hitData = p7
    p1.hitEntity = p8
    p1.chargePercent = p9
    p1.projectileDamageMult = p10
    p1.launchData = p11
    p1.projectileKnockbackMult = p12
    p1.metadata = p13
    p1.damageExtra = p14
    p1.projectileIsReturning = p15
    p1.customAbilityId = p16
    p1.projectileMeta = ProjectileMeta[p3]
end

return {
    ProjectileHitEvent = self
}
