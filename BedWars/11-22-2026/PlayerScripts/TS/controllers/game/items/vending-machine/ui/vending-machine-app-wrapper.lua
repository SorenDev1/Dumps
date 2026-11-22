-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local VendingMachineApp = RuntimeLib.import(script, script.Parent, "vending-machine-app").VendingMachineApp

local function v1(p1, p2) -- line: 7
    -- upvalues: Maid (copy), src (copy), VendingMachineApp (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.vendingMachine:GetAttribute("VendingMachineState"))
    local v4, v5 = useState(p1.vendingMachine:GetAttribute("ChoosenReward"))
    local v6, v7 = useState(p1.vendingMachine:GetAttribute("VendingMachineDispenseTime"))

    useEffect(function() -- line: 13
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), Maid (copy)
        local v8 = Maid.new()

        v8:GiveTask(p1.vendingMachine:GetAttributeChangedSignal("VendingMachineState"):Connect(function() -- line: 15
            -- upvalues: p1 (copy), v3 (copy)
            v3(p1.vendingMachine:GetAttribute("VendingMachineState"))
        end))
        v8:GiveTask(p1.vendingMachine:GetAttributeChangedSignal("ChoosenReward"):Connect(function() -- line: 18
            -- upvalues: p1 (copy), v5 (copy)
            v5(p1.vendingMachine:GetAttribute("ChoosenReward"))
        end))
        v8:GiveTask(p1.vendingMachine:GetAttributeChangedSignal("VendingMachineDispenseTime"):Connect(function() -- line: 21
            -- upvalues: p1 (copy), v7 (copy)
            v7(p1.vendingMachine:GetAttribute("VendingMachineDispenseTime"))
        end))

        return function() -- line: 24
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end, {})

    return src.createElement(VendingMachineApp, {
        vendingMachineState = v2,
        choosenReward = v4,
        soundPosition = p1.vendingMachine.Position,
        dispenseTime = v6
    })
end

return {
    VendingMachineAppWrapper = src2.new(src)(v1)
}
