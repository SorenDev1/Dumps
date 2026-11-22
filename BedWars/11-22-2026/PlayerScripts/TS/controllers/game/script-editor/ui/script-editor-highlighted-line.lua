-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local ScriptDiagnosticSeverity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-diagnostic").ScriptDiagnosticSeverity
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local lib = RuntimeLib.import(script, script.Parent.Parent, "lib")
local getUtf8SafePrefixLength, MAX_HIGHLIGHT_SEGMENT_BYTES, sliceByOffset = lib.getUtf8SafePrefixLength, lib.MAX_HIGHLIGHT_SEGMENT_BYTES, lib.sliceByOffset

local function v1(p1, p2, p3) -- line: 10
    local v2 = if p1.startLine == p2 then math.clamp(math.max(1, p1.startColumn) - 1, 0, p3) else 0

    if p1.endLine ~= p2 then
        local v4 = p3

        return {
            startOffset = v2,
            endOffset = v4
        }
    end

    return {
        startOffset = v2,
        endOffset = math.clamp(math.max(1, p1.endColumn + 1) - 1, v2, p3)
    }
end

local ScriptEditorHighlightedLine = src.PureComponent:extend("ScriptEditorHighlightedLine")

function ScriptEditorHighlightedLine.init(_) -- line: 21
end

function ScriptEditorHighlightedLine.renderPlainLine(p5) -- line: 23
    -- upvalues: src (copy), getUtf8SafePrefixLength (copy), MAX_HIGHLIGHT_SEGMENT_BYTES (copy), sliceByOffset (copy)
    local t1 = {}
    local n1 = 0
    local n2 = 8
    local n3 = 0

    while n1 < #p5.props.lineText or #p5.props.lineText == 0 and n3 == 0 do
        local v8 = getUtf8SafePrefixLength(sliceByOffset(p5.props.lineText, n1), MAX_HIGHLIGHT_SEGMENT_BYTES)
        local v11 = math.min(#p5.props.lineText, n1 + math.max(v8, 1))
        local v12 = sliceByOffset(p5.props.lineText, n1, v11)
        local v13 = p5.props.measureTextWidth(v12, p5.props.textSize)

        table.insert(t1, (src.createFragment({
            ["Plain-" .. tostring(n3)] = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(n2, 0),
                Size = UDim2.fromOffset(math.max(v13, 1), p5.props.lineHeight),
                Text = v12,
                TextColor3 = Color3.fromRGB(234, 234, 234),
                TextSize = p5.props.textSize,
                Font = Enum.Font.RobotoMono,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center
            })
        })))
        n2 += v13
        n3 += 1

        if #p5.props.lineText == 0 then
            break
        end

        n1 = v11
    end

    return t1
end

function ScriptEditorHighlightedLine.renderDiagnosticUnderlines(p6) -- line: 57
    -- upvalues: src (copy), ScriptDiagnosticSeverity (copy), Theme (copy), sliceByOffset (copy), v1 (copy)
    local diagnostics = p6.props.diagnostics

    if diagnostics == nil then
        return {}
    end

    local t2 = {}
    local v15 = p6.props.measureTextWidth("M", p6.props.textSize)
    local n4 = 0
    local v16 = false

    while true do
        if v16 then
            n4 += 1
        else
            v16 = true
        end

        if not (n4 < #diagnostics) then
            break
        end

        local v17 = diagnostics[n4 + 1]
        local v18 = v1(v17, p6.props.line, #p6.props.lineText)
        local startOffset, endOffset = v18.startOffset, v18.endOffset
        local v19 = 8 + p6.props.measureTextWidth(sliceByOffset(p6.props.lineText, 0, startOffset), p6.props.textSize)
        local v21 = math.max(v15, p6.props.measureTextWidth(sliceByOffset(p6.props.lineText, startOffset, endOffset), p6.props.textSize))
        local v24 = math.clamp(math.ceil(v21 / v15), 1, 256)

        table.insert(t2, (src.createFragment({
            ["Diagnostic-" .. tostring(n4)] = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                ClipsDescendants = true,
                ZIndex = 6,
                Position = UDim2.fromOffset(v19, p6.props.lineHeight - 7),
                Size = UDim2.fromOffset(v21, 7),
                Text = string.rep("~", v24),
                TextColor3 = if v17.severity == ScriptDiagnosticSeverity.ERROR then Theme.mcRed else Color3.fromRGB(230, 178, 66),
                TextSize = math.max(8, (math.floor(p6.props.textSize * 0.6))),
                Font = Enum.Font.RobotoMono,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Bottom
            })
        })))
    end

    return t2
end

function ScriptEditorHighlightedLine.render(p7) -- line: 103
    -- upvalues: src (copy), ScriptDiagnosticSeverity (copy)
    local diagnostics = p7.props.diagnostics
    local v29

    if diagnostics ~= nil then
        local function v30(p8) -- line: 107
            -- upvalues: ScriptDiagnosticSeverity (copy)
            return p8.severity == ScriptDiagnosticSeverity.ERROR
        end

        v29 = false

        for v31, v32 in diagnostics do
            local _ = v31 - 1

            if v32.severity == ScriptDiagnosticSeverity.ERROR then
                v29 = true
                break
            end

            v29 = false
        end
    else
        v29 = diagnostics
    end

    if v29 == nil then
        v29 = false
    end

    local v33 = diagnostics ~= nil and not v29
    local n5 = 8
    local v34

    if p7.props.segments ~= nil then
        local segments = p7.props.segments

        local function v38(p9, p10) -- line: 131
            -- upvalues: p7 (copy), n5 (ref), src (copy)
            local v39 = p7.props.measureTextWidth(p9.sourceText, p7.props.textSize)
            local v40 = n5

            n5 += v39

            return src.createFragment({
                ["Segment-" .. tostring(p10)] = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    RichText = true,
                    Position = UDim2.fromOffset(v40, 0),
                    Size = UDim2.fromOffset(math.max(v39, 1), p7.props.lineHeight),
                    Text = p9.richText,
                    TextColor3 = Color3.fromRGB(234, 234, 234),
                    TextSize = p7.props.textSize,
                    Font = Enum.Font.RobotoMono,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center
                })
            })
        end

        v34 = table.create(#segments)

        for v41, v42 in segments do
            v34[v41] = v38(v42, v41 - 1, segments)
        end
    else
        local t5 = {}
        local v35 = #t5

        for v36, v37 in p7:renderPlainLine() do
            t5[v35 + v36] = v37
        end

        v34 = src.createFragment(t5)
    end

    local t6 = {
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, (p7.props.line - 1) * p7.props.lineHeight),
        Size = UDim2.new(0, p7.props.rowWidth, 0, p7.props.lineHeight),
        BackgroundColor3 = if v29 then Color3.fromRGB(62, 31, 31) elseif v33 then Color3.fromRGB(57, 48, 27) else Color3.fromRGB(24, 24, 24),
        BackgroundTransparency = (v29 or v33) and 0.25 or 1
    }
    local t7 = {}
    local v43 = #t7

    if v34.elements == nil and (v34.props == nil or v34.component == nil) then
        for v44, v45 in v34 do
            t7[v43 + v44] = v45
        end
    else
        t7[v43 + 1] = v34
    end

    local v46 = #t7

    for v47, v48 in p7:renderDiagnosticUnderlines() do
        t7[v46 + v47] = v48
    end

    return src.createElement("Frame", t6, t7)
end

return {
    getDiagnosticLineRange = v1,
    ScriptEditorHighlightedLine = ScriptEditorHighlightedLine
}
