-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local InCubic = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InCubic
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "EggHatchKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 31
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 35
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), InCubic (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), ModelUtil (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone:PivotTo(p6)
    clone.Parent = Workspace
    clone.HumanoidRootPart.Anchored = false
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(descendant, false)
        end
    end

    ModelUtil.tweenModelTransparency(clone, 1, 0.55)
    ModelUtil.tweenModelSizeScaleTo(clone, 0.55, InCubic, 0)

    local clone2 = ReplicatedStorage.Assets.Effects.GoldenEgg:Clone()

    v3:GiveTask(clone2)
    task.delay(0.3, function() -- line: 57
        -- upvalues: p6 (copy), v3 (copy), clone2 (copy), GameQueryUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy), ModelUtil (copy)
        ModelUtil.tweenModelTransparency(clone2, 1, 0)
        ModelUtil.scaleModel(clone2, 3)
        clone2:PivotTo(p6)
        clone2.Parent = Workspace
        ModelUtil.tweenModelTransparency(clone2, 0, 0.3)

        local clone = ReplicatedStorage.Assets.Effects.StarParticle:Clone()
        local Descendants = clone:GetDescendants()

        local function v4(p7) -- line: 68
            if p7:IsA("ParticleEmitter") then
                p7.Enabled = false
            end
        end

        for v5, v6 in Descendants do
            local _ = v5 - 1

            if v6:IsA("ParticleEmitter") then
                v6.Enabled = false
            end
        end

        GameQueryUtil:setQueryIgnored(clone, true)
        clone.Transparency = 1
        clone.CFrame = p6
        clone.Parent = Workspace
        v3:GiveTask(clone)
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 1
        })
        AudioManager:playAudio(GameSound.EGG_LAUNCH, {
            position = p6.Position
        })
    end)
    task.delay(0.8, function() -- line: 90
        -- upvalues: p3 (copy), p6 (copy), v3 (copy), clone (copy), clone2 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local clone3 = ReplicatedStorage.Assets.Effects.PulseEffect:Clone()

        clone3.Pulse.Orientation = Enum.ParticleOrientation.FacingCamera
        clone3.Position = clone:GetPivot().Position
        clone3.Anchored = true
        clone3.Parent = Workspace
        EffectUtil:playEffects({
            clone3
        }, nil, {
            destroyAfterSec = 1
        })

        local v7 = p3:shakeEgg(clone2)

        v3:GiveTask(v7)
        v3:GiveTask(clone2.Destroying:Once(function() -- line: 103
            -- upvalues: v7 (copy)
            return v7:Disconnect()
        end))
        AudioManager:playAudio(GameSound.EGG_HUNT_EGG_DEPOSIT, {
            position = p6.Position
        })
    end)
    task.delay(1.5, function() -- line: 112
        -- upvalues: p3 (copy), p6 (copy), v3 (copy), clone (copy), clone2 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), ModelUtil (copy)
        local clone3 = ReplicatedStorage.Assets.Effects.EggExplosion:Clone()

        clone3.Attachment:Destroy()
        clone3.Position = clone:GetPivot().Position
        clone3.Anchored = true
        clone3.Parent = Workspace
        EffectUtil:playEffects({
            clone3
        }, nil, {
            destroyAfterSec = 1
        })
        task.delay(0.1, function() -- line: 123
            -- upvalues: clone2 (copy)
            clone2:Destroy()
        end)

        local clone4 = ReplicatedStorage.Assets.Misc.BunnyChicken:Clone()

        clone4:PivotTo(p6)

        local Descendants = clone4:GetDescendants()

        local function v8(p8) -- line: 130
            if p8:IsA("BasePart") then
                p8.CollisionGroup = "DisablePlayerCollisions"
            end
        end

        for v9, v10 in Descendants do
            local _ = v9 - 1

            if v10:IsA("BasePart") then
                v10.CollisionGroup = "DisablePlayerCollisions"
            end
        end

        clone4.Parent = Workspace
        v3:GiveTask(clone4)

        local Animator = clone4.Humanoid:FindFirstChildWhichIsA("Animator")

        if Animator then
            p3.chickenAnim = p3.chickenAnim or GameAnimationUtil:getAnimation(AnimationType.CHICKEN_FLAP)

            local track = Animator:LoadAnimation(p3.chickenAnim)

            track:Play()
            v3:GiveTask(track.Stopped:Once(function() -- line: 146
                -- upvalues: Animator (copy), AnimationType (copy), GameAnimationUtil (copy)
                Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.CHICKEN_IDLE)):Play()
            end))
        end

        AudioManager:playAudio(GameSound.CHICKEN_DEPLOY, {
            position = p6.Position
        })
        task.delay(2, function() -- line: 154
            -- upvalues: clone4 (copy), v3 (copy), ModelUtil (copy)
            ModelUtil.tweenModelTransparency(clone4, 1, 0.5)
            task.delay(1, function() -- line: 156
                -- upvalues: v3 (copy)
                v3:DoCleaning()
            end)
        end)
    end)

    return v3
end

function self.shakeEgg(_, p10) -- line: 163
    local PrimaryPart = p10.PrimaryPart

    if not PrimaryPart then
        error("Egg Kill Effect Model has no PrimaryPart")
    end

    local TweenService = game:GetService("TweenService")
    local _CFrame = PrimaryPart.CFrame
    local v12 = TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true, 0)
    local t4 = {
        CFrame.Angles(0, 0, 0.3141592653589793),
        CFrame.Angles(0, 0, -0.3141592653589793),
        CFrame.Angles(0.20943951023931956, 0, 0.17453292519943295),
        CFrame.Angles(-0.20943951023931956, 0, -0.17453292519943295),
        CFrame.Angles(0, 0.2617993877991494, 0.20943951023931956),
        CFrame.Angles(0, -0.2617993877991494, -0.20943951023931956)
    }
    local n1 = 0
    local v13

    return (game:GetService("RunService").Heartbeat:Connect(function() -- line: 175
        -- upvalues: PrimaryPart (copy), TweenService (copy), _CFrame (copy), v12 (copy), t4 (copy), n1 (ref), v13 (ref)
        if v13 and v13.PlaybackState == Enum.PlaybackState.Playing then
            return nil
        end

        local v14 = t4[n1 % #t4 + 1]

        n1 += 1
        v13 = TweenService:Create(PrimaryPart, v12, {
            CFrame = _CFrame * v14
        })
        v13:Play()
    end))
end

return self
