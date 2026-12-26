-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.TooltipContainer
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, UserInputService, Workspace = services.Players, services.UserInputService, services.Workspace
local getScriptDisplayName = RuntimeLib.import(script, script.Parent, "script-client-types").getScriptDisplayName
local getScriptCollaborators = RuntimeLib.import(script, script.Parent, "script-collaborator-file-indicator").getScriptCollaborators
local v1 = RuntimeLib.import(script, script.Parent, "script-editor-context-menu")
local createCloseTabContextMenuItems, getScriptEditorContextMenuSize, ScriptEditorContextMenu = v1.createCloseTabContextMenuItems, v1.getScriptEditorContextMenuSize, v1.ScriptEditorContextMenu
local ScriptEditorDisclosureIcon = RuntimeLib.import(script, script.Parent, "script-editor-disclosure-icon").ScriptEditorDisclosureIcon
local ScriptEditorResizeIndicator = RuntimeLib.import(script, script.Parent, "script-editor-resize-indicator").ScriptEditorResizeIndicator
local v2 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local scaleScriptEditorText, scaleScriptEditorUi = v2.scaleScriptEditorText, v2.scaleScriptEditorUi
local ScriptListName = RuntimeLib.import(script, script.Parent, "script-list-name").ScriptListName

local function v3(p1, p2) -- line: 28
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), Maid (copy), src (copy), Players (copy), UserInputService (copy), Workspace (copy), getScriptDisplayName (copy), getScriptCollaborators (copy), createCloseTabContextMenuItems (copy), getScriptEditorContextMenuSize (copy), ScriptEditorContextMenu (copy), ScriptEditorDisclosureIcon (copy), ScriptEditorResizeIndicator (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy), ScriptListName (copy)
    local useEffect, useState, useValue = p2.useEffect, p2.useState, p2.useValue
    local v4, v5 = useState(nil)
    local v6, v7 = useState(nil)
    local v8, v9 = useState(true)
    local v10, v11 = useState(true)
    local v12, v13 = useState(p1.initialOpenEditorsRatio)
    local v14, v15 = useState(0)
    local v16, v17 = useState(false)
    local v18, v19 = useState(false)
    local v20, v21 = useState(nil)
    local v22, v23 = useState(nil)
    local v24 = useValue(src.createRef())
    local v25 = useValue(Maid.new())
    local v26 = useValue(v12)
    local v27 = useValue(false)

    v26.value = v12

    local v28 = scaleScriptEditorUi(24, p1.fontSizeScale)
    local v29 = scaleScriptEditorUi(32, p1.fontSizeScale)
    local v30 = scaleScriptEditorUi(24, p1.fontSizeScale)
    local v31 = scaleScriptEditorUi(8, p1.fontSizeScale)

    local function v32(p3) -- line: 57
        -- upvalues: p1 (copy), v4 (copy), v5 (copy), v7 (copy)
        if v4 == nil then
            return nil
        end

        if v4 == -1 and p3 ~= "" then
            p1.onCreateScript(p3)
        end

        if v4 >= 0 and p3 ~= "" then
            p1.onRenameScript(v4, p3)
        end

        v5(nil)
        v7(nil)
    end

    local function v33() -- line: 71
        -- upvalues: v5 (copy), v7 (copy), v11 (copy), v21 (copy)
        v21(nil)
        v11(true)
        v5(-1)
        v7("New")
    end

    useEffect(function() -- line: 77
        -- upvalues: p1 (copy), v5 (copy), v7 (copy), v11 (copy), v21 (copy)
        local renameScriptRequest = p1.renameScriptRequest

        if renameScriptRequest == nil then
            return nil
        end

        v21(nil)
        v11(true)
        v5(renameScriptRequest.scriptId)
        v7("Script")
    end, { p1.renameScriptRequest })

    local v34

    local function v35(p4, p5) -- line: 88
        -- upvalues: p1 (copy), v21 (copy), v34 (ref), UserInputService (copy), Workspace (copy), getScriptEditorContextMenuSize (copy), scaleScriptEditorUi (copy)
        local MouseLocation = UserInputService:GetMouseLocation()
        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.ViewportSize
        end

        if CurrentCamera == nil then
            CurrentCamera = Vector2.new(1920, 1080)
        end

        local t1 = {
            confirmingDelete = false,
            position = Vector2.zero,
            scriptData = p4,
            keyPrefix = p5
        }
        local v36 = getScriptEditorContextMenuSize(v34(t1), p1.fontSizeScale)
        local v37 = scaleScriptEditorUi(4, p1.fontSizeScale)

        t1.position = Vector2.new(math.clamp(MouseLocation.X + v37, 0, (math.max(0, CurrentCamera.X - v36.X - v37))), (math.clamp(MouseLocation.Y + v37, 0, (math.max(0, CurrentCamera.Y - v36.Y - v37)))))
        v21(t1)
    end

    v34 = function(p6) -- line: 110
        -- upvalues: p1 (copy), v5 (copy), v7 (copy), v21 (copy), getScriptDisplayName (copy), createCloseTabContextMenuItems (copy)
        local scriptId = p6.scriptData.scriptId

        if p6.keyPrefix == "OpenEditor" then
            return createCloseTabContextMenuItems(scriptId, p1.openScripts, p1.onCloseScript, p1.onCloseScripts, p1.onSaveScript)
        end

        if p6.confirmingDelete then
            return {
                {
                    disabled = true,
                    label = "Delete " .. getScriptDisplayName(p6.scriptData.scriptName) .. "?"
                },
                {
                    label = "Delete Permanently",
                    danger = true,
                    onActivated = function() -- onActivated | line: 122
                        -- upvalues: scriptId (copy), p1 (copy)
                        return p1.onDeleteScript(scriptId)
                    end
                },
                {
                    label = "Cancel",
                    onActivated = function() -- onActivated | line: 127
                        -- upvalues: v21 (copy)
                        return v21(nil)
                    end
                }
            }
        end

        local t4 = {
            label = "Open",
            onActivated = function() -- onActivated | line: 134
                -- upvalues: scriptId (copy), p1 (copy)
                return p1.onOpenScript(scriptId)
            end
        }
        local t5 = {
            label = "Save",
            shortcut = "Ctrl+S",
            onActivated = function() -- onActivated | line: 141
                -- upvalues: scriptId (copy), p1 (copy)
                return p1.onSaveScript(scriptId)
            end
        }
        local t6 = {
            label = "Save All",
            onActivated = p1.onSaveAll
        }
        local t7 = {
            label = "Close Editor"
        }
        local v45 = false

        for v46, v47 in p1.openScripts do
            local _ = v46 - 1

            if v47.scriptId == scriptId then
                v45 = true
                break
            end
        end

        t7.disabled = not v45

        t7.onActivated = function() -- line: 167
            -- upvalues: scriptId (copy), p1 (copy)
            return p1.onCloseScript(scriptId)
        end

        return {
            t4,
            t5,
            t6,
            t7,
            {
                label = "Rename File",
                shortcut = "F2",
                dividerBefore = true,
                onActivated = function() -- onActivated | line: 174
                    -- upvalues: p6 (copy), scriptId (copy), v5 (copy), v7 (copy)
                    v5(scriptId)
                    v7(p6.keyPrefix)
                end
            },
            {
                label = "Delete File",
                danger = true,
                onActivated = function() -- onActivated | line: 181
                    -- upvalues: p6 (copy), v21 (copy)
                    local t10 = {}

                    for v48, v49 in p6 do
                        t10[v48] = v49
                    end

                    t10.confirmingDelete = true

                    return v21(t10)
                end
            }
        }
    end

    local function v50(p7, p8, p9) -- line: 191
        -- upvalues: p1 (copy), v4 (copy), v6 (copy), v28 (copy), v32 (copy), v35 (copy), src (copy), getScriptCollaborators (copy), scaleScriptEditorText (copy), ScriptListName (copy)
        return src.createFragment({
            [p9 .. "-" .. tostring(p7.scriptId)] = src.createElement(ScriptListName, {
                scriptData = p7,
                selected = p1.openScriptId == p7.scriptId,
                editingName = v4 == p7.scriptId and v6 == p9,
                TextSize = scaleScriptEditorText(13, p1.fontSizeScale),
                Size = UDim2.new(1, 0, 0, v28),
                LayoutOrder = p8,
                stopEditingName = v32,
                onOpenScript = p1.onOpenScript,
                onContextMenu = function(p10) -- onContextMenu | line: 202
                    -- upvalues: p9 (copy), v35 (copy)
                    return v35(p10, p9)
                end,
                getScriptNameColor = p1.getScriptNameColor,
                collaborators = getScriptCollaborators(p7.scriptId, p1.collaborationParticipants, p1.collaborationPresences, p1.collaborationConnectionId),
                fontSizeScale = p1.fontSizeScale
            })
        })
    end

    useEffect(function() -- line: 211
        -- upvalues: p1 (copy), v15 (copy), v24 (copy), v25 (copy), v26 (copy), v27 (copy)
        local v52 = v24.value:getValue()

        local function v53() -- line: 213
            -- upvalues: v52 (copy), v15 (copy)
            local v54 = v52

            if v52 ~= nil then
                v54 = v52.AbsoluteSize.Y
            end

            if v54 == nil then
                v54 = 0
            end

            return v15(v54)
        end

        local v55 = if v52 == nil then v52 else v52:GetPropertyChangedSignal("AbsoluteSize"):Connect(v53)
        local v56 = if v52 == nil then v52 else v52.AbsoluteSize.Y

        if v56 == nil then
            v56 = 0
        end

        v15(v56)

        return function() -- line: 230
            -- upvalues: v55 (copy), p1 (copy), v25 (copy), v26 (copy), v27 (copy)
            if v27.value then
                p1.onOpenEditorsRatioChanged(v26.value)
            end

            if v55 ~= nil then
                v55:Disconnect()
            end

            v25.value:DoCleaning()
        end
    end, {})

    local function v57(p11) -- line: 250
        -- upvalues: p1 (copy), v13 (copy), v19 (copy), v24 (copy), v25 (copy), v26 (copy), v27 (copy), v28 (copy), v30 (copy), UserInputService (copy)
        if p11.UserInputType ~= Enum.UserInputType.MouseButton1 and p11.UserInputType ~= Enum.UserInputType.Touch then
            return nil
        end

        local v58 = v24.value:getValue()
        local Y, Y2

        if not v58 or v58.AbsoluteSize.Y <= 0 then
            return nil
        else
            v25.value:DoCleaning()
            v27.value = true
            v19(true)
            Y = v58.AbsoluteSize.Y
            Y2 = if p11.UserInputType == Enum.UserInputType.Touch then p11.Position.Y else UserInputService:GetMouseLocation().Y
        end

        local value = v26.value

        if not (Y <= 0) then
            local v62 = math.min(v30 + v28 * 2, Y / 2) / Y

            value = math.clamp(value, v62, 1 - v62)
        end

        local v64 = Y * value
        local v67 = math.min(v30 + v28 * 2, Y / 2)
        local v68 = v26.value

        v25.value:GiveTask(UserInputService.InputChanged:Connect(function(p12) -- line: 267
            -- upvalues: p11 (copy), Y (ref), v64 (copy), v67 (copy), v68 (ref), Y2 (ref), v13 (copy), v26 (copy), UserInputService (copy)
            if p12.UserInputType ~= Enum.UserInputType.MouseMovement and (p11.UserInputType ~= Enum.UserInputType.Touch or p12 ~= p11) then
                return nil
            end

            v68 = math.clamp(v64 + (if p11.UserInputType == Enum.UserInputType.Touch then p12.Position.Y else UserInputService:GetMouseLocation().Y) - Y2, v67, Y - v67) / Y
            v26.value = v68
            v13(v68)
        end))
        v25.value:GiveTask(UserInputService.InputEnded:Connect(function(p13) -- line: 277
            -- upvalues: p11 (copy), v68 (ref), p1 (copy), v19 (copy), v25 (copy), v27 (copy)
            if (p11.UserInputType ~= Enum.UserInputType.MouseButton1 or p13.UserInputType ~= Enum.UserInputType.MouseButton1) and p13 ~= p11 then
                return
            end

            p1.onOpenEditorsRatioChanged(v68)
            v27.value = false
            v25.value:DoCleaning()
            v19(false)
        end))
    end

    local v71 = v8 and v10
    local v72, v73

    if not (v14 <= 0) then
        v73 = v30 + v28 * 2
        v73 = math.min(v73, v14 / 2) / v14
        v72 = 1 - v73
        v12 = math.clamp(v12, v73, v72)
    end

    local v75

    if v71 then
        v14 = UDim2.new(1, 0, v12, 0)
        v75 = UDim2.new(0, 0, v12, 0)
        v73 = UDim2.new(1, 0, 1 - v12, 0)
    else
        v14 = if v8 then UDim2.new(1, 0, 1, -v30) else UDim2.new(1, 0, 0, v30)
        v75 = if v8 then UDim2.new(0, 0, 1, -v30) else UDim2.fromOffset(0, v30)
        v73 = if v10 then UDim2.new(1, 0, 1, -v30) else UDim2.new(1, 0, 0, v30)
    end

    local v76 = #p1.openScripts * v28
    local v77 = #p1.availableScripts + 1

    v72 = if v4 == -1 then 1 else 0

    local v78 = (v77 + v72) * v28
    local v80 = math.max(18, (math.round(18 * p1.fontSizeScale)))
    local v82 = math.max(5, (math.round(5 * p1.fontSizeScale)))

    v72 = v80 + v82

    local v85 = math.max(11, (math.round(11 * p1.fontSizeScale)))
    local v86 = ColorUtil.hexColor(13421772)

    local v84 = function(p14, p15, p16) -- line: 298
        -- upvalues: p1 (copy), v22 (copy), v23 (copy), v30 (copy), v80 (copy), v82 (copy), v85 (copy), v86 (copy), AutoSizedText (copy), ColorUtil (copy), TooltipContainer (copy), src (copy), scaleScriptEditorText (copy)
        return src.createFragment({
            [p14] = src.createElement("TextButton", {
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -v82, 0, v30 / 2),
                Size = UDim2.fromOffset(v80, v80),
                BackgroundColor3 = ColorUtil.hexColor(3355443),
                BackgroundTransparency = v22 == p14 and 0 or 1,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                ZIndex = 2,
                [src.Event.MouseButton1Click] = p16,
                [src.Event.MouseEnter] = function() -- line: 311
                    -- upvalues: p14 (copy), v23 (copy)
                    return v23(p14)
                end,
                [src.Event.MouseLeave] = function() -- line: 314
                    -- upvalues: v23 (copy)
                    return v23(nil)
                end
            }, {
                if p14 == "new-file" then src.createFragment({
                    src.createElement("Frame", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 3,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, -1, 0.5, 0),
                        Size = UDim2.fromOffset(v85 - 3, v85)
                    }, {
                        src.createElement("UIStroke", {
                            Thickness = 1,
                            Color = v86
                        })
                    }),
                    src.createElement("TextLabel", {
                        BackgroundTransparency = 0,
                        BorderSizePixel = 0,
                        Text = "+",
                        ZIndex = 4,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 3, 0.5, 3),
                        Size = UDim2.fromOffset(v85 - 3, v85 - 3),
                        BackgroundColor3 = ColorUtil.hexColor(1579032),
                        TextColor3 = v86,
                        TextSize = scaleScriptEditorText(11, p1.fontSizeScale),
                        Font = Enum.Font.ArialBold
                    })
                }) else src.createElement("Frame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromOffset(v85, v85)
                }, {
                    src.createElement("UIStroke", {
                        Thickness = 1,
                        Color = v86
                    }),
                    src.createElement("Frame", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 4,
                        AnchorPoint = Vector2.new(0.5, 0),
                        Position = UDim2.fromScale(0.5, 0),
                        Size = UDim2.new(0.5, 0, 0.35, 0)
                    }, {
                        src.createElement("UIStroke", {
                            Thickness = 1,
                            Color = v86
                        })
                    }),
                    src.createElement("Frame", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 4,
                        AnchorPoint = Vector2.new(0.5, 1),
                        Position = UDim2.new(0.5, 0, 1, -2),
                        Size = UDim2.new(0.55, 0, 0.3, 0)
                    }, {
                        src.createElement("UIStroke", {
                            Thickness = 1,
                            Color = v86
                        })
                    })
                }),
                src.createElement(TooltipContainer, {
                    PositionOffset = Vector2.new(0, 4)
                }, {
                    src.createElement(AutoSizedText, {
                        Text = p15,
                        Font = Enum.Font.SourceSansSemibold,
                        TextSize = scaleScriptEditorText(14, p1.fontSizeScale),
                        Limits = Vector2.new(160, 40)
                    })
                })
            })
        })
    end

    local v83 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.hexColor(1579032)
    }
    local t15 = {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = "EXPLORER",
            Size = UDim2.new(1, 0, 0, v29),
            TextColor3 = ColorUtil.hexColor(12303291),
            TextSize = scaleScriptEditorText(12, p1.fontSizeScale),
            Font = Enum.Font.Arial,
            TextXAlignment = Enum.TextXAlignment.Left
        }, {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, 16)
            })
        })
    }
    local v88 = #t15
    local t16 = {
        [src.Ref] = v24.value,
        Position = UDim2.fromOffset(0, v29),
        Size = UDim2.new(1, 0, 1, -v29),
        BackgroundTransparency = 1,
        BorderSizePixel = 0
    }

    v29 = {}

    local v89 = #v29
    local v90, v91, v92, v93, v94

    if v8 then
        v92 = p1.openScripts
        v93 = #v92
        v90 = table.create(v93)

        for v95, v96 in v92 do
            v90[v95] = v50(v96, v95 - 1, "OpenEditor")
        end

        v91 = {
            BackgroundTransparency = 1,
            Active = true,
            ScrollingEnabled = true,
            ScrollBarThickness = 8,
            ScrollBarImageTransparency = 0.4,
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(0, v30),
            Size = UDim2.new(1, 0, 1, -v30),
            AutomaticCanvasSize = Enum.AutomaticSize.None,
            CanvasSize = UDim2.fromOffset(0, v76),
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ElasticBehavior = Enum.ElasticBehavior.Never,
            VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
        }
        v92 = {
            src.createElement("UIListLayout", {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical
            })
        }
        v93 = #v92

        for v97, v98 in v90 do
            v92[v93 + v97] = v98
        end

        v94 = src.createFragment({
            Contents = src.createElement("ScrollingFrame", v91, v92)
        })
    else
        v94 = v8
    end

    v76 = {
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = v14,
        BackgroundColor3 = ColorUtil.hexColor(1579032)
    }
    v91 = src.createElement
    v93 = {
        Size = UDim2.new(1, -v72, 0, v30),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        TextColor3 = ColorUtil.hexColor(13421772),
        TextSize = scaleScriptEditorText(12, p1.fontSizeScale),
        Font = Enum.Font.ArialBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false
    }

    v93[src.Event.MouseButton1Click] = function() -- line: 485
        -- upvalues: v8 (copy), v9 (copy)
        return v9(not v8)
    end

    v14 = {
        Header = v91("TextButton", v93, {
            src.createElement(ScriptEditorDisclosureIcon, {
                expanded = v8,
                size = v31,
                position = UDim2.new(0, 12, 0.5, 0),
                color = ColorUtil.hexColor(13421772)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                Text = "OPEN EDITORS",
                Position = UDim2.fromOffset(24, 0),
                Size = UDim2.new(1, -24, 1, 0),
                TextColor3 = ColorUtil.hexColor(13421772),
                TextSize = scaleScriptEditorText(12, p1.fontSizeScale),
                Font = Enum.Font.ArialBold,
                TextXAlignment = Enum.TextXAlignment.Left
            })
        }),
        v84("save-all", "Save All", p1.onSaveAll)
    }
    v92 = #v14

    if v94 then
        v14[v92 + 1] = v94
    end

    v29.OpenEditorsPanel = src.createElement("Frame", v76, v14)

    local MouseButton1Click, t17

    if v10 then
        v94 = p1.availableScripts
        v90 = #v94
        v91 = table.create(v90)

        for v99, v100 in v94 do
            v91[v99] = v50(v100, v99 - 1, "Script")
        end

        v94 = {
            BackgroundTransparency = 1,
            Active = true,
            ScrollingEnabled = true,
            ScrollBarThickness = 8,
            ScrollBarImageTransparency = 0.4,
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(0, v30),
            Size = UDim2.new(1, 0, 1, -v30),
            AutomaticCanvasSize = Enum.AutomaticSize.None,
            CanvasSize = UDim2.fromOffset(0, v78),
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ElasticBehavior = Enum.ElasticBehavior.Never,
            VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
        }
        v76 = {
            src.createElement("UIListLayout", {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical
            })
        }

        local v101 = #v76

        for v102, v103 in v91 do
            v76[v101 + v102] = v103
        end

        v91 = #v76

        if v4 == -1 then
            v90 = src.createFragment
            v93 = {}
            MouseButton1Click = src.createElement
            t17 = {
                editingName = true,
                selected = false,
                TextSize = scaleScriptEditorText(13, p1.fontSizeScale),
                Size = UDim2.new(1, 0, 0, v28),
                LayoutOrder = #p1.availableScripts,
                stopEditingName = v32,
                onOpenScript = p1.onOpenScript
            }

            function t17.onContextMenu(p17) -- line: 560
                -- upvalues: v35 (copy)
                return v35(p17, "New")
            end

            t17.getScriptNameColor = p1.getScriptNameColor
            v93.NewScriptName = MouseButton1Click(ScriptListName, t17)
            v14 = v90(v93)
        else
            v14 = false
        end

        if v14 then
            v76[v91 + 1] = v14
        end

        v91 = #v76
        v76.NewScriptButton = src.createElement("TextButton", {
            Text = "New script...",
            BackgroundColor3 = ColorUtil.hexColor(1579032),
            Font = Enum.Font.Arial,
            TextSize = scaleScriptEditorText(13, p1.fontSizeScale),
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = UDim2.new(1, 0, 0, v28),
            TextColor3 = ColorUtil.hexColor(8750469),
            LayoutOrder = #p1.availableScripts + 1,
            TextTruncate = Enum.TextTruncate.AtEnd,
            BorderSizePixel = 0,
            [src.Event.MouseButton1Click] = v33
        }, {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, 22),
                PaddingRight = UDim.new(0, 8)
            })
        })
        v92 = src.createFragment({
            Contents = src.createElement("ScrollingFrame", v94, v76)
        })
    else
        v92 = v10
    end

    v78 = {
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Position = v75,
        Size = v73,
        BackgroundColor3 = ColorUtil.hexColor(1579032)
    }
    v90 = src.createElement
    MouseButton1Click = {
        Size = UDim2.new(1, -v72, 0, v30),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        TextColor3 = ColorUtil.hexColor(13421772),
        TextSize = scaleScriptEditorText(12, p1.fontSizeScale),
        Font = Enum.Font.ArialBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false
    }

    MouseButton1Click[src.Event.MouseButton1Click] = function() -- line: 610
        -- upvalues: v5 (copy), v7 (copy), v10 (copy), v11 (copy)
        if v10 then
            v5(nil)
            v7(nil)
        end

        v11(not v10)
    end

    v73 = {
        Header = v90("TextButton", MouseButton1Click, {
            src.createElement(ScriptEditorDisclosureIcon, {
                expanded = v10,
                size = v31,
                position = UDim2.new(0, 12, 0.5, 0),
                color = ColorUtil.hexColor(13421772)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                Text = "SCRIPTS",
                Position = UDim2.fromOffset(24, 0),
                Size = UDim2.new(1, -24, 1, 0),
                TextColor3 = ColorUtil.hexColor(13421772),
                TextSize = scaleScriptEditorText(12, p1.fontSizeScale),
                Font = Enum.Font.ArialBold,
                TextXAlignment = Enum.TextXAlignment.Left
            })
        }),
        v84("new-file", "New File", v33)
    }
    v84 = #v73

    if v92 then
        v73[v84 + 1] = v92
    end

    v29.ScriptsPanel = src.createElement("Frame", v78, v73)

    local createElement, v104

    if v71 then
        local t18 = {
            Position = UDim2.new(0, 0, v12, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.new(1, 0, 0, 12),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "",
            Active = true,
            AutoButtonColor = false,
            ZIndex = 20,
            [src.Event.InputBegan] = function(_, p19) -- line: 654
                -- upvalues: v57 (copy)
                return v57(p19)
            end,
            [src.Event.MouseEnter] = function() -- line: 657
                -- upvalues: v17 (copy)
                return v17(true)
            end,
            [src.Event.MouseLeave] = function() -- line: 660
                -- upvalues: v17 (copy)
                return v17(false)
            end
        }
        local t19 = {}

        createElement = src.createElement

        local t21 = {
            createElement("Frame", {
                BorderSizePixel = 0,
                ZIndex = 21,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.new(1, 0, 0, (v16 or v18) and 2 or 1),
                BackgroundColor3 = ColorUtil.hexColor((v16 or v18) and 31436 or 3618615)
            })
        }

        for v105, v106 in t21 do
            t19[v105] = v106
        end

        v78 = #t19

        if v16 or v18 then
            v18 = src.createElement(ScriptEditorResizeIndicator, {
                direction = "horizontal",
                zIndex = 22,
                position = UDim2.fromScale(0.5, 0.5)
            })
        end

        if v18 then
            t19[v78 + 1] = v18
        end

        v104 = src.createFragment({
            SectionResizeHandle = src.createElement("TextButton", t18, t19)
        })
    else
        v104 = v71
    end

    if v104 then
        v29[v89 + 1] = v104
    end

    t15[v88 + 1] = src.createElement("Frame", t16, v29)

    if v20 ~= nil then
        v104 = src.createElement(src.Portal, {
            target = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
        }, {
            src.createElement("ScreenGui", {
                IgnoreGuiInset = true,
                ResetOnSpawn = false,
                DisplayOrder = 100003,
                ZIndexBehavior = "Sibling"
            }, {
                src.createElement(ScriptEditorContextMenu, {
                    position = v20.position,
                    items = v34(v20),
                    fontSizeScale = p1.fontSizeScale,
                    onDismiss = function() -- onDismiss | line: 704
                        -- upvalues: v21 (copy)
                        return v21(nil)
                    end
                })
            })
        })
    else
        v104 = false
    end

    if v104 then
        t15[v88 + 2] = v104
    end

    return src.createElement("Frame", v83, t15)
end

return {
    ScriptList = src2.new(src)(v3, {
        componentType = "PureComponent"
    })
}
