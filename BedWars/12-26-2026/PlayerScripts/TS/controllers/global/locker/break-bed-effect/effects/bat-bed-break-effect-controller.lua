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
        return "BatBedBreakEffectController"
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
    BreakBedEffectController.constructor(p1, BedBreakEffectType.BAT)
    p1.Name = "BatBedBreakEffectController"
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
    v3.Parent = Workspace

    local Root = v3:FindFirstChild("Root")

    if Root ~= nil then
        local Descendants = Root:GetDescendants()

        local function v4(p12) -- line: 52
            -- upvalues: Linear (copy), default (copy)
            if p12:IsA("BasePart") then
                default(1, Linear, function(p13) -- line: 54
                    -- upvalues: p12 (copy)
                    p12.Transparency = p13
                end, 0, 1)
            end
        end

        for v5, v6 in Descendants do
            local _ = v5 - 1

            if v6:IsA("BasePart") then
                default(1, Linear, function(p14) -- line: 54
                    -- upvalues: v6 (copy)
                    v6.Transparency = p14
                end, 0, 1)
            end
        end
    end

    local clone = ReplicatedStorage.Assets.Effects.BatExplosion:Clone()

    clone.Parent = v3
    clone.Position = v3:GetPivot().Position
    EffectUtil:playEffects({
        clone
    })
    p8.maid:GiveTask(AudioManager:playAudio(GameSound.BAT_EXPLOSION, {
        position = p9.Position
    }))
    p8.maid:GiveTask(v3)
end

KnitClient.CreateController(self.new())

return nil
