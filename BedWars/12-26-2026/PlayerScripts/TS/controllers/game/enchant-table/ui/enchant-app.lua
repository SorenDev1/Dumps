-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DarkBackground, DeviceUtil, Empty = out.ColorUtil, out.DarkBackground, out.DeviceUtil, out.Empty
local ScaleComponent, SlideIn, WidgetComponent = out.ScaleComponent, out.SlideIn, out.WidgetComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local EngineerFilmEffect = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "games", "bedwars", "kit", "kits", "watcher", "ui", "engineer-film-effect").EngineerFilmEffect
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EnchantItemGrid = RuntimeLib.import(script, script.Parent, "enchant-table-left", "enchant-item-grid").EnchantItemGrid
local EnchantActionButton = RuntimeLib.import(script, script.Parent, "enchant-table-right", "enchants-action-button").EnchantActionButton
local EnchantTableUIUtil = RuntimeLib.import(script, script.Parent, "enchant-table-ui-util").EnchantTableUIUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 22
    -- upvalues: ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), ScaleComponent (copy), SlideIn (copy), WidgetComponent (copy), src (copy), TweenService (copy), EngineerFilmEffect (copy), ItemType (copy), Theme (copy), EnchantItemGrid (copy), EnchantActionButton (copy), EnchantTableUIUtil (copy), images (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = p1.ThemeColor or EnchantTableUIUtil.getThemeColor(p1.EnchantTableType)
    local v3 = src.createRef()

    useEffect(function() -- line: 27
        -- upvalues: v3 (copy), TweenService (copy)
        local v4 = v3:getValue()

        if not v4 then
            return
        end

        local v5 = TweenService:Create(v4, TweenInfo.new(5, Enum.EasingStyle.Linear), {
            Offset = Vector2.new(-1, 0)
        })

        v5:Play()
        v5.Completed:Connect(function() -- line: 34
            -- upvalues: v4 (copy), v5 (copy)
            if v4.Rotation == 180 then
                v4.Rotation = 0
            else
                v4.Rotation = 180
            end

            v4.Offset = Vector2.new(1, 0)
            v5:Play()
        end)
    end, {})

    local t1 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.4,
            AppId = p1.AppId
        })
    }
    local v6 = #t2
    local v7 = p1.EnchantTableType == ItemType.ENCHANT_TABLE_GLITCHED and src.createElement(EngineerFilmEffect, {
        transparency = 0.95
    })

    if v7 then
        t2[v6 + 1] = v7
    end

    t2[#t2 + 1] = src.createElement(SlideIn, {}, {
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(622, 380)
        }, {
            src.createElement(ScaleComponent, {
                MaximumSize = Vector2.new(889, 543),
                ScreenPadding = Vector2.new(24, 24)
            }),
            src.createElement(WidgetComponent, {
                Title = "Enchanting Table",
                AppId = p1.AppId,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(1, 1),
                ContentUIPadding = src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0, 0),
                    PaddingRight = UDim.new(0, 0),
                    PaddingTop = UDim.new(0, 0),
                    PaddingBottom = UDim.new(0, 0)
                }),
                CornerFillerProps = {
                    TopLeft = false,
                    TopRight = true
                }
            }, {
                src.createElement(Empty, {
                    Size = UDim2.fromScale(1, 1)
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Top,
                        SortOrder = Enum.SortOrder.LayoutOrder
                    }),
                    Top = src.createElement("Frame", {
                        LayoutOrder = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(1, 0.2),
                        BackgroundColor3 = Theme.backgroundTertiary
                    }, {
                        src.createElement("UIPadding", {
                            PaddingLeft = UDim.new(0.08, 0),
                            PaddingRight = UDim.new(0.08, 0),
                            PaddingTop = UDim.new(0.1, 0),
                            PaddingBottom = UDim.new(0.05, 0)
                        }),
                        src.createElement("UIListLayout", {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0.02, 0)
                        }),
                        TitleContainer1 = src.createElement("Frame", {
                            BackgroundTransparency = 0.7,
                            BorderSizePixel = 0,
                            LayoutOrder = 1,
                            Size = UDim2.fromScale(1, 0.3),
                            BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                        }, {
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(0.1, 0)
                            }),
                            Title = src.createElement("TextLabel", {
                                Text = "Description",
                                TextScaled = true,
                                BackgroundTransparency = 1,
                                Size = UDim2.fromScale(0.9, 0.8),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.fromScale(0.5, 0.5),
                                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                                TextColor3 = Color3.fromRGB(255, 255, 255)
                            })
                        }),
                        Description = src.createElement("TextLabel", {
                            TextTransparency = 0.3,
                            TextScaled = true,
                            RichText = true,
                            TextXAlignment = "Center",
                            TextYAlignment = "Center",
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            Size = UDim2.fromScale(1, 0.7),
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Text = "Apply a random enchant to your weapons. " .. (DeviceUtil.isMobileControls() and "Tap" or "Hover") .. " enchant below to read description.",
                            TextColor3 = ColorUtil.WHITE
                        }, {
                            src.createElement("UITextSizeConstraint", {
                                MaxTextSize = DeviceUtil.isSmallScreen() and 10 or 13
                            })
                        })
                    }),
                    Bottom = src.createElement("Frame", {
                        LayoutOrder = 2,
                        BorderSizePixel = 0,
                        Size = UDim2.fromScale(1, 0.8),
                        BackgroundColor3 = Theme.backgroundTertiary
                    }, {
                        src.createElement("UIListLayout", {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0.02, 0)
                        }),
                        src.createElement("UIPadding", {
                            PaddingLeft = UDim.new(0.08, 0),
                            PaddingRight = UDim.new(0.08, 0),
                            PaddingTop = UDim.new(0.05, 0),
                            PaddingBottom = UDim.new(0.05, 0)
                        }),
                        ["Weapon Enchants"] = src.createElement("Frame", {
                            LayoutOrder = 1,
                            BackgroundTransparency = 0.7,
                            BorderSizePixel = 0,
                            ZIndex = 1,
                            Size = UDim2.fromScale(0.5, 1),
                            BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        }, {
                            src.createElement("ImageLabel", {
                                ScaleType = "Fit",
                                BackgroundTransparency = 1,
                                ZIndex = 10,
                                Size = UDim2.fromScale(0.25, 0.25),
                                Position = UDim2.fromScale(0.5, 0),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Image = images.ui.hud.upgrades.bedwars_damage_upgrade_icon
                            }),
                            src.createElement("UICorner", {
                                CornerRadius = UDim.new(0.1, 0)
                            }),
                            GradientOverlay = src.createElement("Frame", {
                                BorderSizePixel = 0,
                                ZIndex = 2,
                                Size = UDim2.fromScale(1, 1),
                                BackgroundColor3 = ColorUtil.WHITE
                            }, {
                                src.createElement("UICorner", {
                                    CornerRadius = UDim.new(0.1, 0)
                                }),
                                src.createElement("UIGradient", {
                                    Rotation = -90,
                                    Color = ColorSequence.new({
                                        ColorSequenceKeypoint.new(0, ColorUtil.darken(v2, 0.6)),
                                        ColorSequenceKeypoint.new(0.5, ColorUtil.darken(v2, 0.7)),
                                        ColorSequenceKeypoint.new(1, ColorUtil.darken(v2, 0.8))
                                    }),
                                    Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 0.3),
                                        NumberSequenceKeypoint.new(0.6, 1),
                                        NumberSequenceKeypoint.new(1, 1)
                                    })
                                })
                            }),
                            WeaponEnchantFrame = src.createElement("Frame", {
                                LayoutOrder = 1,
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                Size = UDim2.fromScale(1, 1)
                            }, {
                                src.createElement("UIListLayout", {
                                    FillDirection = Enum.FillDirection.Vertical,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                    VerticalAlignment = Enum.VerticalAlignment.Top,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    Padding = UDim.new(0.02, 0)
                                }),
                                src.createElement("UIPadding", {
                                    PaddingLeft = UDim.new(0.08, 0),
                                    PaddingRight = UDim.new(0.08, 0),
                                    PaddingTop = UDim.new(0.05, 0),
                                    PaddingBottom = UDim.new(0.05, 0)
                                }),
                                TitleContainer2 = src.createElement("Frame", {
                                    BackgroundTransparency = 0.7,
                                    BorderSizePixel = 0,
                                    LayoutOrder = 1,
                                    Size = UDim2.fromScale(0.9, 0.1),
                                    BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                                }, {
                                    src.createElement("UICorner", {
                                        CornerRadius = UDim.new(0.1, 0)
                                    }),
                                    Title = src.createElement("TextLabel", {
                                        Text = "Weapon Enchants",
                                        TextScaled = true,
                                        BackgroundTransparency = 1,
                                        Size = UDim2.fromScale(0.9, 1),
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                        Position = UDim2.fromScale(0.5, 0.5),
                                        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                                        TextColor3 = Color3.fromRGB(255, 255, 255)
                                    })
                                }),
                                EnchantItemGrid = src.createElement("Frame", {
                                    BackgroundTransparency = 1,
                                    BorderSizePixel = 0,
                                    LayoutOrder = 2,
                                    ZIndex = 100,
                                    Size = UDim2.fromScale(1, 0.7)
                                }, {
                                    src.createElement(EnchantItemGrid, {
                                        LayoutOrder = 3,
                                        EnchantTableType = p1.EnchantTableType,
                                        Size = UDim2.fromScale(1, 1)
                                    })
                                }),
                                EnchantItemButton = src.createElement("Frame", {
                                    BorderSizePixel = 0,
                                    LayoutOrder = 5,
                                    BackgroundTransparency = 0.7,
                                    ZIndex = 10,
                                    Size = UDim2.fromScale(1, 0.15),
                                    BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                }, {
                                    src.createElement(EnchantActionButton, {
                                        LayoutOrder = 6,
                                        Size = UDim2.fromScale(1, 1)
                                    })
                                })
                            })
                        })
                    })
                })
            })
        })
    })

    return src.createElement("ScreenGui", t1, t2)
end

local v10 = src2.new(src)(v1)

return {
    EnchantApp = src3.connect(function(_, p4) -- line: 291
        local t22 = {}

        for v11, v12 in p4 do
            t22[v11] = v12
        end

        return t22
    end)(v10)
}
