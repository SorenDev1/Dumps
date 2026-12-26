-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RankCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-category").RankCategory
local RankCategoryMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-category-meta").RankCategoryMeta
local RANKED_S18 = RankCategory.RANKED_S18

return {
    RankUtil = {
        activeRankCategory = RANKED_S18,
        activeRankMeta = RankCategoryMeta[RANKED_S18],
        previousRankCategory = RankCategory.RANKED_S17,
        NUM_PROVISIONAL_MATCHES = 5
    }
}
