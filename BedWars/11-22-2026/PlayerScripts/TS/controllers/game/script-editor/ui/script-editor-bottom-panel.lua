-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TextService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TextService
local ConsoleView = RuntimeLib.import(script, script.Parent, "console-view").ConsoleView
local ScriptEditorDisclosureIcon = RuntimeLib.import(script, script.Parent, "script-editor-disclosure-icon").ScriptEditorDisclosureIcon
local ScriptEditorProblemsPanel = RuntimeLib.import(script, script.Parent, "script-editor-problems-panel").ScriptEditorProblemsPanel
local ScriptEditorResizeIndicator = RuntimeLib.import(script, script.Parent, "script-editor-resize-indicator").ScriptEditorResizeIndicator
local v1 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local scaleScriptEditorText, scaleScriptEditorUi = v1.scaleScriptEditorText, v1.scaleScriptEditorUi

local function v2(p1, p2) -- line: 15
    -- upvalues: src (copy), TextService (copy), ConsoleView (copy), ScriptEditorDisclosureIcon (copy), ScriptEditorProblemsPanel (copy), ScriptEditorResizeIndicator (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy)
    local useEffect, useState, useValue = p2.useEffect, p2.useState, p2.useValue
    local v3, v4 = useState(0)
    local v5, v6 = useState(0)
    local v7, v8 = useState(0)
    local v9 = useValue(src.createRef())

    useEffect(function() -- line: 23
        -- upvalues: v8 (copy), v9 (copy)
        local v10 = v9.value:getValue()

        if not v10 then
            return nil
        end

        local n1 = -1

        local function v11() -- line: 30
            -- upvalues: v10 (copy), n1 (ref), v8 (copy)
            local X = v10.AbsoluteSize.X

            if X == n1 then
                return nil
            end

            n1 = X
            v8(X)
        end

        local X = v10.AbsoluteSize.X

        if X ~= n1 then
            n1 = X
            v8(X)
        end

        local connection = v10:GetPropertyChangedSignal("AbsoluteSize"):Connect(v11)

        return function() -- line: 40
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})

    local v12 = p1.state ~= "collapsed"
    local v13 = p1.state == "problems"
    local v14 = p1.state == "console"

    local function v15(p3) -- line: 47
        -- upvalues: p1 (copy), scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(p3, p1.fontSizeScale)
    end

    local v16 = scaleScriptEditorUi(35, p1.fontSizeScale)
    local v17 = scaleScriptEditorUi(12, p1.fontSizeScale)
    local X = TextService:GetTextSize("PROBLEMS", scaleScriptEditorText(12, p1.fontSizeScale), Enum.Font.ArialBold, Vector2.new(scaleScriptEditorUi(200, p1.fontSizeScale), v16)).X
    local X2 = TextService:GetTextSize("CONSOLE", scaleScriptEditorText(12, p1.fontSizeScale), Enum.Font.ArialBold, Vector2.new(scaleScriptEditorUi(200, p1.fontSizeScale), v16)).X
    local v19 = tostring(#p1.diagnostics)
    local v22 = math.max(scaleScriptEditorUi(18, p1.fontSizeScale), scaleScriptEditorText(11, p1.fontSizeScale) + scaleScriptEditorUi(6, p1.fontSizeScale))
    local v24 = math.max(v22, TextService:GetTextSize(v19, scaleScriptEditorText(11, p1.fontSizeScale), Enum.Font.ArialBold, Vector2.new(scaleScriptEditorUi(1000, p1.fontSizeScale), v16)).X + scaleScriptEditorUi(8, p1.fontSizeScale))
    local v25 = scaleScriptEditorUi(8, p1.fontSizeScale)
    local v26 = scaleScriptEditorUi(12, p1.fontSizeScale) + X + scaleScriptEditorUi(8, p1.fontSizeScale) + v24 + scaleScriptEditorUi(12, p1.fontSizeScale)
    local v27 = scaleScriptEditorUi(12, p1.fontSizeScale) + X2 + scaleScriptEditorUi(12, p1.fontSizeScale)
    local v28 = v26 + v27 + scaleScriptEditorUi(8, p1.fontSizeScale)
    local v29 = v7 <= 0 or v28 <= v7 - (v16 + scaleScriptEditorUi(142, p1.fontSizeScale) + scaleScriptEditorUi(88, p1.fontSizeScale))
    local v30 = v7 <= 0 or v28 <= v7 - (v16 + scaleScriptEditorUi(70, p1.fontSizeScale) + scaleScriptEditorUi(68, p1.fontSizeScale))
    local v31 = v7 <= 0 or v28 <= v7 - (v16 + scaleScriptEditorUi(12, p1.fontSizeScale) + scaleScriptEditorUi(54, p1.fontSizeScale))
    local v32 = v12 and v14

    if v32 then
        local t1 = {}
        local v33 = #t1

        v29 = v29 and src.createFragment({
            CopyVisibleConsole = src.createElement("TextButton", {
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -(v16 + scaleScriptEditorUi(142, p1.fontSizeScale)), 0, 0),
                Size = UDim2.fromOffset(scaleScriptEditorUi(88, p1.fontSizeScale), v16),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = "COPY VISIBLE",
                TextColor3 = Color3.fromRGB(190, 190, 190),
                TextSize = scaleScriptEditorText(11, p1.fontSizeScale),
                Font = Enum.Font.ArialBold,
                ZIndex = 32,
                [src.Event.MouseButton1Click] = function() -- line: 89
                    -- upvalues: v6 (copy)
                    return v6(function(p4) -- line: 90
                        return p4 + 1
                    end)
                end
            })
        })

        if v29 then
            t1[v33 + 1] = v29
        end

        local v34 = #t1

        v30 = v30 and src.createFragment({
            CopyAllConsole = src.createElement("TextButton", {
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -(v16 + scaleScriptEditorUi(70, p1.fontSizeScale)), 0, 0),
                Size = UDim2.fromOffset(scaleScriptEditorUi(68, p1.fontSizeScale), v16),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = "COPY ALL",
                TextColor3 = Color3.fromRGB(190, 190, 190),
                TextSize = scaleScriptEditorText(11, p1.fontSizeScale),
                Font = Enum.Font.ArialBold,
                ZIndex = 32,
                [src.Event.MouseButton1Click] = function() -- line: 113
                    -- upvalues: v4 (copy)
                    return v4(function(p5) -- line: 114
                        return p5 + 1
                    end)
                end
            })
        })

        if v30 then
            t1[v34 + 1] = v30
        end

        local v35 = #t1
        local v36 = v31 and src.createFragment({
            ClearConsole = src.createElement("TextButton", {
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -(v16 + scaleScriptEditorUi(12, p1.fontSizeScale)), 0, 0),
                Size = UDim2.fromOffset(scaleScriptEditorUi(54, p1.fontSizeScale), v16),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = "CLEAR",
                TextColor3 = Color3.fromRGB(190, 190, 190),
                TextSize = scaleScriptEditorText(11, p1.fontSizeScale),
                Font = Enum.Font.ArialBold,
                ZIndex = 32,
                [src.Event.MouseButton1Click] = p1.onClearConsole
            })
        })

        if v36 then
            t1[v35 + 1] = v36
        end

        v32 = src.createFragment(t1)
    end

    local t6 = {
        [src.Ref] = v9.value,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, -p1.bottomInset),
        Size = UDim2.new(1, 0, 0, p1.height),
        BackgroundColor3 = Color3.fromRGB(24, 24, 24),
        BorderSizePixel = 0
    }
    local t7 = {}
    local v37 = #t7

    if v32 then
        t7[v37 + 1] = v32
    end

    local v38 = #t7
    local t8 = {
        BorderSizePixel = 0,
        ZIndex = 31,
        Size = UDim2.new(1, 0, 0, v16),
        BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local _ = #t9
    local t10 = {
        LayoutOrder = 1,
        Size = UDim2.fromOffset(v26, v16),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "PROBLEMS",
        TextColor3 = if v13 then Color3.fromRGB(235, 235, 235) else Color3.fromRGB(160, 160, 160),
        TextSize = scaleScriptEditorText(12, p1.fontSizeScale),
        Font = Enum.Font.ArialBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 31,
        [src.Event.MouseButton1Click] = function() -- line: 184
            -- upvalues: p1 (copy), v13 (copy)
            return p1.onStateChanged(if v13 then "collapsed" else "problems")
        end
    }
    local t12 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, v15(12))
        }),
        src.createElement("TextLabel", {
            BorderSizePixel = 0,
            ZIndex = 32,
            Position = UDim2.fromOffset(X + scaleScriptEditorUi(20, p1.fontSizeScale), (v16 - v22) / 2),
            Size = UDim2.fromOffset(v24, v22),
            BackgroundColor3 = if #p1.diagnostics > 0 then Color3.fromRGB(0, 122, 204) else Color3.fromRGB(70, 70, 70),
            Text = v19,
            TextColor3 = Color3.fromRGB(245, 245, 245),
            TextSize = scaleScriptEditorText(11, p1.fontSizeScale),
            Font = Enum.Font.ArialBold
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            })
        })
    }
    local v40 = #t12
    local v41 = v13 and src.createElement("Frame", {
        BorderSizePixel = 0,
        ZIndex = 32,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.fromOffset(X, v15(2)),
        BackgroundColor3 = Color3.fromRGB(0, 122, 204)
    })

    if v41 then
        t12[v40 + 1] = v41
    end

    t9.ProblemsTab = src.createElement("TextButton", t10, t12)

    local t13 = {
        LayoutOrder = 2,
        Size = UDim2.fromOffset(v27, v16),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "CONSOLE",
        TextColor3 = if v14 then Color3.fromRGB(235, 235, 235) else Color3.fromRGB(160, 160, 160),
        TextSize = scaleScriptEditorText(12, p1.fontSizeScale),
        Font = Enum.Font.ArialBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 31,
        [src.Event.MouseButton1Click] = function() -- line: 233
            -- upvalues: p1 (copy), v14 (copy)
            return p1.onStateChanged(if v14 then "collapsed" else "console")
        end
    }
    local t14 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, v15(12))
        })
    }
    local v42 = #t14
    local v43 = v14 and src.createElement("Frame", {
        BorderSizePixel = 0,
        ZIndex = 32,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.fromOffset(X2, v15(2)),
        BackgroundColor3 = Color3.fromRGB(0, 122, 204)
    })

    if v43 then
        t14[v42 + 1] = v43
    end

    t9.ConsoleTab = src.createElement("TextButton", t13, t14)
    t7.PanelTabs = src.createElement("Frame", t8, t9)

    local v44 = v12 and src.createFragment({
        MinimizePanel = src.createElement("TextButton", {
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -scaleScriptEditorUi(8, p1.fontSizeScale), 0, 0),
            Size = UDim2.fromOffset(v16, v16),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            ZIndex = 32,
            [src.Event.MouseButton1Click] = function() -- line: 266
                -- upvalues: p1 (copy)
                return p1.onStateChanged("collapsed")
            end
        }, {
            src.createElement(ScriptEditorDisclosureIcon, {
                direction = "up",
                zIndex = 33,
                size = v25,
                color = Color3.fromRGB(190, 190, 190)
            })
        })
    })

    if v44 then
        t7[v38 + 1] = v44
    end

    local v45 = #t7
    local v46

    if v12 then
        local t17 = {
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(0, v16),
            Size = UDim2.new(1, 0, 1, -v16),
            BackgroundColor3 = Color3.fromRGB(24, 24, 24)
        }
        local t18 = {}
        local v47 = #t18
        local v48 = v13 and src.createElement(ScriptEditorProblemsPanel, {
            diagnostics = p1.diagnostics,
            scriptNames = p1.scriptNames,
            fontSizeScale = p1.fontSizeScale,
            onSelect = p1.onSelectDiagnostic
        })

        if v48 then
            t18[v47 + 1] = v48
        end

        local v49 = #t18
        local v50 = v14 and src.createElement(ConsoleView, {
            consoleGroups = p1.consoleGroups,
            scriptNames = p1.scriptNames,
            fontSizeScale = p1.fontSizeScale,
            compactLayout = p1.compactLayout,
            copyAllRequestId = v3,
            copyVisibleRequestId = v5,
            onClearConsole = p1.onClearConsole,
            onExecuteConsoleCommand = p1.onExecuteConsoleCommand,
            onSelectSource = p1.onSelectConsoleSource
        })

        if v50 then
            t18[v49 + 1] = v50
        end

        v46 = src.createFragment({
            PanelContent = src.createElement("Frame", t17, t18)
        })
    else
        v46 = v12
    end

    if v46 then
        t7[v45 + 1] = v46
    end

    local v51 = #t7

    if v12 then
        local t19 = {
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.new(1, 0, 0, v17),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            Active = true,
            ZIndex = 40,
            [src.Event.InputBegan] = function(_, p7) -- line: 336
                -- upvalues: p1 (copy)
                return p1.onResizeBegan(p7)
            end,
            [src.Event.MouseEnter] = function() -- line: 339
                -- upvalues: p1 (copy)
                return p1.onResizeHoverChanged(true)
            end,
            [src.Event.MouseLeave] = function() -- line: 342
                -- upvalues: p1 (copy)
                return p1.onResizeHoverChanged(false)
            end
        }
        local t20 = {}
        local t22 = {
            src.createElement("Frame", {
                BorderSizePixel = 0,
                ZIndex = 41,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.new(1, 0, 0, (p1.resizeHovered or p1.resizing) and 2 or 1),
                BackgroundColor3 = if p1.resizeHovered or p1.resizing then Color3.fromRGB(0, 122, 204) else Color3.fromRGB(55, 55, 55)
            })
        }

        for v52, v53 in t22 do
            t20[v52] = v53
        end

        local v54 = #t20
        local resizeHovered = p1.resizeHovered
        local resizing = if not resizeHovered then p1.resizing else nil

        if resizeHovered or resizing then
            resizing = src.createElement(ScriptEditorResizeIndicator, {
                direction = "horizontal",
                zIndex = 42,
                position = UDim2.fromScale(0.5, 0.5)
            })
        end

        if resizing then
            t20[v54 + 1] = resizing
        end

        v12 = src.createFragment({
            PanelResizeHandle = src.createElement("TextButton", t19, t20)
        })
    end

    if v12 then
        t7[v51 + 1] = v12
    end

    return src.createFragment({
        BottomPanel = src.createElement("Frame", t6, t7)
    })
end

return {
    SCRIPT_EDITOR_BOTTOM_PANEL_HEADER_HEIGHT = 35,
    SCRIPT_EDITOR_BOTTOM_PANEL_RESIZE_HANDLE_HEIGHT = 12,
    ScriptEditorBottomPanel = src2.new(src)(v2, {
        componentType = "PureComponent"
    })
}
