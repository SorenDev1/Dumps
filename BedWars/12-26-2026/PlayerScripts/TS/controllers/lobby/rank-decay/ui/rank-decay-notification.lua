-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, DeviceUtil, Empty, SlideIn = out.Button, out.DeviceUtil, out.Empty, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

return {
    RankDecayNotification = function(p1) -- RankDecayNotification | line: 11
        -- upvalues: Button (copy), DeviceUtil (copy), Empty (copy), SlideIn (copy), src (copy), RankMeta (copy), Theme (copy)
        local v1, v2

        if DeviceUtil.isSmallScreen() then
            v1 = 0.85
            v2 = 0.7
        else
            v1 = 0.6
            v2 = 0.6
        end

        local image = if p1.rankDivision == nil then nil else RankMeta[p1.rankDivision].image
        local t1 = {
            DisplayOrder = 1600,
            ResetOnSpawn = false,
            IgnoreGuiInset = DeviceUtil.isSmallScreen()
        }
        local t2 = {}
        local v3 = #t2
        local t3 = {}
        local v4 = #t3
        local t4 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 0,
            Size = UDim2.fromScale(v1, v2),
            Position = UDim2.fromScale(0.5, 0.46),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Theme.backgroundSecondary
        }
        local t5 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            })
        }
        local v5 = #t5
        local t6 = {
            Size = UDim2.fromScale(1, 0.9),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5)
        }
        local t7 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.015, 0),
                HorizontalAlignment = Enum.HorizontalAlignment.Center
            })
        }
        local v6 = #t7
        local t8 = {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.38, 0.42)
        }
        local t9 = {}
        local v7 = #t9
        local v8 = if image == "" or not image then nil else src.createFragment({
            RankImage = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(1, 1),
                Image = image,
                ScaleType = Enum.ScaleType.Fit
            })
        })

        if v8 then
            t9[v7 + 1] = v8
        end

        t7.ImageWrapper = src.createElement("Frame", t8, t9)
        t7.Textbox = src.createElement("Frame", {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.8, 0.25),
            BackgroundColor3 = Theme.backgroundPrimary
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.1, 0)
            }),
            TextWrapper = src.createElement("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.92, 0.92),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = "Vertical",
                    SortOrder = "LayoutOrder",
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center
                }),
                src.createElement("TextLabel", {
                    RichText = true,
                    LineHeight = 1.05,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 0,
                    Size = UDim2.fromScale(1, 0.4),
                    Text = p1.title,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Font = Enum.Font.Arial,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center
                }),
                src.createElement("TextLabel", {
                    RichText = true,
                    LineHeight = 1.05,
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(0.9, 0.4),
                    Text = p1.body,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Font = Enum.Font.Arial,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center
                })
            })
        })
        t7[v6 + 1] = src.createElement(Empty, {
            LayoutOrder = 3,
            ZIndex = 2,
            Size = UDim2.fromScale(0.6, 0.1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.015, 0),
                HorizontalAlignment = Enum.HorizontalAlignment.Center
            }),
            CloseRankDecay = src.createElement(Button, {
                Text = "Close",
                ZIndex = 3,
                LayoutOrder = 1,
                CornerRadius = UDim.new(0.2, 0),
                Size = UDim2.fromScale(0.5, 0.9),
                TextLabel = {
                    ZIndex = 4,
                    Font = Enum.Font.ArialBold,
                    Size = UDim2.fromScale(0.9, 0.65),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5)
                },
                BackgroundColor3 = Theme.backgroundError,
                OnClick = function() -- OnClick | line: 147
                    -- upvalues: p1 (copy)
                    local onClose = p1.onClose

                    if onClose ~= nil then
                        onClose = onClose()
                    end

                    return onClose
                end
            })
        })
        t5[v5 + 1] = src.createElement(Empty, t6, t7)
        t3[v4 + 1] = src.createElement("Frame", t4, t5)
        t2[v3 + 1] = src.createElement(SlideIn, {}, t3)

        return src.createElement("ScreenGui", t1, t2)
    end
}
