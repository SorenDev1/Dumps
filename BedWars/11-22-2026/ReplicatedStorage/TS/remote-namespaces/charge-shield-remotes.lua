-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return (out.Definitions.Namespace({
    ChargeShieldUse = out.Definitions.ClientToServerEvent(),
    ChargeShieldActivated = out.Definitions.ServerToClientEvent(),
    ChargeShieldHit = out.Definitions.ServerToClientEvent()
}))
