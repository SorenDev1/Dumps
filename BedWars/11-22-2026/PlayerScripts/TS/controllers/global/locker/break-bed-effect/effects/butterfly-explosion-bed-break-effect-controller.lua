-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "ButterflyExplosionBedBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.BUTTERFLY_EXPLOSION)
    p1.Name = "ButterflyExplosionBedBreakEffectController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, p7) -- line: 35
    task.spawn(function() -- line: 36
        -- upvalues: p3 (copy), p5 (copy), p6 (copy), p7 (copy)
        p3:createEffect(p5, p7, p6)
    end)
end

function self.createEffect(p8, p9, _, p11) -- line: 40
    -- upvalues: AudioManager (copy), KnitClient (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy)
    local v3 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p11)

    if not v3 then
        return nil
    end

    v3.Name = "BedBreakEffectBedClone"
    v3:PivotTo(p9)

    local Root = v3:FindFirstChild("Root")

    if Root ~= nil then
        local Descendants = Root:GetDescendants()

        local function v4(p12) -- line: 51
            if p12:IsA("BasePart") then
                p12.Transparency = 0.55
            end
        end

        for v5, v6 in Descendants do
            local _ = v5 - 1

            if v6:IsA("BasePart") then
                v6.Transparency = 0.55
            end
        end
    end

    v3.Parent = Workspace

    if Root ~= nil then
        local Descendants = Root:GetDescendants()

        local function v7(p13) -- line: 64
            -- upvalues: Linear (copy), default (copy)
            if p13:IsA("BasePart") then
                default(1, Linear, function(p14) -- line: 66
                    -- upvalues: p13 (copy)
                    p13.Transparency = p14
                end, 0, 1)
            end
        end

        for v8, v9 in Descendants do
            local _ = v8 - 1

            if v9:IsA("BasePart") then
                default(1, Linear, function(p15) -- line: 66
                    -- upvalues: v9 (copy)
                    v9.Transparency = p15
                end, 0, 1)
            end
        end
    end

    p8.maid:GiveTask(v3)

    local clone = ReplicatedStorage.Assets.Effects.AeryBedEffect:Clone()

    clone:PivotTo(p9)
    clone.Parent = Workspace
    p8.maid:GiveTask(clone)
    EffectUtil:playInstanceEffects({
        clone
    }, {
        destroyAfterSec = 4
    })

    local v10 = AudioManager:playAudio(GameSound.AERY_BUTTERFLY_SOUND_EFFECT, {
        position = p9.Position
    })

    p8.maid:GiveTask(v10)
    p8.maid:GiveTask(task.delay(4, function() -- line: 87
        -- upvalues: p8 (copy)
        p8.maid:DoCleaning()
    end))
end

KnitClient.CreateController(self.new())

return nil
