-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, GameQueryUtil, RandomUtil = out.AudioCategory, out.AnimationUtil, out.GameQueryUtil, out.RandomUtil
local AudioManager = out.AudioManager
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "PenguinCrushKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 36
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, p4, p5, p6) -- line: 40
    -- upvalues: default (copy), AudioCategory (copy), AnimationUtil (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), Linear (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local v4 = p6 + Vector3.new(0, 0, 3.5)
    local clone2 = ReplicatedStorage.Assets.Misc.Penguins.BigPenguin:Clone()

    clone2:PivotTo(v4)

    local Descendants = clone2:GetDescendants()

    local function v5(p7) -- line: 58
        -- upvalues: GameQueryUtil (copy)
        if p7:IsA("BasePart") then
            p7.CanCollide = false
            GameQueryUtil:setQueryIgnored(p7, true)
        end
    end

    for v6, v7 in Descendants do
        local _ = v6 - 1

        if v7:IsA("BasePart") then
            v7.CanCollide = false
            GameQueryUtil:setQueryIgnored(v7, true)
        end
    end

    local PrimaryPart = clone2.PrimaryPart

    if PrimaryPart then
        PrimaryPart.Anchored = true
        p3:hideCharacter(clone2)
        clone2.Parent = Workspace
        v3:GiveTask(clone2)

        local Humanoid = clone2:FindFirstChildWhichIsA("Humanoid")

        if Humanoid ~= nil then
            Humanoid = Humanoid:FindFirstChildWhichIsA("Animator")
        end

        local v8 = Humanoid or make("Animator", {
            Parent = clone2:FindFirstChildWhichIsA("Humanoid")
        })

        if v8 ~= nil then
            v8 = v8:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.PENGUIN_KILL_EFFECT_2))
        end

        if v8 then
            v8.Looped = false
            v8:Play()
            v8:AdjustSpeed(0.9)
            v8:GetMarkerReachedSignal("Top"):Connect(function() -- line: 98
                -- upvalues: p4 (copy), v3 (copy), clone (copy), clone2 (copy), default (copy), AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy)
                local clone3 = ReplicatedStorage.Assets.Effects.PoofParticles:Clone()

                clone3:PivotTo(clone2:GetPivot() + Vector3.new(0, 5, 0))
                clone3.Parent = Workspace
                v3:GiveTask(clone3)
                EffectUtil:playInstanceEffects({
                    clone3
                }, {
                    destroyAfterSec = 0.6
                })
                AudioManager:playAudio(GameSound.NINJA_SMOKE_2, {
                    rollOffMaxDistance = 40,
                    volumeMultiplier = 0.8,
                    parent = clone2.PrimaryPart
                })

                local v9 = clone.Humanoid:WaitForChild("Animator", 5)

                if not v9 then
                    default.Warn("[PenguinCrushKillEffect] Missing Animator for player " .. tostring(p4.UserId))

                    return nil
                end

                local v10 = AnimationUtil:playAnimation(v9, GameAnimationUtil:getAssetId(AnimationType.TURN_AROUND))

                if v10 then
                    local _task = task
                    local v11 = if v10 == nil then v10 else v10.Length

                    _task.delay(v11 - 0.01, function() -- line: 128
                        -- upvalues: v10 (copy)
                        v10:AdjustSpeed(0)
                    end)
                end

                default2(0.3, Linear, function(p8) -- line: 133
                    -- upvalues: clone2 (copy)
                    for v12, descendant in (clone2:GetDescendants()) do
                        local _ = v12 - 1

                        if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" and descendant.Name ~= "Head" and descendant.Name ~= "Part" then
                            descendant.Transparency = 1 - p8
                        end
                    end
                end)

                local t4 = {
                    GameSound.PENGUIN_ATTACK_1,
                    GameSound.PENGUIN_ATTACK_2,
                    GameSound.PENGUIN_ATTACK_3,
                    GameSound.PENGUIN_SQUAWK_1
                }

                RandomUtil.shuffleArray(t4)
                AudioManager:playAudio(RandomUtil.randomArraySelectN(t4, 1)[1], {
                    rollOffMaxDistance = 40,
                    volumeMultiplier = 0.8,
                    parent = clone2.PrimaryPart,
                    category = AudioCategory.COSMETICS
                })
            end)
            v8:GetMarkerReachedSignal("Stomp"):Connect(function() -- line: 157
                -- upvalues: p3 (copy), v3 (copy), clone (copy), clone2 (copy), AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                local clone3 = ReplicatedStorage.Assets.Effects.PulseEffect:Clone()

                clone3.Pulse.Rate = 0

                local clone4 = ReplicatedStorage.Assets.Effects.SmokePuff:Clone()

                clone4:SetAttribute("EmitCount", 10)
                clone4.Speed = NumberRange.new(25)
                clone4.Size = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(0.5, 1.25, 0.75),
                    NumberSequenceKeypoint.new(1, 0)
                })
                clone4.SpreadAngle = Vector2.new(-180, 180)
                clone4.Parent = clone3
                clone3:PivotTo(clone:GetPivot() - Vector3.new(0, 2, 0))
                clone3.Parent = Workspace
                v3:GiveTask(clone3)
                EffectUtil:playInstanceEffects({
                    clone3
                }, {
                    destroyAfterSec = 0.6
                })
                p3:hideCharacter(clone)
                AudioManager:playAudio(GameSound.STOMPER_HIT, {
                    rollOffMaxDistance = 40,
                    volumeMultiplier = 0.8,
                    parent = clone2.PrimaryPart,
                    category = AudioCategory.COSMETICS
                })
            end)

            local End = v8:GetMarkerReachedSignal("End")
            local v13 = v8

            End:Connect(function() -- line: 183
                -- upvalues: p6 (copy), v3 (copy), clone2 (copy), v13 (copy), Linear (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy)
                v13:AdjustSpeed(0)
                clone2:PivotTo(p6 + Vector3.new(0, 0, 1.5))
                v13:Stop()

                local Humanoid = clone2:FindFirstChildWhichIsA("Humanoid")

                if Humanoid ~= nil then
                    Humanoid = Humanoid:FindFirstChildWhichIsA("Animator")

                    if Humanoid ~= nil then
                        Humanoid = Humanoid:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.PENGUIN_IDLE_2))
                    end
                end

                if Humanoid ~= nil then
                    Humanoid:Play()
                end

                default2(0.45, Linear, function(p9) -- line: 203
                    -- upvalues: clone2 (copy)
                    for v14, descendant in (clone2:GetDescendants()) do
                        local _ = v14 - 1

                        if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" and descendant.Name ~= "Head" and descendant.Name ~= "Part" then
                            descendant.Transparency = p9
                        end
                    end
                end)
                task.delay(0.45, function() -- line: 217
                    -- upvalues: v3 (copy)
                    v3:DoCleaning()
                end)
            end)
        end
    end

    return v3
end

return self
