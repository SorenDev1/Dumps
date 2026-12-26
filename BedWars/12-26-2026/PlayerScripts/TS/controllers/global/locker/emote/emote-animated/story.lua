-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutCirc, OutExpo = v1.Linear, v1.OutCirc, v1.OutExpo
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil

return function(_) -- line: 19
    -- upvalues: GameQueryUtil (copy), Linear (copy), OutCirc (copy), OutExpo (copy), Maid (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), BLOCK_SIZE (copy), WeldUtil (copy)
    local v2 = Maid.new()

    task.spawn(function() -- line: 21
        -- upvalues: RunService (copy)
        RunService:Run()
    end)

    local v3 = CFrame.new(30.913, 300.437, 469.703)
    local t1 = {
        Name = "Baseplate",
        Size = Vector3.new(30, 1, 30),
        Material = Enum.Material.SmoothPlastic,
        Position = v3.Position - Vector3.new(0, 8, 0)
    }

    t1.Anchored = true
    t1.Parent = Workspace

    local v4 = make("Part", t1)

    v4.Parent = Workspace
    v2:GiveTask(v4)

    local clone = ReplicatedStorage.Assets.BaseR15Rig:Clone()

    clone.PrimaryPart.Anchored = true
    clone.Name = "AnimatedEmoteCharacter"
    clone.Parent = Workspace
    clone:PivotTo(v3)
    v2:GiveTask(function() -- line: 46
        -- upvalues: clone (copy)
        clone:Destroy()
    end)

    local v5 = GameAnimationUtil:getAssetId(AnimationType.GRIM_REAPER_DEAD_TO_ME_EMOTE)
    local Animator = clone.Humanoid.Animator

    if not clone.PrimaryPart then
        return nil
    end

    local Humanoid = clone.Humanoid

    if not Humanoid then
        return nil
    end

    local clone2 = ReplicatedStorage.Assets.Misc.ReaperScythe:Clone()

    clone2.Parent = clone

    local Descendants = clone2:GetDescendants()

    local function v6(p2) -- line: 63
        -- upvalues: GameQueryUtil (copy)
        if p2:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(p2, true)
            p2.Transparency = 1
        end
    end

    for v7, v8 in Descendants do
        local _ = v7 - 1

        if v8:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(v8, true)
            v8.Transparency = 1
        end
    end

    WeldUtil:weldCharacterAccessories(clone)

    local clone3

    v2:GiveTask((Animator.AnimationPlayed:Connect(function(p3) -- line: 76
        -- upvalues: v2 (copy), v5 (copy), clone2 (copy), clone3 (ref), Linear (copy), OutExpo (copy), default (copy)
        local Animation = p3.Animation

        if Animation ~= nil then
            Animation = Animation.AnimationId
        end

        if Animation ~= v5 then
            return nil
        end

        v2:GiveTask(if p3 == nil then p3 else p3:GetMarkerReachedSignal("scythe_spawn"):Connect(function() -- line: 87
            -- upvalues: v2 (copy), clone2 (copy), Linear (copy), default (copy)
            default(1, Linear, function(p4) -- line: 88
                -- upvalues: clone2 (copy)
                for v10, descendant in (clone2:GetDescendants()) do
                    local _ = v10 - 1

                    if descendant:IsA("BasePart") then
                        descendant.Transparency = p4
                    end
                end
            end, 1, 0)
            v2:GiveTask(clone2)
        end))
        v2:GiveTask(if p3 == nil then p3 else p3:GetMarkerReachedSignal("scythe_hide"):Connect(function() -- line: 106
            -- upvalues: clone2 (copy), clone3 (ref), Linear (copy), OutExpo (copy), default (copy)
            default(0.3, OutExpo, function(p5) -- line: 107
                -- upvalues: clone2 (copy)
                for v12, descendant in (clone2:GetDescendants()) do
                    local _ = v12 - 1

                    if descendant:IsA("BasePart") then
                        descendant.Transparency = p5
                    end
                end
            end, 0, 1)
            default(1, Linear, function(p6) -- line: 118
                -- upvalues: clone3 (ref)
                for v13, descendant in (clone3:GetDescendants()) do
                    local _ = v13 - 1

                    if not descendant:IsA("BasePart") or descendant.Transparency == 1 then
                        if descendant:IsA("TextLabel") then
                            descendant.TextTransparency = p6
                        end
                    else
                        descendant.Transparency = p6
                    end
                end
            end, 0, 1)
        end))
    end)))

    local _CFrame = clone.PrimaryPart.CFrame
    local v14 = clone.PrimaryPart.CFrame.RightVector * 5
    local v15 = clone.PrimaryPart.CFrame.LookVector * 1.2
    local v17 = Vector3.new(0, -Humanoid.HipHeight + 0.5, 0)
    local v18 = _CFrame + v14 - v15 + v17
    local v19 = v18 - Vector3.new(0, BLOCK_SIZE, 0)

    clone3 = ReplicatedStorage.Assets.Misc.Gravestone:Clone()
    clone3:PivotTo(v19)

    local GravestoneText = clone3.Root.GravestoneModel.Gravestone.SurfaceGui.GravestoneText

    GravestoneText.RichText = true
    GravestoneText.Text = "Your Name Here"
    clone3.Parent = Workspace
    v2:GiveTask(clone3)
    default(1, Linear, function(p7) -- line: 150
        -- upvalues: clone3 (ref)
        for v20, descendant in (clone3:GetDescendants()) do
            local _ = v20 - 1

            if not descendant:IsA("BasePart") or descendant.Transparency == 1 then
                if descendant:IsA("TextLabel") then
                    descendant.TextTransparency = p7
                end
            else
                descendant.Transparency = p7
            end
        end
    end, 1, 0)

    local n1 = 0

    v2:GiveTask(RunService.Heartbeat:Connect(function(p8) -- line: 164
        -- upvalues: n1 (ref)
        n1 += p8
    end))
    default(2, OutCirc, function(p9) -- line: 167
        -- upvalues: clone3 (ref), n1 (ref)
        local clone = clone3

        clone:PivotTo(p9 + Vector3.new((math.sin(n1 * 60) - 1) / 20, (math.sin(n1 * 70) - 1) / 20, (math.cos(n1 * 80) - 1) / 20))
    end, v19, v18)
    Animator:LoadAnimation((make("Animation", {
        AnimationId = v5
    }))):Play()
    v2:GiveTask(function() -- line: 178
        -- upvalues: RunService (copy)
        task.spawn(function() -- line: 179
            -- upvalues: RunService (copy)
            RunService:Stop()
        end)
    end)

    return function() -- line: 183
        -- upvalues: v2 (copy)
        v2:DoCleaning()
    end
end
