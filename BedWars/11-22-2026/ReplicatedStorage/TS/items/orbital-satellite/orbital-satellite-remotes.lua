-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return {
    OrbitalSatelliteRemotes = out.Definitions.Namespace({
        AimSatellite = out.Definitions.ClientToServerEvent(),
        ExitSatellite = out.Definitions.ClientToServerEvent()
    })
}
