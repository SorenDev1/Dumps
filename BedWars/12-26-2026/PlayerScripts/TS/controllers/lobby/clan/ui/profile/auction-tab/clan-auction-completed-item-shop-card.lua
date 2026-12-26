-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, Padding = out.ColorUtil, out.Empty, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RewardShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "reward", "ui", "reward-showcase").RewardShowcase
local getAuctionBidCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-bid-currencies").getAuctionBidCurrencyMeta
local AuctionBidUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-bid-utils").AuctionBidUtils
local RewardUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-utils").RewardUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ClanAuctionItemTagBanner = RuntimeLib.import(script, script.Parent, "clan-auction-item-tag-banner").ClanAuctionItemTagBanner

local function v1(p1) -- line: 15
    -- upvalues: ColorUtil (copy), Empty (copy), Padding (copy), src (copy), RewardShowcase (copy), getAuctionBidCurrencyMeta (copy), AuctionBidUtils (copy), RewardUtils (copy), Theme (copy), ClanAuctionItemTagBanner (copy)
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    local Size = p1.Size
    local v4 = os.date("!%x", p1.WinningAuctionBid.auctionEndTime)

    t1.Size = nil
    t1.WinningAuctionBid = nil

    local t2 = {
        BackgroundTransparency = 1,
        Size = Size
    }
    local t3 = {}
    local v5 = #t3
    local t4 = {}

    for v6, v7 in t1 do
        t4[v6] = v7
    end

    t4.Size = UDim2.new(1, -2, 1, -2)
    t4.AnchorPoint = Vector2.new(0.5, 0.5)
    t4.Position = UDim2.fromScale(0.5, 0.5)
    t4.ClipsDescendants = true
    t3[v5 + 1] = src.createElement("Frame", t4, {
        src.createElement(Empty, {
            ZIndex = 1000,
            Size = UDim2.fromScale(1, 0.84)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0.05, 0)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.05, 0)
            }),
            src.createElement(ClanAuctionItemTagBanner, {
                Type = "time",
                LayoutOrder = 1,
                Text = "Ended " .. v4
            }),
            src.createElement(ClanAuctionItemTagBanner, {
                Type = "bids",
                LayoutOrder = 2,
                Text = tostring(p1.WinningAuctionBid.numberOfWinningBids) .. " Won"
            })
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.84)
        }, {
            src.createElement(Empty, {
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement(Padding, {
                    Padding = UDim.new(0.05, 0)
                }),
                src.createElement(RewardShowcase, {
                    Reward = p1.WinningAuctionBid.reward,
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
                Text = RewardUtils.getRewardName(p1.WinningAuctionBid.reward),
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
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.18),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1),
            BackgroundColor3 = Theme.backgroundPrimary
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 3)
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, 6),
                PaddingRight = UDim.new(0, 6),
                PaddingTop = UDim.new(0, 3),
                PaddingBottom = UDim.new(0, 3)
            }),
            src.createElement("TextLabel", {
                Text = "Sold For",
                TextScaled = true,
                TextTransparency = 0.1,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.3, 1),
                Position = UDim2.fromScale(0, 0.5),
                AnchorPoint = Vector2.new(0, 0.5),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
                TextColor3 = ColorUtil.WHITE
            }),
            src.createElement(Empty, {
                Size = UDim2.fromScale(0.7, 1),
                Position = UDim2.fromScale(1, 0.5),
                AnchorPoint = Vector2.new(1, 0.5)
            }, {
                src.createElement("UIListLayout", {
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4)
                }),
                src.createElement("TextLabel", {
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, -18, 1, 0),
                    Text = AuctionBidUtils.formatAmount(p1.WinningAuctionBid.winningBidAmount),
                    TextXAlignment = Enum.TextXAlignment.Right,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
                    TextColor3 = ColorUtil.WHITE
                }),
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromOffset(14, 14),
                    Image = getAuctionBidCurrencyMeta(p1.WinningAuctionBid.currency).icon
                })
            })
        })
    })

    return src.createFragment({
        ClanAuctionCompletedItemShopCard = src.createElement("Frame", t2, t3)
    })
end

return {
    ClanAuctionCompletedItemShopCard = src2.new(src)(v1)
}
