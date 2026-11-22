-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "SharkKillEffect"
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
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
    local v3 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    KillEffect.hideCharacter(p3, p5)
    v3:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Effects.SharkKillEffect:Clone()

    clone2:PivotTo(clone:GetPivot() - Vector3.new(0, clone.Humanoid.HipHeight, 0))

    local function v4(p7, p8) -- line: 47
        -- upvalues: clone2 (copy), TweenService (copy)
        local Descendants = clone2:GetDescendants()

        local function v5(p9) -- line: 49
            -- upvalues: p7 (copy), p8 (copy), TweenService (copy)
            if p9:IsA("BasePart") and p9.Name ~= "RootPart" then
                if p8 ~= 0 and p8 == p8 and p8 then
                    TweenService:Create(p9, TweenInfo.new(p8), {
                        Transparency = p7
                    }):Play()
                else
                    p9.Transparency = p7
                end
            end
        end

        for v6, v7 in Descendants do
            v5(v7, v6 - 1, Descendants)
        end
    end

    v4(1)
    clone2.Parent = Workspace
    v3:GiveTask(clone2)

    local clone3 = ReplicatedStorage.Assets.Effects.WaterPortalParticles:Clone()

    clone3:PivotTo(p6 - Vector3.new(0, clone.Humanoid.HipHeight, 0))
    clone3.Parent = Workspace
    v3:GiveTask(clone3)
    EffectUtil:playEffects({
        clone3
    }, nil, {
        disableEffectsAfterSec = 1,
        destroyAfterSec = 1.75,
        sizeMultiplier = 2
    })
    v3:GiveTask(AudioManager:playAudio(GameSound.SHARK_BITE, {
        volumeMultiplier = 2,
        position = clone:GetPivot().Position
    }))
    AnimationUtil:playAnimation(clone2.AnimationController.Animator, GameAnimationUtil:getAssetId(AnimationType.SHARK_BITE), {
        looped = false,
        speed = 0.75
    })
    task.delay(0.25, function() -- line: 88
        -- upvalues: v4 (copy)
        v4(0, 0.5)
    end)
    task.delay(0.75, function() -- line: 91
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
    task.delay(1.25, function() -- line: 94
        -- upvalues: v4 (copy)
        v4(1, 0.5)
    end)
    task.delay(1.75, function() -- line: 97
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)

    return v3
end

return self
