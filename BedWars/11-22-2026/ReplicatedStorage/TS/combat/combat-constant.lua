-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ConstantManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ConstantManager
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE

return {
    CombatConstant = {
        RAYCAST_SWORD_CHARACTER_DISTANCE = 4.8 * BLOCK_SIZE,
        REGION_SWORD_CHARACTER_DISTANCE = 4.2 * BLOCK_SIZE
    },
    SwordsConstants = ConstantManager.registerConstants(script, {
        swordSwingBufferMultiplier = 0.4
    })
}
