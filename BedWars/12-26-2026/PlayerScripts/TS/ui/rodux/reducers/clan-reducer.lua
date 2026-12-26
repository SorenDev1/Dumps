-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local t1 = {
    hasClanPass = false,
    incomingClanInvites = {},
    playerToClanTag = {},
    auctions = {},
    auctionItems = {},
    winningAuctionBids = {},
    allAuctionBidIds = {}
}

return {
    ClansReducer = function(p1, p2) -- ClansReducer | line: 13
        -- upvalues: v1 (copy), t1 (copy)
        local v2 = if p1 == nil then t1 else p1

        if p2.type == "ClanUpdate" then
            local v3 = v1.deepCopy(v2)

            v3.myClanId = p2.myClanId
            v3.myClan = p2.myClan
            v3.myClanMember = p2.me

            return v3
        end

        if p2.type == "ClanSetMyClanProfile" then
            v2.myClan = p2.myClanProfile
        elseif p2.type == "ClanInviteIncoming" then
            v2.incomingClanInvites[p2.clanInvite.clanId] = p2.clanInvite
        elseif p2.type == "ClanInviteDelete" then
            v2.incomingClanInvites[p2.clanId] = nil
        elseif p2.type == "ClanSetClanPassPaid" then
            v2.hasClanPass = p2.paid
        elseif p2.type == "ClanSetClanInvites" then
            v2.incomingClanInvites = p2.incomingClanInvites
        elseif p2.type == "ClanSetShopData" then
            v2.clanContributionShop = {
                clanContributionCoins = p2.clanContributionCoins,
                weekPurchaseHistory = p2.weekPurchaseHistory
            }
        elseif p2.type == "ClanSetActiveClanWar" then
            v2.activeClanWar = p2.activeClanWar
        elseif p2.type == "ClanSetAuctions" then
            v2.auctions = p2.auctions
        elseif p2.type == "ClanSetAuctionItems" then
            v2.auctionItems = p2.auctionItems
        elseif p2.type == "ClanSetWinningAuctionBids" then
            v2.winningAuctionBids = p2.winningAuctionBids
        elseif p2.type == "ClanSetAllAuctionBidIds" then
            v2.allAuctionBidIds = p2.allAuctionBidIds
        end

        return v2
    end
}
