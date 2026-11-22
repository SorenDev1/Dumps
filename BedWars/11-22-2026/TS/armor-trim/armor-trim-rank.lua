-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta")
local getRankColor, getImageSize = v1.getRankColor, v1.getImageSize
local RankTier = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-tier").RankTier
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.T1 = 0
t1[0] = "T1"
self.T2 = 1
t1[1] = "T2"
self.T3 = 2
t1[2] = "T3"
self.T4 = 3
t1[3] = "T4"
self.T5 = 4
t1[4] = "T5"
self.T6 = 5
t1[5] = "T6"
self.T7 = 6
t1[6] = "T7"

return {
    ArmorTrimEffectRank = self,
    ArmorTrimEffectRankMeta = {
        [self.T1] = {
            text = "T1",
            tier = RankTier.BRONZE,
            color = getRankColor(RankTier.BRONZE),
            image = BedwarsImageId.BRONZE_RANK,
            imageSize = getImageSize(RankTier.BRONZE),
            material = Enum.Material.Glacier
        },
        [self.T2] = {
            text = "T2",
            tier = RankTier.SILVER,
            color = getRankColor(RankTier.SILVER),
            image = BedwarsImageId.SILVER_RANK,
            imageSize = getImageSize(RankTier.SILVER),
            material = Enum.Material.Glacier
        },
        [self.T3] = {
            text = "T3",
            tier = RankTier.GOLD,
            color = getRankColor(RankTier.GOLD),
            image = BedwarsImageId.GOLD_RANK,
            imageSize = getImageSize(RankTier.GOLD),
            material = Enum.Material.Glacier
        },
        [self.T4] = {
            text = "T4",
            tier = RankTier.PLATINUM,
            color = getRankColor(RankTier.PLATINUM),
            image = BedwarsImageId.PLATINUM_RANK,
            imageSize = getImageSize(RankTier.PLATINUM),
            material = Enum.Material.Glacier
        },
        [self.T5] = {
            text = "T5",
            tier = RankTier.DIAMOND,
            color = getRankColor(RankTier.DIAMOND),
            image = BedwarsImageId.DIAMOND_RANK,
            imageSize = getImageSize(RankTier.DIAMOND),
            material = Enum.Material.Neon
        },
        [self.T6] = {
            text = "T6",
            tier = RankTier.EMERALD,
            color = getRankColor(RankTier.EMERALD),
            image = BedwarsImageId.EMERALD_RANK,
            imageSize = getImageSize(RankTier.EMERALD),
            material = Enum.Material.Neon
        },
        [self.T7] = {
            text = "T7",
            tier = RankTier.NIGHTMARE,
            color = getRankColor(RankTier.NIGHTMARE),
            image = BedwarsImageId.NIGHTMARE_RANK,
            imageSize = getImageSize(RankTier.NIGHTMARE),
            material = Enum.Material.Neon
        }
    }
}
