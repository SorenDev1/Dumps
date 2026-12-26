-- https://lua.expert

local ReplicatedStorage = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local t1 = {}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.Straight = 0
t2[0] = "Straight"
self.LeftTurn = 1
t2[1] = "LeftTurn"
self.RightTurn = 2
t2[2] = "RightTurn"
t1.LevelPieceType = self
t1.LevelPieceMeta = {
    [self.Straight] = {
        modelAsset = ReplicatedStorage.Assets.Misc.SnowboardingLevelPiece_Straight
    },
    [self.LeftTurn] = {
        modelAsset = ReplicatedStorage.Assets.Misc.SnowboardingLevelPiece_LeftTurn
    },
    [self.RightTurn] = {
        modelAsset = ReplicatedStorage.Assets.Misc.SnowboardingLevelPiece_RightTurn
    }
}

local t5 = {}
local self2 = setmetatable({}, {
    __index = t5
})

self2.Log = 0
t5[0] = "Log"
self2.Rock = 1
t5[1] = "Rock"
self2.Tree = 2
t5[2] = "Tree"
t1.ObstacleType = self2

return {
    SnowboardingMinigameUtil = t1
}
