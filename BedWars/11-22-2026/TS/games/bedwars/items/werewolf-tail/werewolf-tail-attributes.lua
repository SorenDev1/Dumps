-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local Attribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").Attribute

return {
    WerewolfTailAttributes = {
        WerewolfJumpBoostAttr = Attribute.new("WerewolfJumpBoost", t.optional(t.number)),
        WerewolfSpeedBoostAttr = Attribute.new("WerewolfSpeedBoost", t.optional(t.number)),
        WerewolfChargingHowl = Attribute.new("WerewolfChargingHowl", t.optional(t.boolean)),
        WerewolfTest1 = Attribute.new("WerewolfTest1", t.optional(t.string))
    }
}
