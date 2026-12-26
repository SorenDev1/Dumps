-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TextService, TweenService, UserInputService = services.Players, services.TextService, services.TweenService, services.UserInputService
local Workspace = services.Workspace
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local getScriptDisplayName = RuntimeLib.import(script, script.Parent, "script-client-types").getScriptDisplayName
local v1 = RuntimeLib.import(script, script.Parent, "script-collaborator-file-indicator")
local getScriptCollaboratorIndicatorWidth, getScriptCollaborators, SCRIPT_COLLABORATION_COLORS, ScriptCollaboratorFileIndicator = v1.getScriptCollaboratorIndicatorWidth, v1.getScriptCollaborators, v1.SCRIPT_COLLABORATION_COLORS, v1.ScriptCollaboratorFileIndicator
local v2 = RuntimeLib.import(script, script.Parent, "script-editor-context-menu")
local createCloseTabContextMenuItems, getScriptEditorContextMenuSize, ScriptEditorContextMenu = v2.createCloseTabContextMenuItems, v2.getScriptEditorContextMenuSize, v2.ScriptEditorContextMenu
local v3 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local scaleScriptEditorText, scaleScriptEditorUi = v3.scaleScriptEditorText, v3.scaleScriptEditorUi
local v4 = ColorUtil.hexColor(2434342)
local v5 = ColorUtil.hexColor(3355447)
local v6 = ColorUtil.hexColor(3618621)
local v7 = ColorUtil.hexColor(4605511)
local v8 = ColorUtil.hexColor(31436)

local function v9(p1) -- line: 39
    if p1.UserInputType == Enum.UserInputType.MouseButton1 or p1.UserInputType == Enum.UserInputType.MouseButton2 then
        return true
    end

    return p1.UserInputType == Enum.UserInputType.Touch
end

local function v10(p2) -- line: 42
    -- upvalues: UserInputService (copy)
    if p2.UserInputType == Enum.UserInputType.Touch then
        return (Vector2.new(p2.Position.X, p2.Position.Y))
    end

    return (UserInputService:GetMouseLocation())
end

local function v11(p3, p4) -- line: 45
    if p3 ~= nil and p3.Visible then
        local AbsolutePosition, AbsoluteSize = p3.AbsolutePosition, p3.AbsoluteSize
        local v12 = p4.X >= AbsolutePosition.X and p4.X <= AbsolutePosition.X + AbsoluteSize.X and p4.Y >= AbsolutePosition.Y and p4.Y <= AbsolutePosition.Y + AbsoluteSize.Y

        return v12
    end

    return false
end

local function getTabWidth(p5, p6, p7, p8) -- line: 53
    -- upvalues: TextService (copy)
    local v13 = TextService:GetTextSize(p5, p7, Enum.Font.Arial, Vector2.new(10000, 10000)).X + p8
    local v14 = TextService:GetTextSize("Script", p7, Enum.Font.Arial, Vector2.new(10000, 10000)).X + p8
    local v15 = TextService:GetTextSize("GameDamageHandler", p7, Enum.Font.Arial, Vector2.new(10000, 10000)).X + p8

    if p6 then
        v15 = 1e999
    end

    return (math.clamp(v13, v14, v15))
end

local function v16(p9, p10) -- line: 59
    -- upvalues: ColorUtil (copy), src (copy), Players (copy), TextService (copy), TweenService (copy), UserInputService (copy), Workspace (copy), BedwarsImageId (copy), getScriptDisplayName (copy), getScriptCollaboratorIndicatorWidth (copy), getScriptCollaborators (copy), SCRIPT_COLLABORATION_COLORS (copy), ScriptCollaboratorFileIndicator (copy), createCloseTabContextMenuItems (copy), getScriptEditorContextMenuSize (copy), ScriptEditorContextMenu (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy), v4 (copy), v5 (copy), v6 (copy), v7 (copy), v8 (copy), getTabWidth (copy)
    local useEffect, useState, useValue = p10.useEffect, p10.useState, p10.useValue
    local v17, v18 = useState(nil)
    local v19, v20 = useState(false)
    local v21, v22 = useState(false)
    local v23, v24 = useState(false)
    local v25, v26 = useState(nil)
    local v27, v28 = useState(false)
    local v29, v30 = useState(nil)
    local v31 = useValue(src.createRef())
    local v32 = useValue(src.createRef())
    local v33 = useValue(src.createRef())
    local v34 = useValue(src.createRef())
    local v35 = useValue(src.createRef())

    local function v36(p11) -- line: 75
        -- upvalues: p9 (copy), scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(p11, p9.fontSizeScale)
    end

    local v37 = scaleScriptEditorText(13, p9.fontSizeScale)
    local v38 = scaleScriptEditorUi(7, p9.fontSizeScale)
    local v39 = scaleScriptEditorUi(24, p9.fontSizeScale)
    local v40 = scaleScriptEditorUi(4, p9.fontSizeScale)
    local v41 = p9.collaborationStatus == "live" and p9.collaborationConnectionId ~= nil
    local collaborationFollowConnectionId = p9.collaborationFollowConnectionId
    local v42 = if collaborationFollowConnectionId == "" or not collaborationFollowConnectionId then nil else p9.collaborationParticipants[p9.collaborationFollowConnectionId]
    local v43 = if v42 then "Following " .. v42.displayName .. " — Esc to stop" else nil
    local v44 = scaleScriptEditorUi(160, p9.fontSizeScale)
    local v45 = scaleScriptEditorUi(54, p9.fontSizeScale)
    local v46 = scaleScriptEditorUi(54, p9.fontSizeScale)
    local v47 = scaleScriptEditorUi(36, p9.fontSizeScale)
    local v48 = if p9.onStopRunning == nil then 0 else scaleScriptEditorUi(64, p9.fontSizeScale)
    local v49 = v44 + v45 + v46 + v48 + v47
    local t1 = {}

    for _, v50 in p9.collaborationParticipants do
        table.insert(t1, v50)
    end

    local function X(p12, p13) -- line: 104
        -- upvalues: p9 (copy)
        if p12.connectionId == p9.collaborationConnectionId then
            return true
        end

        if p13.connectionId == p9.collaborationConnectionId then
            return false
        end

        return string.lower(p12.displayName) < string.lower(p13.displayName)
    end

    table.sort(t1, X)
    X = #t1

    local v51

    if v41 then
        v51 = false

        for v52, v53 in t1 do
            local _ = v52 - 1

            if v53.connectionId ~= p9.collaborationConnectionId then
                v51 = true
                break
            end

            v51 = false
        end
    else
        v51 = v41
        X = 0
    end

    local v54 = tostring(X)

    X = TextService:GetTextSize("Live Share", v37, Enum.Font.ArialBold, Vector2.new(10000, 10000)).X

    local X2 = TextService:GetTextSize(v54, v37, Enum.Font.ArialBold, Vector2.new(10000, 10000)).X
    local v55 = X + X2 + scaleScriptEditorUi(23, p9.fontSizeScale)

    local function v56(p14) -- line: 145
        -- upvalues: p9 (copy), v36 (copy), v37 (copy), getScriptDisplayName (copy), getScriptCollaboratorIndicatorWidth (copy), getScriptCollaborators (copy), scaleScriptEditorUi (copy), getTabWidth (copy)
        local v58 = getScriptCollaboratorIndicatorWidth(#getScriptCollaborators(p14.scriptId, p9.collaborationParticipants, p9.collaborationPresences, p9.collaborationConnectionId), p9.fontSizeScale)

        return getTabWidth(getScriptDisplayName(p14.scriptName), p14.scriptId == p9.activeTabScriptId, v37, v36(48)) + (if v58 > 0 then v58 + scaleScriptEditorUi(6, p9.fontSizeScale) else 0)
    end

    local function v59() -- line: 150
        -- upvalues: v20 (copy), v22 (copy), v24 (copy), v31 (copy), v32 (copy)
        local v60 = v31.value:getValue()
        local v61 = v32.value:getValue()

        if not (v60 and v61) then
            return nil
        end

        local v62 = v61.AbsoluteCanvasSize.X > v60.AbsoluteSize.X + 0.5
        local v64 = math.max(0, v61.AbsoluteCanvasSize.X - v61.AbsoluteSize.X)

        v20(v62)
        v22(v61.CanvasPosition.X > 0.5)
        v24(v61.CanvasPosition.X < v64 - 0.5)
    end

    useEffect(function() -- line: 162
        -- upvalues: v31 (copy), v32 (copy), v59 (copy)
        local v65 = v31.value:getValue()
        local v66 = v32.value:getValue()

        if not v65 or not v66 then
            return nil
        end

        local t2 = {
            v65:GetPropertyChangedSignal("AbsoluteSize"):Connect(v59),
            v66:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(v59),
            v66:GetPropertyChangedSignal("AbsoluteSize"):Connect(v59),
            v66:GetPropertyChangedSignal("CanvasPosition"):Connect(v59)
        }

        task.defer(v59)

        return function() -- line: 170
            -- upvalues: t2 (copy)
            local function v67(p15) -- line: 171
                return p15:Disconnect()
            end

            for v68, v69 in t2 do
                local _ = v68 - 1

                v69:Disconnect()
            end

            return nil
        end
    end, {})
    useEffect(function() -- line: 180
        -- upvalues: v28 (copy), v41 (copy)
        if not v41 then
            v28(false)
        end
    end, { v41 })
    useEffect(function() -- line: 185
        -- upvalues: v27 (copy), v28 (copy), v34 (copy), v35 (copy), UserInputService (copy)
        if not v27 then
            return nil
        end

        local connection = UserInputService.InputBegan:Connect(function(p16) -- line: 189
            -- upvalues: v28 (copy), v34 (copy), v35 (copy), UserInputService (copy)
            if p16.UserInputType ~= Enum.UserInputType.MouseButton1 and p16.UserInputType ~= Enum.UserInputType.MouseButton2 and p16.UserInputType ~= Enum.UserInputType.Touch then
                return nil
            end

            local v70 = if p16.UserInputType == Enum.UserInputType.Touch then Vector2.new(p16.Position.X, p16.Position.Y) else UserInputService:GetMouseLocation()
            local v71 = v34.value:getValue()
            local v72

            if v71 == nil or not v71.Visible then
                v72 = false
            else
                local AbsolutePosition, AbsoluteSize = v71.AbsolutePosition, v71.AbsoluteSize

                v72 = v70.X >= AbsolutePosition.X and v70.X <= AbsolutePosition.X + AbsoluteSize.X and v70.Y >= AbsolutePosition.Y and v70.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end

            if not v72 then
                local v73 = v35.value:getValue()
                local v74 = false

                if v73 ~= nil then
                    if v73.Visible then
                        local AbsolutePosition, AbsoluteSize = v73.AbsolutePosition, v73.AbsoluteSize

                        if v70.X >= AbsolutePosition.X and v70.X <= AbsolutePosition.X + AbsoluteSize.X and v70.Y >= AbsolutePosition.Y then
                            v74 = v70.Y <= AbsolutePosition.Y + AbsoluteSize.Y
                        end
                    end
                end

                if not v74 then
                    v28(false)

                    return
                end
            end

            return nil
        end)

        return function() -- line: 199
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, { v27 })
    useEffect(function() -- line: 203
        -- upvalues: p9 (copy), v28 (copy)
        if p9.collaborationFollowConnectionId == nil then
            v28(false)
        end
    end, { p9.collaborationFollowConnectionId })
    useEffect(function() -- line: 208
        -- upvalues: p9 (copy), UserInputService (copy)
        if p9.collaborationFollowConnectionId == nil or p9.activeTabScriptId ~= nil then
            return nil
        end

        local connection = UserInputService.InputBegan:Connect(function(p17) -- line: 212
            -- upvalues: p9 (copy)
            if p17.KeyCode ~= Enum.KeyCode.Escape then
                return nil
            end

            p9.onFollowCollaborator(nil)
        end)

        return function() -- line: 218
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {
        p9.collaborationFollowConnectionId,
        p9.activeTabScriptId
    })
    useEffect(function() -- line: 222
        -- upvalues: v33 (copy), v51 (ref), TweenService (copy)
        local v75 = false
        local v76

        task.defer(function() -- line: 225
            -- upvalues: v75 (ref), v76 (ref), v33 (copy), v51 (ref), TweenService (copy)
            if v75 then
                return nil
            end

            local v77 = v33.value:getValue()

            if not v77 then
                return nil
            end

            v77.BackgroundTransparency = v51 and 0.1 or 0.45

            if not v51 then
                return nil
            end

            v76 = TweenService:Create(v77, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                BackgroundTransparency = 0.65
            })
            v76:Play()
        end)

        return function() -- line: 242
            -- upvalues: v75 (ref), v76 (ref)
            v75 = true

            local v78 = v76

            if v78 ~= nil then
                v78:Cancel()
            end
        end
    end, { v51 })

    local n1 = 0
    local n2 = 0

    if p9.activeTabScriptId ~= nil then
        local n3 = 0

        for _, v79 in p9.loadedTabs do
            local v80 = v56(v79)

            if v79.scriptId == p9.activeTabScriptId then
                n2 = v80
                break
            end

            n3 += v80
            n1 = n3
        end
    end

    useEffect(function() -- line: 262
        -- upvalues: p9 (copy), v32 (copy), n1 (ref), n2 (ref)
        if p9.activeTabScriptId == nil or n2 == 0 then
            return nil
        end

        local v82 = n1
        local v83 = false

        task.defer(function() -- line: 268
            -- upvalues: v82 (copy), v83 (ref), v32 (copy), n2 (ref)
            if v83 then
                return nil
            end

            local v84 = v32.value:getValue()

            if not v84 then
                return nil
            end

            local X = v84.CanvasPosition.X
            local v85 = X + v84.AbsoluteSize.X
            local v86 = v82 + n2
            local v87 = if v82 < X then v82 elseif v85 < v86 then v86 - v84.AbsoluteSize.X else nil

            if v87 == nil then
                return
            end

            local v89 = math.max(0, v84.AbsoluteCanvasSize.X - v84.AbsoluteSize.X)

            v84.CanvasPosition = Vector2.new(math.clamp(v87, 0, v89), 0)
        end)

        return function() -- line: 285
            -- upvalues: v83 (ref)
            v83 = true
        end
    end, {
        p9.activeTabScriptId,
        n1,
        n2,
        v19,
        v37
    })

    local function v90(p18) -- line: 289
        -- upvalues: p9 (copy), v32 (copy), scaleScriptEditorUi (copy)
        local v91 = v32.value:getValue()

        if not v91 then
            return nil
        end

        local v94 = math.max(scaleScriptEditorUi(120, p9.fontSizeScale), v91.AbsoluteSize.X * 0.8)
        local v96 = math.max(0, v91.AbsoluteCanvasSize.X - v91.AbsoluteSize.X)

        v91.CanvasPosition = Vector2.new(math.clamp(v91.CanvasPosition.X + p18 * v94, 0, v96), 0)
    end

    local function v98(p19) -- line: 298
        -- upvalues: p9 (copy), v26 (copy), UserInputService (copy), Workspace (copy), createCloseTabContextMenuItems (copy), getScriptEditorContextMenuSize (copy), scaleScriptEditorUi (copy)
        local MouseLocation = UserInputService:GetMouseLocation()
        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.ViewportSize
        end

        if CurrentCamera == nil then
            CurrentCamera = Vector2.new(1920, 1080)
        end

        local v99 = getScriptEditorContextMenuSize(createCloseTabContextMenuItems(p19, p9.loadedTabs, p9.onCloseScript, p9.onCloseScripts, p9.onSaveScript), p9.fontSizeScale)
        local v100 = scaleScriptEditorUi(4, p9.fontSizeScale)

        v26({
            scriptId = p19,
            position = Vector2.new(math.clamp(MouseLocation.X + v100, 0, (math.max(0, CurrentCamera.X - v99.X - v100))), (math.clamp(MouseLocation.Y + v100, 0, (math.max(0, CurrentCamera.Y - v99.Y - v100)))))
        })
    end

    local t4 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal
        })
    }
    local v108 = #t4
    local v109 = {
        [src.Ref] = v31.value,
        LayoutOrder = 0,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -v49, 1, 0)
    }
    local v110 = {}
    local v111 = #v110
    local v112 = p9.loadedTabs

    local function v113(p20, p21) -- line: 332
        -- upvalues: p9 (copy), v17 (copy), v18 (copy), v36 (copy), v37 (copy), v38 (copy), v56 (copy), v98 (copy), ColorUtil (copy), src (copy), getScriptDisplayName (copy), getScriptCollaboratorIndicatorWidth (copy), getScriptCollaborators (copy), ScriptCollaboratorFileIndicator (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy)
        local v114 = getScriptCollaborators(p20.scriptId, p9.collaborationParticipants, p9.collaborationPresences, p9.collaborationConnectionId)
        local v115 = getScriptCollaboratorIndicatorWidth(#v114, p9.fontSizeScale)
        local t5 = {
            LayoutOrder = 1,
            BackgroundTransparency = 0,
            Active = true,
            AutoButtonColor = p20.scriptId ~= p9.activeTabScriptId,
            Size = UDim2.new(0, v56(p20), 1, 0),
            BackgroundColor3 = ColorUtil.hexColor(p20.scriptId == p9.activeTabScriptId and 1973790 or 1579032),
            BorderSizePixel = 0,
            [src.Event.MouseButton1Click] = function() -- line: 343
                -- upvalues: p20 (copy), p9 (copy)
                return p9.onOpenScript(p20.scriptId)
            end,
            [src.Event.MouseButton2Click] = function() -- line: 346
                -- upvalues: p20 (copy), v98 (copy)
                return v98(p20.scriptId)
            end,
            [src.Event.MouseEnter] = function() -- line: 349
                -- upvalues: p20 (copy), v18 (copy)
                return v18(p20.scriptId)
            end,
            [src.Event.MouseLeave] = function() -- line: 352
                -- upvalues: v18 (copy)
                return v18(nil)
            end
        }
        local t6 = {}
        local v116 = #t6
        local v117 = p21 ~= #p9.loadedTabs - 1 and src.createFragment({
            Divider = src.createElement("Frame", {
                BorderSizePixel = 0,
                Size = UDim2.new(0, 1, 1, 0),
                BackgroundColor3 = ColorUtil.hexColor(2829099),
                Position = UDim2.new(1, 0, 0, 0),
                AnchorPoint = Vector2.new(1, 0)
            })
        })

        if v117 then
            t6[v116 + 1] = v117
        end

        local v118 = #t6
        local v119 = p20.scriptId == p9.activeTabScriptId and src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 2,
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundColor3 = ColorUtil.hexColor(31436)
        })

        if v119 then
            t6[v118 + 1] = v119
        end

        local v120 = #t6

        t6[v120 + 1] = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextColor3 = p9.getScriptNameColor(p20),
            Text = getScriptDisplayName(p20.scriptName),
            Size = UDim2.new(1, -scaleScriptEditorUi(42, p9.fontSizeScale) - (if v115 > 0 then v115 + scaleScriptEditorUi(6, p9.fontSizeScale) else 0), 1, 0),
            Position = UDim2.fromOffset(scaleScriptEditorUi(10, p9.fontSizeScale), 0),
            TextSize = v37,
            Font = Enum.Font.Arial,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd
        })

        local v122 = #v114 > 0 and src.createElement(ScriptCollaboratorFileIndicator, {
            zIndex = 3,
            collaborators = v114,
            fontSizeScale = p9.fontSizeScale,
            position = UDim2.new(1, -scaleScriptEditorUi(34, p9.fontSizeScale), 0.5, 0)
        })

        if v122 then
            t6[v120 + 2] = v122
        end

        local v123 = #t6
        local editInProgress = p20.editInProgress and v17 ~= p20.scriptId and src.createFragment({
            UnsavedIndicator = src.createElement("Frame", {
                BorderSizePixel = 0,
                ZIndex = 3,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(1, -scaleScriptEditorUi(18, p9.fontSizeScale), 0.5, 0),
                Size = UDim2.fromOffset(v38, v38),
                BackgroundColor3 = ColorUtil.hexColor(13421772)
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.5, 0)
                })
            })
        })

        if editInProgress then
            t6[v123 + 1] = editInProgress
        end

        local v124 = #t6
        local v125, v126

        if v17 == p20.scriptId then
            v126 = false
        elseif p20.scriptId == p9.activeTabScriptId then
            local v127 = not p20.editInProgress

            if v127 then
                v126 = false
            else
                v125 = v127
                v126 = true
            end
        else
            v125 = false
            v126 = true
        end

        if not v126 then
            v125 = src.createFragment({
                CloseTab = src.createElement("TextButton", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -scaleScriptEditorUi(7, p9.fontSizeScale), 0.5, 0),
                    Size = UDim2.fromOffset(scaleScriptEditorUi(22, p9.fontSizeScale), v36(22)),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Text = "×",
                    TextColor3 = ColorUtil.hexColor(13421772),
                    TextSize = scaleScriptEditorText(17, p9.fontSizeScale),
                    Font = Enum.Font.Arial,
                    ZIndex = 3,
                    [src.Event.MouseButton1Click] = function() -- line: 433
                        -- upvalues: p20 (copy), p9 (copy)
                        return p9.onCloseScript(p20.scriptId)
                    end
                })
            })
        end

        if v125 then
            t6[v124 + 1] = v125
        end

        return src.createFragment({
            ["ScriptTab-" .. tostring(p20.scriptId)] = src.createElement("ImageButton", t5, t6)
        })
    end

    local v129 = table.create(#v112)

    for v130, v131 in v112 do
        v129[v130] = v113(v131, v130 - 1, v112)
    end

    v113 = {}
    v113[src.Ref] = v32.value
    v113.ScrollingDirection = Enum.ScrollingDirection.X
    v113.BackgroundTransparency = 1
    v113.ScrollBarThickness = 2
    v113.ScrollBarImageTransparency = 1

    local v128 = UDim2.new
    local createElement = if v19 then -v39 * 2 else 0

    v113.Size = v128(1, createElement, 1, 0)
    v113.AutomaticCanvasSize = Enum.AutomaticSize.X
    v113.CanvasSize = UDim2.fromScale(0, 1)
    v113.BorderSizePixel = 0
    v112 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal
        })
    }
    v128 = #v112

    for v132, v133 in v129 do
        v112[v128 + v132] = v133
    end

    v110[v111 + 1] = src.createElement("ScrollingFrame", v113, v112)

    local v134, createElement2, v135, v136

    if v19 then
        v128 = src.createElement
        createElement = {
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.new(0, v39 * 2, 1, 0),
            BackgroundColor3 = ColorUtil.hexColor(1579032)
        }
        v136 = src.createElement
        v134 = {
            Size = UDim2.new(0, v39, 1, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "<"
        }
        v134.TextColor3 = ColorUtil.hexColor(v21 and 13421772 or 6710886)
        v134.TextSize = v37
        v134.Font = Enum.Font.ArialBold
        v134.Active = v21
        v134.AutoButtonColor = v21

        v134[src.Event.MouseButton1Click] = function() -- line: 490
            -- upvalues: v21 (copy), v90 (copy)
            if v21 then
                v90(-1)
            end
        end

        v136 = v136("TextButton", v134)
        createElement2 = src.createElement
        v135 = {
            Position = UDim2.fromOffset(v39, 0),
            Size = UDim2.new(0, v39, 1, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = ">"
        }
        v135.TextColor3 = ColorUtil.hexColor(v23 and 13421772 or 6710886)
        v135.TextSize = v37
        v135.Font = Enum.Font.ArialBold
        v135.Active = v23
        v135.AutoButtonColor = v23

        v135[src.Event.MouseButton1Click] = function() -- line: 507
            -- upvalues: v23 (copy), v90 (copy)
            if v23 then
                v90(1)
            end
        end

        v19 = v128("Frame", createElement, {
            v136,
            createElement2("TextButton", v135)
        })
    end

    if v19 then
        v110[v111 + 2] = v19
    end

    t4[v108 + 1] = src.createElement("Frame", v109, v110)
    v128 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        ZIndex = 20,
        Size = UDim2.new(0, v44, 1, 0),
        BackgroundColor3 = ColorUtil.hexColor(1579032)
    }

    local t11 = {}

    v113 = #t11
    v112 = {}
    v112[src.Ref] = v34.value
    v112.Position = UDim2.fromOffset(v40, v40)
    v112.Size = UDim2.new(1, -v40 * 2, 1, -v40 * 2)
    createElement = v27 or v42 ~= nil

    if createElement ~= nil and createElement then
        v112.BackgroundColor3 = v6
    elseif v29 == "collaboration" then
        v112.BackgroundColor3 = v5
    else
        v112.BackgroundColor3 = v4
    end

    v112.BackgroundTransparency = 0
    v112.BorderSizePixel = 0
    v112.Text = ""
    v112.Active = v41 or v42 ~= nil
    v112.AutoButtonColor = false
    v112.ZIndex = 21

    v112[src.Event.MouseButton1Click] = function() -- line: 538
        -- upvalues: p9 (copy), v27 (copy), v28 (copy), v42 (copy), v41 (copy)
        if v42 then
            p9.onFollowCollaborator(nil)
            v28(false)
        elseif v41 then
            v28(not v27)
        end
    end

    v112[src.Event.MouseEnter] = function() -- line: 546
        -- upvalues: v30 (copy), v42 (copy), v41 (copy)
        if v41 or v42 ~= nil then
            v30("collaboration")
        end
    end

    v112[src.Event.MouseLeave] = function() -- line: 551
        -- upvalues: v30 (copy)
        return v30(nil)
    end

    local v137 = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, v36(3))
    })

    createElement = src.createElement
    v136 = {
        Thickness = 1,
        Transparency = 0.15
    }

    if v27 or v42 ~= nil then
        v136.Color = Color3.fromRGB(78, 201, 176)
    else
        v136.Color = v7
    end

    v111 = {
        v137,
        createElement("UIStroke", v136)
    }
    v109 = #v111
    v110 = v43 ~= nil and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        ZIndex = 22,
        Position = UDim2.fromOffset(scaleScriptEditorUi(8, p9.fontSizeScale), 0),
        Size = UDim2.new(1, -scaleScriptEditorUi(16, p9.fontSizeScale), 1, 0),
        Text = v43,
        TextColor3 = Color3.fromRGB(78, 201, 176),
        TextSize = v37,
        Font = Enum.Font.ArialBold,
        TextTruncate = Enum.TextTruncate.AtEnd
    })

    if v110 then
        v111[v109 + 1] = v110
    end

    v109 = #v111
    v110 = v43 == nil and p9.collaborationStatus == "starting" and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        Text = "Preparing...",
        ZIndex = 22,
        Size = UDim2.fromScale(1, 1),
        TextColor3 = Color3.fromRGB(160, 160, 160),
        TextSize = v37,
        Font = Enum.Font.ArialBold
    })

    if v110 then
        v111[v109 + 1] = v110
    end

    v137 = #v111 + 1
    createElement = src.createElement
    v136 = {
        BackgroundTransparency = 1,
        ZIndex = 22
    }

    if v43 ~= nil then
        v136.Visible = false
    else
        v136.Visible = p9.collaborationStatus ~= "starting"
    end

    v136.AnchorPoint = Vector2.new(0.5, 0.5)
    v136.Position = UDim2.fromScale(0.5, 0.5)
    v136.Size = UDim2.fromOffset(v55, (math.max(scaleScriptEditorUi(16, p9.fontSizeScale), v37 + scaleScriptEditorUi(2, p9.fontSizeScale))))
    v134 = src.createElement

    local v138 = {
        BackgroundTransparency = 1,
        Text = "Live Share",
        ZIndex = 23
    }

    v138.Size = UDim2.fromOffset(X, (math.max(scaleScriptEditorUi(16, p9.fontSizeScale), v37 + scaleScriptEditorUi(2, p9.fontSizeScale))))

    if v41 then
        v138.TextColor3 = Color3.fromRGB(225, 225, 225)
    else
        v138.TextColor3 = Color3.fromRGB(130, 130, 130)
    end

    v138.TextSize = v37
    v138.Font = Enum.Font.ArialBold
    v138.TextXAlignment = Enum.TextXAlignment.Left
    v134 = v134("TextLabel", v138)
    v135 = src.createElement

    local v139 = {}

    v139[src.Ref] = v33.value
    v139.AnchorPoint = Vector2.new(0.5, 0.5)
    v139.Position = UDim2.new(0, X + scaleScriptEditorUi(11, p9.fontSizeScale), 0.5, 0)
    v139.Size = UDim2.fromOffset(scaleScriptEditorUi(8, p9.fontSizeScale), v36(8))

    if v51 then
        v139.BackgroundColor3 = Color3.fromRGB(62, 207, 142)
    else
        v139.BackgroundColor3 = Color3.fromRGB(105, 105, 105)
    end

    v139.BackgroundTransparency = v51 and 0.1 or 0.45
    v139.BorderSizePixel = 0
    v139.ZIndex = 23
    v135 = v135("Frame", v139, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        })
    })
    v138 = src.createElement

    local t12 = {
        BackgroundTransparency = 1,
        ZIndex = 23,
        Position = UDim2.fromOffset(X + scaleScriptEditorUi(19, p9.fontSizeScale), 0)
    }

    t12.Size = UDim2.fromOffset(X2, (math.max(scaleScriptEditorUi(16, p9.fontSizeScale), v37 + scaleScriptEditorUi(2, p9.fontSizeScale))))
    t12.Text = v54

    if v41 then
        t12.TextColor3 = Color3.fromRGB(225, 225, 225)
    else
        t12.TextColor3 = Color3.fromRGB(130, 130, 130)
    end

    t12.TextSize = v37
    t12.Font = Enum.Font.ArialBold
    t12.TextXAlignment = Enum.TextXAlignment.Left
    v111[v137] = createElement("Frame", v136, {
        v134,
        v135,
        v138("TextLabel", t12)
    })
    t11[v113 + 1] = src.createElement("TextButton", v112, v111)
    v112 = v27 and v41

    if v112 then
        v111 = {}
        v111[src.Ref] = v35.value
        v111.Position = UDim2.new(0, 0, 1, v36(2))
        v137 = UDim2.fromOffset
        createElement = scaleScriptEditorUi(230, p9.fontSizeScale)
        v136 = scaleScriptEditorUi(30, p9.fontSizeScale)
        v135 = #t1
        v111.Size = v137(createElement, v136 + math.min(v135, 8) * scaleScriptEditorUi(32, p9.fontSizeScale))
        v111.BackgroundColor3 = ColorUtil.hexColor(2434342)
        v111.BorderColor3 = ColorUtil.hexColor(4539717)
        v111.BorderSizePixel = 1
        v111.ZIndex = 100
        v109 = {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                Text = "CURRENT SERVER",
                ZIndex = 101,
                Size = UDim2.new(1, -scaleScriptEditorUi(16, p9.fontSizeScale), 0, v36(30)),
                Position = UDim2.fromOffset(scaleScriptEditorUi(8, p9.fontSizeScale), 0),
                TextColor3 = Color3.fromRGB(155, 155, 155),
                TextSize = scaleScriptEditorText(11, p9.fontSizeScale),
                Font = Enum.Font.ArialBold,
                TextXAlignment = Enum.TextXAlignment.Left
            })
        }
        v55 = #v109

        v54 = function(p22, p23) -- line: 664
            -- upvalues: p9 (copy), v36 (copy), v37 (copy), ColorUtil (copy), src (copy), SCRIPT_COLLABORATION_COLORS (copy), scaleScriptEditorUi (copy)
            local v144 = p22.connectionId == p9.collaborationConnectionId
            local v145 = p22.connectionId == p9.collaborationFollowConnectionId
            local v146 = SCRIPT_COLLABORATION_COLORS[p22.colorIndex % #SCRIPT_COLLABORATION_COLORS + 1] or Color3.fromRGB(86, 156, 214)

            return src.createFragment({
                [p22.connectionId] = src.createElement("TextButton", {
                    Position = UDim2.fromOffset(0, p23 * scaleScriptEditorUi(32, p9.fontSizeScale)),
                    Size = UDim2.new(1, 0, 0, v36(32)),
                    BackgroundColor3 = if v145 then ColorUtil.hexColor(3618621) else ColorUtil.hexColor(2434342),
                    BackgroundTransparency = v145 and 0 or 1,
                    BorderSizePixel = 0,
                    Text = "",
                    Active = not v144,
                    AutoButtonColor = not v144,
                    ZIndex = 102,
                    [src.Event.MouseButton1Click] = function() -- line: 679
                        -- upvalues: p22 (copy), v145 (copy), v144 (copy), p9 (copy)
                        if v144 then
                            return
                        end

                        p9.onFollowCollaborator(if v145 then nil else p22.connectionId)
                    end
                }, {
                    src.createElement("Frame", {
                        BorderSizePixel = 0,
                        ZIndex = 103,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, scaleScriptEditorUi(8, p9.fontSizeScale), 0.5, 0),
                        Size = UDim2.fromOffset(scaleScriptEditorUi(10, p9.fontSizeScale), v36(10)),
                        BackgroundColor3 = v146
                    }, {
                        src.createElement("UICorner", {
                            CornerRadius = UDim.new(1, 0)
                        })
                    }),
                    src.createElement("TextLabel", {
                        BackgroundTransparency = 1,
                        ZIndex = 103,
                        Position = UDim2.fromOffset(scaleScriptEditorUi(26, p9.fontSizeScale), 0),
                        Size = UDim2.new(1, -scaleScriptEditorUi(34, p9.fontSizeScale), 1, 0),
                        Text = (v145 and "Following  " or "") .. p22.displayName .. (v144 and " (You)" or ""),
                        TextColor3 = Color3.fromRGB(225, 225, 225),
                        TextSize = v37,
                        Font = Enum.Font.Arial,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd
                    })
                })
            })
        end

        createElement = #t1
        v137 = table.create(createElement)

        for v148, v149 in t1 do
            v137[v148] = v54(v149, v148 - 1, t1)
        end

        v54 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 101,
            Position = UDim2.fromOffset(0, v36(30)),
            Size = UDim2.new(1, 0, 1, -scaleScriptEditorUi(30, p9.fontSizeScale)),
            CanvasSize = UDim2.fromOffset(0, #t1 * scaleScriptEditorUi(32, p9.fontSizeScale)),
            ScrollBarThickness = scaleScriptEditorUi(4, p9.fontSizeScale),
            ScrollingDirection = Enum.ScrollingDirection.Y
        }

        local t16 = {}

        v110 = #t16

        for v150, v151 in v137 do
            t16[v110 + v150] = v151
        end

        v109[v55 + 1] = src.createElement("ScrollingFrame", v54, t16)
        v112 = src.createElement("Frame", v111, v109)
    end

    if v112 then
        t11[v113 + 2] = v112
    end

    t4.Collaboration = src.createFragment({
        Collaboration = src.createElement("Frame", v128, t11)
    })
    v137 = src.createFragment
    createElement = {}

    local createElement3 = src.createElement

    createElement2 = {
        LayoutOrder = 2,
        BorderSizePixel = 0,
        Size = UDim2.new(0, v45, 1, 0),
        BackgroundColor3 = ColorUtil.hexColor(1579032)
    }
    v135 = src.createElement
    v139 = {
        Position = UDim2.fromOffset(v40, v40),
        Size = UDim2.new(1, -v40 * 2, 1, -v40 * 2)
    }

    local fromOffset = p9.syncOpen

    if fromOffset ~= nil and fromOffset then
        v139.BackgroundColor3 = v6
    elseif v29 == "sync" then
        v139.BackgroundColor3 = v5
    else
        v139.BackgroundColor3 = v4
    end

    v139.BorderSizePixel = 0
    v139.TextColor3 = ColorUtil.WHITE
    v139.Text = "Sync"
    v139.TextSize = v37
    v139.Font = Enum.Font.ArialBold
    v139.AutoButtonColor = false
    v139[src.Event.MouseButton1Click] = p9.onOpenSync

    v139[src.Event.MouseEnter] = function() -- line: 760
        -- upvalues: v30 (copy)
        return v30("sync")
    end

    v139[src.Event.MouseLeave] = function() -- line: 763
        -- upvalues: v30 (copy)
        return v30(nil)
    end

    fromOffset = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, v36(3))
    })

    local v140 = src.createElement
    local v142 = {
        Thickness = 1,
        Transparency = 0.15
    }

    if p9.syncOpen then
        v142.Color = v8
    else
        v142.Color = v7
    end

    createElement.SyncControl = createElement3("Frame", createElement2, {
        v135("TextButton", v139, {
            fromOffset,
            v140("UIStroke", v142)
        })
    })
    t4.SyncControl = v137(createElement)
    v137 = src.createFragment
    createElement = {}
    createElement3 = src.createElement
    createElement2 = {
        LayoutOrder = 3,
        BorderSizePixel = 0,
        Size = UDim2.new(0, v46, 1, 0),
        BackgroundColor3 = ColorUtil.hexColor(1579032)
    }
    v135 = src.createElement
    v139 = {
        Position = UDim2.fromOffset(v40, v40),
        Size = UDim2.new(1, -v40 * 2, 1, -v40 * 2)
    }
    fromOffset = p9.infoOpen

    if fromOffset ~= nil and fromOffset then
        v139.BackgroundColor3 = v6
    elseif v29 == "info" then
        v139.BackgroundColor3 = v5
    else
        v139.BackgroundColor3 = v4
    end

    v139.BorderSizePixel = 0
    v139.TextColor3 = ColorUtil.WHITE
    v139.Text = "Info"
    v139.TextSize = v37
    v139.Font = Enum.Font.ArialBold
    v139.AutoButtonColor = false
    v139[src.Event.MouseButton1Click] = p9.onOpenInfo

    v139[src.Event.MouseEnter] = function() -- line: 796
        -- upvalues: v30 (copy)
        return v30("info")
    end

    v139[src.Event.MouseLeave] = function() -- line: 799
        -- upvalues: v30 (copy)
        return v30(nil)
    end

    fromOffset = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, v36(3))
    })
    v140 = src.createElement
    v142 = {
        Thickness = 1,
        Transparency = 0.15
    }

    if p9.infoOpen then
        v142.Color = v8
    else
        v142.Color = v7
    end

    createElement.InfoControl = createElement3("Frame", createElement2, {
        v135("TextButton", v139, {
            fromOffset,
            v140("UIStroke", v142)
        })
    })
    t4.InfoControl = v137(createElement)

    if p9.onStopRunning ~= nil then
        v128 = src.createFragment
        v137 = {}
        createElement = src.createElement
        v136 = {
            LayoutOrder = 4,
            BorderSizePixel = 0,
            Size = UDim2.new(0, v48, 1, 0),
            BackgroundColor3 = ColorUtil.hexColor(1579032)
        }
        v134 = src.createElement
        v138 = {
            Position = UDim2.fromOffset(v40, v40),
            Size = UDim2.new(1, -v40 * 2, 1, -v40 * 2)
        }
        v138.BackgroundColor3 = ColorUtil.hexColor(v29 == "stop" and 13193046 or 10696510)
        v138.BorderSizePixel = 0
        v138.TextColor3 = ColorUtil.WHITE
        v138.Text = "STOP"
        v138.TextSize = v37
        v138.Font = Enum.Font.ArialBold
        v138.AutoButtonColor = false
        v138[src.Event.MouseButton1Click] = p9.onStopRunning

        v138[src.Event.MouseEnter] = function() -- line: 832
            -- upvalues: v30 (copy)
            return v30("stop")
        end

        v138[src.Event.MouseLeave] = function() -- line: 835
            -- upvalues: v30 (copy)
            return v30(nil)
        end

        v137.StopControl = createElement("Frame", v136, {
            v134("TextButton", v138, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, v36(3))
                }),
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Transparency = 0.15,
                    Color = v7
                })
            })
        })
        v128 = v128(v137)
    else
        v128 = false
    end

    if v128 then
        t4[v108 + 2] = v128
    end

    v108 = #t4
    v137 = src.createFragment
    createElement = {}
    createElement3 = src.createElement
    createElement2 = {
        LayoutOrder = 5,
        BorderSizePixel = 0,
        Size = UDim2.new(0, v47, 1, 0),
        BackgroundColor3 = ColorUtil.hexColor(1579032)
    }
    v135 = src.createElement
    v139 = {
        Position = UDim2.fromOffset(v40, v40),
        Size = UDim2.new(1, -v40 * 2, 1, -v40 * 2)
    }

    if v29 == "close" then
        v139.BackgroundColor3 = ColorUtil.hexColor(5905700)
    else
        v139.BackgroundColor3 = v4
    end

    v139.BorderSizePixel = 0
    v139.Image = ""
    v139.AutoButtonColor = false
    v139[src.Event.MouseButton1Click] = p9.onClose

    v139[src.Event.MouseEnter] = function() -- line: 869
        -- upvalues: v30 (copy)
        return v30("close")
    end

    v139[src.Event.MouseLeave] = function() -- line: 872
        -- upvalues: v30 (copy)
        return v30(nil)
    end

    fromOffset = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, v36(3))
    })
    v140 = src.createElement
    v142 = {
        Thickness = 1,
        Transparency = 0.15
    }

    if v29 == "close" then
        v142.Color = ColorUtil.hexColor(13387602)
    else
        v142.Color = v7
    end

    createElement.CloseControl = createElement3("Frame", createElement2, {
        v135("ImageButton", v139, {
            fromOffset,
            v140("UIStroke", v142),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(scaleScriptEditorUi(13, p9.fontSizeScale), v36(13)),
                Image = BedwarsImageId.WINDOW_CLOSE,
                ImageColor3 = ColorUtil.WHITE,
                ScaleType = Enum.ScaleType.Fit
            })
        })
    })
    t4.CloseControl = v137(createElement)

    if v25 ~= nil then
        v128 = src.createElement
        v137 = src.Portal
        createElement = {
            target = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
        }
        v136 = src.createElement
        v134 = {
            IgnoreGuiInset = true,
            ResetOnSpawn = false,
            DisplayOrder = 100003,
            ZIndexBehavior = "Sibling"
        }
        v138 = src.createElement
        t12 = {
            position = v25.position,
            items = createCloseTabContextMenuItems(v25.scriptId, p9.loadedTabs, p9.onCloseScript, p9.onCloseScripts, p9.onSaveScript),
            fontSizeScale = p9.fontSizeScale
        }

        function t12.onDismiss() -- line: 909
            -- upvalues: v26 (copy)
            return v26(nil)
        end

        v128 = v128(v137, createElement, { v136("ScreenGui", v134, { v138(ScriptEditorContextMenu, t12) }) })
    else
        v128 = false
    end

    if v128 then
        t4[v108 + 1] = v128
    end

    return src.createFragment(t4)
end

return {
    ScriptEditorTopBar = src2.new(src)(v16, {
        componentType = "PureComponent"
    })
}
