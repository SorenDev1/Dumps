-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local OutExpo = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local scalePart = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scalePart
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "BoxingGloveKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 30
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 34
    -- upvalues: AudioManager (copy), OutExpo (copy), Maid (copy), scalePart (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Misc.BoxingGlove:Clone()

    clone2:PivotTo(p6 - Vector3.new(0, 0, 2))

    local PrimaryPart = clone2.PrimaryPart

    if PrimaryPart then
        scalePart(PrimaryPart, 0.6)
        clone2.Parent = Workspace
        v3:GiveTask(clone2)

        local track = clone2.AnimationController.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.BOXING_GLOVE_UPPER_CUT))

        track:Play()
        track:GetMarkerReachedSignal("hit"):Connect(function() -- line: 59
            -- upvalues: p6 (copy), v3 (copy), clone (copy), clone2 (copy), AudioManager (copy), OutExpo (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy)
            local Humanoid = clone:FindFirstChildWhichIsA("Humanoid")

            if Humanoid ~= nil then
                Humanoid = Humanoid:FindFirstChild("Animator")
            end

            if Humanoid then
                local v4 = GameAnimationUtil:playAnimation(Humanoid, AnimationType.DRAGON_SLAYER_LAUNCH_LOOP)

                v3:GiveTask(function() -- line: 68
                    -- upvalues: v4 (copy)
                    if v4 ~= nil then
                        v4:Stop()
                    end
                end)
            end

            local clone3 = ReplicatedStorage.Assets.Effects.PulseEffect:Clone()

            clone3.Pulse.Orientation = Enum.ParticleOrientation.FacingCamera
            clone3.Position = clone:GetPivot().Position
            clone3.Parent = Workspace
            clone3.Anchored = true
            EffectUtil:playEffects({
                clone3
            }, nil, {
                destroyAfterSec = 1
            })

            local Children = clone2.boxing_glove.ParticleAttachment:GetChildren()

            local function v5(p7) -- line: 85
                if p7:IsA("ParticleEmitter") then
                    p7:Emit(15)
                end
            end

            for v6, v7 in Children do
                local _ = v6 - 1

                if v7:IsA("ParticleEmitter") then
                    v7:Emit(15)
                end
            end

            AudioManager:playAudio(GameSound.BOXING_GLOVE_KILL_EFFECT, {
                rollOffMaxDistance = 40,
                volumeMultiplier = 0.8,
                parent = clone2.PrimaryPart
            })
            AudioManager:playAudio(GameSound.PENGUIN_SQUAWK_1, {
                rollOffMaxDistance = 40,
                volumeMultiplier = 0.1,
                parent = clone2.PrimaryPart
            })

            local v8 = p6.LookVector * -16
            local v9 = p6 + Vector3.new(0, 100, 0) + v8

            default(2.5, OutExpo, function(p8) -- line: 107
                -- upvalues: v9 (copy), p6 (copy), clone (copy)
                if not clone.PrimaryPart then
                    return nil
                end

                clone:PivotTo(p6:Lerp(v9, p8))
            end)
        end)
        task.delay(3, function() -- line: 114
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)
    end

    return v3
end

return self
