-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local Attribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").Attribute

return {
    BlockKickerKitAttributes = {
        BlockKickerKit_BlockCount = Attribute.new("BlockKickerKit_BlockCount", t.optional(t.number)),
        BlockKickerKit_LastBlockKickTime = Attribute.new("BlockKickerKit_LastBlockKickTime", t.optional(t.number)),
        BlockKickerKit_CurrentKickCombo = Attribute.new("BlockKickerKit_CurrentKickCombo", t.optional(t.number))
    }
}
