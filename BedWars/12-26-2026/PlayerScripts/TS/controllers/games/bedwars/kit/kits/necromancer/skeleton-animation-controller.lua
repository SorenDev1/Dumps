-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, RandomUtil, AudioManager, WatchCollectionTag = out.AnimationUtil, out.RandomUtil, out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "SkeletonAnimationController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SkeletonAnimationController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), WatchCollectionTag (copy), RunService (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), MonsterType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("SkeletonAttack"):Connect(function(p3) -- line: 36
        -- upvalues: AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        if not p3 then
            return nil
        end

        local v3 = p3:WaitForChild("Humanoid", 3)

        if not (if v3 == nil then v3 else v3:IsA("Humanoid")) then
            return nil
        end

        local v4 = v3:WaitForChild("Animator", 5)

        if not (if v4 == nil then v4 else v4:IsA("Animator")) or not p3.PrimaryPart then
            return nil
        end

        AudioManager:playAudio(RandomUtil.fromList(GameSound.SKELETON_ATTACK_1, GameSound.SKELETON_ATTACK_2, GameSound.SKELETON_ATTACK_3), {
            volumeMultiplier = 0.3,
            rollOffMaxDistance = 45,
            position = p3:GetPrimaryPartCFrame().Position
        })

        local v5 = GameAnimationUtil:getAssetId(AnimationType.SWORD_SWING)
        local v6

        for v7, v8 in (v4:GetPlayingAnimationTracks()) do
            local _ = v7 - 1
            local Animation = v8.Animation

            if Animation ~= nil then
                Animation = Animation.AnimationId
            end

            if Animation == v5 == true then
                v6 = v8
                break
            end

            v6 = nil
        end

        if v6 then
            v6.TimePosition = 0
            v6:AdjustSpeed(1)

            return nil
        end

        AnimationUtil:playAnimation(v4, v5)
    end)
    WatchCollectionTag("Monster", function(p4) -- line: 90
        -- upvalues: p2 (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), MonsterType (copy), GameSound (copy)
        if p4:GetAttribute("MonsterType") ~= MonsterType.SKELETON then
            return nil
        end

        task.spawn(function() -- line: 94
            -- upvalues: p4 (copy), AudioManager (copy), GameSound (copy)
            if not p4.PrimaryPart then
                p4:GetPropertyChangedSignal("PrimaryPart"):Wait()
            end

            if p4.PrimaryPart then
                AudioManager:playAudio(GameSound.SKELETON_EMERGE, {
                    rollOffMaxDistance = 120,
                    rollOffMinDistance = 50,
                    position = p4:GetPrimaryPartCFrame().Position
                })
            end
        end)

        local v9 = p4:WaitForChild("Humanoid", 3)

        if not (if v9 == nil then v9 else v9:IsA("Humanoid")) then
            return nil
        end

        local v10 = v9:WaitForChild("Animator", 5)

        if not (if v10 == nil then v10 else v10:IsA("Animator")) then
            return nil
        end

        AnimationUtil:playAnimation(v10, GameAnimationUtil:getAssetId(AnimationType.SKELETON_SPAWN))

        local v11 = nil
        local v12 = p2:setUpAnimationTrack(v10)
        local n1 = -1
        local connection = RunService.Heartbeat:Connect(function() -- line: 127
            -- upvalues: p4 (copy), v11 (ref), v12 (copy), n1 (ref), RandomUtil (copy), AudioManager (copy), GameSound (copy)
            if not p4 then
                return nil
            end

            local HumanoidRootPart = p4.HumanoidRootPart

            if HumanoidRootPart ~= nil then
                HumanoidRootPart = HumanoidRootPart.AssemblyLinearVelocity.Magnitude
            end

            local v13 = HumanoidRootPart < 1

            v13 = v13 and v11 ~= v12.idle

            if v13 then
                local v15 = v11

                if v15 ~= nil then
                    v15:Stop()
                end

                v12.idle:Play()
                v11 = v12.idle
                n1 = time() + math.random(6, 12)
            else
                local HumanoidRootPart = p4.HumanoidRootPart

                if HumanoidRootPart ~= nil then
                    HumanoidRootPart = HumanoidRootPart.AssemblyLinearVelocity.Magnitude
                end

                local v16 = HumanoidRootPart > 1

                v16 = v16 and v11 ~= v12.walk

                if v16 then
                    local v18 = v11

                    if v18 ~= nil then
                        v18:Stop()
                    end

                    local walk = v12.walk

                    if walk ~= nil then
                        walk:Play()
                    end

                    v11 = v12.walk
                    n1 = -1
                else
                    local v20 = v11 == v12.idle

                    if v20 then
                        local v21 = n1 > 0

                        v21 = v21 and n1 < time()
                        v20 = v21
                    end

                    if v20 then
                        n1 = time() + math.random(10, 20)
                        AudioManager:playAudio(RandomUtil.fromList(GameSound.SKELETON_IDLE_1, GameSound.SKELETON_IDLE_2, GameSound.SKELETON_IDLE_3, GameSound.SKELETON_IDLE_4), {
                            position = p4:GetPivot().Position
                        })
                    end
                end
            end
        end)

        if p4 then
            p4.Destroying:Once(function() -- line: 179
                -- upvalues: connection (copy)
                connection:Disconnect()
            end)
        else
            connection:Disconnect()
        end
    end)
end

function self.setUpAnimationTrack(_, p6) -- line: 185
    -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
    local track = p6:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SKELETON_WALK))

    track.Priority = Enum.AnimationPriority.Action

    local track2 = p6:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SKELETON_IDLE))

    track2.Priority = Enum.AnimationPriority.Action

    return {
        walk = track,
        idle = track2
    }
end

KnitClient.CreateController(self.new())

return nil
