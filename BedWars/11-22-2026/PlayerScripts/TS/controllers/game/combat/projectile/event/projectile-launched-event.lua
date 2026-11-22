-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local CancellableEvent = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").CancellableEvent
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "ProjectileLaunchedEvent"
    end,
    __index = CancellableEvent
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5, p6, p7) -- line: 21
    -- upvalues: CancellableEvent (copy), StatusEffectUtil (copy)
    CancellableEvent.constructor(p1)
    p1.projectileType = p2
    p1.projectile = p3
    p1.launchVelocity = p4
    p1.origin = p5
    p1.shooter = p6
    p1.launchData = p7
    p1.statusEffects = {}

    if p6 and p6 ~= "__UNDEFINED_EVENT_PARAMETER" then
        p1.statusEffects = StatusEffectUtil:getAllActive(p6)
    end
end

function self.isLocalShooter(p8) -- line: 37
    -- upvalues: Players (copy)
    return p8.shooter ~= nil and p8.shooter == Players.LocalPlayer.Character
end

function self.getShooterHandItem(p9) -- line: 40
    -- upvalues: Players (copy), InventoryUtil (copy)
    if p9.shooter then
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p9.shooter)

        if PlayerFromCharacter then
            return InventoryUtil.getHandItem(PlayerFromCharacter)
        end
    end

    return nil
end

function self.hasStatusEffect(p10, p11) -- line: 50
    local v3

    for v4, v5 in p10.statusEffects do
        local _ = v4 - 1

        if v5.statusEffect == p11 == true then
            v3 = v5
            break
        end

        v3 = nil
    end

    return v3 ~= nil
end

function self.getActiveStatusEffects(p12) -- line: 66
    return p12.statusEffects
end

return {
    ProjectileLaunchedEvent = self
}
