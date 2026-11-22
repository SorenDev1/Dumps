-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local ScriptEditorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-editor-util").ScriptEditorUtil
local getScriptDisplayName = RuntimeLib.import(script, script.Parent, "script-client-types").getScriptDisplayName
local v1 = RuntimeLib.import(script, script.Parent, "script-collaborator-file-indicator")
local getScriptCollaboratorIndicatorWidth, ScriptCollaboratorFileIndicator = v1.getScriptCollaboratorIndicatorWidth, v1.ScriptCollaboratorFileIndicator
local scaleScriptEditorUi = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale").scaleScriptEditorUi

local function v2(p1, p2) -- line: 14
    -- upvalues: ColorUtil (copy), Maid (copy), src (copy), UserInputService (copy), ScriptEditorUtil (copy), getScriptDisplayName (copy), getScriptCollaboratorIndicatorWidth (copy), ScriptCollaboratorFileIndicator (copy), scaleScriptEditorUi (copy)
    local useEffect = p2.useEffect
    local v3 = p2.useValue(src.createRef())
    local fontSizeScale = p1.fontSizeScale

    if fontSizeScale == nil then
        fontSizeScale = 1
    end

    local function v4(p3) -- line: 23
        -- upvalues: fontSizeScale (ref), scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(p3, fontSizeScale)
    end

    useEffect(function() -- line: 26
        -- upvalues: p1 (copy), v3 (copy), Maid (copy), UserInputService (copy), ScriptEditorUtil (copy)
        if not p1.editingName then
            return nil
        end

        local v5 = v3.value:getValue()

        if not v5 then
            return nil
        end

        local v6 = Maid.new()

        v6:GiveTask(v5.FocusLost:Connect(function(_, p5) -- line: 35
            -- upvalues: v5 (copy), p1 (copy), UserInputService (copy)
            local v7 = (if p5 == nil then p5 else p5.KeyCode) == Enum.KeyCode.Escape or UserInputService:IsKeyDown(Enum.KeyCode.Escape)

            p1.stopEditingName(if v7 then "" else v5.Text)
        end))
        v6:GiveTask(v5:GetPropertyChangedSignal("Text"):Connect(function() -- line: 47
            -- upvalues: v5 (copy), ScriptEditorUtil (copy)
            local v8 = ScriptEditorUtil:liveCleanScriptName(v5.Text)

            if v8 ~= v5.Text then
                v5.Text = v8
            end
        end))
        v5:CaptureFocus()
        v5.CursorPosition = #v5.Text + 1
        v5.SelectionStart = 1

        return function() -- line: 56
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end, { p1.editingName })

    if p1.editingName then
        local scriptData = p1.scriptData

        if scriptData ~= nil then
            scriptData = scriptData.scriptName
        end

        if scriptData == nil then
            scriptData = ""
        end

        local t1 = {
            Text = scriptData,
            ClearTextOnFocus = false,
            PlaceholderText = "script-name",
            BackgroundTransparency = 0,
            BackgroundColor3 = ColorUtil.hexColor(3947580),
            Font = Enum.Font.Arial,
            TextSize = p1.TextSize,
            TextXAlignment = Enum.TextXAlignment.Left,
            Size = p1.Size,
            TextColor3 = ColorUtil.WHITE,
            LayoutOrder = p1.LayoutOrder,
            TextTruncate = Enum.TextTruncate.AtEnd,
            BorderSizePixel = 0,
            [src.Ref] = v3.value
        }

        return src.createElement("TextBox", t1, {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0, v4(22)),
                PaddingRight = UDim.new(0, v4(8))
            })
        })
    end

    local v9 = if p1.scriptData then p1.getScriptNameColor(p1.scriptData) else ColorUtil.WHITE
    local v10 = p1.collaborators or {}
    local v11 = getScriptCollaboratorIndicatorWidth(#v10, fontSizeScale)

    if not p1.scriptData then
        return (src.createFragment())
    end

    local t2 = {
        Text = "",
        BackgroundTransparency = 0,
        BackgroundColor3 = ColorUtil.hexColor(p1.selected and 3618621 or 1579032),
        Size = p1.Size,
        LayoutOrder = p1.LayoutOrder,
        BorderSizePixel = 0,
        [src.Event.MouseButton1Click] = function() -- line: 103
            -- upvalues: p1 (copy)
            if not p1.scriptData then
                return nil
            end

            p1.onOpenScript(p1.scriptData.scriptId)
        end,
        [src.Event.MouseButton2Click] = function() -- line: 109
            -- upvalues: p1 (copy)
            if not p1.scriptData then
                return nil
            end

            p1.onContextMenu(p1.scriptData)
        end
    }
    local t4 = {
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromOffset(scaleScriptEditorUi(22, fontSizeScale), 0),
            Size = UDim2.new(1, -(if v11 > 0 then v11 + scaleScriptEditorUi(38, fontSizeScale) else scaleScriptEditorUi(30, fontSizeScale)), 1, 0),
            Text = getScriptDisplayName(p1.scriptData.scriptName),
            TextColor3 = v9,
            TextSize = p1.TextSize,
            Font = Enum.Font.Arial,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd
        })
    }
    local v12 = #t4
    local v13 = #v10 > 0 and src.createElement(ScriptCollaboratorFileIndicator, {
        zIndex = 3,
        collaborators = v10,
        fontSizeScale = fontSizeScale,
        position = UDim2.new(1, -scaleScriptEditorUi(8, fontSizeScale), 0.5, 0)
    })

    if v13 then
        t4[v12 + 1] = v13
    end

    return (src.createElement("TextButton", t2, t4))
end

return {
    ScriptListName = src2.new(src)(v2)
}
