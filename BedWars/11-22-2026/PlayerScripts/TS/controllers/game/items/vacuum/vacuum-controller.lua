-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local EctoplasmAmount = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").EctoplasmAmount
local GompyConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit", "gompy", "gompy-constants").GompyConstants
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "VacuumController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: Maid (copy), ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1)
    p1.Name = "VacuumController"
    p1.guiMaid = Maid.new()
    p1.chargeMaid = Maid.new()
end

function self.isRelevantItem(_, p3) -- line: 35
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.VACUUM
end

function self.onEnable(p4, p5, p6) -- line: 38
    -- upvalues: KnitClient (copy), Players (copy), ProjectileSourceController (copy), AnimationType (copy), GameAnimationUtil (copy), GompyConstants (copy)
    ProjectileSourceController.onEnable(p4, p5, p6)
    p4:setupYield(function() -- line: 40
        -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v3 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.VACUUM_IDLE, {
            looped = true
        })

        return function() -- line: 44
            -- upvalues: v3 (copy)
            if v3 ~= nil then
                v3:Stop()
            end
        end
    end)
    p4.chargeMaid:GiveTask(p4.drawDurationUpdateSignal:Connect(function(p7) -- line: 51
        -- upvalues: KnitClient (copy), GompyConstants (copy)
        KnitClient.Controllers.EctoplasmUiController:updateEctoplasmConsuming((math.clamp(GompyConstants.maxEctoplasmConsumed * p7 / GompyConstants.maxVacuumChargeSeconds, GompyConstants.minEctoplasmConsumed, GompyConstants.maxEctoplasmConsumed)))
    end))
end

function self.onDisable(p8) -- line: 55
    -- upvalues: ProjectileSourceController (copy)
    local captureMaid = p8.captureMaid

    p8.captureMaid = nil

    if captureMaid ~= nil then
        captureMaid:DoCleaning()
    end

    ProjectileSourceController.onDisable(p8)
    p8.guiMaid:DoCleaning()
    p8.chargeMaid:DoCleaning()
end

function self.beginGhostCapture(p9) -- line: 66
    -- upvalues: Maid (copy), Players (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy)
    local Character = Players.LocalPlayer.Character

    if not (p9:isEnabled() and Character) then
        return nil
    end

    local captureMaid = p9.captureMaid

    if captureMaid ~= nil then
        captureMaid:DoCleaning()
    end

    local v5 = Maid.new()

    p9.captureMaid = v5

    return function() -- line: 83
        -- upvalues: p9 (copy), Character (copy), v5 (copy), Players (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy)
        if p9.captureMaid ~= v5 then
            return nil
        end

        if p9:isEnabled() and Players.LocalPlayer.Character == Character then
            local v6 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.VACUUM_GHOST_CAPTURED, {
                looped = false
            })

            if v6 then
                v5:GiveTask(function() -- line: 98
                    -- upvalues: v6 (copy)
                    if v6.IsPlaying then
                        v6:Stop(0.1)
                    end
                end)
                v5:GiveTask(RunService.Heartbeat:Connect(function() -- line: 103
                    -- upvalues: v6 (copy), p9 (copy), v5 (copy)
                    if not v6.IsPlaying then
                        if p9.captureMaid == v5 then
                            p9.captureMaid = nil
                        end

                        v5:DoCleaning()
                    end
                end))

                return
            end
        end

        if p9.captureMaid == v5 then
            p9.captureMaid = nil
        end

        v5:DoCleaning()

        return nil
    end
end

function self.onStartCharging(_) -- line: 110
end

function self.onStopCharging(_) -- line: 112
end

function self.onLaunch(p12, p13) -- line: 114
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    task.spawn(function() -- line: 115
        -- upvalues: p12 (copy), p13 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v7 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.VACUUM_LAUNCH, {
            looped = false
        })

        if not p13() and v7 ~= nil then
            v7:Stop()
        end

        if v7 then
            p12.maid:GiveTask(function() -- line: 126
                -- upvalues: v7 (copy)
                return v7:Stop()
            end)
        end
    end)
end

function self.canLaunch(_) -- line: 132
    -- upvalues: Players (copy), GetAttribute (copy), EctoplasmAmount (copy), GompyConstants (copy)
    local v8 = GetAttribute(Players.LocalPlayer, EctoplasmAmount)

    if v8 == nil then
        v8 = 0
    end

    return GompyConstants.minEctoplasmConsumed <= v8
end

function self.onStartReload(_, _) -- line: 139
end

KnitClient.CreateController(self.new())

return nil
