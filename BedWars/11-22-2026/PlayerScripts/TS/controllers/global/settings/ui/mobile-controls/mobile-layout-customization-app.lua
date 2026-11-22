-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Action, ButtonComponent, ColorUtil, DarkBackground = out.Action, out.ButtonComponent, out.ColorUtil, out.DarkBackground
local DeviceUtil, Empty, Padding, SliderComponent = out.DeviceUtil, out.Empty, out.Padding, out.SliderComponent
local StringUtil, getDefaultMobileLayoutDefinition = out.StringUtil, out.getDefaultMobileLayoutDefinition
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MobileLayoutDefinitionConverter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mobile", "mobile-layout-definition-converter").MobileLayoutDefinitionConverter
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local DragWindow = RuntimeLib.import(script, script.Parent, "drag-window").DragWindow
local v1 = RuntimeLib.import(script, script.Parent, "mobile-layout-customization-plane")
local ButtonUpdateStartSignal, MobileLayoutCustomizationPlane = v1.ButtonUpdateStartSignal, v1.MobileLayoutCustomizationPlane
local MobileLayoutUtil = RuntimeLib.import(script, script.Parent, "mobile-layout-util").MobileLayoutUtil
local t1 = {
    "SwordSwing",
    "Sprint",
    "Jump",
    "Ping",
    "MoveMountDown",
    "MoveMountUp",
    "AutoBridge",
    "Interact",
    "BlockBreak",
    "Consume",
    "FireProjectile",
    "DropItem"
}
local t2 = {
    "KitPrimary",
    "KitSecondary",
    "KitTertiary",
    "ItemPrimary",
    "ItemSecondary",
    "MiscPrimary",
    "MiscSecondary",
    "Recall"
}
local getLayoutEntries, extractButtonLayouts, resetButtonPositions

local function v2(_, p2) -- line: 32
    -- upvalues: Flamework (copy), MapUtil (copy), ButtonComponent (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), Padding (copy), SliderComponent (copy), StringUtil (copy), Maid (copy), src (copy), BedwarsImageId (copy), MobileLayoutDefinitionConverter (copy), default (copy), Theme (copy), DragWindow (copy), ButtonUpdateStartSignal (copy), MobileLayoutCustomizationPlane (copy), MobileLayoutUtil (copy), t1 (copy), t2 (copy), getLayoutEntries (ref), extractButtonLayouts (ref), resetButtonPositions (ref)
    local useState, useValue, useEffect = p2.useState, p2.useValue, p2.useEffect
    local v3, v4 = useState(nil)
    local v5 = useState(src.createRef())
    local v6 = useState(src.createRef())
    local v7 = useValue(Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController").mobileLayoutDefinition)
    local v8 = getLayoutEntries(v7.value, t2)
    local v9 = getLayoutEntries(v7.value, t1)
    local t3 = {}

    for _, v10 in v8 do
        t3[v10[1]] = v10[2]
    end

    local v11 = useValue(t3)
    local t4 = {}

    for _, v12 in v9 do
        t4[v12[1]] = v12[2]
    end

    local v13 = useValue(t4)
    local ButtonMaxSize = MobileLayoutUtil.ButtonMaxSize

    local function v14(p3) -- line: 54
        -- upvalues: v4 (copy)
        v4(p3)
    end

    local function v15(p4, p5) -- line: 57
        -- upvalues: StringUtil (copy)
        return "Position\n" .. StringUtil.roundNumber(p4, 1) .. ", " .. StringUtil.roundNumber(p5, 1)
    end

    local v16 = useValue({})
    local v17 = useValue({})
    local v18, v19 = useState(false)
    local v20, v21 = useState(false)
    local v22 = useValue({})

    useEffect(function() -- line: 69
        -- upvalues: v11 (copy), v13 (copy), v16 (copy), v17 (copy), v19 (copy), v21 (copy), v22 (copy), Maid (copy), ButtonUpdateStartSignal (copy)
        local v23 = Maid.new()

        for v24, v25 in v11.value do
            v22.value[v24] = {
                size = v25.size,
                position = v25.position
            }
        end

        for v26, v27 in v13.value do
            v22.value[v26] = {
                size = v27.size,
                position = v27.position
            }
        end

        v23:GiveTask(ButtonUpdateStartSignal:Connect(function(p6) -- line: 97
            -- upvalues: v16 (copy), v17 (copy), v19 (copy), v21 (copy)
            if not p6 then
                return nil
            end

            table.insert(v16.value, {
                {
                    ref = p6,
                    size = p6.Size,
                    position = p6.Position
                }
            })
            v19(true)
            table.clear(v17.value)
            v21(false)
        end))

        return function() -- line: 114
            -- upvalues: v23 (copy)
            v23:DoCleaning()
        end
    end, {})

    local t6 = {
        DisplayOrder = 100,
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ScreenInsets = "DeviceSafeInsets"
    }
    local t7 = {
        src.createElement(DarkBackground, {
            AppId = "MobileCustomizationApp"
        })
    }
    local _ = #t7
    local t8 = {
        DisplayOrder = 120,
        ResetOnSpawn = false
    }
    local t9 = {}
    local v28 = #t9
    local t10 = {
        WindowFrameProps = {
            ZIndex = 100,
            Size = UDim2.fromScale(0.3, 0.7)
        }
    }
    local t11 = {
        src.createElement(Padding, {
            Padding = UDim.new(0.04, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Bottom",
            Padding = UDim.new(0.03, 0)
        })
    }
    local v29 = #t11
    local t12 = {
        TextScaled = true,
        BackgroundTransparency = 1,
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.fromScale(1, 0.05),
        TextColor3 = ColorUtil.WHITE
    }
    local v30 = if v3 == nil then v3 else string.split(v3.Name, "-")[2]

    t12.Text = "Selected: <b>" .. tostring(if v30 ~= nil then v30 elseif v3 == nil then v3 else v3.Name) .. "</b>"
    t12.RichText = true
    t12.ZIndex = 100
    t11[v29 + 1] = src.createElement("TextLabel", t12)

    local t13 = {
        LayoutOrder = 1,
        ZIndex = 100,
        Size = UDim2.fromScale(1, 0.175)
    }
    local t14 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Bottom",
            Padding = UDim.new(0.1, 0)
        })
    }
    local v32 = #t14
    local t15 = {
        TextScaled = true,
        BackgroundTransparency = 1,
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.fromScale(1, 0.3),
        TextColor3 = ColorUtil.WHITE
    }
    local v33 = if v3 == nil then v3 else v3.AbsoluteSize.X

    if v33 == nil then
        v33 = 0
    end

    if v3 ~= nil then
        local _ = v3.AbsoluteSize.Y
    end

    t15.Text = "Scale: " .. StringUtil.roundNumber(v33 / ButtonMaxSize * 100, 1) .. "%"
    t15.ZIndex = 100
    t15[src.Ref] = v5
    t14[v32 + 1] = src.createElement("TextLabel", t15)
    t14[v32 + 2] = src.createElement(SliderComponent, {
        Max = 1,
        StepSize = 0.01,
        ZIndex = 110,
        Position = UDim2.fromScale(0, 0.3),
        Size = UDim2.fromScale(0.8, 0.35),
        InitialValue = if v3 then v3.AbsoluteSize.X / ButtonMaxSize else 0.5,
        Min = MobileLayoutUtil.ButtonMinSize / MobileLayoutUtil.ButtonMaxSize,
        ThemeColor = ColorUtil.WHITE,
        BarColor = Color3.fromRGB(43, 43, 43),
        OnChange = function(p7) -- OnChange | line: 230
            -- upvalues: v3 (copy), v5 (copy), ButtonMaxSize (copy), StringUtil (copy)
            if not v3 then
                return
            end

            v3.Size = UDim2.new(0, ButtonMaxSize * p7, 0, ButtonMaxSize * p7)

            local v35 = v5:getValue()

            if not v35 then
                return
            end

            local X, _ = v3.AbsoluteSize.X, v3.AbsoluteSize.Y

            v35.Text = "Scale: " .. StringUtil.roundNumber(X / ButtonMaxSize * 100, 1) .. "%"
        end
    })
    t11.SizeSlider = src.createElement(Empty, t13, t14)

    local t17 = {
        LayoutOrder = 2,
        ZIndex = 100,
        Size = UDim2.fromScale(1, 0.45)
    }
    local t18 = {}
    local v36 = #t18
    local t19 = {
        TextScaled = true,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.49),
        Size = UDim2.fromScale(0.45, 0.3),
        TextColor3 = ColorUtil.WHITE
    }
    local v37 = if v3 == nil then v3 else v3.AbsolutePosition.X

    if v37 == nil then
        v37 = 0
    end

    local v38 = if v3 == nil then v3 else v3.AbsolutePosition.Y

    if v38 == nil then
        v38 = 0
    end

    t19.Text = "Position\n" .. StringUtil.roundNumber(v37, 1) .. ", " .. StringUtil.roundNumber(v38, 1)
    t19.ZIndex = 100
    t19[src.Ref] = v6
    t18[v36 + 1] = src.createElement("TextLabel", t19)
    t18.LeftArrow = src.createElement(ButtonComponent, {
        BackgroundTransparency = 0.3,
        ZIndex = 100,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromScale(0.325, 0.325),
        BackgroundColor3 = ColorUtil.BLACK,
        OnClick = function() -- OnClick | line: 283
            -- upvalues: v3 (copy), v6 (copy), Flamework (copy), StringUtil (copy)
            local v39

            if v3 then
                v3.Position = v3.Position + UDim2.fromOffset(-1, 0)
                v39 = v6:getValue()
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "Tap on a button first"
                })
            end

            if (not v3 or v39) and v3 then
                local X, Y = v3.AbsolutePosition.X, v3.AbsolutePosition.Y

                v39.Text = "Position\n" .. StringUtil.roundNumber(X, 1) .. ", " .. StringUtil.roundNumber(Y, 1)
            end
        end
    }, {
        src.createElement(Padding, {
            Padding = UDim.new(0.1, 0)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 100,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.7, 0.7),
            Image = BedwarsImageId.ARROW_LEFT
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t18.TopArrow = src.createElement(ButtonComponent, {
        BackgroundTransparency = 0.3,
        Rotation = 90,
        ZIndex = 100,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0),
        Size = UDim2.fromScale(0.325, 0.325),
        BackgroundColor3 = ColorUtil.BLACK,
        OnClick = function() -- OnClick | line: 323
            -- upvalues: v3 (copy), v6 (copy), Flamework (copy), StringUtil (copy)
            local v41

            if v3 then
                v3.Position = v3.Position + UDim2.fromOffset(0, -1)
                v41 = v6:getValue()
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "Tap on a button first"
                })
            end

            if (not v3 or v41) and v3 then
                local X, Y = v3.AbsolutePosition.X, v3.AbsolutePosition.Y

                v41.Text = "Position\n" .. StringUtil.roundNumber(X, 1) .. ", " .. StringUtil.roundNumber(Y, 1)
            end
        end
    }, {
        src.createElement(Padding, {
            Padding = UDim.new(0.1, 0)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 100,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.7, 0.7),
            Image = BedwarsImageId.ARROW_LEFT
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t18.RightArrow = src.createElement(ButtonComponent, {
        BackgroundTransparency = 0.3,
        Rotation = 180,
        ZIndex = 100,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        Size = UDim2.fromScale(0.325, 0.325),
        BackgroundColor3 = ColorUtil.BLACK,
        OnClick = function() -- OnClick | line: 363
            -- upvalues: v3 (copy), v6 (copy), Flamework (copy), StringUtil (copy)
            local v43

            if v3 then
                v3.Position = v3.Position + UDim2.fromOffset(1, 0)
                v43 = v6:getValue()
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "Tap on a button first"
                })
            end

            if (not v3 or v43) and v3 then
                local X, Y = v3.AbsolutePosition.X, v3.AbsolutePosition.Y

                v43.Text = "Position\n" .. StringUtil.roundNumber(X, 1) .. ", " .. StringUtil.roundNumber(Y, 1)
            end
        end
    }, {
        src.createElement(Padding, {
            Padding = UDim.new(0.1, 0)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 100,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.7, 0.7),
            Image = BedwarsImageId.ARROW_LEFT
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t18.BottomArrow = src.createElement(ButtonComponent, {
        BackgroundTransparency = 0.3,
        Rotation = 270,
        ZIndex = 100,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        Size = UDim2.fromScale(0.325, 0.325),
        BackgroundColor3 = ColorUtil.BLACK,
        OnClick = function() -- OnClick | line: 403
            -- upvalues: v3 (copy), v6 (copy), Flamework (copy), StringUtil (copy)
            local v45

            if v3 then
                v3.Position = v3.Position + UDim2.fromOffset(0, 1)
                v45 = v6:getValue()
            else
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = "Tap on a button first"
                })
            end

            if (not v3 or v45) and v3 then
                local X, Y = v3.AbsolutePosition.X, v3.AbsolutePosition.Y

                v45.Text = "Position\n" .. StringUtil.roundNumber(X, 1) .. ", " .. StringUtil.roundNumber(Y, 1)
            end
        end
    }, {
        src.createElement(Padding, {
            Padding = UDim.new(0.1, 0)
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ZIndex = 100,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.7, 0.7),
            Image = BedwarsImageId.ARROW_LEFT
        }),
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })
    t11.ArrowKeys = src.createElement(Empty, t17, t18)
    t11.UndoRedoButtons = src.createElement(Empty, {
        ZIndex = 100,
        LayoutOrder = 3,
        Size = UDim2.fromScale(1, 0.1)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            VerticalAlignment = "Bottom",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement(ButtonComponent, {
            Text = "Undo",
            LayoutOrder = 3,
            ZIndex = 100,
            OnClick = function() -- OnClick | line: 450
                -- upvalues: v16 (copy), v17 (copy), v19 (copy), v21 (copy)
                local value = v16.value
                local v48 = #value
                local v49 = value[v48]

                value[v48] = nil

                if not v49 then
                    return
                end

                local t26 = {}

                for v50, v51 in v49 do
                    local _ = v50 - 1
                    local ref = v51.ref

                    if ref then
                        table.insert(t26, {
                            ref = v51.ref,
                            size = ref.Size,
                            position = ref.Position
                        })
                        ref.Position = v51.position
                        ref.Size = v51.size
                    end
                end

                table.insert(v17.value, t26)
                v21(true)
                v19(#v16.value ~= 0)
            end,
            BackgroundColor3 = Theme.backgroundSecondary,
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromScale(0.15, 1),
            Disabled = not v18
        }, {
            src.createElement("UISizeConstraint", {
                MinSize = Vector2.new(40, 20),
                MaxSize = Vector2.new(120, 50)
            })
        }),
        src.createElement(ButtonComponent, {
            Text = "Redo",
            LayoutOrder = 4,
            ZIndex = 100,
            OnClick = function() -- OnClick | line: 495
                -- upvalues: v16 (copy), v17 (copy), v19 (copy), v21 (copy)
                local value = v17.value
                local v53 = #value
                local v54 = value[v53]

                value[v53] = nil

                if not v54 then
                    return
                end

                local t29 = {}

                for v55, v56 in v54 do
                    local _ = v55 - 1
                    local ref = v56.ref

                    if ref then
                        table.insert(t29, {
                            ref = v56.ref,
                            size = ref.Size,
                            position = ref.Position
                        })
                        ref.Position = v56.position
                        ref.Size = v56.size
                    end
                end

                table.insert(v16.value, t29)
                v19(true)
                v21(#v17.value ~= 0)
            end,
            BackgroundColor3 = Theme.backgroundSecondary,
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromScale(0.15, 1),
            Disabled = not v20
        }, {
            src.createElement("UISizeConstraint", {
                MinSize = Vector2.new(40, 20),
                MaxSize = Vector2.new(120, 50)
            })
        })
    })
    t11.ActionButtons = src.createElement(Empty, {
        ZIndex = 100,
        LayoutOrder = 4,
        Size = UDim2.fromScale(1, 0.12)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            VerticalAlignment = "Bottom",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0.03, 0)
        }),
        src.createElement(ButtonComponent, {
            Text = "Save",
            TextScaled = true,
            LayoutOrder = 1,
            ZIndex = 100,
            OnClick = function() -- OnClick | line: 554
                -- upvalues: v11 (copy), v13 (copy), Flamework (copy), MobileLayoutDefinitionConverter (copy), default (copy), extractButtonLayouts (ref)
                local v58 = extractButtonLayouts(v11.value)
                local v59 = extractButtonLayouts(v13.value)
                local t33 = {}
                local v60 = #t33
                local v61 = #v58

                table.move(v58, 1, v61, v60 + 1, t33)

                local v62 = v60 + v61

                table.move(v59, 1, #v59, v62 + 1, t33)

                local v63 = MobileLayoutDefinitionConverter.fromMobileButtonLayouts(t33)

                Flamework.resolveDependency("@easy-games/game-core:client/controllers/mobile-layout/mobile-layout-controller@MobileLayoutController"):registerMoblileLayoutDefinition(v63)
                default.Client:Get("UpdateCustomMobileLayout"):SendToServer({
                    mobileLayoutDefinition = v63
                })
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "Saved mobile controls"
                })
            end,
            BackgroundColor3 = Theme.backgroundSuccess,
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromScale(0.3, 1)
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = DeviceUtil.isSmallScreen() and 16 or 20
            }),
            src.createElement("UISizeConstraint", {
                MinSize = Vector2.new(60, 20),
                MaxSize = Vector2.new(120, 50)
            })
        }),
        src.createElement(ButtonComponent, {
            Text = "Reset",
            TextScaled = true,
            LayoutOrder = 2,
            ZIndex = 100,
            OnClick = function() -- OnClick | line: 590
                -- upvalues: v11 (copy), v13 (copy), v16 (copy), v17 (copy), v19 (copy), v21 (copy), Flamework (copy), MapUtil (copy), resetButtonPositions (ref)
                local t36 = {}
                local t37 = {}
                local v65 = #t37
                local v66 = MapUtil.keys(v11.value)
                local v67 = #v66

                table.move(v66, 1, v67, v65 + 1, t37)

                local v68 = v65 + v67
                local v69 = MapUtil.keys(v13.value)

                table.move(v69, 1, #v69, v68 + 1, t37)

                for v70, v71 in t37 do
                    local _ = v70 - 1
                    local v72 = v71:getValue()

                    if v72 then
                        table.insert(t36, {
                            ref = v72,
                            size = v72.Size,
                            position = v72.Position
                        })
                    end
                end

                table.insert(v16.value, t36)
                v19(true)
                resetButtonPositions(v11.value)
                resetButtonPositions(v13.value)
                table.clear(v17.value)
                v21(false)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendInfoNotification({
                    message = "Reset mobile controls"
                })
            end,
            BackgroundColor3 = Theme.backgroundError,
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromScale(0.3, 1)
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = DeviceUtil.isSmallScreen() and 16 or 20
            }),
            src.createElement("UISizeConstraint", {
                MinSize = Vector2.new(60, 20),
                MaxSize = Vector2.new(120, 50)
            })
        }),
        src.createElement(ButtonComponent, {
            Text = "Close",
            TextScaled = true,
            LayoutOrder = 6,
            ZIndex = 100,
            OnClick = function() -- OnClick | line: 641
                -- upvalues: Flamework (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("MobileCustomizationApp")
            end,
            BackgroundColor3 = Theme.backgroundSecondary,
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromScale(0.3, 1)
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = DeviceUtil.isSmallScreen() and 16 or 20
            }),
            src.createElement("UISizeConstraint", {
                MinSize = Vector2.new(40, 20),
                MaxSize = Vector2.new(120, 50)
            })
        })
    })
    t9[v28 + 1] = src.createElement(DragWindow, t10, t11)
    t7.DragWindowScreenGui = src.createElement("ScreenGui", t8, t9)
    t7.MobileLayoutCustomizationPlane = src.createElement("ScreenGui", {
        DisplayOrder = 110,
        ResetOnSpawn = false
    }, {
        src.createElement(MobileLayoutCustomizationPlane, {
            currentlySelected = v3,
            setCurrentlySelected = v14,
            imageButtons = v13.value,
            textButtons = v11.value
        })
    })

    return src.createFragment({
        MobileLayoutCustomization = src.createElement("ScreenGui", t6, t7)
    })
end

function getLayoutEntries(p8, p9) -- line: 676
    -- upvalues: Action (copy), src (copy)
    local AllMobileActions = Action.AllMobileActions
    local t42 = {}
    local n1 = 0

    for v74, v75 in AllMobileActions do
        local _ = v74 - 1

        if (p8[v75] ~= nil and table.find(p9, v75) ~= nil) == true then
            n1 += 1
            t42[n1] = v75
        end
    end

    local function v76(p10) -- line: 697
        -- upvalues: p8 (copy), src (copy)
        local v77 = src.createRef()
        local t43 = {
            buttonType = p10
        }

        for v78, v79 in p8[p10] do
            t43[v78] = v79
        end

        return { v77, t43 }
    end

    local v80 = table.create(#t42)

    for v81, v82 in t42 do
        v80[v81] = v76(v82, v81 - 1, t42)
    end

    return v80
end

function resetButtonPositions(p11) -- line: 715
    -- upvalues: getDefaultMobileLayoutDefinition (copy)
    local v83 = getDefaultMobileLayoutDefinition()

    for v84, v85 in p11 do
        local v86 = v84:getValue()
        local v87 = v83[v85.buttonType]

        if v86 and v87 then
            v86.Size = v87.size
            v86.Position = v87.position
        end
    end

    return nil
end

function extractButtonLayouts(p12) -- line: 731
    -- upvalues: MapUtil (copy)
    local v88 = MapUtil.entries(p12)

    local function v89(p13) -- line: 733
        local v90 = p13[1]

        return {
            buttonType = p13[2].buttonType,
            size = v90:getValue().Size,
            position = v90:getValue().Position
        }
    end

    local v91 = table.create(#v88)

    for v92, v93 in v88 do
        local _ = v92 - 1
        local v94 = v93[1]

        v91[v92] = {
            buttonType = v93[2].buttonType,
            size = v94:getValue().Size,
            position = v94:getValue().Position
        }
    end

    return v91
end

local v95 = src2.new(src)(v2)

return {
    MobileLayoutCustomizationApp = src3.connect(function(_, p15) -- line: 751
        local t44 = {}

        for v96, v97 in p15 do
            t44[v96] = v97
        end

        return t44
    end)(v95)
}
