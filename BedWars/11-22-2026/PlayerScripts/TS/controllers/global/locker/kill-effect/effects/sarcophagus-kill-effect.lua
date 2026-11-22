-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local OutExpo, SoftSpring, Spring = v1.OutExpo, v1.SoftSpring, v1.Spring
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "SarcophagusKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 33
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, p2)
    KillEffect.setPlayDefaultKillEffect(p1, false)
end

function self.onKill(p3, _, p5, p6) -- line: 37
    -- upvalues: RuntimeLib (copy), GameQueryUtil (copy), AudioManager (copy), SoftSpring (copy), Spring (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), BLOCK_SIZE (copy), GameSound (copy), EffectUtil (copy), KillEffect (copy)
    local v4 = Maid.new()

    p5.Archivable = true

    local clone = p5:Clone()

    clone.HumanoidRootPart.Anchored = true
    clone.Parent = Workspace
    v4:GiveTask(clone)

    local PrimaryPartCFrame = clone:GetPrimaryPartCFrame()

    v4:GiveTask(AudioManager:playAudio(GameSound.SARCOPHAGUS_KILL_EFFECT, {
        rollOffMaxDistance = 80,
        position = p6.Position
    }))
    KillEffect.hideCharacter(p3, p5)

    local clone2 = ReplicatedStorage.Assets.Misc.sarcophagus:Clone()
    local Descendants = clone2:GetDescendants()

    local function v5(p7) -- line: 53
        -- upvalues: GameQueryUtil (copy)
        if p7:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(p7, true)
            p7.CanCollide = false
        end
    end

    for v6, v7 in Descendants do
        local _ = v6 - 1

        if v7:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(v7, true)
            v7.CanCollide = false
        end
    end

    local PrimaryPartCFramePosition = PrimaryPartCFrame.Position
    local v10 = Vector3.new(0, -(select(2, clone2:GetBoundingBox()).Y / 2.6), BLOCK_SIZE * 1.8)
    local v11 = CFrame.new(PrimaryPartCFramePosition - v10) * CFrame.Angles(0, 3.141592653589793, 0)

    clone2:PivotTo(v11 - Vector3.new(0, BLOCK_SIZE * 4, 0))
    clone2:ScaleTo(1.25)
    clone2.Parent = Workspace
    v4:GiveTask(clone2)
    task.delay(0.18, function() -- line: 76
        -- upvalues: v4 (copy), clone2 (copy), v11 (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
        local clone = ReplicatedStorage.Assets.Effects.DustLandEffect:Clone()

        clone.Parent = Workspace
        clone.CFrame = v11 - Vector3.new(0, select(2, clone2:GetBoundingBox()).Y / 2, 0)
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 3
        })
        v4:GiveTask(clone)
    end)

    local v15 = RuntimeLib.Promise.new(function() -- line: 86
        -- upvalues: p3 (copy), v4 (copy), clone (copy), clone2 (copy), v11 (copy), SoftSpring (copy), Spring (copy), ReplicatedStorage (copy), Workspace (copy), BLOCK_SIZE (copy), EffectUtil (copy)
        p3:tweenCFrame(clone2, v11, 0.3, Spring):Wait()

        local Pivot = clone2.front:GetPivot()
        local front = clone2.front
        local Pivot2 = clone2.front:GetPivot()
        local v16 = CFrame.new(-3, 0, 0)
        local v17 = CFrame.Angles(0, -0.3490658503988659, 0)

        p3:tweenCFrame(front, Pivot2 * v16 * v17, 0.4, SoftSpring):Wait()

        local clone3 = ReplicatedStorage.Assets.Effects.DustLandEffect:Clone()

        clone3.Parent = Workspace
        clone3.CFrame = v11 * CFrame.Angles(1.5707963267948966, 0, 0)
        EffectUtil:playEffects({
            clone3
        }, nil, {
            destroyAfterSec = 3
        })
        v4:GiveTask(clone3)
        p3:tweenCFrame(clone, Pivot - Vector3.new(0, -0.5, 0.8), 0.4, SoftSpring):Wait()
        p3:tweenCFrame(clone2.front, Pivot, 0.4, SoftSpring):Wait()
        clone:Destroy()
        p3:tweenCFrame(clone2, v11 - Vector3.new(0, BLOCK_SIZE * 5, 0), 0.65):Wait()
        v4:DoCleaning()
    end)

    v4:GiveTask(function() -- line: 117
        -- upvalues: v15 (copy)
        return v15:cancel()
    end)

    return v4
end

function self.tweenCFrame(_, p9, p10, p11, p12) -- line: 122
    -- upvalues: OutExpo (copy), default (copy)
    return default(if p11 == nil then 0.3 else p11, p12 or OutExpo, function(p13) -- line: 127
        -- upvalues: p9 (copy)
        return p9:PivotTo(p13)
    end, p9:GetPivot(), p10)
end

return self
