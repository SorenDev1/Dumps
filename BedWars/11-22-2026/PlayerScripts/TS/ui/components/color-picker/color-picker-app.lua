-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, DarkBackground, DeviceUtil = out.ButtonComponent, out.ColorUtil, out.DarkBackground, out.DeviceUtil
local Empty, ScaleComponent, SlideIn, WidgetComponent = out.Empty, out.ScaleComponent, out.SlideIn, out.WidgetComponent
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function tryColor3FromHexString(p1) -- line: 19
    local v1 = string.gsub(p1, "%s", "")

    if v1 ~= "" then
        local v2 = if string.sub(v1, 1, 1) == "#" then string.sub(v1, 2) else v1
        local v3 = #v2

        if v3 ~= 3 and v3 ~= 6 then
            return nil
        end

        if #string.gsub(v2, "[^0-9A-Fa-f]", "") == v3 then
            return Color3.fromHex(v1)
        end
    end

    return nil
end

local function normalizeHexInput(p2) -- line: 38
    local v4 = string.gsub(p2, "[^#0-9A-Fa-f]", "")
    local v5 = string.upper((string.gsub(v4, "#", "")))

    if #v5 > 6 then
        v5 = string.sub(v5, 1, 6)
    end

    return "#" .. v5
end

local function setWheelIndicatorFromHueSat(p3, p4, p5, p6) -- line: 44
    local X, Y = p3.AbsoluteSize.X, p3.AbsoluteSize.Y

    if X == 0 or Y == 0 then
        return nil
    end

    local v6 = p3.AbsoluteSize.X / 2
    local v7 = math.clamp(p5, 0, 1)
    local v8 = math.clamp(p6, 0, 1)
    local v9 = v7 * 3.141592653589793 * 2
    local v10 = v8 * v6
    local v11 = -1 * v10 * math.cos(v9)
    local v12 = v10 * math.sin(v9)

    p4.Position = UDim2.fromScale(0.5 + v11 / X, 0.5 + v12 / Y)
end

local function v13(p7, p8) -- line: 60
    -- upvalues: ButtonComponent (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), ScaleComponent (copy), SlideIn (copy), WidgetComponent (copy), Maid (copy), src (copy), UserInputService (copy), Theme (copy), images (copy), tryColor3FromHexString (copy), normalizeHexInput (copy), setWheelIndicatorFromHueSat (copy)
    local useEffect, useMemo, useState = p8.useEffect, p8.useMemo, p8.useState
    local v14 = useMemo(function() -- line: 64
        -- upvalues: p7 (copy)
        return p7.Color or Color3.fromRGB(255, 255, 255)
    end, { p7.Color })
    local v15, v16, v17 = useMemo(function() -- line: 67
        -- upvalues: v14 (copy)
        return Color3.toHSV(v14)
    end, { v14 })
    local v18, v19 = useState(function() -- line: 70
        -- upvalues: v14 (copy)
        return (math.round(v14.R * 255))
    end)
    local v21, v22 = useState(function() -- line: 73
        -- upvalues: v14 (copy)
        return (math.round(v14.G * 255))
    end)
    local v24, v25 = useState(function() -- line: 76
        -- upvalues: v14 (copy)
        return (math.round(v14.B * 255))
    end)
    local v27, v28 = useState(false)
    local v29, v30 = useState(function() -- line: 80
        -- upvalues: v14 (copy)
        return "#" .. string.upper(Color3.fromRGB(math.round(v14.R * 255), math.round(v14.G * 255), (math.round(v14.B * 255))):ToHex())
    end)
    local v36 = useMemo(function() -- line: 83
        return {
            current = false
        }
    end, {})
    local v37 = useMemo(function() -- line: 88
        return { "R", "G", "B" }
    end, {})
    local v38 = useMemo(function() -- line: 91
        return {
            current = nil
        }
    end, {})
    local v39 = useMemo(function() -- line: 96
        -- upvalues: v15 (copy), v16 (copy), v17 (copy)
        return {
            current = {
                h = v15,
                s = v16,
                v = v17
            }
        }
    end, { v15, v16, v17 })
    local v40 = useMemo(function() -- line: 105
        -- upvalues: p7 (copy)
        return {
            current = p7.OnUpdateColor
        }
    end, {})

    v40.current = p7.OnUpdateColor

    local v41 = useMemo(function() -- line: 111
        return {
            current = false
        }
    end, {})
    local v42 = src.createRef()
    local v43 = src.createRef()
    local v44 = src.createRef()
    local v45 = src.createRef()
    local v46 = src.createRef()
    local v47 = src.createRef()
    local v48 = src.createRef()

    useEffect(function() -- line: 123
        -- upvalues: v19 (copy), v22 (copy), v25 (copy), v38 (copy), v39 (copy), v40 (copy), v41 (copy), v42 (copy), v43 (copy), v44 (copy), v45 (copy), v46 (copy), v47 (copy), v48 (copy), ColorUtil (copy), Maid (copy), UserInputService (copy), setWheelIndicatorFromHueSat (copy)
        local v49 = v42:getValue()
        local v50 = v43:getValue()
        local v51 = v44:getValue()
        local v52 = v45:getValue()
        local v53 = v46:getValue()
        local v54 = v47:getValue()
        local v55 = v48:getValue()

        if not (v49 and v50 and v51 and v52 and v53 and v54 and v55) then
            return nil
        end

        local v56 = Maid.new()
        local v57 = false
        local v58 = false

        local function v59() -- line: 137
            -- upvalues: v49 (copy), v50 (copy), v52 (copy), v53 (copy), v54 (copy), v55 (copy), v19 (copy), v22 (copy), v25 (copy), v39 (copy), v40 (copy), v41 (copy), ColorUtil (copy), setWheelIndicatorFromHueSat (copy)
            v41.current = true

            local current = v39.current
            local h, s, v = current.h, current.s, current.v
            local v60 = Color3.fromHSV(math.clamp(h, 0, 1), math.clamp(s, 0, 1), (math.clamp(v, 0, 1)))
            local v61 = Color3.fromHSV(math.clamp(h, 0, 1), math.clamp(s, 0, 1), 1)
            local current2 = v40.current

            if current2 ~= nil then
                current2(v60)
            end

            v54.BackgroundColor3 = v60
            v55.Color = ColorUtil.darken(v60, 0.5)
            v53.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, v61),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
            })
            setWheelIndicatorFromHueSat(v49, v50, h, s)
            v52.Position = UDim2.fromScale(0.5, 1 - v)
            v19((math.clamp(math.round(v60.R * 255), 0, 255)))
            v22((math.clamp(math.round(v60.G * 255), 0, 255)))
            v25((math.clamp(math.round(v60.B * 255), 0, 255)))
            task.defer(function() -- line: 157
                -- upvalues: v41 (copy)
                v41.current = false
            end)
        end

        v38.current = function(p9, p10, p11) -- line: 161
            -- upvalues: v49 (copy), v50 (copy), v52 (copy), v53 (copy), v54 (copy), v55 (copy), v19 (copy), v22 (copy), v25 (copy), v39 (copy), v40 (copy), v41 (copy), ColorUtil (copy), setWheelIndicatorFromHueSat (copy)
            if v41.current then
                return nil
            end

            local v71 = Color3.fromHSV(math.clamp(v39.current.h, 0, 1), math.clamp(v39.current.s, 0, 1), (math.clamp(v39.current.v, 0, 1)))
            local v73 = math.round(v71.R * 255)
            local v75 = math.round(v71.G * 255)
            local v77 = math.round(v71.B * 255)

            if p9 == v73 and p10 == v75 and p11 == v77 then
                return nil
            end

            local v78 = Color3.fromRGB(p9, p10, p11)
            local v79, v80, v81 = Color3.toHSV(v78)

            v39.current.h = math.clamp(v79, 0, 1)
            v39.current.s = math.clamp(v80, 0, 1)
            v39.current.v = math.clamp(v81, 0, 1)
            setWheelIndicatorFromHueSat(v49, v50, v79, v80)
            v52.Position = UDim2.fromScale(0.5, 1 - v81)

            local v82 = Color3.fromHSV(math.clamp(v79, 0, 1), math.clamp(v80, 0, 1), 1)

            v53.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, v82),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
            })

            local current = v40.current

            if current ~= nil then
                current(v78)
            end

            v54.BackgroundColor3 = v78
            v55.Color = ColorUtil.darken(v78, 0.5)
            v19(p9)
            v22(p10)
            v25(p11)
        end

        local function v83(p12) -- line: 200
            -- upvalues: v49 (copy), v50 (copy), v59 (copy), v39 (copy)
            local v84 = p12 - (v49.AbsolutePosition + v49.AbsoluteSize / 2)
            local v85 = v49.AbsoluteSize.X / 2

            if v85 < v84.Magnitude then
                v84 = v84.Unit * v85
            end

            local v86 = v84.Magnitude / v85
            local v87 = Vector2.new(-1 * v84.X, v84.Y)
            local v88 = math.atan2(v87.Y, v87.X)

            if v88 < 0 then
                v88 += 6.283185307179586
            end

            local v90 = math.clamp(v88 / 6.283185307179586, 0, 1)
            local v91 = math.clamp(v86, 0, 1)

            v39.current.h = v90
            v39.current.s = v91

            local X2, Y2 = v49.AbsoluteSize.X, v49.AbsoluteSize.Y

            if X2 ~= 0 and Y2 ~= 0 then
                v50.Position = UDim2.fromScale(0.5 + v84.X / X2, 0.5 + v84.Y / Y2)
            end

            v59()
        end

        local function v92(p13) -- line: 226
            return Vector2.new(p13.Position.X, p13.Position.Y)
        end

        local function v93(p14, p15) -- line: 229
            local AbsolutePosition, AbsoluteSize = p14.AbsolutePosition, p14.AbsoluteSize

            if AbsoluteSize.X == 0 or AbsoluteSize.Y == 0 then
                return false
            end

            if p15.X >= AbsolutePosition.X and p15.X <= AbsolutePosition.X + AbsoluteSize.X and p15.Y >= AbsolutePosition.Y then
                return p15.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end

            return false
        end

        v56:GiveTask(UserInputService.InputBegan:Connect(function(p16) -- line: 237
            -- upvalues: v49 (copy), v51 (copy), v52 (copy), v57 (ref), v58 (ref), v59 (copy), v83 (copy), v39 (copy)
            if p16.UserInputType ~= Enum.UserInputType.MouseButton1 and p16.UserInputType ~= Enum.UserInputType.Touch then
                return nil
            end

            local v94 = Vector2.new(p16.Position.X, p16.Position.Y)
            local AbsolutePosition, AbsoluteSize = v49.AbsolutePosition, v49.AbsoluteSize

            if AbsoluteSize.X ~= 0 and AbsoluteSize.Y ~= 0 and v94.X >= AbsolutePosition.X and v94.X <= AbsolutePosition.X + AbsoluteSize.X and v94.Y >= AbsolutePosition.Y and v94.Y <= AbsolutePosition.Y + AbsoluteSize.Y then
                v57 = true
                v83(v94)
            else
                local AbsolutePosition, AbsoluteSize = v51.AbsolutePosition, v51.AbsoluteSize

                if AbsoluteSize.X ~= 0 and AbsoluteSize.Y ~= 0 and v94.X >= AbsolutePosition.X and v94.X <= AbsolutePosition.X + AbsoluteSize.X and v94.Y >= AbsolutePosition.Y and v94.Y <= AbsolutePosition.Y + AbsoluteSize.Y then
                    v58 = true

                    local v96 = math.clamp((v94.Y - v51.AbsolutePosition.Y) / v51.AbsoluteSize.Y, 0, 1)

                    v39.current.v = math.clamp(1 - v96, 0, 1)
                    v52.Position = UDim2.fromScale(0.5, v96)
                    v59()
                end
            end
        end))
        v56:GiveTask(UserInputService.InputEnded:Connect(function(p17) -- line: 250
            -- upvalues: v57 (ref), v58 (ref)
            if p17.UserInputType ~= Enum.UserInputType.MouseButton1 and p17.UserInputType ~= Enum.UserInputType.Touch then
                return nil
            end

            v57 = false
            v58 = false
        end))
        v56:GiveTask(UserInputService.InputChanged:Connect(function(p18) -- line: 257
            -- upvalues: v51 (copy), v52 (copy), v57 (ref), v58 (ref), v59 (copy), v83 (copy), v39 (copy)
            if not (v57 or v58) or p18.UserInputType ~= Enum.UserInputType.MouseMovement and p18.UserInputType ~= Enum.UserInputType.Touch then
                return nil
            end

            if v57 then
                v83(Vector2.new(p18.Position.X, p18.Position.Y))
            end

            if not v58 then
                return
            end

            local v99 = math.clamp((p18.Position.Y - v51.AbsolutePosition.Y) / v51.AbsoluteSize.Y, 0, 1)

            v39.current.v = math.clamp(1 - v99, 0, 1)
            v52.Position = UDim2.fromScale(0.5, v99)
            v59()
        end))
        v59()

        return function() -- line: 272
            -- upvalues: v56 (copy), v38 (copy)
            v38.current = nil
            v56:DoCleaning()
        end
    end, {})

    local v103 = Color3.fromHSV(math.clamp(v39.current.h, 0, 1), math.clamp(v39.current.s, 0, 1), (math.clamp(v39.current.v, 0, 1)))
    local v104 = useMemo(function() -- line: 278
        -- upvalues: v18 (copy), v21 (copy), v24 (copy)
        return "#" .. string.upper(Color3.fromRGB(v18, v21, v24):ToHex())
    end, { v18, v21, v24 })
    local t1 = {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {
        src.createElement(DarkBackground, {
            BackgroundTransparency = 0.4,
            AppId = p7.AppId
        })
    }
    local v105 = #t2
    local t3 = {}
    local v106 = #t3
    local t4 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset((p7.Children and 2 or 1) * 350, 400)
    }
    local t6 = {
        src.createElement(ScaleComponent, {
            PowerRelationshipPastMaximum = 0.6,
            MaximumSize = Vector2.new((p7.Children and 2 or 1) * 350, 400),
            ScreenPadding = Vector2.new(12, 12)
        })
    }
    local v107 = #t6
    local t7 = {
        Title = "Color Picker",
        AppId = p7.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = function() -- OnClose | line: 314
            -- upvalues: p7 (copy)
            local OnClose = p7.OnClose

            if OnClose ~= nil then
                OnClose = OnClose()
            end

            return OnClose
        end
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center
        })
    }
    local v108 = #t8
    local v109 = p7.Children and src.createElement(Empty, {
        Size = UDim2.fromScale(0.5, 1)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        p7.Children
    })

    if v109 then
        t8[v108 + 1] = v109
    end

    local v110 = #t8
    local t9 = {
        Size = UDim2.fromScale(p7.Children and 0.5 or 1, 1)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.05, 0)
        }),
        ColorPickerContainer = src.createElement(Empty, {
            Size = UDim2.new(1, 0, 0, 250)
        }, {
            ColorWheelContainer = src.createElement(Empty, {
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 16),
                    SortOrder = Enum.SortOrder.LayoutOrder
                }),
                ColorWheel = src.createElement("ImageButton", {
                    [src.Ref] = v42,
                    Size = UDim2.fromOffset(250, 250),
                    BackgroundTransparency = 1,
                    Image = images.ui.common.color_picker_preview,
                    LayoutOrder = 1
                }, {
                    src.createElement("Frame", {
                        [src.Ref] = v43,
                        Size = UDim2.new(0, 10, 0, 10),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(1, 0)
                        }),
                        src.createElement("UIStroke", {
                            Thickness = 2,
                            Color = ColorUtil.BLACK
                        })
                    })
                }),
                Slider = src.createElement("ImageButton", {
                    [src.Ref] = v44,
                    Size = UDim2.new(0, 20, 0, 250),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel = 0,
                    LayoutOrder = 2
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0.25, 0)
                    }),
                    src.createElement("UIGradient", {
                        [src.Ref] = v46,
                        Rotation = 90,
                        Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.fromHSV(math.clamp(v15, 0, 1), math.clamp(v16, 0, 1), 1)),
                            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
                        })
                    }),
                    src.createElement("Frame", {
                        [src.Ref] = v45,
                        Size = UDim2.new(1, 10, 0, 10),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        BackgroundColor3 = ColorUtil.WHITE
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(0.5, 0)
                        }),
                        src.createElement("UIStroke", {
                            Thickness = 2,
                            Color = ColorUtil.BLACK
                        })
                    })
                })
            })
        })
    }
    local _ = #t10
    local t15 = {
        Size = UDim2.new(1, 0, 0, 80)
    }
    local t16 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 16)
        }),
        PreviewContainerInner = src.createElement(Empty, {
            Size = UDim2.new(1, 0, 0, 28)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 16),
                SortOrder = Enum.SortOrder.LayoutOrder
            }),
            SelectButtonContainer = src.createElement(Empty, {
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.8, 1)
            }, {
                src.createElement(ButtonComponent, {
                    Text = "Select Color",
                    Size = UDim2.fromScale(1, 1),
                    OnClick = function() -- OnClick | line: 454
                        -- upvalues: p7 (copy), v39 (copy)
                        local OnSelect = p7.OnSelect

                        if OnSelect == nil then
                            return
                        end

                        OnSelect(Color3.fromHSV(math.clamp(v39.current.h, 0, 1), math.clamp(v39.current.s, 0, 1), (math.clamp(v39.current.v, 0, 1))))
                    end
                })
            }),
            Preview = src.createElement("Frame", {
                [src.Ref] = v47,
                Size = UDim2.fromScale(0.2, 1),
                BackgroundColor3 = v103,
                LayoutOrder = 2
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.2, 0)
                }),
                src.createElement("UIStroke", {
                    [src.Ref] = v48,
                    Thickness = 3
                }),
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        })
    }
    local v113 = #t16
    local t21 = {
        Size = UDim2.new(1, 0, 0, 28)
    }
    local t22 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 16)
        })
    }
    local v114 = #t22

    local function v115(p19, p20) -- line: 495
        -- upvalues: v18 (copy), v21 (copy), v24 (copy), v38 (copy), ColorUtil (copy), Empty (copy), src (copy), Theme (copy)
        local v116 = if p20 == 0 then v18 elseif p20 == 1 then v21 else v24
        local v117 = tostring(v116)

        return src.createElement(Empty, {
            Size = UDim2.fromScale(0.3, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 5)
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.3, 1),
                AutomaticSize = Enum.AutomaticSize.X,
                Text = p19,
                TextColor3 = ColorUtil.WHITE,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
            }),
            src.createElement("TextBox", {
                Size = UDim2.fromScale(0.7, 1),
                Text = v117,
                PlaceholderText = "255",
                MaxVisibleGraphemes = 3,
                PlaceholderColor3 = Color3.fromRGB(166, 166, 186),
                ClearTextOnFocus = false,
                TextColor3 = ColorUtil.WHITE,
                TextTransparency = 0.5,
                TextScaled = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                BackgroundColor3 = Theme.backgroundTertiary,
                BackgroundTransparency = 0.5,
                FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
                [src.Event.Focused] = function(p21) -- line: 535
                    -- upvalues: v116 (copy)
                    if v116 ~= 0 then
                        return nil
                    end

                    task.defer(function() -- line: 539
                        -- upvalues: p21 (copy)
                        if not p21.Parent then
                            return nil
                        end

                        local v120 = #p21.Text

                        if v120 == 0 then
                            return nil
                        end

                        p21.SelectionStart = 1
                        p21.CursorPosition = v120 + 1
                    end)
                end,
                [src.Event.FocusLost] = function(p22) -- line: 551
                    -- upvalues: p20 (copy), v18 (copy), v21 (copy), v24 (copy), v38 (copy)
                    if string.gsub(p22.Text, "[^0-9]", "") ~= "" then
                        return nil
                    end

                    local v121 = if p20 == 0 then 0 else v18
                    local v122 = if p20 == 1 then 0 else v21
                    local v123 = if p20 == 2 then 0 else v24

                    p22.Text = "0"

                    local current = v38.current

                    if current ~= nil then
                        current(v121, v122, v123)
                    end
                end,
                [src.Change.Text] = function(p23) -- line: 565
                    -- upvalues: p20 (copy), v18 (copy), v21 (copy), v24 (copy), v38 (copy)
                    local Text = p23.Text
                    local v124 = string.gsub(Text, "[^0-9]", "")

                    if v124 == "" then
                        return nil
                    end

                    if #v124 > 3 then
                        v124 = string.sub(v124, 0, 3)
                    end

                    local v125 = tonumber(v124)

                    if v125 == nil then
                        return nil
                    end

                    local v126 = math.clamp(v125, 0, 255)
                    local v127 = tostring(v126)

                    if v127 ~= p23.Text then
                        p23.Text = v127
                    end

                    local v128 = if p20 == 0 then v126 else v18
                    local v129 = if p20 == 1 then v126 else v21

                    if p20 ~= 2 then
                        v126 = v24
                    end

                    local current = v38.current

                    if current ~= nil then
                        current(v128, v129, v126)
                    end
                end,
                LayoutOrder = 2
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 3)
                })
            })
        })
    end

    local v130 = table.create(#v37)

    for v131, v132 in v37 do
        v130[v131] = v115(v132, v131 - 1, v37)
    end

    local t25 = {
        Size = UDim2.fromScale(0.5, 1),
        BackgroundColor3 = ColorUtil.WHITE
    }
    local t26 = {
        src.createElement("UIListLayout", {
            HorizontalFlex = "SpaceBetween",
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v133 = #t26

    for v134, v135 in v130 do
        t26[v133 + v134] = v135
    end

    t22[v114 + 1] = src.createElement(Empty, t25, t26)
    t22[v114 + 2] = src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.4, 1)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 5)
        }),
        src.createElement("TextLabel", {
            Text = "Hex",
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.28, 1),
            AutomaticSize = Enum.AutomaticSize.X,
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal)
        }),
        src.createElement("TextBox", {
            Size = UDim2.fromScale(0.72, 1),
            Text = if not v27 then v104 else v29,
            PlaceholderText = "#FFFFFF",
            MaxVisibleGraphemes = 7,
            PlaceholderColor3 = Color3.fromRGB(166, 166, 186),
            ClearTextOnFocus = false,
            TextColor3 = ColorUtil.WHITE,
            TextTransparency = 0.5,
            TextScaled = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            BackgroundColor3 = Theme.backgroundTertiary,
            BackgroundTransparency = 0.5,
            FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family, Enum.FontWeight.Bold, Enum.FontStyle.Normal),
            [src.Event.Focused] = function(p24) -- line: 662
                -- upvalues: v28 (copy), v30 (copy), v36 (copy), v104 (copy)
                v36.current = true
                v28(true)
                v30(v104)
                task.defer(function() -- line: 667
                    -- upvalues: p24 (copy), v104 (copy)
                    if not p24.Parent then
                        return nil
                    end

                    local v139 = #v104

                    if v139 <= 1 then
                        return nil
                    end

                    p24.SelectionStart = 2
                    p24.CursorPosition = v139 + 1
                end)
            end,
            [src.Event.FocusLost] = function(p25) -- line: 679
                -- upvalues: v28 (copy), v30 (copy), v36 (copy), v38 (copy), v104 (copy), tryColor3FromHexString (copy), normalizeHexInput (copy)
                local v141 = tryColor3FromHexString((normalizeHexInput((string.gsub(p25.Text, "%s", "")))))

                if v141 == nil then
                    v30(v104)
                    v28(false)
                    v36.current = false

                    return nil
                end

                local current = v38.current

                if current ~= nil then
                    current(math.clamp(math.round(v141.R * 255), 0, 255), math.clamp(math.round(v141.G * 255), 0, 255), (math.clamp(math.round(v141.B * 255), 0, 255)))
                end

                v28(false)
                v36.current = false
            end,
            [src.Change.Text] = function(p26) -- line: 695
                -- upvalues: v30 (copy), v36 (copy), v38 (copy), tryColor3FromHexString (copy), normalizeHexInput (copy)
                if not v36.current then
                    return nil
                end

                local v150 = normalizeHexInput(p26.Text)

                if v150 ~= p26.Text then
                    p26.Text = v150
                end

                v30(v150)

                local v151 = tryColor3FromHexString(v150)

                if v151 == nil then
                    return nil
                end

                local current = v38.current

                if current == nil then
                    return
                end

                current(math.clamp(math.round(v151.R * 255), 0, 255), math.clamp(math.round(v151.G * 255), 0, 255), (math.clamp(math.round(v151.B * 255), 0, 255)))
            end,
            LayoutOrder = 2
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 3)
            })
        })
    })
    t16[v113 + 1] = src.createElement(Empty, t21, t22)
    t10.PreviewContainer = src.createElement(Empty, t15, t16)
    t8[v110 + 1] = src.createElement(Empty, t9, t10)
    t6[v107 + 1] = src.createElement(WidgetComponent, t7, t8)
    t3[v106 + 1] = src.createElement("Frame", t4, t6)
    t2[v105 + 1] = src.createElement(SlideIn, {}, t3)

    return src.createElement("ScreenGui", t1, t2)
end

local v160 = src2.new(src)(v13)

return {
    ColorPickerApp = src3.connect(function(_, p28) -- line: 729
        local t29 = {}

        for v161, v162 in p28 do
            t29[v161] = v162
        end

        return t29
    end)(v160)
}
