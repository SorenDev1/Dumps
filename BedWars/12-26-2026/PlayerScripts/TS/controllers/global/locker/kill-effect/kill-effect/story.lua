-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local GameQueryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").GameQueryUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local v1 = RuntimeLib.import(script, script.Parent, "effects", "carrot-splosion-kill-effect")

return function(_) -- line: 10
    -- upvalues: GameQueryUtil (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), v1 (copy)
    local v2 = Maid.new()
    local v3 = CFrame.new(30.913, 303.437, 469.703)
    local clone = ReplicatedStorage.Assets.BaseR15Rig:Clone()

    v2:GiveTask(clone)

    local clone2 = clone:Clone()

    clone2.PrimaryPart.Anchored = true
    clone2.Name = "KillEffectVictimCharacter"
    clone2.Parent = Workspace
    clone2:PivotTo(v3 + Vector3.new(0, 3, 0))
    v2:GiveTask(clone2)

    local clone3 = clone:Clone()

    clone3.PrimaryPart.Anchored = true
    clone3.Name = "KillEffectKillerCharacter"
    clone3.Parent = Workspace
    clone3:PivotTo(v3 + clone2:GetPivot().LookVector * -16)

    local t1 = {
        DisplayName = "OnlyTwentyCharacters",
        Character = clone3
    }

    v2:GiveTask(clone3)

    local t2 = {
        Name = "Baseplate",
        Size = Vector3.new(30, 1, 30),
        Material = Enum.Material.SmoothPlastic,
        Position = v3.Position - Vector3.new(0, 8, 0)
    }

    t2.Anchored = true
    t2.Parent = Workspace

    local v4 = make("Part", t2)

    v4.Parent = Workspace
    v2:GiveTask(v4)

    for _, descendant in clone2:GetDescendants() do
        if descendant:IsA("BasePart") then
            GameQueryUtil:setQueryIgnored(descendant, true)
        end
    end

    local function v5() -- line: 61
        -- upvalues: clone2 (copy), t1 (copy), v1 (copy)
        return v1.new(t1):onKill(t1, clone2, clone2:GetPivot())
    end

    local ok, result = pcall(v5)

    if ok and result then
        result:GiveTask(clone2)
        result:GiveTask(clone3)
        v2:GiveTask(result)
    end

    return function() -- line: 71
        -- upvalues: v2 (copy)
        v2:DoCleaning()
    end
end
