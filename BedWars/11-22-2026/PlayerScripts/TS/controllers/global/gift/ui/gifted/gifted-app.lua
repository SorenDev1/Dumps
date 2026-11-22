-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, ConfettiGroup, DarkBackground = out.ButtonComponent, out.ColorUtil, out.ConfettiGroup, out.DarkBackground
local DeviceUtil, DividerComponent, ImageId, PlayerRender = out.DeviceUtil, out.DividerComponent, out.ImageId, out.PlayerRender
local ScaleComponent, ShineEffect, ShineEffectVariation, SlideIn = out.ScaleComponent, out.ShineEffect, out.ShineEffectVariation, out.SlideIn
local AudioManager, WidgetComponent = out.AudioManager, out.WidgetComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local GiftedAppBase = src.PureComponent:extend("GiftedAppBase")

function GiftedAppBase.init(_) -- line: 26
end

function GiftedAppBase.onClose(p2) -- line: 28
    -- upvalues: Flamework (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p2.props.AppId)
end

function GiftedAppBase.didMount(_) -- line: 31
    -- upvalues: AudioManager (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.END_GAME)
end

function GiftedAppBase.render(p4) -- line: 34
    -- upvalues: ButtonComponent (copy), ColorUtil (copy), ConfettiGroup (copy), DarkBackground (copy), DeviceUtil (copy), DividerComponent (copy), ImageId (copy), PlayerRender (copy), ScaleComponent (copy), ShineEffect (copy), ShineEffectVariation (copy), SlideIn (copy), WidgetComponent (copy), src (copy), Theme (copy)
    local t1 = {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            AppId = p4.props.AppId
        }),
        src.createElement(ConfettiGroup, {
            Lifetime = 10
        })
    }
    local v1 = #t2
    local t3 = {}
    local v2 = #t3
    local t4 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(372, 440)
    }
    local t5 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(465, 545),
            ScreenPadding = Vector2.new(24, 24)
        })
    }
    local v3 = #t5
    local t6 = {
        ClipsDescendents = true,
        Title = "Congratulations!",
        AppId = p4.props.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        TitleIcon = ImageId.GIFTS_SOLID,
        OnClose = function() -- OnClose | line: 71
            -- upvalues: p4 (copy)
            return p4:onClose()
        end
    }
    local t7 = {
        src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ImageTransparency = 0.9,
            BackgroundTransparency = 1,
            Image = ImageId.GIFTS_SOLID,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(-0.03, 1.05),
            Size = UDim2.fromScale(0.25, 0.25)
        })
    }
    local v4 = #t7
    local t8 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        }),
        GiftSentIntro = src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0.15, -10)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 10)
            }),
            src.createElement(PlayerRender, {
                SizeConstraint = "RelativeYY",
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                PlayerUserId = p4.props.fromPlayer.userId
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 5)
                })
            }),
            IntroText = src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                AutoLocalize = false,
                LayoutOrder = 2,
                Text = "<b>" .. p4.props.fromPlayer.name .. "</b> has sent you a 🎁 gift!",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(0.84, 0, 1, 0),
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                Font = Enum.Font.Roboto
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 24
                })
            })
        })
    }
    local v5 = #t9
    local t12 = {
        Size = UDim2.new(1, 0, 0.225, -10),
        BackgroundColor3 = Theme.backgroundTertiary,
        LayoutOrder = 2,
        ClipsDescendants = true,
        [src.Event.Activated] = function() -- line: 148
            -- upvalues: p4 (copy)
            if p4.props.onGiftClick then
                p4.props.onGiftClick()
            end
        end
    }
    local t13 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Color = Theme.textPrimary
        }),
        src.createElement(ShineEffect, {
            DelayTime = 6,
            Variation = ShineEffectVariation.solid
        })
    }
    local v6 = #t13
    local v7 = p4.props.giftImageId ~= nil and src.createFragment({
        BackgroundImage = src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ImageTransparency = 0.6,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.75, 0.5),
            Size = UDim2.new(1.3, 0, 1.3, 0),
            Image = p4.props.giftImageId
        })
    })

    if v7 then
        t13[v6 + 1] = v7
    end

    local _ = #t13

    t13.GiftRibbon = src.createElement("ImageLabel", {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 1,
        ZIndex = 4,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.fromScale(1, 0),
        Size = UDim2.new(0.5, 0, 0.5, 0),
        Image = ImageId.GIFT_RIBBON_DIAGONAL
    })

    local t14 = {
        BackgroundTransparency = 1,
        ZIndex = 3,
        Size = UDim2.new(1, 0, 1, 0)
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 4),
            PaddingBottom = UDim.new(0, 4),
            PaddingLeft = UDim.new(0, 12),
            PaddingRight = UDim.new(0, 12)
        }),
        LockImage = src.createElement("ImageLabel", {
            ImageTransparency = 0.6,
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            ZIndex = 3,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1, 0.5),
            Size = UDim2.new(0.4, 0, 1, 0),
            Image = ImageId.UNLOCK_SOLID
        })
    }
    local v8 = #t15
    local v9 = p4.props.giftImageId ~= nil and src.createFragment({
        GiftImage = src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            ZIndex = 3,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1, 0.5),
            Size = UDim2.new(0.7, 0, 1, 0),
            Image = p4.props.giftImageId
        })
    })

    if v9 then
        t15[v8 + 1] = v9
    end

    local v10 = #t15
    local v11 = p4.props.giftCustomImage and src.createFragment({
        GiftImageCustom = src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.2, 1)
        }, { p4.props.giftCustomImage })
    })

    if v11 then
        t15[v10 + 1] = v11
    end

    local _ = #t15

    t15.GiftName = src.createElement("TextLabel", {
        TextScaled = true,
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        ZIndex = 3,
        Size = UDim2.new(0.6, 0, 1, 0),
        Text = p4.props.giftName,
        TextColor3 = Theme.textPrimary,
        TextXAlignment = Enum.TextXAlignment.Left,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    }, {
        src.createElement("UITextSizeConstraint", {
            MinTextSize = 20,
            MaxTextSize = 28
        })
    })
    t13.ButtonContent = src.createElement("Frame", t14, t15)
    t9.GiftButtonWrapper = src.createElement("ImageButton", t12, t13)
    t9[v5 + 1] = src.createElement(DividerComponent, {
        Margin = 0,
        LayoutOrder = 3
    })
    t9.GiftMessageBox = src.createElement("Frame", {
        LayoutOrder = 4,
        BackgroundTransparency = 0.6,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0.525, -10),
        BackgroundColor3 = Theme.backgroundTertiary
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }),
        MessageTitle = src.createElement("TextLabel", {
            Text = "<b>Message</b>",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0.2, -4),
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 8),
                PaddingLeft = UDim.new(0, 12),
                PaddingRight = UDim.new(0, 12)
            })
        }),
        Message = src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            RichText = true,
            LayoutOrder = 2,
            AutoLocalize = false,
            Size = UDim2.new(1, 0, 0.8, -4),
            Text = "\"" .. p4.props.message .. "\" \n\n<font color=\"" .. ColorUtil.richTextColor(Theme.textPrimary) .. "\">-" .. p4.props.fromPlayer.name .. "</font>",
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            }),
            src.createElement("UIPadding", {
                PaddingBottom = UDim.new(0, 8),
                PaddingLeft = UDim.new(0, 12),
                PaddingRight = UDim.new(0, 12)
            })
        })
    })

    local onGiftClick = p4.props.onGiftClick

    onGiftClick = onGiftClick and src.createFragment({
        GiftConfirmButton = src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 5,
            Size = UDim2.new(1, 0, 0.1, -10)
        }, {
            src.createElement(ButtonComponent, {
                Text = "Awesome!",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(1, 0.5),
                Size = UDim2.fromOffset(160, 28),
                OnClick = function() -- OnClick | line: 347
                    -- upvalues: p4 (copy)
                    return p4.props.onGiftClick()
                end
            })
        })
    })

    if onGiftClick then
        t9[v5 + 2] = onGiftClick
    end

    t7[v4 + 1] = src.createElement("Frame", t8, t9)
    t5[v3 + 1] = src.createElement(WidgetComponent, t6, t7)
    t3[v2 + 1] = src.createElement("Frame", t4, t5)
    t2[v1 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createElement("ScreenGui", t1, t2)
end

return {
    GiftedApp = src2.connect(function(_, p6) -- line: 363
        return p6
    end)(GiftedAppBase)
}
