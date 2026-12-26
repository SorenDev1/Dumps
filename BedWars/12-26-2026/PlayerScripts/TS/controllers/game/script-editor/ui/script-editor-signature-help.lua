-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local v1 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local scaleScriptEditorText, scaleScriptEditorUi = v1.scaleScriptEditorText, v1.scaleScriptEditorUi

local function v2(p1, p2) -- line: 15
    local parameters = p1.parameters

    if parameters ~= nil then
        parameters = parameters[p2 + 1]
    end

    if parameters == nil then
        return "arg" .. tostring(p2 + 1)
    end

    return parameters.name .. (if parameters.optional then "?" else "") .. ": " .. parameters.type
end

local function v4(p3) -- line: 26
    local t1 = {}
    local n1 = 0
    local v5 = false

    while true do
        if v5 then
            n1 += 1
        else
            v5 = true
        end

        if not (n1 < p3.parameterCount) then
            break
        end

        local parameters = p3.parameters

        if parameters ~= nil then
            parameters = parameters[n1 + 1]
        end

        local v6 = if parameters == nil then "arg" .. tostring(n1 + 1) else parameters.name .. (if parameters.optional then "?" else "") .. ": " .. parameters.type

        if n1 == p3.activeParameter then
            v6 = "<font color=\"#4FC1FF\">" .. v6 .. "</font>"
        end

        table.insert(t1, v6)
    end

    if p3.variadic then
        table.insert(t1, p3.activeParameter >= p3.parameterCount and "<font color=\"#4FC1FF\">...args</font>" or "...args")
    end

    local genericParameters = p3.genericParameters

    if genericParameters ~= nil then
        genericParameters = #genericParameters == 0
    end

    local v9

    if genericParameters == false then
        local genericParameters = p3.genericParameters

        local function v10(p4) -- line: 57
            return p4.name
        end

        local v12 = table.create(#genericParameters)

        for v13, v14 in genericParameters do
            local _ = v13 - 1

            v12[v13] = v14.name
        end

        v9 = "<" .. table.concat(v12, ", ") .. ">"
    else
        v9 = ""
    end

    local returns = p3.returns
    local v15

    if returns == nil or #returns == 0 then
        v15 = if p3.returnType ~= nil then ": " .. p3.returnType else ""
    else
        local function v16(p5) -- line: 74
            return p5.typeName
        end

        local v18 = table.create(#returns)

        for v19, v20 in returns do
            local _ = v19 - 1

            v18[v19] = v20.typeName
        end

        v15 = ": " .. table.concat(v18, ", ")
    end

    local v21

    if not (p3.overloadCount > 1) then
        v21 = ""

        return p3.functionPath .. v9 .. "(" .. table.concat(t1, ", ") .. ")" .. v15 .. v21
    end

    v21 = "  [" .. tostring(p3.overloadIndex + 1) .. "/" .. tostring(p3.overloadCount) .. "]"

    return p3.functionPath .. v9 .. "(" .. table.concat(t1, ", ") .. ")" .. v15 .. v21
end

return {
    SCRIPT_EDITOR_SIGNATURE_WIDTH = 520,
    SCRIPT_EDITOR_SIGNATURE_HEIGHT = 104,
    ScriptEditorSignatureHelp = function(p6) -- ScriptEditorSignatureHelp | line: 91
        -- upvalues: src (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy), v4 (copy)
        local v24 = scaleScriptEditorUi(520, p6.fontSizeScale)
        local v25 = scaleScriptEditorUi(104, p6.fontSizeScale)
        local v26 = scaleScriptEditorUi(10, p6.fontSizeScale)
        local v27 = if p6.signature.variadic then math.max(p6.signature.parameterCount + 1, p6.signature.activeParameter + 1) else math.max(1, p6.signature.parameterCount)
        local parameters = p6.signature.parameters

        if parameters ~= nil then
            parameters = parameters[p6.signature.activeParameter + 1]
        end

        local v30 = if parameters == nil then "Argument " .. tostring(p6.signature.activeParameter + 1) .. " of " .. tostring(v27) else parameters.name .. ": " .. parameters.type .. (if parameters.description == nil then "" else " - " .. parameters.description)
        local t2 = {
            BorderSizePixel = 0,
            ZIndex = 35,
            Position = p6.position,
            Size = UDim2.fromOffset(v24, v25),
            BackgroundColor3 = Color3.fromRGB(37, 37, 38)
        }
        local t3 = {
            src.createElement("UIStroke", {
                Color = Color3.fromRGB(69, 69, 69),
                Thickness = scaleScriptEditorUi(1, p6.fontSizeScale)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                RichText = true,
                ZIndex = 36,
                Position = UDim2.fromOffset(v26, scaleScriptEditorUi(6, p6.fontSizeScale)),
                Size = UDim2.new(1, -v26 * 2, 0, scaleScriptEditorUi(25, p6.fontSizeScale)),
                Text = v4(p6.signature),
                TextColor3 = Color3.fromRGB(220, 220, 220),
                TextSize = scaleScriptEditorText(14, p6.fontSizeScale),
                Font = Enum.Font.RobotoMono,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                ZIndex = 36,
                Position = UDim2.fromOffset(v26, scaleScriptEditorUi(34, p6.fontSizeScale)),
                Size = UDim2.new(1, -v26 * 2, 0, scaleScriptEditorUi(22, p6.fontSizeScale)),
                Text = v30,
                TextColor3 = Color3.fromRGB(165, 165, 165),
                TextSize = scaleScriptEditorText(12, p6.fontSizeScale),
                Font = Enum.Font.Arial,
                TextXAlignment = Enum.TextXAlignment.Left
            })
        }
        local v32 = #t3
        local t4 = {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(v26, scaleScriptEditorUi(58, p6.fontSizeScale)),
            Size = UDim2.new(1, -v26 * 2, 0, scaleScriptEditorUi(38, p6.fontSizeScale))
        }
        local description = p6.signature.description

        t4.Text = if description == nil then "" else description
        t4.TextColor3 = Color3.fromRGB(200, 200, 200)
        t4.TextSize = scaleScriptEditorText(12, p6.fontSizeScale)
        t4.Font = Enum.Font.Arial
        t4.TextXAlignment = Enum.TextXAlignment.Left
        t4.TextYAlignment = Enum.TextYAlignment.Top
        t4.TextWrapped = true
        t4.ZIndex = 36
        t3[v32 + 1] = src.createElement("TextLabel", t4)

        return src.createElement("Frame", t2, t3)
    end,
    getScriptEditorSignatureWidth = function(p7) -- line: 9
        -- upvalues: scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(520, p7)
    end,
    getScriptEditorSignatureHeight = function(p8) -- line: 12
        -- upvalues: scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(104, p8)
    end
}
