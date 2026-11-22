-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local RankDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-division").RankDivision
local RankTier = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-tier").RankTier

local function v1(p1) -- line: 6
    -- upvalues: RankTier (copy)
    if p1 == RankTier.BRONZE then
        return Color3.fromRGB(140, 74, 47)
    end

    if p1 == RankTier.SILVER then
        return Color3.fromRGB(207, 207, 207)
    end

    if p1 == RankTier.GOLD then
        return Color3.fromRGB(253, 228, 0)
    end

    if p1 == RankTier.PLATINUM then
        return Color3.fromRGB(0, 253, 192)
    end

    if p1 == RankTier.DIAMOND then
        return Color3.fromRGB(53, 243, 255)
    end

    if p1 == RankTier.EMERALD then
        return Color3.fromRGB(8, 199, 0)
    end

    if p1 == RankTier.NIGHTMARE then
        return Color3.fromRGB(87, 0, 173)
    end

    return Color3.fromRGB(140, 74, 47)
end

local function v2(p2) -- line: 32
    -- upvalues: RankTier (copy)
    if p2 == RankTier.BRONZE or p2 == RankTier.SILVER then
        return UDim2.fromScale(0.8, 0.8)
    end

    if p2 == RankTier.GOLD then
        return UDim2.fromScale(0.85, 0.85)
    end

    if p2 == RankTier.PLATINUM then
        return UDim2.fromScale(0.9, 0.9)
    end

    if p2 ~= RankTier.DIAMOND and p2 ~= RankTier.EMERALD and p2 == RankTier.NIGHTMARE then
    end

    return UDim2.fromScale(1, 1)
end

return {
    getRankColor = v1,
    getImageSize = v2,
    RankMeta = {
        [RankDivision.BRONZE_1] = {
            name = "Bronze 1",
            shortName = "B1",
            tier = RankTier.BRONZE,
            color = v1(RankTier.BRONZE),
            image = BedwarsImageId.BRONZE_RANK,
            imageSize = v2(RankTier.BRONZE),
            nextRank = RankDivision.BRONZE_2
        },
        [RankDivision.BRONZE_2] = {
            name = "Bronze 2",
            shortName = "B2",
            tier = RankTier.BRONZE,
            color = v1(RankTier.BRONZE),
            image = BedwarsImageId.BRONZE_RANK,
            imageSize = v2(RankTier.BRONZE),
            prevRank = RankDivision.BRONZE_1,
            nextRank = RankDivision.BRONZE_3
        },
        [RankDivision.BRONZE_3] = {
            name = "Bronze 3",
            shortName = "B3",
            tier = RankTier.BRONZE,
            color = v1(RankTier.BRONZE),
            image = BedwarsImageId.BRONZE_RANK,
            imageSize = v2(RankTier.BRONZE),
            prevRank = RankDivision.BRONZE_2,
            nextRank = RankDivision.BRONZE_4
        },
        [RankDivision.BRONZE_4] = {
            name = "Bronze 4",
            shortName = "B4",
            tier = RankTier.BRONZE,
            color = v1(RankTier.BRONZE),
            image = BedwarsImageId.BRONZE_RANK,
            imageSize = v2(RankTier.BRONZE),
            prevRank = RankDivision.BRONZE_3,
            nextRank = RankDivision.SILVER_1
        },
        [RankDivision.SILVER_1] = {
            name = "Silver 1",
            shortName = "S1",
            tier = RankTier.SILVER,
            color = v1(RankTier.SILVER),
            image = BedwarsImageId.SILVER_RANK,
            imageSize = v2(RankTier.SILVER),
            prevRank = RankDivision.BRONZE_4,
            nextRank = RankDivision.SILVER_2
        },
        [RankDivision.SILVER_2] = {
            name = "Silver 2",
            shortName = "S2",
            tier = RankTier.SILVER,
            color = v1(RankTier.SILVER),
            image = BedwarsImageId.SILVER_RANK,
            imageSize = v2(RankTier.SILVER),
            prevRank = RankDivision.SILVER_1,
            nextRank = RankDivision.SILVER_3
        },
        [RankDivision.SILVER_3] = {
            name = "Silver 3",
            shortName = "S3",
            tier = RankTier.SILVER,
            color = v1(RankTier.SILVER),
            image = BedwarsImageId.SILVER_RANK,
            imageSize = v2(RankTier.SILVER),
            prevRank = RankDivision.SILVER_2,
            nextRank = RankDivision.SILVER_4
        },
        [RankDivision.SILVER_4] = {
            name = "Silver 4",
            shortName = "S4",
            tier = RankTier.SILVER,
            color = v1(RankTier.SILVER),
            image = BedwarsImageId.SILVER_RANK,
            imageSize = v2(RankTier.SILVER),
            prevRank = RankDivision.SILVER_3,
            nextRank = RankDivision.GOLD_1
        },
        [RankDivision.GOLD_1] = {
            name = "Gold 1",
            shortName = "G1",
            tier = RankTier.GOLD,
            color = v1(RankTier.GOLD),
            image = BedwarsImageId.GOLD_RANK,
            imageSize = v2(RankTier.GOLD),
            prevRank = RankDivision.SILVER_4,
            nextRank = RankDivision.GOLD_2
        },
        [RankDivision.GOLD_2] = {
            name = "Gold 2",
            shortName = "G2",
            tier = RankTier.GOLD,
            color = v1(RankTier.GOLD),
            image = BedwarsImageId.GOLD_RANK,
            imageSize = v2(RankTier.GOLD),
            prevRank = RankDivision.GOLD_1,
            nextRank = RankDivision.GOLD_3
        },
        [RankDivision.GOLD_3] = {
            name = "Gold 3",
            shortName = "G3",
            tier = RankTier.GOLD,
            color = v1(RankTier.GOLD),
            image = BedwarsImageId.GOLD_RANK,
            imageSize = v2(RankTier.GOLD),
            prevRank = RankDivision.GOLD_2,
            nextRank = RankDivision.GOLD_4
        },
        [RankDivision.GOLD_4] = {
            name = "Gold 4",
            shortName = "G4",
            tier = RankTier.GOLD,
            color = v1(RankTier.GOLD),
            image = BedwarsImageId.GOLD_RANK,
            imageSize = v2(RankTier.GOLD),
            prevRank = RankDivision.GOLD_3,
            nextRank = RankDivision.PLATINUM_1
        },
        [RankDivision.PLATINUM_1] = {
            name = "Platinum 1",
            shortName = "P1",
            tier = RankTier.PLATINUM,
            color = v1(RankTier.PLATINUM),
            image = BedwarsImageId.PLATINUM_RANK,
            imageSize = v2(RankTier.PLATINUM),
            prevRank = RankDivision.GOLD_4,
            nextRank = RankDivision.PLATINUM_2
        },
        [RankDivision.PLATINUM_2] = {
            name = "Platinum 2",
            shortName = "P2",
            tier = RankTier.PLATINUM,
            color = v1(RankTier.PLATINUM),
            image = BedwarsImageId.PLATINUM_RANK,
            imageSize = v2(RankTier.PLATINUM),
            prevRank = RankDivision.PLATINUM_1,
            nextRank = RankDivision.PLATINUM_3
        },
        [RankDivision.PLATINUM_3] = {
            name = "Platinum 3",
            shortName = "P3",
            tier = RankTier.PLATINUM,
            color = v1(RankTier.PLATINUM),
            image = BedwarsImageId.PLATINUM_RANK,
            imageSize = v2(RankTier.PLATINUM),
            prevRank = RankDivision.PLATINUM_2,
            nextRank = RankDivision.PLATINUM_4
        },
        [RankDivision.PLATINUM_4] = {
            name = "Platinum 4",
            shortName = "P4",
            tier = RankTier.PLATINUM,
            color = v1(RankTier.PLATINUM),
            image = BedwarsImageId.PLATINUM_RANK,
            imageSize = v2(RankTier.PLATINUM),
            prevRank = RankDivision.PLATINUM_3,
            nextRank = RankDivision.DIAMOND_1
        },
        [RankDivision.DIAMOND_1] = {
            name = "Diamond 1",
            shortName = "D1",
            tier = RankTier.DIAMOND,
            color = v1(RankTier.DIAMOND),
            image = BedwarsImageId.DIAMOND_RANK,
            imageSize = v2(RankTier.DIAMOND),
            prevRank = RankDivision.PLATINUM_4,
            nextRank = RankDivision.DIAMOND_2
        },
        [RankDivision.DIAMOND_2] = {
            name = "Diamond 2",
            shortName = "D2",
            tier = RankTier.DIAMOND,
            color = v1(RankTier.DIAMOND),
            image = BedwarsImageId.DIAMOND_RANK,
            imageSize = v2(RankTier.DIAMOND),
            prevRank = RankDivision.DIAMOND_1,
            nextRank = RankDivision.DIAMOND_3
        },
        [RankDivision.DIAMOND_3] = {
            name = "Diamond 3",
            shortName = "D3",
            tier = RankTier.DIAMOND,
            color = v1(RankTier.DIAMOND),
            image = BedwarsImageId.DIAMOND_RANK,
            imageSize = v2(RankTier.DIAMOND),
            prevRank = RankDivision.DIAMOND_2,
            nextRank = RankDivision.DIAMOND_4
        },
        [RankDivision.DIAMOND_4] = {
            name = "Diamond 4",
            shortName = "D4",
            tier = RankTier.DIAMOND,
            color = v1(RankTier.DIAMOND),
            image = BedwarsImageId.DIAMOND_RANK,
            imageSize = v2(RankTier.DIAMOND),
            prevRank = RankDivision.DIAMOND_3,
            nextRank = RankDivision.EMERALD_1
        },
        [RankDivision.EMERALD_1] = {
            name = "EMERALD 1",
            shortName = "E1",
            tier = RankTier.EMERALD,
            color = v1(RankTier.EMERALD),
            image = BedwarsImageId.EMERALD_RANK,
            imageSize = v2(RankTier.EMERALD),
            prevRank = RankDivision.DIAMOND_4,
            nextRank = RankDivision.EMERALD_2
        },
        [RankDivision.EMERALD_2] = {
            name = "EMERALD 2",
            shortName = "E2",
            tier = RankTier.EMERALD,
            color = v1(RankTier.EMERALD),
            image = BedwarsImageId.EMERALD_RANK,
            imageSize = v2(RankTier.EMERALD),
            prevRank = RankDivision.EMERALD_1,
            nextRank = RankDivision.EMERALD_3
        },
        [RankDivision.EMERALD_3] = {
            name = "EMERALD 3",
            shortName = "E3",
            tier = RankTier.EMERALD,
            color = v1(RankTier.EMERALD),
            image = BedwarsImageId.EMERALD_RANK,
            imageSize = v2(RankTier.EMERALD),
            prevRank = RankDivision.EMERALD_2,
            nextRank = RankDivision.EMERALD_4
        },
        [RankDivision.EMERALD_4] = {
            name = "EMERALD 4",
            shortName = "E4",
            noRPLimit = true,
            tier = RankTier.EMERALD,
            color = v1(RankTier.EMERALD),
            image = BedwarsImageId.EMERALD_RANK,
            imageSize = v2(RankTier.EMERALD),
            prevRank = RankDivision.EMERALD_3
        },
        [RankDivision.NIGHTMARE_1] = {
            name = "NIGHTMARE",
            shortName = "N1",
            noRPLimit = true,
            noInstantDemote = true,
            tier = RankTier.NIGHTMARE,
            color = v1(RankTier.NIGHTMARE),
            image = BedwarsImageId.NIGHTMARE_RANK,
            imageSize = v2(RankTier.NIGHTMARE)
        }
    }
}
