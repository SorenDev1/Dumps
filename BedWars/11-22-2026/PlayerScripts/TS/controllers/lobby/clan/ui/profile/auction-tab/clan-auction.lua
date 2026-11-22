-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty, OfflinePlayerUtil = out.DeviceUtil, out.Empty, out.OfflinePlayerUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local AuctionTypeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-types").AuctionTypeMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanAuctionItemInfoCard = RuntimeLib.import(script, script.Parent, "clan-auction-item-info-card").ClanAuctionItemInfoCard
local ClanAuctionItemShop = RuntimeLib.import(script, script.Parent, "clan-auction-item-shop").ClanAuctionItemShop

local function v1(p1, p2) -- line: 15
    -- upvalues: DeviceUtil (copy), Empty (copy), OfflinePlayerUtil (copy), src (copy), Players (copy), AuctionTypeMeta (copy), Theme (copy), ClanAuctionItemInfoCard (copy), ClanAuctionItemShop (copy)
    local useState, useMemo = p2.useState, p2.useMemo
    local LocalPlayer

    if DeviceUtil.isHoarceKat() then
        LocalPlayer = OfflinePlayerUtil.Dummy.Bryan3838.userId
    else
        LocalPlayer = Players.LocalPlayer

        if LocalPlayer ~= nil then
            LocalPlayer = LocalPlayer.UserId
        end
    end

    local v2 = useMemo(function() -- line: 29
        -- upvalues: p1 (copy), LocalPlayer (ref), AuctionTypeMeta (copy)
        local t1 = {}
        local t2 = {}
        local t3 = {}
        local v3 = #t3
        local v4 = p1.AllAuctionBidIds or {}
        local v5 = #v4

        table.move(v4, 1, v5, v3 + 1, t3)

        local v6 = v3 + v5
        local v7 = p1.ClanAllAuctionBidIds or {}

        table.move(v7, 1, #v7, v6 + 1, t3)

        for _, v8 in t3 do
            t2[v8] = true
        end

        local function v9(p3) -- line: 44
            -- upvalues: p1 (copy), LocalPlayer (ref)
            for v10, v11 in p3.winningBids do
                local _ = v10 - 1

                if (if v11.bidderId.kind ~= "Player" then v11.bidderId.kind == "Clan" and v11.bidderId.id == p1.MyClanId elseif LocalPlayer == nil then v11.bidderId.kind == "Clan" and v11.bidderId.id == p1.MyClanId else v11.bidderId.id == LocalPlayer or v11.bidderId.kind == "Clan" and v11.bidderId.id == p1.MyClanId) == true then
                    return v11
                end
            end

            return nil
        end

        local Auctions = p1.Auctions

        if Auctions ~= nil then
            local function v12(p4) -- line: 62
                -- upvalues: t1 (copy), t2 (copy), v9 (copy), p1 (copy), AuctionTypeMeta (copy)
                if p1.AuctionTabType == nil or p1.AuctionTabType ~= "My Auctions" and p4.auctionType ~= p1.AuctionTabType then
                    return nil
                end

                local t4 = {}
                local t5 = {}
                local activeItemsIds = p4.activeItemsIds

                local function v13(p5) -- line: 72
                    -- upvalues: t4 (copy), t5 (copy), t2 (copy), v9 (copy), p1 (copy)
                    local AuctionItems = p1.AuctionItems

                    if AuctionItems ~= nil then
                        AuctionItems = AuctionItems[p5]
                    end

                    if AuctionItems == nil then
                        return nil
                    end

                    local v14 = v9(AuctionItems) ~= nil
                    local v15 = t2[AuctionItems.id] ~= nil

                    if p1.AuctionTabType == "My Auctions" and not v14 and not v15 then
                        return nil
                    end

                    table.insert(t4, p5)

                    if p1.AuctionTabType == "My Auctions" and v15 and not v14 then
                        table.insert(t5, p5)
                    end
                end

                for v16, v17 in activeItemsIds do
                    v13(v17, v16 - 1, activeItemsIds)
                end

                if not (#t4 > 0) then
                    return
                end

                t1[p4.id] = {
                    Name = AuctionTypeMeta[p4.auctionType].name .. " Auctions",
                    AuctionId = p4.id,
                    AuctionItemIds = t4,
                    OutbidAuctionItemIds = t5
                }
            end

            for v18, v19 in Auctions do
                v12(v19, v18 - 1, Auctions)
            end
        end

        return t1
    end, {
        p1.Auctions,
        p1.AuctionItems,
        p1.AuctionTabType,
        p1.MyClanId,
        p1.AllAuctionBidIds,
        p1.ClanAllAuctionBidIds,
        LocalPlayer
    })
    local v20, v21 = useState(nil)
    local v22 = useMemo(function() -- line: 116
        -- upvalues: p1 (copy)
        return p1.Auctions or {}
    end, { p1.Auctions })
    local v23 = useMemo(function() -- line: 119
        -- upvalues: p1 (copy)
        return p1.AuctionItems or {}
    end, { p1.AuctionItems })
    local v24 = useMemo(function() -- line: 122
        -- upvalues: v2 (copy), v20 (copy)
        if v20 == nil then
            return nil
        end

        local v25

        for _, v26 in v2 do
            if v25 == nil then
                local AuctionItemIds = v26.AuctionItemIds

                if AuctionItemIds ~= nil then
                    AuctionItemIds = table.find(AuctionItemIds, v20) ~= nil
                end

                if AuctionItemIds then
                    v25 = v26
                end
            end
        end

        return if v25 ~= nil then v25 else nil
    end, { v20, v2 })
    local v27 = useMemo(function() -- line: 147
        -- upvalues: p1 (copy), v2 (copy)
        local t7 = {
            {
                Name = "Active Auctions",
                Kind = {
                    ActiveAuctions = v2
                }
            }
        }

        if p1.AuctionTabType == "My Auctions" then
            table.insert(t7, {
                Name = "Winning Auctions",
                Kind = {
                    PastAuctions = p1.WinningAuctionBids
                }
            })
        end

        return t7
    end, {
        p1.AuctionTabType,
        p1.WinningAuctionBids,
        v2
    })
    local t9 = {}

    for v28, v29 in p1 do
        t9[v28] = v29
    end

    t9.MyClanId = nil
    t9.ClanCoins = nil
    t9.ClanContributionCoins = nil
    t9.WinningAuctionBids = nil
    t9.AllAuctionBidIds = nil
    t9.ClanAllAuctionBidIds = nil
    t9.AuctionTabType = nil
    t9.Auctions = nil
    t9.AuctionItems = nil

    local t10 = {}

    for v30, v31 in t9 do
        t10[v30] = v31
    end

    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(ClanAuctionItemShop, {
            LayoutOrder = 0,
            Size = UDim2.fromScale(0.6, 1),
            AuctionGroups = v27,
            ActiveAuctionItemId = v20,
            SetActiveAuctionItemId = v21,
            MyClanId = p1.MyClanId,
            BidderUserId = LocalPlayer,
            Auctions = v22,
            AuctionItems = v23
        })
    }
    local v32 = #t11
    local t12 = {
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.4, 1),
        BackgroundColor3 = Theme.backgroundPrimary,
        MyClanId = p1.MyClanId,
        BidderUserId = LocalPlayer
    }
    local Auctions = p1.Auctions

    if Auctions ~= nil then
        local v33

        for v34, v35 in Auctions do
            local _ = v34 - 1

            if v35.id == (if v24 == nil then v24 else v24.AuctionId) == true then
                v33 = v35
                break
            end

            v33 = nil
        end

        Auctions = v33
    end

    t12.Auction = Auctions

    local AuctionItems = p1.AuctionItems

    t12.AuctionItem = if AuctionItems ~= nil then AuctionItems[v20] else AuctionItems
    t11[v32 + 1] = src.createElement(ClanAuctionItemInfoCard, t12)

    return src.createFragment({
        ClanAuction = src.createElement(Empty, t10, t11)
    })
end

local v36 = src2.new(src)(v1)

return {
    ClanAuction = src3.connect(function(p6, p7) -- line: 245
        local t13 = {}

        for v37, v38 in p7 do
            t13[v37] = v38
        end

        t13.MyClanId = p6.Clans.myClanId

        local myClan = p6.Clans.myClan

        t13.ClanCoins = if myClan ~= nil then myClan.coins else myClan

        local clanContributionShop = p6.Clans.clanContributionShop

        t13.ClanContributionCoins = if clanContributionShop ~= nil then clanContributionShop.clanContributionCoins else clanContributionShop
        t13.WinningAuctionBids = p6.Clans.winningAuctionBids
        t13.AllAuctionBidIds = p6.Clans.allAuctionBidIds

        local myClan2 = p6.Clans.myClan

        t13.ClanAllAuctionBidIds = if myClan2 ~= nil then myClan2.placeAuctionBids else myClan2
        t13.Auctions = p6.Clans.auctions
        t13.AuctionItems = p6.Clans.auctionItems

        return t13
    end)(v36)
}
