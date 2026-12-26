-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, ColorUtil = out.AudioManager, out.ColorUtil
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local TeamColorHex = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "team", "team-color-hex").TeamColorHex
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

return function(_) -- line: 17
    -- upvalues: AudioManager (copy), ColorUtil (copy), Linear (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), TeamColorHex (copy), GameSound (copy)
    local v1 = Maid.new()
    local v2 = CFrame.new(30.913, 303.437, 469.703)
    local clone = ReplicatedStorage.Assets.Blocks.bed:Clone()
    local v3 = ColorUtil.hexColor(TeamColorHex.lightBlue)

    clone.Root.Bed.Color = v3
    clone.Root.Blanket.Color = ColorUtil.brighten(v3, 0.2)
    clone:PivotTo(v2)
    clone.Parent = Workspace
    v1:GiveTask(clone)

    if not clone then
        return nil
    end

    clone.Name = "BedBreakEffectBedClone"
    clone:PivotTo(v2)

    local Root = clone:FindFirstChild("Root")

    if not Root then
        return nil
    end

    local Descendants = clone:GetDescendants()

    local function v4(p2) -- line: 42
        if p2:IsA("BasePart") and p2.CanCollide then
            p2.CanCollide = false
        end
    end

    for v5, v6 in Descendants do
        local _ = v5 - 1

        if v6:IsA("BasePart") and v6.CanCollide then
            v6.CanCollide = false
        end
    end

    clone.Parent = Workspace
    v1:GiveTask(clone)

    local clone2 = ReplicatedStorage.Assets.Effects.CentipedeBedRig:Clone()

    clone2:PivotTo(v2)
    make("WeldConstraint", {
        Enabled = true,
        Parent = clone2.RootPart,
        Part0 = clone2.RootPart,
        Part1 = Root
    })
    clone2.Parent = clone
    v1:GiveTask(clone2)

    local v7 = AudioManager:createAudioPlayer(GameSound.CENTIPEDE_LEG_POP_OUT, {
        looping = false,
        parent = Root
    })

    v1:GiveTask(v7)

    local v8 = make("PitchShiftSoundEffect", {
        Octave = 1,
        Parent = v7
    })

    v1:GiveTask(v8)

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
            task.delay(n1 * 0.1, function() -- line: 87
                -- upvalues: v7 (copy), v8 (copy), v10 (ref)
                v8.Octave = v10 * 0.1 + 1
                v7:Play()
            end)
            n1 = v10
            continue
        end

        break
    end

    GameAnimationUtil:playAnimation(clone2.AnimationController.Animator, AnimationType.CENTIPEDE_BED_BREAK)

    local v11 = AudioManager:createAudioPlayer(GameSound.CENTIPEDE_STEP, {
        looping = false,
        parent = Root
    })

    v1:GiveTask(v11)
    v1:GiveTask((make("PitchShiftSoundEffect", {
        Octave = 1,
        Parent = v11
    })))

    local v12 = false
    local n2 = 0

    while true do
        if v12 then
            n2 += 1
        else
            v12 = true
        end

        if n2 < 30 then
            task.delay(n2 * math.random() * 0.1, function() -- line: 117
                -- upvalues: v7 (copy), v8 (copy)
                v8.Octave = 1 + math.random() * 0.5
                v7:Play()
            end)
            continue
        end

        break
    end

    local Pivot = clone:GetPivot()

    default(3, Linear, function(p3) -- line: 124
        -- upvalues: clone (copy), Pivot (copy)
        local v15 = Pivot + Pivot.RightVector * math.sin(p3 * 2 * 3.141592653589793 * 3)
        local v18 = CFrame.Angles(0, math.rad(math.sin(p3 * 2 * 3.141592653589793 * 3) * 5), 0)
        local LookVector = Pivot.LookVector
        local v19 = math.lerp(0, 20, p3)

        clone:PivotTo(v15 * v18 + LookVector * v19)
    end)
    task.delay(2, function() -- line: 134
        -- upvalues: clone (copy), Root (copy), clone2 (copy), Linear (copy), default (copy)
        for v20, descendant in (clone:GetDescendants()) do
            local _ = v20 - 1

            if descendant:IsA("BasePart") and descendant ~= Root and descendant ~= clone2.RootPart then
                default(1, Linear, function(p4) -- line: 138
                    -- upvalues: descendant (copy)
                    descendant.Transparency = p4
                end)
            end
        end
    end)
    task.delay(3, function() -- line: 147
        -- upvalues: v1 (copy)
        return v1:Destroy()
    end)
end
