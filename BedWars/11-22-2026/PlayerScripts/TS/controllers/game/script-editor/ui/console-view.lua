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

    local v5 = table.create(#t1)

    for v6, v7 in t1 do
        local _ = v6 - 1

        v5[v6] = v7.value
    end

    for _, v8 in v5 do
        t2[v8] = true
    end

    return t2
end

local function v9(p2) -- line: 75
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

local function v10(p3) -- line: 90
    local context = p3.context

    if context ~= nil then
        context = context.label
    end

    if context == nil then
        context = "System"
    end

    return context
end

local function v11(p4) -- line: 101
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

local function v12(p5) -- line: 120
    if string.sub(string.lower(p5), -4) == ".lua" then
        return p5
    end

    return p5 .. ".lua"
end

local function v14(p6) -- line: 123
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

local function v15(p7) -- line: 137
    -- upvalues: StringUtil (copy)
    return StringUtil.formatCountdownTime(math.floor(p7 * 100) / 100, {
        seconds = true,
        minutes = true,
        decimalPoints = 2
    })
end

local function v17() -- line: 144
    -- upvalues: UserInputService (copy)
    return UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl) or UserInputService:IsKeyDown(Enum.KeyCode.LeftMeta) or UserInputService:IsKeyDown(Enum.KeyCode.RightMeta)
end

local function v18(p8, p9) -- line: 147
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), StringUtil (copy), TooltipContainer (copy), src (copy), RunService (copy), TextService (copy), UserInputService (copy), ScriptEditorUtil (copy), getScriptEditorContextMenuSize (copy), ScriptEditorContextMenu (copy), ScriptEditorDisclosureIcon (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy), t1 (copy), v3 (copy), v9 (copy), v14 (copy), v17 (copy)
    local useEffect, useState, useValue = p9.useEffect, p9.useState, p9.useValue
    local v19 = useValue(p8.copyAllRequestId)
    local v20 = useValue(p8.copyVisibleRequestId)
    local v21, v22 = useState({})
    local v23, v24 = useState(nil)
    local v25, v26 = useState(nil)
    local v27, v28 = useState(nil)
    local v29, v30 = useState((v3()))
    local v31, v32 = useState(nil)
    local v33, v34 = useState("")
    local v35, v36 = useState(false)
    local v37, v38 = useState(true)
    local v39, v40 = useState(800)
    local v41, v42 = useState("")
    local v43 = useValue(src.createRef())
    local v44 = useValue(src.createRef())
    local v45 = useValue(src.createRef())
    local v46 = useValue(src.createRef())
    local v47 = useValue(nil)
    local v48 = useValue(true)
    local v49 = useValue({})
    local v50 = useValue(nil)
    local v51 = useValue("")
    local v52 = useValue(v41)

    v52.value = v41

    local v53 = useValue(false)
    local v54 = useValue(false)
    local v55 = scaleScriptEditorText(13, p8.fontSizeScale)
    local v56 = scaleScriptEditorUi(19, p8.fontSizeScale)
    local v57 = scaleScriptEditorUi(7, p8.fontSizeScale)
    local v58 = scaleScriptEditorUi(82, p8.fontSizeScale)
    local v59 = scaleScriptEditorUi(18, p8.fontSizeScale)
    local v60 = scaleScriptEditorUi(8, p8.fontSizeScale)
    local v61 = scaleScriptEditorUi(8, p8.fontSizeScale)
    local v62 = scaleScriptEditorUi(4, p8.fontSizeScale)
    local v63 = scaleScriptEditorUi(8, p8.fontSizeScale)
    local v64 = v61 + v62
    local v65 = scaleScriptEditorUi(30, p8.fontSizeScale)
    local v66 = v39 < scaleScriptEditorUi(640, p8.fontSizeScale)
    local v67 = v66 and p8.compactLayout == true
    local v68 = scaleScriptEditorUi(72, p8.fontSizeScale)
    local v69 = not v67 or v68 <= v39 - v60 - (v60 + scaleScriptEditorUi(364, p8.fontSizeScale))
    local v70 = not v67 or v68 <= v39 - v60 - (v60 + scaleScriptEditorUi(294, p8.fontSizeScale))

    v68 = not v67 or v39 - v60 - (v60 + scaleScriptEditorUi(288, p8.fontSizeScale)) >= 0

    local v71 = if not v66 or v67 then v65 else v65 * 2
    local v72 = if v69 then 364 else 294
    local v74 = math.max(0, v39 - v60 - (v60 + scaleScriptEditorUi(v72, p8.fontSizeScale)))
    local v75 = not DeviceUtil.isMobileControls()
    local v76 = scaleScriptEditorUi(30, p8.fontSizeScale)
    local v77 = scaleScriptEditorUi(32, p8.fontSizeScale)

    v72 = math.max(1, TextService:GetTextSize(" ", v55, Enum.Font.RobotoMono, Vector2.new(100, 100)).X)

    local v78
    local v80 = math.max(1, (math.round(v58 / v72)))
    local v82 = math.max(1, (math.round(v59 / v72)))

    v72 = p8.consoleGroups[#p8.consoleGroups - 1 + 1]

    local v79 = #p8.consoleGroups

    v78 = if v72 ~= nil then v72.id else v72

    if v78 == nil then
        v78 = ""
    end

    local v83 = if v72 == nil then v72 else v72.totalCount

    if v83 == nil then
        v83 = 0
    end

    if v72 ~= nil then
        v72 = #v72.occurrences
    end

    if v72 == nil then
        v72 = 0
    end

    local v84 = tostring(v79) .. ":" .. v78 .. ":" .. tostring(v83) .. ":" .. tostring(v72)

    local function v85() -- line: 238
        -- upvalues: v38 (copy), v48 (copy)
        v48.value = false
        v38(false)
    end

    local t3 = {}
    local v86 = {}
    local context, v87, v88

    for _, v89 in p8.consoleGroups do
        context = v89.latestLine.context

        if context then
            v88 = context.kind

            local scriptId = context.scriptId

            if scriptId == nil then
                scriptId = ""
            end

            local userId = context.userId

            if userId == nil then
                userId = ""
            end

            v87 = v88 .. ":" .. tostring(scriptId) .. ":" .. tostring(userId) .. ":" .. context.label
        else
            v87 = "system:::System"
        end

        local context2 = v89.latestLine.context

        if context2 ~= nil then
            context2 = context2.label
        end

        if context2 == nil then
            context2 = "System"
        end

        if v86[v87] == nil then
            v86[v87] = true
            context = {
                key = v87,
                label = context2
            }
            table.insert(t3, context)
        end
    end

    v86 = function(p10, p11) -- line: 257
        return p10.label < p11.label
    end

    table.sort(t3, v86)

    local t4 = {}

    for _, v90 in t1 do
        t4[v90.value] = 0
    end

    local v91

    for _, v92 in p8.consoleGroups do
        v91 = v9(v92.latestLine)
        context = t4[v91]

        if context == nil then
            context = 0
        end

        t4[v91] = context + v92.totalCount
    end

    local v93 = string.lower(v33)
    local consoleGroups = p8.consoleGroups

    local function v94(p12) -- line: 277
        -- upvalues: v29 (copy), v31 (copy), v93 (copy), v9 (copy)
        local latestLine = p12.latestLine

        if v29[v9(latestLine)] == nil then
            return false
        end

        if v31 ~= nil then
            local context = latestLine.context
            local v96

            if context then
                local kind, scriptId = context.kind, context.scriptId

                if scriptId == nil then
                    scriptId = ""
                end

                local userId = context.userId

                if userId == nil then
                    userId = ""
                end

                v96 = kind .. ":" .. tostring(scriptId) .. ":" .. tostring(userId) .. ":" .. context.label
            else
                v96 = "system:::System"
            end

            if v96 ~= v31 then
                return false
            end
        end

        if v93 == "" or string.find(string.lower(latestLine.text), v93, 1, true) ~= nil then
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

        return find(lower(context), v93, 1, true) ~= nil
    end

    local t5 = {}
    local n1 = 0

    for v97, v98 in consoleGroups do
        if v94(v98, v97 - 1, consoleGroups) == true then
            n1 += 1
            t5[n1] = v98
        end
    end

    local function v99(p13) -- line: 302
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

    v94 = 0
    v91 = nil

    for _, v101 in t1 do
        if v29[v101.value] ~= nil then
            v91 = v101
            v94 += 1
        end
    end

    local v102 = v94 == #t1
    local v103

    if v94 == 0 then
        v103 = "None"
    elseif v102 then
        v103 = "All Messages"
    elseif v94 ~= 1 or v91 == nil then
        v103 = tostring(v94) .. " Types"
    else
        v103 = v91.label

        local v104 = t4[v91.value]

        if v104 == nil then
            v104 = 0
        end

        v103 ..= " (" .. tostring(v104) .. ")"
    end

    v88 = nil

    for v105, v106 in t3 do
        local _ = v105 - 1

        if v106.key == v31 == true then
            v88 = v106
            break
        end

        v88 = nil
    end

    if v88 ~= nil then
        v88 = v88.label
    end

    if v88 == nil then
        v88 = "All Contexts"
    end

    local function v107(p14, p15, p16) -- line: 383
        -- upvalues: p8 (copy), v26 (copy), v28 (copy), v43 (copy), getScriptEditorContextMenuSize (copy)
        local v108 = v43.value:getValue()

        if not v108 then
            return nil
        end

        v26(nil)

        local AbsolutePosition = p14.AbsolutePosition
        local AbsolutePosition2 = v108.AbsolutePosition
        local v109 = Vector2.new(0, p14.AbsoluteSize.Y)
        local v110 = AbsolutePosition - AbsolutePosition2 + v109
        local v111 = getScriptEditorContextMenuSize(p16, p8.fontSizeScale)

        v28({
            position = Vector2.new(math.clamp(v110.X, 0, (math.max(0, v108.AbsoluteSize.X - v111.X))), (math.clamp(v110.Y, 0, (math.max(0, v108.AbsoluteSize.Y - math.min(v111.Y, v108.AbsoluteSize.Y)))))),
            maxHeight = math.max(1, v108.AbsoluteSize.Y - v110.Y),
            kind = p15
        })
    end

    local function v118(p17) -- line: 421
        -- upvalues: v24 (copy), v26 (copy), v38 (copy), v44 (copy), v45 (copy), v48 (copy), RunService (copy)
        if p17 == "" then
            return nil
        end

        v26(nil)
        v24(p17)
        task.defer(function() -- line: 401
            -- upvalues: v38 (copy), v44 (copy), v45 (copy), v48 (copy), RunService (copy)
            RunService.Heartbeat:Wait()

            local v119 = v45.value:getValue()
            local v120 = v44.value:getValue()

            if not (if v119 == nil then v119 else v119.Parent) then
                return nil
            end

            v48.value = false
            v38(false)

            if v120 then
                v120.CanvasPosition = Vector2.zero
            end

            v119:CaptureFocus()
            v119.SelectionStart = 1
            v119.CursorPosition = #v119.Text + 1
        end)
    end

    local function v121(p18, p19, p20) -- line: 429
        -- upvalues: v47 (copy)
        if p19.SelectionStart < 1 or p19.CursorPosition < 1 or p19.SelectionStart == p19.CursorPosition then
            return nil
        end

        v47.value = {
            key = p18,
            text = p20,
            selectionStart = p19.SelectionStart,
            cursorPosition = p19.CursorPosition
        }
    end

    local function v122(p21, p22, p23) -- line: 440
        -- upvalues: v47 (copy)
        if not (p22.SelectionStart < 1) and not (p22.CursorPosition < 1) and p22.SelectionStart ~= p22.CursorPosition then
            v47.value = {
                key = p21,
                text = p23,
                selectionStart = p22.SelectionStart,
                cursorPosition = p22.CursorPosition
            }
        end

        local value = v47.value

        if (if value == nil then value else value.key) ~= p21 or value.text ~= p23 then
            return nil
        end

        local v123 = math.min(value.selectionStart, value.cursorPosition)
        local v124 = math.max(value.selectionStart, value.cursorPosition)

        return if v123 ~= v124 then string.sub(p23, v123, v124 - 1) else nil
    end

    local v126

    local function v127(p24, p25, p26, p27, p28, p29) -- line: 459
        -- upvalues: p8 (copy), v26 (copy), v28 (copy), v43 (copy), v122 (copy), v126 (ref), StringUtil (copy), getScriptEditorContextMenuSize (copy)
        local v128 = if p29 == nil then p28 else p29
        local v129 = v43.value:getValue()

        if not v129 then
            return nil
        end

        v28(nil)

        local v130 = Vector2.new(p26.Position.X, p26.Position.Y) - v129.AbsolutePosition
        local t8 = {
            position = Vector2.zero
        }

        t8.maxHeight = math.max(1, v129.AbsoluteSize.Y)
        t8.lineText = v128

        local time = p27.time

        t8.timestampedLineText = StringUtil.formatCountdownTime(math.floor(time * 100) / 100, {
            seconds = true,
            minutes = true,
            decimalPoints = 2
        }) .. " " .. v128
        t8.selectedText = v122(p24, p25, p28)

        local v132 = getScriptEditorContextMenuSize(v126(t8), p8.fontSizeScale)
        local v133 = math.min(v132.Y, t8.maxHeight)

        t8.position = Vector2.new(math.clamp(v130.X, 0, (math.max(0, v129.AbsoluteSize.X - v132.X))), (math.clamp(v130.Y, 0, (math.max(0, v129.AbsoluteSize.Y - v133)))))
        v26(t8)
    end

    useEffect(function() -- line: 483
        -- upvalues: v40 (copy), v43 (copy)
        local v139 = v43.value:getValue()

        if not v139 then
            return nil
        end

        local function v140() -- line: 488
            -- upvalues: v139 (copy), v40 (copy)
            return v40(v139.AbsoluteSize.X)
        end

        v40(v139.AbsoluteSize.X)

        local connection = v139:GetPropertyChangedSignal("AbsoluteSize"):Connect(v140)

        return function() -- line: 493
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 498
        -- upvalues: v33 (copy), v34 (copy), v70 (copy)
        if not v70 and v33 ~= "" then
            v34("")
        end
    end, { v70, v33 })
    useEffect(function() -- line: 503
        -- upvalues: v38 (copy), v44 (copy), v48 (copy), v53 (copy), v54 (copy)
        local v141 = v44.value:getValue()

        if not v141 then
            return nil
        end

        local connection = v141:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- line: 508
            -- upvalues: v141 (copy), v38 (copy), v48 (copy), v53 (copy), v54 (copy)
            if v54.value then
                v48.value = false
                v38(false)

                return nil
            end

            if v53.value then
                return nil
            end

            local v143 = math.max(0, v141.AbsoluteCanvasSize.Y - v141.AbsoluteSize.Y) - v141.CanvasPosition.Y <= 2

            v48.value = v143
            v38(v143)
        end)

        return function() -- line: 521
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, {})
    useEffect(function() -- line: 525
        -- upvalues: v38 (copy), v44 (copy), v48 (copy), v53 (copy), v54 (copy), v56 (copy), v77 (copy), RunService (copy), UserInputService (copy)
        local connection = UserInputService.InputEnded:Connect(function(p30) -- line: 526
            -- upvalues: v54 (copy)
            if p30.UserInputType == Enum.UserInputType.MouseButton1 then
                v54.value = false
            end
        end)
        local connection2 = RunService.RenderStepped:Connect(function(p31) -- line: 531
            -- upvalues: v38 (copy), v44 (copy), v48 (copy), v53 (copy), v54 (copy), v56 (copy), v77 (copy), UserInputService (copy)
            if not v54.value then
                return nil
            end

            if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                local v144 = v44.value:getValue()

                if if v144 == nil then v144 else v144.Parent then
                    local Y = UserInputService:GetMouseLocation().Y
                    local Y2 = v144.AbsolutePosition.Y
                    local v145 = Y2 + v144.AbsoluteSize.Y
                    local v147 = math.min(v77, v144.AbsoluteSize.Y / 2)

                    if v147 <= 0 then
                        return nil
                    end

                    local v148, v149

                    if Y < Y2 + v147 then
                        v148 = -1
                        v149 = math.clamp((Y2 + v147 - Y) / v147, 0, 1)
                    elseif v145 - v147 < Y then
                        v148 = 1
                        v149 = math.clamp((Y - (v145 - v147)) / v147, 0, 1)
                    else
                        v148 = 0
                        v149 = 0
                    end

                    if v148 == 0 then
                        return nil
                    end

                    local v153 = math.max(0, v144.AbsoluteCanvasSize.Y - v144.AbsoluteSize.Y)
                    local v155 = (math.exp(v149 * 3) - 1) / 19.085536923187668
                    local v156 = v56 * 24 * v155
                    local v158 = math.clamp(v144.CanvasPosition.Y + v148 * v156 * p31, 0, v153)

                    if v158 == v144.CanvasPosition.Y then
                        return nil
                    end

                    v48.value = false
                    v38(false)
                    v53.value = true
                    v144.CanvasPosition = Vector2.new(v144.CanvasPosition.X, v158)
                    v53.value = false

                    return
                end
            end

            v54.value = false

            return nil
        end)

        return function() -- line: 579
            -- upvalues: connection (copy), connection2 (copy), v54 (copy)
            v54.value = false
            connection:Disconnect()
            connection2:Disconnect()
        end
    end, { v56, v77 })
    useEffect(function() -- line: 585
        -- upvalues: p8 (copy), v37 (copy), v44 (copy), v48 (copy), v53 (copy), RunService (copy)
        local v159 = v44.value:getValue()

        if not v159 then
            return nil
        end

        if #p8.consoleGroups == 0 then
            v159.CanvasPosition = Vector2.zero

            return nil
        end

        if v37 and v48.value then
            local v160 = false

            task.defer(function() -- line: 598
                -- upvalues: v159 (copy), v160 (ref), v53 (copy), RunService (copy)
                RunService.Heartbeat:Wait()

                if v160 or not v159.Parent then
                    return nil
                end

                v53.value = true

                local v162 = math.max(0, v159.AbsoluteCanvasSize.Y - v159.AbsoluteSize.Y)

                v159.CanvasPosition = Vector2.new(0, v162)
                task.defer(function() -- line: 606
                    -- upvalues: v53 (copy)
                    v53.value = false

                    return v53.value
                end)
            end)

            return function() -- line: 611
                -- upvalues: v160 (ref)
                v160 = true
            end
        end

        return nil
    end, { v84, v21, v56, v37, v29, v31, v33, v35 })

    local function v163() -- line: 632
        -- upvalues: p8 (copy), v41 (copy), v42 (copy), v46 (copy), v49 (copy), v50 (copy), v51 (copy), DeviceUtil (copy)
        local v164 = string.gsub(v41, "^%s*(.-)%s*$", "%1")

        if v164 == "" then
            return nil
        end

        p8.onExecuteConsoleCommand(v164)

        local value = v49.value

        if value[#value - 1 + 1] ~= v164 then
            table.insert(value, v164)
        end

        while #value > 100 do
            table.remove(value, 1)
        end

        v50.value = nil
        v51.value = ""
        v42("")

        if not DeviceUtil.isMobileControls() then
            task.defer(function() -- line: 650
                -- upvalues: v46 (copy)
                local v165 = v46.value:getValue()

                if v165 ~= nil then
                    v165 = v165:CaptureFocus()
                end

                return v165
            end)
        end
    end

    local function v166(p32) -- line: 659
        -- upvalues: v42 (copy), v49 (copy), v50 (copy), v51 (copy), v52 (copy)
        local value = v49.value

        if #value == 0 then
            return nil
        end

        if v50.value ~= nil then
            local v167 = v50.value + p32

            if #value <= v167 then
                v50.value = nil
                v42(v51.value)

                return nil
            end

            v50.value = math.max(0, v167)
        else
            if p32 > 0 then
                return nil
            end

            v51.value = v52.value
            v50.value = #value - 1
        end

        local v168 = value[v50.value + 1]

        if v168 ~= nil then
            v42(v168)
        end
    end

    useEffect(function() -- line: 684
        -- upvalues: v42 (copy), v46 (copy), v49 (copy), v50 (copy), v51 (copy), v166 (copy), UserInputService (copy)
        local connection = UserInputService.InputBegan:Connect(function(p33) -- line: 685
            -- upvalues: v42 (copy), v46 (copy), v49 (copy), v50 (copy), v51 (copy), v166 (copy), UserInputService (copy)
            local v169 = v46.value:getValue()

            if v169 == nil or UserInputService:GetFocusedTextBox() ~= v169 then
                return nil
            end

            if p33.KeyCode == Enum.KeyCode.Up then
                v166(-1)
            else
                if p33.KeyCode ~= Enum.KeyCode.Down then
                    return nil
                end

                local value = v49.value

                if #value ~= 0 and v50.value ~= nil then
                    local v170 = v50.value + 1

                    if #value <= v170 then
                        v50.value = nil
                        v42(v51.value)
                    else
                        v50.value = math.max(0, v170)

                        local v171 = value[v50.value + 1]

                        if v171 ~= nil then
                            v42(v171)
                        end
                    end
                end
            end

            task.defer(function() -- line: 697
                -- upvalues: v169 (copy), UserInputService (copy)
                if UserInputService:GetFocusedTextBox() ~= v169 then
                    return nil
                end

                v169.CursorPosition = #v169.Text + 1
                v169.SelectionStart = -1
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

    local function v172(p34, p35) -- line: 712
        -- upvalues: ScriptEditorUtil (copy)
        return ScriptEditorUtil:truncateConsoleMessage(p34.text .. (if p35 then " (x" .. tostring(p35.totalCount) .. ")" else ""))
    end

    local function v174(p36) -- line: 724
        -- upvalues: v21 (copy), v80 (copy), v82 (copy), v99 (copy), StringUtil (copy), ScriptEditorUtil (copy)
        local t10 = {}
        local n4 = 0
        local v175 = false

        local function v176(p37, p38) -- line: 729
            -- upvalues: t10 (copy), n4 (ref), v175 (ref)
            local v177 = #t10
            local v178 = n4
            local v179 = string.rep(" ", #p37)
            local v180 = string.split(p38, "\n")
            local v181 = #v180 - 1
            local v182 = false

            while true do
                if v182 then
                    v181 -= 1
                else
                    v182 = true
                end

                if not (v181 >= 0) then
                    break
                end

                local v183 = (if v181 == 0 then p37 else v179) .. v180[v181 + 1]
                local v184 = #v183 + (if #t10 > 0 then 1 else 0)

                if #t10 >= 5000 or n4 + v184 > 189965 then
                    while v177 < #t10 do
                        t10[#t10] = nil
                    end

                    n4 = v178
                    v175 = true

                    return false
                end

                table.insert(t10, v183)
                n4 += v184
            end

            return true
        end

        local v185 = true
        local v186 = #p36 - 1
        local v187 = false

        while true do
            if v187 then
                v186 -= 1
            else
                v187 = true
            end

            if not (v186 >= 0 and v185) then
                break
            end

            local v188 = p36[v186 + 1]
            local v189 = v188.totalCount > 1

            v189 = v189 and v21[v188.id] ~= nil

            local latestLine, time, formatCountdownTime, v190, v191, v192, rep, v193, v194, text, totalCount, v195, v196, v197, v198

            if v189 then
                local v199 = #v188.occurrences - 1
                local v200 = false

                while true do
                    if v200 then
                        v199 -= 1
                    else
                        v200 = true
                    end

                    if v199 >= 0 then
                        local v201 = v188.occurrences[v199 + 1]
                        local time = v201.time
                        local v203 = StringUtil.formatCountdownTime(math.floor(time * 100) / 100, {
                            seconds = true,
                            minutes = true,
                            decimalPoints = 2
                        })
                        local v206 = string.rep(" ", v82) .. v203 .. string.rep(" ", (math.max(1, v80 - #v203)))
                        local v207 = ScriptEditorUtil:truncateConsoleMessage(v201.text .. "")
                        local v208 = v99(v201)

                        if v208 ~= nil then
                            v207 ..= "  " .. v208.label
                        end

                        if v176(v206, v207) then
                            continue
                        end

                        v185 = false
                    end

                    break
                end

                if v185 then
                    if v188.totalCount > #v188.occurrences then
                        if v176(string.rep(" ", v82 + v80), "Showing latest " .. tostring(#v188.occurrences) .. " of " .. tostring(v188.totalCount) .. " occurrences") then
                            latestLine = v188.latestLine
                            v198 = if v188.totalCount > 1 then v188 else nil
                            time = latestLine.time
                            formatCountdownTime = StringUtil.formatCountdownTime
                            v190 = time * 100
                            v191 = formatCountdownTime(math.floor(v190) / 100, {
                                seconds = true,
                                minutes = true,
                                decimalPoints = 2
                            })
                            v192 = string.rep(" ", 0)
                            rep = string.rep
                            v193 = v80 - #v191
                            v194 = v192 .. v191 .. rep(" ", (math.max(1, v193)))
                            text = latestLine.text

                            if v198 then
                                totalCount = v198.totalCount
                                v195 = " (x" .. tostring(totalCount) .. ")"
                            else
                                v195 = ""
                            end

                            v196 = ScriptEditorUtil:truncateConsoleMessage(text .. v195)
                            v197 = v99(latestLine)

                            if v197 ~= nil then
                                v196 ..= "  " .. v197.label
                            end

                            if not v176(v194, v196) then
                                v185 = false
                            end

                            continue
                        end

                        break
                    end

                    latestLine = v188.latestLine
                    v198 = if v188.totalCount > 1 then v188 else nil
                    time = latestLine.time
                    formatCountdownTime = StringUtil.formatCountdownTime
                    v190 = time * 100
                    v191 = formatCountdownTime(math.floor(v190) / 100, {
                        seconds = true,
                        minutes = true,
                        decimalPoints = 2
                    })
                    v192 = string.rep(" ", 0)
                    rep = string.rep
                    v193 = v80 - #v191
                    v194 = v192 .. v191 .. rep(" ", (math.max(1, v193)))
                    text = latestLine.text

                    if v198 then
                        totalCount = v198.totalCount
                        v195 = " (x" .. tostring(totalCount) .. ")"
                    else
                        v195 = ""
                    end

                    v196 = ScriptEditorUtil:truncateConsoleMessage(text .. v195)
                    v197 = v99(latestLine)

                    if v197 ~= nil then
                        v196 ..= "  " .. v197.label
                    end

                    if not v176(v194, v196) then
                        v185 = false
                    end

                    continue
                end

                break
            end

            latestLine = v188.latestLine
            v198 = if v188.totalCount > 1 then v188 else nil
            time = latestLine.time
            v191 = StringUtil.formatCountdownTime(math.floor(time * 100) / 100, {
                seconds = true,
                minutes = true,
                decimalPoints = 2
            })
            v194 = string.rep(" ", 0) .. v191 .. string.rep(" ", (math.max(1, v80 - #v191)))
            text = latestLine.text

            if v198 then
                totalCount = v198.totalCount
                v195 = " (x" .. tostring(totalCount) .. ")"
            else
                v195 = ""
            end

            v196 = ScriptEditorUtil:truncateConsoleMessage(text .. v195)
            v197 = v99(latestLine)

            if v197 ~= nil then
                v196 ..= "  " .. v197.label
            end

            if not v176(v194, v196) then
                v185 = false
            end
        end

        local t11 = {}
        local v212 = #t10 - 1
        local v213 = false

        while true do
            if v213 then
                v212 -= 1
            else
                v213 = true
            end

            if v212 >= 0 then
                table.insert(t11, t10[v212 + 1])
                continue
            end

            break
        end

        if v175 then
            table.insert(t11, 1, "... earlier console output omitted")
        end

        return table.concat(t11, "\n")
    end

    local function v215() -- line: 843
        -- upvalues: p8 (copy), v118 (copy), v174 (copy)
        return v118(v174(p8.consoleGroups))
    end

    local function v216() -- line: 846
        -- upvalues: t5 (copy), v118 (copy), v174 (copy)
        return v118(v174(t5))
    end

    useEffect(function() -- line: 849
        -- upvalues: p8 (copy), v19 (copy), v24 (copy), v26 (copy), v38 (copy), v44 (copy), v45 (copy), v48 (copy), v174 (copy), RunService (copy)
        if p8.copyAllRequestId == v19.value then
            return nil
        end

        v19.value = p8.copyAllRequestId

        if p8.copyAllRequestId == 0 then
            return
        end

        local v217 = v174(p8.consoleGroups)

        if v217 == "" then
            return
        end

        v26(nil)
        v24(v217)
        task.defer(function() -- line: 401
            -- upvalues: v38 (copy), v44 (copy), v45 (copy), v48 (copy), RunService (copy)
            RunService.Heartbeat:Wait()

            local v218 = v45.value:getValue()
            local v219 = v44.value:getValue()

            if not (if v218 == nil then v218 else v218.Parent) then
                return nil
            end

            v48.value = false
            v38(false)

            if v219 then
                v219.CanvasPosition = Vector2.zero
            end

            v218:CaptureFocus()
            v218.SelectionStart = 1
            v218.CursorPosition = #v218.Text + 1
        end)
    end, { p8.copyAllRequestId })
    useEffect(function() -- line: 858
        -- upvalues: p8 (copy), v20 (copy), v24 (copy), v26 (copy), v38 (copy), v44 (copy), v45 (copy), v48 (copy), t5 (copy), v174 (copy), RunService (copy)
        if p8.copyVisibleRequestId == v20.value then
            return nil
        end

        v20.value = p8.copyVisibleRequestId

        if p8.copyVisibleRequestId == 0 then
            return
        end

        local v220 = v174(t5)

        if v220 == "" then
            return
        end

        v26(nil)
        v24(v220)
        task.defer(function() -- line: 401
            -- upvalues: v38 (copy), v44 (copy), v45 (copy), v48 (copy), RunService (copy)
            RunService.Heartbeat:Wait()

            local v221 = v45.value:getValue()
            local v222 = v44.value:getValue()

            if not (if v221 == nil then v221 else v221.Parent) then
                return nil
            end

            v48.value = false
            v38(false)

            if v222 then
                v222.CanvasPosition = Vector2.zero
            end

            v221:CaptureFocus()
            v221.SelectionStart = 1
            v221.CursorPosition = #v221.Text + 1
        end)
    end, { p8.copyVisibleRequestId })

    local function v223(p39, p40, p41, p42, p43) -- line: 867
        -- upvalues: p8 (copy), v22 (copy), v35 (copy), v38 (copy), v39 (copy), v47 (copy), v48 (copy), v54 (copy), v55 (copy), v56 (copy), v57 (copy), v58 (copy), v59 (copy), v60 (copy), v63 (copy), v64 (copy), v75 (copy), v85 (copy), v99 (copy), v121 (copy), v127 (copy), n2 (ref), n3 (ref), t9 (copy), ColorUtil (copy), StringUtil (copy), src (copy), TextService (copy), ScriptEditorUtil (copy), ScriptEditorDisclosureIcon (copy), scaleScriptEditorUi (copy), v14 (copy)
        local v224 = p42 ~= nil and p42
        local v225 = p43 ~= nil and p43
        local v226 = p41 ~= nil
        local v228 = v59 + (if v225 then v59 else 0)
        local v230 = ScriptEditorUtil:truncateConsoleMessage(p39.text .. (if p41 then " (x" .. tostring(p41.totalCount) .. ")" else ""))
        local v231 = v99(p39)
        local v232 = if v231 == nil then 0 else scaleScriptEditorUi(12, p8.fontSizeScale)
        local v234 = math.max(0, v39 - v60 * 2 - v228 - v58 - scaleScriptEditorUi(80, p8.fontSizeScale) - v232 - v64)
        local v235 = if v231 == nil then 0 else math.min(v234, TextService:GetTextSize(v231.label, v55, Enum.Font.RobotoMono, Vector2.new(10000, v56)).X + v63)
        local v239 = math.max(v228 + v58 + scaleScriptEditorUi(80, p8.fontSizeScale) + v232, v39 - v60 * 2 - v64 - v235)
        local v240 = v235 + v232
        local v242 = v56 * math.max(1, #string.split(v230, "\n"))
        local v245 = math.max(scaleScriptEditorUi(80, p8.fontSizeScale), v39 - v60 * 2 - v228 - v58 - v240 - v64 - scaleScriptEditorUi(10, p8.fontSizeScale))
        local Y = TextService:GetTextSize("M", v55, Enum.Font.RobotoMono, Vector2.new(v245, 1E+05)).Y
        local v246 = if v35 then TextService:GetTextSize(v230, v55, Enum.Font.RobotoMono, Vector2.new(v245, 1E+05)).Y else 0
        local v249 = math.max(v242, if not (v35 and Y > 0) then 0 else math.ceil(v246 / Y) * v56)

        n3 += v249

        local t12 = {}
        local v250 = n2

        n2 += 1
        t12.LayoutOrder = v250
        t12.Size = UDim2.new(1, 0, 0, v249)
        t12.BackgroundTransparency = 1
        t12.BorderSizePixel = 0

        local t13 = {}
        local v251 = #t13
        local t14 = {
            Size = UDim2.fromOffset(v59, v56),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Active = v226,
            Text = "",
            TextColor3 = Color3.fromRGB(170, 170, 170),
            TextSize = v55,
            Font = Enum.Font.RobotoMono,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            [src.Event.MouseButton1Click] = function() -- line: 911
                -- upvalues: p41 (copy), v22 (copy)
                local v252 = p41

                if p41 then
                    local id = p41.id

                    v252 = nil
                    v22(function(p44) -- line: 616
                        -- upvalues: id (copy)
                        local t15 = {}

                        for v253 in p44 do
                            t15[v253] = true
                        end

                        if t15[id] ~= nil then
                            t15[id] = nil
                        else
                            t15[id] = true
                        end

                        return t15
                    end)
                end

                return v252
            end
        }
        local t16 = {}
        local v254 = #t16
        local v255 = v226 and src.createElement(ScriptEditorDisclosureIcon, {
            expanded = v224,
            size = v57,
            color = Color3.fromRGB(170, 170, 170)
        })

        if v255 then
            t16[v254 + 1] = v255
        end

        t13[v251 + 1] = src.createElement("TextButton", t14, t16)

        local v256 = v251 + 2
        local createElement = src.createElement
        local t17 = {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(v228, 0),
            Size = UDim2.fromOffset(v58, v249)
        }
        local time = p39.time

        t17.Text = StringUtil.formatCountdownTime(math.floor(time * 100) / 100, {
            seconds = true,
            minutes = true,
            decimalPoints = 2
        })
        t17.TextColor3 = Color3.fromRGB(128, 128, 128)
        t17.TextSize = v55
        t17.Font = Enum.Font.RobotoMono
        t17.TextXAlignment = Enum.TextXAlignment.Left
        t17.TextYAlignment = Enum.TextYAlignment.Top
        t13[v256] = createElement("TextLabel", t17)
        t13[v251 + 3] = src.createElement("TextBox", {
            Position = UDim2.fromOffset(v228 + v58, 0),
            Size = UDim2.new(1, -v228 - v58 - v240, 0, v249),
            BackgroundTransparency = 1,
            Text = v230,
            TextColor3 = v14(p39.lineType),
            TextSize = v55,
            Font = Enum.Font.RobotoMono,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            LineHeight = v56 / v55,
            MultiLine = true,
            TextWrapped = v35,
            TextEditable = v75,
            ClearTextOnFocus = false,
            [src.Change.Text] = function(p45) -- line: 952
                -- upvalues: v230 (copy)
                if p45.Text ~= v230 then
                    p45.Text = v230
                end
            end,
            [src.Change.SelectionStart] = function(p46) -- line: 957
                -- upvalues: p40 (copy), v230 (copy), v121 (copy)
                return v121(p40, p46, v230)
            end,
            [src.Change.CursorPosition] = function(p47) -- line: 960
                -- upvalues: p40 (copy), v230 (copy), v121 (copy)
                return v121(p40, p47, v230)
            end,
            [src.Event.InputBegan] = function(p48, p49) -- line: 963
                -- upvalues: p39 (copy), p40 (copy), v230 (copy), v38 (copy), v47 (copy), v48 (copy), v54 (copy), v127 (copy)
                if p49.UserInputType == Enum.UserInputType.MouseButton1 then
                    v47.value = nil
                    v54.value = true
                    v48.value = false
                    v38(false)
                elseif p49.UserInputType == Enum.UserInputType.MouseButton2 then
                    v127(p40, p48, p49, p39, v230)
                end
            end,
            [src.Event.Focused] = v85
        })

        local createFragment, t19, createElement3, t20, hexColor, v259, v260

        if v231 ~= nil then
            if v235 > 0 then
                createFragment = src.createFragment
                t19 = {}
                createElement3 = src.createElement
                t20 = {
                    Position = UDim2.fromOffset(v239, 0),
                    Size = UDim2.fromOffset(v235, v56),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    Active = v231.navigable,
                    Text = v231.label
                }
                hexColor = ColorUtil.hexColor
                v259 = if v231.navigable then 8363962 else 7829367
                t20.TextColor3 = hexColor(v259)
                t20.TextSize = v55
                t20.Font = Enum.Font.RobotoMono
                t20.TextXAlignment = Enum.TextXAlignment.Right
                t20.TextYAlignment = Enum.TextYAlignment.Top
                t20.TextTruncate = Enum.TextTruncate.AtEnd

                t20[src.Event.MouseButton1Click] = function() -- line: 989
                    -- upvalues: v231 (copy), p8 (copy)
                    if v231.navigable then
                        p8.onSelectSource(v231.scriptId, v231.line)
                    end
                end

                t20[src.Event.MouseEnter] = function(p50) -- line: 994
                    -- upvalues: v231 (copy), ColorUtil (copy)
                    if not v231.navigable then
                        return nil
                    end

                    p50.TextColor3 = ColorUtil.hexColor(10280190)

                    local Underline = p50:FindFirstChild("Underline")

                    if if Underline == nil then Underline else Underline:IsA("Frame") then
                        Underline.Visible = true
                    end
                end

                t20[src.Event.MouseLeave] = function(p51) -- line: 1008
                    -- upvalues: v231 (copy), ColorUtil (copy)
                    if not v231.navigable then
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
                v260 = createFragment(t19)
            else
                v260 = false
            end
        else
            v260 = false
        end

        if v260 then
            t13[v251 + 4] = v260
        end

        table.insert(t9, (src.createFragment({
            [p40] = src.createElement("Frame", t12, t13)
        })))
    end

    local function v262(p52, p53) -- line: 1041
        -- upvalues: v55 (copy), v56 (copy), v58 (copy), v59 (copy), n2 (ref), n3 (ref), t9 (copy), src (copy)
        n3 += v56

        local t21 = {}
        local v263 = n2

        n2 += 1
        t21.LayoutOrder = v263
        t21.Size = UDim2.new(1, 0, 0, v56)
        t21.BackgroundTransparency = 1
        table.insert(t9, (src.createFragment({
            [p53] = src.createElement("Frame", t21, {
                src.createElement("TextBox", {
                    Position = UDim2.fromOffset(v59 * 2 + v58, 0),
                    Size = UDim2.new(1, -v59 * 2 - v58, 0, v56),
                    BackgroundTransparency = 1,
                    Text = p52,
                    TextColor3 = Color3.fromRGB(128, 128, 128),
                    TextSize = v55,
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

    local v266 = math.max(0, #t5 - 120)
    local v269 = math.max(0, 150 - (#t5 - v266) - (if v266 > 0 then 1 else 0))
    local t24 = {}
    local v268 = #t5 - 1
    local v267 = false
    local v270, v271, v272, v273, v274, v275, v276, v277

    while true do
        if v267 then
            v268 -= 1
        else
            v267 = true
        end

        if not (v266 <= v268) then
            break
        end

        v270 = t5[v268 + 1]

        local v278 = v21[v270.id] == nil

        v271 = v278 or v270.totalCount <= 1 or v269 <= 0

        if not v271 then
            local v279 = #v270.occurrences

            v272 = v279 < v270.totalCount
            v277 = if v272 then 1 else 0

            local v280 = v279 + v277

            v277 = v272 or v269 < v280
            v273 = if v277 then 1 else 0
            v274 = v269 - v273
            v275 = math.max(0, v274)
            v276 = math.min(v279, v275)
            v278 = v276 + (if v277 then 1 else 0)

            if v278 ~= 0 then
                t24[v270.id] = {
                    occurrenceCount = v276,
                    showSummary = v277
                }
                v269 -= v278
            end
        end
    end

    if v266 > 0 then
        v262(tostring(v266) .. " older console group" .. (v266 == 1 and "" or "s") .. " hidden (Copy Visible includes them)", "older-groups-hidden")
    end

    local function v281(p55, p56) -- line: 1118
        -- upvalues: v21 (copy), v223 (copy), v262 (copy), v266 (copy), t24 (copy)
        local v282 = p55.totalCount > 1
        local v283 = v282 and v21[p55.id] ~= nil
        local v284 = v266 <= p56

        if v284 then
            v223(p55.latestLine, p55.id, if v282 then p55 else nil, v283)
        end

        if not v283 then
            return
        end

        local v285 = #p55.occurrences
        local v286 = t24[p55.id]

        if v284 and (if v286 == nil then v286 else v286.showSummary) == true then
            v262("Showing latest " .. tostring(v286.occurrenceCount) .. " of " .. tostring(p55.totalCount) .. " occurrences", p55.id .. "-summary")
        end

        for v288, v289 in p55.occurrences do
            local v290 = v288 - 1

            if v284 and v286 ~= nil and v285 - v286.occurrenceCount <= v290 then
                v223(v289, p55.id .. "-" .. tostring(v290), nil, false, true)
            end
        end
    end

    for v291, v292 in t5 do
        v281(v292, v291 - 1, t5)
    end

    v281 = if v23 ~= nil then v23 else ""

    if #t5 == 0 and #p8.consoleGroups ~= 0 then
        v262("No console messages match the current filters", "no-filter-results")
    end

    v269 = function(p57) -- line: 1168
        return p57.totalCount > 1
    end

    local t25 = {}

    v270 = 0

    for v293, v294 in t5 do
        v275 = v293 - 1

        if v294.totalCount > 1 == true then
            v270 += 1
            t25[v270] = v294
        end
    end

    v270 = function(p58) -- line: 1181
        return p58.id
    end

    local v295 = table.create(#t25)

    for v296, v297 in t25 do
        v275 = v296 - 1
        v295[v296] = v297.id
    end

    v126 = function(p59) -- line: 1191
        -- upvalues: p8 (copy), v21 (copy), v22 (copy), v24 (copy), v26 (copy), v38 (copy), v44 (copy), v45 (copy), v48 (copy), t5 (copy), v118 (copy), v215 (copy), v216 (copy), v295 (copy), RunService (copy)
        local t26 = {
            label = "Copy Selection",
            shortcut = "Ctrl+C",
            disabled = p59.selectedText == nil,
            onActivated = function() -- onActivated | line: 1196
                -- upvalues: p59 (copy), v24 (copy), v26 (copy), v38 (copy), v44 (copy), v45 (copy), v48 (copy), RunService (copy)
                if p59.selectedText == nil then
                    return false
                end

                local selectedText = p59.selectedText

                if selectedText == "" then
                    return nil
                end

                v26(nil)
                v24(selectedText)
                task.defer(function() -- line: 401
                    -- upvalues: v38 (copy), v44 (copy), v45 (copy), v48 (copy), RunService (copy)
                    RunService.Heartbeat:Wait()

                    local v298 = v45.value:getValue()
                    local v299 = v44.value:getValue()

                    if not (if v298 == nil then v298 else v298.Parent) then
                        return nil
                    end

                    v48.value = false
                    v38(false)

                    if v299 then
                        v299.CanvasPosition = Vector2.zero
                    end

                    v298:CaptureFocus()
                    v298.SelectionStart = 1
                    v298.CursorPosition = #v298.Text + 1
                end)

                return nil
            end
        }
        local t27 = {
            label = "Copy Line",
            onActivated = function() -- onActivated | line: 1202
                -- upvalues: p59 (copy), v118 (copy)
                return v118(p59.lineText)
            end
        }
        local t28 = {
            label = "Copy Line with Timestamp",
            onActivated = function() -- onActivated | line: 1208
                -- upvalues: p59 (copy), v118 (copy)
                return v118(p59.timestampedLineText)
            end
        }
        local t29 = {
            label = "Copy Visible",
            dividerBefore = true,
            disabled = #t5 == 0,
            onActivated = v216
        }
        local t30 = {
            label = "Copy All",
            shortcut = "Ctrl+A",
            disabled = #p8.consoleGroups == 0,
            onActivated = v215
        }
        local t31 = {
            label = "Expand All Repeats",
            dividerBefore = true
        }
        local v300 = #v295 == 0

        if not v300 then
            v300 = true

            for v301, v302 in v295 do
                local _ = v301 - 1

                if v21[v302] == nil then
                    v300 = false
                    break
                end

                v300 = true
            end
        end

        t31.disabled = v300

        t31.onActivated = function() -- line: 1247
            -- upvalues: v22 (copy), v295 (copy)
            local t32 = {}

            for _, v303 in v295 do
                t32[v303] = true
            end

            return v22(t32)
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
                disabled = next(v21) == nil,
                onActivated = function() -- onActivated | line: 1257
                    -- upvalues: v22 (copy)
                    return v22({})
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

    local function v304(p60) -- line: 1267
        -- upvalues: v30 (copy)
        v30(function(p61) -- line: 1268
            -- upvalues: p60 (copy)
            local t36 = {}

            for v305 in p61 do
                t36[v305] = true
            end

            if t36[p60] ~= nil then
                t36[p60] = nil
            else
                t36[p60] = true
            end

            return t36
        end)
    end

    v272 = {
        label = "All",
        keepOpen = true
    }

    if v102 then
        v272.checkState = "checked"
    elseif v94 == 0 then
        v272.checkState = "unchecked"
    else
        v272.checkState = "indeterminate"
    end

    function v272.onActivated() -- line: 1288
        -- upvalues: v30 (copy), v102 (copy), v3 (copy)
        return v30(if v102 then {} else v3())
    end

    local t37 = {
        v272
    }

    v94 = #t37

    v272 = function(p62, p63) -- line: 1293
        -- upvalues: v29 (copy), t4 (copy), v304 (copy)
        local label = p62.label
        local v307 = t4[p62.value]

        if v307 == nil then
            v307 = 0
        end

        local t38 = {
            label = label .. " (" .. tostring(v307) .. ")",
            dividerBefore = p63 == 0,
            checkState = v29[p62.value] == nil and "unchecked" or "checked",
            keepOpen = true
        }

        t38.onActivated = function() -- line: 1308
            -- upvalues: p62 (copy), v304 (copy)
            return v304(p62.value)
        end

        return t38
    end

    v271 = table.create(#t1)

    for v308, v309 in t1 do
        v271[v308] = v272(v309, v308 - 1, t1)
    end

    table.move(v271, 1, #v271, v94 + 1, t37)

    local t39 = {
        {
            label = (v31 == nil and "✓ " or "") .. "All Contexts",
            onActivated = function() -- onActivated | line: 1323
                -- upvalues: v32 (copy)
                return v32(nil)
            end
        }
    }

    v272 = #t39

    v94 = function(p64) -- line: 1328
        -- upvalues: v31 (copy), v32 (copy)
        return {
            label = (v31 == p64.key and "✓ " or "") .. p64.label,
            onActivated = function() -- onActivated | line: 1331
                -- upvalues: p64 (copy), v32 (copy)
                return v32(p64.key)
            end
        }
    end

    local v310 = table.create(#t3)

    for v311, v312 in t3 do
        v310[v311] = v94(v312, v311 - 1, t3)
    end

    table.move(v310, 1, #v310, v272 + 1, t39)
    v310 = {
        [src.Ref] = v43.value,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(24, 24, 24),
        BorderSizePixel = 0
    }
    v272 = {}
    v94 = #v272
    t3 = {
        BorderSizePixel = 0,
        ZIndex = 2,
        Size = UDim2.new(1, 0, 0, v71),
        BackgroundColor3 = ColorUtil.hexColor(1973790)
    }
    v277 = {}
    v276 = src.createElement
    v275 = {
        Position = UDim2.fromOffset(v60, scaleScriptEditorUi(3, p8.fontSizeScale))
    }
    v275.Size = UDim2.fromOffset(scaleScriptEditorUi(v66 and 100 or 132, p8.fontSizeScale), v65 - scaleScriptEditorUi(6, p8.fontSizeScale))
    v275.BackgroundColor3 = ColorUtil.hexColor(2960688)
    v275.BorderSizePixel = 0
    v275.AutoButtonColor = false
    v275.Text = v103 .. "  ▾"
    v275.TextColor3 = ColorUtil.hexColor(13421772)
    v275.TextSize = scaleScriptEditorText(11, p8.fontSizeScale)
    v275.Font = Enum.Font.Arial
    v275.TextXAlignment = Enum.TextXAlignment.Left
    v275.TextTruncate = Enum.TextTruncate.AtEnd
    v275.ZIndex = 3

    v275[src.Event.MouseButton1Click] = function(p65) -- line: 1372
        -- upvalues: v107 (copy), t37 (copy)
        return v107(p65, "messageTypes", t37)
    end

    v277.SeverityFilter = v276("TextButton", v275, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, scaleScriptEditorUi(8, p8.fontSizeScale)),
            PaddingRight = UDim.new(0, scaleScriptEditorUi(8, p8.fontSizeScale))
        }),
        src.createElement("UIStroke", {
            Thickness = 1,
            Color = ColorUtil.hexColor(4539717)
        })
    })
    v276 = src.createElement
    v275 = {}
    v275.Position = UDim2.fromOffset(v60 + scaleScriptEditorUi(v66 and 106 or 138, p8.fontSizeScale), scaleScriptEditorUi(3, p8.fontSizeScale))
    v275.Size = UDim2.fromOffset(scaleScriptEditorUi(v66 and 120 or 140, p8.fontSizeScale), v65 - scaleScriptEditorUi(6, p8.fontSizeScale))
    v275.BackgroundColor3 = ColorUtil.hexColor(2960688)
    v275.BorderSizePixel = 0
    v275.AutoButtonColor = false
    v275.Text = v88 .. "  ▾"
    v275.TextColor3 = ColorUtil.hexColor(13421772)
    v275.TextSize = scaleScriptEditorText(11, p8.fontSizeScale)
    v275.Font = Enum.Font.Arial
    v275.TextXAlignment = Enum.TextXAlignment.Left
    v275.TextTruncate = Enum.TextTruncate.AtEnd
    v275.ZIndex = 3

    v275[src.Event.MouseButton1Click] = function(p66) -- line: 1398
        -- upvalues: v107 (copy), t39 (copy)
        return v107(p66, "contexts", t39)
    end

    v277.ContextFilter = v276("TextButton", v275, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, scaleScriptEditorUi(8, p8.fontSizeScale)),
            PaddingRight = UDim.new(0, scaleScriptEditorUi(8, p8.fontSizeScale))
        }),
        src.createElement("UIStroke", {
            Thickness = 1,
            Color = ColorUtil.hexColor(4539717)
        })
    })
    v276 = src.createElement
    v275 = {
        Visible = v68
    }
    v275.Position = UDim2.fromOffset(v60 + scaleScriptEditorUi(v66 and 232 or 284, p8.fontSizeScale), scaleScriptEditorUi(3, p8.fontSizeScale))
    v275.Size = UDim2.fromOffset(scaleScriptEditorUi(v66 and 56 or 68, p8.fontSizeScale), v65 - scaleScriptEditorUi(6, p8.fontSizeScale))

    if v35 then
        v275.BackgroundColor3 = ColorUtil.hexColor(608113)
    else
        v275.BackgroundColor3 = ColorUtil.hexColor(2960688)
    end

    v275.BorderSizePixel = 0
    v275.AutoButtonColor = false
    v275.Text = "WRAP " .. (v35 and "ON" or "OFF")
    v275.TextColor3 = ColorUtil.hexColor(13421772)
    v275.TextSize = scaleScriptEditorText(10, p8.fontSizeScale)
    v275.Font = Enum.Font.ArialBold
    v275.ZIndex = 3

    v275[src.Event.MouseButton1Click] = function() -- line: 1423
        -- upvalues: v36 (copy)
        return v36(function(p67) -- line: 1424
            return not p67
        end)
    end

    v277.WordWrap = v276("TextButton", v275, {
        src.createElement(TooltipContainer, {}, {
            src.createElement(AutoSizedText, {
                Text = "Wrap long console messages onto multiple lines.",
                TextSize = 14,
                Font = Enum.Font.SourceSans,
                Limits = Vector2.new(280, 60)
            })
        })
    })
    v87 = #v277

    local t41

    if v69 then
        v276 = src.createFragment
        t41 = {}
        v275 = src.createElement
        v274 = {}
        v274.Position = UDim2.fromOffset(v60 + scaleScriptEditorUi(v66 and 294 or 358, p8.fontSizeScale), scaleScriptEditorUi(3, p8.fontSizeScale))
        v274.Size = UDim2.fromOffset(scaleScriptEditorUi(v66 and 64 or 76, p8.fontSizeScale), v65 - scaleScriptEditorUi(6, p8.fontSizeScale))

        if v37 then
            v274.BackgroundColor3 = ColorUtil.hexColor(608113)
        else
            v274.BackgroundColor3 = ColorUtil.hexColor(2960688)
        end

        v274.BorderSizePixel = 0
        v274.AutoButtonColor = false
        v274.Text = "FOLLOW " .. (v37 and "ON" or "OFF")
        v274.TextColor3 = ColorUtil.hexColor(13421772)
        v274.TextSize = scaleScriptEditorText(10, p8.fontSizeScale)
        v274.Font = Enum.Font.ArialBold
        v274.ZIndex = 3

        v274[src.Event.MouseButton1Click] = function() -- line: 1452
            -- upvalues: v37 (copy), v38 (copy), v48 (copy)
            local v313 = not v37

            v48.value = v313
            v38(v313)
        end

        t41.FollowOutput = v275("TextButton", v274, {
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    Text = "Automatically scroll to the newest console output.",
                    TextSize = 14,
                    Font = Enum.Font.SourceSans,
                    Limits = Vector2.new(280, 60)
                })
            })
        })
        v69 = v276(t41)
    end

    if v69 then
        v277[v87 + 1] = v69
    end

    v87 = #v277
    v276 = src.createElement
    v275 = {
        Visible = v70,
        AnchorPoint = Vector2.new(1, 0)
    }
    v275.Position = UDim2.new(1, -v60, 0, (if not v66 or v67 then 0 else v65) + scaleScriptEditorUi(3, p8.fontSizeScale))

    if v67 then
        v275.Size = UDim2.fromOffset(v74, v65 - scaleScriptEditorUi(6, p8.fontSizeScale))
    elseif v66 then
        v275.Size = UDim2.new(1, -v60 * 2, 0, v65 - scaleScriptEditorUi(6, p8.fontSizeScale))
    else
        v275.Size = UDim2.fromOffset(scaleScriptEditorUi(190, p8.fontSizeScale), v65 - scaleScriptEditorUi(6, p8.fontSizeScale))
    end

    v275.BackgroundColor3 = ColorUtil.hexColor(3947580)
    v275.BorderSizePixel = 0
    v275.Text = v33
    v275.PlaceholderText = "Filter..."
    v275.PlaceholderColor3 = ColorUtil.hexColor(9868950)
    v275.TextColor3 = ColorUtil.hexColor(13421772)
    v275.TextSize = scaleScriptEditorText(11, p8.fontSizeScale)
    v275.Font = Enum.Font.Arial
    v275.TextXAlignment = Enum.TextXAlignment.Left
    v275.ClearTextOnFocus = false
    v275.ZIndex = 3

    v275[src.Change.Text] = function(p68) -- line: 1488
        -- upvalues: v34 (copy)
        return v34(p68.Text)
    end

    v277.Search = v276("TextBox", v275, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, scaleScriptEditorUi(7, p8.fontSizeScale)),
            PaddingRight = UDim.new(0, scaleScriptEditorUi(7, p8.fontSizeScale))
        }),
        src.createElement("UIStroke", {
            Thickness = 1,
            Color = ColorUtil.hexColor(5658198)
        })
    })
    v272.ConsoleToolbar = src.createElement("Frame", t3, v277)
    v277 = {
        [src.Ref] = v44.value,
        Position = UDim2.fromOffset(0, v71),
        Size = UDim2.new(1, 0, 1, -v71 - v76),
        ClipsDescendants = true,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.fromOffset(0, 0),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        BackgroundTransparency = 1,
        ScrollBarThickness = v61,
        ScrollBarImageTransparency = 0.25,
        BorderSizePixel = 0
    }
    v87 = {}
    v69 = #v87
    t3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, -v64, 0, n3)
    }
    v74 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }

    local v315 = #v74

    for v316, v317 in t9 do
        v74[v315 + v316] = v317
    end

    v87.Rows = src.createElement("Frame", t3, v74)
    v276 = src.createElement
    v275 = {}
    v275[src.Ref] = v45.value
    v275.Size = UDim2.new(1, -v64, 0, (math.max(n3, v56)))
    v275.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    v275.BackgroundTransparency = 0
    v275.BorderSizePixel = 0
    v275.Visible = v23 ~= nil
    v275.ZIndex = 3
    v275.Text = v281
    v275.TextColor3 = ColorUtil.hexColor(12303291)
    v275.TextSize = v55
    v275.Font = Enum.Font.RobotoMono
    v275.TextXAlignment = Enum.TextXAlignment.Left
    v275.TextYAlignment = Enum.TextYAlignment.Top
    v275.LineHeight = v56 / v55
    v275.MultiLine = true
    v275.TextEditable = true
    v275.ClearTextOnFocus = false

    local fromOffset = src.Change.Text
    local v319 = v281

    v275[fromOffset] = function(p69) -- line: 1550
        -- upvalues: v319 (copy)
        if p69.Text ~= v319 then
            p69.Text = v319
        end
    end

    v275[src.Event.FocusLost] = function() -- line: 1555
        -- upvalues: v24 (copy)
        return v24(nil)
    end

    v275[src.Event.InputBegan] = function(p70, p71) -- line: 1558
        -- upvalues: v17 (copy)
        if p71.KeyCode ~= Enum.KeyCode.C or not v17() then
            return nil
        end

        task.defer(function() -- line: 1562
            -- upvalues: p70 (copy)
            return p70:ReleaseFocus()
        end)
    end

    v87.CopyAllSelection = v276("TextBox", v275)
    v87[v69 + 1] = src.createElement("UIPadding", {
        PaddingTop = UDim.new(0, v60 / 2),
        PaddingBottom = UDim.new(0, v60 / 2),
        PaddingLeft = UDim.new(0, v60),
        PaddingRight = UDim.new(0, v60)
    })
    v272[v94 + 1] = src.createElement("ScrollingFrame", v277, v87)
    v276 = src.createElement
    v275 = {
        BorderSizePixel = 0,
        ZIndex = 2,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0, 1),
        Size = UDim2.new(1, 0, 0, v76),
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
            Position = UDim2.fromOffset(v60, 1),
            Size = UDim2.fromOffset(scaleScriptEditorUi(18, p8.fontSizeScale), v76 - 1),
            TextColor3 = ColorUtil.hexColor(13421772),
            TextSize = v55,
            Font = Enum.Font.RobotoMono,
            TextXAlignment = Enum.TextXAlignment.Left
        }))
    }

    local createElement = src.createElement
    local v314 = {
        [src.Ref] = v46.value,
        Position = UDim2.fromOffset(v60 + scaleScriptEditorUi(18, p8.fontSizeScale), 1),
        Size = UDim2.new(1, -v60 * 2 - scaleScriptEditorUi(72, p8.fontSizeScale), 0, v76 - 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = v41,
        PlaceholderText = "Execute a command (Enter, Up/Down for history)",
        PlaceholderColor3 = ColorUtil.hexColor(7829367),
        TextColor3 = ColorUtil.hexColor(13421772),
        TextSize = v55,
        Font = Enum.Font.RobotoMono,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        ZIndex = 3
    }

    v314[src.Change.Text] = function(p72) -- line: 1614
        -- upvalues: v42 (copy)
        return v42(p72.Text)
    end

    v314[src.Event.FocusLost] = function(_, p74) -- line: 1617
        -- upvalues: v163 (copy)
        return p74 and v163()
    end

    fromOffset.CommandInput = createElement("TextBox", v314)
    createElement = src.createElement
    v314 = {
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -v60, 0, scaleScriptEditorUi(4, p8.fontSizeScale)),
        Size = UDim2.fromOffset(scaleScriptEditorUi(52, p8.fontSizeScale), v76 - scaleScriptEditorUi(8, p8.fontSizeScale))
    }

    if string.gsub(v41, "%s", "") == "" then
        v314.BackgroundColor3 = ColorUtil.hexColor(3355443)
    else
        v314.BackgroundColor3 = ColorUtil.hexColor(943004)
    end

    v314.BorderSizePixel = 0
    v314.AutoButtonColor = false
    v314.Active = string.gsub(v41, "%s", "") ~= ""
    v314.Text = "RUN"
    v314.TextColor3 = ColorUtil.hexColor(14540253)
    v314.TextSize = scaleScriptEditorText(10, p8.fontSizeScale)
    v314.Font = Enum.Font.ArialBold
    v314.ZIndex = 3
    v314[src.Event.MouseButton1Click] = v163
    fromOffset.RunCommand = createElement("TextButton", v314)
    v272.CommandBar = v276("Frame", v275, fromOffset)
    v277 = v23 ~= nil and src.createElement("TextLabel", {
        BackgroundTransparency = 0.1,
        BorderSizePixel = 0,
        ZIndex = 5,
        Text = "PRESS CTRL+C TO COPY",
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -scaleScriptEditorUi(12, p8.fontSizeScale), 0, v71 + scaleScriptEditorUi(6, p8.fontSizeScale)),
        Size = UDim2.fromOffset(scaleScriptEditorUi(160, p8.fontSizeScale), scaleScriptEditorUi(24, p8.fontSizeScale)),
        BackgroundColor3 = Color3.fromRGB(45, 45, 48),
        TextColor3 = Color3.fromRGB(235, 235, 235),
        TextSize = scaleScriptEditorText(12, p8.fontSizeScale),
        Font = Enum.Font.ArialBold
    })

    if v277 then
        v272[v94 + 2] = v277
    end

    v94 = #v272

    if v25 ~= nil then
        v277 = src.createElement
        t41 = {
            position = v25.position,
            items = v126(v25),
            fontSizeScale = p8.fontSizeScale,
            maxHeight = v25.maxHeight
        }

        function t41.onDismiss() -- line: 1659
            -- upvalues: v26 (copy)
            return v26(nil)
        end

        v277 = v277(ScriptEditorContextMenu, t41)
    else
        v277 = false
    end

    if v277 then
        v272[v94 + 1] = v277
    end

    v94 = #v272

    if v27 ~= nil then
        v277 = src.createElement
        t41 = {
            position = v27.position
        }

        if v27.kind == "messageTypes" then
            t41.items = t37
        else
            t41.items = t39
        end

        t41.fontSizeScale = p8.fontSizeScale
        t41.maxHeight = v27.maxHeight

        function t41.onDismiss() -- line: 1672
            -- upvalues: v28 (copy)
            return v28(nil)
        end

        v277 = v277(ScriptEditorContextMenu, t41)
    else
        v277 = false
    end

    if v277 then
        v272[v94 + 1] = v277
    end

    return src.createElement("Frame", v310, v272)
end

return {
    ConsoleView = src2.new(src)(v18, {
        componentType = "PureComponent"
    })
}
