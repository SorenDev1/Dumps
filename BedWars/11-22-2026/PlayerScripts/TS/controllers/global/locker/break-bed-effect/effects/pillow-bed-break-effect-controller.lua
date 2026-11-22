-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "PillowBedBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.PILLOW)
    p1.Name = "PillowBedBreakEffectController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, _) -- line: 38
    -- upvalues: default (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local v3 = Maid.new()

    p3.maid:GiveTask(v3)

    local v4 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p6)

    v4:PivotTo(p5)
    v4.Parent = Workspace

    local v5 = v4:WaitForChild("Root", 1)

    if not (if v5 == nil then v5 else v5:IsA("BasePart")) then
        v5 = nil
    end

    if not v5 then
        default.Warn("[PillowBedBreakEffectController] Missing Root block on " .. v4:GetFullName())
    end

    local clone = ReplicatedStorage.Assets.Effects.PillowBedBreak:Clone()

    clone.Parent = Workspace

    local Position = p5.Position

    clone:PivotTo(CFrame.new(Position + Vector3.new(2, 0, 0), p5.Position))
    v3:GiveTask(v4)
    v3:GiveTask(clone)
    AnimationUtil:playAnimation(clone, GameAnimationUtil:getAssetId(AnimationType.PILLOW_FIGHT))

    if v5 then
        local clone = ReplicatedStorage.Assets.Effects.WhiteFeatherEffect:Clone()

        clone.Parent = Workspace
        clone:PivotTo(p5)
        p3.maid:GiveTask(clone)
        p3.maid:GiveTask(task.delay(0.7, function() -- line: 68
            -- upvalues: p3 (copy), p5 (copy), clone (copy), AudioManager (copy), GameSound (copy)
            p3.maid:GiveTask(AudioManager:playAudio(GameSound.PILLOW_HIT_2, {
                rollOffMaxDistance = 300,
                volumeMultiplier = 1.8,
                position = p5.Position
            }))

            local Descendants = clone:GetDescendants()

            local function v6(p8) -- line: 75
                if p8:IsA("ParticleEmitter") then
                    p8:Emit(30)
                end
            end

            for v7, v8 in Descendants do
                local _ = v7 - 1

                if v8:IsA("ParticleEmitter") then
                    v8:Emit(30)
                end
            end
        end))

        local maid = p3.maid
        local delay = task.delay
        local v9 = v5

        maid:GiveTask(delay(0.8, function() -- line: 84
            -- upvalues: p3 (copy), p5 (copy), v9 (copy), AudioManager (copy), GameSound (copy)
            p3.maid:GiveTask(AudioManager:playAudio(GameSound.WOOD_BLOCK_BREAK, {
                rollOffMaxDistance = 300,
                position = p5.Position
            }))
            p3:createBedDebris(v9)
        end))
    end

    p3.maid:GiveTask(task.delay(0.8, function() -- line: 92
        -- upvalues: v4 (copy)
        v4:Destroy()
        v4.Parent = nil
    end))
    p3.maid:GiveTask(task.delay(1.5, function() -- line: 96
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end))
end

KnitClient.CreateController(self.new())

return nil
