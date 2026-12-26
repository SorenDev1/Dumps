-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.TooltipContainer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local LassoWarsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "lasso-wars", "lasso-wars-util").LassoWarsUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 16
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), TooltipContainer (copy), KnitClient (copy), src (copy), Players (copy), LassoWarsUtil (copy), getItemMeta (copy), images (copy)
    local useState, _ = p2.useState, p2.useEffect
    local v2, v3 = useState(LassoWarsUtil.getCurrentUpgradeLevelForPlayer(Players.LocalPlayer, p1.upgradeType))
    local v4 = p1.upgradeMeta.upgrades[v2 + 1 + 1]
    local v5, v6

    if v4 ~= nil then
        v5 = false
        v6 = tostring(v4.price)
    else
        v5 = true
    end

    local v7 = #p1.upgradeMeta.upgrades - 1
    local v8 = DeviceUtil.isSmallScreen()
    local t1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = p1.cardSize,
        Position = UDim2.fromScale(0, 0),
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(0.85, 1),
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.fromHex("#D9D7C7"),
        ZIndex = 1,
        [src.Event.MouseButton1Click] = function() -- line: 47
            -- upvalues: p1 (copy), v3 (copy), KnitClient (copy)
            local v9 = KnitClient.Controllers.LassoWarsController:requestLassoUpgrade(p1.upgradeType)

            if v9 ~= 0 and v9 == v9 and v9 then
                v3(v9)
            end
        end
    }
    local t4 = {
        src.createElement("UIStroke", {
            Thickness = 3,
            Color = Color3.fromHex("#AC714A")
        }),
        (src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }))
    }
    local v10 = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        ZIndex = 4,
        Size = UDim2.fromScale(0.6, 0.3),
        Position = UDim2.fromScale(0.5, 0.25),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = p1.upgradeMeta.icon,
        ScaleType = Enum.ScaleType.Fit
    }, {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                TextSize = 16,
                Text = p1.upgradeMeta.displayName,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(300, 60)
            }),
            src.createElement(AutoSizedText, {
                TextSize = 14,
                Text = p1.upgradeMeta.description,
                Font = Enum.Font.SourceSans,
                Limits = Vector2.new(300, 60)
            })
        })
    })

    t4.UpgradeIcon = v10

    local v11 = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        Rotation = 90,
        ZIndex = 2,
        Size = UDim2.fromScale(0.6, 0.3),
        Position = UDim2.fromScale(0.5, 0.25),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = images.ui.common.icons.crystal_base,
        ScaleType = Enum.ScaleType.Fit,
        ImageColor3 = Color3.fromHex("#AC714A")
    }, {
        src.createElement("UIGradient", {
            Rotation = 0,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, ColorUtil.brighten(Color3.fromHex("#AC714A"), 0.9)),
                ColorSequenceKeypoint.new(1, ColorUtil.darken(Color3.fromHex("#AC714A"), 0.9))
            })
        }),
        InnerHexagonBorder = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 3,
            Size = UDim2.fromScale(0.715, 0.75),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = images.ui.common.icons.crystal_base,
            ImageColor3 = Color3.fromHex("#3A160E")
        }, {
            src.createElement("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, ColorUtil.brighten(Color3.fromHex("#3A160E"), 0.9)),
                    ColorSequenceKeypoint.new(1, ColorUtil.darken(Color3.fromHex("#3A160E"), 0.9))
                })
            })
        })
    })

    t4.OuterHexagonBorder = v11

    local v12 = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextStrokeTransparency = 0.2,
        ZIndex = 10,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.48),
        Size = UDim2.fromScale(0.8, 0.2),
        Text = p1.upgradeMeta.displayName,
        TextSize = v8 and 14 or 20,
        TextColor3 = ColorUtil.WHITE,
        Font = Enum.Font.SourceSansBold,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center
    })
    local createElement3 = src.createElement
    local t8 = {
        BackgroundTransparency = 0,
        ZIndex = 5,
        Size = UDim2.fromScale(0.8, 0.15),
        Position = UDim2.fromScale(0.5, 0.66),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromHex("#AC714A")
    }
    local t9 = {
        src.createElement("UIStroke", {
            Thickness = 3,
            Color = Color3.fromHex("#3A160E")
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        UpgradeLevelText = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextStrokeTransparency = 0.2,
            ZIndex = 6,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.8, 1),
            Text = tostring(v2) .. " / " .. tostring(v7),
            TextSize = v8 and 14 or 20,
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.SourceSansBold,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    }

    t4 = {
        UpgradeIcon = v10,
        OuterHexagonBorder = v11,
        t4[1],
        t4[2],
        v12,
        createElement3("Frame", t8, t9)
    }

    local _ = #t4
    local t11 = {
        BackgroundTransparency = 0,
        ZIndex = 5,
        Size = UDim2.fromScale(0.6, 0.15),
        BackgroundColor3 = Color3.fromHex("#178649"),
        Position = UDim2.fromScale(0.5, 0.88),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t12 = {
        src.createElement("UIStroke", {
            Thickness = 3,
            Color = Color3.fromHex("#3A160E")
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 3)
        })
    }
    local v13 = #t12
    local v14 = not v5 and src.createFragment({
        CoinIcon = src.createElement("ImageLabel", {
            LayoutOrder = 0,
            BackgroundTransparency = 1,
            ZIndex = 6,
            Size = UDim2.fromScale(0.3, 1),
            Image = getItemMeta(LassoWarsUtil.LASSO_WARS_COIN_ITEM).image,
            ScaleType = Enum.ScaleType.Fit
        })
    })

    if v14 then
        t12[v13 + 1] = v14
    end

    local v15 = #t12
    local v16 = not v5

    v16 = v16 and src.createFragment({
        UpgradePrice = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextStrokeTransparency = 0.2,
            ZIndex = 6,
            LayoutOrder = 2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.3, 1),
            Text = v6,
            TextSize = v8 and 14 or 20,
            TextColor3 = Color3.fromHex("#DFCA3A"),
            Font = Enum.Font.SourceSansBold,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    })

    if v16 then
        t12[v15 + 1] = v16
    end

    local v17 = #t12

    v5 = v5 and src.createFragment({
        UpgradePrice = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "MAXED",
            TextStrokeTransparency = 0.2,
            ZIndex = 6,
            LayoutOrder = 2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            TextSize = v8 and 14 or 20,
            TextColor3 = Color3.fromHex("#DFCA3A"),
            Font = Enum.Font.SourceSansBold,
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        })
    })

    if v5 then
        t12[v17 + 1] = v5
    end

    t4.ItemPuchaseButton = src.createElement("Frame", t11, t12)
    t2.InnerUpgradeFrame = src.createElement("ImageButton", t3, t4)

    return src.createFragment({
        OuterUpgradeFrame = src.createElement("Frame", t1, t2)
    })
end

return {
    LassoWarsUpgradeCard = src2.new(src)(v1)
}
