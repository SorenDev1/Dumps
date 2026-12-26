-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local TextService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TextService
local escapeScriptEditorRichText = RuntimeLib.import(script, script.Parent.Parent, "lib").escapeScriptEditorRichText
local v1 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local scaleScriptEditorText, scaleScriptEditorUi = v1.scaleScriptEditorText, v1.scaleScriptEditorUi
local t1 = {
    class = true,
    enum = true,
    type = true
}

local function v2(p1, p2) -- line: 29
    -- upvalues: escapeScriptEditorRichText (copy)
    return "<font color=\"#" .. p2 .. "\">" .. escapeScriptEditorRichText(p1) .. "</font>"
end

local function v3(p3) -- line: 32
    local t2 = {}
    local n1 = 0
    local v4 = false

    while true do
        if v4 then
            n1 += 1
        else
            v4 = true
        end

        if not (n1 < p3.parameterCount) then
            break
        end

        local parameters = p3.parameters

        if parameters ~= nil then
            parameters = parameters[n1 + 1]
        end

        table.insert(t2, if parameters == nil then "arg" .. tostring(n1 + 1) else parameters.name .. (if parameters.optional then "?" else "") .. ": " .. parameters.type)
    end

    if p3.variadic then
        table.insert(t2, "...args")
    end

    return table.concat(t2, ", ")
end

local function v7(p4) -- line: 60
    -- upvalues: v3 (copy)
    local genericParameters = p4.genericParameters

    if genericParameters ~= nil then
        genericParameters = #genericParameters == 0
    end

    local v8

    if genericParameters == false then
        local genericParameters = p4.genericParameters

        local function v9(p5) -- line: 68
            return p5.name .. (if p5.constraintTypeName == nil then "" else ": " .. p5.constraintTypeName)
        end

        local v11 = table.create(#genericParameters)

        for v12, v13 in genericParameters do
            local _ = v12 - 1

            v11[v12] = v9(v13)
        end

        v8 = "<" .. table.concat(v11, ", ") .. ">"
    else
        v8 = ""
    end

    local returns = p4.returns
    local v14

    if returns == nil or #returns == 0 then
        v14 = if p4.returnType ~= nil then ": " .. p4.returnType else ""
    else
        local function v15(p6) -- line: 85
            return p6.typeName
        end

        local v17 = table.create(#returns)

        for v18, v19 in returns do
            local _ = v18 - 1

            v17[v18] = v19.typeName
        end

        v14 = ": " .. table.concat(v17, ", ")
    end

    return v8 .. "(" .. v3(p4) .. ")" .. v14
end

local function v20(p7) -- line: 101
    if type(p7) == "string" then
        return "\"" .. p7 .. "\""
    end

    return (tostring(p7))
end

local function v21(p8) -- line: 105
    local annotation = p8.annotation
    local t3 = {}

    if annotation ~= nil then
        if annotation.kind == "class" then
            if p8.declarationText == nil then
                local genericParameters = annotation.genericParameters

                if genericParameters ~= nil then
                    genericParameters = #genericParameters == 0
                end

                local v22

                if genericParameters == false then
                    local genericParameters = annotation.genericParameters

                    local function v23(p9) -- line: 120
                        return p9.name
                    end

                    local v25 = table.create(#genericParameters)

                    for v26, v27 in genericParameters do
                        local _ = v26 - 1

                        v25[v26] = v27.name
                    end

                    v22 = "<" .. table.concat(v25, ", ") .. ">"
                else
                    v22 = ""
                end

                local parentNames = annotation.parentNames

                if not parentNames then
                    if annotation.parentName ~= nil then
                        parentNames = { annotation.parentName }
                    else
                        parentNames = {}
                    end
                end

                table.insert(t3, "class " .. (if annotation.exact == true then "(exact) " else "") .. annotation.name .. v22 .. (if #parentNames == 0 then "" else ": " .. table.concat(parentNames, ", ")))
            end

            for _, v29 in annotation.fields do
                table.insert(t3, "@field " .. (if v29.visibility == nil then "" else v29.visibility .. " ") .. v29.name .. (if v29.optional then "?" else "") .. ": " .. v29.typeName .. (if v29.description == nil then "" else " — " .. v29.description))
            end

            for _, v31 in annotation.indexFields or {} do
                table.insert(t3, "@field " .. (if v31.visibility == nil then "" else v31.visibility .. " ") .. "[" .. v31.keyTypeName .. "]: " .. v31.typeName .. (if v31.description == nil then "" else " — " .. v31.description))
            end

            for _, v33 in annotation.operators or {} do
                table.insert(t3, "@operator " .. v33.operation .. (if v33.parameterTypeName == nil then "" else "(" .. v33.parameterTypeName .. ")") .. ": " .. v33.returnTypeName .. (if v33.description == nil then "" else " — " .. v33.description))
            end
        elseif annotation.kind == "alias" then
            if p8.declarationText == nil then
                local typeName = annotation.typeName

                if typeName == nil then
                    local values = annotation.values

                    local function v35(p10) -- line: 155
                        local value = p10.value

                        if type(value) == "string" then
                            return "\"" .. value .. "\""
                        end

                        return (tostring(value))
                    end

                    local v37 = table.create(#values)

                    for v38, v39 in values do
                        local _ = v38 - 1
                        local value = v39.value

                        if type(value) == "string" then
                            v37[v38] = "\"" .. value .. "\""
                        else
                            v37[v38] = tostring(value)
                        end
                    end

                    typeName = table.concat(v37, " | ")
                end

                local name = annotation.name

                if typeName == "" then
                    typeName = "unknown"
                end

                table.insert(t3, "type " .. name .. " = " .. typeName)

                return t3
            end
        else
            if p8.declarationText == nil then
                table.insert(t3, "enum " .. (if annotation.useKeys == true then "(key) " else "") .. annotation.name)
            end

            for v42, v43 in annotation.members do
                local value = v43.value

                table.insert(t3, v42 .. " = " .. (if type(value) == "string" then "\"" .. value .. "\"" else tostring(value)))
            end
        end
    end

    return t3
end

local function v45(p11) -- line: 182
    -- upvalues: v7 (copy), v21 (copy)
    local t4 = {}
    local deprecated = p11.deprecated

    if deprecated == nil then
        local signature = p11.signature

        if signature ~= nil then
            signature = signature.deprecated
        end

        deprecated = signature
    end

    if deprecated ~= nil then
        table.insert(t4, if deprecated == true then "Deprecated." else "Deprecated: " .. deprecated)
    end

    local signature = p11.signature

    if signature ~= nil then
        signature = signature.description
    end

    if signature == nil then
        signature = p11.description
    end

    if signature ~= nil then
        table.insert(t4, signature)
    end

    local signature2 = p11.signature

    if signature2 ~= nil then
        signature2 = signature2.nodiscard
    end

    if signature2 == true then
        table.insert(t4, "@nodiscard Return value must be used.")
    end

    for _, v47 in v21(p11) do
        table.insert(t4, v47)
    end

    local signature3 = p11.signature

    if signature3 ~= nil then
        signature3 = signature3.overloads
    end

    if signature3 == nil then
        signature3 = {}
    end

    for _, v48 in signature3 do
        table.insert(t4, "@overload " .. v7(v48))
    end

    return if #t4 ~= 0 then table.concat(t4, "\n") else nil
end

local function v50(p12) -- line: 233
    -- upvalues: v7 (copy)
    if p12.declarationText ~= nil then
        return p12.declarationText
    end

    local symbolPath = p12.symbolPath

    if symbolPath == nil then
        symbolPath = p12.label
    end

    local signature = p12.signature

    if signature ~= nil then
        return "function " .. symbolPath .. v7(signature)
    end

    local typeName = p12.typeName

    if typeName == nil then
        typeName = p12.kind
    end

    return symbolPath .. ": " .. typeName
end

local function v51(p13) -- line: 252
    -- upvalues: escapeScriptEditorRichText (copy), t1 (copy)
    local v52, v53, v54 = string.match(p13, "^([%a_]+)%s+([%a_][%w_%.]*)(.*)$")

    if v52 ~= nil and v53 ~= nil and v54 ~= nil and t1[v52] ~= nil then
        return ("<font color=\"#" .. "569CD6" .. "\">" .. escapeScriptEditorRichText(v52) .. "</font>") .. " " .. ("<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v53) .. "</font>") .. "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v54) .. "</font>"
    end

    local v55, v56, v57 = string.match(p13, "^(function)%s+([%a_][%w_%.:]*)(.*)$")

    if v55 ~= nil and v56 ~= nil and v57 ~= nil then
        return ("<font color=\"#" .. "569CD6" .. "\">" .. escapeScriptEditorRichText(v55) .. "</font>") .. " " .. ("<font color=\"#" .. "DCDCAA" .. "\">" .. escapeScriptEditorRichText(v56) .. "</font>") .. escapeScriptEditorRichText(v57)
    end

    local v58, v59 = string.match(p13, "^([%a_][%w_%.:]*)%s*:%s*(.+)$")

    if v58 == nil or v59 == nil then
        return escapeScriptEditorRichText(p13)
    end

    return ("<font color=\"#" .. "9CDCFE" .. "\">" .. escapeScriptEditorRichText(v58) .. "</font>") .. ": " .. "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v59) .. "</font>"
end

local function v60(p14) -- line: 267
    -- upvalues: escapeScriptEditorRichText (copy), v51 (copy)
    local symbolPath = p14.symbolPath

    if symbolPath == nil then
        symbolPath = p14.label
    end

    if p14.declarationText ~= nil then
        return v51(p14.declarationText)
    end

    local signature = p14.signature

    if signature == nil then
        local v61 = "<font color=\"#" .. "9CDCFE" .. "\">" .. escapeScriptEditorRichText(symbolPath) .. "</font>"
        local typeName = p14.typeName

        if typeName == nil then
            typeName = p14.kind
        end

        return v61 .. ": " .. "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(typeName) .. "</font>"
    end

    local t5 = {}
    local n2 = 0
    local v62 = false

    while true do
        if v62 then
            n2 += 1
        else
            v62 = true
        end

        if not (n2 < signature.parameterCount) then
            break
        end

        local parameters = signature.parameters

        if parameters ~= nil then
            parameters = parameters[n2 + 1]
        end

        if parameters ~= nil then
            table.insert(t5, ("<font color=\"#" .. "9CDCFE" .. "\">" .. escapeScriptEditorRichText(parameters.name .. (if parameters.optional then "?" else "")) .. "</font>") .. ": " .. "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(parameters.type) .. "</font>")
        else
            table.insert(t5, "<font color=\"#" .. "9CDCFE" .. "\">" .. escapeScriptEditorRichText("arg" .. tostring(n2 + 1)) .. "</font>")
        end
    end

    if signature.variadic then
        table.insert(t5, "<font color=\"#" .. "9CDCFE" .. "\">" .. escapeScriptEditorRichText("...args") .. "</font>")
    end

    local genericParameters = signature.genericParameters

    if genericParameters ~= nil then
        genericParameters = #genericParameters == 0
    end

    local v70

    if genericParameters == false then
        local genericParameters = signature.genericParameters

        local function v71(p15) -- line: 323
            -- upvalues: escapeScriptEditorRichText (copy)
            return "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(p15.name) .. "</font>"
        end

        local v73 = table.create(#genericParameters)

        for v74, v75 in genericParameters do
            local _ = v74 - 1

            v73[v74] = "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v75.name) .. "</font>"
        end

        v70 = "&lt;" .. table.concat(v73, ", ") .. "&gt;"
    else
        v70 = ""
    end

    local returns = signature.returns

    if returns ~= nil then
        local function v76(p16) -- line: 339
            return p16.typeName
        end

        local v78 = table.create(#returns)

        for v79, v80 in returns do
            local _ = v79 - 1

            v78[v79] = v80.typeName
        end

        returns = v78
    end

    if returns == nil then
        if signature.returnType ~= nil then
            returns = { signature.returnType }
        else
            returns = {}
        end
    end

    local v81 = if #returns == 0 then "" else ": " .. "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText((table.concat(returns, ", "))) .. "</font>"

    return ("<font color=\"#" .. "569CD6" .. "\">" .. escapeScriptEditorRichText("function") .. "</font>") .. " " .. ("<font color=\"#" .. "DCDCAA" .. "\">" .. escapeScriptEditorRichText(symbolPath) .. "</font>") .. v70 .. "(" .. table.concat(t5, ", ") .. ")" .. v81
end

local function v83(p17) -- line: 358
    -- upvalues: escapeScriptEditorRichText (copy)
    if string.sub(p17, 1, 11) == "Deprecated." or string.sub(p17, 1, 12) == "Deprecated: " then
        return "<font color=\"#" .. "D7BA7D" .. "\">" .. escapeScriptEditorRichText(p17) .. "</font>"
    end

    local v84, v85, v86 = string.match(p17, "^(@[%a_]+)(%s+)(.*)$")

    if v84 ~= nil and v85 ~= nil and v86 ~= nil then
        local v87 = "<font color=\"#" .. "569CD6" .. "\">" .. escapeScriptEditorRichText(v84) .. "</font>"
        local v88, v89, v90

        if v84 == "@param" or v84 == "@field" then
            v88, v89, v90 = string.match(v86, "^([%a_][%w_]*%??)(%s*:%s*)(.*)$")

            if v88 ~= nil and v89 ~= nil and v90 ~= nil then
                local v91 = string.find(v90, " — ", 1, true)
                local v92 = if v91 == nil then v90 else string.sub(v90, 1, v91 - 1)
                local v94 = if v91 == nil then "" else string.sub(v90, v91)

                return v87 .. escapeScriptEditorRichText(v85) .. ("<font color=\"#" .. "9CDCFE" .. "\">" .. escapeScriptEditorRichText(v88) .. "</font>") .. escapeScriptEditorRichText(v89) .. ("<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v92) .. "</font>") .. escapeScriptEditorRichText(v94)
            end
        end

        if v84 == "@return" then
            local v95 = string.find(v86, " — ", 1, true)
            local v96 = if v95 == nil then v86 else string.sub(v86, 1, v95 - 1)
            local v98 = if v95 == nil then "" else string.sub(v86, v95)

            return v87 .. escapeScriptEditorRichText(v85) .. ("<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v96) .. "</font>") .. escapeScriptEditorRichText(v98)
        end

        if v84 == "@overload" then
            return v87 .. escapeScriptEditorRichText(v85) .. "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v86) .. "</font>"
        end
    end

    return escapeScriptEditorRichText(p17)
end

local function v99(p18) -- line: 389
    -- upvalues: escapeScriptEditorRichText (copy), t1 (copy), v83 (copy)
    if string.sub(p18, 1, 1) == "@" then
        return v83(p18)
    end

    local v100, v101, v102, v103 = string.match(p18, "^([%a_]+)(%s+)([%a_][%w_%.]*)(.*)$")

    if v100 ~= nil and v101 ~= nil and v102 ~= nil and v103 ~= nil and t1[v100] ~= nil then
        return ("<font color=\"#" .. "569CD6" .. "\">" .. escapeScriptEditorRichText(v100) .. "</font>") .. escapeScriptEditorRichText(v101) .. ("<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v102) .. "</font>") .. "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v103) .. "</font>"
    end

    local v104, v105, v106 = string.match(p18, "^([%a_][%w_]*)(%s*=%s*)(.+)$")

    if v104 == nil or v105 == nil or v106 == nil then
        return escapeScriptEditorRichText(p18)
    end

    local v107 = if string.match(v106, "^['\\\"]") ~= nil then "CE9178" elseif tonumber(v106) == nil then "4EC9B0" else "B5CEA8"

    return ("<font color=\"#" .. "9CDCFE" .. "\">" .. escapeScriptEditorRichText(v104) .. "</font>") .. escapeScriptEditorRichText(v105) .. "<font color=\"#" .. v107 .. "\">" .. escapeScriptEditorRichText(v106) .. "</font>"
end

local function v108(p19) -- line: 404
    -- upvalues: v7 (copy), v21 (copy), v83 (copy), v99 (copy)
    local t6 = {}
    local deprecated = p19.deprecated

    if deprecated == nil then
        local signature = p19.signature

        if signature ~= nil then
            signature = signature.deprecated
        end

        deprecated = signature
    end

    if deprecated ~= nil then
        table.insert(t6, (v83(if deprecated == true then "Deprecated." else "Deprecated: " .. deprecated)))
    end

    local signature = p19.signature

    if signature ~= nil then
        signature = signature.description
    end

    if signature == nil then
        signature = p19.description
    end

    if signature ~= nil then
        for _, v111 in string.split(signature, "\n") do
            table.insert(t6, (v83(v111)))
        end
    end

    local signature2 = p19.signature

    if signature2 ~= nil then
        signature2 = signature2.nodiscard
    end

    if signature2 == true then
        table.insert(t6, (v83("@nodiscard Return value must be used.")))
    end

    for _, v114 in v21(p19) do
        table.insert(t6, (v99(v114)))
    end

    local signature3 = p19.signature

    if signature3 ~= nil then
        signature3 = signature3.overloads
    end

    if signature3 == nil then
        signature3 = {}
    end

    for _, v116 in signature3 do
        table.insert(t6, (v83("@overload " .. v7(v116))))
    end

    return if #t6 ~= 0 then table.concat(t6, "\n") else nil
end

local function v118(p20, p21) -- line: 460
    -- upvalues: TextService (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy), v7 (copy), v45 (copy)
    local v119 = scaleScriptEditorUi(520, p20)
    local v120 = scaleScriptEditorUi(180, p20)
    local v121 = scaleScriptEditorUi(10, p20)
    local v122 = scaleScriptEditorUi(8, p20)
    local v123 = scaleScriptEditorUi(8, p20)
    local v124 = scaleScriptEditorUi(8, p20)
    local v125 = scaleScriptEditorUi(5, p20)
    local v127 = math.max(1, v119 - v121 * 2)
    local v128

    if p21.declarationText ~= nil then
        v128 = p21.declarationText
    else
        local symbolPath = p21.symbolPath

        if symbolPath == nil then
            symbolPath = p21.label
        end

        local signature = p21.signature

        if signature ~= nil then
            v128 = "function " .. symbolPath .. v7(signature)
        else
            local typeName = p21.typeName

            if typeName == nil then
                typeName = p21.kind
            end

            v128 = symbolPath .. ": " .. typeName
        end
    end

    local v129 = TextService:GetTextSize(v128, scaleScriptEditorText(13, p20), Enum.Font.RobotoMono, Vector2.new(v127, 1E+05)).Y + scaleScriptEditorUi(2, p20)
    local v130 = v45(p21)

    if v130 == nil then
        return {
            descriptionTop = 0,
            descriptionHeight = 0,
            descriptionViewportHeight = 0,
            descriptionScrollable = false,
            width = v119,
            height = math.max(scaleScriptEditorUi(44, p20), v122 + v129 + v123),
            horizontalInset = v121,
            topInset = v122,
            signatureHeight = v129,
            scrollBarThickness = v125
        }
    end

    local v133 = v122 + v129 + v124
    local v135 = math.max(1, v127 - v125 - 2)
    local v136 = TextService:GetTextSize(v130, scaleScriptEditorText(12, p20), Enum.Font.Arial, Vector2.new(v135, 1E+05)).Y + scaleScriptEditorUi(2, p20)
    local v139 = math.min(v136, (math.max(1, v120 - v133 - v123)))

    return {
        width = v119,
        height = v133 + v139 + v123,
        horizontalInset = v121,
        topInset = v122,
        signatureHeight = v129,
        descriptionTop = v133,
        descriptionHeight = v136,
        descriptionViewportHeight = v139,
        descriptionScrollable = v139 < v136,
        scrollBarThickness = v125
    }
end

return {
    SCRIPT_EDITOR_HOVER_WIDTH = 520,
    SCRIPT_EDITOR_HOVER_HEIGHT = 180,
    ScriptEditorHoverTooltip = function(p22) -- ScriptEditorHoverTooltip | line: 512
        -- upvalues: src (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy), v45 (copy), v60 (copy), v108 (copy), v118 (copy)
        local v140 = v45(p22.hover)
        local v141 = v108(p22.hover)
        local v142 = v118(p22.fontSizeScale, p22.hover)
        local v143 = src.createRef()
        local v144 = v140 ~= nil

        if v144 then
            local t8 = {
                [src.Ref] = v143,
                Position = UDim2.fromOffset(v142.horizontalInset, v142.descriptionTop),
                Size = UDim2.new(1, -v142.horizontalInset * 2, 0, v142.descriptionViewportHeight),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Active = true,
                AutomaticCanvasSize = Enum.AutomaticSize.None,
                CanvasSize = UDim2.fromOffset(0, (math.max(v142.descriptionViewportHeight, v142.descriptionHeight))),
                ScrollingEnabled = v142.descriptionScrollable,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                ElasticBehavior = Enum.ElasticBehavior.Never,
                VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
                ScrollBarThickness = if v142.descriptionScrollable then v142.scrollBarThickness else 0,
                ScrollBarImageColor3 = Color3.fromRGB(121, 121, 121),
                ScrollBarImageTransparency = 0.2,
                ZIndex = 39
            }
            local t9 = {}
            local v145 = #t9
            local t10 = {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, if v142.descriptionScrollable then -v142.scrollBarThickness - 2 else 0, 0, v142.descriptionHeight)
            }

            if v141 == nil then
                v141 = ""
            end

            t10.Text = v141
            t10.TextColor3 = Color3.fromRGB(180, 180, 180)
            t10.TextSize = scaleScriptEditorText(12, p22.fontSizeScale)
            t10.Font = Enum.Font.Arial
            t10.TextXAlignment = Enum.TextXAlignment.Left
            t10.TextYAlignment = Enum.TextYAlignment.Top
            t10.TextWrapped = true
            t10.RichText = true
            t10.ZIndex = 40
            t9[v145 + 1] = src.createElement("TextLabel", t10)
            v144 = src.createElement("ScrollingFrame", t8, t9)
        end

        local t11 = {
            [src.Ref] = p22.rootRef,
            Position = p22.position,
            Size = UDim2.fromOffset(v142.width, v142.height),
            BackgroundColor3 = Color3.fromRGB(37, 37, 38),
            BorderSizePixel = 0,
            Active = true,
            ZIndex = 38,
            [src.Event.InputChanged] = function(_, p24) -- line: 570
                -- upvalues: p22 (copy), v142 (copy), v143 (copy), scaleScriptEditorUi (copy)
                if not v142.descriptionScrollable or p24.UserInputType ~= Enum.UserInputType.MouseWheel then
                    return nil
                end

                local v146 = v143:getValue()

                if v146 == nil then
                    return nil
                end

                local v147 = Vector2.new(p24.Position.X, p24.Position.Y)
                local AbsolutePosition = v146.AbsolutePosition
                local v148 = AbsolutePosition + v146.AbsoluteSize

                if v147.X >= AbsolutePosition.X and v147.X <= v148.X and v147.Y >= AbsolutePosition.Y and v147.Y <= v148.Y then
                    return nil
                end

                local v150 = math.max(0, v142.descriptionHeight - v142.descriptionViewportHeight)
                local v152 = math.clamp(v146.CanvasPosition.Y - p24.Position.Z * scaleScriptEditorUi(36, p22.fontSizeScale), 0, v150)

                v146.CanvasPosition = Vector2.new(0, v152)
            end
        }
        local t12 = {
            src.createElement("UIStroke", {
                Color = Color3.fromRGB(69, 69, 69),
                Thickness = scaleScriptEditorUi(1, p22.fontSizeScale)
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextWrapped = true,
                RichText = true,
                ZIndex = 39,
                Position = UDim2.fromOffset(v142.horizontalInset, v142.topInset),
                Size = UDim2.new(1, -v142.horizontalInset * 2, 0, v142.signatureHeight),
                Text = v60(p22.hover),
                TextColor3 = Color3.fromRGB(204, 204, 204),
                TextSize = scaleScriptEditorText(13, p22.fontSizeScale),
                Font = Enum.Font.RobotoMono,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top
            })
        }
        local v153 = #t12

        if v144 then
            t12[v153 + 1] = v144
        end

        return src.createElement("Frame", t11, t12)
    end,
    getScriptEditorHoverWidth = function(p25) -- line: 506
        -- upvalues: scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(520, p25)
    end,
    getScriptEditorHoverHeight = function(p26, p27) -- line: 509
        -- upvalues: scaleScriptEditorUi (copy), v118 (copy)
        if p27 == nil then
            return (scaleScriptEditorUi(44, p26))
        end

        return v118(p26, p27).height
    end
}
