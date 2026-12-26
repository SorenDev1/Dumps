-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local ScriptEditorDisclosureIcon = RuntimeLib.import(script, script.Parent, "script-editor-disclosure-icon").ScriptEditorDisclosureIcon
local v1 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local scaleScriptEditorText, scaleScriptEditorUi = v1.scaleScriptEditorText, v1.scaleScriptEditorUi

local function v2(p1, p2) -- line: 16
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), src (copy), UserInputService (copy), ScriptEditorDisclosureIcon (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy)
    local useEffect, useValue = p2.useEffect, p2.useValue
    local v3 = useValue(src.createRef())
    local v4 = useValue(src.createRef())
    local v6 = useValue((math.max(1, #p1.query + 1)))

    local function v7(p3) -- line: 22
        -- upvalues: p1 (copy), scaleScriptEditorText (copy)
        return scaleScriptEditorText(p3, p1.fontSizeScale)
    end

    local function v8(p4) -- line: 25
        -- upvalues: p1 (copy), scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(p4, p1.fontSizeScale)
    end

    local v9 = scaleScriptEditorUi(28, p1.fontSizeScale)
    local v10 = scaleScriptEditorUi(26, p1.fontSizeScale)
    local v11 = scaleScriptEditorUi(8, p1.fontSizeScale)
    local v12 = scaleScriptEditorUi(14, p1.fontSizeScale)
    local v13 = scaleScriptEditorUi(3, p1.fontSizeScale)
    local v14 = scaleScriptEditorUi(66, p1.fontSizeScale)
    local v15 = v14 + v10 * 5 + v13 * 6
    local v16 = scaleScriptEditorUi(76, p1.fontSizeScale) + scaleScriptEditorUi(48, p1.fontSizeScale) + v13 * 2

    useEffect(function() -- line: 61
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), UserInputService (copy)
        if p1.collapsed or p1.focusVersion <= 0 then
            return nil
        end

        local value = v3.value
        local v17 = #p1.query + 1

        task.defer(function() -- line: 39
            -- upvalues: value (copy), v17 (copy), v3 (copy), v4 (copy), UserInputService (copy)
            local v18 = value:getValue()

            if not (if v18 == nil then v18 else v18.Parent) then
                return nil
            end

            local v19 = v3.value:getValue()
            local v20 = v4.value:getValue()
            local FocusedTextBox = UserInputService:GetFocusedTextBox()

            if FocusedTextBox ~= nil and FocusedTextBox ~= v19 and FocusedTextBox ~= v20 then
                return nil
            end

            v18:CaptureFocus()

            if v17 ~= nil then
                v18.CursorPosition = math.clamp(v17, 1, #v18.Text + 1)
            end

            v18.SelectionStart = -1
        end)
    end, {
        p1.collapsed,
        p1.focusVersion
    })

    local v22

    useEffect(function() -- line: 68
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), v22 (ref), UserInputService (copy)
        local connection = UserInputService.InputBegan:Connect(function(p5) -- line: 69
            -- upvalues: p1 (copy), v3 (copy), v4 (copy), v22 (ref), UserInputService (copy)
            local FocusedTextBox = UserInputService:GetFocusedTextBox()

            if FocusedTextBox ~= v3.value:getValue() and FocusedTextBox ~= v4.value:getValue() or not (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)) then
                return nil
            end

            if p5.KeyCode == Enum.KeyCode.F then
                v22()
            elseif p5.KeyCode == Enum.KeyCode.H then
                if p1.mode ~= "replace" then
                    p1.onToggleReplace()
                end

                local value = v4.value
                local defer = task.defer
                local v23

                defer(function() -- line: 39
                    -- upvalues: value (copy), v23 (copy), v3 (copy), v4 (copy), UserInputService (copy)
                    local v24 = value:getValue()

                    if not (if v24 == nil then v24 else v24.Parent) then
                        return nil
                    end

                    local v25 = v3.value:getValue()
                    local v26 = v4.value:getValue()
                    local FocusedTextBox = UserInputService:GetFocusedTextBox()

                    if FocusedTextBox ~= nil and FocusedTextBox ~= v25 and FocusedTextBox ~= v26 then
                        return nil
                    end

                    v24:CaptureFocus()

                    if v23 ~= nil then
                        v24.CursorPosition = math.clamp(v23, 1, #v24.Text + 1)
                    end

                    v24.SelectionStart = -1
                end)
            end
        end)

        return function() -- line: 87
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {
        p1.mode,
        p1.onToggleReplace
    })

    v22 = function() -- line: 91
        -- upvalues: v3 (copy), v4 (copy), v6 (copy), UserInputService (copy)
        local value = v3.value
        local value2 = v6.value

        task.defer(function() -- line: 39
            -- upvalues: value (copy), value2 (copy), v3 (copy), v4 (copy), UserInputService (copy)
            local v28 = value:getValue()

            if not (if v28 == nil then v28 else v28.Parent) then
                return nil
            end

            local v29 = v3.value:getValue()
            local v30 = v4.value:getValue()
            local FocusedTextBox = UserInputService:GetFocusedTextBox()

            if FocusedTextBox ~= nil and FocusedTextBox ~= v29 and FocusedTextBox ~= v30 then
                return nil
            end

            v28:CaptureFocus()

            if value2 ~= nil then
                v28.CursorPosition = math.clamp(value2, 1, #v28.Text + 1)
            end

            v28.SelectionStart = -1
        end)
    end

    local function v32(p6) -- line: 94
        -- upvalues: p1 (copy), v22 (ref)
        if p6 then
            p1.onPrevious()
        else
            p1.onNext()
        end

        v22()
    end

    local function v33(p7) -- line: 102
        -- upvalues: p1 (copy), v8 (copy), AutoSizedText (copy), TooltipContainer (copy), src (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy)
        return src.createElement(TooltipContainer, {
            PositionOffset = Vector2.new(0, v8(4))
        }, {
            src.createElement(AutoSizedText, {
                Text = p7,
                Font = Enum.Font.SourceSansSemibold,
                TextSize = scaleScriptEditorText(14, p1.fontSizeScale),
                Limits = Vector2.new(scaleScriptEditorUi(240, p1.fontSizeScale), v8(40))
            })
        })
    end

    local function v34(p8, p9, p10, p11, p12, p13) -- line: 114
        -- upvalues: p1 (copy), v7 (copy), v8 (copy), v10 (copy), v33 (copy), ColorUtil (copy), src (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy)
        local v35 = p11 ~= nil and p11
        local v36 = if p12 == nil then 26 else p12
        local v37 = p13 ~= nil and p13
        local t1 = {
            Size = UDim2.fromOffset(scaleScriptEditorUi(v36, p1.fontSizeScale), v10),
            BackgroundColor3 = if v35 then Color3.fromRGB(9, 71, 113) else Color3.fromRGB(37, 37, 38),
            BackgroundTransparency = v35 and 0 or 1,
            BorderSizePixel = 0,
            Text = p8,
            TextColor3 = if v35 then ColorUtil.WHITE else Color3.fromRGB(204, 204, 204),
            TextSize = scaleScriptEditorText(13, p1.fontSizeScale),
            Font = Enum.Font.ArialBold,
            ZIndex = 22,
            [src.Event.MouseButton1Click] = p10
        }
        local t2 = {}
        local v38 = #t2

        v37 = v37 and src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 23,
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.new(0.5, 0, 1, -scaleScriptEditorUi(4, p1.fontSizeScale)),
            Size = UDim2.fromOffset(math.max(scaleScriptEditorUi(12, p1.fontSizeScale), v7(12)), v8(1)),
            BackgroundColor3 = if v35 then ColorUtil.WHITE else Color3.fromRGB(204, 204, 204)
        })

        if v37 then
            t2[v38 + 1] = v37
        end

        t2[#t2 + 1] = v33(p9)

        return src.createElement("TextButton", t1, t2)
    end

    local function v40(p14, p15, p16) -- line: 153
        -- upvalues: v10 (copy), v11 (copy), v33 (copy), src (copy), ScriptEditorDisclosureIcon (copy)
        return src.createElement("TextButton", {
            Size = UDim2.fromOffset(v10, v10),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            ZIndex = 22,
            [src.Event.MouseButton1Click] = p16
        }, {
            src.createElement(ScriptEditorDisclosureIcon, {
                zIndex = 23,
                direction = p14,
                size = v11,
                color = Color3.fromRGB(204, 204, 204)
            }),
            v33(p15)
        })
    end

    if p1.collapsed then
        return src.createElement("TextButton", {
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -v12, 0, v8(6)),
            Size = UDim2.fromOffset(v10 + scaleScriptEditorUi(4, p1.fontSizeScale), v9 + scaleScriptEditorUi(6, p1.fontSizeScale)),
            BackgroundColor3 = Color3.fromRGB(37, 37, 38),
            BorderColor3 = Color3.fromRGB(69, 69, 69),
            BorderSizePixel = scaleScriptEditorUi(1, p1.fontSizeScale),
            Text = "",
            ZIndex = 22,
            [src.Event.MouseButton1Click] = p1.onExpand
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, v8(3))
            }),
            src.createElement(ScriptEditorDisclosureIcon, {
                direction = "left",
                zIndex = 23,
                size = v11,
                color = Color3.fromRGB(204, 204, 204)
            }),
            v33("Expand Find (Ctrl+F)")
        })
    end

    local t4 = {
        ZIndex = 20,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -v12, 0, v8(6)),
        Size = UDim2.new(1, -v12 * 2, 0, if p1.mode == "replace" then v9 * 2 + scaleScriptEditorUi(8, p1.fontSizeScale) else v9 + scaleScriptEditorUi(6, p1.fontSizeScale)),
        BackgroundColor3 = Color3.fromRGB(37, 37, 38),
        BorderColor3 = Color3.fromRGB(69, 69, 69),
        BorderSizePixel = scaleScriptEditorUi(1, p1.fontSizeScale)
    }
    local t9 = {
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(scaleScriptEditorUi(500, p1.fontSizeScale), 10000)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, v8(3))
        }),
        src.createElement("TextButton", {
            Size = UDim2.new(0, scaleScriptEditorUi(30, p1.fontSizeScale), 1, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            TextColor3 = Color3.fromRGB(204, 204, 204),
            TextSize = scaleScriptEditorText(16, p1.fontSizeScale),
            Font = Enum.Font.Arial,
            ZIndex = 21,
            [src.Event.MouseButton1Click] = p1.onToggleReplace
        }, {
            src.createElement(ScriptEditorDisclosureIcon, {
                zIndex = 22,
                expanded = p1.mode == "replace",
                size = v11,
                color = Color3.fromRGB(204, 204, 204)
            }),
            v33(if p1.mode == "replace" then "Hide Replace" else "Show Replace")
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            ZIndex = 21,
            Position = UDim2.fromOffset(scaleScriptEditorUi(32, p1.fontSizeScale), v8(3)),
            Size = UDim2.new(1, -scaleScriptEditorUi(36, p1.fontSizeScale), 0, v9)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, v13)
            }),
            src.createElement("TextBox", {
                [src.Ref] = v3.value,
                Size = UDim2.new(1, -v15, 0, v10),
                Text = p1.query,
                PlaceholderText = "Find",
                ClearTextOnFocus = false,
                BackgroundColor3 = Color3.fromRGB(60, 60, 60),
                BorderColor3 = Color3.fromRGB(90, 90, 90),
                BorderSizePixel = scaleScriptEditorUi(1, p1.fontSizeScale),
                TextColor3 = ColorUtil.WHITE,
                PlaceholderColor3 = Color3.fromRGB(150, 150, 150),
                TextSize = scaleScriptEditorText(13, p1.fontSizeScale),
                Font = Enum.Font.RobotoMono,
                TextXAlignment = Enum.TextXAlignment.Left,
                ZIndex = 22,
                [src.Change.Text] = function(p17) -- line: 256
                    -- upvalues: p1 (copy)
                    return p1.onQueryChanged(p17.Text)
                end,
                [src.Change.CursorPosition] = function(p18) -- line: 259
                    -- upvalues: v6 (copy)
                    if p18.CursorPosition > 0 then
                        v6.value = p18.CursorPosition
                    end
                end,
                [src.Event.FocusLost] = function(_, p20) -- line: 264
                    -- upvalues: p1 (copy), v22 (ref), UserInputService (copy)
                    if not p20 then
                        return nil
                    end

                    if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then
                        p1.onPrevious()
                    else
                        p1.onNext()
                    end

                    v22()
                end
            }, {
                src.createElement("UIPadding", {
                    PaddingLeft = UDim.new(0, v8(7)),
                    PaddingRight = UDim.new(0, v8(5))
                })
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                ZIndex = 22,
                Size = UDim2.fromOffset(v14, v10),
                Text = if p1.query == "" then "" elseif p1.matchCount > 0 then tostring(p1.activeMatch + 1) .. " / " .. tostring(p1.matchCount) else "No results",
                TextColor3 = if p1.query == "" or p1.matchCount ~= 0 then Color3.fromRGB(180, 180, 180) else Color3.fromRGB(244, 71, 71),
                TextSize = scaleScriptEditorText(12, p1.fontSizeScale),
                Font = Enum.Font.Arial
            }),
            v34("Aa", "Match Case", p1.onToggleMatchCase, p1.matchCase),
            v34("ab", "Match Whole Word", p1.onToggleWholeWord, p1.wholeWord, 26, true),
            v40("up", "Previous Match (Shift+Enter)", function() -- line: 288
                -- upvalues: v32 (copy)
                return v32(true)
            end),
            v40("down", "Next Match (Enter)", function() -- line: 291
                -- upvalues: v32 (copy)
                return v32(false)
            end),
            v34("X", "Collapse (Escape)", p1.onCollapse)
        })
    }
    local v50 = #t9
    local v51 = p1.mode == "replace" and src.createElement("Frame", {
        BackgroundTransparency = 1,
        ZIndex = 21,
        Position = UDim2.fromOffset(scaleScriptEditorUi(32, p1.fontSizeScale), v9 + scaleScriptEditorUi(5, p1.fontSizeScale)),
        Size = UDim2.new(1, -scaleScriptEditorUi(36, p1.fontSizeScale), 0, v9)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, v13)
        }),
        src.createElement("TextBox", {
            [src.Ref] = v4.value,
            Size = UDim2.new(1, -v16, 0, v10),
            Text = p1.replacement,
            PlaceholderText = "Replace",
            ClearTextOnFocus = false,
            BackgroundColor3 = Color3.fromRGB(60, 60, 60),
            BorderColor3 = Color3.fromRGB(90, 90, 90),
            BorderSizePixel = scaleScriptEditorUi(1, p1.fontSizeScale),
            TextColor3 = ColorUtil.WHITE,
            PlaceholderColor3 = Color3.fromRGB(150, 150, 150),
            TextSize = scaleScriptEditorText(13, p1.fontSizeScale),
            Font = Enum.Font.RobotoMono,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 22,
            [src.Change.Text] = function(p21) -- line: 324
                -- upvalues: p1 (copy)
                return p1.onReplacementChanged(p21.Text)
            end
        }, {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, v8(7)),
                PaddingRight = UDim.new(0, v8(5))
            })
        }),
        v34("Replace", "Replace Current Match", p1.onReplace, false, 76),
        v34("All", "Replace All Matches", p1.onReplaceAll, false, 48)
    })

    if v51 then
        t9[v50 + 1] = v51
    end

    return src.createElement("Frame", t4, t9)
end

return {
    ScriptEditorFindBar = src2.new(src)(v2)
}
