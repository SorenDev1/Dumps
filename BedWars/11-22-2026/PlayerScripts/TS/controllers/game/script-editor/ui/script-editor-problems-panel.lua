-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local ScriptDiagnosticSeverity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-diagnostic").ScriptDiagnosticSeverity
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ScriptEditorDisclosureIcon = RuntimeLib.import(script, script.Parent, "script-editor-disclosure-icon").ScriptEditorDisclosureIcon
local v1 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local scaleScriptEditorText, scaleScriptEditorUi = v1.scaleScriptEditorText, v1.scaleScriptEditorUi
local ScriptEditorProblemsPanel = src.PureComponent:extend("ScriptEditorProblemsPanel")

function ScriptEditorProblemsPanel.init(p1, _) -- line: 16
    -- upvalues: Maid (copy), src (copy)
    p1.scrollingFrameRef = src.createRef()
    p1.scrollingFrameMaid = Maid.new()
    p1.mounted = false
    p1:setState({
        firstVisibleIndex = 0,
        lastVisibleIndex = -1,
        collapsedScripts = {}
    })
end

function ScriptEditorProblemsPanel.didMount(p3) -- line: 26
    p3.mounted = true
    p3:registerScrollingFrame()
end

function ScriptEditorProblemsPanel.didUpdate(p4, p5, p6) -- line: 30
    p4:registerScrollingFrame()

    if p5.diagnostics ~= p4.props.diagnostics or p5.scriptNames ~= p4.props.scriptNames or p5.fontSizeScale ~= p4.props.fontSizeScale or p6.collapsedScripts ~= p4.state.collapsedScripts then
        task.defer(function() -- line: 33
            -- upvalues: p4 (copy)
            if not p4.mounted then
                return nil
            end

            p4:registerScrollingFrame()
            p4:updateVisibleRange()
        end)
    end
end

function ScriptEditorProblemsPanel.willUnmount(p7) -- line: 42
    p7.mounted = false
    p7.scrollingFrameMaid:DoCleaning()
    p7.activeScrollingFrame = nil
end

function ScriptEditorProblemsPanel.getDiagnosticView(p8) -- line: 47
    -- upvalues: ScriptDiagnosticSeverity (copy)
    if p8.cachedDiagnostics == p8.props.diagnostics and p8.cachedScriptNames == p8.props.scriptNames and p8.cachedCollapsedScripts == p8.state.collapsedScripts and p8.cachedView ~= nil then
        return p8.cachedView
    end

    local t1 = {}

    for _, v2 in p8.props.diagnostics do
        local v3 = t1[v2.scriptId]

        if v3 == nil then
            v3 = {}
        end

        table.insert(v3, v2)
        t1[v2.scriptId] = v3
    end

    local t2 = {}

    for v4 in t1 do
        table.insert(t2, v4)
    end

    local function v5(p9, p10) -- line: 67
        -- upvalues: p8 (copy)
        local v6 = p8.props.scriptNames[p9]

        if v6 == nil then
            v6 = "Script " .. tostring(p9)
        end

        local v7 = p8.props.scriptNames[p10]

        if v7 == nil then
            v7 = "Script " .. tostring(p10)
        end

        return string.lower(v6) < string.lower(v7)
    end

    table.sort(t2, v5)

    local t3 = {}

    for _, v8 in t2 do
        local v9 = t1[v8]

        local function v10(p11, p12) -- line: 88
            -- upvalues: ScriptDiagnosticSeverity (copy)
            if p11.severity ~= p12.severity then
                return p11.severity == ScriptDiagnosticSeverity.ERROR
            end

            if p11.startLine == p12.startLine then
                return p11.startColumn < p12.startColumn
            end

            return p11.startLine < p12.startLine
        end

        table.sort(v9, v10)

        local v11 = p8.state.collapsedScripts[v8] == nil
        local t4 = {
            kind = "group",
            scriptId = v8
        }
        local v12 = p8.props.scriptNames[v8]

        t4.scriptName = if v12 == nil then "Script " .. tostring(v8) else v12
        t4.diagnosticCount = #v9
        t4.expanded = v11
        table.insert(t3, t4)

        if v11 then
            for _, v13 in v9 do
                table.insert(t3, {
                    kind = "diagnostic",
                    diagnostic = v13
                })
            end
        end
    end

    local t6 = {
        rows = t3
    }

    p8.cachedDiagnostics = p8.props.diagnostics
    p8.cachedScriptNames = p8.props.scriptNames
    p8.cachedCollapsedScripts = p8.state.collapsedScripts
    p8.cachedView = t6

    return t6
end

function ScriptEditorProblemsPanel.getRowHeight(p13) -- line: 131
    -- upvalues: scaleScriptEditorUi (copy)
    return scaleScriptEditorUi(28, p13.props.fontSizeScale)
end

function ScriptEditorProblemsPanel.registerScrollingFrame(p14) -- line: 134
    local v14 = p14.scrollingFrameRef:getValue()

    if v14 == p14.activeScrollingFrame then
        return nil
    end

    p14.scrollingFrameMaid:DoCleaning()
    p14.activeScrollingFrame = v14

    if not v14 then
        return nil
    end

    p14.scrollingFrameMaid:GiveTask(v14:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- line: 144
        -- upvalues: p14 (copy)
        return p14:updateVisibleRange()
    end))
    p14.scrollingFrameMaid:GiveTask(v14:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 147
        -- upvalues: p14 (copy)
        return p14:updateVisibleRange()
    end))
    p14:updateVisibleRange()
end

function ScriptEditorProblemsPanel.updateVisibleRange(p15) -- line: 152
    local v15 = p15.scrollingFrameRef:getValue()
    local v16 = #p15:getDiagnosticView().rows

    if v15 and v16 ~= 0 then
        local v17 = p15:getRowHeight()
        local v20 = math.max(1, (math.ceil(v15.AbsoluteSize.Y / v17)))
        local v22 = math.floor(math.max(0, v15.CanvasPosition.Y) / v17)
        local v24 = math.ceil(v20 * 1)
        local v27 = math.clamp(v22 - v24, 0, v16 - 1)
        local v30 = math.clamp(v22 + v20 - 1 + v24, 0, v16 - 1)

        if v27 ~= p15.state.firstVisibleIndex or v30 ~= p15.state.lastVisibleIndex then
            p15:setState({
                firstVisibleIndex = v27,
                lastVisibleIndex = v30
            })
        end

        return
    end

    if p15.state.firstVisibleIndex ~= 0 or p15.state.lastVisibleIndex ~= -1 then
        p15:setState({
            firstVisibleIndex = 0,
            lastVisibleIndex = -1
        })
    end

    return nil
end

function ScriptEditorProblemsPanel.toggleScript(p16, p17) -- line: 177
    local t7 = {}

    for v31 in p16.state.collapsedScripts do
        t7[v31] = true
    end

    if t7[p17] ~= nil then
        t7[p17] = nil
    else
        t7[p17] = true
    end

    p16:setState({
        collapsedScripts = t7
    })
end

function ScriptEditorProblemsPanel.render(p18) -- line: 194
    -- upvalues: src (copy), ScriptDiagnosticSeverity (copy), Theme (copy), ScriptEditorDisclosureIcon (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy)
    local rows = p18:getDiagnosticView().rows

    local function v32(p19) -- line: 200
        -- upvalues: p18 (copy), scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(p19, p18.props.fontSizeScale)
    end

    local v33 = p18:getRowHeight()
    local v34 = scaleScriptEditorUi(8, p18.props.fontSizeScale)
    local t8 = {}
    local v35 = p18.state.firstVisibleIndex
    local v36 = false

    while true do
        if v36 then
            v35 += 1
        else
            v36 = true
        end

        if not (v35 <= p18.state.lastVisibleIndex) then
            break
        end

        local v37 = rows[v35 + 1]

        if v37 then
            if v37.kind == "group" then
                table.insert(t8, (src.createFragment({
                    ["Script-" .. tostring(v37.scriptId)] = src.createElement("TextButton", {
                        Position = UDim2.fromOffset(0, v35 * v33),
                        Size = UDim2.new(1, -scaleScriptEditorUi(8, p18.props.fontSizeScale), 0, v33),
                        BackgroundColor3 = Color3.fromRGB(31, 31, 31),
                        BorderSizePixel = 0,
                        AutoButtonColor = false,
                        Text = "",
                        TextColor3 = Color3.fromRGB(205, 205, 205),
                        TextSize = scaleScriptEditorText(12, p18.props.fontSizeScale),
                        Font = Enum.Font.ArialBold,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        [src.Event.MouseButton1Click] = function() -- line: 235
                            -- upvalues: p18 (copy), v37 (copy)
                            return p18:toggleScript(v37.scriptId)
                        end
                    }, {
                        src.createElement(ScriptEditorDisclosureIcon, {
                            expanded = v37.expanded,
                            size = v34,
                            position = UDim2.new(0, scaleScriptEditorUi(14, p18.props.fontSizeScale), 0.5, 0),
                            color = Color3.fromRGB(180, 180, 180)
                        }),
                        src.createElement("TextLabel", {
                            BackgroundTransparency = 1,
                            Position = UDim2.fromOffset(scaleScriptEditorUi(28, p18.props.fontSizeScale), 0),
                            Size = UDim2.new(1, -scaleScriptEditorUi(28, p18.props.fontSizeScale), 1, 0),
                            Text = v37.scriptName .. "   " .. tostring(v37.diagnosticCount),
                            TextColor3 = Color3.fromRGB(205, 205, 205),
                            TextSize = scaleScriptEditorText(12, p18.props.fontSizeScale),
                            Font = Enum.Font.ArialBold,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextTruncate = Enum.TextTruncate.AtEnd
                        })
                    })
                })))
            else
                local diagnostic = v37.diagnostic

                table.insert(t8, (src.createFragment({
                    ["Diagnostic-" .. tostring(diagnostic.scriptId) .. "-" .. tostring(v35)] = src.createElement("TextButton", {
                        Position = UDim2.fromOffset(0, v35 * v33),
                        Size = UDim2.new(1, -scaleScriptEditorUi(8, p18.props.fontSizeScale), 0, v33),
                        BackgroundColor3 = Color3.fromRGB(24, 24, 24),
                        BorderSizePixel = 0,
                        Text = (if diagnostic.severity == ScriptDiagnosticSeverity.ERROR then "x" else "!") .. "  " .. diagnostic.message .. "   [" .. tostring(diagnostic.startLine) .. ":" .. tostring(diagnostic.startColumn) .. "]",
                        TextColor3 = if diagnostic.severity == ScriptDiagnosticSeverity.ERROR then Theme.mcRed else Color3.fromRGB(230, 178, 66),
                        TextSize = scaleScriptEditorText(13, p18.props.fontSizeScale),
                        Font = Enum.Font.RobotoMono,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        [src.Event.MouseButton1Click] = function() -- line: 274
                            -- upvalues: p18 (copy), diagnostic (copy)
                            return p18.props.onSelect(diagnostic)
                        end
                    }, {
                        src.createElement("UIPadding", {
                            PaddingLeft = UDim.new(0, v32(32))
                        })
                    })
                })))
            end
        end
    end

    local t15 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(24, 24, 24)
    }
    local t16 = {}
    local v45 = #t16
    local t17 = {
        [src.Ref] = p18.scrollingFrameRef,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.fromOffset(0, #rows * v33),
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ScrollBarThickness = scaleScriptEditorUi(8, p18.props.fontSizeScale)
    }
    local t18 = {}
    local v46 = #t18

    for v47, v48 in t8 do
        t18[v46 + v47] = v48
    end

    t16[v45 + 1] = src.createElement("ScrollingFrame", t17, t18)

    return src.createElement("Frame", t15, t16)
end

return {
    ScriptEditorProblemsPanel = ScriptEditorProblemsPanel
}
