-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, Countdown, DeviceUtil = out.Button, out.ColorUtil, out.Countdown, out.DeviceUtil
local Empty, Padding = out.Empty, out.Padding
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RewardShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "reward", "ui", "reward-showcase").RewardShowcase
local getAuctionBidCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-bid-currencies").getAuctionBidCurrencyMeta
local AuctionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-types").AuctionType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanAuctionInfoCardPill = RuntimeLib.import(script, script.Parent, "clan-auction-item-info-card-pill").ClanAuctionInfoCardPill

local function v1(p1, p2) -- line: 20
    -- upvalues: Button (copy), ColorUtil (copy), Countdown (copy), DeviceUtil (copy), Empty (copy), Padding (copy), KnitClient (copy), src (copy), RewardShowcase (copy), getAuctionBidCurrencyMeta (copy), AuctionType (copy), BedwarsImageId (copy), RewardUtils (copy), Theme (copy), ClanAuctionInfoCardPill (copy)
    local useState = p2.useState
    local v2 = if p1.AuctionItem then math.ceil(p1.AuctionItem.currentBid) else 0
    local v3, v4 = useState("")
    local AuctionItem = p1.AuctionItem

    if AuctionItem ~= nil then
        local winningBids = AuctionItem.winningBids

        AuctionItem = nil

        for v5, v6 in winningBids do
            local _ = v5 - 1

            if (if v6.bidderId.kind ~= "Player" then v6.bidderId.kind == "Clan" and p1.MyClanId ~= nil and v6.bidderId.id == p1.MyClanId elseif p1.BidderUserId == nil then v6.bidderId.kind == "Clan" and p1.MyClanId ~= nil and v6.bidderId.id == p1.MyClanId else v6.bidderId.id == p1.BidderUserId or v6.bidderId.kind == "Clan" and p1.MyClanId ~= nil and v6.bidderId.id == p1.MyClanId) == true then
                AuctionItem = v6
                break
            end

            AuctionItem = nil
        end
    end

    local function v7() -- line: 42
        -- upvalues: p1 (copy), v3 (copy), v2 (copy), DeviceUtil (copy), KnitClient (copy), AuctionType (copy)
        if not p1.AuctionItem then
            return nil
        end

        local v9 = tonumber(if #v3 == 0 then tostring(v2) else v3)

        if v9 == nil then
            v9 = 0
        end

        local t1

        if p1.AuctionItem.auctionType == AuctionType.Clan then
            if p1.MyClanId == nil then
                return nil
            end

            t1 = {
                kind = "Clan",
                id = p1.MyClanId
            }
        else
            if p1.BidderUserId == nil then
                return nil
            end

            t1 = {
                kind = "Player",
                id = p1.BidderUserId
            }
        end

        if DeviceUtil.isHoarceKat() then
            print("Placing bid for " .. p1.AuctionItem.id .. " with max bid " .. tostring(v9))

            return nil
        end

        KnitClient.Controllers.AuctionController:openBidModal(p1.AuctionItem.id, v9, t1)
    end

    local t2 = {}

    for v10, v11 in p1 do
        t2[v10] = v11
    end

    t2.Auction = nil
    t2.AuctionItem = nil
    t2.MyClanId = nil
    t2.BidderUserId = nil

    local t3 = {}

    for v12, v13 in t2 do
        t3[v12] = v13
    end

    local AuctionItem2 = p1.AuctionItem

    if AuctionItem2 then
        local t4 = {
            Size = UDim2.fromScale(1, 1)
        }
        local t5 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4)
            }),
            src.createElement(Padding, {
                Padding = UDim.new(0.04, 0)
            }),
            src.createElement(Empty, {
                LayoutOrder = 1,
                Size = UDim2.fromScale(1, 0.6)
            }, {
                src.createElement(Padding, {
                    Padding = UDim.new(0.05, 0)
                }),
                src.createElement(RewardShowcase, {
                    Reward = p1.AuctionItem.definition.reward,
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5)
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    }),
                    src.createElement("TextLabel", {
                        ZIndex = 10,
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(1, 0.25),
                        Position = UDim2.fromScale(0.5, 1),
                        AnchorPoint = Vector2.new(0.5, 0.8),
                        Text = RewardUtils.getRewardName(p1.AuctionItem.definition.reward),
                        TextColor3 = ColorUtil.WHITE,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
                    }, {
                        src.createElement("UITextSizeConstraint", {
                            MinTextSize = 10,
                            MaxTextSize = 28
                        })
                    })
                })
            })
        }
        local v14 = #t5
        local t6 = {
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 15)
        }
        local t7 = {}
        local v15 = #t7
        local t8 = {
            Size = UDim2.fromScale(1, 1)
        }
        local t9 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4)
            }),
            src.createElement("ImageLabel", {
                LayoutOrder = 0,
                BackgroundTransparency = 1,
                Image = BedwarsImageId.HUD_TIMER_ICON,
                Size = UDim2.fromOffset(14, 14),
                ScaleType = Enum.ScaleType.Fit
            })
        }
        local v16 = #t9
        local v17 = p1.Auction and src.createElement(Countdown, {
            EndTime = p1.Auction.endEpochTime,
            CountdownConfig = {
                days = true,
                hours = true,
                seperator = ":"
            },
            TextLabel = {
                TextScaled = true,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0, 1),
                AutomaticSize = Enum.AutomaticSize.X,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            }
        })

        if v17 then
            t9[v16 + 1] = v17
        end

        t7[v15 + 1] = src.createElement(Empty, t8, t9)
        t7[v15 + 2] = src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(1, 0.5),
            Text = tostring(#p1.AuctionItem.winningBids) .. "/" .. tostring(p1.AuctionItem.maxWinningBids) .. " Bids",
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        })
        t5[v14 + 1] = src.createElement(Empty, t6, t7)
        t5[v14 + 2] = src.createElement(ClanAuctionInfoCardPill, {
            BorderSizePixel = 0,
            Text = "Current Bid",
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 0.075),
            BackgroundColor3 = Theme.backgroundSecondary,
            Icon = {
                image = BedwarsImageId.MONEY_BILL_TREND_UP_SHARP_SOLID_FULL,
                color = Theme.mcGold
            },
            Amount = p1.AuctionItem.currentBid,
            CurrencyIcon = getAuctionBidCurrencyMeta(p1.AuctionItem.definition.bidCurrency).icon
        })

        local v21 = AuctionItem ~= nil and src.createElement(ClanAuctionInfoCardPill, {
            BorderSizePixel = 0,
            Text = "Your Max Bid",
            LayoutOrder = 4,
            Size = UDim2.fromScale(1, 0.075),
            BackgroundColor3 = Theme.backgroundSecondary,
            Icon = {
                image = BedwarsImageId.SACK_DOLLAR_SOLID_FULL,
                color = ColorUtil.darken(Theme.mcGreen, 0.8)
            },
            Amount = AuctionItem.maxAmount,
            CurrencyIcon = getAuctionBidCurrencyMeta(p1.AuctionItem.definition.bidCurrency).icon
        })

        if v21 then
            t5[v14 + 3] = v21
        end

        local v22 = #t5

        t5[v22 + 1] = src.createElement("Frame", {
            LayoutOrder = 6,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 3),
            BackgroundColor3 = Theme.backgroundSecondary
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            })
        })
        t5[v22 + 2] = src.createElement("TextLabel", {
            Text = "Max Bid",
            TextTransparency = 0.2,
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 7,
            Size = UDim2.fromScale(1, 0.045),
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        })
        t5[v22 + 3] = src.createElement(Empty, {
            LayoutOrder = 8,
            Size = UDim2.fromScale(1, 0.075)
        }, {
            src.createElement("UIListLayout", {
                HorizontalFlex = "SpaceBetween",
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4)
            }),
            src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.new(0.7, -2, 1, 0),
                BackgroundColor3 = Theme.backgroundTertiary
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0, 2),
                    PaddingBottom = UDim.new(0, 2),
                    PaddingLeft = UDim.new(0, 4)
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 6)
                }),
                src.createElement("TextBox", {
                    Size = UDim2.fromScale(1, 1),
                    Text = "",
                    PlaceholderText = "DEFAULT BID: " .. tostring(v2),
                    PlaceholderColor3 = Color3.fromRGB(166, 166, 186),
                    ClearTextOnFocus = false,
                    TextColor3 = ColorUtil.WHITE,
                    TextScaled = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    BackgroundTransparency = 1,
                    FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
                    [src.Change.Text] = function(p3) -- line: 291
                        -- upvalues: v4 (copy)
                        v4(p3.Text)
                    end
                })
            }),
            src.createElement(Button, {
                Text = "BID",
                Size = UDim2.new(0.3, -2, 1, 0),
                TextLabel = {
                    TextScaled = true,
                    FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
                },
                BackgroundColor3 = Theme.backgroundSuccess,
                OnClick = function() -- OnClick | line: 304
                    -- upvalues: v7 (copy)
                    v7()
                end
            })
        })
        AuctionItem2 = src.createElement(Empty, t4, t5)
    end

    local t15 = {}
    local v28 = #t15

    if AuctionItem2 then
        t15[v28 + 1] = AuctionItem2
    end

    return src.createFragment({
        ClanAuctionItemInfoCard = src.createElement("Frame", t3, t15)
    })
end

return {
    ClanAuctionItemInfoCard = src2.new(src)(v1)
}
