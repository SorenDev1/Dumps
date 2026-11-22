-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, DeviceUtil, Empty = out.Button, out.ColorUtil, out.DeviceUtil, out.Empty
local ShineEffect, ShineEffectVariation, SlideIn = out.ShineEffect, out.ShineEffectVariation, out.SlideIn
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local v1 = UDim2.fromScale(0.6, 0.9)
local v2 = UDim2.fromScale(0.5, 0.46)
local v3 = Vector2.new(0.5, 0.5)

local function v4(_, p2) -- line: 20
    -- upvalues: Button (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), ShineEffect (copy), ShineEffectVariation (copy), SlideIn (copy), KnitClient (copy), src (copy), TweenService (copy), Theme (copy), images (copy), v1 (copy), v2 (copy), v3 (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v5 = src.createRef()

    useEffect(function() -- line: 24
        -- upvalues: v5 (copy), TweenService (copy)
        local v6 = v5:getValue()

        if not v6 then
            return nil
        end

        local v7 = TweenService:Create(v6, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.5, 0.51)
        })
        local v8 = TweenService:Create(v6, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Position = UDim2.fromScale(0.5, 0.49)
        })

        v7:Play()
        v7.Completed:Connect(function() -- line: 37
            -- upvalues: v8 (copy)
            v8:Play()
        end)
        v8.Completed:Connect(function() -- line: 40
            -- upvalues: v7 (copy)
            v7:Play()
        end)

        return function() -- line: 43
            -- upvalues: v7 (copy), v8 (copy)
            v7:Destroy()
            v8:Destroy()
        end
    end, {})

    return src.createElement("ScreenGui", {
        DisplayOrder = 30,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }, {
        src.createElement(SlideIn, {}, {
            src.createElement("Frame", {
                LayoutOrder = 1,
                BorderSizePixel = 0,
                BackgroundTransparency = 0,
                Size = v1,
                Position = v2,
                AnchorPoint = v3,
                BackgroundColor3 = Theme.backgroundSecondary
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                }),
                src.createElement(Empty, {
                    Size = UDim2.fromScale(1, 0.9),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = "Vertical",
                        SortOrder = "LayoutOrder",
                        Padding = UDim.new(0.015, 0),
                        HorizontalAlignment = Enum.HorizontalAlignment.Center
                    }),
                    src.createElement("TextLabel", {
                        RichText = true,
                        LineHeight = 1.05,
                        TextScaled = true,
                        BackgroundTransparency = 1,
                        LayoutOrder = 0,
                        Size = UDim2.fromScale(0.8, 0.06),
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Text = "Welcome to <font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(97, 222, 254)) .. "\">Bed</font><font color=\"" .. ColorUtil.richTextColor(Color3.fromRGB(255, 84, 98)) .. "\">Wars</font>!",
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                        Font = Enum.Font.LuckiestGuy,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Center
                    }),
                    ImageWrapper = src.createElement("Frame", {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(0.38, 0.42)
                    }, {
                        MascotImage = src.createElement("ImageLabel", {
                            [src.Ref] = v5,
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Size = UDim2.fromScale(1, 1),
                            Image = images.ui.common.reconnect_tutorial_icon,
                            BackgroundTransparency = 1,
                            ScaleType = Enum.ScaleType.Fit
                        })
                    }),
                    Textbox = src.createElement("Frame", {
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
                                Text = "Complete the BedWars Tutorial for <b>FREE</b> rewards!",
                                RichText = true,
                                LineHeight = 1.05,
                                TextScaled = true,
                                BackgroundTransparency = 1,
                                LayoutOrder = 0,
                                Size = UDim2.fromScale(1, 0.4),
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Font = Enum.Font.Arial,
                                TextXAlignment = Enum.TextXAlignment.Center,
                                TextYAlignment = Enum.TextYAlignment.Center
                            }),
                            src.createElement("TextLabel", {
                                Text = "• Choose a beginner kit to try out!\n• Get the [🎓 Scholar] title",
                                RichText = true,
                                LineHeight = 1.05,
                                TextScaled = true,
                                BackgroundTransparency = 1,
                                LayoutOrder = 1,
                                Size = UDim2.fromScale(0.9, 0.5),
                                TextColor3 = Color3.fromRGB(255, 255, 255),
                                Font = Enum.Font.Arial,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextYAlignment = Enum.TextYAlignment.Top
                            })
                        })
                    }),
                    BeginTutorialButton = src.createElement(Button, {
                        Text = "Begin Tutorial",
                        LayoutOrder = 3,
                        CornerRadius = UDim.new(0.1, 0),
                        Size = UDim2.fromScale(0.4, 0.1),
                        TextLabel = {
                            ZIndex = 2,
                            Font = Enum.Font.ArialBold,
                            Size = UDim2.fromScale(0.9, 0.65),
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5)
                        },
                        BackgroundColor3 = Color3.fromRGB(44, 184, 96),
                        OnClick = function() -- OnClick | line: 168
                            -- upvalues: KnitClient (copy)
                            KnitClient.Controllers.LobbyTutorialController:respondToTutorialPrompt(true)
                        end
                    }, {
                        src.createElement(ShineEffect, {
                            Loop = false,
                            OnHover = true,
                            Variation = ShineEffectVariation.gradientLarge
                        })
                    }),
                    ReturnToLobbyButton = src.createElement(Button, {
                        Text = "Return to Lobby",
                        ZIndex = 2,
                        LayoutOrder = 4,
                        CornerRadius = UDim.new(0.2, 0),
                        Size = UDim2.fromScale(0.3, 0.06),
                        TextLabel = {
                            ZIndex = 2,
                            Font = Enum.Font.ArialBold,
                            Size = UDim2.fromScale(0.9, 0.65),
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5)
                        },
                        BackgroundColor3 = Theme.backgroundTertiary,
                        OnClick = function() -- OnClick | line: 191
                            -- upvalues: KnitClient (copy)
                            KnitClient.Controllers.LobbyTutorialController:respondToTutorialPrompt(false)
                        end
                    }),
                    src.createElement("TextLabel", {
                        Text = "(You will be able to complete the tutorial at a later time.)",
                        RichText = true,
                        LineHeight = 1.05,
                        TextScaled = true,
                        TextTransparency = 0.3,
                        BackgroundTransparency = 1,
                        LayoutOrder = 5,
                        Size = UDim2.fromScale(0.8, 0.035),
                        Position = UDim2.fromScale(0.5, 0),
                        AnchorPoint = Vector2.new(0.5, 0),
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                        Font = Enum.Font.Arial,
                        TextXAlignment = Enum.TextXAlignment.Center,
                        TextYAlignment = Enum.TextYAlignment.Top
                    })
                })
            })
        })
    })
end

return {
    TutorialPromptMenu = src2.new(src)(v4)
}
