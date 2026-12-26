-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil, StringUtil = out.AutoSizedText, out.ColorUtil, out.DeviceUtil, out.StringUtil
local TooltipContainer = out.TooltipContainer
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, TextService, UserInputService = services.RunService, services.TextService, services.UserInputService
local ScriptEditorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-editor-util").ScriptEditorUtil
local ScriptConsoleLinetype = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-console-line-type").ScriptConsoleLinetype
local v1 = RuntimeLib.import(script, script.Parent, "script-editor-context-menu")
local getScriptEditorContextMenuSize, ScriptEditorContextMenu = v1.getScriptEditorContextMenuSize, v1.ScriptEditorContextMenu
local ScriptEditorDisclosureIcon = RuntimeLib.import(script, script.Parent, "script-editor-disclosure-icon").ScriptEditorDisclosureIcon
local v2 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local scaleScriptEditorText, scaleScriptEditorUi = v2.scaleScriptEditorText, v2.scaleScriptEditorUi
local t1 = {
    {
        label = "Error",
        value = "error"
    },
    {
        label = "Warning",
        value = "warning"
    },
    {
        label = "Information",
        value = "information"
    },
    {
        label = "System",
        value = "system"
    },
    {
        label = "Log",
        value = "log"
    }
}

local function v3() -- line: 59
    -- upvalues: t1 (copy)
    local t2 = {}

    local function v4(p1) -- line: 61
        return p1.value
    end

    local v6 = table.create(#t1)

    for v7, v8 in t1 do
        local _ = v7 - 1

        v6[v7] = v8.value
    end

    for _, v9 in v6 do
        t2[v9] = true
    end

    return t2
end

local function v10(p2) -- line: 75
    -- upvalues: ScriptConsoleLinetype (copy)
    local lineType = p2.lineType

    if lineType == ScriptConsoleLinetype.ERROR then
        return "error"
    end

    if lineType == ScriptConsoleLinetype.WARNING then
        return "warning"
    end

    if lineType == ScriptConsoleLinetype.INFO then
        return "information"
    end

    if p2.context == nil or p2.context.kind == "system" then
        return "system"
    end

    return "log"
end

local function v11(p3) -- line: 90
    local context = p3.context

    if context ~= nil then
        context = context.label
    end

    if context == nil then
        context = "System"
    end

    return context
end

local function v12(p4) -- line: 101
    local context = p4.context

    if not context then
        return "system:::System"
    end

    local kind, scriptId = context.kind, context.scriptId

    if scriptId == nil then
        scriptId = ""
    end

    local userId = context.userId

    if userId == nil then
        userId = ""
    end

    return kind .. ":" .. tostring(scriptId) .. ":" .. tostring(userId) .. ":" .. context.label
end

local function v13(p5) -- line: 120
    if string.sub(string.lower(p5), -4) == ".lua" then
        return p5
    end

    return p5 .. ".lua"
end

local function v15(p6) -- line: 123
    -- upvalues: ColorUtil (copy), ScriptConsoleLinetype (copy)
    if p6 == ScriptConsoleLinetype.INFO then
        return ColorUtil.hexColor(7716607)
    end

    if p6 == ScriptConsoleLinetype.WARNING then
        return ColorUtil.hexColor(13412096)
    end

    if p6 == ScriptConsoleLinetype.ERROR then
        return ColorUtil.hexColor(14178390)
    end

    return ColorUtil.hexColor(12303291)
end

local function v16(p7) -- line: 137
    -- upvalues: StringUtil (copy)
    return StringUtil.formatCountdownTime(math.floor(p7 * 100) / 100, {
        seconds = true,
        minutes = true,
        decimalPoints = 2
    })
end

local function v18() -- line: 144
    -- upvalues: UserInputService (copy)
    return UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl) or UserInputService:IsKeyDown(Enum.KeyCode.LeftMeta) or UserInputService:IsKeyDown(Enum.KeyCode.RightMeta)
end

local function v19(p8, p9) -- line: 147
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), StringUtil (copy), TooltipContainer (copy), src (copy), RunService (copy), TextService (copy), UserInputService (copy), ScriptEditorUtil (copy), getScriptEditorContextMenuSize (copy), ScriptEditorContextMenu (copy), ScriptEditorDisclosureIcon (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy), t1 (copy), v3 (copy), v10 (copy), v15 (copy), v18 (copy)
    local useEffect, useState, useValue = p9.useEffect, p9.useState, p9.useValue
    local v20 = useValue(p8.copyAllRequestId)
    local v21 = useValue(p8.copyVisibleRequestId)
    local v22, v23 = useState({})
    local v24, v25 = useState(nil)
    local v26, v27 = useState(nil)
    local v28, v29 = useState(nil)
    local v30, v31 = useState((v3()))
    local v32, v33 = useState(nil)
    local v34, v35 = useState("")
    local v36, v37 = useState(false)
    local v38, v39 = useState(true)
    local v40, v41 = useState(800)
    local v42, v43 = useState("")
    local v44 = useValue(src.createRef())
    local v45 = useValue(src.createRef())
    local v46 = useValue(src.createRef())
    local v47 = useValue(src.createRef())
    local v48 = useValue(nil)
    local v49 = useValue(true)
    local v50 = useValue({})
    local v51 = useValue(nil)
    local v52 = useValue("")
    local v53 = useValue(v42)

    v53.value = v42

    local v54 = useValue(false)
    local v55 = useValue(false)
    local v56 = scaleScriptEditorText(13, p8.fontSizeScale)
    local v57 = scaleScriptEditorUi(19, p8.fontSizeScale)
    local v58 = scaleScriptEditorUi(7, p8.fontSizeScale)
    local v59 = scaleScriptEditorUi(82, p8.fontSizeScale)
    local v60 = scaleScriptEditorUi(18, p8.fontSizeScale)
    local v61 = scaleScriptEditorUi(8, p8.fontSizeScale)
    local v62 = scaleScriptEditorUi(8, p8.fontSizeScale)
    local v63 = scaleScriptEditorUi(4, p8.fontSizeScale)
    local v64 = scaleScriptEditorUi(8, p8.fontSizeScale)
    local v65 = v62 + v63
    local v66 = scaleScriptEditorUi(30, p8.fontSizeScale)
    local v67 = v40 < scaleScriptEditorUi(640, p8.fontSizeScale)
    local v68 = v67 and p8.compactLayout == true
    local v69 = scaleScriptEditorUi(72, p8.fontSizeScale)
    local v70 = not v68 or v69 <= v40 - v61 - (v61 + scaleScriptEditorUi(364, p8.fontSizeScale))
    local v71 = not v68 or v69 <= v40 - v61 - (v61 + scaleScriptEditorUi(294, p8.fontSizeScale))

    v69 = not v68 or v40 - v61 - (v61 + scaleScriptEditorUi(288, p8.fontSizeScale)) >= 0

    local v72 = if not v67 or v68 then v66 else v66 * 2
    local v73 = if v70 then 364 else 294
    local v75 = math.max(0, v40 - v61 - (v61 + scaleScriptEditorUi(v73, p8.fontSizeScale)))
    local v76 = not DeviceUtil.isMobileControls()
    local v77 = scaleScriptEditorUi(30, p8.fontSizeScale)
    local v78 = scaleScriptEditorUi(32, p8.fontSizeScale)

    v73 = math.max(1, TextService:GetTextSize(" ", v56, Enum.Font.RobotoMono, Vector2.new(100, 100)).X)

    local v79
    local v81 = math.max(1, (math.round(v59 / v73)))
    local v83 = math.max(1, (math.round(v60 / v73)))

    v73 = p8.consoleGroups[#p8.consoleGroups - 1 + 1]

    local v80 = #p8.consoleGroups

    v79 = if v73 ~= nil then v73.id else v73

    if v79 == nil then
        v79 = ""
    end

    local v84 = if v73 == nil then v73 else v73.totalCount

    if v84 == nil then
        v84 = 0
    end

    if v73 ~= nil then
        v73 = #v73.occurrences
    end

    if v73 == nil then
        v73 = 0
    end

    local v85 = tostring(v80) .. ":" .. v79 .. ":" .. tostring(v84) .. ":" .. tostring(v73)

    local function v86() -- line: 238
        -- upvalues: v39 (copy), v49 (copy)
        v49.value = false
        v39(false)
    end

    local t3 = {}
    local v87 = {}
    local context, v88, v89

    for _, v90 in p8.consoleGroups do
        context = v90.latestLine.context

        if context then
            v89 = context.kind

            local scriptId = context.scriptId

            if scriptId == nil then
                scriptId = ""
            end

            local userId = context.userId

            if userId == nil then
                userId = ""
            end

            v88 = v89 .. ":" .. tostring(scriptId) .. ":" .. tostring(userId) .. ":" .. context.label
        else
            v88 = "system:::System"
        end

        local context2 = v90.latestLine.context

        if context2 ~= nil then
            context2 = context2.label
        end

        if context2 == nil then
            context2 = "System"
        end

        if v87[v88] == nil then
            v87[v88] = true
            context = {
                key = v88,
                label = context2
            }
            table.insert(t3, context)
        end
    end

    v87 = function(p10, p11) -- line: 257
        return p10.label < p11.label
    end

    table.sort(t3, v87)

    local t4 = {}

    for _, v91 in t1 do
        t4[v91.value] = 0
    end

    local v92

    for _, v93 in p8.consoleGroups do
        v92 = v10(v93.latestLine)
        context = t4[v92]

        if context == nil then
            context = 0
        end

        t4[v92] = context + v93.totalCount
    end

    local v94 = string.lower(v34)
    local consoleGroups = p8.consoleGroups

    local function v95(p12) -- line: 277
        -- upvalues: v30 (copy), v32 (copy), v94 (copy), v10 (copy)
        local latestLine = p12.latestLine

        if v30[v10(latestLine)] == nil then
            return false
        end

        if v32 ~= nil then
            local context = latestLine.context
            local v97

            if context then
                local kind, scriptId = context.kind, context.scriptId

                if scriptId == nil then
                    scriptId = ""
                end

                local userId = context.userId

                if userId == nil then
                    userId = ""
                end

                v97 = kind .. ":" .. tostring(scriptId) .. ":" .. tostring(userId) .. ":" .. context.label
            else
                v97 = "system:::System"
            end

            if v97 ~= v32 then
                return false
            end
        end

        if v94 == "" or string.find(string.lower(latestLine.text), v94, 1, true) ~= nil then
            return true
        end

        local find, lower = string.find, string.lower
        local context = latestLine.context

        if context ~= nil then
            context = context.label
        end

        if context == nil then
            context = "System"
        end

        return find(lower(context), v94, 1, true) ~= nil
    end

    local t5 = {}
    local n1 = 0

    for v98, v99 in consoleGroups do
        if v95(v99, v98 - 1, consoleGroups) == true then
            n1 += 1
            t5[n1] = v99
        end
    end

    local function v100(p13) -- line: 302
        -- upvalues: p8 (copy)
        local context = p13.context

        if (if context == nil then context else context.kind) ~= "script" or context.scriptId == nil or p13.sourceLine == nil or p13.sourceLine < 1 then
            return nil
        end

        local t6 = {
            scriptId = context.scriptId,
            line = p13.sourceLine
        }
        local label = context.label

        if string.sub(string.lower(label), -4) ~= ".lua" then
            label ..= ".lua"
        end

        t6.label = label .. ":" .. tostring(p13.sourceLine)
        t6.navigable = p8.scriptNames[context.scriptId] ~= nil

        return t6
    end

    v95 = 0
    v92 = nil

    for _, v102 in t1 do
        if v30[v102.value] ~= nil then
            v92 = v102
            v95 += 1
        end
    end

    local v103 = v95 == #t1
    local v104

    if v95 == 0 then
        v104 = "None"
    elseif v103 then
        v104 = "All Messages"
    elseif v95 ~= 1 or v92 == nil then
        v104 = tostring(v95) .. " Types"
    else
        v104 = v92.label

        local v105 = t4[v92.value]

        if v105 == nil then
            v105 = 0
        end

        v104 ..= " (" .. tostring(v105) .. ")"
    end

    v89 = nil

    for v106, v107 in t3 do
        local _ = v106 - 1

        if v107.key == v32 == true then
            v89 = v107
            break
        end

        v89 = nil
    end

    if v89 ~= nil then
        v89 = v89.label
    end

    if v89 == nil then
        v89 = "All Contexts"
    end

    local function v108(p14, p15, p16) -- line: 383
        -- upvalues: p8 (copy), v27 (copy), v29 (copy), v44 (copy), getScriptEditorContextMenuSize (copy)
        local v109 = v44.value:getValue()

        if not v109 then
            return nil
        end

        v27(nil)

        local AbsolutePosition = p14.AbsolutePosition
        local AbsolutePosition2 = v109.AbsolutePosition
        local v110 = Vector2.new(0, p14.AbsoluteSize.Y)
        local v111 = AbsolutePosition - AbsolutePosition2 + v110
        local v112 = getScriptEditorContextMenuSize(p16, p8.fontSizeScale)

        v29({
            position = Vector2.new(math.clamp(v111.X, 0, (math.max(0, v109.AbsoluteSize.X - v112.X))), (math.clamp(v111.Y, 0, (math.max(0, v109.AbsoluteSize.Y - math.min(v112.Y, v109.AbsoluteSize.Y)))))),
            maxHeight = math.max(1, v109.AbsoluteSize.Y - v111.Y),
            kind = p15
        })
    end

    local function v119(p17) -- line: 421
        -- upvalues: v25 (copy), v27 (copy), v39 (copy), v45 (copy), v46 (copy), v49 (copy), RunService (copy)
        if p17 == "" then
            return nil
        end

        v27(nil)
        v25(p17)
        task.defer(function() -- line: 401
            -- upvalues: v39 (copy), v45 (copy), v46 (copy), v49 (copy), RunService (copy)
            RunService.Heartbeat:Wait()

            local v120 = v46.value:getValue()
            local v121 = v45.value:getValue()

            if not (if v120 == nil then v120 else v120.Parent) then
                return nil
            end

            v49.value = false
            v39(false)

            if v121 then
                v121.CanvasPosition = Vector2.zero
            end

            v120:CaptureFocus()
            v120.SelectionStart = 1
            v120.CursorPosition = #v120.Text + 1
        end)
    end

    local function v122(p18, p19, p20) -- line: 429
        -- upvalues: v48 (copy)
        if p19.SelectionStart < 1 or p19.CursorPosition < 1 or p19.SelectionStart == p19.CursorPosition then
            return nil
        end

        v48.value = {
            key = p18,
            text = p20,
            selectionStart = p19.SelectionStart,
            cursorPosition = p19.CursorPosition
        }
    end

    local function v123(p21, p22, p23) -- line: 440
        -- upvalues: v48 (copy)
        if not (p22.SelectionStart < 1) and not (p22.CursorPosition < 1) and p22.SelectionStart ~= p22.CursorPosition then
            v48.value = {
                key = p21,
                text = p23,
                selectionStart = p22.SelectionStart,
                cursorPosition = p22.CursorPosition
            }
        end

        local value = v48.value

        if (if value == nil then value else value.key) ~= p21 or value.text ~= p23 then
            return nil
        end

        local v124 = math.min(value.selectionStart, value.cursorPosition)
        local v125 = math.max(value.selectionStart, value.cursorPosition)

        return if v124 ~= v125 then string.sub(p23, v124, v125 - 1) else nil
    end

    local v127

    local function v128(p24, p25, p26, p27, p28, p29) -- line: 459
        -- upvalues: p8 (copy), v27 (copy), v29 (copy), v44 (copy), v123 (copy), v127 (ref), StringUtil (copy), getScriptEditorContextMenuSize (copy)
        local v129 = if p29 == nil then p28 else p29
        local v130 = v44.value:getValue()

        if not v130 then
            return nil
        end

        v29(nil)

        local v131 = Vector2.new(p26.Position.X, p26.Position.Y) - v130.AbsolutePosition
        local t8 = {
            position = Vector2.zero
        }

        t8.maxHeight = math.max(1, v130.AbsoluteSize.Y)
        t8.lineText = v129

        local time = p27.time

        t8.timestampedLineText = StringUtil.formatCountdownTime(math.floor(time * 100) / 100, {
            seconds = true,
            minutes = true,
            decimalPoints = 2
        }) .. " " .. v129
        t8.selectedText = v123(p24, p25, p28)

        local v133 = getScriptEditorContextMenuSize(v127(t8), p8.fontSizeScale)
        local v134 = math.min(v133.Y, t8.maxHeight)

        t8.position = Vector2.new(math.clamp(v131.X, 0, (math.max(0, v130.AbsoluteSize.X - v133.X))), (math.clamp(v131.Y, 0, (math.max(0, v130.AbsoluteSize.Y - v134)))))
        v27(t8)
    end

    useEffect(function() -- line: 483
        -- upvalues: v41 (copy), v44 (copy)
        local v140 = v44.value:getValue()

        if not v140 then
            return nil
        end

        local function v141() -- line: 488
            -- upvalues: v140 (copy), v41 (copy)
            return v41(v140.AbsoluteSize.X)
        end

        v41(v140.AbsoluteSize.X)

        local connection = v140:GetPropertyChangedSignal("AbsoluteSize"):Connect(v141)

        return function() -- line: 493
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 498
        -- upvalues: v34 (copy), v35 (copy), v71 (copy)
        if not v71 and v34 ~= "" then
            v35("")
        end
    end, { v71, v34 })
    useEffect(function() -- line: 503
        -- upvalues: v39 (copy), v45 (copy), v49 (copy), v54 (copy), v55 (copy)
        local v142 = v45.value:getValue()

        if not v142 then
            return nil
        end

        local connection = v142:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- line: 508
            -- upvalues: v142 (copy), v39 (copy), v49 (copy), v54 (copy), v55 (copy)
            if v55.value then
                v49.value = false
                v39(false)

                return nil
            end

            if v54.value then
                return nil
            end

            local v144 = math.max(0, v142.AbsoluteCanvasSize.Y - v142.AbsoluteSize.Y) - v142.CanvasPosition.Y <= 2

            v49.value = v144
            v39(v144)
        end)

        return function() -- line: 521
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 525
        -- upvalues: v39 (copy), v45 (copy), v49 (copy), v54 (copy), v55 (copy), v57 (copy), v78 (copy), RunService (copy), UserInputService (copy)
        local connection = UserInputService.InputEnded:Connect(function(p30) -- line: 526
            -- upvalues: v55 (copy)
            if p30.UserInputType == Enum.UserInputType.MouseButton1 then
                v55.value = false
            end
        end)
        local connection2 = RunService.RenderStepped:Connect(function(p31) -- line: 531
            -- upvalues: v39 (copy), v45 (copy), v49 (copy), v54 (copy), v55 (copy), v57 (copy), v78 (copy), UserInputService (copy)
            if not v55.value then
                return nil
            end

            if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                local v145 = v45.value:getValue()

                if if v145 == nil then v145 else v145.Parent then
                    local Y = UserInputService:GetMouseLocation().Y
                    local Y2 = v145.AbsolutePosition.Y
                    local v146 = Y2 + v145.AbsoluteSize.Y
                    local v148 = math.min(v78, v145.AbsoluteSize.Y / 2)

                    if v148 <= 0 then
                        return nil
                    end

                    local v149, v150

                    if Y < Y2 + v148 then
                        v149 = -1
                        v150 = math.clamp((Y2 + v148 - Y) / v148, 0, 1)
                    elseif v146 - v148 < Y then
                        v149 = 1
                        v150 = math.clamp((Y - (v146 - v148)) / v148, 0, 1)
                    else
                        v149 = 0
                        v150 = 0
                    end

                    if v149 == 0 then
                        return nil
                    end

                    local v154 = math.max(0, v145.AbsoluteCanvasSize.Y - v145.AbsoluteSize.Y)
                    local v156 = (math.exp(v150 * 3) - 1) / 19.085536923187668
                    local v157 = v57 * 24 * v156
                    local v159 = math.clamp(v145.CanvasPosition.Y + v149 * v157 * p31, 0, v154)

                    if v159 == v145.CanvasPosition.Y then
                        return nil
                    end

                    v49.value = false
                    v39(false)
                    v54.value = true
                    v145.CanvasPosition = Vector2.new(v145.CanvasPosition.X, v159)
                    v54.value = false

                    return
                end
            end

            v55.value = false

            return nil
        end)

        return function() -- line: 579
            -- upvalues: connection (copy), connection2 (copy), v55 (copy)
            v55.value = false
            connection:Disconnect()
            connection2:Disconnect()
        end
    end, { v57, v78 })
    useEffect(function() -- line: 585
        -- upvalues: p8 (copy), v38 (copy), v45 (copy), v49 (copy), v54 (copy), RunService (copy)
        local v160 = v45.value:getValue()

        if not v160 then
            return nil
        end

        if #p8.consoleGroups == 0 then
            v160.CanvasPosition = Vector2.zero

            return nil
        end

        if v38 and v49.value then
            local v161 = false

            task.defer(function() -- line: 598
                -- upvalues: v160 (copy), v161 (ref), v54 (copy), RunService (copy)
                RunService.Heartbeat:Wait()

                if v161 or not v160.Parent then
                    return nil
                end

                v54.value = true

                local v163 = math.max(0, v160.AbsoluteCanvasSize.Y - v160.AbsoluteSize.Y)

                v160.CanvasPosition = Vector2.new(0, v163)
                task.defer(function() -- line: 606
                    -- upvalues: v54 (copy)
                    v54.value = false

                    return v54.value
                end)
            end)

            return function() -- line: 611
                -- upvalues: v161 (ref)
                v161 = true
            end
        end

        return nil
    end, { v85, v22, v57, v38, v30, v32, v34, v36 })

    local function v164() -- line: 632
        -- upvalues: p8 (copy), v42 (copy), v43 (copy), v47 (copy), v50 (copy), v51 (copy), v52 (copy), DeviceUtil (copy)
        local v165 = string.gsub(v42, "^%s*(.-)%s*$", "%1")

        if v165 == "" then
            return nil
        end

        p8.onExecuteConsoleCommand(v165)

        local value = v50.value

        if value[#value - 1 + 1] ~= v165 then
            table.insert(value, v165)
        end

        while #value > 100 do
            table.remove(value, 1)
        end

        v51.value = nil
        v52.value = ""
        v43("")

        if not DeviceUtil.isMobileControls() then
            task.defer(function() -- line: 650
                -- upvalues: v47 (copy)
                local v166 = v47.value:getValue()

                if v166 ~= nil then
                    v166 = v166:CaptureFocus()
                end

                return v166
            end)
        end
    end

    local function v167(p32) -- line: 659
        -- upvalues: v43 (copy), v50 (copy), v51 (copy), v52 (copy), v53 (copy)
        local value = v50.value

        if #value == 0 then
            return nil
        end

        if v51.value ~= nil then
            local v168 = v51.value + p32

            if #value <= v168 then
                v51.value = nil
                v43(v52.value)

                return nil
            end

            v51.value = math.max(0, v168)
        else
            if p32 > 0 then
                return nil
            end

            v52.value = v53.value
            v51.value = #value - 1
        end

        local v169 = value[v51.value + 1]

        if v169 ~= nil then
            v43(v169)
        end
    end

    useEffect(function() -- line: 684
        -- upvalues: v43 (copy), v47 (copy), v50 (copy), v51 (copy), v52 (copy), v167 (copy), UserInputService (copy)
        local connection = UserInputService.InputBegan:Connect(function(p33) -- line: 685
            -- upvalues: v43 (copy), v47 (copy), v50 (copy), v51 (copy), v52 (copy), v167 (copy), UserInputService (copy)
            local v170 = v47.value:getValue()

            if v170 == nil or UserInputService:GetFocusedTextBox() ~= v170 then
                return nil
            end

            if p33.KeyCode == Enum.KeyCode.Up then
                v167(-1)
            else
                if p33.KeyCode ~= Enum.KeyCode.Down then
                    return nil
                end

                local value = v50.value

                if #value ~= 0 and v51.value ~= nil then
                    local v171 = v51.value + 1

                    if #value <= v171 then
                        v51.value = nil
                        v43(v52.value)
                    else
                        v51.value = math.max(0, v171)

                        local v172 = value[v51.value + 1]

                        if v172 ~= nil then
                            v43(v172)
                        end
                    end
                end
            end

            task.defer(function() -- line: 697
                -- upvalues: v170 (copy), UserInputService (copy)
                if UserInputService:GetFocusedTextBox() ~= v170 then
                    return nil
                end

                v170.CursorPosition = #v170.Text + 1
                v170.SelectionStart = -1
            end)
        end)

        return function() -- line: 705
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})

    local n2 = 0
    local n3 = 0
    local t9 = {}

    local function v173(p34, p35) -- line: 712
        -- upvalues: ScriptEditorUtil (copy)
        return ScriptEditorUtil:truncateConsoleMessage(p34.text .. (if p35 then " (x" .. tostring(p35.totalCount) .. ")" else ""))
    end

    local function v175(p36) -- line: 724
        -- upvalues: v22 (copy), v81 (copy), v83 (copy), v100 (copy), StringUtil (copy), ScriptEditorUtil (copy)
        local t10 = {}
        local n4 = 0
        local v176 = false

        local function v177(p37, p38) -- line: 729
            -- upvalues: t10 (copy), n4 (ref), v176 (ref)
            local v178 = #t10
            local v179 = n4
            local v180 = string.rep(" ", #p37)
            local v181 = string.split(p38, "\n")
            local v182 = #v181 - 1
            local v183 = false

            while true do
                if v183 then
                    v182 -= 1
                else
                    v183 = true
                end

                if not (v182 >= 0) then
                    break
                end

                local v184 = (if v182 == 0 then p37 else v180) .. v181[v182 + 1]
                local v185 = #v184 + (if #t10 > 0 then 1 else 0)

                if #t10 >= 5000 or n4 + v185 > 189965 then
                    while v178 < #t10 do
                        t10[#t10] = nil
                    end

                    n4 = v179
                    v176 = true

                    return false
                end

                table.insert(t10, v184)
                n4 += v185
            end

            return true
        end

        local v186 = true
        local v187 = #p36 - 1
        local v188 = false

        while true do
            if v188 then
                v187 -= 1
            else
                v188 = true
            end

            if not (v187 >= 0 and v186) then
                break
            end

            local v189 = p36[v187 + 1]
            local v190 = v189.totalCount > 1

            v190 = v190 and v22[v189.id] ~= nil

            local latestLine, time, formatCountdownTime, v191, v192, v193, rep, v194, v195, text, totalCount, v196, v197, v198, v199

            if v190 then
                local v200 = #v189.occurrences - 1
                local v201 = false

                while true do
                    if v201 then
                        v200 -= 1
                    else
                        v201 = true
                    end

                    if v200 >= 0 then
                        local v202 = v189.occurrences[v200 + 1]
                        local time = v202.time
                        local v204 = StringUtil.formatCountdownTime(math.floor(time * 100) / 100, {
                            seconds = true,
                            minutes = true,
                            decimalPoints = 2
                        })
                        local v207 = string.rep(" ", v83) .. v204 .. string.rep(" ", (math.max(1, v81 - #v204)))
                        local v208 = ScriptEditorUtil:truncateConsoleMessage(v202.text .. "")
                        local v209 = v100(v202)

                        if v209 ~= nil then
                            v208 ..= "  " .. v209.label
                        end

                        if v177(v207, v208) then
                            continue
                        end

                        v186 = false
                    end

                    break
                end

                if v186 then
                    if v189.totalCount > #v189.occurrences then
                        if v177(string.rep(" ", v83 + v81), "Showing latest " .. tostring(#v189.occurrences) .. " of " .. tostring(v189.totalCount) .. " occurrences") then
                            latestLine = v189.latestLine
                            v199 = if v189.totalCount > 1 then v189 else nil
                            time = latestLine.time
                            formatCountdownTime = StringUtil.formatCountdownTime
                            v191 = time * 100
                            v192 = formatCountdownTime(math.floor(v191) / 100, {
                                seconds = true,
                                minutes = true,
                                decimalPoints = 2
                            })
                            v193 = string.rep(" ", 0)
                            rep = string.rep
                            v194 = v81 - #v192
                            v195 = v193 .. v192 .. rep(" ", (math.max(1, v194)))
                            text = latestLine.text

                            if v199 then
                                totalCount = v199.totalCount
                                v196 = " (x" .. tostring(totalCount) .. ")"
                            else
                                v196 = ""
                            end

                            v197 = ScriptEditorUtil:truncateConsoleMessage(text .. v196)
                            v198 = v100(latestLine)

                            if v198 ~= nil then
                                v197 ..= "  " .. v198.label
                            end

                            if not v177(v195, v197) then
                                v186 = false
                            end

                            continue
                        end

                        break
                    end

                    latestLine = v189.latestLine
                    v199 = if v189.totalCount > 1 then v189 else nil
                    time = latestLine.time
                    formatCountdownTime = StringUtil.formatCountdownTime
                    v191 = time * 100
                    v192 = formatCountdownTime(math.floor(v191) / 100, {
                        seconds = true,
                        minutes = true,
                        decimalPoints = 2
                    })
                    v193 = string.rep(" ", 0)
                    rep = string.rep
                    v194 = v81 - #v192
                    v195 = v193 .. v192 .. rep(" ", (math.max(1, v194)))
                    text = latestLine.text

                    if v199 then
                        totalCount = v199.totalCount
                        v196 = " (x" .. tostring(totalCount) .. ")"
                    else
                        v196 = ""
                    end

                    v197 = ScriptEditorUtil:truncateConsoleMessage(text .. v196)
                    v198 = v100(latestLine)

                    if v198 ~= nil then
                        v197 ..= "  " .. v198.label
                    end

                    if not v177(v195, v197) then
                        v186 = false
                    end

                    continue
                end

                break
            end

            latestLine = v189.latestLine
            v199 = if v189.totalCount > 1 then v189 else nil
            time = latestLine.time
            v192 = StringUtil.formatCountdownTime(math.floor(time * 100) / 100, {
                seconds = true,
                minutes = true,
                decimalPoints = 2
            })
            v195 = string.rep(" ", 0) .. v192 .. string.rep(" ", (math.max(1, v81 - #v192)))
            text = latestLine.text

            if v199 then
                totalCount = v199.totalCount
                v196 = " (x" .. tostring(totalCount) .. ")"
            else
                v196 = ""
            end

            v197 = ScriptEditorUtil:truncateConsoleMessage(text .. v196)
            v198 = v100(latestLine)

            if v198 ~= nil then
                v197 ..= "  " .. v198.label
            end

            if not v177(v195, v197) then
                v186 = false
            end
        end

        local t11 = {}
        local v213 = #t10 - 1
        local v214 = false

        while true do
            if v214 then
                v213 -= 1
            else
                v214 = true
            end

            if v213 >= 0 then
                table.insert(t11, t10[v213 + 1])
                continue
            end

            break
        end

        if v176 then
            table.insert(t11, 1, "... earlier console output omitted")
        end

        return table.concat(t11, "\n")
    end

    local function v216() -- line: 843
        -- upvalues: p8 (copy), v119 (copy), v175 (copy)
        return v119(v175(p8.consoleGroups))
    end

    local function v217() -- line: 846
        -- upvalues: t5 (copy), v119 (copy), v175 (copy)
        return v119(v175(t5))
    end

    useEffect(function() -- line: 849
        -- upvalues: p8 (copy), v20 (copy), v25 (copy), v27 (copy), v39 (copy), v45 (copy), v46 (copy), v49 (copy), v175 (copy), RunService (copy)
        if p8.copyAllRequestId == v20.value then
            return nil
        end

        v20.value = p8.copyAllRequestId

        if p8.copyAllRequestId == 0 then
            return
        end

        local v218 = v175(p8.consoleGroups)

        if v218 == "" then
            return
        end

        v27(nil)
        v25(v218)
        task.defer(function() -- line: 401
            -- upvalues: v39 (copy), v45 (copy), v46 (copy), v49 (copy), RunService (copy)
            RunService.Heartbeat:Wait()

            local v219 = v46.value:getValue()
            local v220 = v45.value:getValue()

            if not (if v219 == nil then v219 else v219.Parent) then
                return nil
            end

            v49.value = false
            v39(false)

            if v220 then
                v220.CanvasPosition = Vector2.zero
            end

            v219:CaptureFocus()
            v219.SelectionStart = 1
            v219.CursorPosition = #v219.Text + 1
        end)
    end, { p8.copyAllRequestId })
    useEffect(function() -- line: 858
        -- upvalues: p8 (copy), v21 (copy), v25 (copy), v27 (copy), v39 (copy), v45 (copy), v46 (copy), v49 (copy), t5 (copy), v175 (copy), RunService (copy)
        if p8.copyVisibleRequestId == v21.value then
            return nil
        end

        v21.value = p8.copyVisibleRequestId

        if p8.copyVisibleRequestId == 0 then
            return
        end

        local v221 = v175(t5)

        if v221 == "" then
            return
        end

        v27(nil)
        v25(v221)
        task.defer(function() -- line: 401
            -- upvalues: v39 (copy), v45 (copy), v46 (copy), v49 (copy), RunService (copy)
            RunService.Heartbeat:Wait()

            local v222 = v46.value:getValue()
            local v223 = v45.value:getValue()

            if not (if v222 == nil then v222 else v222.Parent) then
                return nil
            end

            v49.value = false
            v39(false)

            if v223 then
                v223.CanvasPosition = Vector2.zero
            end

            v222:CaptureFocus()
            v222.SelectionStart = 1
            v222.CursorPosition = #v222.Text + 1
        end)
    end, { p8.copyVisibleRequestId })

    local function v224(p39, p40, p41, p42, p43) -- line: 867
        -- upvalues: p8 (copy), v23 (copy), v36 (copy), v39 (copy), v40 (copy), v48 (copy), v49 (copy), v55 (copy), v56 (copy), v57 (copy), v58 (copy), v59 (copy), v60 (copy), v61 (copy), v64 (copy), v65 (copy), v76 (copy), v86 (copy), v100 (copy), v122 (copy), v128 (copy), n2 (ref), n3 (ref), t9 (copy), ColorUtil (copy), StringUtil (copy), src (copy), TextService (copy), ScriptEditorUtil (copy), ScriptEditorDisclosureIcon (copy), scaleScriptEditorUi (copy), v15 (copy)
        local v225 = p42 ~= nil and p42
        local v226 = p43 ~= nil and p43
        local v227 = p41 ~= nil
        local v229 = v60 + (if v226 then v60 else 0)
        local v231 = ScriptEditorUtil:truncateConsoleMessage(p39.text .. (if p41 then " (x" .. tostring(p41.totalCount) .. ")" else ""))
        local v232 = v100(p39)
        local v233 = if v232 == nil then 0 else scaleScriptEditorUi(12, p8.fontSizeScale)
        local v235 = math.max(0, v40 - v61 * 2 - v229 - v59 - scaleScriptEditorUi(80, p8.fontSizeScale) - v233 - v65)
        local v236 = if v232 == nil then 0 else math.min(v235, TextService:GetTextSize(v232.label, v56, Enum.Font.RobotoMono, Vector2.new(10000, v57)).X + v64)
        local v240 = math.max(v229 + v59 + scaleScriptEditorUi(80, p8.fontSizeScale) + v233, v40 - v61 * 2 - v65 - v236)
        local v241 = v236 + v233
        local v243 = v57 * math.max(1, #string.split(v231, "\n"))
        local v246 = math.max(scaleScriptEditorUi(80, p8.fontSizeScale), v40 - v61 * 2 - v229 - v59 - v241 - v65 - scaleScriptEditorUi(10, p8.fontSizeScale))
        local Y = TextService:GetTextSize("M", v56, Enum.Font.RobotoMono, Vector2.new(v246, 1E+05)).Y
        local v247 = if v36 then TextService:GetTextSize(v231, v56, Enum.Font.RobotoMono, Vector2.new(v246, 1E+05)).Y else 0
        local v250 = math.max(v243, if not (v36 and Y > 0) then 0 else math.ceil(v247 / Y) * v57)

        n3 += v250

        local t12 = {}
        local v251 = n2

        n2 += 1
        t12.LayoutOrder = v251
        t12.Size = UDim2.new(1, 0, 0, v250)
        t12.BackgroundTransparency = 1
        t12.BorderSizePixel = 0

        local t13 = {}
        local v252 = #t13
        local t14 = {
            Size = UDim2.fromOffset(v60, v57),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Active = v227,
            Text = "",
            TextColor3 = Color3.fromRGB(170, 170, 170),
            TextSize = v56,
            Font = Enum.Font.RobotoMono,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            [src.Event.MouseButton1Click] = function() -- line: 911
                -- upvalues: p41 (copy), v23 (copy)
                local v253 = p41

                if p41 then
                    local id = p41.id

                    v253 = nil
                    v23(function(p44) -- line: 616
                        -- upvalues: id (copy)
                        local t15 = {}

                        for v254 in p44 do
                            t15[v254] = true
                        end

                        if t15[id] ~= nil then
                            t15[id] = nil
                        else
                            t15[id] = true
                        end

                        return t15
                    end)
                end

                return v253
            end
        }
        local t16 = {}
        local v255 = #t16
        local v256 = v227 and src.createElement(ScriptEditorDisclosureIcon, {
            expanded = v225,
            size = v58,
            color = Color3.fromRGB(170, 170, 170)
        })

        if v256 then
            t16[v255 + 1] = v256
        end

        t13[v252 + 1] = src.createElement("TextButton", t14, t16)

        local v257 = v252 + 2
        local createElement = src.createElement
        local t17 = {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(v229, 0),
            Size = UDim2.fromOffset(v59, v250)
        }
        local time = p39.time

        t17.Text = StringUtil.formatCountdownTime(math.floor(time * 100) / 100, {
            seconds = true,
            minutes = true,
            decimalPoints = 2
        })
        t17.TextColor3 = Color3.fromRGB(128, 128, 128)
        t17.TextSize = v56
        t17.Font = Enum.Font.RobotoMono
        t17.TextXAlignment = Enum.TextXAlignment.Left
        t17.TextYAlignment = Enum.TextYAlignment.Top
        t13[v257] = createElement("TextLabel", t17)
        t13[v252 + 3] = src.createElement("TextBox", {
            Position = UDim2.fromOffset(v229 + v59, 0),
            Size = UDim2.new(1, -v229 - v59 - v241, 0, v250),
            BackgroundTransparency = 1,
            Text = v231,
            TextColor3 = v15(p39.lineType),
            TextSize = v56,
            Font = Enum.Font.RobotoMono,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            LineHeight = v57 / v56,
            MultiLine = true,
            TextWrapped = v36,
            TextEditable = v76,
            ClearTextOnFocus = false,
            [src.Change.Text] = function(p45) -- line: 952
                -- upvalues: v231 (copy)
                if p45.Text ~= v231 then
                    p45.Text = v231
                end
            end,
            [src.Change.SelectionStart] = function(p46) -- line: 957
                -- upvalues: p40 (copy), v231 (copy), v122 (copy)
                return v122(p40, p46, v231)
            end,
            [src.Change.CursorPosition] = function(p47) -- line: 960
                -- upvalues: p40 (copy), v231 (copy), v122 (copy)
                return v122(p40, p47, v231)
            end,
            [src.Event.InputBegan] = function(p48, p49) -- line: 963
                -- upvalues: p39 (copy), p40 (copy), v231 (copy), v39 (copy), v48 (copy), v49 (copy), v55 (copy), v128 (copy)
                if p49.UserInputType == Enum.UserInputType.MouseButton1 then
                    v48.value = nil
                    v55.value = true
                    v49.value = false
                    v39(false)
                elseif p49.UserInputType == Enum.UserInputType.MouseButton2 then
                    v128(p40, p48, p49, p39, v231)
                end
            end,
            [src.Event.Focused] = v86
        })

        local createFragment, t19, createElement3, t20, hexColor, v260, v261

        if v232 ~= nil then
            if v236 > 0 then
                createFragment = src.createFragment
                t19 = {}
                createElement3 = src.createElement
                t20 = {
                    Position = UDim2.fromOffset(v240, 0),
                    Size = UDim2.fromOffset(v236, v57),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    Active = v232.navigable,
                    Text = v232.label
                }
                hexColor = ColorUtil.hexColor
                v260 = if v232.navigable then 8363962 else 7829367
                t20.TextColor3 = hexColor(v260)
                t20.TextSize = v56
                t20.Font = Enum.Font.RobotoMono
                t20.TextXAlignment = Enum.TextXAlignment.Right
                t20.TextYAlignment = Enum.TextYAlignment.Top
                t20.TextTruncate = Enum.TextTruncate.AtEnd

                t20[src.Event.MouseButton1Click] = function() -- line: 989
                    -- upvalues: v232 (copy), p8 (copy)
                    if v232.navigable then
                        p8.onSelectSource(v232.scriptId, v232.line)
                    end
                end

                t20[src.Event.MouseEnter] = function(p50) -- line: 994
                    -- upvalues: v232 (copy), ColorUtil (copy)
                    if not v232.navigable then
                        return nil
                    end

                    p50.TextColor3 = ColorUtil.hexColor(10280190)

                    local Underline = p50:FindFirstChild("Underline")

                    if if Underline == nil then Underline else Underline:IsA("Frame") then
                        Underline.Visible = true
                    end
                end

                t20[src.Event.MouseLeave] = function(p51) -- line: 1008
                    -- upvalues: v232 (copy), ColorUtil (copy)
                    if not v232.navigable then
                        return nil
                    end

                    p51.TextColor3 = ColorUtil.hexColor(8363962)

                    local Underline = p51:FindFirstChild("Underline")

                    if if Underline == nil then Underline else Underline:IsA("Frame") then
                        Underline.Visible = false
                    end
                end

                t19.Source = createElement3("TextButton", t20, {
                    Underline = src.createElement("Frame", {
                        BorderSizePixel = 0,
                        Visible = false,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.new(0, 0, 1, -scaleScriptEditorUi(2, p8.fontSizeScale)),
                        Size = UDim2.new(1, 0, 0, 1),
                        BackgroundColor3 = ColorUtil.hexColor(10280190)
                    })
                })
                v261 = createFragment(t19)
            else
                v261 = false
            end
        else
            v261 = false
        end

        if v261 then
            t13[v252 + 4] = v261
        end

        table.insert(t9, (src.createFragment({
            [p40] = src.createElement("Frame", t12, t13)
        })))
    end

    local function v263(p52, p53) -- line: 1041
        -- upvalues: v56 (copy), v57 (copy), v59 (copy), v60 (copy), n2 (ref), n3 (ref), t9 (copy), src (copy)
        n3 += v57

        local t21 = {}
        local v264 = n2

        n2 += 1
        t21.LayoutOrder = v264
        t21.Size = UDim2.new(1, 0, 0, v57)
        t21.BackgroundTransparency = 1
        table.insert(t9, (src.createFragment({
            [p53] = src.createElement("Frame", t21, {
                src.createElement("TextBox", {
                    Position = UDim2.fromOffset(v60 * 2 + v59, 0),
                    Size = UDim2.new(1, -v60 * 2 - v59, 0, v57),
                    BackgroundTransparency = 1,
                    Text = p52,
                    TextColor3 = Color3.fromRGB(128, 128, 128),
                    TextSize = v56,
                    Font = Enum.Font.RobotoMono,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextEditable = true,
                    ClearTextOnFocus = false,
                    [src.Change.Text] = function(p54) -- line: 1062
                        -- upvalues: p52 (copy)
                        if p54.Text ~= p52 then
                            p54.Text = p52
                        end
                    end
                })
            })
        })))
    end

    local v267 = math.max(0, #t5 - 120)
    local v270 = math.max(0, 150 - (#t5 - v267) - (if v267 > 0 then 1 else 0))
    local t24 = {}
    local v269 = #t5 - 1
    local v268 = false
    local v271, v272, v273, v274, v275, v276, v277, v278

    while true do
        if v268 then
            v269 -= 1
        else
            v268 = true
        end

        if not (v267 <= v269) then
            break
        end

        v271 = t5[v269 + 1]

        local v279 = v22[v271.id] == nil

        v272 = v279 or v271.totalCount <= 1 or v270 <= 0

        if not v272 then
            local v280 = #v271.occurrences

            v273 = v280 < v271.totalCount
            v278 = if v273 then 1 else 0

            local v281 = v280 + v278

            v278 = v273 or v270 < v281
            v274 = if v278 then 1 else 0
            v275 = v270 - v274
            v276 = math.max(0, v275)
            v277 = math.min(v280, v276)
            v279 = v277 + (if v278 then 1 else 0)

            if v279 ~= 0 then
                t24[v271.id] = {
                    occurrenceCount = v277,
                    showSummary = v278
                }
                v270 -= v279
            end
        end
    end

    if v267 > 0 then
        v263(tostring(v267) .. " older console group" .. (v267 == 1 and "" or "s") .. " hidden (Copy Visible includes them)", "older-groups-hidden")
    end

    local function v282(p55, p56) -- line: 1118
        -- upvalues: v22 (copy), v224 (copy), v263 (copy), v267 (copy), t24 (copy)
        local v283 = p55.totalCount > 1
        local v284 = v283 and v22[p55.id] ~= nil
        local v285 = v267 <= p56

        if v285 then
            v224(p55.latestLine, p55.id, if v283 then p55 else nil, v284)
        end

        if not v284 then
            return
        end

        local v286 = #p55.occurrences
        local v287 = t24[p55.id]

        if v285 and (if v287 == nil then v287 else v287.showSummary) == true then
            v263("Showing latest " .. tostring(v287.occurrenceCount) .. " of " .. tostring(p55.totalCount) .. " occurrences", p55.id .. "-summary")
        end

        for v289, v290 in p55.occurrences do
            local v291 = v289 - 1

            if v285 and v287 ~= nil and v286 - v287.occurrenceCount <= v291 then
                v224(v290, p55.id .. "-" .. tostring(v291), nil, false, true)
            end
        end
    end

    for v292, v293 in t5 do
        v282(v293, v292 - 1, t5)
    end

    v282 = if v24 ~= nil then v24 else ""

    if #t5 == 0 and #p8.consoleGroups ~= 0 then
        v263("No console messages match the current filters", "no-filter-results")
    end

    v270 = function(p57) -- line: 1168
        return p57.totalCount > 1
    end

    local t25 = {}

    v271 = 0

    for v294, v295 in t5 do
        v276 = v294 - 1

        if v295.totalCount > 1 == true then
            v271 += 1
            t25[v271] = v295
        end
    end

    v271 = function(p58) -- line: 1181
        return p58.id
    end

    local v296 = table.create(#t25)

    for v297, v298 in t25 do
        v276 = v297 - 1
        v296[v297] = v298.id
    end

    v127 = function(p59) -- line: 1191
        -- upvalues: p8 (copy), v22 (copy), v23 (copy), v25 (copy), v27 (copy), v39 (copy), v45 (copy), v46 (copy), v49 (copy), t5 (copy), v119 (copy), v216 (copy), v217 (copy), v296 (copy), RunService (copy)
        local t26 = {
            label = "Copy Selection",
            shortcut = "Ctrl+C",
            disabled = p59.selectedText == nil,
            onActivated = function() -- onActivated | line: 1196
                -- upvalues: p59 (copy), v25 (copy), v27 (copy), v39 (copy), v45 (copy), v46 (copy), v49 (copy), RunService (copy)
                if p59.selectedText == nil then
                    return false
                end

                local selectedText = p59.selectedText

                if selectedText == "" then
                    return nil
                end

                v27(nil)
                v25(selectedText)
                task.defer(function() -- line: 401
                    -- upvalues: v39 (copy), v45 (copy), v46 (copy), v49 (copy), RunService (copy)
                    RunService.Heartbeat:Wait()

                    local v299 = v46.value:getValue()
                    local v300 = v45.value:getValue()

                    if not (if v299 == nil then v299 else v299.Parent) then
                        return nil
                    end

                    v49.value = false
                    v39(false)

                    if v300 then
                        v300.CanvasPosition = Vector2.zero
                    end

                    v299:CaptureFocus()
                    v299.SelectionStart = 1
                    v299.CursorPosition = #v299.Text + 1
                end)

                return nil
            end
        }
        local t27 = {
            label = "Copy Line",
            onActivated = function() -- onActivated | line: 1202
                -- upvalues: p59 (copy), v119 (copy)
                return v119(p59.lineText)
            end
        }
        local t28 = {
            label = "Copy Line with Timestamp",
            onActivated = function() -- onActivated | line: 1208
                -- upvalues: p59 (copy), v119 (copy)
                return v119(p59.timestampedLineText)
            end
        }
        local t29 = {
            label = "Copy Visible",
            dividerBefore = true,
            disabled = #t5 == 0,
            onActivated = v217
        }
        local t30 = {
            label = "Copy All",
            shortcut = "Ctrl+A",
            disabled = #p8.consoleGroups == 0,
            onActivated = v216
        }
        local t31 = {
            label = "Expand All Repeats",
            dividerBefore = true
        }
        local v301 = #v296 == 0

        if not v301 then
            v301 = true

            for v302, v303 in v296 do
                local _ = v302 - 1

                if v22[v303] == nil then
                    v301 = false
                    break
                end

                v301 = true
            end
        end

        t31.disabled = v301

        t31.onActivated = function() -- line: 1247
            -- upvalues: v23 (copy), v296 (copy)
            local t32 = {}

            for _, v304 in v296 do
                t32[v304] = true
            end

            return v23(t32)
        end

        return {
            t26,
            t27,
            t28,
            t29,
            t30,
            t31,
            {
                label = "Collapse All Repeats",
                disabled = next(v22) == nil,
                onActivated = function() -- onActivated | line: 1257
                    -- upvalues: v23 (copy)
                    return v23({})
                end
            },
            {
                label = "Clear Console",
                dividerBefore = true,
                danger = true,
                onActivated = p8.onClearConsole
            }
        }
    end

    local function v305(p60) -- line: 1267
        -- upvalues: v31 (copy)
        v31(function(p61) -- line: 1268
            -- upvalues: p60 (copy)
            local t36 = {}

            for v306 in p61 do
                t36[v306] = true
            end

            if t36[p60] ~= nil then
                t36[p60] = nil
            else
                t36[p60] = true
            end

            return t36
        end)
    end

    v273 = {
        label = "All",
        keepOpen = true
    }

    if v103 then
        v273.checkState = "checked"
    elseif v95 == 0 then
        v273.checkState = "unchecked"
    else
        v273.checkState = "indeterminate"
    end

    function v273.onActivated() -- line: 1288
        -- upvalues: v31 (copy), v103 (copy), v3 (copy)
        return v31(if v103 then {} else v3())
    end

    local t37 = {
        v273
    }

    v95 = #t37

    v273 = function(p62, p63) -- line: 1293
        -- upvalues: v30 (copy), t4 (copy), v305 (copy)
        local label = p62.label
        local v308 = t4[p62.value]

        if v308 == nil then
            v308 = 0
        end

        local t38 = {
            label = label .. " (" .. tostring(v308) .. ")",
            dividerBefore = p63 == 0,
            checkState = v30[p62.value] == nil and "unchecked" or "checked",
            keepOpen = true
        }

        t38.onActivated = function() -- line: 1308
            -- upvalues: p62 (copy), v305 (copy)
            return v305(p62.value)
        end

        return t38
    end

    v272 = table.create(#t1)

    for v310, v311 in t1 do
        v272[v310] = v273(v311, v310 - 1, t1)
    end

    table.move(v272, 1, #v272, v95 + 1, t37)

    local v309 = {}

    v309.label = (v32 == nil and "✓ " or "") .. "All Contexts"

    function v309.onActivated() -- line: 1323
        -- upvalues: v33 (copy)
        return v33(nil)
    end

    local t39 = {
        v309
    }

    v273 = #t39

    v95 = function(p64) -- line: 1328
        -- upvalues: v32 (copy), v33 (copy)
        return {
            label = (v32 == p64.key and "✓ " or "") .. p64.label,
            onActivated = function() -- onActivated | line: 1331
                -- upvalues: p64 (copy), v33 (copy)
                return v33(p64.key)
            end
        }
    end

    v309 = table.create(#t3)

    for v312, v313 in t3 do
        v309[v312] = v95(v313, v312 - 1, t3)
    end

    table.move(v309, 1, #v309, v273 + 1, t39)
    v309 = {
        [src.Ref] = v44.value,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(24, 24, 24),
        BorderSizePixel = 0
    }
    v273 = {}
    v95 = #v273
    t3 = {
        BorderSizePixel = 0,
        ZIndex = 2,
        Size = UDim2.new(1, 0, 0, v72),
        BackgroundColor3 = ColorUtil.hexColor(1973790)
    }
    v278 = {}
    v277 = src.createElement
    v276 = {
        Position = UDim2.fromOffset(v61, scaleScriptEditorUi(3, p8.fontSizeScale))
    }
    v276.Size = UDim2.fromOffset(scaleScriptEditorUi(v67 and 100 or 132, p8.fontSizeScale), v66 - scaleScriptEditorUi(6, p8.fontSizeScale))
    v276.BackgroundColor3 = ColorUtil.hexColor(2960688)
    v276.BorderSizePixel = 0
    v276.AutoButtonColor = false
    v276.Text = v104 .. "  ▾"
    v276.TextColor3 = ColorUtil.hexColor(13421772)
    v276.TextSize = scaleScriptEditorText(11, p8.fontSizeScale)
    v276.Font = Enum.Font.Arial
    v276.TextXAlignment = Enum.TextXAlignment.Left
    v276.TextTruncate = Enum.TextTruncate.AtEnd
    v276.ZIndex = 3

    v276[src.Event.MouseButton1Click] = function(p65) -- line: 1372
        -- upvalues: v108 (copy), t37 (copy)
        return v108(p65, "messageTypes", t37)
    end

    v278.SeverityFilter = v277("TextButton", v276, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, scaleScriptEditorUi(8, p8.fontSizeScale)),
            PaddingRight = UDim.new(0, scaleScriptEditorUi(8, p8.fontSizeScale))
        }),
        src.createElement("UIStroke", {
            Thickness = 1,
            Color = ColorUtil.hexColor(4539717)
        })
    })
    v277 = src.createElement
    v276 = {}
    v276.Position = UDim2.fromOffset(v61 + scaleScriptEditorUi(v67 and 106 or 138, p8.fontSizeScale), scaleScriptEditorUi(3, p8.fontSizeScale))
    v276.Size = UDim2.fromOffset(scaleScriptEditorUi(v67 and 120 or 140, p8.fontSizeScale), v66 - scaleScriptEditorUi(6, p8.fontSizeScale))
    v276.BackgroundColor3 = ColorUtil.hexColor(2960688)
    v276.BorderSizePixel = 0
    v276.AutoButtonColor = false
    v276.Text = v89 .. "  ▾"
    v276.TextColor3 = ColorUtil.hexColor(13421772)
    v276.TextSize = scaleScriptEditorText(11, p8.fontSizeScale)
    v276.Font = Enum.Font.Arial
    v276.TextXAlignment = Enum.TextXAlignment.Left
    v276.TextTruncate = Enum.TextTruncate.AtEnd
    v276.ZIndex = 3

    v276[src.Event.MouseButton1Click] = function(p66) -- line: 1398
        -- upvalues: v108 (copy), t39 (copy)
        return v108(p66, "contexts", t39)
    end

    v278.ContextFilter = v277("TextButton", v276, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, scaleScriptEditorUi(8, p8.fontSizeScale)),
            PaddingRight = UDim.new(0, scaleScriptEditorUi(8, p8.fontSizeScale))
        }),
        src.createElement("UIStroke", {
            Thickness = 1,
            Color = ColorUtil.hexColor(4539717)
        })
    })
    v277 = src.createElement
    v276 = {
        Visible = v69
    }
    v276.Position = UDim2.fromOffset(v61 + scaleScriptEditorUi(v67 and 232 or 284, p8.fontSizeScale), scaleScriptEditorUi(3, p8.fontSizeScale))
    v276.Size = UDim2.fromOffset(scaleScriptEditorUi(v67 and 56 or 68, p8.fontSizeScale), v66 - scaleScriptEditorUi(6, p8.fontSizeScale))

    if v36 then
        v276.BackgroundColor3 = ColorUtil.hexColor(608113)
    else
        v276.BackgroundColor3 = ColorUtil.hexColor(2960688)
    end

    v276.BorderSizePixel = 0
    v276.AutoButtonColor = false
    v276.Text = "WRAP " .. (v36 and "ON" or "OFF")
    v276.TextColor3 = ColorUtil.hexColor(13421772)
    v276.TextSize = scaleScriptEditorText(10, p8.fontSizeScale)
    v276.Font = Enum.Font.ArialBold
    v276.ZIndex = 3

    v276[src.Event.MouseButton1Click] = function() -- line: 1423
        -- upvalues: v37 (copy)
        return v37(function(p67) -- line: 1424
            return not p67
        end)
    end

    v278.WordWrap = v277("TextButton", v276, {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Wrap long console messages onto multiple lines.",
                TextSize = 14,
                Font = Enum.Font.SourceSans,
                Limits = Vector2.new(280, 60)
            })
        })
    })
    v88 = #v278

    local t41

    if v70 then
        v277 = src.createFragment
        t41 = {}
        v276 = src.createElement
        v275 = {}
        v275.Position = UDim2.fromOffset(v61 + scaleScriptEditorUi(v67 and 294 or 358, p8.fontSizeScale), scaleScriptEditorUi(3, p8.fontSizeScale))
        v275.Size = UDim2.fromOffset(scaleScriptEditorUi(v67 and 64 or 76, p8.fontSizeScale), v66 - scaleScriptEditorUi(6, p8.fontSizeScale))

        if v38 then
            v275.BackgroundColor3 = ColorUtil.hexColor(608113)
        else
            v275.BackgroundColor3 = ColorUtil.hexColor(2960688)
        end

        v275.BorderSizePixel = 0
        v275.AutoButtonColor = false
        v275.Text = "FOLLOW " .. (v38 and "ON" or "OFF")
        v275.TextColor3 = ColorUtil.hexColor(13421772)
        v275.TextSize = scaleScriptEditorText(10, p8.fontSizeScale)
        v275.Font = Enum.Font.ArialBold
        v275.ZIndex = 3

        v275[src.Event.MouseButton1Click] = function() -- line: 1452
            -- upvalues: v38 (copy), v39 (copy), v49 (copy)
            local v314 = not v38

            v49.value = v314
            v39(v314)
        end

        t41.FollowOutput = v276("TextButton", v275, {
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    Text = "Automatically scroll to the newest console output.",
                    TextSize = 14,
                    Font = Enum.Font.SourceSans,
                    Limits = Vector2.new(280, 60)
                })
            })
        })
        v70 = v277(t41)
    end

    if v70 then
        v278[v88 + 1] = v70
    end

    v88 = #v278
    v277 = src.createElement
    v276 = {
        Visible = v71,
        AnchorPoint = Vector2.new(1, 0)
    }
    v276.Position = UDim2.new(1, -v61, 0, (if not v67 or v68 then 0 else v66) + scaleScriptEditorUi(3, p8.fontSizeScale))

    if v68 then
        v276.Size = UDim2.fromOffset(v75, v66 - scaleScriptEditorUi(6, p8.fontSizeScale))
    elseif v67 then
        v276.Size = UDim2.new(1, -v61 * 2, 0, v66 - scaleScriptEditorUi(6, p8.fontSizeScale))
    else
        v276.Size = UDim2.fromOffset(scaleScriptEditorUi(190, p8.fontSizeScale), v66 - scaleScriptEditorUi(6, p8.fontSizeScale))
    end

    v276.BackgroundColor3 = ColorUtil.hexColor(3947580)
    v276.BorderSizePixel = 0
    v276.Text = v34
    v276.PlaceholderText = "Filter..."
    v276.PlaceholderColor3 = ColorUtil.hexColor(9868950)
    v276.TextColor3 = ColorUtil.hexColor(13421772)
    v276.TextSize = scaleScriptEditorText(11, p8.fontSizeScale)
    v276.Font = Enum.Font.Arial
    v276.TextXAlignment = Enum.TextXAlignment.Left
    v276.ClearTextOnFocus = false
    v276.ZIndex = 3

    v276[src.Change.Text] = function(p68) -- line: 1488
        -- upvalues: v35 (copy)
        return v35(p68.Text)
    end

    v278.Search = v277("TextBox", v276, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, scaleScriptEditorUi(7, p8.fontSizeScale)),
            PaddingRight = UDim.new(0, scaleScriptEditorUi(7, p8.fontSizeScale))
        }),
        src.createElement("UIStroke", {
            Thickness = 1,
            Color = ColorUtil.hexColor(5658198)
        })
    })
    v273.ConsoleToolbar = src.createElement("Frame", t3, v278)
    v278 = {
        [src.Ref] = v45.value,
        Position = UDim2.fromOffset(0, v72),
        Size = UDim2.new(1, 0, 1, -v72 - v77),
        ClipsDescendants = true,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.fromOffset(0, 0),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        BackgroundTransparency = 1,
        ScrollBarThickness = v62,
        ScrollBarImageTransparency = 0.25,
        BorderSizePixel = 0
    }
    v88 = {}
    v70 = #v88
    t3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, -v65, 0, n3)
    }
    v75 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }

    local v316 = #v75

    for v317, v318 in t9 do
        v75[v316 + v317] = v318
    end

    v88.Rows = src.createElement("Frame", t3, v75)
    v277 = src.createElement
    v276 = {}
    v276[src.Ref] = v46.value
    v276.Size = UDim2.new(1, -v65, 0, (math.max(n3, v57)))
    v276.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    v276.BackgroundTransparency = 0
    v276.BorderSizePixel = 0
    v276.Visible = v24 ~= nil
    v276.ZIndex = 3
    v276.Text = v282
    v276.TextColor3 = ColorUtil.hexColor(12303291)
    v276.TextSize = v56
    v276.Font = Enum.Font.RobotoMono
    v276.TextXAlignment = Enum.TextXAlignment.Left
    v276.TextYAlignment = Enum.TextYAlignment.Top
    v276.LineHeight = v57 / v56
    v276.MultiLine = true
    v276.TextEditable = true
    v276.ClearTextOnFocus = false

    local fromOffset = src.Change.Text
    local v320 = v282

    v276[fromOffset] = function(p69) -- line: 1550
        -- upvalues: v320 (copy)
        if p69.Text ~= v320 then
            p69.Text = v320
        end
    end

    v276[src.Event.FocusLost] = function() -- line: 1555
        -- upvalues: v25 (copy)
        return v25(nil)
    end

    v276[src.Event.InputBegan] = function(p70, p71) -- line: 1558
        -- upvalues: v18 (copy)
        if p71.KeyCode ~= Enum.KeyCode.C or not v18() then
            return nil
        end

        task.defer(function() -- line: 1562
            -- upvalues: p70 (copy)
            return p70:ReleaseFocus()
        end)
    end

    v88.CopyAllSelection = v277("TextBox", v276)
    v88[v70 + 1] = src.createElement("UIPadding", {
        PaddingTop = UDim.new(0, v61 / 2),
        PaddingBottom = UDim.new(0, v61 / 2),
        PaddingLeft = UDim.new(0, v61),
        PaddingRight = UDim.new(0, v61)
    })
    v273[v95 + 1] = src.createElement("ScrollingFrame", v278, v88)
    v277 = src.createElement
    v276 = {
        BorderSizePixel = 0,
        ZIndex = 2,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0, v77),
        BackgroundColor3 = ColorUtil.hexColor(1973790)
    }
    fromOffset = {
        src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 3,
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundColor3 = ColorUtil.hexColor(3355443)
        }),
        (src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            Text = ">",
            ZIndex = 3,
            Position = UDim2.fromOffset(v61, 1),
            Size = UDim2.fromOffset(scaleScriptEditorUi(18, p8.fontSizeScale), v77 - 1),
            TextColor3 = ColorUtil.hexColor(13421772),
            TextSize = v56,
            Font = Enum.Font.RobotoMono,
            TextXAlignment = Enum.TextXAlignment.Left
        }))
    }

    local createElement = src.createElement
    local v315 = {
        [src.Ref] = v47.value,
        Position = UDim2.fromOffset(v61 + scaleScriptEditorUi(18, p8.fontSizeScale), 1),
        Size = UDim2.new(1, -v61 * 2 - scaleScriptEditorUi(72, p8.fontSizeScale), 0, v77 - 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = v42,
        PlaceholderText = "Execute a command (Enter, Up/Down for history)",
        PlaceholderColor3 = ColorUtil.hexColor(7829367),
        TextColor3 = ColorUtil.hexColor(13421772),
        TextSize = v56,
        Font = Enum.Font.RobotoMono,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        ZIndex = 3
    }

    v315[src.Change.Text] = function(p72) -- line: 1614
        -- upvalues: v43 (copy)
        return v43(p72.Text)
    end

    v315[src.Event.FocusLost] = function(_, p74) -- line: 1617
        -- upvalues: v164 (copy)
        return p74 and v164()
    end

    fromOffset.CommandInput = createElement("TextBox", v315)
    createElement = src.createElement
    v315 = {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -v61, 0, scaleScriptEditorUi(4, p8.fontSizeScale)),
        Size = UDim2.fromOffset(scaleScriptEditorUi(52, p8.fontSizeScale), v77 - scaleScriptEditorUi(8, p8.fontSizeScale))
    }

    if string.gsub(v42, "%s", "") == "" then
        v315.BackgroundColor3 = ColorUtil.hexColor(3355443)
    else
        v315.BackgroundColor3 = ColorUtil.hexColor(943004)
    end

    v315.BorderSizePixel = 0
    v315.AutoButtonColor = false
    v315.Active = string.gsub(v42, "%s", "") ~= ""
    v315.Text = "RUN"
    v315.TextColor3 = ColorUtil.hexColor(14540253)
    v315.TextSize = scaleScriptEditorText(10, p8.fontSizeScale)
    v315.Font = Enum.Font.ArialBold
    v315.ZIndex = 3
    v315[src.Event.MouseButton1Click] = v164
    fromOffset.RunCommand = createElement("TextButton", v315)
    v273.CommandBar = v277("Frame", v276, fromOffset)
    v278 = v24 ~= nil and src.createElement("TextLabel", {
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        ZIndex = 5,
        Text = "PRESS CTRL+C TO COPY",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -scaleScriptEditorUi(12, p8.fontSizeScale), 0, v72 + scaleScriptEditorUi(6, p8.fontSizeScale)),
        Size = UDim2.fromOffset(scaleScriptEditorUi(160, p8.fontSizeScale), scaleScriptEditorUi(24, p8.fontSizeScale)),
        BackgroundColor3 = Color3.fromRGB(45, 45, 48),
        TextColor3 = Color3.fromRGB(235, 235, 235),
        TextSize = scaleScriptEditorText(12, p8.fontSizeScale),
        Font = Enum.Font.ArialBold
    })

    if v278 then
        v273[v95 + 2] = v278
    end

    v95 = #v273

    if v26 ~= nil then
        v278 = src.createElement
        t41 = {
            position = v26.position,
            items = v127(v26),
            fontSizeScale = p8.fontSizeScale,
            maxHeight = v26.maxHeight
        }

        function t41.onDismiss() -- line: 1659
            -- upvalues: v27 (copy)
            return v27(nil)
        end

        v278 = v278(ScriptEditorContextMenu, t41)
    else
        v278 = false
    end

    if v278 then
        v273[v95 + 1] = v278
    end

    v95 = #v273

    if v28 ~= nil then
        v278 = src.createElement
        t41 = {
            position = v28.position
        }

        if v28.kind == "messageTypes" then
            t41.items = t37
        else
            t41.items = t39
        end

        t41.fontSizeScale = p8.fontSizeScale
        t41.maxHeight = v28.maxHeight

        function t41.onDismiss() -- line: 1672
            -- upvalues: v29 (copy)
            return v29(nil)
        end

        v278 = v278(ScriptEditorContextMenu, t41)
    else
        v278 = false
    end

    if v278 then
        v273[v95 + 1] = v278
    end

    return src.createElement("Frame", v309, v273)
end

return {
    ConsoleView = src2.new(src)(v19, {
        componentType = "PureComponent"
    })
}
