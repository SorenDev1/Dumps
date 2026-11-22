-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "FishingRodController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: Maid (copy), ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1)
    p1.Name = "FishingRodController"
    p1.animationMaid = Maid.new()
    p1.activeFishing = false
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: Players (copy), ClientSyncEvents (copy), ProjectileSourceController (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
    ProjectileSourceController.KnitStart(p2)
    ClientSyncEvents.BeginProjectileTargeting:connect(function(p3) -- line: 36
        -- upvalues: p2 (copy)
        if p2.activeFishing then
            p3:setCancelled(true)
        end
    end)
    ClientSyncEvents.ProjectileDestroy:connect(function(p4) -- line: 41
        -- upvalues: Players (copy), default (copy)
        if p4.projectileType ~= "fisherman_bobber" or p4.projectile:GetAttribute("ProjectileShooter") ~= Players.LocalPlayer.UserId then
            return nil
        end

        default.Client:Get("PullFishingRod"):SendToServer({
            success = false
        })
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p5) -- line: 52
        -- upvalues: p2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        if not p5:isLocalShooter() or p5.projectileType ~= "fisherman_bobber" then
            return
        end

        p2.animationMaid:DoCleaning()
        p2.idleAnimation = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.FISHING_ROD_IDLE, {
            looped = true
        })

        if p2.idleAnimation then
            p2.animationMaid:GiveTask(function() -- line: 59
                -- upvalues: p2 (copy)
                local idleAnimation = p2.idleAnimation

                if idleAnimation ~= nil then
                    idleAnimation = idleAnimation:Stop()
                end

                return idleAnimation
            end)
        end

        local v3 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.FISHING_ROD_CAST, {
            looped = false
        })

        if v3 then
            p2.animationMaid:GiveTask(function() -- line: 71
                -- upvalues: v3 (copy)
                return v3:Stop()
            end)
        end

        if v3 ~= nil then
            v3:GetMarkerReachedSignal("cast"):Wait()
        end
    end)
end

function self.onEnable(p6, _, p8) -- line: 82
    -- upvalues: KnitClient2 (copy), Players (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
    p6.maid:GiveTask(ClientSyncEvents.ProjectileLaunched:connect(function(p9) -- line: 84
        -- upvalues: p6 (copy), Players (copy)
        if p9.projectileType ~= "fisherman_bobber" or p9.projectile:GetAttribute("ProjectileShooter") ~= Players.LocalPlayer.UserId then
            return nil
        end

        p6.activeFishing = true
    end))
    p6.maid:GiveTask(ClientSyncEvents.ProjectileDestroy:connect(function(p10) -- line: 94
        -- upvalues: p6 (copy), Players (copy)
        if p10.projectileType ~= "fisherman_bobber" or p10.projectile:GetAttribute("ProjectileShooter") ~= Players.LocalPlayer.UserId then
            return nil
        end

        p6.animationMaid:DoCleaning()
        p6.activeFishing = false
    end))
    p6.maid:GiveTask(function() -- line: 105
        -- upvalues: p6 (copy), default (copy)
        p6.activeFishing = false
        task.spawn(function() -- line: 107
            -- upvalues: default (copy)
            default.Client:Get("PullFishingRod"):SendToServer({
                success = false
            })
        end)
    end)
    p6.animationMaid:DoCleaning()
    p6.maid:GiveTask(p6.animationMaid)
    task.spawn(function() -- line: 115
        -- upvalues: p6 (copy), p8 (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
        p6.maid:GiveTask(default.Client:WaitFor("FishFound"):expect():Connect(function(p11) -- line: 116
            -- upvalues: p6 (copy), p8 (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
            if not p8() then
                return nil
            end

            local idleAnimation = p6.idleAnimation

            if idleAnimation ~= nil then
                idleAnimation:Stop()
            end

            p6.idleAnimation = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.FISHING_ROD_PULLING, {
                looped = true
            })

            if p6.idleAnimation then
                p6.animationMaid:GiveTask(function() -- line: 128
                    -- upvalues: p6 (copy)
                    local idleAnimation = p6.idleAnimation

                    if idleAnimation ~= nil then
                        idleAnimation = idleAnimation:Stop()
                    end

                    return idleAnimation
                end)
            end

            KnitClient2.Controllers.FishingMinigameController:startMinigame(p11.dropData, function(p12) -- line: 136
                -- upvalues: p6 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
                local v4

                if p12.win then
                    v4 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.FISHING_ROD_CATCH_SUCCESS, {
                        looped = false
                    })
                    default.Client:Get("PullFishingRod"):SendToServer({
                        success = true
                    })
                else
                    v4 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.FISHING_ROD_CATCH_FAIL, {
                        looped = false
                    })
                    default.Client:Get("PullFishingRod"):SendToServer({
                        success = false
                    })
                end

                if v4 then
                    p6.animationMaid:GiveTask(v4)
                end

                local idleAnimation = p6.idleAnimation

                if idleAnimation ~= nil then
                    idleAnimation:Stop()
                end
            end)
        end))
    end)
end

function self.canLaunch(p13) -- line: 165
    return not p13.activeFishing
end

function self.onStartCharging(_) -- line: 168
end

function self.onStopCharging(_) -- line: 170
end

function self.onLaunch(_, p17) -- line: 172
    return not not p17()
end

function self.onStartReload(_, _) -- line: 178
end

function self.isRelevantItem(_, p21) -- line: 180
    -- upvalues: ItemType (copy)
    if p21.itemType == ItemType.FISHING_ROD or p21.itemType == ItemType.FISHING_ROD_1 or p21.itemType == ItemType.FISHING_ROD_2 then
        return true
    end

    return p21.itemType == ItemType.FISHING_ROD_3
end

KnitClient.CreateController(self.new())

return nil
