-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CustomKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-util").CustomKitUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 12
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), CustomKitUtil (copy), Theme (copy)
    local _, _ = p2.useState, p2.useEffect

    local function v2() -- line: 27
        -- upvalues: p1 (copy), CustomKitUtil (copy)
        if CustomKitUtil.isMaxStatLevel(p1.StatType, p1.StatLevel) then
            return "MAX"
        end

        local v3 = CustomKitUtil.getStatCost(p1.StatType, p1.StatLevel + 1)

        if v3 == nil then
            return ""
        end

        local v4 = CustomKitUtil.getStatCost(p1.StatType, p1.StatLevel)

        if v4 == nil then
            v4 = 0
        end

        return "+" .. tostring(v3 - v4)
    end

    local createFragment = src.createFragment
    local t1 = {}
    local createElement = src.createElement
    local t2 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 50),
        LayoutOrder = p1.LayoutOrder
    }
    local v6 = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0.01, 0)
    })
    local v9 = src.createElement(Empty, {
        LayoutOrder = 0,
        Size = UDim2.fromScale(0.64, 1)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        StatName = src.createElement("TextLabel", {
            LayoutOrder = 0,
            TextTransparency = 0,
            TextScaled = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Text = CustomKitUtil.getStatName(p1.StatType) .. " (" .. (if CustomKitUtil.isMaxStatLevel(p1.StatType, p1.StatLevel) then "MAX" else "Lv. " .. tostring(p1.StatLevel)) .. ")",
            TextColor3 = ColorUtil.WHITE,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Left
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        }),
        StatDescription = src.createElement("TextLabel", {
            LayoutOrder = 1,
            TextTransparency = 0,
            TextSize = 18,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Text = CustomKitUtil.getStatEffectDescription(p1.StatType, p1.StatLevel),
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto,
            TextXAlignment = Enum.TextXAlignment.Left
        })
    })
    local createElement4 = src.createElement
    local t6 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.35, 1)
    }
    local t7 = {
        (src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }))
    }
    local createElement5 = src.createElement
    local t8 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.35, 1),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5)
    }
    local t9 = {
        (src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }))
    }
    local createElement6 = src.createElement
    local t10 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme.backgroundPrimary,
        [src.Event.Activated] = function() -- line: 120
            -- upvalues: p1 (copy), CustomKitUtil (copy)
            if CustomKitUtil.canDecreaseStat(p1.CustomKit, p1.StatType, p1.StatLevel) then
                p1.OnDecreaseStatLevelClick(p1.StatType)
            end
        end,
        BackgroundTransparency = CustomKitUtil.canDecreaseStat(p1.CustomKit, p1.StatType, p1.StatLevel) and 0 or 0.5,
        Interactable = CustomKitUtil.canDecreaseStat(p1.CustomKit, p1.StatType, p1.StatLevel),
        Visible = not CustomKitUtil.isMinStatLevel(p1.StatType, p1.StatLevel)
    }
    local t11 = {
        (src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }))
    }
    local createElement7 = src.createElement
    local t12 = {
        LayoutOrder = 50,
        AutomaticSize = "X",
        TextTransparency = 0,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.8, 0.8),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local v10 = CustomKitUtil.getStatCost(p1.StatType, p1.StatLevel - 1)

    if v10 ~= nil then
        local v11 = CustomKitUtil.getStatCost(p1.StatType, p1.StatLevel)

        if v11 == nil then
            v11 = 0
        end

        t12.Text = "-" .. tostring(v11 - v10)
    else
        t12.Text = ""
    end

    t12.TextColor3 = ColorUtil.WHITE
    t12.Font = Enum.Font.RobotoMono
    t12.FontSize = if DeviceUtil.isSmallScreen() then Enum.FontSize.Size18 else Enum.FontSize.Size24
    t11.CustomKit_StatLeftButtonText = createElement7("TextLabel", t12)
    t9.CustomKit_StatLeftButton = createElement6("ImageButton", t10, t11)
    t7.CustomKit_StatLeftButtonWrapper = createElement5(Empty, t8, t9)
    t7.CustomKit_StatPointsAllocated = src.createElement("TextLabel", {
        LayoutOrder = 2,
        TextTransparency = 0,
        TextScaled = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.3, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Text = tostring((CustomKitUtil.getStatCost(p1.StatType, p1.StatLevel))),
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Center
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = DeviceUtil.isSmallScreen() and 18 or 24
        })
    })
    t7.CustomKit_StatRightButtonWrapper = src.createElement(Empty, {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.35, 1),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        CustomKit_StatRightButton = src.createElement("ImageButton", {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = if not CustomKitUtil.isMaxStatLevel(p1.StatType, p1.StatLevel) and not CustomKitUtil.canIncreaseStat(p1.CustomKit, p1.StatType, p1.StatLevel) then Theme.backgroundError elseif CustomKitUtil.isMaxStatLevel(p1.StatType, p1.StatLevel) then Color3.fromRGB(79, 79, 79) else Theme.backgroundSuccess,
            [src.Event.Activated] = function() -- line: 178
                -- upvalues: p1 (copy), Flamework (copy), CustomKitUtil (copy)
                if CustomKitUtil.canIncreaseStat(p1.CustomKit, p1.StatType, p1.StatLevel) then
                    p1.OnIncreaseStatLevelClick(p1.StatType)
                else
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                        message = "You don't have enough points to increase this stat."
                    })
                end
            end,
            Interactable = CustomKitUtil.canIncreaseStat(p1.CustomKit, p1.StatType, p1.StatLevel),
            Visible = not CustomKitUtil.isMaxStatLevel(p1.StatType, p1.StatLevel)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            CustomKit_StatRightButtonText = src.createElement("TextLabel", {
                LayoutOrder = 50,
                AutomaticSize = "X",
                TextTransparency = 0,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0.8, 0.8),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Text = v2(),
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.RobotoMono,
                FontSize = if DeviceUtil.isSmallScreen() then Enum.FontSize.Size18 else Enum.FontSize.Size24
            })
        })
    })
    t1.CustomKitCreation_StatSlot = createElement("Frame", t2, {
        v6,
        v9,
        createElement4(Empty, t6, t7)
    })

    return createFragment(t1)
end

return {
    CustomKitCreation_StatSlot = src2.new(src)(v1)
}
