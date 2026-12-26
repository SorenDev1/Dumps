-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, ImageId = out.DeviceUtil, out.ImageId
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local HalloweenUpgradeMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-meta").HalloweenUpgradeMeta
local v1 = RuntimeLib.import(script, script.Parent, "halloween-ability-selection-constants")
local ClassSelectionColors, highlightNumbers = v1.ClassSelectionColors, v1.highlightNumbers
local v2 = Vector2.new(220, 76)
local v3 = Vector2.new(180, 48)

local function v4(p1, p2) -- line: 25
    -- upvalues: DeviceUtil (copy), ImageId (copy), src (copy), TweenService (copy), HalloweenUpgradeMeta (copy), ClassSelectionColors (copy), highlightNumbers (copy), v2 (copy), v3 (copy)
    local useState, useEffect, useMemo = p2.useState, p2.useEffect, p2.useMemo
    local v5, v6 = useState(false)
    local v7 = useMemo(function() -- line: 30
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v8 = useMemo(function() -- line: 33
        -- upvalues: src (copy)
        return src.createRef()
    end, {})

    useEffect(function() -- line: 37
        -- upvalues: v7 (copy), v8 (copy), TweenService (copy)
        local v9 = v7:getValue()
        local v10 = v8:getValue()

        if not v9 or not v10 then
            return nil
        end

        local v11 = TweenService:Create(v9, TweenInfo.new(2.4, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1), {
            Rotation = 360
        })
        local v12 = TweenService:Create(v10, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            Scale = 1.12
        })

        v11:Play()
        v12:Play()

        return function() -- line: 51
            -- upvalues: v11 (copy), v12 (copy)
            v11:Cancel()
            v12:Cancel()
        end
    end, {})

    local v13 = HalloweenUpgradeMeta[p1.UpgradeType]
    local v14 = DeviceUtil.isMobileControls()
    local v15 = if v14 then v3 else v2
    local v17 = if v14 then 36 else 46
    local v16 = if v14 then 28 else 36
    local t1 = {
        BackgroundTransparency = 1,
        LayoutOrder = p1.LayoutOrder,
        Size = UDim2.fromOffset(v15.X, v15.Y)
    }
    local t2 = {}
    local v18 = #t2
    local t3 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = p1.Appear:map(function(p3) -- line: 70
            return UDim2.new(0.5, 0, 0.5, (1 - p3) * 24)
        end),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = if v5 then ClassSelectionColors.CARD_SELECTED else ClassSelectionColors.CARD,
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        [src.Event.Activated] = p1.OnPick,
        [src.Event.MouseEnter] = function() -- line: 80
            -- upvalues: v6 (copy)
            return v6(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 83
            -- upvalues: v6 (copy)
            return v6(false)
        end
    }
    local t4 = {
        src.createElement("UIScale", {
            Scale = p1.Appear:map(function(p4) -- line: 89
                return (math.max(p4, 0))
            end)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("UIStroke", {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = ClassSelectionColors.HIGHLIGHT,
            Thickness = v5 and 3 or 2,
            Transparency = v5 and 0 or 0.2
        }, {
            src.createElement("UIGradient", {
                [src.Ref] = v7,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, ClassSelectionColors.HIGHLIGHT),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
                    ColorSequenceKeypoint.new(1, ClassSelectionColors.HIGHLIGHT)
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.6),
                    NumberSequenceKeypoint.new(0.4, 0.5),
                    NumberSequenceKeypoint.new(0.5, 0),
                    NumberSequenceKeypoint.new(0.6, 0.5),
                    NumberSequenceKeypoint.new(1, 0.6)
                })
            })
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10),
            PaddingTop = UDim.new(0, v14 and 6 or 8),
            PaddingBottom = UDim.new(0, v14 and 6 or 8)
        }),
        Hotkey = src.createElement("Frame", {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromScale(0, 0.5),
            Size = UDim2.fromOffset(v16, v16),
            BackgroundColor3 = ClassSelectionColors.HIGHLIGHT
        }, {
            src.createElement("UIScale", {
                [src.Ref] = v8,
                Scale = 1
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 8)
            }),
            if v14 then src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(20, 20),
                Image = ImageId.TOUCH,
                ImageColor3 = ClassSelectionColors.PANEL,
                ScaleType = Enum.ScaleType.Fit
            }) else src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextSize = 22,
                Size = UDim2.fromScale(1, 1),
                Text = p1.Hotkey.Name,
                Font = Enum.Font.GothamBlack,
                TextColor3 = ClassSelectionColors.PANEL
            })
        })
    }
    local _ = #t4
    local t10 = {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(v17, 0),
        Size = UDim2.new(1, -v17, 1, 0)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 2)
        })
    }
    local _ = #t11
    local t12 = {
        LayoutOrder = 0,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, v14 and 22 or 26)
    }
    local hudDescription = v13.hudDescription

    if hudDescription == nil then
        hudDescription = v13.displayName
    end

    t12.Text = highlightNumbers(hudDescription)
    t12.RichText = true
    t12.Font = Enum.Font.GothamBold
    t12.TextColor3 = Color3.fromRGB(255, 255, 255)
    t12.TextScaled = true
    t12.TextXAlignment = Enum.TextXAlignment.Left
    t11.Stat = src.createElement("TextLabel", t12, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = v14 and 16 or 22,
            MinTextSize = v14 and 10 or 14
        })
    })
    t4.Text = src.createElement("Frame", t10, t11)
    t2[v18 + 1] = src.createElement("TextButton", t3, t4)

    return src.createElement("Frame", t1, t2)
end

return {
    UPGRADE_CARD_SIZE = v2,
    HalloweenAbilityTreeChoices = src2.new(src)(v4)
}
