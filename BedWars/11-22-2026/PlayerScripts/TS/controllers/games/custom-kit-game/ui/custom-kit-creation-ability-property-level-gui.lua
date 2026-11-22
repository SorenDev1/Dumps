-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CustomKitUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "custom-kit-game", "custom-kit-util").CustomKitUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 13
    -- upvalues: Flamework (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Maid (copy), src (copy), CustomKitUtil (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.CommonProps.Ability)
    local _, v4 = useState(p1.CommonProps.Kit)
    local v5 = CustomKitUtil.getAbilityPropertyLevel(v2, p1.CustomAbilityProperty)

    if v5 == nil then
        v5 = 1
    end

    local v6, v7 = useState(v5)
    local _, v8 = useState(CustomKitUtil.getNameForAbilityProperty(p1.CustomAbilityProperty))
    local v9 = Maid.new()

    useEffect(function() -- line: 37
        -- upvalues: v9 (copy)
        return function() -- line: 38
            -- upvalues: v9 (copy)
            v9:DoCleaning()
        end
    end, {})

    local v10

    local function v11() -- line: 73
        -- upvalues: p1 (copy), v2 (copy), v6 (copy), v10 (ref), Flamework (copy), CustomKitUtil (copy)
        if not CustomKitUtil.canIncreaseAbilityProperty(p1.CommonProps.Kit, v2, p1.CustomAbilityProperty) then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = "You don't have enough points to increase this ability property."
            })

            return nil
        end

        CustomKitUtil.setAbilityPropertyLevel(v2, p1.CustomAbilityProperty, v6 + 1)
        v10()
    end

    v10 = function() -- line: 83
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), v4 (copy), v7 (copy), v8 (copy), CustomKitUtil (copy)
        v3(p1.CommonProps.Ability)
        v4(p1.CommonProps.Kit)

        local v12 = CustomKitUtil.getAbilityPropertyLevel(v2, p1.CustomAbilityProperty)

        if v12 == nil then
            v12 = 1
        end

        v7(v12)
        v8(CustomKitUtil.getNameForAbilityProperty(p1.CustomAbilityProperty))
        p1.CommonProps.RefreshFunction()
    end

    local createFragment = src.createFragment
    local t1 = {}
    local createElement = src.createElement
    local t2 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 50),
        LayoutOrder = p1.LayoutOrder
    }
    local v13 = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0.01, 0)
    })
    local v14 = src.createElement(Empty, {
        LayoutOrder = 0,
        Size = UDim2.fromScale(0.64, 1)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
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
            Text = CustomKitUtil.getNameForAbilityProperty(p1.CustomAbilityProperty) .. " (" .. (if CustomKitUtil.isMaxAbilityPropertyLevel(p1.CommonProps.Ability, p1.CustomAbilityProperty) then "MAX" else "Lv. " .. tostring(v6)) .. ")",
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
            Text = CustomKitUtil.getAbilityPropertyEffectDescription(p1.CommonProps.Ability, p1.CustomAbilityProperty),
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
        [src.Event.Activated] = function() -- line: 172
            -- upvalues: p1 (copy), v2 (copy), v6 (copy), v10 (ref), CustomKitUtil (copy)
            if not CustomKitUtil.canDecreaseAbilityProperty(p1.CommonProps.Kit, p1.CommonProps.Ability, p1.CustomAbilityProperty) or v6 <= 1 then
                return
            end

            CustomKitUtil.setAbilityPropertyLevel(v2, p1.CustomAbilityProperty, v6 - 1)
            v10()
        end,
        BackgroundTransparency = CustomKitUtil.canDecreaseAbilityProperty(p1.CommonProps.Kit, p1.CommonProps.Ability, p1.CustomAbilityProperty) and 0 or 0.5,
        Interactable = CustomKitUtil.canDecreaseAbilityProperty(p1.CommonProps.Kit, p1.CommonProps.Ability, p1.CustomAbilityProperty),
        Visible = not CustomKitUtil.isMinAbilityPropertyLevel(p1.CommonProps.Ability, p1.CustomAbilityProperty)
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
    local v15 = CustomKitUtil.getAbilityPropertyCost(v2, p1.CustomAbilityProperty, v6 - 1)

    if v15 ~= nil then
        local v16 = CustomKitUtil.getAbilityPropertyCost(v2, p1.CustomAbilityProperty, v6)

        t12.Text = if v16 == nil then "" else "-" .. tostring(v16 - v15)
    else
        t12.Text = ""
    end

    t12.TextColor3 = ColorUtil.WHITE
    t12.Font = Enum.Font.RobotoMono
    t12.FontSize = if DeviceUtil.isSmallScreen() then Enum.FontSize.Size18 else Enum.FontSize.Size24
    t11.CustomKit_AbilityPropertyLeftButtonText = createElement7("TextLabel", t12)
    t9.CustomKit_AbilityPropertyLeftButton = createElement6("ImageButton", t10, t11)
    t7.CustomKit_AbilityPropertyLeftButtonWrapper = createElement5(Empty, t8, t9)
    t7.CustomKit_StatPointsAllocated = src.createElement("TextLabel", {
        LayoutOrder = 2,
        TextTransparency = 0,
        TextScaled = true,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.3, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Text = tostring((CustomKitUtil.getAbilityPropertyCost(v2, p1.CustomAbilityProperty, v6))),
        TextColor3 = ColorUtil.WHITE,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Center
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = DeviceUtil.isSmallScreen() and 18 or 24
        })
    })

    local createElement10 = src.createElement
    local t15 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.35, 1),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5)
    }
    local t16 = {
        (src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }))
    }
    local createElement11 = src.createElement
    local t17 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = if not CustomKitUtil.isMaxAbilityPropertyLevel(p1.CommonProps.Ability, p1.CustomAbilityProperty) and not CustomKitUtil.canIncreaseAbilityProperty(p1.CommonProps.Kit, p1.CommonProps.Ability, p1.CustomAbilityProperty) then Theme.backgroundError elseif CustomKitUtil.isMaxAbilityPropertyLevel(p1.CommonProps.Ability, p1.CustomAbilityProperty) then Color3.fromRGB(79, 79, 79) else Theme.backgroundSuccess,
        [src.Event.Activated] = function() -- line: 230
            -- upvalues: p1 (copy), v11 (copy), Flamework (copy), CustomKitUtil (copy)
            if CustomKitUtil.canIncreaseAbilityProperty(p1.CommonProps.Kit, p1.CommonProps.Ability, p1.CustomAbilityProperty) then
                v11()
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "You don't have enough points to increase this ability property."
                })
            end
        end,
        Interactable = CustomKitUtil.canIncreaseAbilityProperty(p1.CommonProps.Kit, p1.CommonProps.Ability, p1.CustomAbilityProperty),
        Visible = not CustomKitUtil.isMaxAbilityPropertyLevel(p1.CommonProps.Ability, p1.CustomAbilityProperty)
    }
    local t18 = {
        (src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }))
    }
    local createElement12 = src.createElement
    local t19 = {
        LayoutOrder = 50,
        AutomaticSize = "X",
        TextTransparency = 0,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.8, 0.8),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local v19 = CustomKitUtil.getAbilityPropertyCost(v2, p1.CustomAbilityProperty, v6 + 1)

    if v19 ~= nil then
        local v20 = CustomKitUtil.getAbilityPropertyCost(v2, p1.CustomAbilityProperty, v6)

        if v20 == nil then
            v20 = 0
        end

        t19.Text = "+" .. tostring(v19 - v20)
    else
        t19.Text = "MAX"
    end

    t19.TextColor3 = ColorUtil.WHITE
    t19.Font = Enum.Font.RobotoMono
    t19.FontSize = if DeviceUtil.isSmallScreen() then Enum.FontSize.Size18 else Enum.FontSize.Size24
    t18.CustomKit_AbilityPropertyRightButtonText = createElement12("TextLabel", t19)
    t16.CustomKit_AbilityPropertyRightButton = createElement11("ImageButton", t17, t18)
    t7.CustomKit_AbilityPropertyRightButtonWrapper = createElement10(Empty, t15, t16)
    t1.CustomKitCreation_StatSlot = createElement("Frame", t2, {
        v13,
        v14,
        createElement4(Empty, t6, t7)
    })

    return createFragment(t1)
end

return {
    CustomKitCreation_AbilityPropertyLevelGUI = src2.new(src)(v1)
}
