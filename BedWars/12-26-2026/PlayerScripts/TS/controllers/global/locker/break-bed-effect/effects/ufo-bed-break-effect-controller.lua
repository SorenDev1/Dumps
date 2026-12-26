-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InCirc, InExpo, Linear, OutExpo = v1.InCirc, v1.InExpo, v1.Linear, v1.OutExpo
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "UFOBreakBedEffect"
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
    BreakBedEffectController.constructor(p1, BedBreakEffectType.UFO)
    p1.Name = "UFOBreakBedEffect"
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: BreakBedEffectController (copy)
    BreakBedEffectController.KnitStart(p2)
end

function self.onBedBreak(p3, _, p5, p6) -- line: 42
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), KnitClient (copy), InCirc (copy), Linear (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), BLOCK_SIZE (copy), GameSound (copy)
    p3.maid:GiveTask(AudioManager:playAudio(GameSound.UFO_KILL_EFFECT, {
        rollOffMaxDistance = 80,
        position = p5.Position
    }))

    local v4 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p6)

    v4:PivotTo(p5)
    v4.Parent = Workspace
    p3.maid:GiveTask(v4)

    local clone = ReplicatedStorage.Assets.Misc.UFO_Silver:Clone()
    local v6 = p5.Position + Vector3.new(0, BLOCK_SIZE * 10, 0)
    local Descendants = clone:GetDescendants()

    local function v7(p7) -- line: 58
        -- upvalues: GameQueryUtil (copy)
        if p7:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(p7, true)
            p7.CanCollide = false
        end
    end

    for v8, v9 in Descendants do
        local _ = v8 - 1

        if v9:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(v9, true)
            v9.CanCollide = false
        end
    end

    clone:PivotTo(CFrame.new(v6))
    clone.Parent = Workspace
    p3.maid:GiveTask(clone)

    local connection = RunService.Heartbeat:Connect(function(_) -- line: 71
        -- upvalues: clone (copy)
        local Pivot = clone.Body:GetPivot()
        local v10 = Pivot - Pivot.Position

        clone.Body:PivotTo(CFrame.new(clone.Body:GetPivot().Position) * v10 * CFrame.Angles(0, 0.020943951023931952, 0))
    end)

    p3.maid:GiveTask(connection)
    p3.maid:GiveTask(task.spawn(function() -- line: 83
        -- upvalues: p3 (copy), p5 (copy), v4 (copy), clone (copy), v6 (copy), connection (copy), InCirc (copy), Linear (copy), default (copy), BLOCK_SIZE (copy)
        p3:tweenUFOPosition(clone, p5 + Vector3.new(0, BLOCK_SIZE * 4.4, 0), 0.3)
        p3:activateBeam(clone)
        default(1.4, Linear, function(p9) -- line: 91
            -- upvalues: v4 (copy)
            v4:PivotTo(p9)
        end, v4:GetPivot(), clone:GetPivot() * CFrame.Angles(1.2217304763960306, 10.471975511965978, -1.0471975511965976))
        default(1.4, Linear, function(p10) -- line: 98
            -- upvalues: v4 (copy)
            v4:ScaleTo(p10)
        end, 1, 0.5)
        p3.maid:GiveTask(task.delay(1.4, function() -- line: 101
            -- upvalues: v4 (copy)
            v4:Destroy()
        end))
        p3.maid:GiveTask(task.delay(1.5, function() -- line: 105
            -- upvalues: p3 (copy), clone (copy), v6 (copy), InCirc (copy)
            p3:deactivateBeam(clone)
            p3:tweenUFOPosition(clone, CFrame.new(v6), 1, InCirc)
        end))
        p3.maid:GiveTask(task.delay(3, function() -- line: 110
            -- upvalues: v4 (copy), clone (copy), connection (copy)
            v4:Destroy()
            clone:Destroy()
            connection:Disconnect()
        end))
    end))
end

function self.tweenUFOPosition(_, p12, p13, p14, p15) -- line: 117
    -- upvalues: OutExpo (copy), default (copy)
    default(if p14 == nil then 0.3 else p14, p15 or OutExpo, function(p16) -- line: 123
        -- upvalues: p12 (copy)
        return p12:PivotTo(p16)
    end, p12:GetPivot(), p13):Wait()
end

function self.activateBeam(_, p18) -- line: 127
    -- upvalues: InExpo (copy), Linear (copy), default (copy)
    default(0.5, InExpo, function(p19) -- line: 129
        -- upvalues: p18 (copy), Linear (copy)
        local Beam = p18:FindFirstChild("Beam")

        if Beam then
            Beam.Transparency = Linear(p19, 1, -0.4, 1)
        end
    end, 0, 1):Wait()
end

function self.deactivateBeam(_, p21) -- line: 136
    -- upvalues: InExpo (copy), default (copy)
    default(0.5, InExpo, function(p22) -- line: 138
        -- upvalues: p21 (copy)
        local Beam = p21:FindFirstChild("Beam")

        if Beam then
            Beam.Transparency = p22
        end
    end, p21.Beam.Transparency, 1):Wait()
end

KnitClient.CreateController(self.new())

return nil
