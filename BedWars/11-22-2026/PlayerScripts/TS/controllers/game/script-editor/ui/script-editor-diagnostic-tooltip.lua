-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local ScriptDiagnosticSeverity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-diagnostic").ScriptDiagnosticSeverity
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local scaleScriptEditorText, scaleScriptEditorUi = v1.scaleScriptEditorText, v1.scaleScriptEditorUi

local function v2(p1) -- line: 14
    -- upvalues: scaleScriptEditorUi (copy)
    return scaleScriptEditorUi(104, p1)
end

return {
    SCRIPT_EDITOR_DIAGNOSTIC_TOOLTIP_WIDTH = 520,
    SCRIPT_EDITOR_DIAGNOSTIC_TOOLTIP_HEIGHT = 104,
    ScriptEditorDiagnosticTooltip = function(p2) -- ScriptEditorDiagnosticTooltip | line: 17
        -- upvalues: src (copy), ScriptDiagnosticSeverity (copy), Theme (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy), v2 (copy)
        local v3 = p2.diagnostic.severity == ScriptDiagnosticSeverity.ERROR
        local v4 = if v3 then Theme.mcRed else Color3.fromRGB(230, 178, 66)
        local v5 = scaleScriptEditorUi(10, p2.fontSizeScale)

        return src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 38,
            Position = p2.position,
            Size = UDim2.fromOffset(scaleScriptEditorUi(520, p2.fontSizeScale), v2(p2.fontSizeScale)),
            BackgroundColor3 = Color3.fromRGB(37, 37, 38)
        }, {
            src.createElement("UIStroke", {
                Color = v4,
                Thickness = scaleScriptEditorUi(1, p2.fontSizeScale)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                ZIndex = 39,
                Position = UDim2.fromOffset(v5, scaleScriptEditorUi(6, p2.fontSizeScale)),
                Size = UDim2.new(1, -scaleScriptEditorUi(170, p2.fontSizeScale), 0, scaleScriptEditorUi(22, p2.fontSizeScale)),
                Text = v3 and "Error" or "Warning",
                TextColor3 = v4,
                TextSize = scaleScriptEditorText(14, p2.fontSizeScale),
                Font = Enum.Font.ArialBold,
                TextXAlignment = Enum.TextXAlignment.Left
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                ZIndex = 39,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -v5, 0, scaleScriptEditorUi(6, p2.fontSizeScale)),
                Size = UDim2.fromOffset(scaleScriptEditorUi(150, p2.fontSizeScale), scaleScriptEditorUi(22, p2.fontSizeScale)),
                Text = p2.diagnostic.code,
                TextColor3 = Color3.fromRGB(155, 155, 155),
                TextSize = scaleScriptEditorText(11, p2.fontSizeScale),
                Font = Enum.Font.RobotoMono,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextTruncate = Enum.TextTruncate.AtEnd
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextWrapped = true,
                ZIndex = 39,
                Position = UDim2.fromOffset(v5, scaleScriptEditorUi(34, p2.fontSizeScale)),
                Size = UDim2.new(1, -v5 * 2, 0, scaleScriptEditorUi(42, p2.fontSizeScale)),
                Text = p2.diagnostic.message,
                TextColor3 = Color3.fromRGB(220, 220, 220),
                TextSize = scaleScriptEditorText(13, p2.fontSizeScale),
                Font = Enum.Font.Arial,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                TextTruncate = Enum.TextTruncate.AtEnd
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                ZIndex = 39,
                Position = UDim2.new(0, v5, 1, -scaleScriptEditorUi(24, p2.fontSizeScale)),
                Size = UDim2.new(1, -v5 * 2, 0, scaleScriptEditorUi(18, p2.fontSizeScale)),
                Text = "Ln " .. tostring(p2.diagnostic.startLine) .. ", Col " .. tostring(p2.diagnostic.startColumn),
                TextColor3 = Color3.fromRGB(150, 150, 150),
                TextSize = scaleScriptEditorText(11, p2.fontSizeScale),
                Font = Enum.Font.RobotoMono,
                TextXAlignment = Enum.TextXAlignment.Left
            })
        })
    end,
    getScriptEditorDiagnosticTooltipWidth = function(p3) -- line: 11
        -- upvalues: scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(520, p3)
    end,
    getScriptEditorDiagnosticTooltipHeight = v2
}
