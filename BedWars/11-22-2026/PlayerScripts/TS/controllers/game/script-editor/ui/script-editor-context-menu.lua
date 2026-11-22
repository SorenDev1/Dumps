-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, UserInputService = services.ContextActionService, services.UserInputService
local v1 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local scaleScriptEditorText, scaleScriptEditorUi = v1.scaleScriptEditorText, v1.scaleScriptEditorUi
local n1 = 0
local v2 = false
local n2 = 0

local function getScriptEditorContextMenuSize(p1, p2) -- line: 41
    -- upvalues: scaleScriptEditorUi (copy)
    local v3 = scaleScriptEditorUi(26, p2)
    local v4 = scaleScriptEditorUi(7, p2)
    local v5 = scaleScriptEditorUi(4, p2) * 2

    for _, v6 in p1 do
        v5 += v3 + (if v6.dividerBefore then v4 else 0)
    end

    return Vector2.new(scaleScriptEditorUi(220, p2), v5)
end

local function createCloseTabContextMenuItems(p3, p4, p5, p6, p7) -- line: 51
    local n3 = -1

    for v7, v8 in p4 do
        local _ = v7 - 1

        if v8.scriptId == p3 == true then
            n3 = v7 - 1
            break
        end
    end

    local v9 = p4[n3 + 1]
    local t1 = {}
    local n4 = 0

    for v10, v11 in p4 do
        local _ = v10 - 1

        if v11.scriptId ~= p3 == true then
            n4 += 1
            t1[n4] = v11
        end
    end

    local t2 = {}
    local n5 = 0

    for v12, v13 in p4 do
        if n3 < v12 - 1 == true then
            n5 += 1
            t2[n5] = v13
        end
    end

    local function v14(p8) -- line: 98
        return not p8.editInProgress
    end

    local t3 = {}
    local n6 = 0

    for v15, v16 in p4 do
        local _ = v15 - 1

        if not v16.editInProgress == true then
            n6 += 1
            t3[n6] = v16
        end
    end

    local t4 = {}

    if p7 ~= nil then
        table.insert(t4, {
            label = "Save",
            shortcut = "Ctrl+S",
            disabled = v9 == nil or not v9.editInProgress,
            onActivated = function() -- onActivated | line: 118
                -- upvalues: p3 (copy), p7 (copy)
                return p7(p3)
            end
        })
    end

    local t6 = {
        label = "Close",
        shortcut = "Ctrl+F4",
        dividerBefore = p7 ~= nil,
        onActivated = function() -- onActivated | line: 128
            -- upvalues: p3 (copy), p5 (copy)
            return p5(p3)
        end
    }
    local t7 = {
        label = "Close Others",
        disabled = #t1 == 0,
        onActivated = function() -- onActivated | line: 135
            -- upvalues: p6 (copy), t1 (copy)
            local function v17(p9) -- line: 137
                return p9.scriptId
            end

            local v18 = table.create(#t1)

            for v19, v20 in t1 do
                local _ = v19 - 1

                v18[v19] = v20.scriptId
            end

            return p6(v18)
        end
    }
    local t8 = {
        label = "Close to the Right",
        disabled = #t2 == 0,
        onActivated = function() -- onActivated | line: 152
            -- upvalues: p6 (copy), t2 (copy)
            local function v21(p10) -- line: 154
                return p10.scriptId
            end

            local v22 = table.create(#t2)

            for v23, v24 in t2 do
                local _ = v23 - 1

                v22[v23] = v24.scriptId
            end

            return p6(v22)
        end
    }
    local t9 = {
        label = "Close Saved",
        shortcut = "Ctrl+K U",
        disabled = #t3 == 0,
        onActivated = function() -- onActivated | line: 170
            -- upvalues: p6 (copy), t3 (copy)
            local function v25(p11) -- line: 172
                return p11.scriptId
            end

            local v26 = table.create(#t3)

            for v27, v28 in t3 do
                local _ = v27 - 1

                v26[v27] = v28.scriptId
            end

            return p6(v26)
        end
    }
    local t10 = {
        label = "Close All",
        shortcut = "Ctrl+K W",
        onActivated = function() -- onActivated | line: 187
            -- upvalues: p4 (copy), p6 (copy)
            local function v29(p12) -- line: 190
                return p12.scriptId
            end

            local v30 = table.create(#p4)

            for v31, v32 in p4 do
                local _ = v31 - 1

                v30[v31] = v32.scriptId
            end

            return p6(v30)
        end
    }

    table.insert(t4, t6)
    table.insert(t4, t7)
    table.insert(t4, t8)
    table.insert(t4, t9)
    table.insert(t4, t10)

    return t4
end

local function v33(p13, p14) -- line: 211
    -- upvalues: ColorUtil (copy), src (copy), ContextActionService (copy), UserInputService (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy), n1 (ref), v2 (ref), n2 (ref), getScriptEditorContextMenuSize (copy)
    local useEffect, useValue = p14.useEffect, p14.useValue
    local v34 = n1

    n1 += 1

    local v35 = useValue("ScriptEditorContextMenuEscape-" .. tostring(v34))

    useEffect(function() -- line: 217
        -- upvalues: p13 (copy), v35 (copy), ContextActionService (copy), UserInputService (copy), v2 (ref), n2 (ref)
        ContextActionService:BindActionAtPriority(v35.value, function(_, p16) -- line: 218
            -- upvalues: p13 (copy), UserInputService (copy), v2 (ref), n2 (ref)
            if p16 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Sink
            end

            v2 = true
            n2 += 1

            local v36 = n2

            task.spawn(function() -- line: 25
                -- upvalues: v36 (copy), UserInputService (copy), v2 (ref), n2 (ref)
                task.wait()

                while UserInputService:IsKeyDown(Enum.KeyCode.Escape) do
                    task.wait()
                end

                if v36 == n2 then
                    v2 = false
                end
            end)
            p13.onDismiss()

            return Enum.ContextActionResult.Sink
        end, false, Enum.ContextActionPriority.High.Value + 100, Enum.KeyCode.Escape)

        return function() -- line: 225
            -- upvalues: v35 (copy), ContextActionService (copy)
            return ContextActionService:UnbindAction(v35.value)
        end
    end, { p13.onDismiss })

    local v37 = scaleScriptEditorUi(26, p13.fontSizeScale)
    local v38 = scaleScriptEditorUi(7, p13.fontSizeScale)
    local v39 = scaleScriptEditorUi(4, p13.fontSizeScale)
    local v40 = getScriptEditorContextMenuSize(p13.items, p13.fontSizeScale)
    local _math = math
    local Y = v40.Y
    local _math2 = math
    local maxHeight = p13.maxHeight

    if maxHeight == nil then
        maxHeight = v40.Y
    end

    local v41 = _math2.max(1, maxHeight)
    local v42 = _math.min(Y, v41)
    local v43 = v42 < v40.Y
    local t11 = {
        ContextMenuDismiss = src.createFragment({
            ContextMenuDismiss = src.createElement("TextButton", {
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 90,
                [src.Event.MouseButton1Click] = p13.onDismiss,
                [src.Event.MouseButton2Click] = p13.onDismiss
            })
        })
    }
    local _ = #t11
    local t12 = {
        BorderSizePixel = 0,
        ZIndex = 91,
        Position = UDim2.fromOffset(p13.position.X, p13.position.Y),
        Size = UDim2.fromOffset(v40.X, v42),
        BackgroundColor3 = ColorUtil.hexColor(2434342)
    }
    local t13 = {
        src.createElement("UIStroke", {
            Color = ColorUtil.hexColor(4539717),
            Thickness = scaleScriptEditorUi(1, p13.fontSizeScale)
        })
    }
    local v44 = #t13
    local items = p13.items

    local function v45(p17, p18) -- line: 272
        -- upvalues: p13 (copy), v37 (copy), v38 (copy), ColorUtil (copy), src (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy)
        local t14 = {}
        local v46 = #t14
        local v47 = p17.dividerBefore and src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 92,
            Size = UDim2.new(1, 0, 0, v38),
            LayoutOrder = p18 * 2
        }, {
            src.createElement("Frame", {
                BorderSizePixel = 0,
                ZIndex = 92,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.new(1, 0, 0, scaleScriptEditorUi(1, p13.fontSizeScale)),
                BackgroundColor3 = ColorUtil.hexColor(4539717)
            })
        })

        if v47 then
            t14[v46 + 1] = v47
        end

        local v48 = #t14
        local v49 = p17.checkState ~= nil

        if v49 then
            local t15 = {
                BorderSizePixel = 0,
                ZIndex = 93,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, scaleScriptEditorUi(9, p13.fontSizeScale), 0.5, 0),
                Size = UDim2.fromOffset(scaleScriptEditorUi(16, p13.fontSizeScale), scaleScriptEditorUi(16, p13.fontSizeScale)),
                BackgroundColor3 = if p17.checkState == "checked" then ColorUtil.hexColor(15921906) else ColorUtil.hexColor(2434342)
            }
            local t17 = {
                src.createElement("UIStroke", {
                    Color = ColorUtil.hexColor(p17.checkState == "checked" and 15921906 or 5658198),
                    Thickness = scaleScriptEditorUi(1, p13.fontSizeScale)
                })
            }
            local v50 = #t17
            local v51 = p17.checkState ~= "unchecked" and src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                ZIndex = 94,
                Size = UDim2.fromScale(1, 1),
                Text = p17.checkState == "checked" and "✓" or "−",
                TextColor3 = if p17.checkState == "checked" then ColorUtil.hexColor(2434342) else ColorUtil.hexColor(13421772),
                TextSize = scaleScriptEditorText(12, p13.fontSizeScale),
                Font = Enum.Font.ArialBold
            })

            if v51 then
                t17[v50 + 1] = v51
            end

            v49 = src.createElement("Frame", t15, t17)
        end

        local t19 = {
            Size = UDim2.new(1, 0, 0, v37),
            BackgroundColor3 = ColorUtil.hexColor(608113),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Active = not p17.disabled,
            Text = "",
            TextColor3 = if p17.disabled then ColorUtil.hexColor(6974058) elseif p17.danger then ColorUtil.hexColor(16025457) else ColorUtil.hexColor(13421772),
            TextSize = scaleScriptEditorText(13, p13.fontSizeScale),
            Font = Enum.Font.Arial,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = p18 * 2 + 1,
            ZIndex = 92,
            [src.Event.MouseEnter] = function(p19) -- line: 340
                -- upvalues: p17 (copy)
                if not p17.disabled then
                    p19.BackgroundTransparency = 0
                end
            end,
            [src.Event.MouseLeave] = function(p20) -- line: 345
                p20.BackgroundTransparency = 1

                return p20.BackgroundTransparency
            end,
            [src.Event.MouseButton1Click] = function() -- line: 349
                -- upvalues: p17 (copy), p13 (copy)
                if p17.disabled then
                    return nil
                end

                if not p17.keepOpen then
                    p13.onDismiss()
                end

                local onActivated = p17.onActivated

                if onActivated ~= nil then
                    onActivated()
                end
            end
        }
        local t21 = {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                ZIndex = 93,
                Position = UDim2.fromOffset(scaleScriptEditorUi(p17.checkState == nil and 12 or 34, p13.fontSizeScale), 0),
                Size = UDim2.new(1, -scaleScriptEditorUi(p17.checkState == nil and 24 or 46, p13.fontSizeScale), 1, 0),
                Text = p17.label,
                TextColor3 = if p17.disabled then ColorUtil.hexColor(6974058) elseif p17.danger then ColorUtil.hexColor(16025457) else ColorUtil.hexColor(13421772),
                TextSize = scaleScriptEditorText(13, p13.fontSizeScale),
                Font = Enum.Font.Arial,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd
            })
        }
        local v52 = #t21

        if v49 then
            t21[v52 + 1] = v49
        end

        local v53 = #t21
        local v54 = p17.shortcut ~= nil and src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            ZIndex = 93,
            Size = UDim2.new(1, -scaleScriptEditorUi(12, p13.fontSizeScale), 1, 0),
            Text = p17.shortcut,
            TextColor3 = if p17.disabled then ColorUtil.hexColor(6974058) else ColorUtil.hexColor(10066329),
            TextSize = scaleScriptEditorText(12, p13.fontSizeScale),
            Font = Enum.Font.Arial,
            TextXAlignment = Enum.TextXAlignment.Right
        })

        if v54 then
            t21[v53 + 1] = v54
        end

        t14[v48 + 1] = src.createElement("TextButton", t19, t21)

        return src.createFragment({
            [tostring(p18) .. "-" .. p17.label] = src.createFragment(t14)
        })
    end

    local v55 = table.create(#items)

    for v56, v57 in items do
        v55[v56] = v45(v57, v56 - 1, items)
    end

    local t23 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 91,
        Size = UDim2.fromScale(1, 1),
        CanvasSize = UDim2.fromOffset(0, v40.Y),
        AutomaticCanvasSize = Enum.AutomaticSize.None,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollingEnabled = v43,
        ElasticBehavior = Enum.ElasticBehavior.Never,
        ScrollBarThickness = if v43 then scaleScriptEditorUi(6, p13.fontSizeScale) else 0
    }
    local t24 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, v39),
            PaddingBottom = UDim.new(0, v39)
        }),
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v58 = #t24

    for v59, v60 in v55 do
        t24[v58 + v59] = v60
    end

    t13[v44 + 1] = src.createElement("ScrollingFrame", t23, t24)
    t11.ContextMenu = src.createFragment({
        ContextMenu = src.createElement("Frame", t12, t13)
    })

    return src.createFragment(t11)
end

return {
    getScriptEditorContextMenuSize = getScriptEditorContextMenuSize,
    createCloseTabContextMenuItems = createCloseTabContextMenuItems,
    isScriptEditorContextMenuEscapeClaimed = function() -- line: 18
        -- upvalues: v2 (ref)
        return v2
    end,
    getScriptEditorContextMenuWidth = function(p21) -- line: 35
        -- upvalues: scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(220, p21)
    end,
    getScriptEditorContextMenuRowHeight = function(p22) -- line: 38
        -- upvalues: scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(26, p22)
    end,
    ScriptEditorContextMenu = src2.new(src)(v33)
}
