-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-meta")
local getTeamUpgradeDefinition, isAtMaxTeamUpgradeTier = v2.getTeamUpgradeDefinition, v2.isAtMaxTeamUpgradeTier
local TeamUpgradeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "team-upgrade", "team-upgrade-util").TeamUpgradeUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local TeamUpgradeButton = RuntimeLib.import(script, script.Parent, "team-upgrade-button").TeamUpgradeButton

local function v3(p1, p2) -- line: 25
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), v1 (copy), src (copy), getTeamUpgradeDefinition (copy), isAtMaxTeamUpgradeTier (copy), TeamUpgradeUtil (copy), BedwarsImageId (copy), getItemMeta (copy), Theme (copy), TeamUpgradeButton (copy)
    local _, _ = p2.useState, p2.useEffect
    local v4 = src.createRef()
    local v5 = getTeamUpgradeDefinition(p1.TeamUpgrade)

    if not v5 then
        return src.createFragment()
    end

    local t1 = {}
    local v6 = #t1
    local v7 = v1.values(v5.tiers)

    table.move(v7, 1, #v7, v6 + 1, t1)

    local v8 = p1.CurrentTier + 1
    local v9 = if isAtMaxTeamUpgradeTier(p1.CurrentTier, p1.TeamUpgrade) then 0 else v5.tiers[v8].cost
    local t2 = {
        [src.Ref] = v4,
        BorderSizePixel = 0,
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v10, v11 in FrameProps do
            t2[v10] = v11
        end
    end

    local t3 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.03, 0)
        }),
        Header = src.createElement("Frame", {
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.1),
            BackgroundColor3 = Theme.backgroundTertiary
        }, {
            src.createElement("TextLabel", {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                RichText = true,
                TextScaled = true,
                Text = "<b>" .. v5.name .. "</b>",
                Size = UDim2.fromScale(1, 0.75),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = Theme.backgroundTertiary,
                Font = Enum.Font.Roboto,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextXAlignment = Enum.TextXAlignment.Center
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.15, 0)
                })
            })
        })
    }
    local _ = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 0.825),
        Position = UDim2.fromScale(0, 0.15000000000000002)
    }
    local t5 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.015, 0),
            PaddingBottom = UDim.new(0.025, 0),
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        }),
        UpgradeIcon = src.createElement("ImageLabel", {
            LayoutOrder = 2,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Selectable = false,
            Size = UDim2.fromScale(1, 0.25),
            Position = UDim2.fromScale(0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0),
            Image = v5.icon,
            SizeConstraint = Enum.SizeConstraint.RelativeYY
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    }
    local _ = #t5

    local function v12(p3, p4) -- line: 110
        -- upvalues: p1 (copy), t1 (copy), ColorUtil (copy), DeviceUtil (copy), src (copy), BedwarsImageId (copy), Theme (copy)
        local v13 = p4 + 1
        local v14 = v13 <= p1.CurrentTier
        local v15 = p1.CurrentTier == v13
        local t6 = {
            "545791",
            "6367ac",
            "6f73b9"
        }

        return src.createFragment({
            ["DescriptionTier_" .. tostring(v13)] = src.createElement("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, (math.min(1 / (#t1 + 1), 0.175)))
            }, {
                if v14 then src.createFragment({
                    UnlockedIndicator = src.createElement("Frame", {
                        BorderSizePixel = 0,
                        ZIndex = 2,
                        Size = UDim2.fromScale(0.025, 1),
                        BackgroundColor3 = Theme.backgroundSuccess
                    })
                }) else src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    SizeConstraint = "RelativeYY",
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    Size = UDim2.fromScale(1, 0.45),
                    Position = UDim2.fromScale(0, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Image = BedwarsImageId.LOCK_ART
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                }),
                src.createElement("TextLabel", {
                    TextScaled = true,
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1),
                    Text = "T" .. tostring(v13) .. ": " .. p3.description,
                    BackgroundColor3 = Color3.fromHex(t6[p4 % #t6 + 1]),
                    BorderColor3 = Theme.backgroundTertiary,
                    FontFace = Font.fromName("Roboto", if v15 then Enum.FontWeight.Bold else Enum.FontWeight.Regular),
                    TextColor3 = ColorUtil.WHITE,
                    TextTransparency = if v14 then 0 elseif v15 then 0.2 else 0.4,
                    TextXAlignment = Enum.TextXAlignment.Center
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = DeviceUtil.isSmallScreen() and 14 or 28
                    }),
                    src.createElement("UIPadding", {
                        PaddingLeft = UDim.new(0.1, 0),
                        PaddingRight = UDim.new(0.1, 0),
                        PaddingTop = UDim.new(0.05, 0),
                        PaddingBottom = UDim.new(0.05, 0)
                    })
                })
            })
        })
    end

    local v20 = table.create(#t1)

    for v21, v22 in t1 do
        v20[v21] = v12(v22, v21 - 1, t1)
    end

    local t11 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.65),
        Position = UDim2.fromScale(0.5, 0.3),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        })
    }
    local v23 = #t12

    for v24, v25 in v20 do
        t12[v23 + v24] = v25
    end

    t5["Tier Descriptions"] = src.createElement("Frame", t11, t12)

    local v26 = v9 ~= nil and v9 ~= 0

    if v26 then
        local t13 = {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 0.35),
            Position = UDim2.fromScale(0, 0),
            AnchorPoint = Vector2.new(0, 0)
        }
        local t14 = {}
        local t16 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Center",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 0)
            }),
            src.createElement("TextLabel", {
                AutomaticSize = "X",
                RichText = true,
                TextScaled = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextWrapped = true,
                TextTransparency = 0.3,
                LayoutOrder = 0,
                Text = tostring(v9),
                Size = UDim2.fromScale(0, 1),
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.fromScale(0.5, 0),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextSize = DeviceUtil.isSmallScreen() and 12 or 20
            })
        }

        for v28, v29 in t16 do
            t14[v28] = v29
        end

        local v30 = #t14
        local t17 = {
            Size = UDim2.fromScale(1, 1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY
        }
        local image = getItemMeta(TeamUpgradeUtil.TEAM_UPGRADE_RESOURCE).image

        t17.Image = if image == nil then "" else image
        t17.BackgroundTransparency = 1
        t17.ScaleType = "Fit"
        t17.LayoutOrder = 1
        t14[v30 + 1] = src.createElement("ImageLabel", t17)
        v26 = src.createFragment({
            ["Cost Info"] = src.createElement(Empty, t13, t14)
        })
    end

    local t18 = {
        Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.275 or 0.245),
        Position = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0, 1)
    }
    local t19 = {}
    local v31 = #t19

    if v26 then
        t19[v31 + 1] = v26
    end

    local _ = #t19

    t19["Purchase Button"] = src.createElement(TeamUpgradeButton, {
        FrameProps = {
            LayoutOrder = 4,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.55),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1)
        },
        Purchased = function() -- Purchased | line: 269
            -- upvalues: p1 (copy)
            p1.Selected(p1.TeamUpgrade)
        end,
        TeamUpgrade = p1.TeamUpgrade,
        CurrentTier = p1.CurrentTier,
        ObservedInventory = p1.ObservedInventory,
        IsHomeBase = p1.IsHomeBase
    })
    t5.PurchaseSection = src.createElement(Empty, t18, t19)
    t3.Content = src.createElement(Empty, t4, t5)

    return src.createFragment({
        [p1.TeamUpgrade .. "_Card"] = src.createElement("Frame", t2, t3)
    })
end

local v32 = src2.new(src)(v3)

return {
    TeamUpgradeCard = src3.connect(function(_, p6) -- line: 284
        local t21 = {}

        for v33, v34 in p6 do
            t21[v33] = v34
        end

        return t21
    end)(v32)
}
