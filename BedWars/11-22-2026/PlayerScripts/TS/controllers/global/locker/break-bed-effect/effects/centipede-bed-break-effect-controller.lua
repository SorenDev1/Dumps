-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedBreakEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "bed-break-effect", "bed-break-effect-type").BedBreakEffectType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BreakBedEffectController = RuntimeLib.import(script, script.Parent.Parent, "break-bed-effect-controller").BreakBedEffectController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "CentipedeBedBreakEffectController"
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
    BreakBedEffectController.constructor(p1, BedBreakEffectType.CENTIPEDE)
    p1.Name = "CentipedeBedBreakEffectController"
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
    -- upvalues: AudioManager (copy), KnitClient (copy), Linear (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local v3 = KnitClient.Controllers.BreakBedEffectUtilController:createBedClone(p11)

    if not v3 then
        return nil
    end

    v3.Name = "BedBreakEffectBedClone"
    v3:PivotTo(p9)

    local Root = v3:FindFirstChild("Root")

    if not Root then
        return nil
    end

    local Descendants = v3:GetDescendants()

    local function v4(p12) -- line: 54
        if p12:IsA("BasePart") and p12.CanCollide then
            p12.CanCollide = false
        end
    end

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("BasePart") and v6.CanCollide then
            v6.CanCollide = false
        end
    end

    v3.Parent = Workspace
    p8.maid:GiveTask(v3)

    local clone = ReplicatedStorage.Assets.Effects.CentipedeBedRig:Clone()

    clone:PivotTo(p9)
    make("WeldConstraint", {
        Enabled = true,
        Parent = clone.RootPart,
        Part0 = clone.RootPart,
        Part1 = Root
    })
    clone.Parent = v3
    p8.maid:GiveTask(clone)

    local v7 = AudioManager:createAudioPlayer(GameSound.CENTIPEDE_LEG_POP_OUT, {
        looping = false,
        parent = Root
    })

    p8.maid:GiveTask(v7)

    local v8 = make("PitchShiftSoundEffect", {
        Octave = 1,
        Parent = v7
    })

    p8.maid:GiveTask(v8)

    local n1 = 0
    local v9 = false

    while true do
        local v10 = n1

        if v9 then
            n1 += 1
            v10 = n1
        else
            v9 = true
        end

        if n1 < 8 then
            p8.maid:GiveTask(task.delay(n1 * 0.1, function() -- line: 99
                -- upvalues: v7 (copy), v8 (copy), v10 (ref)
                v8.Octave = v10 * 0.1 + 1
                v7:Play()
            end))
            n1 = v10
            continue
        end

        break
    end

    local v11 = GameAnimationUtil:playAnimation(clone.AnimationController.Animator, AnimationType.CENTIPEDE_BED_BREAK)
    local v12 = AudioManager:createAudioPlayer(GameSound.CENTIPEDE_STEP, {
        looping = false,
        volume = 0.7,
        parent = Root
    })

    p8.maid:GiveTask(v7)

    local v13 = make("PitchShiftSoundEffect", {
        Octave = 1,
        Parent = v12
    })

    p8.maid:GiveTask(v13)

    if v11 then
        local v14 = true

        p8.maid:GiveTask(function() -- line: 120
            -- upvalues: v14 (ref)
            v14 = false
        end)
        p8.maid:GiveTask(task.spawn(function() -- line: 123
            -- upvalues: v12 (copy), v13 (copy), v14 (ref)
            while v14 do
                v13.Octave = 1 + math.random() * 0.5
                v12:Play()
                task.wait(math.random() * 0.1)
            end
        end))
    end

    local Pivot = v3:GetPivot()

    default(3, Linear, function(p13) -- line: 132
        -- upvalues: v3 (copy), Pivot (copy)
        local v17 = Pivot + Pivot.RightVector * math.sin(p13 * 2 * 3.141592653589793 * 3)
        local v20 = CFrame.Angles(0, math.rad(math.sin(p13 * 2 * 3.141592653589793 * 3) * 5), 0)
        local LookVector = Pivot.LookVector
        local v21 = math.lerp(0, 20, p13)

        v3:PivotTo(v17 * v20 + LookVector * v21)
    end)
    p8.maid:GiveTask(task.delay(2, function() -- line: 142
        -- upvalues: v3 (copy), Root (copy), clone (copy), Linear (copy), default (copy)
        for v22, descendant in (v3:GetDescendants()) do
            local _ = v22 - 1

            if descendant:IsA("BasePart") and descendant ~= Root and descendant ~= clone.RootPart then
                default(1, Linear, function(p14) -- line: 146
                    -- upvalues: descendant (copy)
                    descendant.Transparency = p14
                end)
            end
        end
    end))
    p8.maid:GiveTask(task.delay(3, function() -- line: 155
        -- upvalues: p8 (copy)
        return p8.maid:Destroy()
    end))
end

KnitClient.CreateController(self.new())

return nil
