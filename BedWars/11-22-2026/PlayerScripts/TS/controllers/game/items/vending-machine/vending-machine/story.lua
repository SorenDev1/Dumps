-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local VendingMachineRewardId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "vending-machine", "vending-machine-reward").VendingMachineRewardId
local VendingMachineState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "vending-machine", "vending-machine-state").VendingMachineState
local VendingMachineApp = RuntimeLib.import(script, script.Parent, "ui", "vending-machine-app").VendingMachineApp

local function v1(_, p2) -- line: 10
    -- upvalues: src (copy), Workspace (copy), VendingMachineRewardId (copy), VendingMachineState (copy), VendingMachineApp (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = useState(VendingMachineState.IDLE)
    local v3 = useState(VendingMachineRewardId.DODO_BIRD)

    useEffect(function() -- line: 15
        local v4 = true

        return function() -- line: 22
            -- upvalues: v4 (ref)
            v4 = false
        end
    end)

    return src.createElement(VendingMachineApp, {
        vendingMachineState = v2,
        choosenReward = v3,
        dispenseTime = Workspace:GetServerTimeNow() + 4
    })
end

local v5 = src2.new(src)(v1)

return function(p3) -- line: 33
    -- upvalues: Empty (copy), src (copy), v5 (copy)
    local v6 = src.mount(src.createElement(Empty, {
        Size = UDim2.fromScale(0.8, 0.8)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 0.7727110794442466
        }),
        src.createElement(v5)
    }), p3)

    return function() -- line: 42
        -- upvalues: v6 (copy), src (copy)
        src.unmount(v6)
    end
end
