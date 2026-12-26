-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local Attribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").Attribute

return {
    BillboardTitleAttr = Attribute.new("BillboardTitle", t.optional(t.string)),
    BillboardSubtitleAttr = Attribute.new("BillboardSubtitle", t.optional(t.string)),
    BillboardSizeAttr = Attribute.new("BillboardSize", t.optional(t.UDim2)),
    BillboardMaxSizeAttr = Attribute.new("BillboardMaxSize", t.optional(t.Vector2)),
    BillboardStudsOffsetAttr = Attribute.new("BillboardStudsOffset", t.optional(t.Vector3)),
    BillboardAlwaysOnTopAttr = Attribute.new("AlwaysOnTop", t.optional(t.boolean)),
    BillboardAutomaticSizeAttr = Attribute.new("AutomaticSize", t.optional(t.boolean))
}
