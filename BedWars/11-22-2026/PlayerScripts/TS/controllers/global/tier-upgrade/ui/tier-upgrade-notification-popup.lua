-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty, GamepadUIUtil = out.ColorUtil, out.DeviceUtil, out.Empty, out.GamepadUIUtil
local ProgressBar, SlideIn, AudioManager = out.ProgressBar, out.SlideIn, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, RunService = services.ContextActionService, services.RunService
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 25
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), GamepadUIUtil (copy), ProgressBar (copy), SlideIn (copy), AudioManager (copy), Maid (copy), src (copy), ContextActionService (copy), RunService (copy), BedwarsImageId (copy), getItemMeta (copy), GameSound (copy), images (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3, v4 = useState(32)
    local v5, v6 = useState(0)

    useEffect(function() -- line: 31
        -- upvalues: p1 (copy), v2 (copy), v4 (copy), v6 (copy), Maid (copy), ContextActionService (copy), RunService (copy)
        local v7 = Maid.new()
        local v8 = v2:getValue()

        if v8 then
            v7:GiveTask(v8:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 36
                -- upvalues: v8 (copy), v4 (copy)
                v4((math.round(v8.AbsoluteSize.Y / 544 * 32)))
            end))
        end

        v7:GiveTask(RunService.Heartbeat:Connect(function(p3) -- line: 42
            -- upvalues: v6 (copy)
            v6(function(p4) -- line: 43
                -- upvalues: p3 (copy)
                return p4 + p3
            end)
        end))

        local v11 = true

        v7:GiveTask(function() -- line: 48
            -- upvalues: v11 (ref)
            v11 = false
        end)
        task.delay(15, function() -- line: 51
            -- upvalues: v11 (ref), p1 (copy)
            if not v11 then
                return nil
            end

            p1.closeMenu()
        end)
        ContextActionService:BindAction("close-item-catalog-popup", function(_, p6, _) -- line: 59
            -- upvalues: p1 (copy)
            if p6 ~= Enum.UserInputState.Begin then
                return nil
            end

            p1.closeMenu()
        end, false, Enum.KeyCode.ButtonB)
        v7:GiveTask(function() -- line: 65
            -- upvalues: ContextActionService (copy)
            ContextActionService:UnbindAction("close-item-catalog-popup")
        end)

        return function() -- line: 68
            -- upvalues: v7 (copy)
            v7:DoCleaning()
        end
    end, {})

    local v12 = getItemMeta(p1.itemType)
    local tierDescription = v12.tierUpgradeElements[p1.tierLevel].tierDescription
    local STAR_SOLID = BedwarsImageId.STAR_SOLID
    local t1 = {}
    local n1 = 0
    local v13 = false

    while true do
        if v13 then
            n1 += 1
        else
            v13 = true
        end

        if n1 < p1.tierLevel then
            table.insert(t1, (src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = STAR_SOLID,
                Size = UDim2.fromScale(0.5, 1)
            })))
            continue
        end

        break
    end

    local t2 = {}
    local n2 = 0
    local v15 = false

    while true do
        if v15 then
            n2 += 1
        else
            v15 = true
        end

        if n2 < #tierDescription then
            table.insert(t2, (src.createElement("TextLabel", {
                LayoutOrder = 3,
                TextWrap = true,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                TextSize = v3,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextColor3 = ColorUtil.hexColor(16318462),
                Text = "- " .. tierDescription[n2 + 1],
                Font = Enum.Font.Arial
            })))
            continue
        end

        break
    end

    local t3 = {}
    local v17 = #t3
    local t4 = {
        StartPosition = UDim2.fromScale(0.1, 0)
    }
    local t5 = {}
    local v18 = #t5
    local t6 = {
        Size = UDim2.fromScale(0.25751421608448416, 0.35393623942745606),
        Position = UDim2.fromScale(0.9853777416734363, 0.5),
        AnchorPoint = Vector2.new(1, 0.5),
        Image = images.ui.shop.item_catalog_panel_background,
        ImageTransparency = 0.8,
        BackgroundTransparency = 0.25,
        BackgroundColor3 = ColorUtil.BLACK,
        ScaleType = Enum.ScaleType.Crop,
        [src.Ref] = v2
    }
    local t7 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.1654411764705883
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.04, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.007886435331230283, 0)
        }),
        src.createElement(Empty, {
            LayoutOrder = 0
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Image = images.ui.shop.item_catalog_panel_title,
            Size = UDim2.fromScale(0.7586750788643533, 0.17463235294117646)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 5.063157894736842
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                Text = "Tier Upgrade",
                Size = UDim2.fromScale(0.5446985446985447, 0.5789473684210527),
                TextColor3 = ColorUtil.hexColor(16771765),
                Font = Enum.Font.ArialBold,
                Position = UDim2.fromScale(0.5, 0.05263157894736842),
                AnchorPoint = Vector2.new(0.5, 0)
            })
        })
    }
    local v19 = #t7
    local t8 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.3602941176470588)
    }
    local t9 = {}
    local v20 = #t9
    local t10 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.7760252365930599, 0.8520408163265306),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.026813880126182965),
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.3394308943089431, 1),
            Position = UDim2.fromScale(0, 0.5),
            AnchorPoint = Vector2.new(0, 0.5)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("Frame", {
                BackgroundTransparency = 0.85,
                Size = UDim2.fromScale(0.718562874251497, 0.718562874251497),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = ColorUtil.BLACK
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Color = Color3.fromRGB(64, 186, 235)
                })
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ImageTransparency = 0.5,
                Image = v12.image,
                Size = UDim2.fromScale(1, 1),
                Position = UDim2.fromScale(0.02, 0.02),
                ImageColor3 = ColorUtil.BLACK
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                Image = v12.image,
                Size = UDim2.fromScale(1, 1)
            })
        })
    }
    local v21 = #t11
    local t12 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.7032520325203252, 0.718562874251497)
    }
    local t13 = {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            Text = v12.displayName,
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.fromScale(1, 0.2833333333333333),
            TextColor3 = ColorUtil.hexColor(16318462),
            Font = Enum.Font.ArialBold
        })
    }
    local v22 = #t13
    local t14 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t15 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            CellSize = UDim2.fromScale(0.18, 0.9),
            CellPadding = UDim2.fromScale(0.02)
        })
    }
    local v23 = #t15

    for v24, v25 in t1 do
        t15[v23 + v24] = v25
    end

    t13[v22 + 1] = src.createElement("Frame", t14, t15)
    t11[v21 + 1] = src.createElement("Frame", t12, t13)
    t9[v20 + 1] = src.createElement("Frame", t10, t11)
    t7[v19 + 1] = src.createElement("Frame", t8, t9)

    local t16 = {
        LayoutOrder = 3,
        TextWrap = true,
        Text = "",
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.9, 0.4),
        TextSize = v3,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextColor3 = ColorUtil.hexColor(16318462),
        Font = Enum.Font.Arial
    }
    local t17 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            FillDirectionMaxCells = 3,
            CellSize = UDim2.fromScale(1, 0.3),
            CellPadding = UDim2.fromScale(0.5)
        })
    }
    local v26 = #t17

    for v27, v28 in t2 do
        t17[v26 + v27] = v28
    end

    t7[v19 + 2] = src.createElement("TextLabel", t16, t17)

    local t18 = {
        LayoutOrder = 3,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.07352941176470588)
    }
    local t19 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            Padding = UDim.new(0.02050473186119874)
        })
    }
    local v29 = #t19
    local t20 = {
        Size = UDim2.fromScale(0.1719242902208202, 1),
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        TextTransparency = 0.7,
        TextColor3 = ColorUtil.hexColor(16318462),
        Text = "CLOSE",
        TextScaled = true,
        [src.Event.Activated] = function() -- line: 327
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            p1.closeMenu()
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    }
    local t21 = {}
    local v30 = #t21
    local v31 = v5 > 5 and src.createElement(ProgressBar, {
        AcceptZero = true,
        BarColor = ColorUtil.hexColor(5329233),
        BarBackgroundColor = ColorUtil.hexColor(2630435),
        Progress = math.clamp(1 - math.max(v5 - 5, 0) / 10, 0, 1),
        Size = UDim2.fromScale(1, 0.08823529411764706),
        Position = UDim2.fromScale(0.5, 1.02),
        AnchorPoint = Vector2.new(0.5, 0)
    })

    if v31 then
        t21[v30 + 1] = v31
    end

    t19[v29 + 1] = src.createElement("TextButton", t20, t21)

    local v34 = DeviceUtil.isGamepadControls() and src.createElement("ImageLabel", {
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.08990536277602523, 1),
        Image = GamepadUIUtil:getIconForKeycode(Enum.KeyCode.ButtonB)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    if v34 then
        t19[v29 + 2] = v34
    end

    t7[v19 + 3] = src.createElement("Frame", t18, t19)
    t5[v18 + 1] = src.createElement("ImageLabel", t6, t7)
    t3[v17 + 1] = src.createElement(SlideIn, t4, t5)

    return src.createElement("ScreenGui", {}, t3)
end

local v35 = src2.new(src)(v1)

return {
    TierUpgradeNotificationPopup = src3.connect(function(_, p9) -- line: 366
        local t23 = {}

        for v36, v37 in p9 do
            t23[v36] = v37
        end

        return t23
    end)(v35)
}
