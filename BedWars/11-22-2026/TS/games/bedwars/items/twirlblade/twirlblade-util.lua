-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local Attribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").Attribute

return {
    TwirlbladeUtil = {
        SPIN_DAMAGE = 25,
        SPIN_HIT_RADIUS = BLOCK_SIZE * 5,
        twirlbladeAttackCountAttribute = Attribute.new("TwirlbladeAttackCount", t.optional(t.number))
    }
}
