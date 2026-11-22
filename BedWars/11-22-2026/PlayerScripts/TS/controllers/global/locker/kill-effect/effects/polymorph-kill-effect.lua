-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, ReplicatedStorage, Workspace = services.Debris, services.ReplicatedStorage, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "PolymoprhKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 32
    -- upvalues: ReplicatedStorage (copy), KillEffect (copy)
    KillEffect.constructor(p1, ...)
    p1.mice = {
        ReplicatedStorage.Assets.Misc.mouseBrown,
        ReplicatedStorage.Assets.Misc.mouseGray,
        ReplicatedStorage.Assets.Misc.mouseWhite
    }
end

function self.onKill(p2, _, p4, p5) -- line: 36
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy), ModelUtil (copy)
    local v3 = Maid.new()

    p2:hideCharacter(p4)

    local clone = ReplicatedStorage.Assets.Effects.PoofParticles:Clone()

    clone.Parent = p4
    clone.Position = p4:GetPivot().Position
    v3:GiveTask(clone)
    EffectUtil:playEffects({
        clone
    })
    v3:GiveTask(AudioManager:playAudio(GameSound.NINJA_SMOKE_3, {
        playbackSpeedMultiplier = 1.2,
        position = p5.Position
    }))

    local clone2 = RandomUtil.randomArraySelectN(RandomUtil.shuffleArray(p2.mice), 1)[1]:Clone()

    v3:GiveTask(clone2)
    clone2:PivotTo(p5 + Vector3.new(0, 1, 0))
    clone2.Parent = Workspace

    local Humanoid = clone2:FindFirstChild("Humanoid")

    for _, descendant in clone2:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CollisionGroup = "Players"
        end
    end

    p2:createEmitter(clone2.PrimaryPart, true)
    v3:GiveTask(AudioManager:playAudio(GameSound.GRIMOIRE_CAST_COMPLETE, {
        position = p5.Position,
        category = AudioCategory.COSMETICS
    }))

    local Animator = Humanoid:FindFirstChildOfClass("Animator")

    if Animator then
        local track = Animator:LoadAnimation((make("Animation", {
            AnimationId = "rbxassetid://5823056331"
        })))

        track:Play()
        v3:GiveTask(track.DidLoop:Once(function() -- line: 81
            -- upvalues: clone2 (copy), ModelUtil (copy)
            ModelUtil.tweenModelTransparency(clone2, 1, 0.5)
            task.delay(1, function() -- line: 84
                -- upvalues: clone2 (copy)
                clone2:Destroy()
            end)
        end))
        task.delay(5, function() -- line: 88
            -- upvalues: v3 (copy)
            v3:DoCleaning()
            v3:Destroy()
        end)
    end

    return v3
end

function self.createEmitter(_, p7, _) -- line: 94
    -- upvalues: make (copy), Debris (copy), images (copy)
    local v4 = make("ParticleEmitter", {})

    v4.Rate = 0
    v4.SpreadAngle = Vector2.new(120, 120)
    v4.Speed = NumberRange.new(4, 5)
    v4.Acceleration = Vector3.new(0, -5, 0)
    v4.Texture = images.ui.common.pixel
    v4.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2),
        NumberSequenceKeypoint.new(0.8, 0.2),
        NumberSequenceKeypoint.new(1, 0)
    })
    v4.Color = ColorSequence.new(Color3.fromRGB(207, 23, 177))
    v4.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.8, 0),
        NumberSequenceKeypoint.new(1, 1)
    })
    v4.Parent = p7
    v4:Emit(20)
    Debris:AddItem(v4, 5)
end

return self
