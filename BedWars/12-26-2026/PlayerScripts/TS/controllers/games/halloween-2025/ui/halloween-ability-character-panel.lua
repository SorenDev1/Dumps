-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = RuntimeLib.import(script, script.Parent, "halloween-ability-selection-constants")
local ClassSelectionAnimation, ClassSelectionColors, CLASS_CARD_MAX_PLAYER_ICONS, CLASS_CARD_PORTRAIT_TRANSPARENCY = v1.ClassSelectionAnimation, v1.ClassSelectionColors, v1.CLASS_CARD_MAX_PLAYER_ICONS, v1.CLASS_CARD_PORTRAIT_TRANSPARENCY

local function v2(p1, p2) -- line: 16
    -- upvalues: AudioManager (copy), src (copy), Players (copy), TweenService (copy), GameSound (copy), ClassSelectionAnimation (copy), ClassSelectionColors (copy), CLASS_CARD_MAX_PLAYER_ICONS (copy), CLASS_CARD_PORTRAIT_TRANSPARENCY (copy)
    local useEffect, useMemo = p2.useEffect, p2.useMemo
    local v3 = useMemo(function() -- line: 19
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v4 = useMemo(function() -- line: 22
        -- upvalues: src (copy)
        return src.createRef()
    end, {})

    useEffect(function() -- line: 26
        -- upvalues: p1 (copy), v3 (copy), TweenService (copy), ClassSelectionAnimation (copy)
        local v5 = v3:getValue()

        if not v5 then
            return nil
        end

        local v6 = TweenService:Create(v5, TweenInfo.new(ClassSelectionAnimation.CARD_POP, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, p1.EnterDelay), {
            Scale = 1
        })

        v6:Play()

        return function() -- line: 35
            -- upvalues: v6 (copy)
            return v6:Cancel()
        end
    end, {})
    useEffect(function() -- line: 40
        -- upvalues: p1 (copy), v4 (copy), TweenService (copy), ClassSelectionAnimation (copy), CLASS_CARD_PORTRAIT_TRANSPARENCY (copy)
        local v7 = v4:getValue()

        if not v7 then
            return nil
        end

        local v9 = TweenService:Create(v7, TweenInfo.new(ClassSelectionAnimation.PORTRAIT_FADE), {
            ImageTransparency = if p1.Selected then 0 else CLASS_CARD_PORTRAIT_TRANSPARENCY
        })

        v9:Play()

        return function() -- line: 49
            -- upvalues: v9 (copy)
            return v9:Cancel()
        end
    end, { p1.Selected })

    local t2 = {
        LayoutOrder = p1.LayoutOrder,
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        [src.Event.Activated] = function() -- line: 57
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLICK)
            p1.OnClick()
        end,
        [src.Event.MouseEnter] = function() -- line: 61
            -- upvalues: AudioManager (copy), GameSound (copy)
            return AudioManager:playAudio(GameSound.UI_HOVER)
        end
    }
    local t3 = {}
    local _ = #t3
    local t4 = {
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = if p1.Selected then ClassSelectionColors.CARD_SELECTED else ClassSelectionColors.CARD
    }
    local t5 = {
        src.createElement("UIScale", {
            [src.Ref] = v3,
            Scale = 0
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        src.createElement("UIStroke", {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = if p1.Selected then ClassSelectionColors.HIGHLIGHT else ClassSelectionColors.CARD_STROKE,
            Thickness = p1.Selected and 2 or 1,
            Transparency = p1.Selected and 0 or 0.8
        }),
        Portrait = src.createElement("ImageLabel", {
            [src.Ref] = v4,
            ZIndex = 1,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ClassSelectionColors.PANEL,
            Image = p1.RenderImage,
            ImageTransparency = CLASS_CARD_PORTRAIT_TRANSPARENCY,
            ScaleType = Enum.ScaleType.Crop
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 10)
            })
        }),
        Shade = src.createElement("Frame", {
            ZIndex = 2,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ClassSelectionColors.BACKDROP
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 10)
            }),
            src.createElement("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.85),
                    NumberSequenceKeypoint.new(0.5, 0.6),
                    NumberSequenceKeypoint.new(1, 0.1)
                })
            })
        })
    }
    local _ = #t5
    local Players2 = p1.Players

    local function v13(_, p4) -- line: 118
        -- upvalues: CLASS_CARD_MAX_PLAYER_ICONS (copy)
        return p4 < CLASS_CARD_MAX_PLAYER_ICONS
    end

    local t7 = {}
    local n1 = 0

    for v14, v15 in Players2 do
        if v14 - 1 < CLASS_CARD_MAX_PLAYER_ICONS == true then
            n1 += 1
            t7[n1] = v15
        end
    end

    local function v16(p5, p6) -- line: 131
        -- upvalues: src (copy), Players (copy), ClassSelectionColors (copy)
        return src.createFragment({
            [p5.UserId] = src.createElement("ImageLabel", {
                LayoutOrder = p6,
                Size = UDim2.new(0, 26, 0, 26),
                BackgroundColor3 = ClassSelectionColors.CARD,
                Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(p5.UserId) .. "&w=48&h=48"
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.5, 0)
                }),
                src.createElement("UIStroke", {
                    Thickness = 2,
                    Color = if p5 == Players.LocalPlayer then ClassSelectionColors.HIGHLIGHT else ClassSelectionColors.CARD_STROKE
                })
            })
        })
    end

    local v19 = table.create(#t7)

    for v20, v21 in t7 do
        v19[v20] = v16(v21, v20 - 1, t7)
    end

    local t11 = {
        ZIndex = 3,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 6, 0, 6),
        Size = UDim2.new(1, -12, 0, 26)
    }
    local t12 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, -6)
        })
    }
    local v22 = #t12

    for v23, v24 in v19 do
        t12[v22 + v23] = v24
    end

    local v25 = #t12
    local v26 = #p1.Players > CLASS_CARD_MAX_PLAYER_ICONS and src.createFragment({
        More = src.createElement("TextLabel", {
            TextSize = 14,
            LayoutOrder = CLASS_CARD_MAX_PLAYER_ICONS,
            Size = UDim2.new(0, 26, 0, 26),
            BackgroundColor3 = ClassSelectionColors.CARD,
            Text = "+" .. tostring(#p1.Players - CLASS_CARD_MAX_PLAYER_ICONS),
            Font = Enum.Font.GothamBold,
            TextColor3 = Color3.fromRGB(255, 255, 255)
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.5, 0)
            }),
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = ClassSelectionColors.CARD_STROKE
            })
        })
    })

    if v26 then
        t12[v25 + 1] = v26
    end

    t5.Players = src.createElement("Frame", t11, t12)
    t5.Name = src.createElement("TextLabel", {
        ZIndex = 3,
        BackgroundTransparency = 1,
        TextScaled = true,
        Position = UDim2.new(0, 8, 1, -50),
        Size = UDim2.new(1, -16, 0, 24),
        Text = string.upper(p1.Name),
        Font = Enum.Font.LuckiestGuy,
        TextColor3 = ClassSelectionColors.CARD_NAME
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = 24
        })
    })
    t5.Role = src.createElement("Frame", {
        ZIndex = 3,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 8, 1, -24),
        Size = UDim2.new(1, -16, 0, 20)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 4)
        }),
        Icon = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Image = p1.Role.imageId
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }),
        Label = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextSize = 18,
            Size = UDim2.fromScale(0, 1),
            AutomaticSize = Enum.AutomaticSize.X,
            Text = p1.Role.display,
            Font = Enum.Font.GothamBold,
            TextColor3 = if p1.Selected then ClassSelectionColors.HIGHLIGHT else Color3.fromRGB(255, 255, 255),
            TextTransparency = p1.Selected and 0 or 0.5
        })
    })
    t3.Body = src.createElement("Frame", t4, t5)

    return src.createElement("ImageButton", t2, t3)
end

return {
    HalloweenAbilityCharacterPanel = src2.new(src)(v2)
}
