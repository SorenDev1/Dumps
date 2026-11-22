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

        local v10 = table.create(#genericParameters)

        for v11, v12 in genericParameters do
            local _ = v11 - 1

            v10[v11] = v9(v12)
        end

        v8 = "<" .. table.concat(v10, ", ") .. ">"
    else
        v8 = ""
    end

    local returns = p4.returns
    local v13

    if returns == nil or #returns == 0 then
        v13 = if p4.returnType ~= nil then ": " .. p4.returnType else ""
    else
        local function v14(p6) -- line: 85
            return p6.typeName
        end

        local v15 = table.create(#returns)

        for v16, v17 in returns do
            local _ = v16 - 1

            v15[v16] = v17.typeName
        end

        v13 = ": " .. table.concat(v15, ", ")
    end

    return v8 .. "(" .. v3(p4) .. ")" .. v13
end

local function v18(p7) -- line: 101
    if type(p7) == "string" then
        return "\"" .. p7 .. "\""
    end

    return (tostring(p7))
end

local function v19(p8) -- line: 105
    local annotation = p8.annotation
    local t3 = {}

    if annotation ~= nil then
        if annotation.kind == "class" then
            if p8.declarationText == nil then
                local genericParameters = annotation.genericParameters

                if genericParameters ~= nil then
                    genericParameters = #genericParameters == 0
                end

                local v20

                if genericParameters == false then
                    local genericParameters = annotation.genericParameters

                    local function v21(p9) -- line: 120
                        return p9.name
                    end

                    local v22 = table.create(#genericParameters)

                    for v23, v24 in genericParameters do
                        local _ = v23 - 1

                        v22[v23] = v24.name
                    end

                    v20 = "<" .. table.concat(v22, ", ") .. ">"
                else
                    v20 = ""
                end

                local parentNames = annotation.parentNames

                if not parentNames then
                    if annotation.parentName ~= nil then
                        parentNames = { annotation.parentName }
                    else
                        parentNames = {}
                    end
                end

                table.insert(t3, "class " .. (if annotation.exact == true then "(exact) " else "") .. annotation.name .. v20 .. (if #parentNames == 0 then "" else ": " .. table.concat(parentNames, ", ")))
            end

            for _, v26 in annotation.fields do
                table.insert(t3, "@field " .. (if v26.visibility == nil then "" else v26.visibility .. " ") .. v26.name .. (if v26.optional then "?" else "") .. ": " .. v26.typeName .. (if v26.description == nil then "" else " — " .. v26.description))
            end

            for _, v28 in annotation.indexFields or {} do
                table.insert(t3, "@field " .. (if v28.visibility == nil then "" else v28.visibility .. " ") .. "[" .. v28.keyTypeName .. "]: " .. v28.typeName .. (if v28.description == nil then "" else " — " .. v28.description))
            end

            for _, v30 in annotation.operators or {} do
                table.insert(t3, "@operator " .. v30.operation .. (if v30.parameterTypeName == nil then "" else "(" .. v30.parameterTypeName .. ")") .. ": " .. v30.returnTypeName .. (if v30.description == nil then "" else " — " .. v30.description))
            end
        elseif annotation.kind == "alias" then
            if p8.declarationText == nil then
                local typeName = annotation.typeName

                if typeName == nil then
                    local values = annotation.values

                    local function v32(p10) -- line: 155
                        local value = p10.value

                        if type(value) == "string" then
                            return "\"" .. value .. "\""
                        end

                        return (tostring(value))
                    end

                    local v33 = table.create(#values)

                    for v34, v35 in values do
                        local _ = v34 - 1
                        local value = v35.value

                        if type(value) == "string" then
                            v33[v34] = "\"" .. value .. "\""
                        else
                            v33[v34] = tostring(value)
                        end
                    end

                    typeName = table.concat(v33, " | ")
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

            for v38, v39 in annotation.members do
                local value = v39.value

                table.insert(t3, v38 .. " = " .. (if type(value) == "string" then "\"" .. value .. "\"" else tostring(value)))
            end
        end
    end

    return t3
end

local function v41(p11) -- line: 182
    -- upvalues: v7 (copy), v19 (copy)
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

    for _, v43 in v19(p11) do
        table.insert(t4, v43)
    end

    local signature3 = p11.signature

    if signature3 ~= nil then
        signature3 = signature3.overloads
    end

    if signature3 == nil then
        signature3 = {}
    end

    for _, v44 in signature3 do
        table.insert(t4, "@overload " .. v7(v44))
    end

    return if #t4 ~= 0 then table.concat(t4, "\n") else nil
end

local function v46(p12) -- line: 233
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

local function v47(p13) -- line: 252
    -- upvalues: escapeScriptEditorRichText (copy), t1 (copy)
    local v48, v49, v50 = string.match(p13, "^([%a_]+)%s+([%a_][%w_%.]*)(.*)$")

    if v48 ~= nil and v49 ~= nil and v50 ~= nil and t1[v48] ~= nil then
        return ("<font color=\"#" .. "569CD6" .. "\">" .. escapeScriptEditorRichText(v48) .. "</font>") .. " " .. ("<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v49) .. "</font>") .. "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v50) .. "</font>"
    end

    local v51, v52, v53 = string.match(p13, "^(function)%s+([%a_][%w_%.:]*)(.*)$")

    if v51 ~= nil and v52 ~= nil and v53 ~= nil then
        return ("<font color=\"#" .. "569CD6" .. "\">" .. escapeScriptEditorRichText(v51) .. "</font>") .. " " .. ("<font color=\"#" .. "DCDCAA" .. "\">" .. escapeScriptEditorRichText(v52) .. "</font>") .. escapeScriptEditorRichText(v53)
    end

    local v54, v55 = string.match(p13, "^([%a_][%w_%.:]*)%s*:%s*(.+)$")

    if v54 == nil or v55 == nil then
        return escapeScriptEditorRichText(p13)
    end

    return ("<font color=\"#" .. "9CDCFE" .. "\">" .. escapeScriptEditorRichText(v54) .. "</font>") .. ": " .. "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v55) .. "</font>"
end

local function v56(p14) -- line: 267
    -- upvalues: escapeScriptEditorRichText (copy), v47 (copy)
    local symbolPath = p14.symbolPath

    if symbolPath == nil then
        symbolPath = p14.label
    end

    if p14.declarationText ~= nil then
        return v47(p14.declarationText)
    end

    local signature = p14.signature

    if signature == nil then
        local v57 = "<font color=\"#" .. "9CDCFE" .. "\">" .. escapeScriptEditorRichText(symbolPath) .. "</font>"
        local typeName = p14.typeName

        if typeName == nil then
            typeName = p14.kind
        end

        return v57 .. ": " .. "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(typeName) .. "</font>"
    end

    local t5 = {}
    local n2 = 0
    local v58 = false

    while true do
        if v58 then
            n2 += 1
        else
            v58 = true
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

    local v66

    if genericParameters == false then
        local genericParameters = signature.genericParameters

        local function v67(p15) -- line: 323
            -- upvalues: escapeScriptEditorRichText (copy)
            return "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(p15.name) .. "</font>"
        end

        local v68 = table.create(#genericParameters)

        for v69, v70 in genericParameters do
            local _ = v69 - 1

            v68[v69] = "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v70.name) .. "</font>"
        end

        v66 = "&lt;" .. table.concat(v68, ", ") .. "&gt;"
    else
        v66 = ""
    end

    local returns = signature.returns

    if returns ~= nil then
        local function v71(p16) -- line: 339
            return p16.typeName
        end

        local v72 = table.create(#returns)

        for v73, v74 in returns do
            local _ = v73 - 1

            v72[v73] = v74.typeName
        end

        returns = v72
    end

    if returns == nil then
        if signature.returnType ~= nil then
            returns = { signature.returnType }
        else
            returns = {}
        end
    end

    local v75 = if #returns == 0 then "" else ": " .. "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText((table.concat(returns, ", "))) .. "</font>"

    return ("<font color=\"#" .. "569CD6" .. "\">" .. escapeScriptEditorRichText("function") .. "</font>") .. " " .. ("<font color=\"#" .. "DCDCAA" .. "\">" .. escapeScriptEditorRichText(symbolPath) .. "</font>") .. v66 .. "(" .. table.concat(t5, ", ") .. ")" .. v75
end

local function v77(p17) -- line: 358
    -- upvalues: escapeScriptEditorRichText (copy)
    if string.sub(p17, 1, 11) == "Deprecated." or string.sub(p17, 1, 12) == "Deprecated: " then
        return "<font color=\"#" .. "D7BA7D" .. "\">" .. escapeScriptEditorRichText(p17) .. "</font>"
    end

    local v78, v79, v80 = string.match(p17, "^(@[%a_]+)(%s+)(.*)$")

    if v78 ~= nil and v79 ~= nil and v80 ~= nil then
        local v81 = "<font color=\"#" .. "569CD6" .. "\">" .. escapeScriptEditorRichText(v78) .. "</font>"
        local v82, v83, v84

        if v78 == "@param" or v78 == "@field" then
            v82, v83, v84 = string.match(v80, "^([%a_][%w_]*%??)(%s*:%s*)(.*)$")

            if v82 ~= nil and v83 ~= nil and v84 ~= nil then
                local v85 = string.find(v84, " — ", 1, true)
                local v86 = if v85 == nil then v84 else string.sub(v84, 1, v85 - 1)
                local v88 = if v85 == nil then "" else string.sub(v84, v85)

                return v81 .. escapeScriptEditorRichText(v79) .. ("<font color=\"#" .. "9CDCFE" .. "\">" .. escapeScriptEditorRichText(v82) .. "</font>") .. escapeScriptEditorRichText(v83) .. ("<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v86) .. "</font>") .. escapeScriptEditorRichText(v88)
            end
        end

        if v78 == "@return" then
            local v89 = string.find(v80, " — ", 1, true)
            local v90 = if v89 == nil then v80 else string.sub(v80, 1, v89 - 1)
            local v92 = if v89 == nil then "" else string.sub(v80, v89)

            return v81 .. escapeScriptEditorRichText(v79) .. ("<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v90) .. "</font>") .. escapeScriptEditorRichText(v92)
        end

        if v78 == "@overload" then
            return v81 .. escapeScriptEditorRichText(v79) .. "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v80) .. "</font>"
        end
    end

    return escapeScriptEditorRichText(p17)
end

local function v93(p18) -- line: 389
    -- upvalues: escapeScriptEditorRichText (copy), t1 (copy), v77 (copy)
    if string.sub(p18, 1, 1) == "@" then
        return v77(p18)
    end

    local v94, v95, v96, v97 = string.match(p18, "^([%a_]+)(%s+)([%a_][%w_%.]*)(.*)$")

    if v94 ~= nil and v95 ~= nil and v96 ~= nil and v97 ~= nil and t1[v94] ~= nil then
        return ("<font color=\"#" .. "569CD6" .. "\">" .. escapeScriptEditorRichText(v94) .. "</font>") .. escapeScriptEditorRichText(v95) .. ("<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v96) .. "</font>") .. "<font color=\"#" .. "4EC9B0" .. "\">" .. escapeScriptEditorRichText(v97) .. "</font>"
    end

    local v98, v99, v100 = string.match(p18, "^([%a_][%w_]*)(%s*=%s*)(.+)$")

    if v98 == nil or v99 == nil or v100 == nil then
        return escapeScriptEditorRichText(p18)
    end

    local v101 = if string.match(v100, "^['\\\"]") ~= nil then "CE9178" elseif tonumber(v100) == nil then "4EC9B0" else "B5CEA8"

    return ("<font color=\"#" .. "9CDCFE" .. "\">" .. escapeScriptEditorRichText(v98) .. "</font>") .. escapeScriptEditorRichText(v99) .. "<font color=\"#" .. v101 .. "\">" .. escapeScriptEditorRichText(v100) .. "</font>"
end

local function v102(p19) -- line: 404
    -- upvalues: v7 (copy), v19 (copy), v77 (copy), v93 (copy)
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
        table.insert(t6, (v77(if deprecated == true then "Deprecated." else "Deprecated: " .. deprecated)))
    end

    local signature = p19.signature

    if signature ~= nil then
        signature = signature.description
    end

    if signature == nil then
        signature = p19.description
    end

    if signature ~= nil then
        for _, v105 in string.split(signature, "\n") do
            table.insert(t6, (v77(v105)))
        end
    end

    local signature2 = p19.signature

    if signature2 ~= nil then
        signature2 = signature2.nodiscard
    end

    if signature2 == true then
        table.insert(t6, (v77("@nodiscard Return value must be used.")))
    end

    for _, v108 in v19(p19) do
        table.insert(t6, (v93(v108)))
    end

    local signature3 = p19.signature

    if signature3 ~= nil then
        signature3 = signature3.overloads
    end

    if signature3 == nil then
        signature3 = {}
    end

    for _, v110 in signature3 do
        table.insert(t6, (v77("@overload " .. v7(v110))))
    end

    return if #t6 ~= 0 then table.concat(t6, "\n") else nil
end

local function v112(p20, p21) -- line: 460
    -- upvalues: TextService (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy), v7 (copy), v41 (copy)
    local v113 = scaleScriptEditorUi(520, p20)
    local v114 = scaleScriptEditorUi(180, p20)
    local v115 = scaleScriptEditorUi(10, p20)
    local v116 = scaleScriptEditorUi(8, p20)
    local v117 = scaleScriptEditorUi(8, p20)
    local v118 = scaleScriptEditorUi(8, p20)
    local v119 = scaleScriptEditorUi(5, p20)
    local v121 = math.max(1, v113 - v115 * 2)
    local v122

    if p21.declarationText ~= nil then
        v122 = p21.declarationText
    else
        local symbolPath = p21.symbolPath

        if symbolPath == nil then
            symbolPath = p21.label
        end

        local signature = p21.signature

        if signature ~= nil then
            v122 = "function " .. symbolPath .. v7(signature)
        else
            local typeName = p21.typeName

            if typeName == nil then
                typeName = p21.kind
            end

            v122 = symbolPath .. ": " .. typeName
        end
    end

    local v123 = TextService:GetTextSize(v122, scaleScriptEditorText(13, p20), Enum.Font.RobotoMono, Vector2.new(v121, 1E+05)).Y + scaleScriptEditorUi(2, p20)
    local v124 = v41(p21)

    if v124 == nil then
        return {
            descriptionTop = 0,
            descriptionHeight = 0,
            descriptionViewportHeight = 0,
            descriptionScrollable = false,
            width = v113,
            height = math.max(scaleScriptEditorUi(44, p20), v116 + v123 + v117),
            horizontalInset = v115,
            topInset = v116,
            signatureHeight = v123,
            scrollBarThickness = v119
        }
    end

    local v127 = v116 + v123 + v118
    local v129 = math.max(1, v121 - v119 - 2)
    local v130 = TextService:GetTextSize(v124, scaleScriptEditorText(12, p20), Enum.Font.Arial, Vector2.new(v129, 1E+05)).Y + scaleScriptEditorUi(2, p20)
    local v133 = math.min(v130, (math.max(1, v114 - v127 - v117)))

    return {
        width = v113,
        height = v127 + v133 + v117,
        horizontalInset = v115,
        topInset = v116,
        signatureHeight = v123,
        descriptionTop = v127,
        descriptionHeight = v130,
        descriptionViewportHeight = v133,
        descriptionScrollable = v133 < v130,
        scrollBarThickness = v119
    }
end

return {
    SCRIPT_EDITOR_HOVER_WIDTH = 520,
    SCRIPT_EDITOR_HOVER_HEIGHT = 180,
    ScriptEditorHoverTooltip = function(p22) -- ScriptEditorHoverTooltip | line: 512
        -- upvalues: src (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy), v41 (copy), v56 (copy), v102 (copy), v112 (copy)
        local v134 = v41(p22.hover)
        local v135 = v102(p22.hover)
        local v136 = v112(p22.fontSizeScale, p22.hover)
        local v137 = src.createRef()
        local v138 = v134 ~= nil

        if v138 then
            local t8 = {
                [src.Ref] = v137,
                Position = UDim2.fromOffset(v136.horizontalInset, v136.descriptionTop),
                Size = UDim2.new(1, -v136.horizontalInset * 2, 0, v136.descriptionViewportHeight),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Active = true,
                AutomaticCanvasSize = Enum.AutomaticSize.None,
                CanvasSize = UDim2.fromOffset(0, (math.max(v136.descriptionViewportHeight, v136.descriptionHeight))),
                ScrollingEnabled = v136.descriptionScrollable,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                ElasticBehavior = Enum.ElasticBehavior.Never,
                VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
                ScrollBarThickness = if v136.descriptionScrollable then v136.scrollBarThickness else 0,
                ScrollBarImageColor3 = Color3.fromRGB(121, 121, 121),
                ScrollBarImageTransparency = 0.2,
                ZIndex = 39
            }
            local t9 = {}
            local v139 = #t9
            local t10 = {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, if v136.descriptionScrollable then -v136.scrollBarThickness - 2 else 0, 0, v136.descriptionHeight)
            }

            if v135 == nil then
                v135 = ""
            end

            t10.Text = v135
            t10.TextColor3 = Color3.fromRGB(180, 180, 180)
            t10.TextSize = scaleScriptEditorText(12, p22.fontSizeScale)
            t10.Font = Enum.Font.Arial
            t10.TextXAlignment = Enum.TextXAlignment.Left
            t10.TextYAlignment = Enum.TextYAlignment.Top
            t10.TextWrapped = true
            t10.RichText = true
            t10.ZIndex = 40
            t9[v139 + 1] = src.createElement("TextLabel", t10)
            v138 = src.createElement("ScrollingFrame", t8, t9)
        end

        local t11 = {
            [src.Ref] = p22.rootRef,
            Position = p22.position,
            Size = UDim2.fromOffset(v136.width, v136.height),
            BackgroundColor3 = Color3.fromRGB(37, 37, 38),
            BorderSizePixel = 0,
            Active = true,
            ZIndex = 38,
            [src.Event.InputChanged] = function(_, p24) -- line: 570
                -- upvalues: p22 (copy), v136 (copy), v137 (copy), scaleScriptEditorUi (copy)
                if not v136.descriptionScrollable or p24.UserInputType ~= Enum.UserInputType.MouseWheel then
                    return nil
                end

                local v140 = v137:getValue()

                if v140 == nil then
                    return nil
                end

                local v141 = Vector2.new(p24.Position.X, p24.Position.Y)
                local AbsolutePosition = v140.AbsolutePosition
                local v142 = AbsolutePosition + v140.AbsoluteSize

                if v141.X >= AbsolutePosition.X and v141.X <= v142.X and v141.Y >= AbsolutePosition.Y and v141.Y <= v142.Y then
                    return nil
                end

                local v144 = math.max(0, v136.descriptionHeight - v136.descriptionViewportHeight)
                local v146 = math.clamp(v140.CanvasPosition.Y - p24.Position.Z * scaleScriptEditorUi(36, p22.fontSizeScale), 0, v144)

                v140.CanvasPosition = Vector2.new(0, v146)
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
                Position = UDim2.fromOffset(v136.horizontalInset, v136.topInset),
                Size = UDim2.new(1, -v136.horizontalInset * 2, 0, v136.signatureHeight),
                Text = v56(p22.hover),
                TextColor3 = Color3.fromRGB(204, 204, 204),
                TextSize = scaleScriptEditorText(13, p22.fontSizeScale),
                Font = Enum.Font.RobotoMono,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top
            })
        }
        local v147 = #t12

        if v138 then
            t12[v147 + 1] = v138
        end

        return src.createElement("Frame", t11, t12)
    end,
    getScriptEditorHoverWidth = function(p25) -- line: 506
        -- upvalues: scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(520, p25)
    end,
    getScriptEditorHoverHeight = function(p26, p27) -- line: 509
        -- upvalues: scaleScriptEditorUi (copy), v112 (copy)
        if p27 == nil then
            return (scaleScriptEditorUi(44, p26))
        end

        return v112(p26, p27).height
    end
}
