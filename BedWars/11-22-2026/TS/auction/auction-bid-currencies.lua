-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ClanShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "shop", "clan-shop").ClanShop
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local _ = {
    "ClanWarCrystal",
    "ClanContributionCoin",
    "BedCoins"
}
local t1 = {
    ClanWarCrystal = {
        name = ClanShop.ClanShopCurrencyMeta[ClanShop.ClanShopCurrency.CLAN_WAR_CRYSTAL].name,
        icon = ClanShop.ClanShopCurrencyMeta[ClanShop.ClanShopCurrency.CLAN_WAR_CRYSTAL].icon,
        currencyType = {
            clanShopCurrency = ClanShop.ClanShopCurrency.CLAN_WAR_CRYSTAL
        }
    },
    ClanContributionCoin = {
        name = ClanShop.ClanShopCurrencyMeta[ClanShop.ClanShopCurrency.CLAN_CONTRIBUTION_COIN].name,
        icon = ClanShop.ClanShopCurrencyMeta[ClanShop.ClanShopCurrency.CLAN_CONTRIBUTION_COIN].icon,
        currencyType = {
            clanShopCurrency = ClanShop.ClanShopCurrency.CLAN_CONTRIBUTION_COIN
        }
    },
    BedCoins = {
        name = "Bed Coins",
        icon = BedwarsImageId.BED_COIN_ICON,
        currencyType = {
            bedCoins = true
        }
    }
}

return {
    AUCTION_BID_CURRENCIES_META = t1,
    getAuctionBidCurrencyMeta = function(p1) -- line: 29
        -- upvalues: t1 (copy)
        return t1[p1]
    end
}
