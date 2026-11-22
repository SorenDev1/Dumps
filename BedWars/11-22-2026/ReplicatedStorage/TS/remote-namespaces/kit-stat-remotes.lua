-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return {
    KitStatRemotes = out.Definitions.Namespace({
        GetActiveKitStats = out.Definitions.ServerFunction(),
        GetKitStats = out.Definitions.ServerAsyncFunction(),
        GetKitsStats = out.Definitions.ServerAsyncFunction(),
        GetKitContractProfile = out.Definitions.ServerAsyncFunction(),
        UpdateKitStats = out.Definitions.ServerToClientEvent()
    })
}
