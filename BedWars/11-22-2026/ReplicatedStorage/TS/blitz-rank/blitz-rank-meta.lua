-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local RankDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-division").RankDivision
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta")
local getImageSize, getRankColor = v1.getImageSize, v1.getRankColor
local RankTier = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-tier").RankTier
local t1 = {
    [RankDivision.BRONZE_1] = {
        name = "Bronze 1",
        shortName = "B1",
        tier = RankTier.BRONZE,
        color = getRankColor(RankTier.BRONZE),
        image = BedwarsImageId.BRONZE_RANK,
        imageSize = getImageSize(RankTier.BRONZE),
        nextRank = RankDivision.BRONZE_2
    },
    [RankDivision.BRONZE_2] = {
        name = "Bronze 2",
        shortName = "B2",
        tier = RankTier.BRONZE,
        color = getRankColor(RankTier.BRONZE),
        image = BedwarsImageId.BRONZE_RANK,
        imageSize = getImageSize(RankTier.BRONZE),
        prevRank = RankDivision.BRONZE_1,
        nextRank = RankDivision.SILVER_1
    },
    [RankDivision.SILVER_1] = {
        name = "Silver 1",
        shortName = "S1",
        tier = RankTier.SILVER,
        color = getRankColor(RankTier.SILVER),
        image = BedwarsImageId.SILVER_RANK,
        imageSize = getImageSize(RankTier.SILVER),
        prevRank = RankDivision.BRONZE_2,
        nextRank = RankDivision.SILVER_2
    },
    [RankDivision.SILVER_2] = {
        name = "Silver 2",
        shortName = "S2",
        tier = RankTier.SILVER,
        color = getRankColor(RankTier.SILVER),
        image = BedwarsImageId.SILVER_RANK,
        imageSize = getImageSize(RankTier.SILVER),
        prevRank = RankDivision.SILVER_1,
        nextRank = RankDivision.GOLD_1
    },
    [RankDivision.GOLD_1] = {
        name = "Gold 1",
        shortName = "G1",
        tier = RankTier.GOLD,
        color = getRankColor(RankTier.GOLD),
        image = BedwarsImageId.GOLD_RANK,
        imageSize = getImageSize(RankTier.GOLD),
        prevRank = RankDivision.SILVER_2,
        nextRank = RankDivision.GOLD_2
    },
    [RankDivision.GOLD_2] = {
        name = "Gold 2",
        shortName = "G2",
        tier = RankTier.GOLD,
        color = getRankColor(RankTier.GOLD),
        image = BedwarsImageId.GOLD_RANK,
        imageSize = getImageSize(RankTier.GOLD),
        prevRank = RankDivision.GOLD_1,
        nextRank = RankDivision.PLATINUM_1
    },
    [RankDivision.PLATINUM_1] = {
        name = "Platinum 1",
        shortName = "P1",
        tier = RankTier.PLATINUM,
        color = getRankColor(RankTier.PLATINUM),
        image = BedwarsImageId.PLATINUM_RANK,
        imageSize = getImageSize(RankTier.PLATINUM),
        prevRank = RankDivision.GOLD_2,
        nextRank = RankDivision.PLATINUM_2
    },
    [RankDivision.PLATINUM_2] = {
        name = "Platinum 2",
        shortName = "P2",
        tier = RankTier.PLATINUM,
        color = getRankColor(RankTier.PLATINUM),
        image = BedwarsImageId.PLATINUM_RANK,
        imageSize = getImageSize(RankTier.PLATINUM),
        prevRank = RankDivision.PLATINUM_1,
        nextRank = RankDivision.DIAMOND_1
    },
    [RankDivision.DIAMOND_1] = {
        name = "Diamond 1",
        shortName = "D1",
        tier = RankTier.DIAMOND,
        color = getRankColor(RankTier.DIAMOND),
        image = BedwarsImageId.DIAMOND_RANK,
        imageSize = getImageSize(RankTier.DIAMOND),
        prevRank = RankDivision.PLATINUM_2,
        nextRank = RankDivision.DIAMOND_2
    },
    [RankDivision.DIAMOND_2] = {
        name = "Diamond 2",
        shortName = "D2",
        tier = RankTier.DIAMOND,
        color = getRankColor(RankTier.DIAMOND),
        image = BedwarsImageId.DIAMOND_RANK,
        imageSize = getImageSize(RankTier.DIAMOND),
        prevRank = RankDivision.DIAMOND_1,
        nextRank = RankDivision.EMERALD_1
    },
    [RankDivision.EMERALD_1] = {
        name = "EMERALD 1",
        shortName = "E1",
        tier = RankTier.EMERALD,
        color = getRankColor(RankTier.EMERALD),
        image = BedwarsImageId.EMERALD_RANK,
        imageSize = getImageSize(RankTier.EMERALD),
        prevRank = RankDivision.DIAMOND_2
    }
}

return {
    getBlitzRankMeta = function(p1) -- getBlitzRankMeta | line: 119
        -- upvalues: RankDivision (copy), t1 (copy)
        return t1[p1] or t1[RankDivision.BRONZE_1]
    end,
    BlitzRankMeta = t1
}
