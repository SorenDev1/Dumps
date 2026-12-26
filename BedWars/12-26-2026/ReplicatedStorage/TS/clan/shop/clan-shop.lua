-- https://lua.expert

local BedwarsImageId = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local t1 = {}
local t2 = {}
local self = setmetatable({}, {
    __index = t2
})

self.CLAN_CONTRIBUTION_COIN = 0
t2[0] = "CLAN_CONTRIBUTION_COIN"
self.CLAN_WAR_CRYSTAL = 1
t2[1] = "CLAN_WAR_CRYSTAL"
self.CLAN_COIN = 2
t2[2] = "CLAN_COIN"
t1.ClanShopCurrency = self
t1.ClanShopCurrencyMeta = {
    [self.CLAN_CONTRIBUTION_COIN] = {
        name = "Clan Contribution Coins",
        icon = BedwarsImageId.CLAN_CP_COIN
    },
    [self.CLAN_WAR_CRYSTAL] = {
        name = "Crystals",
        icon = BedwarsImageId.CLAN_CRYSTAL
    },
    [self.CLAN_COIN] = {
        name = "Clan Coins",
        icon = BedwarsImageId.COIN
    }
}

return {
    ClanShop = t1
}
