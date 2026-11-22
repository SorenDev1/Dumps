-- https://lua.expert

local ProjectileMeta = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-meta").ProjectileMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "ProjectileHandler"
    end
})

self.__index = self

function self.new(...) -- line: 12
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13) -- line: 16
    local v3 = if p7 == nil then Vector3.new(0, 2, 0) else p7
    local v4 = if p8 == nil then 0 else p8

    p1.gravityMultiplier = p2
    p1.velocityMultiplier = p3
    p1.projectile = p4
    p1.inputInfo = p5
    p1.targetPoint = p6
    p1.fromPositionOffset = v3
    p1.drawDurationSeconds = v4
    p1.lockedAimPoint = p9
    p1.targetingId = p10
    p1.startAtCenterOfCamera = p11
    p1.projectileSourceController = p12
    p1.player = p13
end

function self.getProjectileMeta(p14) -- line: 36
    -- upvalues: ProjectileMeta (copy)
    return ProjectileMeta[p14.projectile]
end

return {
    ProjectileHandler = self
}
