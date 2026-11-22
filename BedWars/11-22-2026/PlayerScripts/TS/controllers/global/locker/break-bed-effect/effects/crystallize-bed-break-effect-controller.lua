-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local OutExpo, OutQuad = v1.OutExpo, v1.OutQuad
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "CrystallizeBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.CRYSTALLIZE)
    p1.Name = "CrystallizeBedBreakEffectController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, p7) -- line: 40
    p3:createEffect(p5, p7, p6)
end

function self.createEffect(p8, p9, p10, p11) -- line: 43
    -- upvalues: AudioManager (copy), KnitClient (copy), OutExpo (copy), OutQuad (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy), EffectUtil (copy)
    p8.maid:GiveTask(task.spawn(function() -- line: 44
        -- upvalues: p8 (copy), p9 (copy), p11 (copy), KnitClient (copy), Workspace (copy)
        local v4 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p11)

        p8.maid:GiveTask(v4)

        if not v4 then
            return
        end

        v4.Name = "BedBreakEffectBedClone"
        v4:PivotTo(p9)
        v4.Parent = Workspace

        local Descendants = v4:GetDescendants()

        local function v5(p12) -- line: 52
            if p12:IsA("MeshPart") then
                p12.LocalTransparencyModifier = 0.5
            end
        end

        for v6, v7 in Descendants do
            local _ = v6 - 1

            if v7:IsA("MeshPart") then
                v7.LocalTransparencyModifier = 0.5
            end
        end

        task.delay(2.5, function() -- line: 60
            -- upvalues: v4 (copy)
            v4:Destroy()
        end)
    end))

    local clone = ReplicatedStorage.Assets.Effects.CrystallizeBedEffect:Clone()

    clone.Parent = Workspace

    local t4 = {
        clone.Root.PurpleCrystal,
        clone.Root.LightCrystal,
        clone.Root.MiddleCrystal
    }
    local Descendants = clone:GetDescendants()

    local function v8(p13) -- line: 70
        if p13:IsA("MeshPart") or p13:IsA("Decal") then
            p13.Transparency = 1
        end
    end

    for v9, v10 in Descendants do
        local _ = v9 - 1

        if v10:IsA("MeshPart") or v10:IsA("Decal") then
            v10.Transparency = 1
        end
    end

    clone:PivotTo(p9)
    p8.maid:GiveTask(clone)
    p8.maid:GiveTask(AudioManager:playAudio(GameSound.CRYSTALLIZE_BED, {
        rollOffMinDistance = 10,
        rollOffMaxDistance = 40,
        looped = false,
        position = p10
    }))
    p8.maid:GiveTask(task.spawn(function() -- line: 90
        -- upvalues: t4 (copy), AudioManager (copy), OutExpo (copy), default (copy), GameSound (copy)
        local function v11(p14) -- line: 91
            p14.Position -= Vector3.new(0, 6, 0)
        end

        for v12, v13 in t4 do
            local _ = v12 - 1

            v13.Position -= Vector3.new(0, 6, 0)
        end

        task.wait(1)

        local function v14(p15) -- line: 100
            -- upvalues: AudioManager (copy), OutExpo (copy), default (copy), GameSound (copy)
            task.spawn(function() -- line: 101
                -- upvalues: p15 (copy), AudioManager (copy), OutExpo (copy), default (copy), GameSound (copy)
                p15.Transparency = 0

                local Descendants = p15:GetDescendants()

                local function v15(p16) -- line: 104
                    if p16:IsA("Decal") then
                        p16.Transparency = 0
                    end
                end

                for v16, v17 in Descendants do
                    local _ = v16 - 1

                    if v17:IsA("Decal") then
                        v17.Transparency = 0
                    end
                end

                task.delay(0.2, function() -- line: 112
                    -- upvalues: p15 (copy), AudioManager (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.CRYSTAL_BED_IMPALE, {
                        rollOffMinDistance = 10,
                        rollOffMaxDistance = 40,
                        looped = false,
                        position = p15.Position
                    })
                end)
                default(1, OutExpo, function(p17) -- line: 120
                    -- upvalues: p15 (copy)
                    p15.Position = p17
                end, p15.Position, p15.Position + Vector3.new(0, 6, 0)):Play()
            end)
            task.wait(0.35)
        end

        for v19, v20 in t4 do
            local _ = v19 - 1

            task.spawn(function() -- line: 101
                -- upvalues: v20 (copy), AudioManager (copy), OutExpo (copy), default (copy), GameSound (copy)
                v20.Transparency = 0

                local Descendants = v20:GetDescendants()

                local function v21(p18) -- line: 104
                    if p18:IsA("Decal") then
                        p18.Transparency = 0
                    end
                end

                for v22, v23 in Descendants do
                    local _ = v22 - 1

                    if v23:IsA("Decal") then
                        v23.Transparency = 0
                    end
                end

                task.delay(0.2, function() -- line: 112
                    -- upvalues: v20 (copy), AudioManager (copy), GameSound (copy)
                    AudioManager:playAudio(GameSound.CRYSTAL_BED_IMPALE, {
                        rollOffMinDistance = 10,
                        rollOffMaxDistance = 40,
                        looped = false,
                        position = v20.Position
                    })
                end)
                default(1, OutExpo, function(p19) -- line: 120
                    -- upvalues: v20 (copy)
                    v20.Position = p19
                end, v20.Position, v20.Position + Vector3.new(0, 6, 0)):Play()
            end)
            task.wait(0.35)
        end
    end))

    for v25, descendant in (clone:GetDescendants()) do
        local _ = v25 - 1

        p8.maid:GiveTask(task.spawn(function() -- line: 137
            -- upvalues: t4 (copy), descendant (copy), OutQuad (copy), default (copy)
            local MeshPart = descendant:IsA("MeshPart")

            MeshPart = MeshPart and table.find(t4, descendant) == nil

            if MeshPart then
                descendant.Transparency = 1
                default(1.5, OutQuad, function(p20) -- line: 145
                    -- upvalues: descendant (copy)
                    if descendant:IsA("BasePart") then
                        descendant.Transparency = p20
                    end
                end, 1, descendant.Name == "BedCover" and 0.7 or 0):Play()
            elseif descendant:IsA("Decal") then
                descendant.Transparency = 1
                default(1.5, OutQuad, function(p21) -- line: 152
                    -- upvalues: descendant (copy)
                    if descendant:IsA("Decal") then
                        descendant.Transparency = p21
                    end
                end, 1, 0):Play()
            end
        end))
    end

    p8.maid:GiveTask(task.delay(2.5, function() -- line: 164
        -- upvalues: p8 (copy), p10 (copy), clone (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        p8.maid:GiveTask(AudioManager:playAudio(GameSound.CRYSTALLIZE_BED_BREAK, {
            rollOffMinDistance = 10,
            rollOffMaxDistance = 40,
            looped = false,
            position = p10
        }))

        local _ = {
            Color3.fromRGB(250, 98, 255),
            Color3.fromRGB(225, 116, 232),
            Color3.fromRGB(149, 101, 212),
            Color3.fromRGB(255, 206, 255),
            Color3.fromRGB(163, 86, 221),
            Color3.fromRGB(241, 73, 253)
        }
        local Descendants = clone:GetDescendants()

        local function v28(p22) -- line: 174
            -- upvalues: p8 (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
            if p22:IsA("MeshPart") then
                if p22.Name == "SmallCrystal" then
                    p22.Anchored = false

                    local clone = ReplicatedStorage.Assets.Effects.CrystalExplosion:Clone()

                    clone:PivotTo(CFrame.new(p22.Position))
                    clone.Parent = Workspace
                    p8.maid:GiveTask(clone)
                    EffectUtil:playEffects(clone:GetChildren(), nil, {
                        sizeMultiplier = p22.Size.X / 2
                    })
                    task.delay(0.6, function() -- line: 197
                        -- upvalues: p22 (copy)
                        p22:Destroy()
                    end)
                else
                    local clone = ReplicatedStorage.Assets.Effects.CrystalExplosion:Clone()

                    clone:PivotTo(CFrame.new(p22.Position))
                    clone.Parent = Workspace
                    p8.maid:GiveTask(clone)
                    EffectUtil:playEffects(clone:GetChildren(), nil, {
                        sizeMultiplier = p22.Size.X / 2
                    })
                    p22:Destroy()
                end
            end
        end

        for v29, v30 in Descendants do
            v28(v30, v29 - 1, Descendants)
        end
    end))
    p8.maid:GiveTask(task.delay(4, function() -- line: 216
        -- upvalues: clone (copy)
        clone:Destroy()
        clone.Parent = nil
    end))
end

KnitClient.CreateController(self.new())

return nil
