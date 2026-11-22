-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local ScriptDiagnosticSeverity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-diagnostic").ScriptDiagnosticSeverity
local lib = RuntimeLib.import(script, script.Parent.Parent, "lib")
local getScriptTokenColor, getUtf8SafePrefixLength, sliceByOffset = lib.getScriptTokenColor, lib.getUtf8SafePrefixLength, lib.sliceByOffset
local v1 = Color3.fromRGB(125, 130, 140)
local t1 = {}

local function v2(p1) -- line: 25
    return Vector2.new(p1.Position.X, p1.Position.Y)
end

local function v3(p2) -- line: 28
    if p2.UserInputType == Enum.UserInputType.MouseButton1 then
        return true
    end

    return p2.UserInputType == Enum.UserInputType.Touch
end

local function v4(p3) -- line: 31
    return p3.input.UserInputType == Enum.UserInputType.Touch
end

local function v5(p4, p5, p6, p7, p8) -- line: 34
    local v6 = math.max(3, p5)
    local v7 = math.max(1, p6)
    local v8 = math.max(v7, p7)
    local v10 = math.max(3, p4 * 3)
    local v11 = math.min(v6, v10)
    local v15 = math.clamp(v7 / v8 * v10, math.min(36, v11 / 3), v11)
    local v17 = math.max(0, v8 - v7)
    local v19 = math.max(0, v10 - v15)
    local v20 = if v17 > 0 then math.clamp(p8 / v17, 0, 1) else 0
    local v22 = v20 * v19
    local v24 = v20 * math.max(0, v10 - v11)

    return {
        visibleHeight = v11,
        documentHeight = v10,
        scrollY = v24,
        viewportHeight = v15,
        viewportTop = math.clamp(v22 - v24, 0, (math.max(0, v11 - v15))),
        viewportTravel = v19,
        scrollableCanvasHeight = v17
    }
end

local function v28(p9, p10, p11) -- line: 58
    local v29 = (p10 + p11) / 2
    local v30 = p10
    local v31 = ""

    for _, v32 in {
            p10,
            math.floor(v29),
            p11
        } do
        local v33 = p9:getLine(v32)

        if #v33 > #v31 then
            v31 = v33
            v30 = v32
        end
    end

    return {
        line = v30,
        text = v31
    }
end

local function v34(p12, p13) -- line: 74
    if p12.R == p13.R and p12.G == p13.G then
        return p12.B == p13.B
    end

    return false
end

local function v35(p14) -- line: 77
    local t3 = {}
    local n1 = 0
    local n2 = 0
    local n3 = 0

    local function v36() -- line: 82
        -- upvalues: p14 (copy), t3 (copy), n1 (ref), n2 (ref), n3 (ref)
        for v37, v38 in utf8.codes(p14) do
            local v39 = v37 - 1
            local v40 = n1
            local v41 = false

            while true do
                if v41 then
                    v40 += 1
                else
                    v41 = true
                end

                if v40 < v39 then
                    t3[v40 + 1] = n2
                    continue
                end

                break
            end

            n1 = v39
            n2 = n3
            n3 += v38 == 9 and 4 or 1
        end
    end

    if pcall(v36) then
        local v43 = n1
        local v44 = false

        while true do
            if v44 then
                v43 += 1
            else
                v44 = true
            end

            if v43 < #p14 then
                t3[v43 + 1] = n2
                continue
            end

            break
        end

        t3[#p14 + 1] = n3
    else
        table.clear(t3)

        local n4 = 0
        local v45 = false

        while true do
            if v45 then
                n4 += 1
            else
                v45 = true
            end

            if n4 <= #p14 then
                t3[n4 + 1] = n4
                continue
            end

            break
        end
    end

    return t3
end

local function v46(p15) -- line: 142
    -- upvalues: getUtf8SafePrefixLength (copy), v35 (copy)
    local v48 = string.sub(p15, 1, (getUtf8SafePrefixLength(p15, 512)))
    local v49 = string.gsub(v48, "%s+$", "")
    local v50 = string.find(v49, "%S")

    if v50 == nil then
        return nil
    end

    local v51 = v35(v49)
    local v52 = v51[v50 - 1 + 1]
    local v54 = math.min(90, v51[#v49 + 1])

    return if not (v54 <= v52) then {
        source = v49,
        columnsByByteOffset = v51,
        startColumn = v52,
        endColumn = v54
    } else nil
end

local function v55(p16, p17) -- line: 163
    local v56 = 0
    local v57 = #p16

    while v56 < v57 do
        local v59 = math.floor((v56 + v57) / 2)

        if p16[v59 + 1].endOffset <= p17 then
            v56 = v59 + 1
        else
            v57 = v59
        end
    end

    return v56
end

local function v60(p18, p19, p20, p21) -- line: 176
    if p20 <= p19 then
        return nil
    end

    local v61 = p18[#p18 - 1 + 1]

    if v61 ~= nil then
        local color = v61.color

        if color.R == p21.R and color.G == p21.G and color.B == p21.B then
            v61.endColumn = p20

            return
        end
    end

    table.insert(p18, {
        startColumn = p19,
        endColumn = p20,
        color = p21
    })
end

local function v62(p22, p23, p24, p25) -- line: 193
    -- upvalues: getScriptTokenColor (copy), sliceByOffset (copy), v1 (copy), v55 (copy), v60 (copy)
    local v63 = p25.source == p22.source
    local v64 = if v63 then getScriptTokenColor("iden") else v1
    local t5 = {}

    if v63 then
        local v65 = p22:getLineStartOffset(p23)
        local v66 = v65 + #p24.source
        local tokens = p25.tokens
        local v67 = v55(tokens, v65)
        local v68 = false

        while true do
            if v68 then
                v67 += 1
            else
                v68 = true
            end

            if v67 < #tokens then
                local v69 = tokens[v67 + 1]

                if v66 <= v69.startOffset then
                    break
                end

                local v70 = math.max(v65, v69.startOffset)
                local v71 = math.min(v66, v69.endOffset)

                if not (v71 <= v70) then
                    local v72 = sliceByOffset(p22.source, v70, v71)
                    local n5 = 1

                    while n5 <= #v72 do
                        local v73, v74 = string.find(v72, "%S+", n5)

                        if v73 == nil or v74 == nil then
                            break
                        end

                        local v75 = v70 - v65 + v73 - 1
                        local v76 = v70 - v65 + v74
                        local v77 = p24.columnsByByteOffset[v75 + 1]

                        if p24.endColumn <= v77 then
                            break
                        end

                        local v78 = math.max(p24.startColumn, v77)
                        local v79 = p24.columnsByByteOffset[v76 + 1]
                        local v80 = math.min(p24.endColumn, v79)

                        if v78 < v80 then
                            local v81 = getScriptTokenColor(v69.type)
                            local v82 = false

                            while true do
                                if v82 then
                                    v78 += 1
                                else
                                    v82 = true
                                end

                                if v78 < v80 then
                                    t5[v78 + 1] = v81
                                    continue
                                end

                                break
                            end
                        end

                        n5 = v74 + 1
                    end
                end

                continue
            end

            break
        end
    end

    local t6 = {}
    local v83 = v64
    local v84 = p24.startColumn
    local v85 = false

    while true do
        if v85 then
            v84 += 1
        else
            v85 = true
        end

        if v84 < p24.endColumn then
            v83 = t5[v84 + 1] or v83
            t5[v84 + 1] = v83
            v60(t6, v84, v84 + 1, v83)
            continue
        end

        break
    end

    if #t6 <= 8 then
        return t6
    end

    local t7 = {}
    local v86 = p24.endColumn - p24.startColumn
    local v87 = math.min(8, v86)
    local n6 = 0
    local v88 = false

    while true do
        if v88 then
            n6 += 1
        else
            v88 = true
        end

        if n6 < v87 then
            local v90 = p24.startColumn + math.floor(n6 * v86 / v87)
            local v92 = p24.startColumn + math.floor((n6 + 1) * v86 / v87)

            v60(t7, v90, v92, t5[math.floor((v90 + v92 - 1) / 2) + 1] or v64)
            continue
        end

        break
    end

    return t7
end

local function v95(p26, p27, p28) -- line: 306
    if #p26 <= 1 then
        return nil
    end

    local v96 = p28 - p27
    local t8 = { ColorSequenceKeypoint.new(0, p26[1].color) }
    local n7 = 0
    local n8 = 1
    local v97 = false

    while true do
        if v97 then
            n8 += 1
        else
            v97 = true
        end

        if not (n8 < #p26) then
            break
        end

        local v99 = math.clamp((p26[n8 + 1].startColumn - p27) / v96, 0, 1)
        local v101 = math.max(n7, v99 - 0.001)

        if n7 < v101 then
            table.insert(t8, (ColorSequenceKeypoint.new(v101, p26[n8 - 1 + 1].color)))
        end

        n7 = v99

        if v101 < v99 then
            table.insert(t8, (ColorSequenceKeypoint.new(v99, p26[n8 + 1].color)))
        end
    end

    table.insert(t8, (ColorSequenceKeypoint.new(1, p26[#p26 - 1 + 1].color)))

    return ColorSequence.new(t8)
end

local function v105(p29, p30, p31, p32) -- line: 342
    -- upvalues: v46 (copy), v62 (copy), v95 (copy)
    local v106 = v46(p32)

    if v106 == nil then
        return nil
    end

    local v107 = v62(p29, p31, v106, p30)

    return {
        key = p31,
        documentY = (p31 - 1) * 3,
        startColumn = v106.startColumn,
        endColumn = v106.endColumn,
        color = v107[1].color,
        gradient = v95(v107, v106.startColumn, v106.endColumn)
    }
end

local MinimapCodeRows = src.PureComponent:extend("MinimapCodeRows")

function MinimapCodeRows.init(_) -- line: 361
end

function MinimapCodeRows.render(p34) -- line: 363
    -- upvalues: src (copy)
    local t9 = {}

    for _, v108 in p34.props.rows do
        local v109 = "MinimapRow-" .. tostring(v108.key)
        local t10 = {
            BackgroundTransparency = 0.08,
            BorderSizePixel = 0,
            ZIndex = 9,
            Position = UDim2.new(v108.startColumn / 90, 0, 0, math.floor(v108.documentY) + 1),
            Size = UDim2.new((v108.endColumn - v108.startColumn) / 90, 0, 0, 2),
            BackgroundColor3 = if v108.gradient == nil then v108.color else Color3.fromRGB(255, 255, 255)
        }
        local t11 = {}
        local v111 = #t11
        local v112 = v108.gradient ~= nil and src.createElement("UIGradient", {
            Color = v108.gradient
        })

        if v112 then
            t11[v111 + 1] = v112
        end

        t9[v109] = src.createElement("Frame", t10, t11)
    end

    local t12 = {}
    local _ = #t12

    for v113, v114 in t9 do
        t12[v113] = v114
    end

    return src.createFragment(t12)
end

local MinimapDiagnosticMarkers = src.PureComponent:extend("MinimapDiagnosticMarkers")

function MinimapDiagnosticMarkers.init(_) -- line: 397
end

function MinimapDiagnosticMarkers.render(p36) -- line: 399
    -- upvalues: src (copy), ScriptDiagnosticSeverity (copy)
    local t13 = {}

    for _, v115 in p36.props.markers do
        local bucket, diagnostic = v115.bucket, v115.diagnostic

        t13["Diagnostic-" .. tostring(bucket)] = src.createElement("TextButton", {
            Position = UDim2.new(1, -6, 0, (math.floor(bucket / p36.props.bucketCount * p36.props.visibleHeight))),
            Size = UDim2.fromOffset(6, 3),
            BackgroundColor3 = if diagnostic.severity == ScriptDiagnosticSeverity.ERROR then Color3.fromRGB(244, 71, 71) else Color3.fromRGB(220, 180, 60),
            BorderSizePixel = 0,
            AutoButtonColor = true,
            Text = "",
            ZIndex = 12,
            [src.Event.Activated] = function(_, p38) -- line: 413
                -- upvalues: p36 (copy), diagnostic (copy)
                if p38.UserInputType == Enum.UserInputType.Touch then
                    return nil
                end

                p36.props.onSelectDiagnostic(diagnostic)
            end
        })
    end

    local t15 = {}
    local _ = #t15

    for v118, v119 in t13 do
        t15[v118] = v119
    end

    return src.createFragment(t15)
end

local ScriptEditorMinimap = src.Component:extend("ScriptEditorMinimap")

function ScriptEditorMinimap.init(p39) -- line: 433
    -- upvalues: Maid (copy), src (copy)
    p39.maid = Maid.new()
    p39.rootRef = src.createRef()

    p39.selectDiagnostic = function(p40) -- line: 436
        -- upvalues: p39 (copy)
        return p39.props.onSelectDiagnostic(p40)
    end
end

function ScriptEditorMinimap.didMount(p41) -- line: 440
    -- upvalues: UserInputService (copy)
    p41.maid:GiveTask(UserInputService.InputChanged:Connect(function(p42) -- line: 441
        -- upvalues: p41 (copy), UserInputService (copy)
        local dragSession = p41.dragSession

        if dragSession ~= nil and not (if dragSession.input.UserInputType == Enum.UserInputType.Touch then p42 ~= dragSession.input else p42.UserInputType ~= Enum.UserInputType.MouseMovement) then
            if dragSession.input.UserInputType == Enum.UserInputType.Touch or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                p41:navigateFromDrag(p42)

                return
            end

            p41.dragSession = nil
        end

        return nil
    end))
    p41.maid:GiveTask(UserInputService.InputEnded:Connect(function(p43) -- line: 456
        -- upvalues: p41 (copy)
        local dragSession = p41.dragSession

        if dragSession == nil then
            return nil
        end

        if if dragSession.input.UserInputType == Enum.UserInputType.Touch then p43 == dragSession.input else p43.UserInputType == Enum.UserInputType.MouseButton1 then
            p41.dragSession = nil
        end
    end))
end

function ScriptEditorMinimap.willUnmount(p44) -- line: 466
    p44.maid:DoCleaning()
end

function ScriptEditorMinimap.getLayout(p45, p46) -- line: 469
    -- upvalues: v5 (copy)
    return (v5(p45.props.document:getLineCount(), p46.AbsoluteSize.Y, p45.props.viewportHeight, p45.props.canvasHeight, p45.props.canvasPositionY))
end

function ScriptEditorMinimap.navigateFromPointer(p47, p48) -- line: 472
    local v120 = p47.rootRef:getValue()

    if v120 == nil or v120.AbsoluteSize.Y <= 0 then
        return nil
    end

    local v121 = p47:getLayout(v120)
    local v125 = math.clamp(Vector2.new(p48.Position.X, p48.Position.Y).Y - v120.AbsolutePosition.Y, 0, (math.max(0, v121.visibleHeight - 1)))
    local v127 = math.clamp(v121.scrollY + v125 - v121.viewportHeight / 2, 0, v121.viewportTravel)
    local v128 = (if v121.viewportTravel > 0 then v127 / v121.viewportTravel else 0) * v121.scrollableCanvasHeight

    p47.props.onNavigateToCanvasPosition(v128)

    return v128
end

function ScriptEditorMinimap.beginDrag(p49, p50) -- line: 486
    local v129 = p49.rootRef:getValue()

    if v129 == nil or v129.AbsoluteSize.Y <= 0 then
        return nil
    end

    local v130 = p49:navigateFromPointer(p50)

    if v130 == nil then
        return nil
    end

    local v131 = p49:getLayout(v129)

    p49.dragSession = {
        dragging = false,
        input = p50,
        pointerY = Vector2.new(p50.Position.X, p50.Position.Y).Y,
        canvasPositionY = v130,
        trackHeight = math.max(1, v131.visibleHeight - v131.viewportHeight),
        scrollableCanvasHeight = v131.scrollableCanvasHeight
    }
end

function ScriptEditorMinimap.navigateFromDrag(p51, p52) -- line: 505
    local dragSession = p51.dragSession

    if dragSession ~= nil then
        local Y = Vector2.new(p52.Position.X, p52.Position.Y).Y

        if dragSession.input.UserInputType ~= Enum.UserInputType.Touch or dragSession.dragging then
            local v133 = Y - dragSession.pointerY

            dragSession.pointerY = Y
            p51:navigateDragSessionTo(dragSession, dragSession.canvasPositionY + v133 / dragSession.trackHeight * dragSession.scrollableCanvasHeight)

            return
        end

        if not (math.abs(Y - dragSession.pointerY) < 6) then
            dragSession.dragging = true
            dragSession.pointerY = Y
        end
    end

    return nil
end

function ScriptEditorMinimap.navigateDragSessionTo(p53, p54, p55) -- line: 524
    local v135 = math.clamp(p55, 0, p54.scrollableCanvasHeight)

    if v135 == p54.canvasPositionY then
        return nil
    end

    p54.canvasPositionY = v135
    p53.props.onNavigateToCanvasPosition(v135)
end

function ScriptEditorMinimap.getRows(p56, p57) -- line: 532
    -- upvalues: v28 (copy), v105 (copy)
    local document = p56.props.document
    local v136 = document:getLineCount()
    local v139 = math.clamp(math.floor(p57.scrollY / 3) + 1, 1, v136)
    local v142 = math.clamp(math.ceil((p57.scrollY + p57.visibleHeight) / 3) + 1, v139, v136)
    local rowCache = p56.rowCache
    local v143 = rowCache ~= nil and rowCache.scriptId == p56.props.scriptId and rowCache.lineCount == v136 and rowCache.firstLine <= v139 and v142 <= rowCache.lastLine

    if v143 and p56.props.highlightCache.source ~= document.source and rowCache ~= nil or (if rowCache == nil then rowCache else rowCache.source) == document.source and rowCache.highlightCache == p56.props.highlightCache and v143 then
        return rowCache.rows
    end

    local v144 = v142 - v139 + 1
    local v147 = math.min(v136, (math.max(v144, (math.min(320, v136)))))
    local v152 = math.clamp(v139 - math.floor((v147 - v144) / 2), 1, (math.max(1, v136 - v147 + 1)))
    local v154 = math.min(v136, v152 + v147 - 1)
    local v155 = v154 - v152 + 1
    local v156 = math.min(v155, 320)
    local t17 = {}
    local v157 = (if rowCache == nil then rowCache else rowCache.scriptId) == p56.props.scriptId
    local v158

    if v157 then
        local v159 = (if rowCache == nil then rowCache else rowCache.source) == document.source

        v158 = v159 and rowCache.highlightCache == p56.props.highlightCache and rowCache.rowCount == v156
    else
        v158 = v157
    end

    if v158 then
        for _, v160 in rowCache.rows do
            t17[v160.key] = v160
        end
    end

    local t18 = {}
    local n9 = 0
    local v161 = false

    while true do
        if v161 then
            n9 += 1
        else
            v161 = true
        end

        if not (n9 < v156) then
            break
        end

        local v163 = v152 + math.floor(n9 * v155 / v156)
        local v168 = v28(document, v163, (math.min(v154, (math.max(v163, v152 + math.floor((n9 + 1) * v155 / v156) - 1)))))
        local line, text = v168.line, v168.text
        local v169 = t17[line] or v105(document, p56.props.highlightCache, line, text)

        if v169 ~= nil then
            table.insert(t18, v169)
        end
    end

    p56.rowCache = {
        scriptId = p56.props.scriptId,
        source = document.source,
        highlightCache = p56.props.highlightCache,
        lineCount = v136,
        firstLine = v152,
        lastLine = v154,
        rowCount = v156,
        rows = t18
    }

    return t18
end

function ScriptEditorMinimap.getDiagnosticMarkers(p58, p59) -- line: 618
    -- upvalues: ScriptDiagnosticSeverity (copy), t1 (copy)
    if #p58.props.diagnostics == 0 then
        return t1
    end

    local v170 = p58.props.document:getLineCount()
    local diagnosticMarkerCache = p58.diagnosticMarkerCache

    if (if diagnosticMarkerCache == nil then diagnosticMarkerCache else diagnosticMarkerCache.diagnostics) == p58.props.diagnostics and diagnosticMarkerCache.lineCount == v170 and diagnosticMarkerCache.bucketCount == p59 then
        return diagnosticMarkerCache.markers
    end

    local t19 = {}

    for _, v171 in p58.props.diagnostics do
        local v175 = math.clamp(math.floor((v171.startLine - 1) / math.max(1, v170) * p59), 0, p59 - 1)
        local v176 = t19[v175]

        if v176 == nil or v176.severity ~= ScriptDiagnosticSeverity.ERROR and v171.severity == ScriptDiagnosticSeverity.ERROR then
            t19[v175] = v171
        end
    end

    local t20 = {}
    local v177 = #t20

    for v178, v179 in t19 do
        v177 += 1
        t20[v177] = { v178, v179 }
    end

    local function v180(p60) -- line: 649
        return {
            bucket = p60[1],
            diagnostic = p60[2]
        }
    end

    local v181 = table.create(#t20)

    for v182, v183 in t20 do
        local _ = v182 - 1

        v181[v182] = {
            bucket = v183[1],
            diagnostic = v183[2]
        }
    end

    p58.diagnosticMarkerCache = {
        diagnostics = p58.props.diagnostics,
        lineCount = v170,
        bucketCount = p59,
        markers = v181
    }

    return v181
end

function ScriptEditorMinimap.render(p61) -- line: 672
    -- upvalues: src (copy), v5 (copy), MinimapCodeRows (copy), MinimapDiagnosticMarkers (copy)
    local v184 = math.max(1, p61.props.viewportHeight)
    local v185 = v5(p61.props.document:getLineCount(), v184, v184, p61.props.canvasHeight, p61.props.canvasPositionY)
    local v190 = math.max(1, (math.min(p61.props.document:getLineCount(), (math.floor(v185.visibleHeight / 3)))))
    local v191 = p61:getRows(v185)
    local v192 = p61:getDiagnosticMarkers(v190)

    return src.createElement("Frame", {
        [src.Ref] = p61.rootRef,
        Position = p61.props.position,
        Size = p61.props.size,
        BackgroundColor3 = Color3.fromRGB(25, 25, 25),
        BackgroundTransparency = 0.08,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Active = true,
        ZIndex = 8,
        [src.Event.InputBegan] = function(_, p63) -- line: 688
            -- upvalues: p61 (copy)
            if p63.UserInputType ~= Enum.UserInputType.MouseButton1 and p63.UserInputType ~= Enum.UserInputType.Touch then
                return nil
            end

            p61:beginDrag(p63)
        end
    }, {
        Code = src.createElement("Frame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            ZIndex = 9,
            Position = UDim2.fromOffset(4, 0),
            Size = UDim2.new(1, -14, 1, 0)
        }, {
            CodeWindow = src.createElement("Frame", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 9,
                Position = UDim2.fromOffset(0, -math.floor(v185.scrollY)),
                Size = UDim2.new(1, 0, 1, 0)
            }, {
                src.createElement(MinimapCodeRows, {
                    rows = v191
                })
            })
        }),
        Viewport = src.createElement("Frame", {
            BackgroundTransparency = 0.82,
            BorderSizePixel = 0,
            ZIndex = 10,
            Position = UDim2.fromOffset(0, v185.viewportTop),
            Size = UDim2.new(1, 0, 0, v185.viewportHeight),
            BackgroundColor3 = Color3.fromRGB(110, 118, 128)
        }, {
            src.createElement("UIStroke", {
                Transparency = 0.5,
                Thickness = 1,
                Color = Color3.fromRGB(150, 158, 168)
            })
        }),
        src.createElement(MinimapDiagnosticMarkers, {
            markers = v192,
            bucketCount = v190,
            visibleHeight = v185.visibleHeight,
            onSelectDiagnostic = p61.selectDiagnostic
        })
    })
end

return {
    ScriptEditorMinimap = ScriptEditorMinimap
}
