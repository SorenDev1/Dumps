-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, Padding = out.ColorUtil, out.Empty, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local AuctionBidUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "auction", "auction-bid-utils").AuctionBidUtils
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1) -- line: 11
    -- upvalues: ColorUtil (copy), Empty (copy), Padding (copy), src (copy), AuctionBidUtils (copy), Theme (copy)
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.Icon = nil
    t1.Text = nil
    t1.Amount = nil
    t1.CurrencyIcon = nil

    local t2 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundSecondary
    }

    for v4, v5 in t1 do
        t2[v4] = v5
    end

    return src.createFragment({
        ClanAuctionInfoCard = src.createElement("Frame", t2, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 5)
            }),
            src.createElement(Padding, {
                Padding = UDim.new(0, 5)
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                LayoutOrder = 0,
                Image = p1.Icon.image,
                ImageColor3 = p1.Icon.color,
                Size = UDim2.fromScale(1, 1),
                ScaleType = Enum.ScaleType.Fit
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            src.createElement(Empty, {
                LayoutOrder = 1,
                AutomaticSize = Enum.AutomaticSize.XY
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0, 2),
                    PaddingBottom = UDim.new(0, 2)
                }),
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 5)
                }),
                src.createElement("TextLabel", {
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 0,
                    Size = UDim2.fromScale(0.5, 1),
                    Text = p1.Text,
                    TextColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
                }),
                src.createElement(Empty, {
                    LayoutOrder = 1,
                    AutomaticSize = Enum.AutomaticSize.XY
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 2)
                    }),
                    src.createElement("TextLabel", {
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        LayoutOrder = 0,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        Text = AuctionBidUtils.formatAmount(p1.Amount),
                        TextColor3 = ColorUtil.WHITE,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
                    }),
                    src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Image = p1.CurrencyIcon,
                        Size = UDim2.fromScale(1, 1),
                        ScaleType = Enum.ScaleType.Fit
                    }, {
                        src.createElement("UIAspectRatioConstraint", {
                            AspectRatio = 1
                        })
                    })
                })
            })
        })
    })
end

return {
    ClanAuctionInfoCardPill = src2.new(src)(v1)
}
