-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local ScriptDiagnosticSeverity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-diagnostic").ScriptDiagnosticSeverity
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local ScriptEditorGutterLine = src.PureComponent:extend("ScriptEditorGutterLine")

function ScriptEditorGutterLine.init(_) -- line: 9
end

function ScriptEditorGutterLine.render(p2) -- line: 11
    -- upvalues: src (copy), ScriptDiagnosticSeverity (copy), Theme (copy)
    local diagnostics = p2.props.diagnostics
    local v1 = if diagnostics == nil then diagnostics else diagnostics[1]
    local v2 = v1

    if diagnostics ~= nil then
        for _, v3 in diagnostics do
            if v3.severity == ScriptDiagnosticSeverity.ERROR then
                v2 = v3
                v1 = v3
                break
            end
        end
    end

    local v4 = (if v1 == nil then v1 else v1.severity) == ScriptDiagnosticSeverity.ERROR
    local v5 = v1 ~= nil and not v4

    return src.createElement("TextButton", {
        Position = UDim2.fromOffset(0, (p2.props.line - 1) * p2.props.lineHeight),
        Size = UDim2.fromOffset(p2.props.gutterWidth, p2.props.lineHeight),
        BackgroundColor3 = Color3.fromRGB(30, 30, 30),
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = (if v4 then "x " elseif v5 then "! " else "") .. tostring(p2.props.line),
        TextColor3 = if v4 then Theme.mcRed
            elseif v5 then Color3.fromRGB(230, 178, 66)
            elseif p2.props.isActive then Color3.fromRGB(220, 220, 220)
            else Color3.fromRGB(130, 130, 130),
        TextSize = p2.props.textSize,
        Font = Enum.Font.RobotoMono,
        TextXAlignment = Enum.TextXAlignment.Right,
        ZIndex = 7,
        [src.Event.MouseButton1Click] = function() -- line: 44
            -- upvalues: p2 (copy), v2 (ref)
            return p2.props.onSelect(p2.props.line, v2)
        end
    }, {
        src.createElement("UIPadding", {
            PaddingRight = UDim.new(0, 10)
        })
    })
end

return {
    ScriptEditorGutterLine = ScriptEditorGutterLine
}
