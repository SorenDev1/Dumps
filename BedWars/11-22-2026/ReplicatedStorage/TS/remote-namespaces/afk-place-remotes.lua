-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return {
    AfkPlaceRemotes = out.Definitions.Namespace({
        GetAfkTimes = out.Definitions.ServerFunction(),
        PurchaseShopItem = out.Definitions.ServerFunction(),
        AfkDataUpdate = out.Definitions.ServerToClientEvent()
    })
}
