-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, DeviceUtil, Empty = out.ButtonComponent, out.ColorUtil, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local UserInputService, Workspace = services.UserInputService, services.Workspace
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local AutoCompleteSearchbar = RuntimeLib.import(script, script.Parent.Parent, "auto-complete-searchbar").AutoCompleteSearchbar

local function v1(p1, p2) -- line: 19
    -- upvalues: ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), UserInputService (copy), Workspace (copy), BedwarsImageId (copy), Theme (copy), AutoCompleteSearchbar (copy)
    local useState, useEffect, useValue = p2.useState, p2.useEffect, p2.useValue
    local v2, v3 = useState(p1.Items)
    local v4, v5 = useState(16)
    local v6, v7 = useState(0)
    local CurrentCamera = Workspace.CurrentCamera

    if CurrentCamera ~= nil then
        CurrentCamera = CurrentCamera.ViewportSize
    end

    if CurrentCamera == nil then
        CurrentCamera = Vector2.new(1280, 720)
    end

    local v8, v9 = useState(CurrentCamera)
    local t1 = {}
    local n1 = 0

    for v10, v11 in v2 do
        if v10 - 1 < v4 == true then
            n1 += 1
            t1[n1] = v11
        end
    end

    local v12 = useValue(false)
    local v13 = useValue(nil)
    local v14 = useValue(src.createRef())
    local v15 = useValue(src.createRef())
    local v16 = DeviceUtil.isSmallScreen()
    local v17 = if v16 then 12 else 24
    local v20 = if v16 then 6 else 8
    local v18 = if v16 then 4 else 6
    local v21 = if v16 then 48 else math.clamp(v8.Y * 0.06506180871828236, 48, 64)
    local v19 = if v16 then 44 else math.clamp(v8.Y * 0.048796356538711776, 42, 56)
    local v25 = math.max(1, v8.X - v17 * 2)

    if not v16 then
        v25 = math.min(math.clamp(v8.X * 0.3363119415109667, 360, 828), v25)
    end

    local v30 = #t1 * v19 + math.max(0, #t1 - 1) * v18
    local v31 = v8.Y * (if v16 then 0.82 else 0.68) - v21 - v20 * 3
    local v33 = math.min(v30, (math.max(v19, v31)))
    local v34 = v21 + v20 * 2 + (if v33 > 0 then v33 + v20 else 0)

    local function v35(p3) -- line: 72
        -- upvalues: v2 (copy), v4 (copy), v5 (copy), t1 (copy), v18 (copy), v19 (copy)
        if p3.AbsoluteCanvasSize.Y <= 0 or p3.AbsoluteWindowSize.Y <= 0 then
            return nil
        end

        if not (p3.CanvasPosition.Y + p3.AbsoluteWindowSize.Y >= p3.AbsoluteCanvasSize.Y - (v19 + v18) * 2) or #t1 >= #v2 then
            return
        end

        v5((math.min(v4 + 16, #v2)))
    end

    local function v38() -- line: 81
        -- upvalues: v13 (copy)
        local value = v13.value

        if value ~= nil then
            value:Disconnect()
        end

        v13.value = nil
    end

    local function v39(p4) -- line: 88
        -- upvalues: p1 (copy), v12 (copy), v13 (copy), KnitClient (copy)
        if v12.value then
            return nil
        end

        v12.value = true

        local value = v13.value

        if value ~= nil then
            value:Disconnect()
        end

        v13.value = nil
        KnitClient.Controllers.AutoCompleteDropdownController:closeAutoCompleteDropdownMenu()
        p1.OnSelect(p4)
    end

    useEffect(function() -- line: 97
        -- upvalues: v9 (copy), Workspace (copy)
        local connection

        local function v40() -- line: 99
            -- upvalues: connection (ref), v9 (copy), Workspace (copy)
            local connection2 = connection

            if connection2 ~= nil then
                connection2:Disconnect()
            end

            local CurrentCamera = Workspace.CurrentCamera

            if not CurrentCamera then
                return nil
            end

            v9(CurrentCamera.ViewportSize)
            connection = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- line: 109
                -- upvalues: CurrentCamera (copy), v9 (copy)
                v9(CurrentCamera.ViewportSize)
            end)
        end

        v40()

        local connection2 = Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(v40)

        return function() -- line: 115
            -- upvalues: connection (ref), connection2 (copy)
            connection2:Disconnect()

            local connection3 = connection

            if connection3 ~= nil then
                connection3:Disconnect()
            end
        end
    end, {})
    useEffect(function() -- line: 123
        -- upvalues: p1 (copy), v2 (copy), v4 (copy), v5 (copy), v7 (copy), t1 (copy), v12 (copy), v13 (copy), v14 (copy), v15 (copy), v18 (copy), v19 (copy), KnitClient (copy), UserInputService (copy)
        local connection = UserInputService.InputBegan:Connect(function(p5) -- line: 144
            -- upvalues: p1 (copy), v2 (copy), v4 (copy), v5 (copy), v7 (copy), t1 (copy), v12 (copy), v13 (copy), v14 (copy), v15 (copy), v18 (copy), v19 (copy), KnitClient (copy), UserInputService (copy)
            if v12.value then
                return nil
            end

            if p5.KeyCode == Enum.KeyCode.Left and p1.OnNavigateBack then
                local v41 = v14.value:getValue()
                local FocusedTextBox = UserInputService:GetFocusedTextBox()

                if v41 then
                    v41 = if FocusedTextBox ~= nil then FocusedTextBox:IsDescendantOf(v41) else FocusedTextBox

                    if v41 then
                        v41 = #FocusedTextBox.Text == 0 or FocusedTextBox.CursorPosition == 1
                    end
                end

                if v41 then
                    if not v12.value then
                        v12.value = true

                        local value = v13.value

                        if value ~= nil then
                            value:Disconnect()
                        end

                        v13.value = nil
                        KnitClient.Controllers.AutoCompleteDropdownController:closeAutoCompleteDropdownMenu()
                        p1.OnSelect(nil)
                    end

                    p1.OnNavigateBack()

                    return nil
                end
            end

            if #v2 == 0 then
                return nil
            end

            if p5.KeyCode == Enum.KeyCode.Down then
                v7(function(p6) -- line: 172
                    -- upvalues: v2 (copy), v4 (copy), v5 (copy), t1 (copy), v12 (copy), v15 (copy), v18 (copy), v19 (copy)
                    local v44 = math.min(#v2 - 1, p6 + 1)

                    if #t1 - 2 <= v44 and not (#t1 >= #v2) then
                        v5((math.min(v4 + 16, #v2)))
                    end

                    task.defer(function() -- line: 125
                        -- upvalues: v44 (copy), v12 (copy), v15 (copy), v18 (copy), v19 (copy)
                        if v12.value then
                            return nil
                        end

                        local v47 = v15.value:getValue()

                        if not v47 then
                            return nil
                        end

                        local v48 = v44 * (v19 + v18)
                        local v49 = v48 + v19
                        local Y = v47.CanvasPosition.Y
                        local v50 = Y + v47.AbsoluteSize.Y

                        if v48 < Y then
                            v47.CanvasPosition = Vector2.new(0, v48)
                        elseif v50 < v49 then
                            v47.CanvasPosition = Vector2.new(0, v49 - v47.AbsoluteSize.Y)
                        end
                    end)

                    return v44
                end)
            elseif p5.KeyCode == Enum.KeyCode.Up then
                v7(function(p7) -- line: 181
                    -- upvalues: v12 (copy), v15 (copy), v18 (copy), v19 (copy)
                    local v52 = math.max(0, p7 - 1)

                    task.defer(function() -- line: 125
                        -- upvalues: v52 (copy), v12 (copy), v15 (copy), v18 (copy), v19 (copy)
                        if v12.value then
                            return nil
                        end

                        local v53 = v15.value:getValue()

                        if not v53 then
                            return nil
                        end

                        local v54 = v52 * (v19 + v18)
                        local v55 = v54 + v19
                        local Y = v53.CanvasPosition.Y
                        local v56 = Y + v53.AbsoluteSize.Y

                        if v54 < Y then
                            v53.CanvasPosition = Vector2.new(0, v54)
                        elseif v56 < v55 then
                            v53.CanvasPosition = Vector2.new(0, v55 - v53.AbsoluteSize.Y)
                        end
                    end)

                    return v52
                end)
            end
        end)

        return function() -- line: 188
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {
        #v2,
        v4,
        v18,
        v19,
        p1.OnNavigateBack
    })
    useEffect(function() -- line: 192
        -- upvalues: v12 (copy), v13 (copy)
        return function() -- line: 193
            -- upvalues: v12 (copy), v13 (copy)
            v12.value = true

            local value = v13.value

            if value ~= nil then
                value:Disconnect()
            end

            v13.value = nil
        end
    end, {})

    local t2 = {
        [src.Ref] = v14.value,
        DisplayOrder = 30,
        IgnoreGuiInset = DeviceUtil.isSmallScreen(),
        ResetOnSpawn = false
    }
    local t3 = {}
    local v57 = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        ImageTransparency = 1,
        Modal = true,
        [src.Event.Activated] = function() -- line: 211
            -- upvalues: v39 (copy)
            return v39(nil)
        end
    }
    local t5 = {}
    local v58 = #t5
    local AdditionalElements = p1.AdditionalElements

    if AdditionalElements then
        t5[v58 + 1] = AdditionalElements
    end

    local v59 = #t5
    local BackgroundTransparency = p1.BackgroundTransparency

    if BackgroundTransparency == nil then
        BackgroundTransparency = 0.5
    end

    local t6 = {
        BackgroundTransparency = BackgroundTransparency,
        BackgroundColor3 = Theme.backgroundPrimary,
        Size = UDim2.fromOffset(v25, v34),
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.5, v16 and 0.08 or 0.16),
        AnchorPoint = Vector2.new(0.5, 0)
    }
    local t7 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        })
    }
    local v60 = #t7
    local t8 = {
        Transparency = 0.5,
        BorderSizePixel = 0,
        BackgroundColor3 = Theme.backgroundSecondary,
        Position = UDim2.fromOffset(v20, v20),
        Size = UDim2.new(1, -v20 * 2, 0, v21)
    }
    local t9 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.25, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            Padding = UDim.new(0.02, 0)
        }),
        src.createElement(Empty, {
            LayoutOrder = 0
        }),
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            ImageTransparency = 0.5,
            LayoutOrder = 1,
            Image = BedwarsImageId.SEARCH_SOLID,
            Size = UDim2.fromScale(0.08108108108108109, 0.66)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    }
    local v61 = #t9
    local t10 = {
        LayoutOrder = 2,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.773955773955774, 0.8)
    }
    local t11 = {}
    local v62 = #t11
    local t12 = {
        BackgroundTransparency = 1,
        HideSearchIcon = true,
        PredictionTarget = t1[v6 + 1],
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        AutoFocus = not DeviceUtil.isGamepadControls()
    }
    local Items = p1.Items
    local v64 = table.create(#Items)

    for v65, v66 in Items do
        local _ = v65 - 1
        local v67 = p1.DescribeItem(v66)
        local t13 = {
            key = v66
        }

        t13.aliases = if v67 ~= nil then v67.aliases else v67
        v64[v65] = t13
    end

    t12.Items = v64
    t12.InputText = ""

    t12.OnTextChange = function(_, p9) -- line: 312
        -- upvalues: v3 (copy), v5 (copy), v7 (copy), v12 (copy), v15 (copy)
        if v12.value then
            return nil
        end

        v3(p9)
        v5(16)
        v7(0)

        local v68 = v15.value:getValue()

        if v68 then
            v68.CanvasPosition = Vector2.zero
        end
    end

    local PlaceHolderText = p1.PlaceHolderText

    t12.PlaceHolderText = if PlaceHolderText == nil then "Name" else PlaceHolderText
    t12.OnFocused = v38

    t12.OnFocusLost = function(p10, p11) -- line: 330
        -- upvalues: p1 (copy), v6 (copy), t1 (copy), v12 (copy), v13 (copy), KnitClient (copy), UserInputService (copy)
        if v12.value then
            return nil
        end

        if p10 then
            if #t1 > 0 then
                local v70 = t1[math.min(#t1 - 1, v6) + 1]

                if not v12.value then
                    v12.value = true

                    local value = v13.value

                    if value ~= nil then
                        value:Disconnect()
                    end

                    v13.value = nil
                    KnitClient.Controllers.AutoCompleteDropdownController:closeAutoCompleteDropdownMenu()
                    p1.OnSelect(v70)
                end

                return nil
            end

            task.delay(0, function() -- line: 362
                -- upvalues: p11 (copy), v12 (copy)
                if not v12.value and p11 ~= nil then
                    p11:CaptureFocus()
                end
            end)

            return
        end

        local value = v13.value

        if value ~= nil then
            value = value.Connected
        end

        if not value then
            local v71 = false

            v13.value = UserInputService.InputBegan:Connect(function(p12) -- line: 343
                -- upvalues: v71 (ref), p1 (copy), v12 (copy), v13 (copy), KnitClient (copy)
                if v12.value then
                    return nil
                end

                if v71 then
                    if p12.KeyCode == Enum.KeyCode.KeypadEnter or p12.UserInputType == Enum.UserInputType.MouseButton1 then
                        if not v12.value then
                            v12.value = true

                            local value = v13.value

                            if value ~= nil then
                                value:Disconnect()
                            end

                            v13.value = nil
                            KnitClient.Controllers.AutoCompleteDropdownController:closeAutoCompleteDropdownMenu()
                            p1.OnSelect(nil)
                        end

                        local value = v13.value

                        if value ~= nil then
                            value:Disconnect()
                        end

                        v13.value = nil
                    end

                    return
                end

                v71 = true

                return nil
            end)
        end

        return nil
    end

    t11[v62 + 1] = src.createElement(AutoCompleteSearchbar, t12)
    t9[v61 + 1] = src.createElement("Frame", t10, t11)

    local v72 = #t1 > 0 and v6 >= 0

    if v72 then
        local v73

        if v6 < #t1 then
            v73 = p1.DescribeItem(t1[v6 + 1])

            if v73 ~= nil then
                v73 = v73.image
            end
        end

        local t14 = {
            Image = v73,
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.fromScale(0.08108108108108109, 0.66)
        }

        v72 = src.createElement("ImageLabel", t14, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    end

    if v72 then
        t9[v61 + 2] = v72
    end

    t7.Searchbar = src.createElement("Frame", t8, t9)

    local v74 = v33 > 0

    if v74 then
        local function v76(p13, p14) -- line: 402
            -- upvalues: p1 (copy), v6 (copy), v39 (copy), v19 (copy), ButtonComponent (copy), ColorUtil (copy), src (copy)
            local v77 = p1.DescribeItem(p13)

            if not v77 then
                return src.createFragment()
            end

            local v78 = p14 == v6

            return src.createFragment({
                [p13] = src.createElement(ButtonComponent, {
                    Text = "",
                    LayoutOrder = p14,
                    BackgroundColor3 = ColorUtil.hexColor(848127),
                    BackgroundTransparency = v78 and 0.8 or 1,
                    Size = UDim2.new(1, -4, 0, v19),
                    CornerRadius = UDim.new(0.25, 0),
                    GamepadShouldAutoSelect = p14 == 0,
                    OnClick = function() -- OnClick | line: 417
                        -- upvalues: p13 (copy), v39 (copy)
                        return v39(p13)
                    end
                }, {
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0.03, 0)
                    }),
                    src.createElement("ImageLabel", {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        Image = v77.image,
                        Size = UDim2.fromScale(0.08108108108108109, 0.9538461538461539)
                    }, {
                        src.createElement("UIAspectRatioConstraint", {
                            AspectRatio = 1
                        })
                    }),
                    src.createElement("TextLabel", {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        TextScaled = true,
                        Text = v77.displayName,
                        Size = UDim2.fromScale(0.8464373464373465, 0.6153846153846154),
                        TextColor3 = ColorUtil.WHITE,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        FontFace = Font.fromName("Roboto")
                    })
                })
            })
        end

        local v80 = table.create(#t1)

        for v81, v82 in t1 do
            v80[v81] = v76(v82, v81 - 1, t1)
        end

        local t17 = {
            [src.Ref] = v15.value,
            Position = UDim2.fromOffset(v20, v21 + v20 * 2),
            Size = UDim2.new(1, -v20 * 2, 0, v33),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            CanvasSize = UDim2.fromScale(0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarThickness = 4,
            ScrollBarImageTransparency = 0.3,
            Active = true,
            [src.Change.CanvasPosition] = v35,
            [src.Change.AbsoluteCanvasSize] = v35,
            [src.Change.AbsoluteWindowSize] = v35
        }
        local t18 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, v18)
            }),
            src.createElement("UIPadding", {
                PaddingRight = UDim.new(0, 5)
            })
        }
        local v83 = #t18

        for v84, v85 in v80 do
            t18[v83 + v84] = v85
        end

        v74 = src.createElement("ScrollingFrame", t17, t18)
    end

    if v74 then
        t7[v60 + 1] = v74
    end

    t5[v59 + 1] = src.createElement("Frame", t6, t7)
    t3[v57 + 1] = src.createElement("ImageButton", t4, t5)

    return src.createElement("ScreenGui", t2, t3)
end

local v86 = src2.new(src)(v1)

return {
    AutoCompleteDropdown = src3.connect(function(_, p16) -- line: 498
        local t19 = {}

        for v87, v88 in p16 do
            t19[v87] = v88
        end

        return t19
    end)(v86)
}
