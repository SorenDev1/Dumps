-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, Empty, ImageId = out.ButtonComponent, out.ColorUtil, out.Empty, out.ImageId
local ShineEffect, ShineEffectVariation = out.ShineEffect, out.ShineEffectVariation
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 15
    -- upvalues: default (copy), ButtonComponent (copy), ColorUtil (copy), Empty (copy), ImageId (copy), ShineEffect (copy), ShineEffectVariation (copy), src (copy), TweenService (copy), Theme (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local PromoCard = p1.PromoCard

    local function v2() -- line: 19
        -- upvalues: PromoCard (copy), ButtonComponent (copy), ImageId (copy), src (copy), Theme (copy)
        local t1 = {
            LayoutOrder = 4,
            ZIndex = 4,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 0.98),
            Size = UDim2.new(1, 0, 0.35, 0),
            BackgroundColor3 = if PromoCard.isOwned then Theme.backgroundError else Theme.backgroundSuccess,
            OnClick = function() -- OnClick | line: 25
                -- upvalues: PromoCard (copy)
                if PromoCard.OnClick then
                    PromoCard.OnClick()
                end
            end,
            CornerRadius = UDim.new(0.2, 0)
        }
        local t2 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                Padding = UDim.new(0.04, 0)
            })
        }
        local v3 = #t2
        local v4 = not PromoCard.isOwned and src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScaleType = "Fit",
            SizeConstraint = "RelativeYY",
            LayoutOrder = 1,
            ZIndex = 4,
            Image = ImageId.ROBUX,
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.fromScale(0.65, 0.65)
        })

        if v4 then
            t2[v3 + 1] = v4
        end

        t2[#t2 + 1] = src.createElement("TextLabel", {
            AutomaticSize = "X",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextScaled = true,
            RichText = true,
            AutoLocalize = false,
            Font = "Roboto",
            TextXAlignment = "Left",
            LayoutOrder = 2,
            ZIndex = 4,
            Text = "<b>" .. tostring(if PromoCard.isOwned then "PURCHASED" else PromoCard.Price) .. "</b>",
            Size = UDim2.fromScale(0, 0.45),
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })

        return src.createElement(ButtonComponent, t1, t2)
    end

    local v7 = src.createRef()

    useEffect(function() -- line: 76
        -- upvalues: v7 (copy), default (copy), TweenService (copy)
        local v8 = v7:getValue()

        v8.MouseEnter:Connect(function() -- line: 78
            -- upvalues: v8 (copy), default (copy), TweenService (copy)
            local v9 = TweenInfo.new(0.3, Enum.EasingStyle.Circular)
            local v10 = v8:WaitForChild("ImageBackground", 3)

            if not (v10 and v10:IsA("ImageLabel")) then
                default.Warn("[PromoCardTopSection] Timed out waiting for promo card ImageBackground")

                return nil
            end

            TweenService:Create(v10, v9, {
                Size = UDim2.fromScale(1.6, 1.6)
            }):Play()

            local v11 = v8:WaitForChild("ImageBlackOverlay", 3)

            if not (v11 and v11:IsA("Frame")) then
                default.Warn("[PromoCardTopSection] Timed out waiting for promo card ImageBlackOverlay")

                return nil
            end

            TweenService:Create(v11, v9, {
                Transparency = 1
            }):Play()
        end)
        v8.MouseLeave:Connect(function() -- line: 97
            -- upvalues: v8 (copy), default (copy), TweenService (copy)
            local v12 = TweenInfo.new(0.3, Enum.EasingStyle.Circular)
            local v13 = v8:WaitForChild("ImageBackground", 3)

            if not (v13 and v13:IsA("ImageLabel")) then
                default.Warn("[PromoCardTopSection] Timed out waiting for promo card ImageBackground")

                return nil
            end

            TweenService:Create(v13, v12, {
                Size = UDim2.fromScale(1.75, 1.75)
            }):Play()

            local v14 = v8:WaitForChild("ImageBlackOverlay", 3)

            if not (v14 and v14:IsA("Frame")) then
                default.Warn("[PromoCardTopSection] Timed out waiting for promo card ImageBlackOverlay")

                return nil
            end

            TweenService:Create(v14, v12, {
                Transparency = 0.7
            }):Play()
        end)
    end, {})

    local t4 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        [src.Ref] = v7,
        [src.Event.Activated] = PromoCard.OnClick
    }
    local t5 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        (src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 2.0849056603773586
        }))
    }
    local v15 = src.createElement("ImageLabel", {
        AutomaticSize = "Y",
        ImageTransparency = 0.7,
        BackgroundTransparency = 1,
        ZIndex = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1.5, 1.5),
        Image = PromoCard.BannerImage
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    })

    t5.ImageBackground = v15

    local v16 = src.createElement("Frame", {
        BackgroundTransparency = 0.7,
        ZIndex = 2,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.BLACK
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    })

    t5.ImageBlackOverlay = v16

    local createElement = src.createElement
    local t6 = {
        Speed = 0.55,
        Loop = false,
        OnHover = true,
        ZIndex = 3,
        Variation = ShineEffectVariation.solid
    }

    t5 = {
        ImageBackground = v15,
        ImageBlackOverlay = v16,
        t5[1],
        t5[2],
        createElement(ShineEffect, t6)
    }

    local v17 = #t5
    local t7 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t8 = {
        src.createElement("UIPadding", {
            PaddingTop = p1.PaddingVertical,
            PaddingBottom = p1.PaddingVertical,
            PaddingLeft = p1.PaddingHorizontal,
            PaddingRight = p1.PaddingHorizontal
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        })
    }
    local v18 = #t8
    local t9 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.4, 1)
    }
    local t10 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1,
            AspectType = "ScaleWithParentSize"
        })
    }
    local v19 = #t10
    local v20 = PromoCard.PromoItemImage ~= nil and src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        ZIndex = 3,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Image = PromoCard.PromoItemImage
    })

    if v20 then
        t10[v19 + 1] = v20
    end

    local v21 = #t10
    local v22 = PromoCard.PromoItemImageElement and PromoCard.PromoItemImageElement

    if v22 then
        t10[v21 + 1] = v22
    end

    t8[v18 + 1] = src.createElement("ImageLabel", t9, t10)

    local t11 = {
        Size = UDim2.new(0.5499999999999999, 0, 1, 0)
    }
    local t12 = {}
    local v23 = #t12
    local t13 = {
        BackgroundTransparency = 1,
        RichText = true,
        TextScaled = true,
        TextXAlignment = "Left",
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.new(1, 0, 0.15, 0),
        Font = Enum.Font.Roboto,
        TextColor3 = ColorUtil.WHITE
    }
    local ItemType = PromoCard.ItemType

    if ItemType ~= nil then
        ItemType = string.upper(ItemType)
    end

    t13.Text = "<b>" .. ItemType .. "</b>"
    t13.AutoLocalize = false
    t13.LayoutOrder = 1
    t13.ZIndex = 4
    t12[v23 + 1] = src.createElement("TextLabel", t13)
    t12[v23 + 2] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        RichText = true,
        TextScaled = true,
        TextXAlignment = "Left",
        AutoLocalize = false,
        LayoutOrder = 2,
        ZIndex = 4,
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0.18),
        Size = UDim2.new(1, 0, 0.3, 0),
        Font = Enum.Font.Roboto,
        TextColor3 = Theme.textPrimary,
        Text = "<b>" .. PromoCard.Name .. "</b>"
    })

    local v24 = p1.PromoCard.Price ~= nil and p1.PromoCard.Price > 0 and src.createElement(v2)

    if v24 then
        t12[v23 + 3] = v24
    end

    t8[v18 + 2] = src.createElement(Empty, t11, t12)
    t5[v17 + 1] = src.createElement("Frame", t7, t8)

    return src.createFragment({
        TopHalf = src.createElement("ImageButton", t4, t5)
    })
end

return {
    GameUpdateKitCardTop = src2.new(src)(v1)
}
