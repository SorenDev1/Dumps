-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RankCategory = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-category").RankCategory
local RankDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-division").RankDivision
local t2 = {
    [RankDivision.BRONZE_1] = 0,
    [RankDivision.BRONZE_2] = 150,
    [RankDivision.BRONZE_3] = 300,
    [RankDivision.BRONZE_4] = 450,
    [RankDivision.SILVER_1] = 600,
    [RankDivision.SILVER_2] = 800,
    [RankDivision.SILVER_3] = 1000,
    [RankDivision.SILVER_4] = 1200,
    [RankDivision.GOLD_1] = 1400,
    [RankDivision.GOLD_2] = 1600,
    [RankDivision.GOLD_3] = 1750,
    [RankDivision.GOLD_4] = 1900,
    [RankDivision.PLATINUM_1] = 2000,
    [RankDivision.PLATINUM_2] = 2100,
    [RankDivision.PLATINUM_3] = 2200,
    [RankDivision.PLATINUM_4] = 2300,
    [RankDivision.DIAMOND_1] = 2350,
    [RankDivision.DIAMOND_2] = 2400,
    [RankDivision.DIAMOND_3] = 2450,
    [RankDivision.DIAMOND_4] = 2450,
    [RankDivision.EMERALD_1] = 2475,
    [RankDivision.EMERALD_2] = 2475,
    [RankDivision.EMERALD_3] = 2475,
    [RankDivision.EMERALD_4] = 2475,
    [RankDivision.NIGHTMARE_1] = 2500
}
local t1 = {
    oldS14GlickoTable = {
        [RankDivision.BRONZE_1] = 0,
        [RankDivision.BRONZE_2] = 100,
        [RankDivision.BRONZE_3] = 200,
        [RankDivision.BRONZE_4] = 300,
        [RankDivision.SILVER_1] = 400,
        [RankDivision.SILVER_2] = 480,
        [RankDivision.SILVER_3] = 560,
        [RankDivision.SILVER_4] = 640,
        [RankDivision.GOLD_1] = 720,
        [RankDivision.GOLD_2] = 800,
        [RankDivision.GOLD_3] = 880,
        [RankDivision.GOLD_4] = 960,
        [RankDivision.PLATINUM_1] = 1040,
        [RankDivision.PLATINUM_2] = 1090,
        [RankDivision.PLATINUM_3] = 1140,
        [RankDivision.PLATINUM_4] = 1190,
        [RankDivision.DIAMOND_1] = 1250,
        [RankDivision.DIAMOND_2] = 1310,
        [RankDivision.DIAMOND_3] = 1370,
        [RankDivision.DIAMOND_4] = 1430,
        [RankDivision.EMERALD_1] = 1490,
        [RankDivision.EMERALD_2] = 1490,
        [RankDivision.EMERALD_3] = 1490,
        [RankDivision.EMERALD_4] = 1490,
        [RankDivision.NIGHTMARE_1] = 1600
    }
}
local t3 = {
    [RankDivision.BRONZE_1] = 0,
    [RankDivision.BRONZE_2] = 100,
    [RankDivision.BRONZE_3] = 200,
    [RankDivision.BRONZE_4] = 300,
    [RankDivision.SILVER_1] = 400,
    [RankDivision.SILVER_2] = 480,
    [RankDivision.SILVER_3] = 560,
    [RankDivision.SILVER_4] = 640,
    [RankDivision.GOLD_1] = 720,
    [RankDivision.GOLD_2] = 800,
    [RankDivision.GOLD_3] = 880,
    [RankDivision.GOLD_4] = 960,
    [RankDivision.PLATINUM_1] = 1040,
    [RankDivision.PLATINUM_2] = 1110,
    [RankDivision.PLATINUM_3] = 1180,
    [RankDivision.PLATINUM_4] = 1250,
    [RankDivision.DIAMOND_1] = 1310,
    [RankDivision.DIAMOND_2] = 1380,
    [RankDivision.DIAMOND_3] = 1450,
    [RankDivision.DIAMOND_4] = 1520,
    [RankDivision.EMERALD_1] = 1580,
    [RankDivision.EMERALD_2] = 1640,
    [RankDivision.EMERALD_3] = 1700,
    [RankDivision.EMERALD_4] = 1760,
    [RankDivision.NIGHTMARE_1] = 1840
}

t1.currentGlickoRatingTable = t3

local t4 = {
    [RankCategory.RANKED_BETA] = t2,
    [RankCategory.RANKED_S4] = t2,
    [RankCategory.RANKED_S5] = t2,
    [RankCategory.RANKED_S6] = t2,
    [RankCategory.RANKED_S7] = t2,
    [RankCategory.RANKED_S8] = t2,
    [RankCategory.RANKED_S9] = t2,
    [RankCategory.RANKED_S10] = t2,
    [RankCategory.RANKED_S11] = t2,
    [RankCategory.RANKED_S12] = t2,
    [RankCategory.RANKED_S13] = t2,
    [RankCategory.RANKED_S14] = t3,
    [RankCategory.RANKED_S15] = t3,
    [RankCategory.RANKED_S16] = t3,
    [RankCategory.RANKED_S17] = t3,
    [RankCategory.RANKED_S18] = t3
}

t1.getRatingTable = function(p1) -- line: 109
    -- upvalues: t4 (copy)
    return t4[p1]
end

return {
    GlickoRatings = t1
}
