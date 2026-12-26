-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local OutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "GiantGloveKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 29
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 33
    -- upvalues: AudioManager (copy), OutExpo (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Misc.GiantGlove:Clone()

    clone2:PivotTo(p6 - Vector3.new(0, -2.5, 3))

    if clone2.PrimaryPart then
        clone2.Parent = Workspace
        v3:GiveTask(clone2)

        local Humanoid = clone:FindFirstChildWhichIsA("Humanoid")

        if Humanoid ~= nil then
            Humanoid = Humanoid:FindFirstChild("Animator")
        end

        if Humanoid then
            local v4 = GameAnimationUtil:playAnimation(Humanoid, AnimationType.DISCO_DANCE)

            v3:GiveTask(function() -- line: 63
                -- upvalues: v4 (copy)
                if v4 ~= nil then
                    v4:Stop()
                end
            end)
        end

        local track = clone2.AnimationController.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.GIANT_GLOVE_FLICK))

        track:Play()
        track:AdjustSpeed(0.5)
        track:GetMarkerReachedSignal("impact"):Connect(function() -- line: 73
            -- upvalues: p6 (copy), v3 (copy), clone (copy), track (copy), OutExpo (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), EffectUtil (copy)
            local Humanoid = clone:FindFirstChildWhichIsA("Humanoid")

            if Humanoid ~= nil then
                Humanoid = Humanoid:FindFirstChild("Animator")
            end

            if Humanoid then
                local v5 = GameAnimationUtil:playAnimation(Humanoid, AnimationType.DRAGON_SLAYER_LAUNCH_LOOP)

                v3:GiveTask(function() -- line: 81
                    -- upvalues: v5 (copy)
                    if v5 ~= nil then
                        v5:Stop()
                    end
                end)
            end

            track:AdjustSpeed(0.8)

            local clone2 = ReplicatedStorage.Assets.Effects.CartoonImpactEffect:Clone()

            clone2.Pulse.Orientation = Enum.ParticleOrientation.FacingCamera
            clone2.Position = clone:GetPivot().Position - Vector3.new(0, -7, 0)
            clone2.Parent = Workspace
            clone2.Anchored = true
            EffectUtil:playEffects({
                clone2
            }, nil, {
                destroyAfterSec = 1
            })

            local v6 = p6.LookVector * -16
            local v7 = p6 + Vector3.new(0, 0, 300) + v6

            default(2.5, OutExpo, function(p7) -- line: 104
                -- upvalues: v7 (copy), p6 (copy), clone (copy)
                if not clone.PrimaryPart then
                    return nil
                end

                clone:PivotTo(p6:Lerp(v7, p7))
            end)
        end)
        AudioManager:playAudio(GameSound.GLOVE_FLICK, {
            rollOffMaxDistance = 40,
            volumeMultiplier = 0.8,
            parent = clone2.PrimaryPart
        })
        task.delay(3, function() -- line: 116
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)
    end

    return v3
end

return self
