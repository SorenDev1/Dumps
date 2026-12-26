-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CharacterUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "character", "character-util").CharacterUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "BroomKillEffect"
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

function self.makeCloneSweepable(_, p4) -- line: 35
    for _, descendant in p4:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = false
            descendant.CanCollide = descendant ~= p4.HumanoidRootPart
            descendant.CollisionGroup = "ItemDrops"
        end
    end

    p4.HumanoidRootPart.Anchored = true
    p4.HumanoidRootPart.CanCollide = false
end

function self.onKill(p5, _, p7, p8) -- line: 47
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), t (copy), AnimationType (copy), GameAnimationUtil (copy), CharacterUtil (copy), GameSound (copy), KillEffect (copy)
    local v3 = Maid.new()

    p7.Archivable = true

    local clone = p7:Clone()

    clone.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    clone.HumanoidRootPart.Anchored = true
    clone:PivotTo(p8)
    clone.Parent = Workspace
    KillEffect.hideCharacter(p5, p7)
    v3:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Misc.BroomSweep:Clone()

    clone2:PivotTo(p8 - Vector3.new(0, 1, 1))

    if clone2.PrimaryPart then
        clone2.Parent = Workspace
        v3:GiveTask(clone2)
        CharacterUtil.breakJoints(clone)
        p5:makeCloneSweepable(clone)

        local track = clone2.AnimationController.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.BROOM_SWEEP))

        track:Play()
        track.Looped = true

        local v4 = true

        clone2.Brush.CanCollide = true

        local PrimaryPart = clone2.PrimaryPart

        track:GetMarkerReachedSignal("impact"):Connect(function() -- line: 80
            -- upvalues: clone (copy), clone2 (copy), v4 (ref), PrimaryPart (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), t (copy), GameSound (copy)
            v4 = not v4

            local v5 = if v4 == false then Enum.NormalId.Front else Enum.NormalId.Back
            local v6 = if v4 == false then -15 else 15

            for _, child in clone:GetChildren() do
                if child:IsA("Accessory") then
                    local Handle = child:FindFirstChild("Handle")

                    if t.instanceIsA("BasePart")(Handle) and PrimaryPart then
                        for _, v7 in Workspace:GetPartsInPart(PrimaryPart) do
                            if v7 == Handle then
                                v7:ApplyImpulse((Vector3.new(0, 0, v6)))
                            end
                        end
                    end
                elseif child:IsA("BasePart") and child ~= clone.PrimaryPart and PrimaryPart then
                    for _, v8 in Workspace:GetPartsInPart(PrimaryPart) do
                        if v8 == child then
                            v8:ApplyImpulse((Vector3.new(0, 0, v6)))
                        end
                    end
                end
            end

            local clone3 = ReplicatedStorage.Assets.Effects.SweepDustEffect:Clone()

            clone3.Position = clone:GetPivot().Position - Vector3.new(0, 1, 0)
            clone3.Parent = Workspace
            clone3.Anchored = true
            clone3.DustParticle.EmissionDirection = v5
            clone3.DustParticle.Transparency = NumberSequence.new(0.5, 0.75)
            clone3.DustParticle:Emit(10)
            task.delay(1, function() -- line: 117
                -- upvalues: clone3 (copy)
                clone3:Destroy()
            end)
            AudioManager:playAudio(RandomUtil.fromList(GameSound.BROOM_SWEEP_EFFECT_1, GameSound.BROOM_SWEEP_EFFECT_2, GameSound.BROOM_SWEEP_EFFECT_3, GameSound.BROOM_SWEEP_EFFECT_4), {
                rollOffMaxDistance = 40,
                volumeMultiplier = 0.8,
                parent = clone2.PrimaryPart,
                category = AudioCategory.COSMETICS
            })
        end)
        task.delay(4, function() -- line: 128
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end)
    end

    return v3
end

return self
