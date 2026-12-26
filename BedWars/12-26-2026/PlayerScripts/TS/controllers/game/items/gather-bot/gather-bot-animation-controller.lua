-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, RunService = services.CollectionService, services.RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "GatherBotAnimationController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "GatherBotAnimationController"
    p1.animationMaids = {}
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: WatchCollectionTag (copy), default (copy), Maid (copy), CollectionService (copy), RunService (copy), KnitController (copy), MonsterType (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("Monster", function(p3) -- line: 35
        -- upvalues: p2 (copy), default (copy), Maid (copy), RunService (copy), MonsterType (copy)
        if p3:GetAttribute("MonsterType") ~= MonsterType.GATHER_BOT then
            return nil
        end

        local v3 = p3:WaitForChild("Humanoid", 3)

        if not v3 then
            default.Warn("GatherBotAnimationController: \"Humanoid\" did not appear under " .. p3:GetFullName())

            return nil
        end

        local idle
        local v4 = p2:setUpAnimationTrack(v3)

        if v4 then
            local v5 = Maid.new()

            v5:GiveTask(v4.walkNoItem)
            v5:GiveTask(v4.walkWithItem)
            v5:GiveTask(v4.idle)

            if p3:HasTag("Monster") then
                local v6 = p2.animationMaids[p3]

                if v6 ~= nil then
                    v6:DoCleaning()
                end

                p2.animationMaids[p3] = v5
                v5:GiveTask(RunService.Heartbeat:Connect(function() -- line: 66
                    -- upvalues: p3 (copy), idle (ref), v4 (copy)
                    local HeldItemAmount = p3:GetAttribute("HeldItemAmount")

                    if HeldItemAmount == nil then
                        HeldItemAmount = 0
                    end

                    local v7 = HeldItemAmount > 0
                    local v8 = p3.HumanoidRootPart.AssemblyLinearVelocity.Magnitude > 1
                    local idle2 = v4.idle

                    if v8 then
                        idle2 = if v7 then v4.walkWithItem else v4.walkNoItem
                    elseif v7 then
                        return nil
                    end

                    if idle2.IsPlaying then
                        return
                    end

                    local idle3 = idle

                    if idle3 ~= nil then
                        idle3:Stop()
                    end

                    idle2:Play()
                    idle = idle2
                end))

                return
            end

            v5:DoCleaning()
        end

        return nil
    end)
    CollectionService:GetInstanceRemovedSignal("Monster"):Connect(function(p4) -- line: 89
        -- upvalues: p2 (copy)
        local v9 = p2.animationMaids[p4]

        if v9 ~= nil then
            v9:DoCleaning()
        end

        p2.animationMaids[p4] = nil
    end)
end

function self.setUpAnimationTrack(_, p6) -- line: 98
    -- upvalues: default (copy), AnimationType (copy), GameAnimationUtil (copy)
    local v10 = p6:WaitForChild("Animator", 5)

    if v10 then
        local track = v10:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GATHER_BOT_WALK))

        track.Priority = Enum.AnimationPriority.Action
        track.Looped = true

        local track2 = v10:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GATHER_BOT_WALK_CARRY_ITEM))

        track2.Priority = Enum.AnimationPriority.Action
        track2.Looped = true

        local track3 = v10:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GATHER_BOT_IDLE))

        track3.Priority = Enum.AnimationPriority.Action
        track3.Looped = true

        return {
            walkNoItem = track,
            walkWithItem = track2,
            idle = track3
        }
    end

    default.Warn("GatherBotAnimationController: \"Animator\" did not appear under " .. p6:GetFullName())

    return nil
end

KnitClient.CreateController(self.new())

return nil
