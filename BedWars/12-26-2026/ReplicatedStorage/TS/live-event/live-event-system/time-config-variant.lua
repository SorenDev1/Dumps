-- https://lua.expert

local out = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "variant", "out")
local default, fields = out.default, out.fields

return {
    TimeConfig = default({
        betweenDates = fields(),
        startDateAndLength = fields()
    })
}
