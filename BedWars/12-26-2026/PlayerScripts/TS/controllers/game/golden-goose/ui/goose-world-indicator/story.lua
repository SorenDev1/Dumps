-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local GooseWorldIndicatorComponent = RuntimeLib.import(script, script.Parent, "goose-world-indicator-component").GooseWorldIndicatorComponent

return function(_) -- line: 9
    -- upvalues: Maid (copy), src (copy), ReplicatedStorage (copy), Workspace (copy), GooseWorldIndicatorComponent (copy)
    local v1 = Maid.new()
    local clone = ReplicatedStorage.Assets.Misc.GoldenGoose:Clone()

    v1:GiveTask(clone)
    clone.Parent = Workspace

    local _CFrame = Workspace.CurrentCamera.CFrame

    clone:PivotTo(CFrame.new(_CFrame * Vector3.new(0, 0, -10)))

    local v2 = src.mount(src.createElement(GooseWorldIndicatorComponent, {
        gooseHolderTeamId = nil,
        despawnTime = Workspace:GetServerTimeNow() + 60,
        billboardAdornee = clone.PrimaryPart
    }), clone.PrimaryPart)

    v1:GiveTask(function() -- line: 23
        -- upvalues: v2 (copy), src (copy)
        return src.unmount(v2)
    end)

    return function() -- line: 26
        -- upvalues: v1 (copy)
        return v1:DoCleaning()
    end
end
