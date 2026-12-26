-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return (out.Definitions.Namespace({
    SendGift = out.Definitions.ServerFunction(),
    GetContentCreatorGiftTokenState = out.Definitions.ServerFunction(),
    GetGiftHistory = out.Definitions.ServerFunction(),
    GiftSent = out.Definitions.ServerToClientEvent(),
    GiftReceived = out.Definitions.ServerToClientEvent()
}))
