-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "upgrade", "clan-upgrade-type")
local ClanUpgradeTier, ClanUpgradeType = v1.ClanUpgradeTier, v1.ClanUpgradeType

return {
    ClanUpgradeTypeMeta = {
        [ClanUpgradeType.CLAN_LEVEL] = {
            name = "Clan Level",
            firstUpgrade = ClanUpgradeTier.CLAN_LEVEL1
        },
        [ClanUpgradeType.MEMBER_CAP] = {
            name = "Member Cap",
            firstUpgrade = ClanUpgradeTier.MEMBER_CAP1
        },
        [ClanUpgradeType.KIT_SHOP] = {
            name = "Kit Shop",
            disabled = true,
            firstUpgrade = ClanUpgradeTier.KIT_SHOP1
        },
        [ClanUpgradeType.SHOP] = {
            name = "Shop",
            firstUpgrade = ClanUpgradeTier.SHOP1
        },
        [ClanUpgradeType.BATTLE_PASS_XP] = {
            name = "Battle Pass XP",
            firstUpgrade = ClanUpgradeTier.BATTLE_PASS_XP1
        },
        [ClanUpgradeType.CLAN_ICON] = {
            name = "Clan Emblem",
            firstUpgrade = ClanUpgradeTier.CLAN_ICON
        },
        [ClanUpgradeType.CRATE_ALTAR] = {
            name = "Crate Altar",
            firstUpgrade = ClanUpgradeTier.CRATE_ALTAR_1
        }
    },
    ClanUpgradeMeta = {
        [ClanUpgradeTier.BATTLE_PASS_XP1] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 1,
            value = 1.01,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "0 → 1% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP2,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP2] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 2,
            value = 1.02,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "1 → 2% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP3,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP3] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 3,
            value = 1.03,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "2 → 3% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP4,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP4] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 4,
            value = 1.04,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "3 → 4% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP5,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP5] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 5,
            value = 1.05,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "4 → 5% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP6,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP6] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 6,
            value = 1.06,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "5 → 6% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP7,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP7] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 7,
            value = 1.07,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "6 → 7% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP8,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP8] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 8,
            value = 1.08,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "7 → 8% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP9,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP9] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 9,
            value = 1.09,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "8 → 9% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP10,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP10] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 10,
            value = 1.1,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "9 → 10% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP11,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP11] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 11,
            value = 1.11,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "10 → 11% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP12,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP12] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 12,
            value = 1.12,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "11 → 12% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP13,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP13] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 13,
            value = 1.13,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "12 → 13% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP14,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP14] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 14,
            value = 1.14,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "13 → 14% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP15,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP15] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 15,
            value = 1.15,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "14 → 15% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP16,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP16] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 16,
            value = 1.16,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "15 → 16% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP17,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP17] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 17,
            value = 1.17,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "16 → 17% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP18,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP18] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 18,
            value = 1.18,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "17 → 18% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP19,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP19] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 19,
            value = 1.19,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "18 → 19% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP20,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP20] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 20,
            value = 1.2,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "19 → 20% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP21,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP21] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 21,
            value = 1.21,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "20 → 21% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP22,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP22] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 22,
            value = 1.22,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "21 → 22% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP23,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP23] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 23,
            value = 1.23,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "22 → 23% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP24,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP24] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 24,
            value = 1.24,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "23 → 24% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP25,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP25] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 25,
            value = 1.25,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "24 → 25% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP26,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP26] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 26,
            value = 1.26,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "25 → 26% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP27,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP27] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 27,
            value = 1.27,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "26 → 27% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP28,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP28] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 28,
            value = 1.28,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "27 → 28% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP29,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP29] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 29,
            value = 1.29,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "28 → 29% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP30,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP30] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 30,
            value = 1.3,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "29 → 30% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP31,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP31] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 31,
            value = 1.31,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "30 → 31% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP32,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP32] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 32,
            value = 1.32,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "31 → 32% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP33,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP33] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 33,
            value = 1.33,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "32 → 33% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP34,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP34] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 34,
            value = 1.34,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "33 → 34% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP35,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP35] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 35,
            value = 1.35,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "34 → 35% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP36,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP36] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 36,
            value = 1.36,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "35 → 36% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP37,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP37] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 37,
            value = 1.37,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "36 → 37% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP38,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP38] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 38,
            value = 1.38,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "37 → 38% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP39,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP39] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 39,
            value = 1.39,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "38 → 39% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP40,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP40] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 40,
            value = 1.4,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "39 → 40% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP41,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP41] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 41,
            value = 1.41,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "40 → 41% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP42,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP42] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 42,
            value = 1.42,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "41 → 42% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP43,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP43] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 43,
            value = 1.43,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "42 → 43% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP44,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP44] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 44,
            value = 1.44,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "43 → 44% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP45,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP45] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 45,
            value = 1.45,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "44 → 45% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP46,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP46] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 46,
            value = 1.46,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "45 → 46% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP47,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP47] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 47,
            value = 1.47,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "46 → 47% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP48,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP48] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 48,
            value = 1.48,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "47 → 48% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP49,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP49] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 49,
            value = 1.49,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "48 → 49% xp" },
            nextUpgrade = ClanUpgradeTier.BATTLE_PASS_XP50,
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.BATTLE_PASS_XP50] = {
            description = "Upgrade the amount of Battle Pass XP your clan members gain by +1%",
            level = 50,
            value = 1.5,
            cost = 250000,
            currency = "ClanCoin",
            rewards = { "49 → 50% xp" },
            type = ClanUpgradeType.BATTLE_PASS_XP
        },
        [ClanUpgradeTier.CLAN_LEVEL1] = {
            description = "Upgrade to Clan Level 1",
            level = 1,
            value = 1,
            cost = 2E+05,
            currency = "ClanCoin",
            rewards = { "0 → 1 level" },
            nextUpgrade = ClanUpgradeTier.CLAN_LEVEL2,
            type = ClanUpgradeType.CLAN_LEVEL
        },
        [ClanUpgradeTier.CLAN_LEVEL2] = {
            description = "Upgrade to Clan Level 2",
            level = 2,
            value = 2,
            cost = 4E+05,
            currency = "ClanCoin",
            rewards = { "1 → 2 level" },
            nextUpgrade = ClanUpgradeTier.CLAN_LEVEL3,
            type = ClanUpgradeType.CLAN_LEVEL
        },
        [ClanUpgradeTier.CLAN_LEVEL3] = {
            description = "Upgrade to Clan Level 3",
            level = 3,
            value = 3,
            cost = 7E+05,
            currency = "ClanCoin",
            rewards = { "2 → 3 level" },
            nextUpgrade = ClanUpgradeTier.CLAN_LEVEL4,
            type = ClanUpgradeType.CLAN_LEVEL
        },
        [ClanUpgradeTier.CLAN_LEVEL4] = {
            description = "Upgrade to Clan Level 4",
            level = 4,
            value = 4,
            cost = 1500000,
            currency = "ClanCoin",
            rewards = { "3 → 4 level" },
            nextUpgrade = ClanUpgradeTier.CLAN_LEVEL5,
            type = ClanUpgradeType.CLAN_LEVEL
        },
        [ClanUpgradeTier.CLAN_LEVEL5] = {
            description = "Upgrade to Clan Level 5",
            level = 5,
            value = 5,
            cost = 2E+06,
            currency = "ClanCoin",
            rewards = { "4 → 5 level" },
            nextUpgrade = ClanUpgradeTier.CLAN_LEVEL6,
            type = ClanUpgradeType.CLAN_LEVEL
        },
        [ClanUpgradeTier.CLAN_LEVEL6] = {
            description = "Upgrade to Clan Level 6",
            level = 6,
            value = 6,
            cost = 3E+06,
            currency = "ClanCoin",
            rewards = { "5 → 6 level" },
            nextUpgrade = ClanUpgradeTier.CLAN_LEVEL7,
            type = ClanUpgradeType.CLAN_LEVEL
        },
        [ClanUpgradeTier.CLAN_LEVEL7] = {
            description = "Upgrade to Clan Level 7",
            level = 7,
            value = 7,
            cost = 3500000,
            currency = "ClanCoin",
            rewards = { "6 → 7 level" },
            nextUpgrade = ClanUpgradeTier.CLAN_LEVEL8,
            type = ClanUpgradeType.CLAN_LEVEL
        },
        [ClanUpgradeTier.CLAN_LEVEL8] = {
            description = "Upgrade to Clan Level 8",
            level = 8,
            value = 8,
            cost = 4E+06,
            currency = "ClanCoin",
            rewards = { "7 → 8 level" },
            nextUpgrade = ClanUpgradeTier.CLAN_LEVEL9,
            type = ClanUpgradeType.CLAN_LEVEL
        },
        [ClanUpgradeTier.CLAN_LEVEL9] = {
            description = "Upgrade to Clan Level 9",
            level = 9,
            value = 9,
            cost = 4500000,
            currency = "ClanCoin",
            rewards = { "8 → 9 level" },
            nextUpgrade = ClanUpgradeTier.CLAN_LEVEL10,
            type = ClanUpgradeType.CLAN_LEVEL
        },
        [ClanUpgradeTier.CLAN_LEVEL10] = {
            description = "Upgrade to Clan Level 10",
            level = 10,
            value = 10,
            cost = 5E+06,
            currency = "ClanCoin",
            rewards = { "9 → 10 level" },
            type = ClanUpgradeType.CLAN_LEVEL
        },
        [ClanUpgradeTier.MEMBER_CAP1] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 1,
            value = 15,
            cost = 50000,
            currency = "ClanCoin",
            rewards = { "10 → 15 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP2
        },
        [ClanUpgradeTier.MEMBER_CAP2] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 2,
            value = 20,
            cost = 1E+05,
            currency = "ClanCoin",
            rewards = { "15 → 20 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP3
        },
        [ClanUpgradeTier.MEMBER_CAP3] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 3,
            value = 25,
            cost = 150000,
            currency = "ClanCoin",
            rewards = { "20 → 25 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP4
        },
        [ClanUpgradeTier.MEMBER_CAP4] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 4,
            value = 30,
            cost = 2E+05,
            currency = "ClanCoin",
            rewards = { "25 → 30 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP5
        },
        [ClanUpgradeTier.MEMBER_CAP5] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 5,
            value = 35,
            cost = 3E+05,
            currency = "ClanCoin",
            rewards = { "30 → 35 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP6
        },
        [ClanUpgradeTier.MEMBER_CAP6] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 6,
            value = 40,
            cost = 4E+05,
            currency = "ClanCoin",
            rewards = { "35 → 40 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP7
        },
        [ClanUpgradeTier.MEMBER_CAP7] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 7,
            value = 45,
            cost = 5E+05,
            currency = "ClanCoin",
            rewards = { "40 → 45 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP8
        },
        [ClanUpgradeTier.MEMBER_CAP8] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 8,
            value = 50,
            cost = 750000,
            currency = "ClanCoin",
            rewards = { "45 → 50 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP9
        },
        [ClanUpgradeTier.MEMBER_CAP9] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 9,
            value = 55,
            cost = 1E+06,
            currency = "ClanCoin",
            rewards = { "50 → 55 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP10
        },
        [ClanUpgradeTier.MEMBER_CAP10] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 10,
            value = 60,
            cost = 1250000,
            currency = "ClanCoin",
            rewards = { "55 → 60 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP11
        },
        [ClanUpgradeTier.MEMBER_CAP11] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 11,
            value = 65,
            cost = 1500000,
            currency = "ClanCoin",
            rewards = { "60 → 65 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP12
        },
        [ClanUpgradeTier.MEMBER_CAP12] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 12,
            value = 70,
            cost = 2E+06,
            currency = "ClanCoin",
            rewards = { "65 → 70 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP13
        },
        [ClanUpgradeTier.MEMBER_CAP13] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 13,
            value = 75,
            cost = 2500000,
            currency = "ClanCoin",
            rewards = { "70 → 75 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP14
        },
        [ClanUpgradeTier.MEMBER_CAP14] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 14,
            value = 80,
            cost = 3E+06,
            currency = "ClanCoin",
            rewards = { "75 → 80 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP15
        },
        [ClanUpgradeTier.MEMBER_CAP15] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 15,
            value = 85,
            cost = 3500000,
            currency = "ClanCoin",
            rewards = { "80 → 85 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP16
        },
        [ClanUpgradeTier.MEMBER_CAP16] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 16,
            value = 90,
            cost = 4E+06,
            currency = "ClanCoin",
            rewards = { "85 → 90 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP17
        },
        [ClanUpgradeTier.MEMBER_CAP17] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 17,
            value = 95,
            cost = 5E+06,
            currency = "ClanCoin",
            rewards = { "90 → 95 members" },
            type = ClanUpgradeType.MEMBER_CAP,
            nextUpgrade = ClanUpgradeTier.MEMBER_CAP18
        },
        [ClanUpgradeTier.MEMBER_CAP18] = {
            description = "Upgrade your clan's max member slots by +5",
            level = 18,
            value = 100,
            cost = 7500000,
            currency = "ClanCoin",
            rewards = { "95 → 100 members" },
            type = ClanUpgradeType.MEMBER_CAP
        },
        [ClanUpgradeTier.KIT_SHOP1] = {
            description = "Increase the number of possible kits that you can unlock in the kit shop by +1",
            level = 1,
            value = 2,
            cost = 2500000,
            currency = "ClanCoin",
            rewards = { "1 → 2 kits" },
            type = ClanUpgradeType.KIT_SHOP,
            nextUpgrade = ClanUpgradeTier.KIT_SHOP2,
            prerequisites = { ClanUpgradeTier.CLAN_LEVEL5 }
        },
        [ClanUpgradeTier.KIT_SHOP2] = {
            description = "Increase the number of possible kits that you can unlock in the kit shop by +1",
            level = 2,
            value = 3,
            cost = 5E+06,
            currency = "ClanCoin",
            rewards = { "2 → 3 kits" },
            type = ClanUpgradeType.KIT_SHOP,
            prerequisites = { ClanUpgradeTier.CLAN_LEVEL7 }
        },
        [ClanUpgradeTier.SHOP1] = {
            description = "Open up a shop for your clan members to purchase items!",
            level = 1,
            value = 0,
            cost = 1E+06,
            currency = "ClanCoin",
            rewards = { "Unlocks the shop" },
            type = ClanUpgradeType.SHOP,
            nextUpgrade = ClanUpgradeTier.SHOP2,
            prerequisites = { ClanUpgradeTier.CLAN_LEVEL1 }
        },
        [ClanUpgradeTier.SHOP2] = {
            description = "Open up a shop for your clan members to purchase items!",
            level = 2,
            value = 0,
            cost = 1500000,
            currency = "ClanCoin",
            rewards = { "Unlock more items" },
            type = ClanUpgradeType.SHOP,
            nextUpgrade = ClanUpgradeTier.SHOP3,
            prerequisites = { ClanUpgradeTier.CLAN_LEVEL3 }
        },
        [ClanUpgradeTier.SHOP3] = {
            description = "Open up a shop for your clan members to purchase items!",
            level = 3,
            value = 0,
            cost = 3E+06,
            currency = "ClanCoin",
            rewards = { "Unlock more items" },
            type = ClanUpgradeType.SHOP,
            nextUpgrade = ClanUpgradeTier.SHOP4,
            prerequisites = { ClanUpgradeTier.CLAN_LEVEL5 }
        },
        [ClanUpgradeTier.SHOP4] = {
            description = "Open up a shop for your clan members to purchase items!",
            level = 4,
            value = 0,
            cost = 5E+06,
            currency = "ClanCoin",
            rewards = { "Unlock more items" },
            type = ClanUpgradeType.SHOP,
            prerequisites = { ClanUpgradeTier.CLAN_LEVEL8 }
        },
        [ClanUpgradeTier.CLAN_ICON] = {
            description = "Clan Swag",
            level = 1,
            value = 5,
            cost = 5E+05,
            currency = "ClanCoin",
            rewards = { "Unlocks the clan emblem" },
            type = ClanUpgradeType.CLAN_ICON,
            prerequisites = { ClanUpgradeTier.CLAN_LEVEL3 }
        },
        [ClanUpgradeTier.CRATE_ALTAR_1] = {
            description = "Upgrade your luck at the crate altar inside your clan HQ",
            level = 1,
            value = 0,
            cost = 25000,
            currency = "ClanWarCoin",
            rewards = { "Unlocks a crate altar with increased luck" },
            type = ClanUpgradeType.CRATE_ALTAR,
            nextUpgrade = ClanUpgradeTier.CRATE_ALTAR_2,
            prerequisites = { ClanUpgradeTier.CLAN_LEVEL3 }
        },
        [ClanUpgradeTier.CRATE_ALTAR_2] = {
            description = "Upgrade your luck at the crate altar inside your clan HQ",
            level = 2,
            value = 0,
            cost = 50000,
            currency = "ClanWarCoin",
            rewards = { "Unlocks a crate altar with even more luck" },
            type = ClanUpgradeType.CRATE_ALTAR,
            nextUpgrade = ClanUpgradeTier.CRATE_ALTAR_3,
            prerequisites = { ClanUpgradeTier.CLAN_LEVEL5 }
        },
        [ClanUpgradeTier.CRATE_ALTAR_3] = {
            description = "Upgrade your luck at the crate altar inside your clan HQ",
            level = 3,
            value = 0,
            cost = 1E+05,
            currency = "ClanWarCoin",
            rewards = { "Unlocks a crate altar with even more luck" },
            type = ClanUpgradeType.CRATE_ALTAR,
            prerequisites = { ClanUpgradeTier.CLAN_LEVEL8 }
        }
    }
}
