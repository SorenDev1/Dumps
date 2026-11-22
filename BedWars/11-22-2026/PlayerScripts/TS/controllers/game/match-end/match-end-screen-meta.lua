-- https://lua.expert

local BlitzRankUtil = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "blitz-rank", "blitz-rank-util").BlitzRankUtil

return {
    MatchEndScreensMeta = {
        [0] = {
            displayOrder = 1,
            persistent = true
        },
        [1] = {
            displayOrder = 1,
            displaySecs = 6
        },
        [2] = {
            displayOrder = 2,
            displaySecs = 8
        },
        [3] = {
            displayOrder = 3,
            displaySecs = 6,
            rankedOnly = true
        },
        [4] = {
            displayOrder = 3,
            displaySecs = 6,
            enabledQueues = { BlitzRankUtil.ACTIVE_BLITZ_RANK_QUEUE }
        },
        [5] = {
            displayOrder = 4,
            displaySecs = 8
        },
        [6] = {
            displayOrder = 5,
            displaySecs = 8
        },
        [7] = {
            displayOrder = 6,
            persistent = true
        }
    }
}
