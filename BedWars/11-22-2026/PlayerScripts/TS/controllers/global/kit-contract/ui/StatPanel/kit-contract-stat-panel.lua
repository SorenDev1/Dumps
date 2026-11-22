-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local KitContractKitStatsCard = RuntimeLib.import(script, script.Parent, "KitStats", "kit-contract-kit-stats-card").KitContractKitStatsCard
local KitContractKitMasteryEmoteStatsCard = RuntimeLib.import(script, script.Parent, "MasteryInfo", "kit-contract-kit-mastery-emote-stats-card").KitContractKitMasteryEmoteStatsCard
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.KIT_STATS = 0
t1[0] = "KIT_STATS"
self.MASTERY_STATS = 1
t1[1] = "MASTERY_STATS"

local function v2(p1, p2) -- line: 22
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), BedwarsImageId (copy), KitContractKitStatsCard (copy), KitContractKitMasteryEmoteStatsCard (copy), self (copy)
    local v3, v4 = p2.useState(self.KIT_STATS)
    local t4 = {}

    for v5, v6 in p1 do
        t4[v5] = v6
    end

    t4.SelectedKit = nil
    t4.UserKitStatProfile = nil
    t4.HighestUnlockedTier = nil

    local t5 = {}

    for v7, v8 in t4 do
        t5[v7] = v8
    end

    return src.createFragment({
        KitContractStatPanel = src.createElement(Empty, t5, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0.01, 0)
            }),
            KitContractStatPanelTabSelector = src.createElement(Empty, {
                LayoutOrder = 0,
                Size = UDim2.fromScale(0.85, 0.1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0.03, 0)
                }),
                src.createElement("ImageButton", {
                    Size = UDim2.fromScale(0.3, 1),
                    BackgroundColor3 = ColorUtil.BLACK,
                    BackgroundTransparency = v3 == self.KIT_STATS and 0.5 or 0.75,
                    BorderSizePixel = 0,
                    [src.Event.MouseButton1Click] = function() -- line: 62
                        -- upvalues: v4 (copy), self (copy)
                        return v4(self.KIT_STATS)
                    end
                }, {
                    src.createElement("UIPadding", {
                        PaddingLeft = UDim.new(0.05, 0),
                        PaddingRight = UDim.new(0.05, 0),
                        PaddingTop = UDim.new(0.02, 0),
                        PaddingBottom = UDim.new(0.02, 0)
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0.1, 0)
                    }),
                    src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(0.7, 0.7),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Image = BedwarsImageId.SCROLL_SOLID,
                        ImageColor3 = ColorUtil.WHITE
                    }, {
                        src.createElement("UIAspectRatioConstraint", {
                            AspectRatio = 1
                        })
                    })
                }),
                src.createElement("ImageButton", {
                    Size = UDim2.fromScale(0.3, 1),
                    BackgroundColor3 = ColorUtil.BLACK,
                    BackgroundTransparency = v3 == self.MASTERY_STATS and 0.6 or 0.75,
                    BorderSizePixel = 0,
                    [src.Event.MouseButton1Click] = function() -- line: 93
                        -- upvalues: v4 (copy), self (copy)
                        return v4(self.MASTERY_STATS)
                    end
                }, {
                    src.createElement("UIPadding", {
                        PaddingLeft = UDim.new(0.05, 0),
                        PaddingRight = UDim.new(0.05, 0),
                        PaddingTop = UDim.new(0.02, 0),
                        PaddingBottom = UDim.new(0.02, 0)
                    }),
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0.1, 0)
                    }),
                    src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(0.8, 0.8),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Image = BedwarsImageId.STAR_SOLID,
                        ImageColor3 = ColorUtil.WHITE
                    }, {
                        src.createElement("UIAspectRatioConstraint", {
                            AspectRatio = 1
                        })
                    })
                })
            }),
            src.createElement("Frame", {
                BackgroundTransparency = 0.6,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.85, 0.8),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.03, 0)
                }),
                if v3 == self.KIT_STATS then src.createElement(KitContractKitStatsCard, {
                    Size = UDim2.fromScale(1, 1),
                    SelectedKit = p1.SelectedKit,
                    UserKitStatProfile = p1.UserKitStatProfile,
                    HighestUnlockedTier = p1.HighestUnlockedTier
                }) else src.createElement(KitContractKitMasteryEmoteStatsCard, {
                    Size = UDim2.fromScale(1, 1),
                    SelectedKit = p1.SelectedKit,
                    UserKitStatProfile = p1.UserKitStatProfile
                })
            })
        })
    })
end

return {
    KitContractStatPanelTab = self,
    KitContractStatPanel = src2.new(src)(v2)
}
