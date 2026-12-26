-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, Padding, StringUtil = out.ColorUtil, out.Empty, out.Padding, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RewardShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "reward", "ui", "reward-showcase").RewardShowcase
local getAuctionBidCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-bid-currencies").getAuctionBidCurrencyMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanAuctionItemTagBanner = RuntimeLib.import(script, script.Parent, "clan-auction-item-tag-banner").ClanAuctionItemTagBanner

local function v1(p1, p2) -- line: 16
    -- upvalues: ColorUtil (copy), Empty (copy), Padding (copy), StringUtil (copy), src (copy), RewardShowcase (copy), getAuctionBidCurrencyMeta (copy), BedwarsImageId (copy), RewardUtils (copy), Theme (copy), ClanAuctionItemTagBanner (copy)
    local useMemo = p2.useMemo
    local v2 = useMemo(function() -- line: 18
        -- upvalues: p1 (copy)
        return p1.ActiveAuctionItemId == p1.AuctionItem.id
    end, {
        p1.ActiveAuctionItemId,
        p1.AuctionItem
    })
    local v3 = useMemo(function() -- line: 21
        -- upvalues: p1 (copy)
        for v4, v5 in p1.AuctionItem.winningBids do
            local _ = v4 - 1

            if (if v5.bidderId.kind ~= "Player" then v5.bidderId.kind == "Clan" and p1.MyClanId ~= nil and v5.bidderId.id == p1.MyClanId elseif p1.BidderUserId == nil then v5.bidderId.kind == "Clan" and p1.MyClanId ~= nil and v5.bidderId.id == p1.MyClanId else v5.bidderId.id == p1.BidderUserId or v5.bidderId.kind == "Clan" and p1.MyClanId ~= nil and v5.bidderId.id == p1.MyClanId) == true then
                return v5
            end
        end

        return nil
    end, {
        p1.AuctionItem,
        p1.MyClanId,
        p1.BidderUserId
    })
    local t1 = {}

    for v6, v7 in p1 do
        t1[v6] = v7
    end

    local Size = p1.Size

    t1.Size = nil
    t1.AuctionItem = nil
    t1.ActiveAuctionItemId = nil
    t1.SetActiveAuctionItemId = nil
    t1.MyClanId = nil
    t1.BidderUserId = nil
    t1.IsOutbid = nil

    local t2 = {
        Size = Size,
        ImageTransparency = 1,
        BackgroundTransparency = 1,
        [src.Event.Activated] = function() -- line: 54
            -- upvalues: p1 (copy)
            p1.SetActiveAuctionItemId(p1.AuctionItem.id)
        end
    }
    local t3 = {}
    local v8 = #t3
    local t4 = {}

    for v9, v10 in t1 do
        t4[v9] = v10
    end

    t4.Size = UDim2.new(1, -2, 1, -2)
    t4.AnchorPoint = Vector2.new(0.5, 0.5)
    t4.Position = UDim2.fromScale(0.5, 0.5)
    t4.ClipsDescendants = true

    local t5 = {}
    local v11 = #t5
    local t6 = {
        ZIndex = 1000,
        Size = UDim2.fromScale(1, 0.84)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.05, 0)
        })
    }
    local v12 = #t7
    local v13 = p1.IsOutbid and src.createElement(ClanAuctionItemTagBanner, {
        Type = "outbid",
        LayoutOrder = 1,
        Text = "OUTBIDDED"
    })

    if v13 then
        t7[v12 + 1] = v13
    end

    local v14 = #t7
    local v15 = v3 ~= nil and src.createElement(ClanAuctionItemTagBanner, {
        Type = "bidding",
        LayoutOrder = 1,
        Text = "BIDDING"
    })

    if v15 then
        t7[v14 + 1] = v15
    end

    t7[#t7 + 1] = src.createElement(ClanAuctionItemTagBanner, {
        Type = "bids",
        LayoutOrder = 2,
        Text = tostring(#p1.AuctionItem.winningBids) .. "/" .. tostring(p1.AuctionItem.maxWinningBids)
    })
    t5[v11 + 1] = src.createElement(Empty, t6, t7)
    t5[v11 + 2] = src.createElement(Empty, {
        Size = UDim2.fromScale(1, 0.84)
    }, {
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement(Padding, {
                Padding = UDim.new(0.05, 0)
            }),
            src.createElement(RewardShowcase, {
                Reward = p1.AuctionItem.definition.reward,
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            TextWrapped = true,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.25),
            Position = UDim2.fromScale(0.5, 1),
            AnchorPoint = Vector2.new(0.5, 1),
            Text = RewardUtils.getRewardName(p1.AuctionItem.definition.reward),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MinTextSize = 10,
                MaxTextSize = 18
            })
        })
    })
    t5[v11 + 3] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 3)
    })

    local v19 = v2 and src.createElement("UIStroke", {
        Thickness = 2,
        Color = Theme.mcGold
    })

    if v19 then
        t5[v11 + 4] = v19
    end

    local v20 = #t5
    local t9 = {
        Size = UDim2.fromScale(1, 0.16),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        BackgroundColor3 = ColorUtil.WHITE
    }
    local t10 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        })
    }
    local v21 = #t10
    local t11 = {
        ClipsDescendants = true,
        Size = UDim2.new(1, -20, 1, 0),
        Position = UDim2.fromScale(0, 0.5),
        AnchorPoint = Vector2.new(0, 0.5)
    }
    local t13 = {
        src.createElement("UIListLayout", {
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 2)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 2),
            PaddingRight = UDim.new(0, 2)
        }),
        src.createElement(Empty, {
            LayoutOrder = 1,
            Size = if v3 == nil then UDim2.fromScale(1, 1) else UDim2.fromScale(0.5, 1)
        }, {
            src.createElement("UIListLayout", {
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 1)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromOffset(12, 12),
                Image = BedwarsImageId.MONEY_BILL_TREND_UP_SHARP_SOLID_FULL,
                ImageColor3 = Theme.mcGold
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement("TextLabel", {
                LayoutOrder = 2,
                TextScaled = true,
                TextTransparency = 0.2,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -13, 1, 0),
                Text = StringUtil.formatNumberShorthand(p1.AuctionItem.currentBid),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                Font = Enum.Font.Roboto,
                TextColor3 = ColorUtil.BLACK,
                TextTruncate = Enum.TextTruncate.AtEnd
            }, {
                src.createElement("UITextSizeConstraint", {
                    MinTextSize = 6,
                    MaxTextSize = 22
                })
            })
        })
    }
    local v24 = #t13
    local v25 = v3 ~= nil and src.createElement(Empty, {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.5, 1)
    }, {
        src.createElement("UIListLayout", {
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 1)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromOffset(12, 12),
            Image = BedwarsImageId.SACK_DOLLAR_SOLID_FULL,
            ImageColor3 = ColorUtil.darken(Theme.mcGreen, 0.8)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        src.createElement("TextLabel", {
            LayoutOrder = 2,
            TextScaled = true,
            TextTransparency = 0.2,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, -13, 1, 0),
            Text = StringUtil.formatNumberShorthand(v3.maxAmount),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            Font = Enum.Font.Roboto,
            TextColor3 = ColorUtil.BLACK,
            TextTruncate = Enum.TextTruncate.AtEnd
        }, {
            src.createElement("UITextSizeConstraint", {
                MinTextSize = 6,
                MaxTextSize = 22
            })
        })
    })

    if v25 then
        t13[v24 + 1] = v25
    end

    t10[v21 + 1] = src.createElement(Empty, t11, t13)
    t10[v21 + 2] = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -4, 1, -4),
        Position = UDim2.fromScale(1, 0.5),
        AnchorPoint = Vector2.new(1, 0.5),
        Image = getAuctionBidCurrencyMeta(p1.AuctionItem.definition.bidCurrency).icon
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t5[v20 + 1] = src.createElement("Frame", t9, t10)
    t3[v8 + 1] = src.createElement("Frame", t4, t5)

    return src.createFragment({
        ClanAuctionItemShopCard = src.createElement("ImageButton", t2, t3)
    })
end

return {
    ClanAuctionItemShopCard = src2.new(src)(v1)
}
