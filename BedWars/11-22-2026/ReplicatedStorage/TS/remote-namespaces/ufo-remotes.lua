-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "net", "out")

return {
    UfoRemotes = out.Definitions.Namespace({
        TractorBeamEvent = out.Definitions.ClientToServerEvent()
    })
}
