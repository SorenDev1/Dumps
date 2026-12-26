-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, Button, ColorUtil, DeviceUtil = out.AutoSizedText, out.Button, out.ColorUtil, out.DeviceUtil
local Empty, ShineEffect, ShineEffectVariation, SlideIn = out.Empty, out.ShineEffect, out.ShineEffectVariation, out.SlideIn
local TooltipContainer, UILayers, WidgetComponent = out.TooltipContainer, out.UILayers, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local ConsumableTypeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").ConsumableTypeMeta
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local BedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").BedwarsKitMeta
local getBedwarsClassMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "class", "bedwars-class-meta").getBedwarsClassMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = if DeviceUtil.isSmallScreen() then UDim2.fromScale(0.7, 0.8) else UDim2.fromOffset(1000, 680)
local v2 = UDim2.fromScale(0.5, 0.46)
local v3 = Vector2.new(0.5, 0.5)

local function v4(_, p2) -- line: 30
    -- upvalues: Flamework (copy), AutoSizedText (copy), Button (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), ShineEffect (copy), ShineEffectVariation (copy), SlideIn (copy), TooltipContainer (copy), UILayers (copy), WidgetComponent (copy), KnitClient (copy), src (copy), BedwarsAppIds (copy), ConsumableTypeMeta (copy), ConsumableType (copy), BedwarsKitMeta (copy), getBedwarsClassMeta (copy), BedwarsImageId (copy), Theme (copy), v2 (copy), v3 (copy), v1 (copy)
    local useState = p2.useState

    src.createRef()

    local v5, v6 = useState(nil)
    local v7 = if v5 then BedwarsKitMeta[v5] else nil
    local rentableKits = ConsumableTypeMeta[ConsumableType.KIT_RENTAL_BEGINNER].rentableKits

    local function v8(p3, p4) -- line: 36
        -- upvalues: v5 (copy), v6 (copy), rentableKits (copy), AutoSizedText (copy), ColorUtil (copy), Empty (copy), TooltipContainer (copy), src (copy), BedwarsKitMeta (copy), getBedwarsClassMeta (copy), Theme (copy)
        local renderImage, name, kitClass = BedwarsKitMeta[p3].renderImage, BedwarsKitMeta[p3].name, BedwarsKitMeta[p3].kitClass
        local t1 = {
            BackgroundColor3 = Theme.backgroundPrimary,
            Size = UDim2.fromScale(1 / #rentableKits, 1),
            LayoutOrder = p4,
            BorderSizePixel = 0,
            [src.Event.Activated] = function(_) -- line: 45
                -- upvalues: p3 (copy), v6 (copy)
                v6(p3)
            end,
            ClipsDescendants = true,
            ZIndex = 11
        }
        local t2 = {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1.5799086757990868
            })
        }
        local v9 = #t2
        local v10 = v5 ~= nil and v5 == p3 and src.createElement("UIStroke", {
            Thickness = 2,
            Color = Color3.fromRGB(255, 255, 255)
        })

        if v10 then
            t2[v9 + 1] = v10
        end

        t2[#t2 + 1] = src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        })
        t2.KitRender = src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 11,
            Position = UDim2.fromScale(-0.125, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.fromScale(1.5, 1.5),
            Image = renderImage,
            ScaleType = Enum.ScaleType.Crop
        })

        local t3 = {
            ZIndex = 11,
            Size = UDim2.fromScale(1, 1)
        }
        local t4 = {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.04, 0),
                PaddingBottom = UDim.new(0.04, 0),
                PaddingLeft = UDim.new(0.05, 0),
                PaddingRight = UDim.new(0.05, 0)
            })
        }
        local v11 = #t4
        local v12 = kitClass ~= nil and src.createFragment({
            KitClassIcon = src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 11,
                Position = UDim2.fromScale(1, 0),
                AnchorPoint = Vector2.new(1, 0),
                Size = UDim2.fromScale(1, 0.25),
                Image = getBedwarsClassMeta(kitClass).imageId,
                ScaleType = Enum.ScaleType.Fit
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }),
                src.createElement(TooltipContainer, {}, {
                    src.createElement(AutoSizedText, {
                        TextSize = 16,
                        Text = getBedwarsClassMeta(kitClass).display,
                        Font = Enum.Font.SourceSansBold,
                        TextColor3 = ColorUtil.WHITE,
                        Limits = Vector2.new(300, 60)
                    }),
                    src.createElement(AutoSizedText, {
                        TextSize = 14,
                        Text = getBedwarsClassMeta(kitClass).description,
                        Font = Enum.Font.SourceSansSemibold,
                        Limits = Vector2.new(300, 60)
                    })
                })
            })
        })

        if v12 then
            t4[v11 + 1] = v12
        end

        local _ = #t4

        t4.KitName = src.createElement("TextLabel", {
            LayoutOrder = 2,
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 12,
            Size = UDim2.fromScale(1, 0.25),
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.fromScale(1, 1),
            Text = name,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Font = Enum.Font.ArialBold,
            TextXAlignment = Enum.TextXAlignment.Right,
            TextYAlignment = Enum.TextYAlignment.Center
        })
        t2.ContentsContainer = src.createElement(Empty, t3, t4)

        return src.createElement("ImageButton", t1, t2)
    end

    local t5 = {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t6 = {}
    local v13 = #t6
    local t7 = {}
    local _ = #t7
    local t8 = {
        Size = v1,
        Position = v2,
        AnchorPoint = v3
    }
    local t9 = {}
    local v14 = #t9
    local t10 = {
        AppId = "KitRentalPopup",
        ClipsDescendents = false,
        Title = "Beginner Kit Rental",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = function() -- OnClose | line: 171
            -- upvalues: KnitClient (copy)
            KnitClient.Controllers.LobbyTutorialController:closeKitRentalPopup()
        end,
        ContentUIPadding = src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0, 0),
            PaddingLeft = UDim.new(0, 0),
            PaddingRight = UDim.new(0, 0)
        })
    }
    local t11 = {
        BackgroundGradient = src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 1,
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
            Size = UDim2.fromScale(1, 0.4),
            BackgroundColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 10)
            }),
            src.createElement("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(57, 59, 105)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(112, 115, 207))
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(1, 0)
                })
            })
        })
    }
    local v15 = #t11
    local t12 = {
        SizeConstraint = "RelativeYY",
        Position = UDim2.fromScale(0.5, 0.4),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(1, 0.85)
    }
    local v16 = if v7 == nil then v7 else v7.renderImage

    t12.Image = if v16 == nil then BedwarsImageId.NONE_KIT_RENDER else v16

    local v17 = if v7 == nil then v7 else v7.renderImage

    t12.ImageTransparency = (v17 == "" or not v17) and 0.5 or 0
    t12.ScaleType = Enum.ScaleType.Crop
    t12.LayoutOrder = 2
    t12.BackgroundTransparency = 1
    t12.BorderSizePixel = 0
    t11.BackgroundKitRender = src.createElement("ImageLabel", t12)

    local v18

    if v7 then
        local t13 = {
            ZIndex = 10,
            Size = UDim2.fromScale(0.5, 0.4),
            Position = UDim2.fromScale(0.05, 0.4),
            AnchorPoint = Vector2.new(0, 0.5)
        }
        local t14 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Left",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.05, 0)
            })
        }
        local v19 = #t14
        local v20 = v7.kitClass ~= nil and src.createFragment({
            KitClassIcon = src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                LayoutOrder = 0,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 3,
                Position = UDim2.fromScale(1, 0),
                AnchorPoint = Vector2.new(1, 0),
                Size = UDim2.fromScale(1, 0.2),
                Image = getBedwarsClassMeta(v7.kitClass).imageId,
                ScaleType = Enum.ScaleType.Fit
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }),
                src.createElement(TooltipContainer, {}, {
                    src.createElement(AutoSizedText, {
                        TextSize = 16,
                        Text = getBedwarsClassMeta(v7.kitClass).display,
                        Font = Enum.Font.SourceSansBold,
                        TextColor3 = ColorUtil.WHITE,
                        Limits = Vector2.new(300, 60)
                    }),
                    src.createElement(AutoSizedText, {
                        TextSize = 14,
                        Text = getBedwarsClassMeta(v7.kitClass).description,
                        Font = Enum.Font.SourceSansSemibold,
                        Limits = Vector2.new(300, 60)
                    })
                })
            })
        })

        if v20 then
            t14[v19 + 1] = v20
        end

        local _ = #t14

        t14.KitName = src.createElement("TextLabel", {
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            ZIndex = 10,
            Size = UDim2.fromScale(0.8, 0.15),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Text = v7.name,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Font = Enum.Font.ArialBold,
            TextXAlignment = Enum.TextXAlignment.Left
        })

        local t15 = {
            Size = UDim2.fromScale(0.6, 0.6)
        }
        local description = v7.description

        t15.Text = if description == nil then "" else description
        t15.RichText = true
        t15.TextScaled = true
        t15.TextTransparency = 0.3
        t15.TextColor3 = Color3.fromRGB(255, 255, 255)
        t15.Font = Enum.Font.Arial
        t15.BackgroundTransparency = 1
        t15.TextXAlignment = Enum.TextXAlignment.Left
        t15.TextYAlignment = "Top"
        t15.LayoutOrder = 2
        t15.ZIndex = 10
        t14.KitDescription = src.createElement("TextLabel", t15, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })
        v18 = src.createFragment({
            SelectedKitInfo = src.createElement(Empty, t13, t14)
        })
    else
        v18 = v7
    end

    if v18 then
        t11[v15 + 1] = v18
    end

    local _ = #t11
    local t16 = {
        ZIndex = 11,
        Size = UDim2.fromScale(0.9, 0.4),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1)
    }
    local t17 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            VerticalAlignment = "Bottom",
            Padding = UDim.new(0.03, 0.1),
            HorizontalAlignment = Enum.HorizontalAlignment.Center
        })
    }
    local v21 = #t17
    local v22 = not v5 and src.createElement("TextLabel", {
        RichText = true,
        TextScaled = true,
        BackgroundTransparency = 1,
        LayoutOrder = 0,
        ZIndex = 11,
        Size = UDim2.fromScale(0.8, 0.075),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Text = string.upper("Choose a kit to rent"),
        TextColor3 = Color3.fromRGB(255, 237, 79),
        Font = Enum.Font.ArialBold,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center
    })

    if v22 then
        t17[v21 + 1] = v22
    end

    local v23 = #t17
    local v25 = table.create(#rentableKits)

    for v26, v27 in rentableKits do
        v25[v26] = v8(v27, v26 - 1)
    end

    local t18 = {
        LayoutOrder = 3,
        BackgroundTransparency = 1,
        ZIndex = 11,
        Size = UDim2.fromScale(1, 0.4)
    }
    local t19 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.015, 0),
            HorizontalAlignment = Enum.HorizontalAlignment.Center
        })
    }
    local v28 = #t19

    for v29, v30 in v25 do
        t19[v28 + v29] = v30
    end

    t17.KitBox = src.createElement("Frame", t18, t19)
    t17[v23 + 1] = src.createElement(Empty, {
        LayoutOrder = 4,
        ZIndex = 11,
        Size = UDim2.fromScale(1, 0.35)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.035, 0)
        }),
        RentKitButton = src.createElement(Button, {
            Text = "Rent Kit",
            LayoutOrder = 3,
            CornerRadius = UDim.new(0.1, 0),
            Size = UDim2.fromScale(0.3, 0.65),
            TextLabel = {
                ZIndex = 2,
                Font = Enum.Font.ArialBold,
                Size = UDim2.fromScale(0.9, 0.65),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            },
            BackgroundColor3 = Color3.fromRGB(44, 184, 96),
            OnClick = function() -- OnClick | line: 412
                -- upvalues: v5 (copy), v7 (copy), Flamework (copy), ColorUtil (copy), UILayers (copy), KnitClient (copy), BedwarsAppIds (copy), Theme (copy)
                local v32 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
                local CONFIRMATION_MODAL = BedwarsAppIds.CONFIRMATION_MODAL
                local t23 = {
                    Title = "Beginner Kit Rental"
                }
                local v33 = ColorUtil.richTextColor(Theme.mcAqua)
                local v34 = v7

                if v7 ~= nil then
                    v34 = v7.name
                end

                t23.Body = "Are you sure you want to rent the <font color=\"" .. v33 .. "\"><b>" .. tostring(v34) .. "</b></font> kit?"
                t23.PrimaryBtnProps = {
                    Text = "Yes"
                }
                t23.SecondaryBtnProps = {
                    Text = "Cancel"
                }

                t23.OnPrimaryBtnClick = function() -- line: 433
                    -- upvalues: v5 (copy), KnitClient (copy)
                    if v5 ~= nil then
                        KnitClient.Controllers.LobbyTutorialController:selectKitRental(v5)
                    end
                end

                t23.OnSecondaryBtnClick = function() -- line: 438
                    -- upvalues: Flamework (copy), UILayers (copy)
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeLayer(UILayers.OVERLAY)
                end

                v32:openApp(CONFIRMATION_MODAL, t23)
            end
        }, {
            src.createElement(ShineEffect, {
                Loop = false,
                OnHover = true,
                Variation = ShineEffectVariation.gradientLarge
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 4.669642857142857
            })
        }),
        ChooseLaterButton = src.createElement(Button, {
            Text = "Choose Later",
            LayoutOrder = 4,
            CornerRadius = UDim.new(0.2, 0),
            Size = UDim2.fromScale(0.25, 0.4),
            TextLabel = {
                ZIndex = 2,
                Font = Enum.Font.ArialBold,
                Size = UDim2.fromScale(0.9, 0.65),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5)
            },
            BackgroundColor3 = Theme.backgroundTertiary,
            OnClick = function() -- OnClick | line: 466
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.LobbyTutorialController:closeKitRentalPopup()
            end
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 4.669642857142857
            })
        }),
        src.createElement("TextLabel", {
            Text = "(You can choose later from the locker)",
            RichText = true,
            LineHeight = 1.05,
            TextScaled = true,
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 5,
            ZIndex = 11,
            Size = UDim2.fromScale(0.35, 0.2),
            Position = UDim2.fromScale(0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Font = Enum.Font.Arial,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top
        })
    })
    t11.BottomActionsContainer = src.createElement(Empty, t16, t17)
    t9[v14 + 1] = src.createElement(WidgetComponent, t10, t11)
    t7.PopupBackground = src.createElement(Empty, t8, t9)
    t6[v13 + 1] = src.createElement(SlideIn, {}, t7)

    return src.createElement("ScreenGui", t5, t6)
end

local v37 = src2.new(src)(v4)

return {
    BeginnerKitRentalPopup = src3.connect(function(_, p7) -- line: 500
        local t25 = {}

        for v38, v39 in p7 do
            t25[v38] = v39
        end

        return t25
    end)(v37)
}
