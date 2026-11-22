-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return (out.Definitions.Namespace({
    GateOpenRequest = out.Definitions.ClientToServerEvent(),
    GraveDigRequest = out.Definitions.ClientToServerEvent(),
    FoundClue = out.Definitions.ClientToServerEvent(),
    GateOpenSuccess = out.Definitions.ServerToClientEvent(),
    GraveDigResult = out.Definitions.ServerToClientEvent(),
    ClueDiscovered = out.Definitions.ServerToClientEvent()
}))
