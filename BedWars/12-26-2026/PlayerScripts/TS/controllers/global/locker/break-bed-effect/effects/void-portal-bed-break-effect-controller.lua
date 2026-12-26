-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InExpo, OutExpo, OutQuart = v1.InExpo, v1.OutExpo, v1.OutQuart
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "VoidPortalBedBreakEffectController"
    end,
    __index = BreakBedEffectController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: BedBreakEffectType (copy), BreakBedEffectController (copy)
    BreakBedEffectController.constructor(p1, BedBreakEffectType.VOID_PORTAL)
    p1.Name = "VoidPortalBedBreakEffectController"
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6, _) -- line: 39
    p3:createEffect(p5, p6)
end

function self.createEffect(p8, p9, p10) -- line: 42
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), InExpo (copy), OutExpo (copy), OutQuart (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), GameSound (copy)
    p8.maid:GiveTask(task.spawn(function() -- line: 43
        -- upvalues: p8 (copy), p9 (copy), p10 (copy), KnitClient (copy), InExpo (copy), OutExpo (copy), OutQuart (copy), ReplicatedStorage (copy), Workspace (copy), default (copy)
        local v4 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p10)

        p8.maid:GiveTask(v4)

        if not v4 then
            return
        end

        v4.Name = "BedBreakEffectBedClone"
        v4:PivotTo(p9)
        v4.Parent = Workspace

        local clone = ReplicatedStorage.Assets.Effects.VoidBedParticles:Clone()

        for v5, descendant in (clone:GetDescendants()) do
            local _ = v5 - 1

            descendant.Parent = v4:WaitForChild("Bed", 1)
        end

        p8.maid:GiveTask(task.delay(5, function() -- line: 58
            -- upvalues: v4 (copy), clone (copy)
            clone:Destroy()
            v4:Destroy()
        end))
        p8.maid:GiveTask(task.spawn(function() -- line: 62
            -- upvalues: v4 (copy), InExpo (copy), OutQuart (copy), default (copy)
            default(2, OutQuart, function(p11) -- line: 63
                -- upvalues: v4 (copy)
                v4:ScaleTo(p11)
            end, 1, 1.5):Wait()
            default(1.5, InExpo, function(p12) -- line: 67
                -- upvalues: v4 (copy)
                v4:ScaleTo(p12)
            end, 1.5, 0.01):Play()
        end))
        p8.maid:GiveTask(task.spawn(function() -- line: 73
            -- upvalues: v4 (copy), OutExpo (copy), default (copy)
            local function v6(p13) -- line: 74
                -- upvalues: v4 (copy)
                v4:PivotTo(p13)
            end

            local Pivot = v4:GetPivot()
            local Pivot2 = v4:GetPivot()
            local v7 = CFrame.Angles(5.235987755982989, 1.7453292519943295, 5.235987755982989)

            default(2.25, OutExpo, v6, Pivot, (Pivot2 + Vector3.new(0, 4, 0)) * v7):Wait()

            local function v8(p14) -- line: 83
                -- upvalues: v4 (copy)
                v4:PivotTo(p14)
            end

            local Pivot3 = v4:GetPivot()
            local Pivot4 = v4:GetPivot()
            local v9 = CFrame.Angles(-1.7453292519943295, -0.8726646259971648, -5.235987755982989)

            default(0.75, OutExpo, v8, Pivot3, (Pivot4 - Vector3.new(0, 7, 0)) * v9):Play()
        end))
        p8.maid:GiveTask(task.delay(2.5, function() -- line: 94
            -- upvalues: v4 (copy), OutExpo (copy), default (copy)
            default(1, OutExpo, function(p15) -- line: 95
                -- upvalues: v4 (copy)
                for v10, descendant in (v4:GetDescendants()) do
                    local _ = v10 - 1

                    if descendant:IsA("MeshPart") then
                        descendant.LocalTransparencyModifier = p15
                    end
                end
            end, 0, 1):Play()
        end))
    end))

    local clone = ReplicatedStorage.Assets.Effects.BedVoidPortal:Clone()

    clone:PivotTo(p9 - Vector3.new(0, 0.5, 0))
    p8.maid:GiveTask(clone)

    local Descendants = clone:GetDescendants()

    local function v11(p16) -- line: 117
        -- upvalues: OutQuart (copy), default (copy)
        if p16:IsA("BasePart") then
            local Size = p16.Size

            p16.Size = Size * 0.01
            default(0.3, OutQuart, function(p17) -- line: 122
                -- upvalues: p16 (copy)
                p16.Size = p17
            end, Size * 0.01, Size):Play()
        end
    end

    for v12, v13 in Descendants do
        v11(v13, v12 - 1, Descendants)
    end

    clone.Parent = Workspace
    p8.maid:GiveTask(task.delay(0.2, function() -- line: 131
        -- upvalues: p8 (copy), p9 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
        p8.maid:GiveTask(AudioManager:playAudio(GameSound.VOID_PORTAL_ENTER, {
            position = p9.Position,
            category = AudioCategory.COSMETICS
        }))
    end))
    p8.maid:GiveTask(task.delay(2.5, function() -- line: 137
        -- upvalues: p8 (copy), p9 (copy), AudioCategory (copy), AudioManager (copy), GameSound (copy)
        p8.maid:GiveTask(AudioManager:playAudio(GameSound.VOID_PORTAL_TELEPORT, {
            position = p9.Position,
            category = AudioCategory.COSMETICS
        }))
    end))
    p8.maid:GiveTask(task.delay(5, function() -- line: 143
        -- upvalues: clone (copy)
        clone:Destroy()
        clone.Parent = nil
    end))
end

KnitClient.CreateController(self.new())

return nil
