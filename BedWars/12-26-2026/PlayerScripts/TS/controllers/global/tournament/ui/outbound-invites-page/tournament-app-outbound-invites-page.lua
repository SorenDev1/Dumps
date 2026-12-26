-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil = out.AutoCanvasScrollingFrame, out.ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local TournamentInvitePlayerSearch = RuntimeLib.import(script, script.Parent, "tournament-invite-player-search").TournamentInvitePlayerSearch
local TournamentOutgoingInvites = RuntimeLib.import(script, script.Parent, "tournament-outbound-invites").TournamentOutgoingInvites
local TournamentOutboundRecommendations = RuntimeLib.import(script, script.Parent, "tournament-outbound-recommendations").TournamentOutboundRecommendations

local function v1(p1, _) -- line: 12
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), src (copy), BedwarsImageId (copy), TournamentInvitePlayerSearch (copy), TournamentOutgoingInvites (copy), TournamentOutboundRecommendations (copy)
    return src.createFragment({
        AppPageContainer = src.createElement("Frame", {
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.9)
        }, {
            DecorativeBackgroundImage = src.createElement("ImageLabel", {
                ImageTransparency = 0.8,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 2,
                Image = BedwarsImageId.YAMINI_MAIL,
                Size = UDim2.fromScale(0.4, 0.7),
                ScaleType = Enum.ScaleType.Fit,
                Position = UDim2.fromScale(0, 1),
                AnchorPoint = Vector2.new(0, 1)
            }),
            OutboundInvitesContent = src.createElement("Frame", {
                BackgroundTransparency = 0,
                BorderSizePixel = 1,
                Size = UDim2.fromScale(1, 0.9),
                BackgroundColor3 = Color3.fromHex("403E74"),
                Position = UDim2.fromOffset(0, 0)
            }, {
                Gradient = src.createElement("UIGradient", {
                    Rotation = 60,
                    Transparency = NumberSequence.new(0.6, 1),
                    Color = ColorSequence.new(Color3.fromRGB(0, 0, 0), Color3.fromHex("585497"))
                }),
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 0),
                    SortOrder = Enum.SortOrder.LayoutOrder
                }),
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0, 20),
                    PaddingTop = UDim.new(0, 20)
                }),
                LeftContainer = src.createElement("Frame", {
                    LayoutOrder = 1,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(0.6, 0.95),
                    AnchorPoint = Vector2.new(0, 0)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical",
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                        Padding = UDim.new(0.03, 0)
                    }),
                    PlayerInviteSearch = src.createElement(TournamentInvitePlayerSearch, {
                        LayoutOrder = 0,
                        Size = UDim2.new(0.9, 0, 0.15, 0)
                    }),
                    OutboundInvitesList = src.createElement(AutoCanvasScrollingFrame, {
                        ScrollingFrameProps = {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Size = UDim2.fromScale(0.9, 0.8),
                            CanvasSize = UDim2.fromScale(1, 0.75),
                            AutomaticCanvasSize = Enum.AutomaticSize.Y
                        }
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = Enum.FillDirection.Vertical,
                            Padding = UDim.new(0, 10),
                            SortOrder = Enum.SortOrder.LayoutOrder
                        }),
                        src.createElement(TournamentOutgoingInvites, {
                            OutboundInvites = p1.OutboundInvites
                        })
                    })
                }),
                RightContainer = src.createElement("Frame", {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    Size = UDim2.fromScale(0.3, 0.95),
                    AnchorPoint = Vector2.new(0, 0)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical",
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                        Padding = UDim.new(0, 0)
                    }),
                    src.createElement("TextLabel", {
                        Text = "<b>Recommended Invites</b>",
                        TextTransparency = 0.3,
                        RichText = true,
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Size = UDim2.new(1, 0, 0, 40),
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        TextColor3 = ColorUtil.WHITE,
                        Font = Enum.Font.Roboto
                    }, {
                        src.createElement("UITextSizeConstraint", {
                            MaxTextSize = 36
                        })
                    }),
                    RecommendedInvites = src.createElement(AutoCanvasScrollingFrame, {
                        ScrollingFrameProps = {
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            Size = UDim2.fromScale(0.9, 0.8),
                            CanvasSize = UDim2.fromScale(1, 0.75),
                            AutomaticCanvasSize = Enum.AutomaticSize.Y
                        }
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = Enum.FillDirection.Vertical,
                            Padding = UDim.new(0, 10),
                            SortOrder = Enum.SortOrder.LayoutOrder
                        }),
                        src.createElement(TournamentOutboundRecommendations)
                    })
                })
            })
        })
    })
end

return {
    TournamentAppOutboundInvitePage = src2.new(src)(v1)
}
