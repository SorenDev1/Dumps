-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local OutExpo, SoftSpring, Spring = v1.OutExpo, v1.SoftSpring, v1.Spring
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "SarcophagusBreakBedEffect"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.SARCOPHAGUS)
    p1.Name = "SarcophagusBreakBedEffect"
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6) -- line: 42
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), SoftSpring (copy), Spring (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), BLOCK_SIZE (copy), GameSound (copy), EffectUtil (copy)
    local v4 = Maid.new()

    p3.maid:GiveTask(v4)
    p3.maid:GiveTask(AudioManager:playAudio(GameSound.SARCOPHAGUS_KILL_EFFECT, {
        rollOffMaxDistance = 80,
        position = p5.Position
    }))

    local v5 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p6)

    v5:PivotTo(p5)
    v5.Parent = Workspace
    v4:GiveTask(v5)

    local clone = ReplicatedStorage.Assets.Misc.sarcophagus:Clone()
    local Descendants = clone:GetDescendants()

    local function v6(p7) -- line: 57
        -- upvalues: GameQueryUtil (copy)
        if p7:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(p7, true)
            p7.CanCollide = false
        end
    end

    for v7, v8 in Descendants do
        local _ = v7 - 1

        if v8:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(v8, true)
            v8.CanCollide = false
        end
    end

    local Position = v5:GetPivot().Position
    local v11 = Vector3.new(0, -(select(2, clone:GetBoundingBox()).Y / 2.6), BLOCK_SIZE * 1.8)
    local v12 = CFrame.new(Position - v11) * CFrame.Angles(0, 3.141592653589793, 0)

    clone:PivotTo(v12 - Vector3.new(0, BLOCK_SIZE * 4, 0))
    clone:ScaleTo(1.25)
    clone.Parent = Workspace
    v4:GiveTask(clone)
    p3.maid:GiveTask(task.delay(0.18, function() -- line: 80
        -- upvalues: v4 (copy), clone (copy), v12 (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
        local clone2 = ReplicatedStorage.Assets.Effects.DustLandEffect:Clone()

        clone2.Parent = Workspace
        clone2.CFrame = v12 - Vector3.new(0, select(2, clone:GetBoundingBox()).Y / 2, 0)
        EffectUtil:playEffects({
            clone2
        }, nil, {
            destroyAfterSec = 3
        })
        v4:GiveTask(clone2)
    end))
    p3.maid:GiveTask(task.spawn(function() -- line: 90
        -- upvalues: p3 (copy), v4 (copy), v5 (copy), clone (copy), v12 (copy), SoftSpring (copy), Spring (copy), ReplicatedStorage (copy), Workspace (copy), BLOCK_SIZE (copy), EffectUtil (copy)
        p3:tweenCFrame(clone, v12, 0.3, Spring):Wait()

        local Pivot = clone.front:GetPivot()
        local front = clone.front
        local Pivot2 = clone.front:GetPivot()
        local v16 = CFrame.new(-3, 0, 0)
        local v17 = CFrame.Angles(0, -0.3490658503988659, 0)

        p3:tweenCFrame(front, Pivot2 * v16 * v17, 0.4, SoftSpring):Wait()

        local clone2 = ReplicatedStorage.Assets.Effects.DustLandEffect:Clone()

        clone2.Parent = Workspace
        clone2.CFrame = v12 * CFrame.Angles(1.5707963267948966, 0, 0)
        EffectUtil:playEffects({
            clone2
        }, nil, {
            destroyAfterSec = 3
        })
        v4:GiveTask(clone2)
        p3:tweenCFrame(v5, (Pivot - Vector3.new(0, -1.05, 0.8)) * CFrame.Angles(-1.5707963267948966, 3.141592653589793, 0), 0.4, SoftSpring):Wait()
        p3:tweenCFrame(clone.front, Pivot, 0.4, SoftSpring):Wait()
        v5:Destroy()
        p3:tweenCFrame(clone, v12 - Vector3.new(0, BLOCK_SIZE * 5, 0), 0.65):Wait()
        v4:DoCleaning()
    end))
end

function self.tweenCFrame(_, p9, p10, p11, p12) -- line: 124
    -- upvalues: OutExpo (copy), default (copy)
    return default(if p11 == nil then 0.3 else p11, p12 or OutExpo, function(p13) -- line: 129
        -- upvalues: p9 (copy)
        return p9:PivotTo(p13)
    end, p9:GetPivot(), p10)
end

KnitClient.CreateController(self.new())

return nil
