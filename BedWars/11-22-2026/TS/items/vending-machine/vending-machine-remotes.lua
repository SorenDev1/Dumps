-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return (out.Definitions.Namespace({
    OpenVendingMachine = out.Definitions.ServerFunction(),
    VendingMachineOpened = out.Definitions.ServerToClientEvent(),
    VendingMachineSelfDestruct = out.Definitions.ServerToClientEvent()
}))
