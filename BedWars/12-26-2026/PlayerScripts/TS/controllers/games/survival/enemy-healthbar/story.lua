-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local EnemyHealthbar = RuntimeLib.import(script, script.Parent, "enemy-healthbar").EnemyHealthbar

return function(_) -- line: 8
    -- upvalues: src (copy), ReplicatedStorage (copy), Workspace (copy), EnemyHealthbar (copy)
    local clone = ReplicatedStorage.Assets.Misc.SkeletonChristmas:Clone()

    clone:SetPrimaryPartCFrame(CFrame.new(0, 0, 0))
    clone.Parent = Workspace

    local v1 = src.mount(src.createElement("BillboardGui", {
        ExtentsOffsetWorldSpace = Vector3.new(0, 18, 0),
        MaxDistance = 200,
        Adornee = clone.PrimaryPart,
        Size = UDim2.new(0, 200, 0, 100)
    }, {
        src.createElement(EnemyHealthbar, {
            health = 500,
            maxHealth = 1000
        })
    }), clone.PrimaryPart)

    return function() -- line: 23
        -- upvalues: clone (copy), v1 (copy), src (copy)
        clone:Destroy()
        src.unmount(v1)
    end
end
