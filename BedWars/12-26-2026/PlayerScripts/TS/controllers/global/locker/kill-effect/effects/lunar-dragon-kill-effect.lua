-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "LunarDragonKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 28
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 32
    -- upvalues: AudioCategory (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p6)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Effects.GiantSmoke:Clone()

    clone2.ParticleEmitter.Orientation = Enum.ParticleOrientation.FacingCamera
    clone2.Position = clone:GetPivot().Position
    clone2.Parent = Workspace
    clone2.Anchored = true
    v3:GiveTask(clone2)
    task.delay(1.5, function() -- line: 49
        -- upvalues: clone (copy), clone2 (copy)
        clone2.ParticleEmitter.Enabled = false
        clone:Destroy()
    end)

    local clone3 = ReplicatedStorage.Assets.Misc.LunarDragon:Clone()

    clone3:ScaleTo(2)
    clone3:PivotTo(p6 - Vector3.new(0, 2, 3))

    if clone3.PrimaryPart then
        clone3.Parent = Workspace
        v3:GiveTask(clone3)

        local track = clone3.AnimationController.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.DRAGON_KILL_EFFECT))

        track:Play()
        track:AdjustSpeed(0.6)
        v3:GiveTask(AudioManager:playAudio(GameSound.DRAGON_ROAR, {
            rollOffMaxDistance = 100,
            volumeMultiplier = 0.8,
            playbackSpeedMultiplier = 0.8,
            parent = clone3.PrimaryPart,
            category = AudioCategory.COSMETICS
        }))
        track.Stopped:Connect(function() -- line: 76
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)
    end

    return v3
end

return self
