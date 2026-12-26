-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "RocketLauncherController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 24
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1, ...)
    p1.Name = "RocketLauncherController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.KnitStart(p2)
end

function self.onEnable(p3, p4, p5) -- line: 31
    -- upvalues: Players (copy), ProjectileSourceController (copy), AnimationType (copy), GameAnimationUtil (copy)
    ProjectileSourceController.onEnable(p3, p4, p5)
    p3:setupYield(function() -- line: 33
        -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v3 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.ROCKET_LAUNCHER_IDLE, {
            looped = true
        })

        return function() -- line: 37
            -- upvalues: v3 (copy)
            if v3 ~= nil then
                v3:Stop()
            end
        end
    end)
end

function self.onStartCharging(_) -- line: 45
end

function self.onStopCharging(_) -- line: 47
end

function self.onLaunch(p8) -- line: 49
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    task.spawn(function() -- line: 50
        -- upvalues: p8 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        p8.shootAnimation = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.ROCKET_LAUNCHER_SHOT, {
            looped = false
        })
    end)

    return true
end

function self.onStartReload(p9, p10) -- line: 57
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    if p9.shootAnimation and p9.shootAnimation.IsPlaying then
        p9.shootAnimation.Stopped:Wait()
    end

    if not p10() then
        return nil
    end

    local v4 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.ROCKET_LAUNCHER_RELOAD, {
        looped = false
    })

    p9.maid:GiveTask(function() -- line: 67
        -- upvalues: v4 (copy)
        if v4 ~= nil then
            v4:Stop()
        end
    end)
end

function self.isRelevantItem(_, p12) -- line: 74
    -- upvalues: ItemType (copy)
    return p12.itemType == ItemType.ROCKET_LAUNCHER
end

KnitClient.CreateController(self.new())

return nil
