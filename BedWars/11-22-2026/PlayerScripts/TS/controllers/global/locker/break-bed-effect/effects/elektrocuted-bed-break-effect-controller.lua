-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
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
    __tostring = function() -- __tostring | line: 20
        return "ElectrocutedBedBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.ELECTROCUTED)
    p1.Name = "ElectrocutedBedBreakEffectController"
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, p7) -- line: 37
    task.spawn(function() -- line: 38
        -- upvalues: p3 (copy), p5 (copy), p6 (copy), p7 (copy)
        p3:createEffect(p5, p7, p6)
    end)
end

function self.createEffect(p8, p9, _, p11) -- line: 42
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy)
    local v3 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p11)

    if not v3 then
        return nil
    end

    p8.maid:GiveTask(v3)
    v3.Name = "BedBreakEffectBedClone"
    v3:PivotTo(p9)

    local Root = v3:FindFirstChild("Root")

    if Root ~= nil then
        local Descendants = Root:GetDescendants()

        local function v4(p12) -- line: 54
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

        local function v7(p13) -- line: 67
            -- upvalues: Linear (copy), default (copy)
            if p13:IsA("BasePart") then
                default(0.5, Linear, function(p14) -- line: 69
                    -- upvalues: p13 (copy)
                    p13.Transparency = p14
                end, 0, 1)
            end
        end

        for v8, v9 in Descendants do
            local _ = v8 - 1

            if v9:IsA("BasePart") then
                default(0.5, Linear, function(p15) -- line: 69
                    -- upvalues: v9 (copy)
                    v9.Transparency = p15
                end, 0, 1)
            end
        end
    end

    p8.maid:GiveTask(v3)

    local clone = ReplicatedStorage.Assets.Effects.ElektraBedEffect:Clone()

    clone:PivotTo(p9)
    clone.Parent = Workspace
    p8.maid:GiveTask(clone)
    EffectUtil:playInstanceEffects({
        clone
    }, {
        destroyAfterSec = 5
    })
    p8.maid:GiveTask(AudioManager:playAudio(GameSound.WIZARD_LIGHTNING_STRIKE, {
        position = p9.Position,
        category = AudioCategory.COSMETICS
    }))
    p8.maid:GiveTask(task.delay(2, function() -- line: 90
        -- upvalues: clone (copy), Linear (copy), default (copy)
        local Root = clone:FindFirstChild("Root")

        if Root == nil then
            return
        end

        local Descendants = Root:GetDescendants()

        local function v10(p16) -- line: 94
            -- upvalues: Linear (copy), default (copy)
            if p16:IsA("BasePart") and p16.Name ~= "bedbreakElektra" then
                default(0.5, Linear, function(p17) -- line: 96
                    -- upvalues: p16 (copy)
                    p16.Transparency = p17
                end, 0, 1)
            end
        end

        for v11, v12 in Descendants do
            local _ = v11 - 1

            if v12:IsA("BasePart") and v12.Name ~= "bedbreakElektra" then
                default(0.5, Linear, function(p18) -- line: 96
                    -- upvalues: v12 (copy)
                    v12.Transparency = p18
                end, 0, 1)
            end
        end
    end))
    p8.maid:GiveTask(task.delay(5, function() -- line: 106
        -- upvalues: p8 (copy)
        p8.maid:DoCleaning()
    end))
end

KnitClient.CreateController(self.new())

return nil
