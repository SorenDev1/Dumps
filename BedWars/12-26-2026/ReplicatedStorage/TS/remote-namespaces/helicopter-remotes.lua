-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return {
    HelicopterRemotes = out.Definitions.Namespace({
        FireMissile = out.Definitions.ClientToServerEvent(),
        ReplicateMissile = out.Definitions.ServerToClientEvent()
    })
}
