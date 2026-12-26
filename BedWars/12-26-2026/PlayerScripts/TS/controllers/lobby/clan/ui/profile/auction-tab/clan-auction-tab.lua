-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getAuctionBidCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-bid-currencies").getAuctionBidCurrencyMeta
local AuctionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-types").AuctionType
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanProfilePageLayout = RuntimeLib.import(script, script.Parent.Parent, "clan-profile-page-layout").ClanProfilePageLayout
local PillCounter = RuntimeLib.import(script, script.Parent.Parent, "war-tab", "pill-counter").PillCounter
local ClanAuction = RuntimeLib.import(script, script.Parent, "clan-auction").ClanAuction
local ClanAuctionSubTabButton = RuntimeLib.import(script, script.Parent, "clan-auction-sub-tab-button").ClanAuctionSubTabButton
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.PERSONAL = 0
t1[0] = "PERSONAL"
self.CLAN = 1
t1[1] = "CLAN"
self.MY_AUCTIONS = 2
t1[2] = "MY_AUCTIONS"

local t4 = {
    [self.PERSONAL] = {
        Text = "Personal",
        Icon = "rbxassetid://7173696651904",
        Index = 0,
        AuctionTabType = AuctionType.ClanIndividual
    },
    [self.CLAN] = {
        Text = "Clan",
        Icon = "rbxassetid://7173696651904",
        Index = 1,
        AuctionTabType = AuctionType.Clan
    },
    [self.MY_AUCTIONS] = {
        Text = "My Auctions",
        Icon = "rbxassetid://7173696651904",
        Index = 3,
        AuctionTabType = "My Auctions"
    }
}

local function v3(p1, p2) -- line: 56
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), v1 (copy), inspect (copy), src (copy), RunService (copy), ClientStore (copy), getAuctionBidCurrencyMeta (copy), LoggerProvider (copy), default (copy), Theme (copy), ClanProfilePageLayout (copy), PillCounter (copy), ClanAuction (copy), ClanAuctionSubTabButton (copy), self (copy), t4 (copy)
    local useState, useMemo, useEffect = p2.useState, p2.useMemo, p2.useEffect
    local v4, v5 = useState(self.PERSONAL)
    local v6 = useMemo(function() -- line: 61
        -- upvalues: v4 (copy), v1 (copy), t4 (copy)
        for v7, v8 in (v1.values(t4)) do
            local _ = v7 - 1

            if v8.Index == v4 == true then
                return v8
            end
        end

        return nil
    end, { v4 })

    useEffect(function() -- line: 77
        -- upvalues: DeviceUtil (copy), inspect (copy), RunService (copy), ClientStore (copy), LoggerProvider (copy), default (copy)
        if not RunService:IsClient() or DeviceUtil.isHoarceKat() then
            return nil
        end

        local v9 = false
        local connection

        task.defer(function() -- line: 83
            -- upvalues: v9 (ref), connection (ref), inspect (copy), ClientStore (copy), LoggerProvider (copy), default (copy)
            if v9 then
                return nil
            end

            local ClanAuctionTab = LoggerProvider.getLogger("ClanAuctionTab")

            ClanAuctionTab:Debug("Getting all auction info...")
            default.Client:Get("GetAllAuctionInfo"):CallServerAsync():andThen(function(p3) -- line: 90
                -- upvalues: ClanAuctionTab (copy), v9 (ref), inspect (copy), ClientStore (copy)
                if v9 or not p3 then
                    return nil
                end

                ClanAuctionTab:Debug("Setting auctions", inspect(p3.auctions))
                ClientStore:dispatch({
                    type = "ClanSetAuctions",
                    auctions = p3.auctions
                })
                ClanAuctionTab:Debug("Setting auction items", inspect(p3.auctionItems))
                ClientStore:dispatch({
                    type = "ClanSetAuctionItems",
                    auctionItems = p3.auctionItems
                })
            end)
            default.Client:Get("GetAllAuctionBids"):CallServerAsync():andThen(function(p4) -- line: 106
                -- upvalues: ClanAuctionTab (copy), v9 (ref), inspect (copy), ClientStore (copy)
                if v9 or not p4 then
                    return nil
                end

                ClanAuctionTab:Debug("Setting winning auction bids", inspect(p4))
                ClientStore:dispatch({
                    type = "ClanSetWinningAuctionBids",
                    winningAuctionBids = p4.winningAuctionBids
                })
                ClientStore:dispatch({
                    type = "ClanSetAllAuctionBidIds",
                    allAuctionBidIds = p4.allAuctionBidIds
                })
            end)
            connection = default.Client:Get("SendAuctionUpdate"):Connect(function(p5) -- line: 120
                -- upvalues: ClanAuctionTab (copy), inspect (copy), ClientStore (copy)
                ClanAuctionTab:Debug("Recieved auction update", inspect(p5))
                ClientStore:dispatch({
                    type = "ClanSetAuctions",
                    auctions = p5.updatedAuctions
                })

                local t5 = {
                    type = "ClanSetAuctionItems"
                }
                local updatedAuctionItems = p5.updatedAuctionItems

                local function v10(p6) -- line: 132
                    return {
                        p6.id,
                        p6
                    }
                end

                local v12 = table.create(#updatedAuctionItems)

                for v13, v14 in updatedAuctionItems do
                    local _ = v13 - 1

                    v12[v13] = {
                        v14.id,
                        v14
                    }
                end

                local t6 = {}

                for _, v15 in v12 do
                    t6[v15[1]] = v15[2]
                end

                t5.auctionItems = t6
                ClientStore:dispatch(t5)
            end)
        end)

        return function() -- line: 149
            -- upvalues: v9 (ref), connection (ref), LoggerProvider (copy), default (copy)
            v9 = true

            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end

            task.defer(function() -- line: 155
                -- upvalues: LoggerProvider (copy), default (copy)
                default.Client:Get("UnregisterForAuctionUpdates"):CallServer()
                LoggerProvider.getLogger("ClanAuctionTab"):Debug("Unregistered auction updates.")
            end)
        end
    end, {})

    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v16 = #t7
    local t8 = {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 25)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local _ = #t9
    local v17 = table.create(4, "")

    local function v18(_, p8) -- line: 183
        -- upvalues: v4 (copy), v5 (copy), ColorUtil (copy), Empty (copy), v1 (copy), src (copy), Theme (copy), ClanAuctionSubTabButton (copy), t4 (copy)
        local v19

        for v20, v21 in (v1.values(t4)) do
            local _ = v20 - 1

            if v21.Index == p8 == true then
                v19 = v21
                break
            end

            v19 = nil
        end

        local v22 = UDim2.new(0.25, -2, 1, 0)

        if v19 then
            return (src.createFragment({
                [tostring(p8)] = src.createElement(ClanAuctionSubTabButton, {
                    Size = v22,
                    Text = v19.Text,
                    BackgroundColor3 = Theme.backgroundTertiary,
                    TextColor3 = ColorUtil.WHITE,
                    Tab = p8,
                    ActiveTab = v4,
                    SetTab = v5,
                    LayoutOrder = p8
                })
            }))
        end

        return (src.createFragment({
            [tostring(p8)] = src.createElement(Empty, {
                Size = v22,
                LayoutOrder = p8
            })
        }))
    end

    local v24 = table.create(#v17)

    for v25, v26 in v17 do
        v24[v25] = v18(v26, v25 - 1, v17)
    end

    local t10 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.6, 1)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            HorizontalFlex = "SpaceBetween",
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 2),
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0, 6)
        })
    }
    local v27 = #t11

    for v28, v29 in v24 do
        t11[v27 + v28] = v29
    end

    t9.Tabs = src.createElement(Empty, t10, t11)

    local t12 = {
        LayoutOrder = 2,
        Size = UDim2.new(0.4, 0, 0, 20)
    }
    local t13 = {
        src.createElement("UIListLayout", {
            HorizontalFlex = "SpaceBetween",
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left
        })
    }
    local v30 = #t13
    local t14 = {
        Icon = getAuctionBidCurrencyMeta("ClanContributionCoin").icon
    }
    local clanContributionShop = p1.store.Clans.clanContributionShop

    if clanContributionShop ~= nil then
        clanContributionShop = clanContributionShop.clanContributionCoins
    end

    t14.Amount = if clanContributionShop == nil then 0 else clanContributionShop
    t14.Tooltip = getAuctionBidCurrencyMeta("ClanContributionCoin").name
    t14.FrameProps = {
        LayoutOrder = 1,
        Size = UDim2.new(0.48, 0, 1, 0)
    }
    t13[v30 + 1] = src.createElement(PillCounter, t14)

    local t15 = {
        Icon = getAuctionBidCurrencyMeta("ClanWarCrystal").icon
    }
    local clanWarCoins = p1.Clan.clanWarCoins

    t15.Amount = if clanWarCoins == nil then 0 else clanWarCoins
    t15.Tooltip = getAuctionBidCurrencyMeta("ClanWarCrystal").name
    t15.FrameProps = {
        LayoutOrder = 2,
        Size = UDim2.new(0.48, 0, 1, 0)
    }
    t13[v30 + 2] = src.createElement(PillCounter, t15)
    t9.Currency = src.createElement(Empty, t12, t13)
    t7.Header = src.createElement(Empty, t8, t9)

    local t16 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 1, -40)
    }

    t16.AuctionTabType = if v6 ~= nil then v6.AuctionTabType else v6
    t7[v16 + 1] = src.createElement(ClanAuction, t16)

    return src.createElement(ClanProfilePageLayout, {}, t7)
end

return {
    ClanProfileAuctionTab = src2.new(src)(v3)
}
