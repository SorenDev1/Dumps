-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, RandomUtil = out.AudioCategory, out.AudioManager, out.RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, RunService = services.CollectionService, services.ReplicatedStorage, services.RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local SurvivalMonsterDefinitions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "survival", "survival-monster-definitions").SurvivalMonsterDefinitions
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "PenguinController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 32
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "PenguinController"
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: AudioCategory (copy), AudioManager (copy), RandomUtil (copy), Maid (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), KnitController (copy), GameAnimationUtil (copy), GameSound (copy), SurvivalMonsterDefinitions (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal("Monster"):Connect(function(p3) -- line: 38
        -- upvalues: AudioCategory (copy), AudioManager (copy), RandomUtil (copy), Maid (copy), ReplicatedStorage (copy), RunService (copy), GameAnimationUtil (copy), GameSound (copy), SurvivalMonsterDefinitions (copy), WeldUtil (copy)
        local v3 = SurvivalMonsterDefinitions[p3:GetAttribute("MonsterType")]

        if v3 == nil then
            return nil
        end

        if p3.PrimaryPart == nil then
            p3:GetPropertyChangedSignal("PrimaryPart"):Wait()
        end

        if p3.PrimaryPart == nil then
            return nil
        end

        local v4 = ReplicatedStorage.Assets.Misc:WaitForChild("PenguinModels", 3)

        if not (if v4 == nil then v4 else v4:IsA("Folder")) then
            return nil
        end

        local v5 = v4:WaitForChild(v3.modelName, 3)

        if not (if v5 == nil then v5 else v5:IsA("Model")) then
            return nil
        end

        local clone = v5:Clone()
        local Humanoid = clone:FindFirstChildOfClass("Humanoid")

        if Humanoid ~= nil then
            Humanoid:Destroy()
        end

        if clone.PrimaryPart == nil then
            clone:Destroy()

            return nil
        end

        clone:SetPrimaryPartCFrame(p3:GetPrimaryPartCFrame())

        for _, child in clone:GetChildren() do
            if child:IsA("BasePart") then
                child.CanCollide = false
                child.Massless = true
            end
        end

        clone.Parent = p3
        WeldUtil:weldPartsWithJoint(p3.PrimaryPart, clone.PrimaryPart, "Motor6D")
        clone.PrimaryPart.Name = "Main"

        for _, child in clone:GetChildren() do
            child.Parent = p3
        end

        clone:Destroy()

        local v6 = p3:WaitForChild("Humanoid", 5)

        if not (if v6 == nil then v6 else v6:IsA("Humanoid")) then
            return nil
        end

        local v7 = v6:WaitForChild("Animator", 5)

        if not (if v7 == nil then v7 else v7:IsA("Animator")) then
            return nil
        end

        local v8 = Maid.new()
        local track = v7:LoadAnimation(GameAnimationUtil:getAnimation(v3.animations.walk))

        track.Looped = true
        track.Priority = Enum.AnimationPriority.Movement
        v8:GiveTask(track)

        local track2 = v7:LoadAnimation(GameAnimationUtil:getAnimation(v3.animations.idle))

        track2.Looped = true
        track2.Priority = Enum.AnimationPriority.Idle
        v8:GiveTask(track2)

        local track3 = v7:LoadAnimation(GameAnimationUtil:getAnimation(v3.animations.jump))

        track3.Looped = false
        track3.Priority = Enum.AnimationPriority.Action
        v8:GiveTask(track3)
        v8:GiveTask(RunService.Heartbeat:Connect(function() -- line: 119
            -- upvalues: p3 (copy), v6 (copy), track (copy), track2 (copy), track3 (copy)
            if v6:GetState() == Enum.HumanoidStateType.Running then
                if p3.PrimaryPart.AssemblyLinearVelocity.Magnitude > 10 then
                    track:AdjustSpeed(v6.WalkSpeed / 16)

                    if not track.IsPlaying then
                        track:Play()
                    end
                else
                    track:Stop()

                    if not track2.IsPlaying then
                        track2:Play()
                    end
                end
            elseif (v6:GetState() == Enum.HumanoidStateType.Jumping or v6:GetState() == Enum.HumanoidStateType.Freefall) and not track3.IsPlaying then
                track:Stop()
                track2:Stop()
                track3:Play()
            end
        end))

        local v9 = time() + math.random(1, 10)
        local sounds = v3.sounds

        if sounds ~= nil then
            sounds = sounds.passive
        end

        v8:GiveTask(RunService.Heartbeat:Connect(function() -- line: 144
            -- upvalues: p3 (copy), v9 (ref), sounds (ref), AudioCategory (copy), AudioManager (copy), RandomUtil (copy), GameSound (copy)
            if not (time() > v9) then
                return
            end

            AudioManager:playAudio(if sounds then RandomUtil.fromList(unpack(sounds.sounds)) else GameSound.PENGUIN_SQUAWK_1, {
                position = p3:GetPrimaryPartCFrame().Position,
                category = AudioCategory.GAMEPLAY
            })
            v9 = time() + (if sounds then math.random(sounds.minInterval, sounds.maxInterval) else math.random(1, 150))
        end))
        v8:GiveTask(v7.AnimationPlayed:Connect(function(p4) -- line: 153
            -- upvalues: p3 (copy), v3 (copy), AudioCategory (copy), AudioManager (copy), RandomUtil (copy), GameAnimationUtil (copy), GameSound (copy)
            local attack = v3.animations.attack
            local Animation
            local v12 = attack

            if attack == 0 then
            elseif attack == attack and attack then
                Animation = p4.Animation

                if Animation ~= nil then
                    Animation = Animation.AnimationId
                end

                v12 = Animation == GameAnimationUtil:getAssetId(v3.animations.attack) and p3.PrimaryPart
            end

            if v12 ~= 0 and v12 == v12 and v12 then
                AudioManager:playAudio(RandomUtil.fromList(GameSound.PENGUIN_ATTACK_1, GameSound.PENGUIN_ATTACK_2, GameSound.PENGUIN_ATTACK_3), {
                    position = p3:GetPrimaryPartCFrame().Position,
                    category = AudioCategory.GAMEPLAY
                })

                local sounds = v3.sounds

                if sounds ~= nil then
                    sounds = sounds.attack
                end

                if sounds then
                    AudioManager:playAudio(RandomUtil.fromList(unpack(sounds)), {
                        position = p3:GetPrimaryPartCFrame().Position,
                        category = AudioCategory.GAMEPLAY
                    })
                end
            end
        end))

        local n1 = 100

        v8:GiveTask(p3:GetAttributeChangedSignal("Health"):Connect(function() -- line: 184
            -- upvalues: p3 (copy), n1 (ref), AudioManager (copy), RandomUtil (copy), GameSound (copy)
            local Health = p3:GetAttribute("Health")

            if Health ~= 0 and Health == Health and Health then
                if Health < n1 then
                    AudioManager:playAudio(RandomUtil.fromList(GameSound.PENGUIN_DAMAGED_5, GameSound.PENGUIN_DAMAGED_6, GameSound.PENGUIN_DAMAGED_7), {
                        position = p3:GetPrimaryPartCFrame().Position
                    })
                end

                n1 = Health
            end
        end))
        v8:GiveTask(function() -- line: 195
            -- upvalues: p3 (copy), AudioManager (copy), RandomUtil (copy), GameSound (copy)
            if p3.PrimaryPart then
                AudioManager:playAudio(RandomUtil.fromList(GameSound.PENGUIN_DAMAGED_5, GameSound.PENGUIN_DAMAGED_6, GameSound.PENGUIN_DAMAGED_7), {
                    position = p3:GetPrimaryPartCFrame().Position
                })
            end
        end)
        v8:GiveTask(p3.AncestryChanged:Connect(function() -- line: 202
            -- upvalues: p3 (copy), v8 (copy)
            if not p3:IsDescendantOf(game) then
                v8:DoCleaning()
            end
        end))
    end)
end

KnitClient.CreateController(self.new())

return nil
