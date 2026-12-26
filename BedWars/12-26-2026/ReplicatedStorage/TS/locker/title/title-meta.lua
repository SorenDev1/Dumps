-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local getRankColor = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").getRankColor
local RankTier = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-tier").RankTier
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType

return {
    LobbyTitleDefaults = {
        font = Enum.Font.LuckiestGuy,
        backgroundTransparency = 1,
        backgroundColor = Color3.fromRGB(0, 0, 0),
        color = Color3.fromRGB(255, 255, 255)
    },
    TitleMeta = {
        [TitleType.NONE] = {
            name = "None",
            text = ""
        },
        [TitleType.GIFTER] = {
            name = "Gifter",
            text = "Gifter",
            font = Enum.Font.Roboto,
            fontWeight = Enum.FontWeight.Bold,
            color = Color3.fromRGB(5, 255, 5)
        },
        [TitleType.RANK_BETA_BRONZE] = {
            name = "Ranked Beta Bronze",
            text = "Bronze (BETA Season)",
            font = Enum.Font.Roboto,
            fontWeight = Enum.FontWeight.Bold,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_BETA_SILVER] = {
            name = "Ranked Beta Silver",
            text = "Silver (BETA Season)",
            font = Enum.Font.Roboto,
            fontWeight = Enum.FontWeight.Bold,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_BETA_GOLD] = {
            name = "Ranked Beta Gold",
            text = "Gold (BETA Season)",
            font = Enum.Font.Roboto,
            fontWeight = Enum.FontWeight.Bold,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_BETA_PLATINUM] = {
            name = "Ranked Beta Platinum",
            text = "Platinum (BETA Season)",
            font = Enum.Font.Roboto,
            fontWeight = Enum.FontWeight.Bold,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_BETA_DIAMOND] = {
            name = "Ranked Beta Diamond",
            text = "Diamond (BETA Season)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_BETA_NIGHTMARE] = {
            name = "Ranked Beta Nightmare",
            text = "NIGHTMARE (BETA Season)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S4_BRONZE] = {
            name = "Ranked Season 4 Bronze",
            text = "Bronze (Season 4)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S4_SILVER] = {
            name = "Ranked Season 4 Silver",
            text = "Silver (Season 4)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S4_GOLD] = {
            name = "Ranked Season 4 Gold",
            text = "Gold (Season 4)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S4_PLATINUM] = {
            name = "Ranked Season 4 Platinum",
            text = "Platinum (Season 4)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S4_DIAMOND] = {
            name = "Ranked Season 4 Diamond",
            text = "Diamond (Season 4)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S4_NIGHTMARE] = {
            name = "Ranked Season 4 Nightmare",
            text = "NIGHTMARE (Season 4)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S5_BRONZE] = {
            name = "Ranked Season 5 Bronze",
            text = "Bronze (Season 5)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S5_SILVER] = {
            name = "Ranked Season 5 Silver",
            text = "Silver (Season 5)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S5_GOLD] = {
            name = "Ranked Season 5 Gold",
            text = "Gold (Season 5)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S5_PLATINUM] = {
            name = "Ranked Season 5 Platinum",
            text = "Platinum (Season 5)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S5_DIAMOND] = {
            name = "Ranked Season 5 Diamond",
            text = "Diamond (Season 5)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S5_NIGHTMARE] = {
            name = "Ranked Season 5 Nightmare",
            text = "NIGHTMARE (Season 5)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S6_BRONZE] = {
            name = "Ranked Season 6 Bronze",
            text = "Bronze (Season 6)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S6_SILVER] = {
            name = "Ranked Season 6 Silver",
            text = "Silver (Season 6)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S6_GOLD] = {
            name = "Ranked Season 6 Gold",
            text = "Gold (Season 6)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S6_PLATINUM] = {
            name = "Ranked Season 6 Platinum",
            text = "Platinum (Season 6)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S6_DIAMOND] = {
            name = "Ranked Season 6 Diamond",
            text = "Diamond (Season 6)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S6_NIGHTMARE] = {
            name = "Ranked Season 6 Nightmare",
            text = "NIGHTMARE (Season 6)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S7_BRONZE] = {
            name = "Ranked Season 7 Bronze",
            text = "Bronze (Season 7)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S7_SILVER] = {
            name = "Ranked Season 7 Silver",
            text = "Silver (Season 7)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S7_GOLD] = {
            name = "Ranked Season 7 Gold",
            text = "Gold (Season 7)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S7_PLATINUM] = {
            name = "Ranked Season 7 Platinum",
            text = "Platinum (Season 7)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S7_DIAMOND] = {
            name = "Ranked Season 7 Diamond",
            text = "Diamond (Season 7)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S7_EMERALD] = {
            name = "Ranked Season 7 Emerald",
            text = "Emerald (Season 7)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.EMERALD)
        },
        [TitleType.RANK_S7_NIGHTMARE] = {
            name = "Ranked Season 7 Nightmare",
            text = "NIGHTMARE (Season 7)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S8_BRONZE] = {
            name = "Ranked Season 8 Bronze",
            text = "Bronze (Season 8)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S8_SILVER] = {
            name = "Ranked Season 8 Silver",
            text = "Silver (Season 8)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S8_GOLD] = {
            name = "Ranked Season 8 Gold",
            text = "Gold (Season 8)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S8_PLATINUM] = {
            name = "Ranked Season 8 Platinum",
            text = "Platinum (Season 8)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S8_DIAMOND] = {
            name = "Ranked Season 8 Diamond",
            text = "Diamond (Season 8)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S8_EMERALD] = {
            name = "Ranked Season 8 Emerald",
            text = "Emerald (Season 8)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.EMERALD)
        },
        [TitleType.RANK_S8_NIGHTMARE] = {
            name = "Ranked Season 8 Nightmare",
            text = "NIGHTMARE (Season 8)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S9_BRONZE] = {
            name = "Ranked Season 9 Bronze",
            text = "Bronze (Season 9)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S9_SILVER] = {
            name = "Ranked Season 9 Silver",
            text = "Silver (Season 9)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S9_GOLD] = {
            name = "Ranked Season 9 Gold",
            text = "Gold (Season 9)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S9_PLATINUM] = {
            name = "Ranked Season 9 Platinum",
            text = "Platinum (Season 9)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S9_DIAMOND] = {
            name = "Ranked Season 9 Diamond",
            text = "Diamond (Season 9)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S9_EMERALD] = {
            name = "Ranked Season 9 Emerald",
            text = "Emerald (Season 9)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.EMERALD)
        },
        [TitleType.RANK_S9_NIGHTMARE] = {
            name = "Ranked Season 9 Nightmare",
            text = "NIGHTMARE (Season 9)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S10_BRONZE] = {
            name = "Ranked Season 10 Bronze",
            text = "Bronze (Season 10)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S10_SILVER] = {
            name = "Ranked Season 10 Silver",
            text = "Silver (Season 10)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S10_GOLD] = {
            name = "Ranked Season 10 Gold",
            text = "Gold (Season 10)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S10_PLATINUM] = {
            name = "Ranked Season 10 Platinum",
            text = "Platinum (Season 10)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S10_DIAMOND] = {
            name = "Ranked Season 10 Diamond",
            text = "Diamond (Season 10)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S10_EMERALD] = {
            name = "Ranked Season 10 Emerald",
            text = "Emerald (Season 10)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.EMERALD)
        },
        [TitleType.RANK_S10_NIGHTMARE] = {
            name = "Ranked Season 10 Nightmare",
            text = "NIGHTMARE (Season 10)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S11_BRONZE] = {
            name = "Ranked Season 11 Bronze",
            text = "Bronze (Season 11)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S11_SILVER] = {
            name = "Ranked Season 11 Silver",
            text = "Silver (Season 11)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S11_GOLD] = {
            name = "Ranked Season 11 Gold",
            text = "Gold (Season 11)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S11_PLATINUM] = {
            name = "Ranked Season 11 Platinum",
            text = "Platinum (Season 11)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S11_DIAMOND] = {
            name = "Ranked Season 11 Diamond",
            text = "Diamond (Season 11)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S11_EMERALD] = {
            name = "Ranked Season 11 Emerald",
            text = "Emerald (Season 11)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.EMERALD)
        },
        [TitleType.RANK_S11_NIGHTMARE] = {
            name = "Ranked Season 11 Nightmare",
            text = "NIGHTMARE (Season 11)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S12_BRONZE] = {
            name = "Ranked Season 12 Bronze",
            text = "Bronze (Season 12)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S12_SILVER] = {
            name = "Ranked Season 12 Silver",
            text = "Silver (Season 12)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S12_GOLD] = {
            name = "Ranked Season 12 Gold",
            text = "Gold (Season 12)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S12_PLATINUM] = {
            name = "Ranked Season 12 Platinum",
            text = "Platinum (Season 12)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S12_DIAMOND] = {
            name = "Ranked Season 12 Diamond",
            text = "Diamond (Season 12)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S12_EMERALD] = {
            name = "Ranked Season 12 Emerald",
            text = "Emerald (Season 12)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.EMERALD)
        },
        [TitleType.RANK_S12_NIGHTMARE] = {
            name = "Ranked Season 12 Nightmare",
            text = "NIGHTMARE (Season 12)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S13_BRONZE] = {
            name = "Ranked Season 13 Bronze",
            text = "Bronze (Season 13)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S13_SILVER] = {
            name = "Ranked Season 13 Silver",
            text = "Silver (Season 13)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S13_GOLD] = {
            name = "Ranked Season 13 Gold",
            text = "Gold (Season 13)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S13_PLATINUM] = {
            name = "Ranked Season 13 Platinum",
            text = "Platinum (Season 13)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S13_DIAMOND] = {
            name = "Ranked Season 13 Diamond",
            text = "Diamond (Season 13)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S13_EMERALD] = {
            name = "Ranked Season 13 Emerald",
            text = "Emerald (Season 13)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.EMERALD)
        },
        [TitleType.RANK_S13_NIGHTMARE] = {
            name = "Ranked Season 13 Nightmare",
            text = "NIGHTMARE (Season 13)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S14_BRONZE] = {
            name = "Ranked Season 14 Bronze",
            text = "Bronze (Season 14)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S14_SILVER] = {
            name = "Ranked Season 14 Silver",
            text = "Silver (Season 14)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S14_GOLD] = {
            name = "Ranked Season 14 Gold",
            text = "Gold (Season 14)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S14_PLATINUM] = {
            name = "Ranked Season 14 Platinum",
            text = "Platinum (Season 14)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S14_DIAMOND] = {
            name = "Ranked Season 14 Diamond",
            text = "Diamond (Season 14)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S14_EMERALD] = {
            name = "Ranked Season 14 Emerald",
            text = "Emerald (Season 14)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.EMERALD)
        },
        [TitleType.RANK_S14_NIGHTMARE] = {
            name = "Ranked Season 14 Nightmare",
            text = "NIGHTMARE (Season 14)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S15_BRONZE] = {
            name = "Ranked Season 15 Bronze",
            text = "Bronze (Season 15)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S15_SILVER] = {
            name = "Ranked Season 15 Silver",
            text = "Silver (Season 15)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S15_GOLD] = {
            name = "Ranked Season 15 Gold",
            text = "Gold (Season 15)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S15_PLATINUM] = {
            name = "Ranked Season 15 Platinum",
            text = "Platinum (Season 15)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S15_DIAMOND] = {
            name = "Ranked Season 15 Diamond",
            text = "Diamond (Season 15)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S15_EMERALD] = {
            name = "Ranked Season 15 Emerald",
            text = "Emerald (Season 15)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.EMERALD)
        },
        [TitleType.RANK_S15_NIGHTMARE] = {
            name = "Ranked Season 15 Nightmare",
            text = "NIGHTMARE (Season 15)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S16_BRONZE] = {
            name = "Ranked Season 16 Bronze",
            text = "Bronze (Season 16)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S16_SILVER] = {
            name = "Ranked Season 16 Silver",
            text = "Silver (Season 16)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S16_GOLD] = {
            name = "Ranked Season 16 Gold",
            text = "Gold (Season 16)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S16_PLATINUM] = {
            name = "Ranked Season 16 Platinum",
            text = "Platinum (Season 16)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S16_DIAMOND] = {
            name = "Ranked Season 16 Diamond",
            text = "Diamond (Season 16)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S16_EMERALD] = {
            name = "Ranked Season 16 Emerald",
            text = "Emerald (Season 16)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.EMERALD)
        },
        [TitleType.RANK_S16_NIGHTMARE] = {
            name = "Ranked Season 16 Nightmare",
            text = "NIGHTMARE (Season 16)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.RANK_S17_BRONZE] = {
            name = "Ranked Season 17 Bronze",
            text = "Bronze (Season 17)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.BRONZE)
        },
        [TitleType.RANK_S17_SILVER] = {
            name = "Ranked Season 17 Silver",
            text = "Silver (Season 17)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.SILVER)
        },
        [TitleType.RANK_S17_GOLD] = {
            name = "Ranked Season 17 Gold",
            text = "Gold (Season 17)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.RANK_S17_PLATINUM] = {
            name = "Ranked Season 17 Platinum",
            text = "Platinum (Season 17)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.PLATINUM)
        },
        [TitleType.RANK_S17_DIAMOND] = {
            name = "Ranked Season 17 Diamond",
            text = "Diamond (Season 17)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.DIAMOND)
        },
        [TitleType.RANK_S17_EMERALD] = {
            name = "Ranked Season 17 Emerald",
            text = "Emerald (Season 17)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.EMERALD)
        },
        [TitleType.RANK_S17_NIGHTMARE] = {
            name = "Ranked Season 17 Nightmare",
            text = "NIGHTMARE (Season 17)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = ColorUtil.hexColor(16533162)
        },
        [TitleType.OITC_2026_09_FIRST] = {
            name = "OITC (#1)",
            text = "OITC (#1)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.OITC_2026_09_SECOND] = {
            name = "OITC (#2)",
            text = "OITC (#2)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.OITC_2026_09_THIRD] = {
            name = "OITC (#3)",
            text = "OITC (#3)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.OITC_2026_09_TOP_10] = {
            name = "OITC (TOP 10)",
            text = "OITC (TOP 10)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.OITC_2026_09_TOP_50] = {
            name = "OITC (TOP 50)",
            text = "OITC (TOP 50)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.OITC_2026_09_TOP_100] = {
            name = "OITC (TOP 100)",
            text = "OITC (TOP 100)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.OITC_2026_09_TOP_200] = {
            name = "OITC (TOP 200)",
            text = "OITC (TOP 200)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DOUBLES_2026_10_FIRST] = {
            name = "DOUBLES (#1)",
            text = "DOUBLES (#1)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DOUBLES_2026_10_SECOND] = {
            name = "DOUBLES (#2)",
            text = "DOUBLES (#2)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DOUBLES_2026_10_THIRD] = {
            name = "DOUBLES (#3)",
            text = "DOUBLES (#3)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DOUBLES_2026_10_TOP_10] = {
            name = "DOUBLES (TOP 10)",
            text = "DOUBLES (TOP 10)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DOUBLES_2026_10_TOP_50] = {
            name = "DOUBLES (TOP 50)",
            text = "DOUBLES (TOP 50)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DOUBLES_2026_10_TOP_100] = {
            name = "DOUBLES (TOP 100)",
            text = "DOUBLES (TOP 100)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DOUBLES_2026_10_TOP_200] = {
            name = "DOUBLES (TOP 200)",
            text = "DOUBLES (TOP 200)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DUELS_2026_11_FIRST] = {
            name = "DUELS (#1)",
            text = "DUELS (#1)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DUELS_2026_11_SECOND] = {
            name = "DUELS (#2)",
            text = "DUELS (#2)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DUELS_2026_11_THIRD] = {
            name = "DUELS (#3)",
            text = "DUELS (#3)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DUELS_2026_11_TOP_10] = {
            name = "DUELS (TOP 10)",
            text = "DUELS (TOP 10)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DUELS_2026_11_TOP_50] = {
            name = "DUELS (TOP 50)",
            text = "DUELS (TOP 50)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DUELS_2026_11_TOP_100] = {
            name = "DUELS (TOP 100)",
            text = "DUELS (TOP 100)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.DUELS_2026_11_TOP_200] = {
            name = "DUELS (TOP 200)",
            text = "DUELS (TOP 200)",
            fontWeight = Enum.FontWeight.Bold,
            font = Enum.Font.Roboto,
            color = getRankColor(RankTier.GOLD)
        },
        [TitleType.MINERS_OF_THE_GALAXY] = {
            text = "Miners of the Galaxy",
            color = Color3.fromRGB(127, 17, 124)
        },
        [TitleType.PICKAXE] = {
            text = "💎⛏️",
            name = "Pickaxe"
        },
        [TitleType.MINING_AWAY] = {
            text = "MINING AWAY!"
        },
        [TitleType.YEAR_OF_THE_TIGER] = {
            text = "Year of the Tiger 🐯",
            color = Theme.mcGold
        },
        [TitleType.SPRING_FESTIVAL] = {
            text = "Spring Festival"
        },
        [TitleType.LUNAR_NEW_YEAR] = {
            text = "Lunar New Year!",
            color = Theme.mcRed
        },
        [TitleType.Infernal] = {
            text = "Infernal 🔥",
            color = Color3.fromRGB(140, 5, 56)
        },
        [TitleType.LIGHT] = {
            text = "Light 🔅",
            color = Color3.fromRGB(242, 209, 0)
        },
        [TitleType.MLG] = {
            text = "MLG",
            backgroundTransparency = 1,
            font = Enum.Font.LuckiestGuy
        },
        [TitleType.BED_BREAKER] = {
            text = "Bed Breaker"
        },
        [TitleType.EXPLOSIVES_EXPERT] = {
            text = "Explosives Expert"
        },
        [TitleType.TELEPEARLER] = {
            text = "Telepearler"
        },
        [TitleType.DEFENDER] = {
            text = "Defender"
        },
        [TitleType.RUSHER] = {
            text = "Rusher"
        },
        [TitleType.BUILT_DIFFERENT] = {
            text = "Built Different"
        },
        [TitleType.WINNABLE] = {
            text = "Winnable"
        },
        [TitleType.BOT] = {
            text = "Bot"
        },
        [TitleType.FARMER] = {
            text = "Farmer"
        },
        [TitleType.INVITE_ME] = {
            text = "Invite Me!"
        },
        [TitleType.DEDICATED] = {
            text = "Dedicated"
        },
        [TitleType.ONE_V_THIRTY] = {
            text = "1v30"
        },
        [TitleType.EMERALD_HOARDER] = {
            text = "Emerald Hoarder"
        },
        [TitleType.BOW_SPAMMER] = {
            text = "Bow Spammer"
        },
        [TitleType.ANTI_BOW_SPAMMER] = {
            text = "Anti Bow Spammer"
        },
        [TitleType.SUPER_CPS] = {
            text = "20 CPS"
        },
        [TitleType.SMILE] = {
            name = "Smile",
            text = ":)"
        },
        [TitleType.CAT_FACE] = {
            name = "Cat Face",
            text = ":3"
        },
        [TitleType.SUS] = {
            text = "Sus"
        },
        [TitleType.ONE_V_ONE_ME] = {
            text = "1v1 Me"
        },
        [TitleType.UPDATE_HYPE] = {
            text = "Update Hype"
        },
        [TitleType.SWEATY] = {
            text = "Sweaty"
        },
        [TitleType.ISLANDS_MAIN] = {
            text = "Islands Main"
        },
        [TitleType.LFG] = {
            text = "LFG"
        },
        [TitleType.SPICY] = {
            text = "Spicy"
        },
        [TitleType.AIMBOT] = {
            text = "Aimbot"
        },
        [TitleType.GOD_BRIDGER] = {
            text = "God Bridger"
        },
        [TitleType.LONE_WOLF] = {
            text = "Lone Wolf"
        },
        [TitleType.SNIPER] = {
            text = "Sniper"
        },
        [TitleType.AGGRO] = {
            text = "Aggro"
        },
        [TitleType.LATE_GAME] = {
            text = "Late Game"
        },
        [TitleType.OUTPLAYED] = {
            text = "Outplayed"
        },
        [TitleType.CAMPER] = {
            text = "Camper"
        },
        [TitleType.EXTREME] = {
            text = "Extreme"
        },
        [TitleType.ROCKET_SHIP] = {
            text = "🚀",
            name = "Rocket Ship Emoji"
        },
        [TitleType.UMM] = {
            text = "Umm?"
        },
        [TitleType.OKAY] = {
            text = "Okayyy??"
        },
        [TitleType.CAT_FACE_2] = {
            text = "^._.^",
            name = "Cat Face 2"
        },
        [TitleType.SPOOKY] = {
            text = "SpoOoky"
        },
        [TitleType.BOO] = {
            text = "Boo!"
        },
        [TitleType.XD] = {
            text = "xD"
        },
        [TitleType.RICH] = {
            text = "Rich"
        },
        [TitleType.SUPER_STAR] = {
            text = "Super Star"
        },
        [TitleType.GHOST] = {
            text = "👻",
            name = "Ghost Emoji"
        },
        [TitleType.RIP] = {
            text = "RIP"
        },
        [TitleType.HORROR] = {
            text = "Horror"
        },
        [TitleType.CRANK_90] = {
            text = "Crank 90"
        },
        [TitleType.TEAM_PLAYER] = {
            text = "Team Player"
        },
        [TitleType.HAUNTED] = {
            text = "Haunted"
        },
        [TitleType.WOOF] = {
            text = "Woof!"
        },
        [TitleType.YOU_FR] = {
            text = "You fr?"
        },
        [TitleType.OBSIDIAN_OP] = {
            text = "Obsidian OP"
        },
        [TitleType.TRICK_OR_TREAT] = {
            text = "Trick or Treat!"
        },
        [TitleType.ZOMBIE] = {
            text = "Zombie"
        },
        [TitleType.SURFER] = {
            text = "Surfer"
        },
        [TitleType.SHRUG] = {
            text = "¯\\_(ツ)_/¯",
            name = "Shrug"
        },
        [TitleType.GGANBU] = {
            text = "Gganbu"
        },
        [TitleType.UWU] = {
            text = "uwu"
        },
        [TitleType.GAMER] = {
            text = "Gamer"
        },
        [TitleType.DODO] = {
            text = "Dodo"
        },
        [TitleType.EBOY] = {
            text = "Eboy"
        },
        [TitleType.EGIRL] = {
            text = "Egirl"
        },
        [TitleType.SWAG] = {
            text = "Swag"
        },
        [TitleType.CHRISTMAS_TREE] = {
            text = "🎄",
            name = "Christmas Tree Emoji"
        },
        [TitleType.SANTA_CLAUS] = {
            text = "🎅",
            name = "Santa Claus Emoji"
        },
        [TitleType.SNOWMAN] = {
            text = "⛄",
            name = "Snowman Emoji"
        },
        [TitleType.THUMBSUP] = {
            text = "👍",
            name = "Thumbs Up Emoji"
        },
        [TitleType.RAD] = {
            text = "🤪🤙🏼",
            name = "Rad Emoji"
        },
        [TitleType.AYOO] = {
            text = "Ayoo?"
        },
        [TitleType.BING_BONG] = {
            text = "BING BONG"
        },
        [TitleType.FROSTY] = {
            text = "Frosty"
        },
        [TitleType.SNOWFLAKE] = {
            text = "Snowflake"
        },
        [TitleType.COLD] = {
            text = "Cold"
        },
        [TitleType.BIGBRAIN] = {
            text = "Big Brain"
        },
        [TitleType.CLUTCHGOD] = {
            text = "Clutch God"
        },
        [TitleType.BOWMASTER] = {
            text = "Bow Master"
        },
        [TitleType.MICCHECK] = {
            text = "Mic Check"
        },
        [TitleType.LUCKY] = {
            text = "Lucky"
        },
        [TitleType.COZY] = {
            text = "Cozy"
        },
        [TitleType.DERP] = {
            text = "Derp"
        },
        [TitleType.BEAR] = {
            text = "ʕ•́ᴥ•̀ʔっ",
            name = "Bear"
        },
        [TitleType.SWORD] = {
            text = "⚔️",
            name = "Sword Emoji"
        },
        [TitleType.QUIRKY] = {
            text = "Quirky"
        },
        [TitleType.JACK_FROST] = {
            text = "Jack Frost"
        },
        [TitleType.ICE_QUEEN] = {
            text = "Ice Queen"
        },
        [TitleType.MERRY_CHRISTMAS] = {
            text = "Merry Christmas"
        },
        [TitleType.CRACKED] = {
            text = "Cracked"
        },
        [TitleType.DUCK] = {
            text = "Duck"
        },
        [TitleType.SKYWARS_MAIN] = {
            text = "Skywars Main"
        },
        [TitleType.RABBIT] = {
            text = "Rabbit"
        },
        [TitleType.RABBIT_EMOJI] = {
            text = "🐇",
            name = "Rabbit Emoji"
        },
        [TitleType.HAPPY_EASTER] = {
            text = "Happy Easter"
        },
        [TitleType.BLOSSOM] = {
            text = "Blossom"
        },
        [TitleType.FLOWERS_EMOJI] = {
            text = "🌼🌷🌻",
            name = "Flowers Emoji"
        },
        [TitleType.BORK] = {
            text = "BORK"
        },
        [TitleType.ARROW_MAGNET] = {
            text = "Arrow Magnet"
        },
        [TitleType.SPIRIT_SPAMMER] = {
            text = "Spirit Spammer"
        },
        [TitleType.EMOTIONAL_DAMAGE] = {
            text = "EMOTIONAL DAMAGE"
        },
        [TitleType.JUGGERNAUT] = {
            text = "JUGGERNAUT"
        },
        [TitleType.ENCHANTER] = {
            text = "Enchanter"
        },
        [TitleType.MIDNIGHT] = {
            text = "Mid<font color=\"" .. ColorUtil.richTextColor(ColorUtil.BLACK) .. "\">night</font>"
        },
        [TitleType.SHEEP_EMOJI] = {
            text = "🐑",
            name = "Sheep Emoji"
        },
        [TitleType.POTTER] = {
            text = "Potter"
        },
        [TitleType.BEAST] = {
            text = "Beast"
        },
        [TitleType.EMPEROR] = {
            text = "Emperor"
        },
        [TitleType.BLOCK_CLUTCHER] = {
            text = "Block Clutcher"
        },
        [TitleType.COMBO_MASTER] = {
            text = "Combo Master"
        },
        [TitleType.SUMMER] = {
            text = "Summer"
        },
        [TitleType.BEACH_DAY] = {
            text = "Beach Day"
        },
        [TitleType.SUMMER_EMOJI] = {
            text = "🌞🌊🌴",
            name = "Summer Emojis"
        },
        [TitleType.BEACH_EMOJI] = {
            text = "🏖️",
            name = "Beach Emoji"
        },
        [TitleType.VOID] = {
            text = "Void",
            color = Color3.fromRGB(121, 36, 199)
        },
        [TitleType.COOKING] = {
            text = "Cooking"
        },
        [TitleType.CHAD] = {
            text = "Chad"
        },
        [TitleType.UNLUCKY] = {
            text = "Unlucky"
        },
        [TitleType.STAR] = {
            text = "⭐ Star",
            color = Theme.mcYellow
        },
        [TitleType.BAITED] = {
            text = "Baited"
        },
        [TitleType.HARD_CARRY] = {
            text = "Hard Carry"
        },
        [TitleType.HARD_STUCK] = {
            text = "Hard Stuck"
        },
        [TitleType.DINOSAUR] = {
            text = "DINOSAUR"
        },
        [TitleType.TRADE_OFFER] = {
            text = "⚠️ Trade Offer ⚠️"
        },
        [TitleType.DEAL_OR_NO_DEAL] = {
            text = "Deal or no Deal"
        },
        [TitleType.SPECIALIST] = {
            text = "Specialist"
        },
        [TitleType.ZEPHYR] = {
            text = "Zephyr",
            font = Enum.Font.Gotham,
            fontWeight = Enum.FontWeight.Bold,
            stroke = {
                color = Color3.fromRGB(56, 56, 56)
            }
        },
        [TitleType.SUNGLASSES] = {
            text = "B)",
            name = "Sunglasses"
        },
        [TitleType.SHARK] = {
            text = "Shark"
        },
        [TitleType.MAGE] = {
            text = "Mage"
        },
        [TitleType.KNIGHT] = {
            text = "Knight"
        },
        [TitleType.PALADIN] = {
            text = "Paladin"
        },
        [TitleType.DRAGON] = {
            text = "Dragon",
            color = Color3.fromRGB(255, 148, 71)
        },
        [TitleType.DRAGON_EMOJI] = {
            text = "🐲",
            name = "Dragon Emoji"
        },
        [TitleType.SHAPE_SHIFTER] = {
            text = "Shape Shifter"
        },
        [TitleType.QUEEN] = {
            text = "Queen",
            color = Theme.mcYellow
        },
        [TitleType.KING] = {
            text = "King",
            color = Theme.mcYellow
        },
        [TitleType.CROWN_EMOJI] = {
            text = "👑",
            name = "Crown Emoji"
        },
        [TitleType.RULER] = {
            text = "Ruler",
            color = Color3.fromRGB(255, 69, 69)
        },
        [TitleType.FANCY] = {
            text = "Fancy"
        },
        [TitleType.CLEAN] = {
            text = "Clean"
        },
        [TitleType.MID] = {
            text = "Mid"
        },
        [TitleType.SCARED] = {
            text = "Scared"
        },
        [TitleType.BAIT] = {
            text = "Bait"
        },
        [TitleType.GENERATOR] = {
            text = "Generator"
        },
        [TitleType.NOOB] = {
            text = "Noob"
        },
        [TitleType.CASUAL] = {
            text = "CASUAL"
        },
        [TitleType.COMPETITIVE] = {
            text = "Competitive"
        },
        [TitleType.VERIFIED] = {
            text = "Verified",
            color = Color3.fromRGB(71, 214, 255)
        },
        [TitleType.EASTER_EVENT_2022] = {
            name = "Easter Event 2022",
            text = "🥚🐰 <font color=\"#9DF8DF\">Happy</font> <font color=\"#FCC370\">Easter</font> <font color=\"#FDCEDD\">2022</font>"
        },
        [TitleType.PIRATE_EVENT_2022] = {
            name = "Pirate Event 2022 🏴‍☠️",
            text = "<font color=\"#191919\">Pirate Event</font> <font color=\"#FFFFFF\">2022 🏴‍☠️</font>"
        },
        [TitleType.ARRGH] = {
            text = "AARGH!"
        },
        [TitleType.CAPTAIN] = {
            text = "Captain",
            color = Color3.fromHex("#E82A2A")
        },
        [TitleType.PIRATE] = {
            text = "Pirate 🦜"
        },
        [TitleType.CORSAIR] = {
            text = "Corsair"
        },
        [TitleType.QUARTERMASTER] = {
            text = "Quartermaster"
        },
        [TitleType.FIRST_MATE] = {
            text = "First Mate"
        },
        [TitleType.SAILOR] = {
            text = "Sailor"
        },
        [TitleType.CRYPT_MASTER] = {
            text = "Crypt Master",
            color = Color3.fromRGB(10, 240, 194)
        },
        [TitleType.NECROMANCER] = {
            text = "Necromancer"
        },
        [TitleType.PHANTOM] = {
            text = "Phantom",
            color = Color3.fromRGB(176, 10, 181)
        },
        [TitleType.BLOODY] = {
            text = "Bloody",
            color = Color3.fromRGB(255, 23, 23)
        },
        [TitleType.MUMMY] = {
            text = "Mummy"
        },
        [TitleType.SKELETON] = {
            text = "Skeleton"
        },
        [TitleType.ICY] = {
            name = "Icy",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(46, 247, 255)) .. "\">Icy</font>"
        },
        [TitleType.JOLLY] = {
            name = "Jolly",
            text = "Jolly"
        },
        [TitleType.CHILL] = {
            name = "Chill",
            text = "Chill"
        },
        [TitleType.SNOWFLAKE_EMOJI] = {
            name = "Snowflake Emoji",
            text = "❄️"
        },
        [TitleType.MOUNTAIN_CONQUEROR] = {
            name = "Mountain Conqueror",
            text = "Mountain Conqueror",
            color = Color3.fromRGB(46, 247, 255)
        },
        [TitleType.ICED_OUT] = {
            name = "Iced Out",
            text = "Iced Out",
            color = Color3.fromRGB(110, 187, 255)
        },
        [TitleType.BING_CHILLING] = {
            name = "Bing chilling 🥶🍦",
            text = "Bing chilling 🥶🍦",
            color = Color3.fromRGB(110, 187, 255),
            stroke = {
                color = Color3.fromRGB(0, 0, 0)
            }
        },
        [TitleType.NY_2023] = {
            name = "2023",
            text = "2023",
            color = Theme.mcGold
        },
        [TitleType.TITAN] = {
            name = "TITAN",
            text = "TITAN",
            color = Color3.fromRGB(255, 41, 41)
        },
        [TitleType.GOOD_FORTUNE] = {
            name = "Good Fortune",
            text = "Good Fortune"
        },
        [TitleType.POTATO] = {
            name = "Potato",
            text = "Potato"
        },
        [TitleType.ROBOT] = {
            name = "Robot",
            text = "Robot"
        },
        [TitleType.ROBOT_EMOJI] = {
            name = "Robot Emoji",
            text = "🤖"
        },
        [TitleType.SNEAKY] = {
            name = "Sneaky",
            text = "Sneaky"
        },
        [TitleType.GEN_CAMPER] = {
            name = "Gen Camper",
            text = "Gen Camper"
        },
        [TitleType.INFECTED] = {
            name = "Infected",
            text = "Infected"
        },
        [TitleType.SHARP_SHOOTER] = {
            name = "Sharp Shooter",
            text = "Sharp Shooter"
        },
        [TitleType.UNDEFEATED] = {
            name = "Undefeated",
            text = "Undefeated"
        },
        [TitleType.GLOOP] = {
            name = "Gloop",
            text = "Gloop"
        },
        [TitleType.HATS_OFF] = {
            name = "Hats Off",
            text = "Hats Off"
        },
        [TitleType.ON_THE_GRIND] = {
            name = "On The Grind",
            text = "On The Grind"
        },
        [TitleType.SPEED_DEMON] = {
            name = "Speed Demon",
            text = "Speed Demon"
        },
        [TitleType.SLAY] = {
            name = "Slay",
            text = "Slay"
        },
        [TitleType.BIG_EGO] = {
            name = "Big Ego",
            text = "Big Ego"
        },
        [TitleType.WHAT_FACE] = {
            name = "Face",
            text = ".-."
        },
        [TitleType.BLOCK_FACE] = {
            name = "Block Face",
            text = "[^-^]"
        },
        [TitleType.BOMB_EMOJI] = {
            name = "Bomb Emoji",
            text = "💣"
        },
        [TitleType.DESTROYER] = {
            name = "Destroyer",
            text = "Destroyer"
        },
        [TitleType.LEGEND] = {
            name = "Legend",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(56, 56, 56)) .. "\" thickness=\"2\"><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 199, 41)) .. "\">Legend</font></stroke>",
            color = Color3.fromRGB(255, 199, 41)
        },
        [TitleType.EGG_HUNT_2023] = {
            name = "🥚 Egg Hunt 2023 🐇",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(36, 36, 36)) .. "\" thickness=\"2\"><font>Egg Hunt 2023</font></stroke>"
        },
        [TitleType.EGGCELLENT] = {
            name = "EGGCELLENT",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\" thickness=\"3\"><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 184, 82)) .. "\">🥚 EGG-CELLENT</font></stroke>"
        },
        [TitleType.TWO_YEAR_ANNIVERSARY] = {
            name = "Two Year Anniversary",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\" thickness=\"1\"><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(110, 110, 255)) .. "\">🎉 TWO YEAR ANNIVERSARY 🎉</font></stroke>"
        },
        [TitleType.BIRTHDAY] = {
            name = "Birthday",
            text = "Birthday 🎂"
        },
        [TitleType.PARTY] = {
            name = "Party",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 0, 0)) .. "\">P</font><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(0, 255, 0)) .. "\">A</font><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(0, 0, 255)) .. "\">R</font><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 0)) .. "\">T</font><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 192, 203)) .. "\">Y</font>"
        },
        [TitleType.LET_EM_COOK] = {
            name = "Let em cook",
            text = "Let em cook"
        },
        [TitleType.WHO_LET_EM_COOK] = {
            name = "Who let em cook",
            text = "Who let em cook"
        },
        [TitleType.COMFY] = {
            name = "Comfy",
            text = "Comfy"
        },
        [TitleType.GIGACHAD] = {
            name = "Gigachad",
            text = "Gigachad"
        },
        [TitleType.CLOWN_EMOJI] = {
            name = "Clown Emoji",
            text = "🤡"
        },
        [TitleType.NERD_EMOJI] = {
            name = "Nerd Emoji",
            text = "🤓"
        },
        [TitleType.SUMMER_STRIKER] = {
            name = "Summer Striker",
            text = "Summer Striker"
        },
        [TitleType.SUNSHINE] = {
            name = "Sunshine",
            text = "Sunshine"
        },
        [TitleType.WAVE_RIDER] = {
            name = "Wave Rider",
            text = "Wave Rider"
        },
        [TitleType.RADIANT] = {
            name = "Radiant",
            text = "Radiant"
        },
        [TitleType.BLAZING] = {
            name = "Blazing",
            text = "Blazing",
            color = Color3.fromRGB(255, 135, 71)
        },
        [TitleType.VIRTUOSO] = {
            name = "Virtuoso",
            text = "Virtuoso"
        },
        [TitleType.CHANCE] = {
            name = "Chance",
            text = "Chance",
            color = Color3.fromRGB(255, 33, 120)
        },
        [TitleType.JESTER] = {
            name = "Jester",
            text = "Jester"
        },
        [TitleType.VOLT_EMOJI] = {
            name = "Volt Emoji",
            text = "⚡"
        },
        [TitleType.ELECTRIFY] = {
            name = "Electrify",
            text = "Electrify",
            color = Color3.fromRGB(10, 145, 255)
        },
        [TitleType.SURF_EMOJI] = {
            name = "Surf Emoji",
            text = "🏄"
        },
        [TitleType.CARRY] = {
            name = "Carry",
            text = "Carry"
        },
        [TitleType.BARBARIAN] = {
            name = "Barbarian",
            text = "Barbarian",
            color = Color3.fromRGB(245, 59, 20)
        },
        [TitleType.PUMPKIN] = {
            name = "Pumpkin",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 148, 10)) .. "\">Pumpkin</font>"
        },
        [TitleType.CURSED] = {
            name = "Cursed",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(74, 0, 145)) .. "\">Cursed</font>"
        },
        [TitleType.SKULL_EMOJI] = {
            name = "Skull Emoji",
            text = "💀"
        },
        [TitleType.WITCH] = {
            name = "Witch",
            text = "Witch"
        },
        [TitleType.WARLOCK_SLAYER] = {
            name = "Warlock Slayer",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(5, 255, 26)) .. "\">Warlock Slayer</font>"
        },
        [TitleType.SPIDER_EMOJI] = {
            name = "Spider Emoji",
            text = "🕷️"
        },
        [TitleType.MONSTER] = {
            name = "Monster",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(214, 15, 227)) .. "\">Monster</font>"
        },
        [TitleType.ARACHNID] = {
            name = "Monster",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(61, 10, 148)) .. "\">Arachnid</font>"
        },
        [TitleType.SCARY] = {
            name = "Monster",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(0, 222, 41)) .. "\">Scary</font>"
        },
        [TitleType.SPIDER_SQUASHER] = {
            name = "Monster",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(122, 10, 23)) .. "\">Spider Squasher</font>"
        },
        [TitleType.SUPER] = {
            name = "Epilogue: RGB SUPER",
            text = "SUPER",
            effects = {
                rgb = {
                    Color3.fromRGB(255, 69, 69),
                    Color3.fromRGB(255, 158, 82),
                    Color3.fromRGB(255, 245, 107),
                    Color3.fromRGB(102, 171, 255)
                }
            }
        },
        [TitleType.SLIME_TAMER] = {
            name = "Slime Tamer",
            text = "Slime Tamer"
        },
        [TitleType.MARTIAL_ARTIST] = {
            name = "Martial Artist",
            text = "Martial Artist"
        },
        [TitleType.CRIMSON] = {
            name = "Crimson",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(181, 10, 10)) .. "\">Crimson</font>"
        },
        [TitleType.TINKERER] = {
            name = "Tinkerer",
            text = "Tinkerer"
        },
        [TitleType.INVENTOR] = {
            name = "Inventor",
            text = "Inventor"
        },
        [TitleType.GENIUS] = {
            name = "Genius",
            text = "Genius"
        },
        [TitleType.RAWR] = {
            name = "RAWR",
            text = "RAWR"
        },
        [TitleType.STEALTHY] = {
            name = "Stealthy",
            text = "Stealthy"
        },
        [TitleType.SHADOW] = {
            name = "Shadow",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(23, 23, 23)) .. "\">Shadow</font>"
        },
        [TitleType.CAT_EMOJI] = {
            name = "Cat Emoji",
            text = "🐱"
        },
        [TitleType.LIT] = {
            name = "LIT",
            text = "LIT"
        },
        [TitleType.LIT_RGB] = {
            name = "Epilogue: RGB LIT",
            text = "LIT",
            effects = {
                rgb = {
                    Color3.fromRGB(255, 69, 69),
                    Color3.fromRGB(255, 158, 82),
                    Color3.fromRGB(255, 245, 107),
                    Color3.fromRGB(102, 171, 255)
                }
            }
        },
        [TitleType.BOOP] = {
            name = "Boop",
            text = "Boop"
        },
        [TitleType.ZOOM] = {
            name = "ZOOM",
            text = "ZOOM"
        },
        [TitleType.CHEF] = {
            name = "Chef",
            text = "Chef"
        },
        [TitleType.MARTIAL_EMOJI] = {
            name = "Martial Arts Emoji",
            text = "🥋"
        },
        [TitleType.NEW_YEARS_2024] = {
            name = "2024",
            text = "2024",
            color = Theme.mcGold
        },
        [TitleType.FESTIVE] = {
            name = "Festive",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(220, 20, 60)) .. "\">Fe</font><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(34, 139, 34)) .. "\">sti</font><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 215, 0)) .. "\">ve</font> 🎄☃️❄️"
        },
        [TitleType.CHEERFUL] = {
            name = "Cheerful",
            text = "Cheerful"
        },
        [TitleType.BLIZZARD] = {
            name = "Blizzard",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(33, 232, 255)) .. "\">Blizzard</font>"
        },
        [TitleType.PRESENT_EMOJI] = {
            name = "Present Emoji",
            text = "🎁"
        },
        [TitleType.HERO] = {
            name = "Hero",
            text = "Hero",
            stroke = {
                thickness = 3,
                color = ColorUtil.BLACK
            },
            effects = {
                rgb = {
                    Color3.fromRGB(92, 227, 255),
                    Color3.fromRGB(102, 168, 255)
                }
            }
        },
        [TitleType.SPIRIT_ASSASSIN] = {
            name = "Evelynn",
            text = "Evelynn",
            color = Color3.fromRGB(110, 92, 255)
        },
        [TitleType.YEAR_OF_THE_DRAGON] = {
            name = "Year of The Dragon",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(252, 199, 59)) .. "\">Year of The Dragon</font>"
        },
        [TitleType.LUNAR_NEW_YEAR_2024] = {
            name = "Lunar New Year 2024",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 61, 61)) .. "\">Lunar New Year 2024</font>"
        },
        [TitleType.GOOD_LUCK] = {
            name = "Good Luck",
            text = "Good Luck"
        },
        [TitleType.PROSPEROUS] = {
            name = "Prosperous",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 61, 61)) .. "\">Prosperous</font>"
        },
        [TitleType.LONGEVITY] = {
            name = "Longevity",
            text = "Longevity"
        },
        [TitleType.RED_ENVELOPE] = {
            name = "Red Envelope Emoji",
            text = "🧧"
        },
        [TitleType.RED_PAPER_LANTERN] = {
            name = "Red Paper Lantern Emoji",
            text = "🏮"
        },
        [TitleType.MAP_CONTEST_WINNER] = {
            name = "Map Contest Winner",
            text = "Map Contest Winner",
            effects = {
                rgb = {
                    Color3.fromRGB(255, 69, 69),
                    Color3.fromRGB(255, 153, 61),
                    Color3.fromRGB(255, 235, 74),
                    Color3.fromRGB(92, 255, 92),
                    Color3.fromRGB(92, 227, 255),
                    Color3.fromRGB(255, 102, 255)
                }
            }
        },
        [TitleType.EGG_HUNT_2024] = {
            name = "🥚 Egg Hunt 2024 🐇",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(36, 36, 36)) .. "\" thickness=\"2\"><font>Egg Hunt 2024</font></stroke>"
        },
        [TitleType.EGGSTRAORDINARY] = {
            name = "EGGSTRAORDINARY",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\" thickness=\"3\"><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 184, 82)) .. "\">🥚 EGGSTRAORDINARY</font></stroke>"
        },
        [TitleType.SCHOLAR] = {
            name = "Scholar",
            text = "🎓 Scholar"
        },
        [TitleType.ANGEL] = {
            name = "Angel",
            text = "Angel"
        },
        [TitleType.BLESSED] = {
            name = "Blessed",
            text = "Blessed"
        },
        [TitleType.GODLY] = {
            name = "Godly",
            text = "Godly",
            color = Color3.fromRGB(255, 230, 3)
        },
        [TitleType.HALO_EMOJI] = {
            name = "Halo Emoji",
            text = "😇"
        },
        [TitleType.ON_FIRE] = {
            name = "On Fire",
            text = "On Fire"
        },
        [TitleType.MECHANIC] = {
            name = "Mechanic",
            text = "Mechanic"
        },
        [TitleType.FIRE_EMOJI] = {
            name = "Fire Emoji",
            text = "🔥"
        },
        [TitleType.IMMORTAL] = {
            name = "Immortal",
            text = "Immortal",
            color = Color3.fromRGB(163, 28, 0)
        },
        [TitleType.MARKED] = {
            name = "Marked",
            text = "Marked"
        },
        [TitleType.ORACLE] = {
            name = "Oracle",
            text = "Oracle"
        },
        [TitleType.PYROMANIAC] = {
            name = "Pyromaniac",
            text = "Pyromaniac"
        },
        [TitleType.TOILET] = {
            name = "Toilet",
            text = "Toilet 🧑🚽"
        },
        [TitleType.LIL_BRO] = {
            name = "Lil Bro",
            text = "Lil Bro"
        },
        [TitleType.FEATURED_MAP_CREATOR] = {
            name = "Featured Map Creator",
            text = "⭐ Featured Map Creator ⭐",
            effects = {
                rgb = {
                    Color3.fromRGB(252, 179, 43),
                    Color3.fromRGB(255, 212, 56)
                }
            }
        },
        [TitleType.THREE_YEAR_ANNIVERSARY] = {
            name = "Three Year Anniversary",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\" thickness=\"1\"><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(110, 171, 255)) .. "\">🎉 THREE YEAR ANNIVERSARY 🎉</font></stroke>"
        },
        [TitleType.SQUAD_UP] = {
            name = "Squad Up",
            text = "SQUAD UP",
            color = Color3.fromRGB(130, 130, 255),
            stroke = {
                thickness = 1,
                color = Color3.fromRGB(255, 255, 255)
            }
        },
        [TitleType.TRIPLE_THREAT] = {
            name = "Triple Threat",
            text = "TRIPLE THREAT",
            color = Color3.fromRGB(232, 117, 61)
        },
        [TitleType.GRIM_REAPER] = {
            name = "Grim Reaper",
            text = "Grim Reaper",
            color = Color3.fromRGB(43, 28, 71)
        },
        [TitleType.U_JELLY] = {
            name = "U JELLY?",
            text = "U JELLY?",
            color = Color3.fromRGB(69, 125, 255),
            stroke = {
                thickness = 1,
                color = Color3.fromRGB(255, 255, 255)
            }
        },
        [TitleType.SUNGLASSES_EMOJI] = {
            name = "Sunglasses Emoji",
            text = "😎"
        },
        [TitleType.SUNS_OUT_GUNS_OUT] = {
            name = "SUNS OUT GUNS OUT",
            text = "💪 SUNS OUT GUNS OUT 💪",
            color = Color3.fromRGB(255, 255, 255),
            stroke = {
                thickness = 1,
                color = Color3.fromRGB(255, 255, 255)
            }
        },
        [TitleType.SALTY] = {
            name = "SALTY",
            text = "SALTY",
            color = Color3.fromRGB(255, 255, 255)
        },
        [TitleType.FLOW] = {
            name = "Flow",
            text = "FLOW",
            effects = {
                rgb = {
                    Color3.fromRGB(87, 181, 255),
                    Color3.fromRGB(34, 52, 174)
                }
            }
        },
        [TitleType.NAH_ID_WIN] = {
            name = "NAH, I'D WIN",
            text = "NAH, I'D WIN",
            color = Color3.fromRGB(255, 255, 255),
            stroke = {
                thickness = 1,
                color = Color3.fromRGB(0, 0, 0)
            }
        },
        [TitleType.ALCHEMIST] = {
            name = "Alchemist",
            text = "Alchemist"
        },
        [TitleType.SUMMONER] = {
            name = "Summoner",
            text = "Summoner"
        },
        [TitleType.MASK_EMOJI] = {
            name = "Mask Emoji",
            text = "🎭"
        },
        [TitleType.RANKED_ONLY] = {
            name = "Ranked Only",
            text = "Ranked Only"
        },
        [TitleType.SPARKLES_EMOJI] = {
            name = "Sparkles Emoji",
            text = "✨"
        },
        [TitleType.TANK] = {
            name = "Tank",
            text = "Tank"
        },
        [TitleType.ASSASSIN] = {
            name = "Assassin",
            text = "Assassin",
            color = Color3.fromRGB(189, 81, 81)
        },
        [TitleType.RAVEN] = {
            name = "Raven",
            text = "Raven",
            color = Color3.fromRGB(87, 201, 102),
            stroke = {
                color = Color3.fromRGB(0, 0, 0)
            }
        },
        [TitleType.MAGICAL] = {
            name = "Magical",
            text = "💫 Magical 💫"
        },
        [TitleType.REBEL] = {
            name = "Rebel",
            text = "Rebel"
        },
        [TitleType.SORCERER] = {
            name = "Sorcerer",
            text = "Sorcerer",
            color = Color3.fromRGB(129, 10, 123),
            stroke = {
                color = Color3.fromRGB(244, 195, 88)
            }
        },
        [TitleType.UNSTOPPABLE] = {
            name = "UNSTOPPABLE",
            text = "UNSTOPPABLE",
            color = Color3.fromRGB(3, 191, 182),
            stroke = {
                thickness = 2,
                color = Color3.fromRGB(0, 0, 0)
            }
        },
        [TitleType.ROYAL] = {
            name = "ROYAL",
            text = "👑 ROYAL 👑",
            color = Color3.fromRGB(252, 194, 3)
        },
        [TitleType.TOURNAMENT_CHAMPION] = {
            name = "Tournament Champion",
            text = "🏆 Tournament Champion 🏆",
            limited = true,
            color = Color3.fromRGB(252, 194, 3)
        },
        [TitleType.SPIDER_SLAYER] = {
            name = "Spider Slayer",
            text = "Spider Slayer",
            color = Color3.fromRGB(163, 0, 199)
        },
        [TitleType.POISON_RGB] = {
            name = "Poison RGB",
            text = "Poison",
            effects = {
                rgb = {
                    Color3.fromRGB(56, 222, 56),
                    Color3.fromRGB(31, 143, 23)
                }
            }
        },
        [TitleType.HUNTER] = {
            name = "Hunter",
            text = "Hunter",
            color = Color3.fromRGB(130, 18, 10)
        },
        [TitleType.SPIRIT_WARRIOR] = {
            name = "Spirit Warrior",
            text = "Spirit Warrior"
        },
        [TitleType.VOID_KNIGHT] = {
            name = "Void Knight",
            text = "Void Knight",
            color = Color3.fromRGB(89, 23, 166),
            stroke = {
                thickness = 1,
                color = Color3.fromRGB(0, 0, 0)
            }
        },
        [TitleType.SPIRIT_WHISPERER] = {
            name = "Spirit Whisperer",
            text = "Spirit Whisperer",
            color = Color3.fromRGB(74, 173, 204),
            stroke = {
                thickness = 1,
                color = Color3.fromRGB(255, 255, 255)
            }
        },
        [TitleType.ABSOLUTE_CINEMA] = {
            name = "Absolute Cinema",
            text = "✋ Absolute Cinema 🤚"
        },
        [TitleType.GARDENER] = {
            name = "Gardener",
            text = "🌱 Gardener 🌱",
            color = Color3.fromRGB(36, 171, 59),
            stroke = {
                thickness = 1,
                color = Color3.fromRGB(23, 107, 13)
            }
        },
        [TitleType.VOIDLING] = {
            name = "Voidling",
            text = "Voidling"
        },
        [TitleType.RIFTWALKER] = {
            name = "Riftwalker",
            text = "Riftwalker",
            color = Color3.fromRGB(97, 13, 148),
            stroke = {
                thickness = 1,
                color = Color3.fromRGB(0, 0, 0)
            }
        },
        [TitleType.PURPLE_HEART] = {
            name = "Purple Heart Emoji",
            text = "💜"
        },
        [TitleType.BLUE_HEART] = {
            name = "Blue Heart Emoji",
            text = "💙"
        },
        [TitleType.FINGERS_POINTING_INWARD] = {
            name = "Shy Emoji",
            text = "👉👈"
        },
        [TitleType.CORRUPTED] = {
            name = "Corrupted",
            text = "Corrupted",
            effects = {
                rgb = {
                    Color3.fromRGB(143, 48, 214),
                    Color3.fromRGB(0, 0, 0),
                    Color3.fromRGB(173, 33, 179),
                    Color3.fromRGB(0, 0, 0)
                }
            }
        },
        [TitleType.SPIRIT_ISLAND_RESIDENT] = {
            name = "Spirit Island Resident",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(107, 196, 209)) .. "\">Spirit</font> <font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(196, 84, 194)) .. "\">Island</font> <font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(69, 150, 209)) .. "\">Resident</font>",
            stroke = {
                thickness = 1,
                color = Color3.fromRGB(255, 255, 255)
            }
        },
        [TitleType.DIMENSION_TRAVELER] = {
            name = "Dimension Traveler",
            text = "✨ Dimension Traveler ✨",
            effects = {
                rgb = {
                    Color3.fromRGB(0, 0, 0),
                    Color3.fromRGB(92, 227, 255),
                    Color3.fromRGB(255, 102, 255),
                    Color3.fromRGB(255, 255, 255)
                }
            }
        },
        [TitleType.NEW_YEARS_2025] = {
            name = "2025",
            text = "2025",
            color = Theme.mcGold
        },
        [TitleType.ICE_SKATER] = {
            name = "Ice Skater",
            text = "⛸️ Ice Skater ⛸️",
            color = Color3.fromRGB(54, 252, 237)
        },
        [TitleType.YEAR_OF_THE_SNAKE] = {
            name = "Year of The Snake",
            text = "🐍 Year of The Snake 🐍",
            color = Color3.fromRGB(255, 74, 74)
        },
        [TitleType.SNAKE_EMOJI] = {
            name = "Snake Emoji",
            text = "🐍"
        },
        [TitleType.VIPER] = {
            name = "Viper",
            text = "Viper"
        },
        [TitleType.VENOM] = {
            name = "Venom",
            text = "Venom",
            color = Color3.fromRGB(84, 250, 117)
        },
        [TitleType.FANG] = {
            name = "Fang",
            text = "Fang",
            color = Color3.fromRGB(255, 227, 43)
        },
        [TitleType.VIP] = {
            name = "VIP",
            text = "VIP",
            color = Color3.fromRGB(84, 250, 117)
        },
        [TitleType.DASHER] = {
            name = "Yuzi",
            text = "Yuzi",
            color = Color3.fromRGB(209, 36, 36)
        },
        [TitleType.TRICKSTER] = {
            name = "Trickster",
            text = "Trickster",
            color = Color3.fromRGB(153, 36, 209)
        },
        [TitleType.HUNTER_RGB] = {
            name = "Hunter RGB",
            text = "Hunter",
            effects = {
                rgb = {
                    Color3.fromRGB(130, 18, 10),
                    Color3.fromRGB(237, 28, 28)
                }
            }
        },
        [TitleType.EGG_HUNT_2025] = {
            name = "Egg Hunt 2025",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(36, 36, 36)) .. "\" thickness=\"2\"><font>Egg Hunt 2025</font></stroke>"
        },
        [TitleType.EGGSQUISITE] = {
            name = "Eggsquisite",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\" thickness=\"3\"><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 184, 82)) .. "\">🥚 EGGSQUISITE</font></stroke>"
        },
        [TitleType.ONE_OF_A_KIND] = {
            name = "One of a Kind",
            text = "One of a Kind"
        },
        [TitleType.MIRAGE] = {
            name = "Mirage",
            text = "Mirage",
            color = Color3.fromRGB(60, 255, 243)
        },
        [TitleType.OASIS] = {
            name = "Oasis",
            text = "🏝️ Oasis",
            effects = {
                rgb = {
                    Color3.fromRGB(82, 207, 217),
                    Color3.fromRGB(64, 74, 240)
                }
            }
        },
        [TitleType.SAND_BENDER] = {
            name = "Sand Bender",
            text = "🏜️ Sand Bender",
            color = Color3.fromRGB(255, 171, 60)
        },
        [TitleType.YAPPER] = {
            name = "Yapper",
            text = "Yapper"
        },
        [TitleType.DODO_TAMER] = {
            name = "Dodo Tamer",
            text = "🦤 Dodo Tamer"
        },
        [TitleType.WANDERER] = {
            name = "Wanderer",
            text = "Wanderer"
        },
        [TitleType.SKILL_ISSUE] = {
            name = "Skill Issue",
            text = "Skill Issue"
        },
        [TitleType.IN_YOUR_HEAD] = {
            name = "In Your Head",
            text = "In Your Head"
        },
        [TitleType.CACTUS_EMOJI] = {
            name = "Cactus Emoji",
            text = "🌵"
        },
        [TitleType.FOUR_YEAR_ANNIVERSARY] = {
            name = "Four Year Anniversary",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\" thickness=\"1\"><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(110, 110, 255)) .. "\">🎉 FOUR YEAR ANNIVERSARY 🎉</font></stroke>"
        },
        [TitleType.SHARP] = {
            name = "Sharp",
            text = "Sharp",
            color = Color3.fromRGB(38, 150, 255)
        },
        [TitleType.WAVEMAKER] = {
            name = "Wavemaker",
            text = "🌊 Wavemaker 🌊",
            effects = {
                rgb = {
                    Color3.fromRGB(82, 166, 217),
                    Color3.fromRGB(64, 74, 240),
                    Color3.fromRGB(176, 201, 217)
                }
            }
        },
        [TitleType.TREASURE_HUNTER] = {
            name = "Treasure Hunter",
            text = "Treasure Hunter ❌"
        },
        [TitleType.CASTAWAY] = {
            name = "Castaway",
            text = "Castaway",
            color = Color3.fromRGB(255, 153, 0)
        },
        [TitleType.GILDED] = {
            name = "Gilded",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 230, 38)) .. "\" thickness=\"1\"><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(28, 28, 28)) .. "\">Gilded</font></stroke>"
        },
        [TitleType.PRIDE_RGB] = {
            name = "Pride RGB",
            text = "Pride",
            effects = {
                rgb = {
                    Color3.fromRGB(217, 196, 82),
                    Color3.fromRGB(240, 204, 64),
                    Color3.fromRGB(212, 133, 89)
                }
            }
        },
        [TitleType.FROST_QUEEN] = {
            name = "Frost Queen",
            text = "👑 Frost Queen 👑",
            color = Color3.fromRGB(102, 255, 255)
        },
        [TitleType.AERY] = {
            name = "Aery",
            text = "Aery",
            color = Color3.fromRGB(122, 255, 255)
        },
        [TitleType.COOK] = {
            name = "Cook",
            text = "🔥 Cook 🔥",
            color = Color3.fromRGB(255, 186, 59)
        },
        [TitleType.BAKER] = {
            name = "Baker",
            text = "Baker",
            color = Color3.fromRGB(250, 201, 145)
        },
        [TitleType.NIGHT_OWL] = {
            name = "Night Owl",
            text = "🌙 Night Owl 🌙",
            color = Color3.fromRGB(112, 36, 110)
        },
        [TitleType.WHISPER] = {
            name = "Whisper",
            text = "Whisper",
            color = Color3.fromRGB(166, 43, 148)
        },
        [TitleType.COW_GIRL] = {
            name = "Cow Girl",
            text = "🐄 Cow Girl 🐄",
            color = Color3.fromRGB(255, 153, 0)
        },
        [TitleType.LASSY] = {
            name = "Lassy",
            text = "Lassy",
            color = Color3.fromRGB(255, 153, 0)
        },
        [TitleType.SANDBENDER] = {
            name = "Sandbender",
            text = "🏜️ Sandbender 🏜️",
            color = Color3.fromRGB(255, 222, 173)
        },
        [TitleType.RAMIL] = {
            name = "Ramil",
            text = "Ramil",
            color = Color3.fromRGB(255, 214, 153)
        },
        [TitleType.JELLY] = {
            name = "Jelly",
            text = "🪼 Jelly 🪼",
            color = Color3.fromRGB(115, 189, 232)
        },
        [TitleType.MARINA] = {
            name = "Marina",
            text = "Marina",
            color = Color3.fromRGB(143, 179, 217)
        },
        [TitleType.DRAGON_SUMMONER] = {
            name = "Dragon Summoner",
            text = "🐉 Dragon Summoner 🐉",
            color = Color3.fromRGB(201, 168, 255)
        },
        [TitleType.KAIDA] = {
            name = "Kaida",
            text = "Kaida",
            color = Color3.fromRGB(189, 135, 232)
        },
        [TitleType.HIDDEN] = {
            name = "Hidden",
            text = "🤫 Hidden 🤫",
            color = Color3.fromRGB(255, 255, 255)
        },
        [TitleType.MILO] = {
            name = "Milo",
            text = "Milo",
            color = Color3.fromRGB(255, 255, 255)
        },
        [TitleType.ELECTRIC] = {
            name = "Electric",
            text = "⚡ Electric ⚡",
            color = Color3.fromRGB(235, 232, 110)
        },
        [TitleType.ELEKTRA] = {
            name = "Elektra",
            text = "Elektra",
            color = Color3.fromRGB(117, 245, 235)
        },
        [TitleType.ICE_KING] = {
            name = "Ice King",
            text = "🥶 Ice King 🥶",
            color = Color3.fromRGB(36, 117, 212)
        },
        [TitleType.ADETUNDE] = {
            name = "Adetunde",
            text = "Adetunde",
            color = Color3.fromRGB(36, 117, 212)
        },
        [TitleType.THE_AFK_KING] = {
            name = "The King Of AFK",
            text = "😴The King Of AFK 😴",
            color = Color3.fromRGB(204, 38, 255)
        },
        [TitleType.REAPER_INTERN] = {
            name = "Underworld Envoy (Trainee)",
            text = "Underworld Envoy (Trainee)"
        },
        [TitleType.REAPER_AGENT] = {
            name = "Underworld Envoy (Agent)",
            text = "Underworld Envoy (Agent)",
            color = Color3.fromRGB(0, 5, 0)
        },
        [TitleType.REAPER_EMISSARY] = {
            name = "Underworld Envoy (Emissary)",
            text = "Underworld Envoy (Emissary)",
            color = Color3.fromRGB(0, 0, 0),
            stroke = {
                color = ColorUtil.WHITE
            }
        },
        [TitleType.THE_SCYTHE_OF_DEATH] = {
            name = "The Scythe Of Death",
            text = "💀The Scythe Of Death💀",
            color = Color3.fromRGB(0, 0, 0),
            stroke = {
                color = ColorUtil.WHITE
            },
            effects = {
                rgb = {
                    Color3.fromRGB(120, 5, 145),
                    Color3.fromRGB(61, 5, 74),
                    Color3.fromRGB(0, 0, 0),
                    Color3.fromRGB(5, 74, 18)
                }
            }
        },
        [TitleType.SOUL_HARVESTER] = {
            name = "Soul Harvester",
            text = "Soul Harvester",
            statsTracking = true,
            color = Color3.fromRGB(0, 0, 0),
            stroke = {
                color = ColorUtil.WHITE
            },
            effects = {
                rgb = {
                    Color3.fromRGB(0, 0, 0),
                    Color3.fromRGB(92, 92, 92)
                }
            }
        },
        [TitleType.BED_EMOJI] = {
            name = "Bed Emoji",
            text = "🛏️"
        },
        [TitleType.SCARED_EMOJI] = {
            name = "Scared Emoji",
            text = "😱",
            color = Color3.fromRGB(255, 255, 255)
        },
        [TitleType.BAT_EMOJIS] = {
            name = "Bat Emojis",
            text = "🦇🦇🦇",
            color = Color3.fromRGB(255, 255, 255)
        },
        [TitleType.UNDEAD] = {
            name = "Undead",
            text = "Undead",
            color = Color3.fromRGB(255, 255, 255)
        },
        [TitleType.BONE_EMOJI] = {
            name = "Bone Emoji",
            text = "🦴"
        },
        [TitleType.SKELETON_SLAYER] = {
            name = "Skeleton Slayer",
            text = "<font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(5, 255, 26)) .. "\">Skeleton Slayer</font>"
        },
        [TitleType.HOLLY] = {
            name = "Holly",
            text = "Holly",
            color = Color3.fromRGB(0, 130, 10)
        },
        [TitleType.FROZEN] = {
            name = "Frozen",
            text = "Frozen",
            effects = {
                rgb = {
                    Color3.fromRGB(153, 240, 255),
                    Color3.fromRGB(74, 255, 252),
                    Color3.fromRGB(74, 214, 255)
                }
            }
        },
        [TitleType.SEND_IT] = {
            name = "Send It",
            text = "Send It"
        },
        [TitleType.STEEZE] = {
            name = "Steeze",
            text = "Steeze"
        },
        [TitleType.SNOWBOARDER_EMOJI] = {
            name = "Snowboarder Emoji",
            text = "🏂"
        },
        [TitleType.NEW_YEARS_2026] = {
            name = "2026",
            text = "2026",
            color = Theme.mcGold
        },
        [TitleType.AURORA] = {
            name = "Aurora",
            text = "Aurora",
            effects = {
                rgb = {
                    Color3.fromRGB(135, 230, 255),
                    Color3.fromRGB(74, 255, 204),
                    Color3.fromRGB(224, 117, 255)
                }
            }
        },
        [TitleType.ICE_MAIDEN] = {
            name = "Ice Maiden",
            text = "Ice Maiden",
            color = Color3.fromRGB(38, 204, 255)
        },
        [TitleType.HEART_ARROW_EMOJI] = {
            name = "Heart Arrow Emoji",
            text = "💘"
        },
        [TitleType.HEART_SYMBOL] = {
            name = "<3",
            text = "<3"
        },
        [TitleType.BROKEN_HEART_SYMBOL] = {
            name = "</3",
            text = "</3"
        },
        [TitleType.HEARTLESS] = {
            name = "Heartless",
            text = "Heartless"
        },
        [TitleType.GOLDEN] = {
            name = "Golden",
            text = "Golden",
            color = Color3.fromRGB(255, 240, 28)
        },
        [TitleType.HARMONY] = {
            name = "Harmony",
            text = "Harmony",
            effects = {
                rgb = {
                    Color3.fromRGB(41, 240, 74),
                    Color3.fromRGB(102, 240, 125)
                }
            }
        },
        [TitleType.THE_VOID_BRINGER] = {
            name = "Void Bringer",
            text = "Void Bringer",
            color = Color3.fromRGB(82, 0, 133)
        },
        [TitleType.EGG_EMOJI] = {
            name = "Egg Emoji",
            text = "🥚"
        },
        [TitleType.YOLKED] = {
            name = "Yolked",
            text = "Yolked"
        },
        [TitleType.BLOOMED] = {
            name = "Bloomed",
            text = "Bloomed",
            color = Color3.fromRGB(64, 252, 133)
        },
        [TitleType.AWAKENED] = {
            name = "Awakened",
            text = "Awakened",
            effects = {
                rgb = {
                    Color3.fromRGB(227, 240, 41),
                    Color3.fromRGB(102, 240, 237)
                }
            }
        },
        [TitleType.EGG_HUNT_2026] = {
            name = "Egg Hunt 2026",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(36, 36, 36)) .. "\" thickness=\"2\"><font>Egg Hunt 2026</font></stroke>"
        },
        [TitleType.EGGCEPTIONAL] = {
            name = "Eggceptional",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 255, 255)) .. "\" thickness=\"3\"><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 184, 82)) .. "\">🥚 Eggceptional</font></stroke>"
        },
        [TitleType.HOT] = {
            name = "Hot",
            text = "<stroke color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 230, 112)) .. "\" thickness=\"3\"><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 125, 82)) .. "\">🔥 Hot 🔥</font></stroke>"
        }
    }
}
