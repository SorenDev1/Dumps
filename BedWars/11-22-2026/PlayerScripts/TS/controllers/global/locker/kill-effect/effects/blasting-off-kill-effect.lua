-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, RandomUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.RandomUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "BlastingOffKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 34
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, p4, p5, _) -- line: 38
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy), KillEffect (copy)
    local v3 = Maid.new()
    local PrimaryPart = p5.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.CFrame
    end

    if PrimaryPart ~= nil then
        p5.Archivable = true

        local v4 = EntityUtil:getEntity(p4)

        if v4 ~= nil then
            v4:hideNametag()
        end

        p5.Archivable = true

        local clone = p5:Clone()

        clone.HumanoidRootPart.Anchored = true
        clone.Parent = Workspace

        local Animator = clone.Humanoid.Animator

        KillEffect.hideCharacter(p3, p5)
        v3:GiveTask(clone)

        local PrimaryPart2 = clone.PrimaryPart

        if PrimaryPart2 ~= nil then
            local v6 = AnimationUtil:playAnimation(Animator, (RandomUtil.fromList(GameAnimationUtil:getAssetId(AnimationType.BLASTING_OFF_AGAIN_0), GameAnimationUtil:getAssetId(AnimationType.BLASTING_OFF_AGAIN_1), GameAnimationUtil:getAssetId(AnimationType.BLASTING_OFF_AGAIN_2), GameAnimationUtil:getAssetId(AnimationType.BLASTING_OFF_AGAIN_3), GameAnimationUtil:getAssetId(AnimationType.BLASTING_OFF_AGAIN_4))))

            if v6 ~= nil then
                v6:AdjustSpeed(0.7)
            end

            if v6 ~= nil then
                local BlastingOffEnd = v6:GetMarkerReachedSignal("BlastingOffEnd")
                local PrimaryPart3 = PrimaryPart

                BlastingOffEnd:Connect(function() -- line: 74
                    -- upvalues: p3 (copy), v3 (copy), clone (copy), PrimaryPart2 (copy), v6 (copy), PrimaryPart3 (copy), AudioManager (copy), GameSound (copy)
                    if v6 ~= nil then
                        v6:AdjustSpeed(0)
                    end

                    p3:tweenDeadPlayer(v3, PrimaryPart3.Position, PrimaryPart2, clone)

                    local BLASTING_OFF_YELL = GameSound.BLASTING_OFF_YELL
                    local v7 = PrimaryPart2

                    if PrimaryPart2 ~= nil then
                        v7 = PrimaryPart2.Position
                    end

                    v3:GiveTask(AudioManager:playAudio(BLASTING_OFF_YELL, {
                        position = v7,
                        parent = PrimaryPart2,
                        volumeMultiplier = 1.4,
                        rollOffMaxDistance = 280
                    }))
                    task.delay(4.6000000000000005, function() -- line: 94
                        -- upvalues: clone (copy)
                        if clone ~= nil then
                            clone:Destroy()
                        end
                    end)
                    task.delay(5.7, function() -- line: 100
                        -- upvalues: v3 (copy), clone (copy), AudioManager (copy), GameSound (copy)
                        v3:GiveTask(AudioManager:playAudio(GameSound.BLASTING_OFF_SPARKLE, {
                            looped = false,
                            volumeMultiplier = 0.85
                        }))

                        if v3 ~= nil then
                            v3:DoCleaning()
                        end

                        if clone ~= nil then
                            clone:Destroy()
                        end
                    end)
                end)
            end

            v3:GiveTask(AudioManager:playAudio(GameSound.BLASTING_OFF_JINGLE, {
                rollOffMaxDistance = 160,
                looped = false,
                volumeMultiplier = 0.6,
                position = PrimaryPart.Position,
                category = AudioCategory.COSMETICS
            }))
        end
    end

    return v3
end

function self.tweenDeadPlayer(p7, p8, p9, p10, p11) -- line: 125
    -- upvalues: ReplicatedStorage (copy), TweenService (copy), Workspace (copy)
    local v8 = p9 + Vector3.new(0, 170, 0)
    local v9 = p7:getRandomDirectionVector(110)
    local v10 = CFrame.new(v8 + v9)
    local v12 = TweenService:Create(p10, TweenInfo.new(4.7, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out, 0, false, 0), {
        CFrame = CFrame.new(v8 + v9)
    })
    local descendant
    local clone = ReplicatedStorage.Assets.Effects.Sparkle:Clone()

    clone.Parent = Workspace
    clone:PivotTo(v10)
    clone.Anchored = true

    for v13, descendant2 in (clone:GetDescendants()) do
        local _ = v13 - 1

        if descendant2:IsA("ParticleEmitter") then
            descendant = descendant2
            descendant.Enabled = false
        end
    end

    v12:Play()
    v12.Completed:Connect(function() -- line: 150
        -- upvalues: p8 (copy), p10 (copy), p11 (copy), descendant (ref), clone (copy)
        if p10 ~= nil then
            p10:Destroy()
        end

        if descendant ~= nil then
            local descendant2 = descendant

            descendant2.Enabled = true
            descendant2:Emit(1)
        end

        if p11 ~= nil then
            p11:Destroy()
        end

        p8:GiveTask(function() -- line: 163
            -- upvalues: descendant (ref), clone (copy)
            local descendant2 = descendant

            if descendant2 ~= nil then
                descendant2:Destroy()
            end

            if clone ~= nil then
                clone:Destroy()
            end
        end)
    end)
end

function self.getRandomDirectionVector(_, p13) -- line: 175
    return Vector3.new(math.random(-1, 1), math.random(-1, 1), math.random(-1, 1)).Unit * p13
end

return self
