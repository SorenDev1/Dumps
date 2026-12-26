-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return {
    WarlockBossRemotes = out.Definitions.Namespace({
        WarlockMagicCircle = out.Definitions.ServerToClientEvent(),
        WarlockCurseAll = out.Definitions.ServerToClientEvent(),
        WarlockCurseOfUnity = out.Definitions.ServerToClientEvent(),
        WarlockSummonVoidMobs = out.Definitions.ServerToClientEvent(),
        WarlockDarkFlurry = out.Definitions.ServerToClientEvent()
    })
}
