-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return {
    RewardCrateRemotes = out.Definitions.Namespace({
        SpawnRewardCrate = out.Definitions.ClientToServerEvent(),
        OpenRewardCrate = out.Definitions.ClientToServerEvent(),
        CrateOpened = out.Definitions.ServerToClientEvent(),
        CrateAltarDeactivated = out.Definitions.ServerToClientEvent()
    })
}
