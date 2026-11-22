-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, DarkBackground, DeviceUtil = out.AutoCanvasScrollingFrame, out.DarkBackground, out.DeviceUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClassSelectionColors = RuntimeLib.import(script, script.Parent.Parent.Parent, "halloween-2025", "ui", "halloween-ability-selection-constants").ClassSelectionColors
local HalloweenKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kit-meta").HalloweenKitMeta
local HalloweenKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kits").HalloweenKit
local HalloweenUpgradeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-meta").HalloweenUpgradeMeta
local HalloweenUpgradeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-util").HalloweenUpgradeUtil
local v2 = Vector2.new(26, 12)
local v3 = Color3.fromRGB(60, 52, 70)

local function getStacks(p1, p2) -- line: 20
    -- upvalues: DeviceUtil (copy), Players (copy), HalloweenUpgradeUtil (copy)
    if DeviceUtil.isHoarceKat() then
        return p2 % 3
    end

    return HalloweenUpgradeUtil:getAbilityStacks(Players.LocalPlayer, p1)
end

local function getKits() -- line: 27
    -- upvalues: DeviceUtil (copy), v1 (copy), Players (copy), HalloweenKit (copy)
    if DeviceUtil.isHoarceKat() then
        return v1.values(HalloweenKit)
    end

    local HalloweenKit2 = Players.LocalPlayer:GetAttribute("HalloweenKit")

    if HalloweenKit2 == nil or HalloweenKit2 == HalloweenKit.NONE then
        return { HalloweenKit.NONE }
    end

    return {
        HalloweenKit.NONE,
        HalloweenKit2
    }
end

local function getKitUpgrades(p3) -- line: 35
    -- upvalues: v1 (copy), HalloweenUpgradeMeta (copy)
    local v4 = v1.keys(HalloweenUpgradeMeta)
    local t1 = {}
    local n1 = 0

    for v5, v6 in v4 do
        local _ = v5 - 1
        local v7 = HalloweenUpgradeMeta[v6]

        if (v7.halloweenKit == p3 and not v7.disabled) == true then
            n1 += 1
            t1[n1] = v6
        end
    end

    return t1
end

local function UpgradeRow(p4) -- line: 54
    -- upvalues: src (copy), ClassSelectionColors (copy), HalloweenUpgradeMeta (copy), v2 (copy), v3 (copy)
    local v8 = HalloweenUpgradeMeta[p4.UpgradeType]
    local v9 = p4.Stacks > 0
    local stat = v8.stat

    if stat ~= nil then
        stat = stat.icon
    end

    local v10 = if stat == nil then 4 else 68
    local maxStacks

    if v8.unique then
        maxStacks = 1
    else
        maxStacks = v8.maxStacks

        if maxStacks == nil then
            maxStacks = p4.Stacks + 1
        end
    end

    local v11 = if v8.maxStacks == nil then "LV " .. tostring(p4.Stacks) else tostring(p4.Stacks) .. "/" .. tostring(v8.maxStacks)
    local v13 = if v8.stat then v8.stat.amount * p4.Stacks else 0
    local v14

    if v8.stat and v9 then
        local v15 = if v13 > 0 then "+" else ""
        local unit = v8.stat.unit

        if unit == nil then
            unit = ""
        end

        v14 = v15 .. tostring(v13) .. unit
    else
        v14 = ""
    end

    local t2 = {
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 72),
        BackgroundColor3 = if v9 then ClassSelectionColors.CARD_SELECTED else ClassSelectionColors.CARD,
        LayoutOrder = p4.LayoutOrder
    }
    local t3 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 12)
        })
    }
    local v16 = #t3
    local v17 = stat ~= nil and src.createElement("ImageLabel", {
        Image = stat,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromOffset(56, 56),
        BackgroundColor3 = ClassSelectionColors.PANEL,
        ImageTransparency = v9 and 0 or 0.5,
        ScaleType = Enum.ScaleType.Fit
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 8)
        })
    })

    if v17 then
        t3[v16 + 1] = v17
    end

    local v18 = #t3
    local stat2 = v8.stat

    if stat2 ~= nil then
        stat2 = stat2.name
    end

    if stat2 == nil then
        stat2 = v8.displayName
    end

    local t5 = {
        Text = stat2,
        Position = UDim2.fromOffset(v10, 8),
        Size = UDim2.new(1, -v10 - 82, 0, 26),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        TextSize = 20,
        TextColor3 = if v9 then ClassSelectionColors.TEXT else ClassSelectionColors.CARD_NAME,
        TextTransparency = v9 and 0 or 0.3,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd
    }

    t3[v18 + 1] = src.createElement("TextLabel", t5)

    local t6 = {
        Text = v14,
        AnchorPoint = Vector2.new(1, 0)
    }

    t6.Position = UDim2.fromScale(1, 0) + UDim2.fromOffset(0, 6)
    t6.Size = UDim2.fromOffset(80, 30)
    t6.BackgroundTransparency = 1
    t6.Font = Enum.Font.GothamBlack
    t6.TextSize = 26
    t6.TextColor3 = ClassSelectionColors.HIGHLIGHT
    t6.TextXAlignment = Enum.TextXAlignment.Right
    t3[v18 + 2] = src.createElement("TextLabel", t6)

    local v19 = table.create(maxStacks, 0)

    local function v20(_, p6) -- line: 159
        -- upvalues: p4 (copy), src (copy), ClassSelectionColors (copy), v2 (copy), v3 (copy)
        return src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(v2.X, v2.Y),
            BackgroundColor3 = if p6 < p4.Stacks then ClassSelectionColors.HIGHLIGHT else v3,
            LayoutOrder = p6
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            })
        })
    end

    local v21 = table.create(#v19)

    for v22, v23 in v19 do
        v21[v22] = v20(v23, v22 - 1, v19)
    end

    local t8 = {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(v10, 42),
        Size = UDim2.new(1, -v10 - 82, 0, v2.Y)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6)
        })
    }
    local v24 = #t9

    for v25, v26 in v21 do
        t9[v24 + v25] = v26
    end

    t3[v18 + 3] = src.createElement("Frame", t8, t9)

    local t10 = {
        Text = v11,
        AnchorPoint = Vector2.new(1, 1)
    }

    t10.Position = UDim2.fromScale(1, 1) + UDim2.fromOffset(0, -8)
    t10.Size = UDim2.fromOffset(80, 22)
    t10.BackgroundTransparency = 1
    t10.Font = Enum.Font.GothamBold
    t10.TextSize = 16
    t10.TextColor3 = ClassSelectionColors.TEXT
    t10.TextTransparency = v9 and 0 or 0.4
    t10.TextXAlignment = Enum.TextXAlignment.Right
    t3[v18 + 4] = src.createElement("TextLabel", t10)

    return src.createElement("Frame", t2, t3)
end

local function KitSection(p7) -- line: 212
    -- upvalues: DeviceUtil (copy), src (copy), Players (copy), ClassSelectionColors (copy), HalloweenKitMeta (copy), HalloweenKit (copy), HalloweenUpgradeUtil (copy), getKitUpgrades (copy), UpgradeRow (copy)
    local v27 = HalloweenKitMeta[p7.Kit]
    local v28 = p7.Kit == HalloweenKit.NONE
    local t11 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = p7.LayoutOrder
    }
    local t12 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6)
        })
    }
    local v29 = #t12
    local v30 = not v28

    if v30 then
        local renderImage = v27.renderImage

        if renderImage == nil then
            renderImage = ""
        end

        local t13 = {
            Image = renderImage,
            Size = UDim2.fromOffset(44, 44),
            BackgroundColor3 = ClassSelectionColors.CARD,
            ScaleType = Enum.ScaleType.Crop
        }

        v30 = src.createElement("ImageLabel", t13, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            })
        })
    end

    local t14 = {
        BackgroundTransparency = 1,
        LayoutOrder = -1,
        Size = UDim2.new(1, 0, 0, 44)
    }
    local t15 = {}
    local v31 = #t15

    if v30 then
        t15[v31 + 1] = v30
    end

    t15[#t15 + 1] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextSize = 24,
        Text = if v28 then "ALL CLASSES" else string.upper(v27.name),
        Position = UDim2.fromOffset(v28 and 0 or 54, 0),
        Size = UDim2.new(1, v28 and 0 or -54, 1, 0),
        Font = Enum.Font.LuckiestGuy,
        TextColor3 = ClassSelectionColors.CARD_NAME,
        TextXAlignment = Enum.TextXAlignment.Left
    })
    t12[v29 + 1] = src.createElement("Frame", t14, t15)

    local v33 = getKitUpgrades(p7.Kit)

    local function v34(p8, p9) -- line: 268
        -- upvalues: DeviceUtil (copy), src (copy), Players (copy), HalloweenUpgradeUtil (copy), UpgradeRow (copy)
        return src.createElement(UpgradeRow, {
            UpgradeType = p8,
            Stacks = if DeviceUtil.isHoarceKat() then p9 % 3 else HalloweenUpgradeUtil:getAbilityStacks(Players.LocalPlayer, p8),
            LayoutOrder = p9
        })
    end

    local v35 = table.create(#v33)

    for v36, v37 in v33 do
        local v38 = v36 - 1

        v35[v36] = src.createElement(UpgradeRow, {
            UpgradeType = v37,
            Stacks = if DeviceUtil.isHoarceKat() then v38 % 3 else HalloweenUpgradeUtil:getAbilityStacks(Players.LocalPlayer, v37),
            LayoutOrder = v38
        })
    end

    for v39, v40 in v35 do
        t12[v29 + 1 + v39] = v40
    end

    return src.createElement("Frame", t11, t12)
end

local function v41(p10) -- line: 287
    -- upvalues: AutoCanvasScrollingFrame (copy), DarkBackground (copy), DeviceUtil (copy), src (copy), ClassSelectionColors (copy), getKits (copy), KitSection (copy)
    local v42 = DeviceUtil.isSmallScreen()
    local t19 = {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = v42
    }
    local t20 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.5,
            AppId = p10.AppId
        })
    }
    local v43 = #t20
    local t21 = {
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Active = true,
        Modal = true,
        Size = if v42 then UDim2.fromScale(0.9, 0.85) else UDim2.fromScale(0.5, 0.8),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = ClassSelectionColors.BACKDROP
    }
    local t22 = {
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(560, 640)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 14)
        }),
        src.createElement("UIStroke", {
            Thickness = 2,
            Transparency = 0.5,
            Color = ClassSelectionColors.HIGHLIGHT
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 16),
            PaddingRight = UDim.new(0, 16),
            PaddingTop = UDim.new(0, 12),
            PaddingBottom = UDim.new(0, 12)
        }),
        src.createElement("TextLabel", {
            Text = "UPGRADES",
            BackgroundTransparency = 1,
            TextSize = 34,
            Size = UDim2.new(1, 0, 0, 40),
            Font = Enum.Font.LuckiestGuy,
            TextColor3 = ClassSelectionColors.HIGHLIGHT
        })
    }
    local v44 = #t22
    local v45 = getKits()

    local function v46(p11, p12) -- line: 340
        -- upvalues: src (copy), KitSection (copy)
        return src.createElement(KitSection, {
            Kit = p11,
            LayoutOrder = p12
        })
    end

    local v47 = table.create(#v45)

    for v48, v49 in v45 do
        local v50 = v48 - 1

        v47[v48] = src.createElement(KitSection, {
            Kit = v49,
            LayoutOrder = v50
        })
    end

    local t23 = {
        ScrollingFrameProps = {
            Position = UDim2.fromOffset(0, 50),
            Size = UDim2.new(1, 0, 1, -50),
            ScrollingDirection = Enum.ScrollingDirection.Y
        }
    }
    local t24 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 18)
        })
    }
    local v51 = #t24

    for v52, v53 in v47 do
        t24[v51 + v52] = v53
    end

    t22[v44 + 1] = src.createElement(AutoCanvasScrollingFrame, t23, t24)
    t20[v43 + 1] = src.createElement("ImageButton", t21, t22)

    return src.createElement("ScreenGui", t19, t20)
end

local v54 = src2.new(src)(v41)

return {
    HalloweenAbilityViewApp = src3.connect(function(_, p14) -- line: 374
        local t25 = {}

        for v55, v56 in p14 do
            t25[v55] = v56
        end

        return t25
    end)(v54)
}
