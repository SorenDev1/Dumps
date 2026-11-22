-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local CrateItemRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity").CrateItemRarity
local getCrateItemRarityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-item", "crate-item-rarity-meta").getCrateItemRarityMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-border-meta")
local ClanBorderMeta, ClanBorderType = v1.ClanBorderMeta, v1.ClanBorderType
local ClanMemberRank = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-member").ClanMemberRank
local getClanHqBackgroundMusicMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-background-music-meta").getClanHqBackgroundMusicMeta
local getClanHqSkyboxMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-skybox-meta").getClanHqSkyboxMeta
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "hq", "clan-hq-types")
local ClanHqBackgroundMusicType, ClanHqSkyboxType = v2.ClanHqBackgroundMusicType, v2.ClanHqSkyboxType
local ClanUpgradeTier = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "upgrade", "clan-upgrade-type").ClanUpgradeTier
local ClanShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "shop", "clan-shop").ClanShop
local ClanShopItem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "shop", "clan-shop-items").ClanShopItem
local t1 = {
    [ConsumableType.LEVEL_UP_CRATE] = {
        price = 10000,
        maxPurchasesPerCycle = 1,
        name = getConsumableMeta(ConsumableType.LEVEL_UP_CRATE).displayName,
        image = getConsumableMeta(ConsumableType.LEVEL_UP_CRATE).image,
        currency = ClanShop.ClanShopCurrency.CLAN_CONTRIBUTION_COIN,
        items = {
            {
                consumable = {
                    amount = 1,
                    consumableType = ConsumableType.LEVEL_UP_CRATE
                }
            }
        },
        rarityColor = getCrateItemRarityMeta(getConsumableMeta(ConsumableType.LEVEL_UP_CRATE).rarity).gradient.colorTop,
        unlockedFromTier = ClanUpgradeTier.SHOP2
    },
    [ClanShopItem.BED_COIN_200] = {
        name = "200 Bed Coins",
        price = 4000,
        maxPurchasesPerCycle = 1,
        image = BedwarsImageId.BED_COIN_ICON,
        currency = ClanShop.ClanShopCurrency.CLAN_CONTRIBUTION_COIN,
        items = {
            {
                bedCoins = 200
            }
        },
        rarityColor = getCrateItemRarityMeta(CrateItemRarity.THREE_STAR).gradient.colorTop,
        unlockedFromTier = ClanUpgradeTier.SHOP2
    },
    [ClanShopItem.BED_COIN_300] = {
        name = "300 Bed Coins",
        price = 8000,
        maxPurchasesPerCycle = 1,
        image = BedwarsImageId.BED_COIN_ICON,
        currency = ClanShop.ClanShopCurrency.CLAN_CONTRIBUTION_COIN,
        items = {
            {
                bedCoins = 300
            }
        },
        rarityColor = getCrateItemRarityMeta(CrateItemRarity.THREE_STAR).gradient.colorTop,
        unlockedFromTier = ClanUpgradeTier.SHOP3
    },
    [ClanShopItem.VOID_SKYBOX] = {
        price = 20000,
        name = getClanHqSkyboxMeta(ClanHqSkyboxType.VOID_SKYBOX).title,
        image = getClanHqSkyboxMeta(ClanHqSkyboxType.VOID_SKYBOX).iconId,
        currency = ClanShop.ClanShopCurrency.CLAN_WAR_CRYSTAL,
        items = {
            {
                clanHqSkybox = ClanHqSkyboxType.VOID_SKYBOX
            }
        },
        rarityColor = getCrateItemRarityMeta(CrateItemRarity.THREE_STAR).gradient.colorTop,
        unlockedFromTier = ClanUpgradeTier.SHOP1,
        minimumPurchaseRank = ClanMemberRank.ADMIN
    }
}
local S10_LOBBY_MUSIC = ClanShopItem.S10_LOBBY_MUSIC
local t2 = {
    name = getClanHqBackgroundMusicMeta(ClanHqBackgroundMusicType.S10_LOBBY_MUSIC).title
}
local imageId = getClanHqBackgroundMusicMeta(ClanHqBackgroundMusicType.S10_LOBBY_MUSIC).imageId

t2.image = if imageId == nil then BedwarsImageId.MUSIC_SOLID else imageId
t2.price = 15000
t2.currency = ClanShop.ClanShopCurrency.CLAN_WAR_CRYSTAL
t2.items = {
    {
        clanHqBackgroundMusic = ClanHqBackgroundMusicType.S10_LOBBY_MUSIC
    }
}
t2.rarityColor = getCrateItemRarityMeta(CrateItemRarity.THREE_STAR).gradient.colorTop
t2.unlockedFromTier = ClanUpgradeTier.SHOP1
t2.minimumPurchaseRank = ClanMemberRank.ADMIN
t1[S10_LOBBY_MUSIC] = t2

local VOID_MUSIC = ClanShopItem.VOID_MUSIC
local t3 = {
    name = getClanHqBackgroundMusicMeta(ClanHqBackgroundMusicType.VOID_MUSIC).title
}
local imageId2 = getClanHqBackgroundMusicMeta(ClanHqBackgroundMusicType.VOID_MUSIC).imageId

t3.image = if imageId2 == nil then BedwarsImageId.MUSIC_SOLID else imageId2
t3.price = 15000
t3.currency = ClanShop.ClanShopCurrency.CLAN_WAR_CRYSTAL
t3.items = {
    {
        clanHqBackgroundMusic = ClanHqBackgroundMusicType.VOID_MUSIC
    }
}
t3.rarityColor = getCrateItemRarityMeta(CrateItemRarity.THREE_STAR).gradient.colorTop
t3.unlockedFromTier = ClanUpgradeTier.SHOP1
t3.minimumPurchaseRank = ClanMemberRank.ADMIN
t1[VOID_MUSIC] = t3
t1[ClanShopItem.SILVER_CLAN_BORDER] = {
    price = 225000,
    name = ClanBorderMeta[ClanBorderType.SILVER].title,
    image = ClanBorderMeta[ClanBorderType.SILVER].borderImage,
    currency = ClanShop.ClanShopCurrency.CLAN_COIN,
    items = {
        {
            clanBorder = ClanBorderType.SILVER
        }
    },
    rarityColor = getCrateItemRarityMeta(CrateItemRarity.THREE_STAR).gradient.colorTop,
    unlockedFromTier = ClanUpgradeTier.CLAN_LEVEL6,
    minimumPurchaseRank = ClanMemberRank.ADMIN
}
t1[ClanShopItem.GOLD_CLAN_BORDER] = {
    price = 5E+05,
    name = ClanBorderMeta[ClanBorderType.GOLD].title,
    image = ClanBorderMeta[ClanBorderType.GOLD].borderImage,
    currency = ClanShop.ClanShopCurrency.CLAN_COIN,
    items = {
        {
            clanBorder = ClanBorderType.GOLD
        }
    },
    rarityColor = getCrateItemRarityMeta(CrateItemRarity.THREE_STAR).gradient.colorTop,
    unlockedFromTier = ClanUpgradeTier.CLAN_LEVEL10,
    minimumPurchaseRank = ClanMemberRank.ADMIN
}

return {
    ClanShopItemsMeta = t1
}
