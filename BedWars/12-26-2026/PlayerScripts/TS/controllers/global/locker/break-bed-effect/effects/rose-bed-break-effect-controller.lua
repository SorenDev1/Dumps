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
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "RoseBedBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.ROSE)
    p1.Name = "RoseBedBreakEffectController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, _) -- line: 34
    -- upvalues: AudioManager (copy), KnitClient (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy)
    p3.maid:GiveTask(task.spawn(function() -- line: 35
        -- upvalues: p3 (copy), p5 (copy), p6 (copy), AudioManager (copy), KnitClient (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy)
        local v3 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p6)

        p3.maid:GiveTask(v3)

        if v3 then
            v3.Name = "BedBreakEffectBedClone"
            v3:PivotTo(p5)
            v3.Parent = Workspace

            local Descendants = v3:GetDescendants()

            local function v4(p8) -- line: 43
                if p8:IsA("MeshPart") then
                    p8.LocalTransparencyModifier = 0.5
                end
            end

            for v5, v6 in Descendants do
                local _ = v5 - 1

                if v6:IsA("MeshPart") then
                    v6.LocalTransparencyModifier = 0.5
                end
            end

            task.delay(5, function() -- line: 51
                -- upvalues: v3 (copy)
                v3:Destroy()
            end)
        end

        local clone = ReplicatedStorage.Assets.Effects.RoseBedBreakEffect:Clone()

        clone:PivotTo(p5)
        clone.Parent = Workspace

        local PrimaryPart = clone.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart:WaitForChild("Model", 1)

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart:GetChildren()
            end
        end

        if not PrimaryPart then
            return nil
        end

        AudioManager:playAudio(GameSound.FLOWER_BLOOM, {
            position = p5.Position
        })

        local function v7(p9) -- line: 72
            -- upvalues: Linear (copy), default (copy)
            local Size = p9.Size
            local v8 = p9.Size * math.random(1.5, 3)

            default(math.random(1, 2), Linear, function(p10) -- line: 77
                -- upvalues: p9 (copy)
                p9.Size = p10
            end, Size, v8)
        end

        for v10, v11 in PrimaryPart do
            v7(v11, v10 - 1, PrimaryPart)
        end

        task.delay(2.5, function() -- line: 84
            -- upvalues: v3 (copy), clone (copy), PrimaryPart (ref), Linear (copy), default (copy)
            local function v12(p11) -- line: 91
                -- upvalues: Linear (copy), default (copy)
                local ParticleEmitter = p11:FindFirstChildOfClass("ParticleEmitter")

                if ParticleEmitter then
                    ParticleEmitter:Emit(5)
                end

                default(0.5, Linear, function(p12) -- line: 96
                    -- upvalues: p11 (copy)
                    p11.Transparency = p12
                end, 0, 1)
            end

            for v13, v14 in PrimaryPart do
                v12(v14, v13 - 1, PrimaryPart)
            end

            local PrimaryPart2 = clone.PrimaryPart

            if PrimaryPart2 ~= nil then
                PrimaryPart2 = PrimaryPart2:FindFirstChild("Flower_Bouquet")
            end

            if PrimaryPart2 then
                local PrimaryPart = PrimaryPart2

                default(0.5, Linear, function(p13) -- line: 109
                    -- upvalues: PrimaryPart (copy)
                    PrimaryPart.Transparency = p13
                end, 0, 1)
            end

            v3:Destroy()
        end)
        task.delay(5, function() -- line: 115
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end))
end

KnitClient.CreateController(self.new())

return nil
