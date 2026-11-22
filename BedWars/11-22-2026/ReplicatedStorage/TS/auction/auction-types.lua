-- https://lua.expert

local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Clan = 0
t1[0] = "Clan"
self.ClanIndividual = 1
t1[1] = "ClanIndividual"

local t4 = {
    [self.Clan] = {
        name = "Clan"
    },
    [self.ClanIndividual] = {
        name = "Personal"
    }
}
local t5 = {}
local self2 = setmetatable({}, {
    __index = t5
})

self2.BidTooLow = 0
t5[0] = "BidTooLow"
self2.PlayerSpamming = 1
t5[1] = "PlayerSpamming"
self2.InsufficientFunds = 2
t5[2] = "InsufficientFunds"
self2.AlreadyOwnsItem = 3
t5[3] = "AlreadyOwnsItem"
self2.ClanMemberUnauthorized = 4
t5[4] = "ClanMemberUnauthorized"
self2.DataStoreError = 5
t5[5] = "DataStoreError"
self2.InvalidBidAmount = 6
t5[6] = "InvalidBidAmount"

return {
    AuctionType = self,
    AuctionTypeMeta = t4,
    BidErrorKind = self2
}
