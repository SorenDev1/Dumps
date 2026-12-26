-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, RandomUtil = out.ColorUtil, out.DeviceUtil, out.Empty, out.RandomUtil
local UIUtil = out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CircleCountdown = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "circle-countdown").CircleCountdown
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    images.events.winter.winter_event_banner,
    images.game_modes.minigames.minigame_info_background_1,
    images.game_modes.minigames.minigame_info_background_2,
    images.game_modes.minigames.minigame_info_background_3
}

local function v1(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), RandomUtil (copy), UIUtil (copy), src (copy), CircleCountdown (copy), t1 (copy)
    local useEffect, _ = p2.useEffect, p2.useState
    local v2 = src.createRef()

    useEffect(function() -- line: 18
        -- upvalues: p1 (copy), v2 (copy), UIUtil (copy)
        local v3 = v2:getValue()

        if not v3 then
            return nil
        end

        local v4 = p1.startTime - os.time()

        task.delay(v4 - 0.3, function() -- line: 25
            -- upvalues: v3 (copy), UIUtil (copy)
            UIUtil:setContainerTransparency(v3, 1, {
                onSetTweenInfo = TweenInfo.new(0.3)
            })
        end)
    end, {})

    return src.createElement("ScreenGui", {
        IgnoreGuiInset = true,
        ResetOnSpawn = false,
        DisplayOrder = 100
    }, {
        MinigameInfoContainer = src.createElement("ImageLabel", {
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Image = RandomUtil.randomArraySelectN(t1, 1)[1],
            ScaleType = "Crop",
            BackgroundTransparency = 1,
            [src.Ref] = v2
        }, {
            GradientOverlay = src.createElement("Frame", {
                BorderSizePixel = 0,
                ZIndex = 2,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UIGradient", {
                    Rotation = 55,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(179, 223, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(179, 223, 255))
                    }),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(1, 0.6)
                    })
                })
            }),
            src.createElement(Empty, {
                ZIndex = 3,
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.06, 0),
                    PaddingBottom = UDim.new(0.06, 0),
                    PaddingLeft = UDim.new(0.04, 0),
                    PaddingRight = UDim.new(0.04, 0)
                }),
                Header = src.createElement(Empty, {
                    Size = UDim2.fromScale(1, 0.1)
                }, {
                    Title = src.createElement("TextLabel", {
                        TextScaled = true,
                        RichText = true,
                        TextXAlignment = "Left",
                        BackgroundTransparency = 1,
                        ZIndex = 3,
                        Size = UDim2.fromScale(0.9, 1),
                        Text = "<b>" .. string.upper(p1.minigame.displayName) .. "</b>",
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                        Font = Enum.Font.Roboto
                    }),
                    src.createElement(CircleCountdown, {
                        EndTime = p1.startTime,
                        FrameProps = {
                            ZIndex = 3,
                            Size = UDim2.fromScale(0.1, 1),
                            Position = UDim2.fromScale(1, 0),
                            AnchorPoint = Vector2.new(1, 0)
                        }
                    })
                }),
                Content = src.createElement(Empty, {
                    ZIndex = 3,
                    Size = UDim2.fromScale(1, 1),
                    Position = UDim2.fromScale(0, 0.15)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Horizontal",
                        VerticalAlignment = "Center",
                        HorizontalAlignment = "Center",
                        SortOrder = "LayoutOrder",
                        Padding = UDim.new(0.05, 0)
                    }),
                    src.createElement(Empty, {
                        LayoutOrder = 1,
                        Size = UDim2.fromScale(0.475, 1)
                    }, {
                        InfoImage = src.createElement("ImageLabel", {
                            ScaleType = "Crop",
                            LayoutOrder = 2,
                            ZIndex = 3,
                            Size = UDim2.fromScale(1, 0.8),
                            Image = p1.minigame.infoImage
                        }, {
                            src.createElement("UIStroke", {
                                Thickness = 3,
                                Color = Color3.fromRGB(255, 255, 255)
                            }),
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(0.1, 0)
                            })
                        })
                    }),
                    src.createElement(Empty, {
                        LayoutOrder = 2,
                        Size = UDim2.fromScale(0.475, 1)
                    }, {
                        InfoCard = src.createElement("Frame", {
                            AutomaticSize = "Y",
                            BorderSizePixel = 0,
                            LayoutOrder = 1,
                            ZIndex = 3,
                            Size = UDim2.fromScale(1, 0.3),
                            BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                        }, {
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(0.1, 0)
                            }),
                            src.createElement("UIPadding", {
                                PaddingTop = UDim.new(0, DeviceUtil.isSmallScreen() and 14 or 24),
                                PaddingBottom = UDim.new(0, DeviceUtil.isSmallScreen() and 14 or 24),
                                PaddingLeft = UDim.new(0.06, 0),
                                PaddingRight = UDim.new(0.06, 0)
                            }),
                            src.createElement("UIListLayout", {
                                FillDirection = "Vertical",
                                VerticalAlignment = "Top",
                                SortOrder = "LayoutOrder",
                                Padding = UDim.new(0, DeviceUtil.isSmallScreen() and 8 or 10)
                            }),
                            Subtitle = src.createElement("TextLabel", {
                                AutomaticSize = "Y",
                                Text = "<b>INSTRUCTIONS</b>",
                                TextScaled = true,
                                RichText = true,
                                TextXAlignment = "Left",
                                TextYAlignment = "Top",
                                BackgroundTransparency = 1,
                                LayoutOrder = 1,
                                ZIndex = 3,
                                Size = UDim2.fromScale(1, 0),
                                TextColor3 = Color3.fromRGB(124, 228, 255),
                                Font = Enum.Font.Roboto
                            }, {
                                src.createElement("UITextSizeConstraint", {
                                    MaxTextSize = DeviceUtil.isSmallScreen() and 16 or 40
                                })
                            }),
                            Body = src.createElement("TextLabel", {
                                AutomaticSize = "Y",
                                TextScaled = true,
                                TextWrap = true,
                                TextWrapped = true,
                                TextXAlignment = "Left",
                                TextYAlignment = "Top",
                                TextTransparency = 0.3,
                                BackgroundTransparency = 1,
                                LayoutOrder = 2,
                                ZIndex = 3,
                                Size = UDim2.fromScale(1, 0),
                                Text = p1.minigame.description,
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Font = Enum.Font.Roboto
                            }, {
                                src.createElement("UITextSizeConstraint", {
                                    MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 32
                                })
                            })
                        })
                    })
                })
            })
        })
    })
end

return {
    MinigameInfo = src2.new(src)(v1)
}
