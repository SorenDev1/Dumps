-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "types", "script-diagnostic")
local ScriptDiagnosticCode, ScriptDiagnosticSeverity = v1.ScriptDiagnosticCode, v1.ScriptDiagnosticSeverity
local v2 = RuntimeLib.import(script, script.Parent, "script-annotation-type-utils")
local getScriptInlineAsAnnotation, splitScriptAnnotationTypeTopLevel = v2.getScriptInlineAsAnnotation, v2.splitScriptAnnotationTypeTopLevel
local v3 = RuntimeLib.import(script, script.Parent, "script-annotations")
local getScriptAnnotationEnumValues, resolveScriptAnnotationType = v3.getScriptAnnotationEnumValues, v3.resolveScriptAnnotationType
local v4 = RuntimeLib.import(script, script.Parent, "script-autocomplete")
local createScriptTypeAnalysisContextCancellable, getAvailableScriptFunctionSignature, getArrayElementType, getImplicitReceiverCallSignature = v4.createScriptTypeAnalysisContextCancellable, v4.getAvailableScriptFunctionSignature, v4.getArrayElementType, v4.getImplicitReceiverCallSignature
local getScriptAnnotationOperatorReturnType, getScriptCallableSignatures, isScriptCustomTableType = v4.getScriptAnnotationOperatorReturnType, v4.getScriptCallableSignatures, v4.isScriptCustomTableType
local v5 = RuntimeLib.import(script, script.Parent, "script-document")
local ScriptDocument, sliceByOffset = v5.ScriptDocument, v5.sliceByOffset
local v6 = RuntimeLib.import(script, script.Parent, "script-highlighter")
local getHighlighterKnownGlobals, getScriptLanguageCompletions, getScriptLanguageMember, hasScriptLanguageType = v6.getHighlighterKnownGlobals, v6.getScriptLanguageCompletions, v6.getScriptLanguageMember, v6.hasScriptLanguageType
local isScriptEnumLiteral, scanScriptTokens = v6.isScriptEnumLiteral, v6.scanScriptTokens
local specializeScriptFunctionSignature = RuntimeLib.import(script, script.Parent, "script-generic-specialization").specializeScriptFunctionSignature

local function v7() -- line: 33
    return true
end

local t1 = {
    ["and"] = true,
    ["break"] = true,
    ["do"] = true,
    ["else"] = true,
    ["elseif"] = true,
    ["end"] = true,
    ["false"] = true,
    ["for"] = true,
    ["function"] = true,
    ["if"] = true,
    ["in"] = true,
    ["local"] = true,
    ["nil"] = true,
    ["not"] = true,
    ["or"] = true,
    ["repeat"] = true,
    ["return"] = true,
    ["then"] = true,
    ["true"] = true,
    ["until"] = true,
    ["while"] = true
}

local function v8(p1) -- line: 61
    if p1 ~= nil and p1.text == "const" then
        return p1.tokenType == "keyword"
    end

    return false
end

local function v9(p2) -- line: 64
    -- upvalues: t1 (copy)
    local v10 = t1[p2.text] ~= nil

    if v10 then
        return v10
    end

    if p2.text == "const" then
        return p2.tokenType == "keyword"
    end

    return false
end

local function v11(p3) -- line: 73
    if p3 ~= nil then
        if p3.text == "local" then
            return true
        end

        if p3 ~= nil and p3.text == "const" then
            return p3.tokenType == "keyword"
        end
    end

    return false
end

local function v12(p4) -- line: 76
    if p4 >= 65 and p4 <= 90 or p4 >= 97 and p4 <= 122 then
        return true
    end

    return p4 == 95
end

local function v13(p5) -- line: 79
    local v14 = p5 >= 65 and p5 <= 90 or p5 >= 97 and p5 <= 122 or p5 == 95

    if not v14 then
        v14 = p5 >= 48 and p5 <= 57
    end

    return v14
end

local function v15(p6) -- line: 82
    return string.find("(){}[],:.=;+-<>?|&", p6, 1, true) ~= nil
end

local function v16(p7) -- line: 87
    if p7 == 35 or p7 == 37 or p7 == 42 or p7 == 47 or p7 == 94 then
        return true
    end

    return p7 == 126
end

local function v17(p8) -- line: 90
    return p8.untrackedPrefix ~= nil and string.sub(p8.untrackedPrefix, -1) == "#"
end

local function v18(p9) -- line: 94
    if p9 ~= nil and p9.text == "(" then
        return p9.untrackedPrefix == nil
    end

    return false
end

local function v19(p10, p11, p12, p13, p14) -- line: 97
    -- upvalues: ScriptDiagnosticSeverity (copy)
    return {
        severity = if p14 == nil then ScriptDiagnosticSeverity.WARNING else p14,
        code = p11,
        message = p12,
        startLine = p10.line,
        startColumn = p10.column,
        endLine = p10.line,
        endColumn = p10.column + math.max(0, #p10.text - 1),
        scriptId = p13.scriptId,
        revision = p13.revision
    }
end

local function v21(p15, p16, p17) -- line: 113
    local t3 = {}
    local v22

    for _, v23 in p15 do
        if not p17() then
            return nil
        end

        if v23.type ~= "comment" and string.sub(v23.text, 1, 1) ~= "@" then
            if v23.type == "string" or v23.type == "number" then
                local v24 = p16:offsetToPosition(v23.startOffset)
                local t4 = {
                    scopeId = 0,
                    isWord = false,
                    text = v23.text,
                    startOffset = v23.startOffset,
                    endOffset = v23.endOffset,
                    line = v24.line,
                    column = v24.column,
                    tokenType = v23.type,
                    untrackedPrefix = v22
                }

                v22 = nil
                table.insert(t3, t4)
            else
                local n1 = 0

                while n1 < #v23.text do
                    if not p17() then
                        return nil
                    end

                    local v26 = string.byte(v23.text, n1 + 1)

                    if v26 ~= nil then
                        if v26 >= 65 and v26 <= 90 or v26 >= 97 and v26 <= 122 or v26 == 95 then
                            local v32 = n1 + 1

                            while true do
                                if v32 < #v23.text then
                                    if v32 % 128 == 0 and not p17() then
                                        return nil
                                    end

                                    local v34 = string.byte(v23.text, v32 + 1)

                                    if v34 ~= nil then
                                        local v35 = v34 >= 65 and v34 <= 90 or v34 >= 97 and v34 <= 122 or v34 == 95

                                        if not v35 then
                                            v35 = v34 >= 48 and v34 <= 57
                                        end

                                        if v35 then
                                            v32 += 1
                                            continue
                                        end
                                    end
                                end

                                break
                            end

                            local v36 = v23.startOffset + n1
                            local text = v23.text
                            local v37 = n1 + 1

                            n1 = v32

                            local v38 = string.sub(text, v37, v32)
                            local v39 = p16:offsetToPosition(v36)
                            local t6 = {
                                scopeId = 0,
                                isWord = true,
                                text = v38,
                                startOffset = v36,
                                endOffset = v23.startOffset + v32,
                                line = v39.line,
                                column = v39.column,
                                tokenType = v23.type,
                                untrackedPrefix = v22
                            }

                            v22 = nil
                            table.insert(t3, t6)
                        else
                            local v42 = string.sub(v23.text, n1 + 1, n1 + 1)

                            if string.find("(){}[],:.=;+-<>?|&", v42, 1, true) ~= nil then
                                local v43 = v23.startOffset + n1
                                local v44 = p16:offsetToPosition(v43)
                                local t7 = {
                                    scopeId = 0,
                                    isWord = false,
                                    text = v42,
                                    startOffset = v43,
                                    endOffset = v43 + 1,
                                    line = v44.line,
                                    column = v44.column,
                                    tokenType = v23.type,
                                    untrackedPrefix = v22
                                }

                                v22 = nil
                                table.insert(t3, t7)
                            elseif v26 ~= nil and (v26 == 35
                                or v26 == 37
                                or v26 == 42
                                or v26 == 47
                                or v26 == 94
                                or v26 == 126) then
                                v22 = v42
                            end

                            n1 += 1
                        end
                    else
                        local v29 = string.sub(v23.text, n1 + 1, n1 + 1)

                        if string.find("(){}[],:.=;+-<>?|&", v29, 1, true) ~= nil then
                            local v30 = v23.startOffset + n1
                            local v31 = p16:offsetToPosition(v30)
                            local t5 = {
                                scopeId = 0,
                                isWord = false,
                                text = v29,
                                startOffset = v30,
                                endOffset = v30 + 1,
                                line = v31.line,
                                column = v31.column,
                                tokenType = v23.type,
                                untrackedPrefix = v22
                            }

                            v22 = nil
                            table.insert(t3, t5)
                        elseif v26 ~= nil and (v26 == 35
                            or v26 == 37
                            or v26 == 42
                            or v26 == 47
                            or v26 == 94
                            or v26 == 126) then
                            v22 = v29
                        end

                        n1 += 1
                    end
                end
            end
        end
    end

    return t3
end

local function v45(p18, p19) -- line: 207
    local t8 = {}
    local n2 = 0
    local v46 = false

    while true do
        if v46 then
            n2 += 1
        else
            v46 = true
        end

        if not (n2 < #p18) then
            return t8
        end

        if not p19() then
            break
        end

        local v47 = p18[n2 + 1]

        if v47.isWord then
            local v48 = t8[v47.text]

            if v48 == nil then
                v48 = {}
            end

            table.insert(v48, n2)
            t8[v47.text] = v48
        end
    end

    return nil
end

local t9 = {
    ["do"] = true,
    ["else"] = true,
    ["elseif"] = true,
    ["end"] = true,
    ["for"] = true,
    ["if"] = true,
    ["local"] = true,
    ["repeat"] = true,
    ["return"] = true,
    ["then"] = true,
    ["until"] = true,
    ["while"] = true
}
local v49

local function v50(p20, p21) -- line: 260
    -- upvalues: v49 (ref)
    local v51 = p21 + 1

    if v49(p20[v51 + 1]) then
        v51 += 1

        while true do
            local v52 = p20[v51 + 1]

            if v52 ~= nil then
                v52 = v52.text
            end

            local v53 = v52 == "."

            if not v53 then
                local v54 = p20[v51 + 1]

                if v54 ~= nil then
                    v54 = v54.text
                end

                v53 = v54 == ":"
            end

            if v53 and v49(p20[v51 + 1 + 1]) then
                v51 += 2
                continue
            end

            break
        end
    end

    local v55 = p20[v51 + 1]

    if v55 ~= nil then
        v55 = v55.text
    end

    if v55 == "<" then
        local v58 = math.min(#p20, v51 + 256)
        local n3 = 0
        local v59 = false
        local v60

        while true do
            if v59 then
                v51 += 1
            else
                v59 = true
            end

            local v61, v62

            if v51 < v58 then
                local text = p20[v51 + 1].text

                if text == "<" then
                    v61 = n3 + 1
                    v62 = false
                elseif text == ">" then
                    local v63 = n3 - 1

                    if v63 == 0 then
                        v60 = v63
                        v62 = true
                    else
                        v61 = v63
                        v62 = false
                    end
                else
                    v61 = n3
                    v62 = false
                end
            else
                v60 = n3
                v62 = true
            end

            if v62 then
                break
            end

            n3 = v61
        end

        if v60 ~= 0 then
            return nil
        end

        v51 += 1
    end

    local v64 = p20[v51 + 1]

    if v64 ~= nil then
        v64 = v64.text
    end

    return if v64 == "(" then v51 else nil
end

local function v65(p22, p23, p24, p25) -- line: 333
    -- upvalues: t1 (copy), t9 (copy), v50 (copy)
    local t10 = {}
    local t11 = {}
    local n4 = 0
    local v66 = false

    while true do
        if v66 then
            n4 += 1
        else
            v66 = true
        end

        if n4 < #p22 then
            if not p25() then
                return nil
            end

            if p22[n4 + 1].text == "function" then
                local v67 = v50(p22, n4)
                local v68 = if v67 == nil then nil else p24[v67]

                if v68 ~= nil then
                    t11[v68] = true
                end
            end

            continue
        end

        break
    end

    local function v69(p26, p27, p28) -- line: 362
        -- upvalues: p22 (copy), p24 (copy), p25 (copy), t10 (copy), t1 (copy), t9 (copy)
        local v70 = p22[p26 + 1]

        if v70 ~= nil then
            v70 = v70.line
        end

        local n5 = 0
        local n6 = 0
        local n7 = 0
        local n8 = 0
        local v71 = p26
        local v72 = false

        while true do
            if v72 then
                v71 += 1
            else
                v72 = true
            end

            if not (v71 < #p22) then
                return v71
            end

            if not p25() then
                break
            end

            local v73 = p22[v71 + 1]

            if t9[v73.text] ~= nil or v73 ~= nil and v73.text == "const" and v73.tokenType == "keyword" then
                return v71
            end

            local v74 = n5 == 0 and n6 == 0 and n7 == 0 and n8 == 0

            if v74 and p27[v73.text] ~= nil then
                return v71
            end

            if v74 then
                v74 = p28 and v70 ~= nil and v70 < v73.line and v73.text ~= "|" and v73.text ~= "&"
            end

            local v75

            if v74 then
                local v76 = p22[v71 - 1 + 1]

                if v76 ~= nil then
                    v76 = v76.text
                end

                local v77 = v76 ~= "|"

                if v77 then
                    local v78 = p22[v71 - 1 + 1]

                    if v78 ~= nil then
                        v78 = v78.text
                    end

                    v75 = v78 ~= "&"
                else
                    v75 = v77
                end
            else
                v75 = v74
            end

            if v75 then
                return v71
            end

            local v79 = if v73.isWord then (t1[v73.text] ~= nil or v73.text == "const" and v73.tokenType == "keyword") and v73.text ~= ":" else v73.text ~= ":"

            if not v79 then
                t10[v73.startOffset] = true
            end

            local v80 = v73.text == "typeof"

            if v80 then
                local v81 = p22[v71 + 1 + 1]

                if v81 ~= nil then
                    v81 = v81.text
                end

                v80 = v81 == "("
            end

            local v82, v83

            if v80 then
                v82 = p24[v71 + 1]
                v83 = v82 == nil
            end

            if not v80 or v83 then
                if v73.text == "(" then
                    n5 += 1
                elseif v73.text == ")" then
                    if n5 == 0 then
                        return v71
                    end

                    n5 -= 1
                elseif v73.text == "[" then
                    n6 += 1
                elseif v73.text == "]" then
                    if n6 == 0 then
                        return v71
                    end

                    n6 -= 1
                elseif v73.text == "{" then
                    n7 += 1
                elseif v73.text == "}" then
                    if n7 == 0 then
                        return v71
                    end

                    n7 -= 1
                elseif v73.text == "<" then
                    n8 += 1
                elseif v73.text == ">" then
                    n8 = math.max(0, n8 - 1)
                end
            else
                v71 = v82
            end
        end

        return nil
    end

    local n9 = 0
    local v85 = false

    while true do
        if v85 then
            n9 += 1
        else
            v85 = true
        end

        if not (n9 < #p22) then
            return t10
        end

        if p25() then
            local v86 = p22[n9 + 1]

            if v86.text == "function" then
                local v87 = 0
                local v88 = false
                local v89 = n9 + 1
                local v90 = false

                while true do
                    if v90 then
                        v89 += 1
                    else
                        v90 = true
                    end

                    if v89 < #p22 then
                        if not p25() then
                            return nil
                        end

                        local v91 = p22[v89 + 1]

                        if v91.text == "(" and v87 == 0 then
                            break
                        end

                        if v91.text == "<" then
                            v87 += 1
                            v88 = true
                        elseif v91.text == ">" then
                            v87 = math.max(0, v87 - 1)
                        elseif v88 then
                            if v87 > 0 and v91.text == ":" then
                                t10[v91.startOffset] = true

                                local v93 = v69(v89 + 1, {
                                    [","] = true,
                                    [">"] = true
                                }, false)

                                if v93 == nil then
                                    return nil
                                end

                                v89 = math.max(v89, v93 - 1)
                            else
                                if v87 > 0 and v91.isWord then
                                    t10[v91.startOffset] = true
                                end

                                if v91.text == "=" or v91.text == ";" then
                                    break
                                end
                            end
                        elseif v91.text == "=" or v91.text == ";" then
                            break
                        end

                        continue
                    end

                    break
                end
            end

            local v95 = p22[n9 - 1 + 1]
            local v96 = v95 == nil or v95.line < v86.line or v95.text == ";" or v95.text == "export"

            if v86.text ~= "type" then
                v96 = false
            end

            if v96 then
                local v97 = p22[n9 + 1 + 1]

                if v97 ~= nil then
                    v97 = v97.isWord
                end

                v96 = v97 == true
            end

            if v96 then
                t10[v86.startOffset] = true

                if (if v95 == nil then v95 else v95.text) == "export" then
                    t10[v95.startOffset] = true
                end

                local v98 = p22[n9 + 1 + 1]

                if if v98 == nil then v98 else v98.isWord then
                    t10[v98.startOffset] = true
                end

                local v99 = 0
                local v100 = n9 + 1

                while v100 < #p22 and p22[v100 + 1].text ~= "=" do
                    if not p25() then
                        return nil
                    end

                    local v101 = p22[v100 + 1]

                    if v101.text == "<" then
                        v99 += 1

                        if v101.line > v86.line and v99 == 0 then
                            if v101.text == ">" then
                                if v101.isWord then
                                    t10[v101.startOffset] = true
                                end

                                v100 += 1
                                continue
                            end

                            break
                        end

                        if v101.isWord then
                            t10[v101.startOffset] = true
                        end

                        v100 += 1
                    elseif v101.text == ">" then
                        v99 = math.max(0, v99 - 1)

                        if v101.line > v86.line and v99 == 0 then
                            if v101.text == ">" then
                                if v101.isWord then
                                    t10[v101.startOffset] = true
                                end

                                v100 += 1
                                continue
                            end

                            break
                        end

                        if v101.isWord then
                            t10[v101.startOffset] = true
                        end

                        v100 += 1
                    elseif v101.text == ":" and v99 > 0 then
                        t10[v101.startOffset] = true
                        v100 = v69(v100 + 1, {
                            [","] = true,
                            [">"] = true
                        }, false)

                        if v100 == nil then
                            return nil
                        end
                    else
                        if v101.line > v86.line and v99 == 0 then
                            if v101.text == ">" then
                                if v101.isWord then
                                    t10[v101.startOffset] = true
                                end

                                v100 += 1
                                continue
                            end

                            break
                        end

                        if v101.isWord then
                            t10[v101.startOffset] = true
                        end

                        v100 += 1
                    end
                end

                local v103 = p22[v100 + 1]

                if v103 ~= nil then
                    v103 = v103.text
                end

                if v103 == "=" then
                    local v104 = v69(v100 + 1, {
                        [";"] = true
                    }, true)

                    if v104 == nil then
                        return nil
                    end

                    n9 = math.max(n9, v104 - 1)
                end
            elseif v86.text == ":" then
                local v106 = p22[n9 - 1 + 1]
                local v107 = p22[n9 + 1 + 1]
                local v108 = (if v106 == nil then v106 else v106.text) == ":"

                if (if v107 == nil then v107 else v107.text) ~= ":" then
                    local v109 = v106 ~= nil and p23[v106.startOffset] ~= nil
                    local v110 = (if v106 == nil then v106 else v106.text) == ")" and t11[n9 - 1] ~= nil
                    local v111 = (if v106 == nil then v106 else v106.text) == "."
                    local v112

                    if v111 then
                        local v113 = p22[n9 - 2 + 1]

                        if v113 ~= nil then
                            v113 = v113.text
                        end

                        local v114 = v113 == "."

                        if v114 then
                            local v115 = p22[n9 - 3 + 1]

                            if v115 ~= nil then
                                v115 = v115.text
                            end

                            v112 = v115 == "."
                        else
                            v112 = v114
                        end
                    else
                        v112 = v111
                    end

                    if v108 or v109 or v110 or v112 then
                        t10[v86.startOffset] = true

                        local v116 = v69(n9 + 1, {
                            [","] = true,
                            ["="] = true,
                            [";"] = true,
                            [")"] = true
                        }, true)

                        if v116 == nil then
                            return nil
                        end

                        n9 = math.max(n9, v116 - 1)
                    end
                end
            end

            continue
        end

        break
    end

    return nil
end

local function v118(p29, p30, p31, p32) -- line: 710
    -- upvalues: ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy), t1 (copy), v19 (copy)
    local t12 = {}
    local n10 = 0
    local v119 = false

    repeat
        if v119 then
            n10 += 1
        else
            v119 = true
        end

        if not (n10 < #p29) then
            return t12
        end

        local v120 = false
        local v121 = false
        local v122 = false
        local v123 = false
        local v124 = false
        local v125 = false
        local v126 = false

        if p32() then
            v120 = true
        else
            v126 = true
        end

        local v127

        if v120 then
            v127 = p29[n10 + 1]

            if v127.text == "." then
                v122 = true
            else
                v121 = true
            end
        end

        v120 = false

        if v121 then
            if v127.text == ":" then
                v122 = true
            else
                v126 = false
            end
        end

        v121 = false

        if v122 then
            if p30[v127.startOffset] ~= nil then
                v126 = false
            else
                v121 = true
            end
        end

        v122 = false

        local v128, v129, v130

        if v121 then
            v128 = p29[n10 - 1 + 1]
            v129 = p29[n10 + 1 + 1]

            if v128 ~= nil then
                v122 = true
            else
                v130 = v128
                v120 = true
            end
        end

        v121 = false

        if v122 then
            v130 = v128.text
            v120 = true
        end

        v122 = false

        if v120 then
            if v130 == v127.text then
                v121 = true
            else
                v122 = true
            end
        end

        v120 = false

        local v131

        if v122 then
            v131 = false
            v120 = true
        end

        v122 = false

        if v121 then
            v131 = true
            v120 = true
        end

        v121 = false

        local v132

        if v120 then
            if v131 then
                v132 = v131
                v122 = true
            else
                v121 = true
            end
        end

        v120 = false

        local v133

        if v121 then
            if v129 ~= nil then
                v120 = true
            else
                v133 = v129
                v123 = true
            end
        end

        v121 = false

        if v120 then
            v133 = v129.text
            v123 = true
        end

        v120 = false

        if v123 then
            if v133 == v127.text then
                v121 = true
            else
                v120 = true
            end
        end

        v123 = false

        if v120 then
            v132 = false
            v122 = true
        end

        v120 = false

        if v121 then
            v132 = true
            v122 = true
        end

        v121 = false

        if v122 then
            if v132 then
                v126 = false
            else
                v121 = true
            end
        end

        v122 = false

        local v134

        if v121 then
            if v129 ~= nil then
                v122 = true
            else
                v134 = v129
                v120 = true
            end
        end

        v121 = false

        if v122 then
            v134 = v129.isWord
            v120 = true
        end

        v122 = false

        local v135

        if v120 then
            if v134 then
                v122 = true
            else
                v135 = v134
                v121 = true
            end
        end

        v120 = false

        if v122 then
            if t1[v129.text] ~= nil then
                v120 = true
            else
                v123 = true
            end
        end

        v122 = false

        local v136

        if v120 then
            v136 = true
            v122 = true
        end

        v120 = false

        if v123 then
            v136 = false
            v122 = true
        end

        v123 = false

        local v137

        if v122 then
            if v136 then
                v137 = v136
                v120 = true
            else
                v123 = true
            end
        end

        v122 = false

        local v138

        if v123 then
            if v129.text == "const" then
                v122 = true
            else
                v138 = false
                v124 = true
            end
        end

        v123 = false

        if v122 then
            if v129.tokenType == "keyword" then
                v125 = true
            else
                v123 = true
            end
        end

        if v123 then
            v138 = false
            v124 = true
        end

        if v125 then
            v138 = true
            v124 = true
        end

        v125 = false

        if v124 then
            v137 = v138
            v120 = true
        end

        if v120 then
            v135 = not v137
            v121 = true
        end

        if v121 then
            if v135 then
                v126 = false
            else
                v125 = true
            end
        end

        if v125 then
            local v139 = v19(v127, ScriptDiagnosticCode.INVALID_LUA_SYNTAX, "Identifier expected after '" .. v127.text .. "'.", p31, ScriptDiagnosticSeverity.ERROR)

            v126 = false
            table.insert(t12, v139)
        end
    until v126

    return nil
end

local function v140(p33, p34) -- line: 770
    local t13 = {}

    table.insert(t13, {
        id = 0,
        declarations = {}
    })

    local t15 = {
        0
    }
    local t16 = {}
    local t17 = {}

    local function v141() -- line: 782
        -- upvalues: t13 (copy), t15 (copy)
        local t18 = {
            id = #t13,
            parentId = t15[#t15 - 1 + 1],
            declarations = {}
        }

        table.insert(t13, t18)
        table.insert(t15, t18.id)
    end

    local function v142(p35) -- line: 808
        -- upvalues: p33 (copy)
        local v143 = p33[p35 + 1]
        local v144 = p33[p35 - 1 + 1]

        if v144 == nil then
            return true
        end

        local t19 = {
            [";"] = true,
            ["do"] = true,
            ["then"] = true,
            ["else"] = true,
            ["repeat"] = true,
            ["end"] = true
        }

        if v144.line == v143.line then
            return t19[v144.text] ~= nil
        end

        return ({
            ["="] = true,
            [","] = true,
            ["("] = true,
            ["["] = true,
            ["{"] = true,
            ["+"] = true,
            ["-"] = true,
            ["*"] = true,
            ["/"] = true,
            ["%"] = true,
            ["^"] = true,
            [".."] = true,
            ["and"] = true,
            ["or"] = true,
            ["not"] = true,
            ["return"] = true
        })[v144.text] == nil
    end

    local n11 = 0
    local v145 = false
    local n12 = 0
    local v146 = false
    local t20

    while true do
        if v146 then
            n12 += 1
        else
            v146 = true
        end

        if not (n12 < #p33) then
            return t13
        end

        if not p34() then
            break
        end

        local v147 = p33[n12 + 1]

        if (if t20 == nil then t20 else t20.boundaryReached) == true then
            if #t15 > 1 then
                t15[#t15] = nil
            end

            if #t16 ~= 0 then
                t16[#t16] = nil
            end

            t20 = nil
        end

        local v148 = n11
        local v149 = v145

        if v147.text == "end" then
            if #t15 > 1 then
                t15[#t15] = nil
            end

            if #t16 ~= 0 then
                t16[#t16] = nil
            end
        elseif v147.text == "else" then
            if n11 > 0 then
                v148 = n11 - 1
            elseif t16[#t16 - 1 + 1] == "if" then
                if #t15 > 1 then
                    t15[#t15] = nil
                end

                v141()
            end
        elseif v147.text == "elseif" and t16[#t16 - 1 + 1] == "if" then
            local v150 = true

            if #t15 > 1 then
                t15[#t15] = nil
            end

            if v150 and #t16 ~= 0 then
                t16[#t16] = nil
            end

            v149 = true
        end

        v147.scopeId = t15[#t15 - 1 + 1]
        n11 = v148
        v145 = v149

        if v147.text == "if" then
            table.insert(t17, (v142(n12)))
        elseif v147.text == "then" then
            local v152 = #t17
            local v153 = t17[v152]

            t17[v152] = nil

            if v149 then
                v141()
                table.insert(t16, "if")
                v145 = false
            elseif v153 == true then
                v141()
                table.insert(t16, "if")
            elseif v153 == false then
                n11 = v148 + 1
            end
        elseif v147.text == "function" or v147.text == "do" then
            v141()
            table.insert(t16, "block")

            if v147.text == "function" then
                t13[#t13 - 1 + 1].isFunction = true
            end
        elseif v147.text == "repeat" then
            v141()
            table.insert(t16, "repeat")
        elseif v147.text ~= "until" or t16[#t16 - 1 + 1] ~= "repeat" then
            if v147.text == "else" and t16[#t16 - 1 + 1] == "if" then
            end
        else
            t20 = {
                parenthesisDepth = 0,
                bracketDepth = 0,
                braceDepth = 0,
                boundaryReached = false,
                line = v147.line
            }
        end

        if t20 ~= nil and v147.text ~= "until" then
            if v147.text == "(" then
                t20.parenthesisDepth += 1
            elseif v147.text == ")" then
                t20.parenthesisDepth = math.max(0, t20.parenthesisDepth - 1)
            elseif v147.text == "[" then
                t20.bracketDepth += 1
            elseif v147.text == "]" then
                t20.bracketDepth = math.max(0, t20.bracketDepth - 1)
            elseif v147.text == "{" then
                t20.braceDepth += 1
            elseif v147.text == "}" then
                t20.braceDepth = math.max(0, t20.braceDepth - 1)
            end

            local v157 = p33[n12 + 1 + 1]

            if t20.parenthesisDepth == 0 and t20.bracketDepth == 0 and t20.braceDepth == 0 and (v147.text == ";" or v157 == nil or v157.line > v147.line) then
                t20.boundaryReached = true
            end
        end
    end

    return nil
end

v49 = function(p36) -- line: 945
    -- upvalues: t1 (copy)
    local v158, v159

    if p36 ~= nil then
        local isWord = p36.isWord

        if isWord then
            v158 = t1[p36.text] ~= nil
            v159 = not (v158 or p36.text == "const" and p36.tokenType == "keyword")
        else
            v159 = isWord
        end
    else
        v159 = false
    end

    return v159
end

local function v160(p37, p38) -- line: 948
    local v161 = 0
    local v162 = #p37 - 1
    local v163 = nil

    while v161 <= v162 do
        local v165 = math.floor((v161 + v162) / 2)
        local v166 = p37[v165 + 1]

        if v166.startOffset < p38 then
            v163 = v166
            v161 = v165 + 1
        else
            v162 = v165 - 1
        end
    end

    return v163
end

local function v167(p39, p40, p41, p42) -- line: 964
    -- upvalues: sliceByOffset (copy)
    local v168 = p40[p41 + 1 + 1]

    if v168 ~= nil then
        v168 = v168.text
    end

    if v168 ~= ":" then
        return nil
    end

    local v169 = p40[p41 + 2 + 1]

    if v169 == nil then
        return nil
    end

    local v170 = 0
    local v171 = 0
    local v172 = 0
    local v173 = 0
    local v174 = nil
    local v175 = p41 + 2
    local v176 = false

    while true do
        if v176 then
            v175 += 1
        else
            v176 = true
        end

        if not (v175 < #p40) then
            break
        end

        local v177 = p40[v175 + 1]
        local v178 = p40[v175 - 1 + 1]
        local v179 = v170 == 0 and v171 == 0 and v172 == 0 and v173 == 0
        local v180 = v179 and v177.line > v178.line and v177.text ~= "|" and v177.text ~= "&" and v178.text ~= "|" and v178.text ~= "&"
        local v181 = p42 == "parameter" and (v177.text == "," or v177.text == ")")
        local v182 = p42 == "local" and (v177.text == "," or v177.text == "=" or v177.text == ";" or v177.text == "in" or v177.text == "do")

        if v179 and (v180 or v181 or v182) then
            break
        end

        v174 = v177

        if v177.text == "(" then
            v170 += 1
        elseif v177.text == ")" then
            v170 = math.max(0, v170 - 1)
        elseif v177.text == "[" then
            v171 += 1
        elseif v177.text == "]" then
            v171 = math.max(0, v171 - 1)
        elseif v177.text == "{" then
            v172 += 1
        elseif v177.text == "}" then
            v172 = math.max(0, v172 - 1)
        elseif v177.text == "<" then
            v173 += 1
        elseif v177.text == ">" then
            v173 = math.max(0, v173 - 1)
        end
    end

    if v174 == nil then
        return nil
    end

    local v187 = sliceByOffset(p39, v169.startOffset, v174.endOffset)
    local v188 = string.gsub(v187, "^%s*(.-)%s*$", "%1")

    return if v188 ~= "" then v188 else nil
end

local function v189(p43, p44, p45, p46, p47) -- line: 1029
    -- upvalues: ScriptDiagnosticCode (copy), sliceByOffset (copy), v19 (copy), v49 (ref), v160 (copy), v167 (copy)
    local t21 = {}
    local t22 = {}
    local t23 = {}

    local function v190(p48, p49, p50, p51, p52) -- line: 1034
        -- upvalues: p43 (copy), p44 (copy), p45 (copy), p46 (copy), p47 (copy), t21 (copy), t22 (copy), t23 (copy), ScriptDiagnosticCode (copy), v19 (copy), v160 (copy), v167 (copy)
        local v191 = p45[p50 + 1]
        local v192 = v191.declarations[p48.text]

        if v192 == nil then
            v192 = {}
        end

        local v193 = p50
        local v194

        while true do
            if v193 ~= nil then
                if not p47() then
                    return false
                end

                local v195 = p45[v193 + 1].declarations[p48.text]

                v194 = if v195 then v160(v195, p48.startOffset) else nil

                if v194 == nil then
                    if p45[v193 + 1].isFunction then
                        v194 = nil
                        break
                    end

                    v193 = p45[v193 + 1].parentId
                    continue
                end
            else
                v194 = nil
            end

            break
        end

        local v196 = v192[#v192 - 1 + 1]

        if v196 ~= nil then
            v196 = v196.groupId
        end

        if v196 == p51 then
            table.insert(t23, (v19(p48, ScriptDiagnosticCode.DUPLICATE_LOCAL, "'" .. p48.text .. "' is declared twice here.", p46)))
        elseif v194 ~= nil then
            table.insert(t23, (v19(p48, ScriptDiagnosticCode.SHADOWED_LOCAL, "'" .. p48.text .. "' shadows an earlier local.", p46)))
        end

        local t24 = {}

        for v199, v200 in p48 do
            t24[v199] = v200
        end

        t24.kind = p49
        t24.groupId = p51
        t24.usageCount = 0
        t24.declarationScopeId = p50
        t24.typeName = if p52 == nil then nil else v167(p43, p44, p52, p49)
        table.insert(v192, t24)
        v191.declarations[p48.text] = v192
        table.insert(t21, t24)
        t22[p48.startOffset] = true

        return true
    end

    local n13 = 1
    local n14 = 0
    local v201 = false

    while true do
        if v201 then
            n14 += 1
        else
            v201 = true
        end

        if not (n14 < #p44) then
            return {
                declarations = t21,
                declarationOffsets = t22,
                diagnostics = t23
            }
        end

        if not p47() then
            break
        end

        local v202 = p44[n14 + 1]
        local v203, v204, v205, v206, text, v207, v208, v209, v210, v211, v212

        if v202 ~= nil and (v202.text == "local" or v202 ~= nil and v202.text == "const" and v202.tokenType == "keyword") then
            local v213 = n13 + 1
            local v214 = n14 + 1
            local v215 = p44[v214 + 1]

            if v215 ~= nil then
                v215 = v215.text
            end

            if v215 == "function" then
                v207 = p44[v214 + 1 + 1]

                if v49(v207) and not v190(v207, "local", v202.scopeId, n13, v214 + 1) then
                    return nil
                end

                v211 = v213
            else
                v203 = v214
                v207 = 0
                v209 = 0
                v210 = 0
                v212 = 0
                v204 = true

                while true do
                    if v203 < #p44 then
                        if not p47() then
                            return nil
                        end

                        v205 = p44[v203 + 1]
                        v206 = v207 == 0 and v209 == 0 and v210 == 0 and v212 == 0

                        if v206 then
                            if v205.line == v202.line then
                                if v205.text == "=" then
                                    v211 = v213
                                    break
                                end

                                if v205.text == ";" then
                                    v211 = v213
                                    break
                                end

                                text = v205.text

                                if text == "," then
                                    v203 += 1
                                    v204 = true
                                else
                                    if v204 then
                                        text = v49

                                        if text(v205) then
                                            if not v190(v205, "local", v202.scopeId, n13, v203) then
                                                return nil
                                            end

                                            v204 = false
                                        end
                                    end

                                    if v205.text == "(" then
                                        v207 += 1
                                    elseif v205.text == ")" then
                                        v208 = v207 - 1
                                        v207 = math.max(0, v208)
                                    elseif v205.text == "[" then
                                        v209 += 1
                                    elseif v205.text == "]" then
                                        v208 = v209 - 1
                                        v209 = math.max(0, v208)
                                    elseif v205.text == "{" then
                                        v210 += 1
                                    elseif v205.text == "}" then
                                        v208 = v210 - 1
                                        v210 = math.max(0, v208)
                                    elseif v205.text == "<" then
                                        v212 += 1
                                    elseif v205.text == ">" then
                                        v208 = v212 - 1
                                        v212 = math.max(0, v208)
                                    end

                                    v203 += 1
                                end

                                continue
                            end

                            if v204 then
                                if v205.text == "=" then
                                    v211 = v213
                                    break
                                end

                                if v205.text == ";" then
                                    v211 = v213
                                    break
                                end

                                text = v205.text

                                if text == "," then
                                    v203 += 1
                                    v204 = true
                                else
                                    text = v49

                                    if text(v205) then
                                        if not v190(v205, "local", v202.scopeId, n13, v203) then
                                            return nil
                                        end

                                        v204 = false
                                    end

                                    if v205.text == "(" then
                                        v207 += 1
                                    elseif v205.text == ")" then
                                        v208 = v207 - 1
                                        v207 = math.max(0, v208)
                                    elseif v205.text == "[" then
                                        v209 += 1
                                    elseif v205.text == "]" then
                                        v208 = v209 - 1
                                        v209 = math.max(0, v208)
                                    elseif v205.text == "{" then
                                        v210 += 1
                                    elseif v205.text == "}" then
                                        v208 = v210 - 1
                                        v210 = math.max(0, v208)
                                    elseif v205.text == "<" then
                                        v212 += 1
                                    elseif v205.text == ">" then
                                        v208 = v212 - 1
                                        v212 = math.max(0, v208)
                                    end

                                    v203 += 1
                                end

                                continue
                            end

                            v211 = v213
                            break
                        end

                        if v205.text == "(" then
                            v207 += 1
                        elseif v205.text == ")" then
                            v208 = v207 - 1
                            v207 = math.max(0, v208)
                        elseif v205.text == "[" then
                            v209 += 1
                        elseif v205.text == "]" then
                            v208 = v209 - 1
                            v209 = math.max(0, v208)
                        elseif v205.text == "{" then
                            v210 += 1
                        elseif v205.text == "}" then
                            v208 = v210 - 1
                            v210 = math.max(0, v208)
                        elseif v205.text == "<" then
                            v212 += 1
                        elseif v205.text == ">" then
                            v208 = v212 - 1
                            v212 = math.max(0, v208)
                        end

                        v203 += 1
                        continue
                    end

                    v211 = v213
                    break
                end
            end
        else
            v211 = n13
        end

        local v216, v217

        if v202.text == "for" then
            v216 = v211 + 1
            v203 = n14 + 1
            v217 = 0

            while v203 < #p44 do
                if not p47() then
                    return nil
                end

                v207 = p44[v203 + 1]

                if v217 == 0 then
                    if v207.text == "=" or v207.text == "in" or v207.text == "do" then
                        break
                    end
                end

                if v207.text == "<" then
                    v217 += 1
                elseif v207.text == ">" then
                    v212 = v217 - 1
                    v217 = math.max(0, v212)
                end

                v203 += 1
            end

            v207 = v203

            while v207 < #p44 and p44[v207 + 1].text ~= "do" do
                if not p47() then
                    return nil
                end

                v207 += 1
            end

            v209 = p44[v207 + 1 + 1]

            if v209 ~= nil then
                v209 = v209.scopeId
            end

            if v209 == nil then
                v209 = v202.scopeId
            end

            v217 = 0
            v207 = true
            v210 = n14 + 1
            v212 = false

            while true do
                if v212 then
                    v210 += 1
                else
                    v212 = true
                end

                if v210 < v203 then
                    if not p47() then
                        return nil
                    end

                    v204 = p44[v210 + 1]

                    if v217 == 0 and v204.text == "," then
                        v207 = true
                    else
                        if v217 == 0 and v207 then
                            v205 = v49

                            if v205(v204) then
                                if not v190(v204, "local", v209, v211, v210) then
                                    return nil
                                end

                                v207 = false
                                t21[#t21 - 1 + 1].loopVariable = true
                            end
                        end

                        if v204.text == "<" then
                            v217 += 1
                        elseif v204.text == ">" then
                            text = v217 - 1
                            v217 = math.max(0, text)
                        end
                    end

                    continue
                end

                break
            end
        else
            v216 = v211
        end

        if v202.text == "function" then
            n13 = v216 + 1
            v203 = n14 + 1

            while v203 < #p44 and p44[v203 + 1].text ~= "(" do
                if not p47() then
                    return nil
                end

                v203 += 1
            end

            v207 = n14 + 1
            v209 = false

            while true do
                if v209 then
                    v207 += 1
                else
                    v209 = true
                end

                if v207 < v203 then
                    if p44[v207 + 1].text == ":" then
                        break
                    end

                    continue
                end

                v207 = nil
                break
            end

            if v207 ~= nil then
                local v218 = p44[v203 + 1 + 1]

                if v218 ~= nil then
                    v218 = v218.scopeId
                end

                v209 = if v218 ~= nil then v218 else v202.scopeId

                local t25 = {}

                for v219, v220 in v202 do
                    t25[v219] = v220
                end

                t25.text = "self"
                t25.endOffset = v202.startOffset + 4
                t25.scopeId = v209
                t25.isWord = true

                if not v190(t25, "parameter", v209, v216) then
                    return nil
                end

                v209 = t21[#t21 - 1 + 1]

                if v209 ~= nil then
                    v209.usageCount = 1

                    local v221 = p44[n14 + 1 + 1]

                    if v221 ~= nil then
                        v221 = v221.startOffset
                    end

                    v207 = p44[v207 - 1 + 1]

                    if v207 ~= nil then
                        v207 = v207.endOffset
                    end

                    if v221 ~= nil and v207 ~= nil then
                        v204 = sliceByOffset(p43, v221, v207)

                        if string.match(v204, "^[%a_][%w_]*$") ~= nil then
                            v209.typeName = v204
                        end
                    end
                end
            end

            v204 = v203 + 1
            v217 = 1
            v207 = 0
            v209 = 0
            v210 = 0
            v212 = true
            v205 = false

            while true do
                if v205 then
                    v204 += 1
                else
                    v205 = true
                end

                v206 = #p44

                if v204 < v206 then
                    if not p47() then
                        return nil
                    end

                    v206 = p44[v204 + 1]

                    if v206.text == "(" then
                        v217 += 1
                    elseif v206.text == ")" then
                        v217 -= 1

                        if v217 == 0 then
                            break
                        end
                    elseif v206.text == "[" then
                        v207 += 1
                    elseif v206.text == "]" then
                        v208 = v207 - 1
                        v207 = math.max(0, v208)
                    elseif v206.text == "{" then
                        v209 += 1
                    elseif v206.text == "}" then
                        v208 = v209 - 1
                        v209 = math.max(0, v208)
                    elseif v206.text == "<" then
                        v210 += 1
                    elseif v206.text == ">" then
                        v208 = v210 - 1
                        v210 = math.max(0, v208)
                    end

                    text = v217 == 1 and v207 == 0 and v209 == 0 and v210 == 0

                    if text then
                        local text = v206.text

                        if text == "," then
                            v212 = true
                        elseif v212 then
                            text = v49

                            if text(v206) then
                                if not v190(v206, "parameter", v206.scopeId, v216, v204) then
                                    return nil
                                end

                                v212 = false
                            end
                        end
                    end

                    continue
                end

                break
            end
        else
            n13 = v216
        end
    end

    return nil
end

local function v222(p53, p54, p55, p56) -- line: 1381
    -- upvalues: v160 (copy)
    local v224

    while true do
        if p55 == nil then
            return nil
        end

        local v225 = p56[p55 + 1].declarations[p53]
        local v226 = v225 == nil
        local v227

        if not v226 then
            v224 = v160(v225, p54)
            v227 = v224 == nil
        end

        if v226 or v227 then
            p55 = p56[p55 + 1].parentId
            continue
        end

        break
    end

    return v224
end

local function v228(p57, p58) -- line: 1397
    -- upvalues: v222 (copy)
    return (v222(p57.text, p57.startOffset, p57.scopeId, p58))
end

local function v229(p59, p60, p61, p62) -- line: 1400
    -- upvalues: v222 (copy)
    local v230 = 0
    local v231 = #p61 - 1
    local v232 = 0

    while v230 <= v231 do
        local v234 = math.floor((v230 + v231) / 2)
        local v235 = p61[v234 + 1]

        if v235.startOffset <= p60 then
            v232 = v235.scopeId
            v230 = v234 + 1
        else
            v231 = v234 - 1
        end
    end

    return (v222(p59, p60, v232, p62))
end

local function v236(p63, p64) -- line: 1416
    local v237 = p63[p64 + 1]

    if v237 ~= nil then
        v237 = v237.text
    end

    if v237 == ":" then
        return true
    end

    if v237 ~= "." then
        return false
    end

    local v238 = p63[p64 - 1 + 1]

    if v238 ~= nil then
        v238 = v238.text
    end

    local v239 = v238 ~= "."

    if not v239 then
        return v239
    end

    local v240 = p63[p64 + 1 + 1]

    if v240 ~= nil then
        v240 = v240.text
    end

    return v240 ~= "."
end

local function v241(p65, p66, p67) -- line: 1442
    local v242 = p66 - 1
    local v243 = p65[v242 + 1]

    if v243 ~= nil then
        v243 = v243.text
    end

    local v244 = false

    if v243 == ":" then
        v244 = true
    elseif v243 == "." then
        local v245 = p65[v242 - 1 + 1]

        if v245 ~= nil then
            v245 = v245.text
        end

        local v246 = v245 ~= "."

        if v246 then
            local v247 = p65[v242 + 1 + 1]

            if v247 ~= nil then
                v247 = v247.text
            end

            v244 = v247 ~= "."
        else
            v244 = v246
        end
    end

    if v244 then
        return true
    end

    local v248 = p65[p66 - 1 + 1]

    if v248 ~= nil then
        v248 = v248.text
    end

    local v249 = p65[p66 + 1 + 1]

    if (if v249 == nil then v249 else v249.text) ~= "=" or v248 ~= "{" and v248 ~= "," or string.sub(p67, v249.startOffset, v249.startOffset) == "~" then
        return false
    end

    return string.sub(p67, v249.endOffset + 1, v249.endOffset + 1) ~= "="
end

local function v252(p68, p69) -- line: 1466
    local v253 = p68[p69 - 1 + 1]

    if v253 ~= nil then
        v253 = v253.text
    end

    local v254 = v253 == "function"

    if not v254 then
        return v254
    end

    local v255 = p68[p69 + 1 + 1]

    if v255 ~= nil then
        v255 = v255.text
    end

    local v256 = v255 ~= "."

    if not v256 then
        return v256
    end

    local v257 = p68[p69 + 1 + 1]

    if v257 ~= nil then
        v257 = v257.text
    end

    return v257 ~= ":"
end

local function v258(p70, p71) -- line: 1488
    local v259 = p70[p71 + 1]

    if v259 ~= nil then
        v259 = v259.text
    end

    if v259 ~= "continue" then
        return false
    end

    local v260 = p70[p71 - 1 + 1]
    local v261 = p70[p71 + 1 + 1]
    local v262 = v260 == nil
        or v260.line < p70[p71 + 1].line
        or v260.text == ";"
        or v260.text == "then"
        or v260.text == "else"
        or v260.text == "do"
    local v263 = v261 == nil or v261.line > p70[p71 + 1].line or v261.text == ";" or v261.text == "end"

    return v262 and v263
end

local t26 = {
    ["return"] = true,
    ["="] = true,
    [","] = true,
    ["("] = true,
    ["["] = true,
    ["{"] = true,
    ["."] = true,
    [":"] = true,
    ["+"] = true,
    ["-"] = true,
    ["*"] = true,
    ["/"] = true,
    ["%"] = true,
    ["^"] = true,
    ["<"] = true,
    [">"] = true,
    ["and"] = true,
    ["or"] = true,
    ["not"] = true,
    ["if"] = true,
    ["then"] = true,
    ["else"] = true
}

local function v264(p72, p73) -- line: 1527
    -- upvalues: t26 (copy)
    local v265 = p72[p73 + 1]
    local line = v265.line
    local v266 = 0
    local v267 = 0
    local v268 = 0
    local v269 = v265
    local v270 = p73 + 1
    local v271 = false

    while true do
        if v271 then
            v270 += 1
        else
            v271 = true
        end

        if not (v270 < #p72) then
            break
        end

        local v272 = p72[v270 + 1]
        local v273 = v266 == 0 and v267 == 0 and v268 == 0

        if v273 and (v272.text == "end" or v272.text == "elseif" or v272.text == "until" or v272.text == ";") then
            break
        end

        local v274

        if v273 then
            if v272.scopeId == v265.scopeId then
                v274 = v272.line > v269.line
            else
                break
            end
        else
            v274 = v273
        end

        local v275

        if v274 then
            local v276 = t26[v269.text] == nil

            v275 = v276 and t26[v272.text] == nil
        else
            v275 = v274
        end

        if v275 then
            break
        end

        v269 = v272

        local v277
        local v278 = v267
        local v279 = v268

        if v272.text == "(" then
            v277 = v266 + 1
        elseif v272.text == ")" then
            v277 = math.max(0, v266 - 1)
        else
            v277 = v266

            if v272.text == "[" then
                v278 = v267 + 1
            elseif v272.text == "]" then
                v278 = math.max(0, v267 - 1)
            elseif v272.text == "{" then
                v279 = v268 + 1
            elseif v272.text == "}" then
                v279 = math.max(0, v268 - 1)
            end
        end

        line = v272.line
        v266 = v277
        v267 = v278
        v268 = v279
    end

    return line
end

local function v283(p74, p75, p76, p77, p78, p79, p80) -- line: 1585
    -- upvalues: ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy), t1 (copy), v19 (copy), v49 (ref), v222 (copy), v241 (copy)
    local t27 = {}
    local t28 = {}
    local t29 = {}
    local n15 = 0
    local v284 = false

    while true do
        if v284 then
            n15 += 1
        else
            v284 = true
        end

        if not (n15 < #p75) then
            return {
                names = t27,
                diagnostics = t28
            }
        end

        if p80() then
            local v285 = p75[n15 + 1]

            if v285.text == "function" then
                local v286 = p75[n15 + 1 + 1]

                if v49(v286) then
                    local v287 = p75[n15 - 1 + 1]

                    if v287 == nil or v287.text ~= "local" and (v287 == nil or v287.text ~= "const" or v287.tokenType ~= "keyword") then
                        local v288 = p75[n15 + 2 + 1]

                        if v288 ~= nil then
                            v288 = v288.text
                        end

                        local v289 = v288 == "."

                        if not v289 then
                            local v290 = p75[n15 + 2 + 1]

                            if v290 ~= nil then
                                v290 = v290.text
                            end

                            v289 = v290 == ":"
                        end

                        if not v289 then
                            t27[v286.text] = true

                            if t29[v286.text] ~= nil then
                                table.insert(t28, (v19(v286, ScriptDiagnosticCode.DUPLICATE_GLOBAL, "Global function '" .. v286.text .. "' is declared more than once.", p79, ScriptDiagnosticSeverity.ERROR)))
                            else
                                t29[v286.text] = v286
                            end
                        end
                    end
                end
            elseif v285.text == "=" then
                local v292 = if v285.startOffset > 0 then string.sub(p74, v285.startOffset, v285.startOffset) else nil
                local v295 = string.sub(p74, v285.endOffset + 1, v285.endOffset + 1)

                if v292 ~= "=" and v292 ~= "~" and v292 ~= "<" and v292 ~= ">" and v295 ~= "=" then
                    local v296 = false
                    local v297 = n15 - 1

                    while true do
                        if v296 then
                            v297 -= 1
                        else
                            v296 = true
                        end

                        if v297 >= 0 then
                            if not p80() then
                                return nil
                            end

                            local v298 = p75[v297 + 1]

                            if v298.line == v285.line then
                                if v298.text == "," then
                                    continue
                                end

                                if v298.isWord then
                                    local v299 = t1[v298.text] ~= nil

                                    if not v299 then
                                        v299 = v298.text == "const" and v298.tokenType == "keyword"
                                    end

                                    if v299 then
                                        break
                                    end

                                    if p78[v298.startOffset] == nil and p77[v298.startOffset] == nil and not v241(p75, v297, p74) and v222(v298.text, v298.startOffset, v298.scopeId, p76) == nil then
                                        t27[v298.text] = true
                                    end

                                    local v300 = p75[v297 - 1 + 1]
                                    local v301 = (if v300 == nil then v300 else v300.line) ~= v298.line

                                    if not v301 then
                                        if v300 ~= nil then
                                            v300 = v300.text
                                        end

                                        v301 = v300 ~= ","
                                    end

                                    if v301 then
                                        break
                                    end

                                    continue
                                end
                            end
                        end

                        break
                    end
                end
            end

            continue
        end

        break
    end

    return nil
end

local function v302(p81, p82, p83, p84) -- line: 1711
    if p83 < math.abs(#p81 - #p82) then
        return p83 + 1
    end

    local v304 = table.create(#p82 + 1)
    local n16 = 0
    local v305 = false

    while true do
        if v305 then
            n16 += 1
        else
            v305 = true
        end

        if n16 <= #p82 then
            v304[n16 + 1] = n16
            continue
        end

        break
    end

    local n17 = 1
    local v306 = false

    while true do
        if v306 then
            n17 += 1
        else
            v306 = true
        end

        if not (n17 <= #p81) then
            return v304[#p82 + 1]
        end

        if p84() then
            local v307 = table.create(#p82 + 1)

            v307[1] = n17

            local v308 = string.sub(p81, n17, n17)
            local v309 = n17
            local n18 = 1
            local v310 = false

            while true do
                if v310 then
                    n18 += 1
                else
                    v310 = true
                end

                if not (n18 <= #p82) then
                    break
                end

                local v311 = if v308 == string.sub(p82, n18, n18) then 0 else 1
                local v315 = math.min(v307[n18 - 1 + 1] + 1, v304[n18 + 1] + 1, v304[n18 - 1 + 1] + v311)

                v307[n18 + 1] = v315
                v309 = math.min(v309, v315)
            end

            if p83 < v309 then
                return p83 + 1
            end

            v304 = v307
            continue
        end

        break
    end

    return nil
end

local function v316(p85, p86, p87) -- line: 1776
    -- upvalues: v302 (copy)
    local v317 = string.lower(p85)
    local v318 = string.sub(v317, 1, 1)
    local n19 = 3
    local v319

    for v320 in p86 do
        if not p87() then
            return nil
        end

        local v321 = string.lower(v320)

        if string.sub(v321, 1, 1) == v318 then
            local v322 = v302(v317, v321, 2, p87)

            if v322 == nil then
                return nil
            end

            if v322 < n19 then
                n19 = v322
                v319 = v320
            end
        end
    end

    return v319
end

local function v323(p88, p89, p90, p91, p92, p93, p94, p95) -- line: 1800
    -- upvalues: ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy), sliceByOffset (copy), getScriptLanguageCompletions (copy), hasScriptLanguageType (copy), v19 (copy), v49 (ref), v222 (copy), v316 (copy)
    local t30 = {}
    local signatures = p93.signatures
    local t31 = {}
    local n20 = 2
    local v324 = false

    while true do
        if v324 then
            n20 += 1
        else
            v324 = true
        end

        if n20 < #p89 then
            if not p95() then
                return nil
            end

            local v325 = p89[n20 - 2 + 1]
            local v326 = p89[n20 - 1 + 1]
            local v327 = p89[n20 + 1]

            if v325.isWord and (v326.text == "." or v326.text == ":") and v327.isWord then
                local v328 = p89[n20 + 1 + 1]

                if v328 ~= nil then
                    v328 = v328.text
                end

                local v329 = v328 == "="

                if v329 then
                    local v330 = p89[n20 + 2 + 1]

                    if v330 ~= nil then
                        v330 = v330.text
                    end

                    v329 = v330 ~= "="
                end

                local v331 = p89[n20 - 3 + 1]

                if v331 ~= nil then
                    v331 = v331.text
                end

                if v331 == "function" or v329 then
                    t31[v325.text .. "." .. v327.text] = true
                end
            end

            continue
        end

        break
    end

    local t32 = {}
    local n21 = 0
    local n22 = 0
    local v332 = false

    while true do
        if v332 then
            n22 += 1
        else
            v332 = true
        end

        if n22 < #p89 then
            if not p95() then
                return nil
            end

            local v333 = p89[n22 + 1]

            if v333.tokenType ~= "string" then
                if v333.text == "{" then
                    n21 += 1

                    local v335 = p89[n22 - 2 + 1]
                    local v336 = p89[n22 - 1 + 1]

                    if v336 ~= nil then
                        v336 = v336.text
                    end

                    local v337 = v336 == "="

                    if v337 then
                        local v338 = v49(v335)

                        if v338 then
                            local v339 = p89[n22 - 3 + 1]

                            v338 = v339 ~= nil and (v339.text == "local" or v339 ~= nil and v339.text == "const" and v339.tokenType == "keyword")
                        end

                        v337 = v338
                    end

                    if v337 then
                        table.insert(t32, {
                            name = v335.text,
                            braceDepth = n21
                        })
                    end
                elseif v333.text == "}" then
                    local v340 = t32[#t32 - 1 + 1]

                    if v340 ~= nil then
                        v340 = v340.braceDepth
                    end

                    if v340 == n21 then
                        t32[#t32] = nil
                    end

                    n21 = math.max(0, n21 - 1)
                else
                    local v342 = t32[#t32 - 1 + 1]
                    local v343 = p89[n22 - 1 + 1]

                    if v343 ~= nil then
                        v343 = v343.text
                    end

                    local v344 = p89[n22 + 1 + 1]
                    local v345 = (if v342 == nil then v342 else v342.braceDepth) == n21
                    local v346

                    if v345 then
                        local v347 = false

                        if v343 == "{" or v343 == "," or v343 == ";" then
                            v347 = v49(v333)
                        end

                        if v347 then
                            local v349 = (if v344 == nil then v344 else v344.text) == "="

                            if v349 then
                                local v350 = v344.untrackedPrefix ~= "~"

                                if v350 then
                                    local v351 = p89[n22 + 2 + 1]

                                    if v351 ~= nil then
                                        v351 = v351.text
                                    end

                                    v346 = v351 ~= "="
                                else
                                    v346 = v350
                                end
                            else
                                v346 = v349
                            end
                        else
                            v346 = v347
                        end
                    else
                        v346 = v345
                    end

                    if v346 then
                        t31[v342.name .. "." .. v333.text] = true
                    end
                end
            end

            continue
        end

        break
    end

    local v352 = false
    local n23 = 2

    while true do
        if v352 then
            n23 += 1
        else
            v352 = true
        end

        if not (n23 < #p89) then
            return t30
        end

        if p95() then
            local v353 = p89[n23 + 1]
            local v354 = p89[n23 - 1 + 1]
            local v355 = p89[n23 - 2 + 1]

            if v353.isWord and (v354.text == "." or v354.text == ":") and v355.isWord and p92[v355.startOffset] == nil and p92[v353.startOffset] == nil then
                local v356 = p89[n23 - 3 + 1]

                if v356 ~= nil then
                    v356 = v356.text
                end

                if v356 ~= "function" then
                    local v357 = n23 - 2

                    while v357 >= 2 and (p89[v357 - 1 + 1].text == "." or p89[v357 - 1 + 1].text == ":") and p89[v357 - 2 + 1].isWord do
                        v357 -= 2
                    end

                    local startOffset = p89[v357 + 1].startOffset
                    local v358 = sliceByOffset(p88, startOffset, v355.endOffset)
                    local v359 = p93.getMemberAccessRestriction(startOffset, v358, v353.text)

                    if v359 ~= nil then
                        local declaringType = v359.declaringType

                        if declaringType == nil then
                            declaringType = v355.text
                        end

                        table.insert(t30, (v19(v353, ScriptDiagnosticCode.INACCESSIBLE_MEMBER, "Member '" .. v353.text .. "' has " .. v359.visibility .. " visibility in '" .. declaringType .. "' and cannot be accessed here.", p94, ScriptDiagnosticSeverity.ERROR)))
                    else
                        local v360 = p93.getExpressionMembers(v355.startOffset, v355.text)
                        local v361 = p93.inferVariableType(v355.startOffset, v355.text)

                        if v360 ~= nil or v361 ~= nil or v222(v355.text, v355.startOffset, v355.scopeId, p90) == nil then
                            local v362 = if v360 == nil then v360 else v360.typeName

                            if v362 == nil then
                                v362 = if v361 ~= nil then v361 elseif p91[v355.text] ~= nil then v355.text else nil
                            end

                            local v363 = if v360 == nil then v360 else v360.instance

                            if v363 == nil then
                                v363 = v361 ~= nil
                            end

                            if v362 ~= nil and (v360 ~= nil or hasScriptLanguageType(v362, v363)) then
                                local v364 = if v360 == nil then v360 else v360.items

                                if v364 == nil then
                                    v364 = getScriptLanguageCompletions(v362, v363)
                                end

                                local t34 = {}
                                local v365 = #t34

                                table.move(v364, 1, #v364, v365 + 1, t34)

                                local v366

                                for v367, v368 in t34 do
                                    local _ = v367 - 1

                                    if v368.label == v353.text == true then
                                        v366 = v368
                                        break
                                    end

                                    v366 = nil
                                end

                                local v369 = v355.text .. "." .. v353.text
                                local v370 = signatures[v369] ~= nil
                                local v371

                                if v370 then
                                    v371 = v370
                                else
                                    local v372 = t31[v369] ~= nil

                                    v371 = v372 and (if v360 == nil then v360 else v360.exact) ~= true
                                end

                                if not v371 then
                                    if v366 ~= nil then
                                        if v366.kind == "Method" then
                                            local v377 = p89[n23 + 1 + 1]

                                            if v377 ~= nil and v377.text == "(" and v377.untrackedPrefix == nil then
                                                local v378 = if v363 then ":" else "."

                                                if v354.text ~= v378 then
                                                    table.insert(t30, (v19(v354, ScriptDiagnosticCode.UNKNOWN_MEMBER, (if v363 then "Instance" else "Static") .. " method '" .. v362 .. "." .. v353.text .. "' must be called with '" .. v378 .. "' instead of '" .. v354.text .. "'.", p94, ScriptDiagnosticSeverity.ERROR)))
                                                end
                                            end
                                        end
                                    else
                                        local t35 = {}

                                        for _, v373 in v364 do
                                            t35[v373.label] = true
                                        end

                                        local v374 = v316(v353.text, t35, p95)

                                        if not p95() then
                                            return nil
                                        end

                                        local v375 = if v374 == nil then "" else " Did you mean '" .. v374 .. "'?"

                                        table.insert(t30, (v19(v353, ScriptDiagnosticCode.UNKNOWN_MEMBER, "Property '" .. v353.text .. "' does not exist on '" .. v362 .. "'." .. v375, p94, ScriptDiagnosticSeverity.ERROR)))
                                    end
                                end
                            end
                        end
                    end
                end
            end

            continue
        end

        break
    end

    return nil
end

local function v382(p96, p97, p98, p99, p100) -- line: 2099
    -- upvalues: ScriptDiagnosticCode (copy), sliceByOffset (copy), v19 (copy)
    local t36 = {}
    local signatures = p98.signatures
    local n24 = 0
    local v383 = false

    while true do
        if v383 then
            n24 += 1
        else
            v383 = true
        end

        if n24 < #p97 then
            if not p100() then
                return nil
            end

            local v384 = p97[n24 + 1]

            if v384.isWord then
                local v385 = n24 - 1
                local v386 = p97[v385 + 1]

                if v386 ~= nil then
                    v386 = v386.text
                end

                local v387 = false

                if v386 == ":" then
                    v387 = true
                elseif v386 == "." then
                    local v388 = p97[v385 - 1 + 1]

                    if v388 ~= nil then
                        v388 = v388.text
                    end

                    local v389 = v388 ~= "."

                    if v389 then
                        local v390 = p97[v385 + 1 + 1]

                        if v390 ~= nil then
                            v390 = v390.text
                        end

                        v387 = v390 ~= "."
                    else
                        v387 = v389
                    end
                end

                if not v387 then
                    local v391 = p97[n24 - 1 + 1]

                    if v391 ~= nil then
                        v391 = v391.text
                    end

                    local v392 = v391 == "function"

                    if not v392 then
                        local v393 = p97[n24 + 1 + 1]

                        v392 = v393 ~= nil and v393.text == "(" and v393.untrackedPrefix == nil
                    end

                    if not v392 then
                        local v394 = signatures[v384.text]

                        if v394 ~= nil then
                            v394 = v394.deprecated
                        end

                        if v394 ~= nil then
                            local v395 = if v394 == true then "" else " " .. v394

                            table.insert(t36, (v19(v384, ScriptDiagnosticCode.DEPRECATED_SYMBOL, "'" .. v384.text .. "' is deprecated." .. v395, p99)))
                        end
                    end
                end
            end

            continue
        end

        break
    end

    local n25 = 2
    local v397 = false

    while true do
        if v397 then
            n25 += 1
        else
            v397 = true
        end

        if not (n25 < #p97) then
            return t36
        end

        if p100() then
            local v398 = p97[n25 + 1]
            local v399 = p97[n25 - 1 + 1]

            if v398.isWord and (v399.text == "." or v399.text == ":") then
                local v400 = p97[n25 + 1 + 1]
                local v401 = v400 ~= nil and v400.text == "(" and v400.untrackedPrefix == nil

                if not v401 then
                    local v402 = p97[n25 + 1 + 1]

                    if v402 ~= nil then
                        v402 = v402.text
                    end

                    v401 = v402 == "="
                end

                if not v401 then
                    local v403 = n25 - 2

                    while v403 >= 2 and (p97[v403 - 1 + 1].text == "." or p97[v403 - 1 + 1].text == ":") and p97[v403 - 2 + 1].isWord do
                        v403 -= 2
                    end

                    local v404 = sliceByOffset(p96, p97[v403 + 1].startOffset, p97[n25 - 2 + 1].endOffset)
                    local v405 = p98.getExpressionMembers(p97[v403 + 1].startOffset, v404)
                    local v406

                    if v405 ~= nil then
                        for v407, v408 in v405.items do
                            local _ = v407 - 1

                            if v408.label == v398.text == true then
                                v406 = v408
                                break
                            end

                            v406 = nil
                        end
                    else
                        v406 = v405
                    end

                    if (if v406 == nil then v406 else v406.deprecated) ~= nil then
                        local v409 = if v406.deprecated == true then "" else " " .. v406.deprecated
                        local DEPRECATED_SYMBOL = ScriptDiagnosticCode.DEPRECATED_SYMBOL

                        if v405 ~= nil then
                            v405 = v405.typeName
                        end

                        if v405 == nil then
                            v405 = p97[n25 - 2 + 1].text
                        end

                        table.insert(t36, (v19(v398, DEPRECATED_SYMBOL, "'" .. v405 .. "." .. v398.text .. "' is deprecated." .. v409, p99)))
                    end
                end
            end

            continue
        end

        break
    end

    return nil
end

local function v411(p101, p102) -- line: 2224
    local v412 = p101[p102 + 1]

    if v412 == nil or v412.text ~= "(" or v412.untrackedPrefix ~= nil then
        return nil
    end

    local v413 = p102 - 1
    local v414 = p101[v413 + 1]

    if v414 ~= nil then
        v414 = v414.isWord
    end

    if not v414 then
        return nil
    end

    local v415 = p101[v413 + 1].text
    local v416 = v415

    while v413 >= 2 and (p101[v413 - 1 + 1].text == "." or p101[v413 - 1 + 1].text == ":") and p101[v413 - 2 + 1].isWord do
        local text = p101[v413 - 1 + 1].text

        v413 -= 2
        v415 = p101[v413 + 1].text .. "." .. v415
        v416 = p101[v413 + 1].text .. text .. v416
    end

    local t37 = {
        path = v415,
        expression = v416
    }
    local v417 = p101[p102 - 2 + 1]

    if v417 ~= nil then
        v417 = v417.text
    end

    t37.usesColon = v417 == ":"
    t37.startIndex = v413

    return t37
end

local function v418(p103, p104) -- line: 2258
    local t38 = {}
    local t39 = {}
    local n26 = 0
    local v419 = false

    while true do
        if v419 then
            n26 += 1
        else
            v419 = true
        end

        if not (n26 < #p103) then
            return t39
        end

        if not p104() then
            break
        end

        if p103[n26 + 1].text == "(" then
            table.insert(t38, n26)
        elseif p103[n26 + 1].text == ")" then
            local v420 = #t38
            local v421 = t38[v420]

            t38[v420] = nil

            if v421 ~= nil then
                t39[v421] = n26
            end
        end
    end

    return nil
end

local function v422(p105, p106, p107) -- line: 2295
    local t40 = {}
    local v423 = p106 + 1
    local scopeId = p105[p106 + 1].scopeId
    local n27 = 0
    local n28 = 0
    local n29 = 0
    local v424 = false
    local v425 = v423
    local v426 = false

    while true do
        if v426 then
            v425 += 1
        else
            v426 = true
        end

        local v427 = false
        local v428 = false
        local v429 = false
        local v430 = false
        local v431 = false
        local v432 = false
        local v433 = false
        local v434 = false
        local v435 = false
        local v436 = false
        local v437 = false

        if v425 < p107 then
            v427 = true
        else
            v437 = true
        end

        local v438, text

        if v427 then
            v438 = p105[v425 + 1]
            text = v438.text

            if text == "(" then
                v429 = true
            else
                v428 = true
            end
        end

        v427 = false

        if v428 then
            if text == ")" then
                v430 = true
            else
                v427 = true
            end
        end

        v428 = false

        if v427 then
            if text == "[" then
                v431 = true
            else
                v428 = true
            end
        end

        v427 = false

        if v428 then
            if text == "]" then
                v432 = true
            else
                v427 = true
            end
        end

        v428 = false

        if v427 then
            if text == "{" then
                v433 = true
            else
                v428 = true
            end
        end

        v427 = false

        if v428 then
            if text == "}" then
                v434 = true
            else
                v427 = true
            end
        end

        v428 = false

        if v427 then
            if v438.isWord then
                v428 = true
            else
                v435 = true
            end
        end

        v427 = false

        if v428 then
            if text == "function" then
                v427 = true
            else
                v435 = true
            end
        end

        v428 = false

        local v439, v440, v441, v442, v443

        if v435 then
            if text == "," then
                v428 = true
            else
                v443 = v423
                v439 = n27
                v440 = n28
                v441 = n29
                v442 = v424
                v437 = false
            end
        end

        v435 = false

        if v428 then
            if n27 == 0 then
                v435 = true
            else
                v443 = v423
                v439 = n27
                v440 = n28
                v441 = n29
                v442 = v424
                v437 = false
            end
        end

        v428 = false

        if v435 then
            if n28 == 0 then
                v428 = true
            else
                v443 = v423
                v439 = n27
                v440 = n28
                v441 = n29
                v442 = v424
                v437 = false
            end
        end

        v435 = false

        if v428 then
            if n29 == 0 then
                v435 = true
            else
                v443 = v423
                v439 = n27
                v440 = n28
                v441 = n29
                v442 = v424
                v437 = false
            end
        end

        v428 = false

        if v435 then
            if v424 then
                v428 = true
            else
                v436 = true
            end
        end

        v435 = false

        if v428 then
            if v438.scopeId == scopeId then
                v436 = true
            else
                v443 = v423
                v439 = n27
                v440 = n28
                v441 = n29
                v442 = v424
                v437 = false
            end
        end

        v428 = false

        if v436 then
            if v423 < v425 then
                v428 = true
            else
                v435 = true
            end
        end

        if v428 then
            local t41 = {
                firstIndex = v423,
                lastIndex = v425 - 1
            }

            v435 = true
            table.insert(t40, t41)
        end

        if v435 then
            v443 = v425 + 1
            v439 = n27
            v440 = n28
            v441 = n29
            v442 = false
            v437 = false
        end

        if v427 then
            v443 = v423
            v439 = n27
            v440 = n28
            v441 = n29
            v442 = true
            v437 = false
        end

        if v434 then
            v443 = v423
            v439 = n27
            v440 = n28
            v441 = n29 - 1
            v442 = v424
            v437 = false
        end

        if v433 then
            v443 = v423
            v439 = n27
            v440 = n28
            v441 = n29 + 1
            v442 = v424
            v437 = false
        end

        if v432 then
            v443 = v423
            v439 = n27
            v440 = n28 - 1
            v441 = n29
            v442 = v424
            v437 = false
        end

        if v431 then
            v443 = v423
            v439 = n27
            v440 = n28 + 1
            v441 = n29
            v442 = v424
            v437 = false
        end

        if v430 then
            v443 = v423
            v439 = n27 - 1
            v440 = n28
            v441 = n29
            v442 = v424
            v437 = false
        end

        if v429 then
            v443 = v423
            v439 = n27 + 1
            v440 = n28
            v441 = n29
            v442 = v424
            v437 = false
        end

        if v437 then
            break
        end

        v424 = v442
        v423 = v443
        n27 = v439
        n28 = v440
        n29 = v441
    end

    if v423 < p107 then
        table.insert(t40, {
            firstIndex = v423,
            lastIndex = p107 - 1
        })
    end

    return t40
end

local function v444(p108) -- line: 2353
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy)
    return if p108 ~= nil and not (#splitScriptAnnotationTypeTopLevel(p108, "|") > 1) then string.gsub(p108, "^%s*(.-)%s*$", "%1") else nil
end

local function v445(p109, p110, p111) -- line: 2359
    -- upvalues: getScriptInlineAsAnnotation (copy), sliceByOffset (copy)
    local v446 = p110[p111 + 1]

    if v446 ~= nil then
        v446 = v446.endOffset
    end

    if v446 ~= nil then
        local v447 = p110[p111 + 1 + 1]

        if v447 ~= nil then
            v447 = v447.startOffset
        end

        if v447 == nil then
            v447 = #p109
        end

        local v448 = sliceByOffset(p109, v446, v447)
        local v449 = string.find(v448, "\n", 1, true)

        if v449 ~= nil then
            v448 = string.sub(v448, 1, v449 - 1)
        end

        local v451 = getScriptInlineAsAnnotation(v448)

        if v451 ~= nil and string.gsub(sliceByOffset(v448, v451.endOffset), "^%s*(.-)%s*$", "%1") == "" then
            return v451.typeName
        end
    end

    return nil
end

local function v452(p112, p113, p114, p115, _) -- line: 2388
    -- upvalues: getAvailableScriptFunctionSignature (copy)
    local v453, v454 = string.match(p114.path, "^([%a_][%w_]*)%.(.+)$")

    if v453 == nil or v454 == nil then
        return nil
    end

    local v455 = p115.inferVariableType(p113[p114.startIndex + 1].startOffset, v453)

    return if v455 ~= nil then getAvailableScriptFunctionSignature(p112, v455 .. "." .. v454, true) else nil
end

local function v456(p117, p118, p119, p120, p121) -- line: 2396
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy), getAvailableScriptFunctionSignature (copy), getImplicitReceiverCallSignature (copy), v452 (copy)
    local v457 = p120.signatures[p119.path]

    if p119.usesColon then
        v457 = getImplicitReceiverCallSignature(v457)
    end

    v457 = v457 or p120.getCallSignature(p118[p119.startIndex + 1].startOffset, p119.expression) or v452(p117, p118, p119, p120, p121) or getAvailableScriptFunctionSignature(p117, p119.path)

    if v457 ~= nil then
        v457 = v457.returnType
    end

    return if v457 ~= nil and not (#splitScriptAnnotationTypeTopLevel(v457, "|") > 1) then string.gsub(v457, "^%s*(.-)%s*$", "%1") else nil
end

local function v458(p122, p123, p124, p125) -- line: 2408
    local text = p122[p124 + 1].text

    if text == "(" then
        local v459 = p123[p124]

        return if v459 ~= nil and v459 <= p125 then v459 else nil
    end

    local v460 = if text == "[" then "]" else "}"
    local n30 = 0
    local v461 = p124
    local v462 = false

    while true do
        if v462 then
            v461 += 1
        else
            v462 = true
        end

        if not (v461 <= p125) then
            return nil
        end

        local text2 = p122[v461 + 1].text
        local v463

        if text2 == text then
            v463 = n30 + 1
        elseif text2 == v460 then
            local v464 = n30 - 1

            if v464 == 0 then
                break
            else
                v463 = v464
            end
        else
            v463 = n30
        end

        n30 = v463
    end

    return v461
end

local function v465(p126, p127, p128, p129) -- line: 2449
    -- upvalues: t1 (copy), v458 (copy)
    local v466 = p126[p128 + 1]
    local v467 = p128 + 1
    local v468

    if v466.text == "(" or v466.text == "{" then
        local v469 = v458(p126, p127, p128, p129)

        if v469 == nil then
            return false
        end

        v468 = v469 + 1
    else
        local v470 = false

        if v466.isWord then
            if t1[v466.text] ~= nil or v466.text == "const" and v466.tokenType == "keyword" then
            else
                v468 = v467
                v470 = true
            end
        end

        if not v470 then
            if v466.tokenType ~= "string" then
                return false
            end

            v468 = v467
        end
    end

    while true do
        if not (v468 <= p129) then
            return true
        end

        local v471 = p126[v468 + 1]

        if v471.untrackedPrefix == nil then
            if v471.text == "." or v471.text == ":" then
                local v472 = p126[v468 + 1 + 1]

                if p129 < v468 + 1 or not v472.isWord or v472.untrackedPrefix ~= nil then
                    return false
                end

                v468 += 2
            elseif v471.text == "(" or v471.text == "[" or v471.text == "{" then
                local v473 = v458(p126, p127, v468, p129)

                if v473 == nil then
                    return false
                end

                v468 = v473 + 1
            else
                if v471.tokenType ~= "string" then
                    return false
                end

                v468 += 1
            end

            continue
        end

        break
    end

    return false
end

local v474

v474 = function(p130, p131, p132, p133, p134, p135, p136, p137) -- line: 2488
    -- upvalues: v474 (ref), splitScriptAnnotationTypeTopLevel (copy), getScriptLanguageMember (copy), v411 (copy), v445 (copy), v456 (copy), v465 (copy)
    local v475 = if p136 == nil then 0 else p136

    if v475 > 8 or p134 < p133 then
        return nil
    end

    local v476 = v445(p130, p131, p134)

    if v476 ~= nil then
        return v476
    end

    local v477 = p131[p133 + 1]

    if v477.untrackedPrefix ~= nil and string.sub(v477.untrackedPrefix, -1) == "#" and v465(p131, p132, p133, p134) then
        return "number"
    end

    if p133 == p134 then
        if v477.tokenType == "string" then
            return "string"
        end

        if v477.tokenType == "number" then
            return "number"
        end

        if v477.text == "true" or v477.text == "false" then
            return "boolean"
        end

        if v477.text == "nil" then
            return "nil"
        end

        if v477.isWord then
            return p135.inferVariableType(v477.startOffset, v477.text)
        end
    end

    if p134 == p133 + 2 and v477.isWord and (p131[p133 + 1 + 1].text == "." or p131[p133 + 1 + 1].text == ":") and p131[p134 + 1].isWord then
        local v478 = p135.inferVariableType(v477.startOffset, v477.text)
        local v480 = getScriptLanguageMember(if v478 == nil then v477.text else v478, p131[p134 + 1].text, v478 ~= nil)

        if v480 ~= nil then
            v480 = v480.type
        end

        return if v480 ~= nil and not (#splitScriptAnnotationTypeTopLevel(v480, "|") > 1) then string.gsub(v480, "^%s*(.-)%s*$", "%1") else nil
    end

    if v477.text == "(" and p132[p133] == p134 then
        return v474(p130, p131, p132, p133 + 1, p134 - 1, p135, v475 + 1, p137)
    end

    local v481 = false
    local v482 = p133 + 1

    while true do
        if v481 then
            v482 += 1
        else
            v481 = true
        end

        if v482 <= p134 then
            if p131[v482 + 1].text ~= "(" then
                continue
            end

            local v483 = v411(p131, v482)

            if (if v483 == nil then v483 else v483.startIndex) ~= p133 or p132[v482] ~= p134 then
                break
            end

            return (v456(p130, p131, v483, p135, p137))
        end

        break
    end

    return nil
end

local v484

v484 = function(p138, p139, p140, p141, p142) -- line: 2577
    -- upvalues: v484 (ref)
    local v485 = if p142 == nil then 0 else p142

    if v485 > 8 or p141 < p140 then
        return nil
    end

    local v486 = p138[p140 + 1]

    if not (v486.untrackedPrefix ~= nil and string.sub(v486.untrackedPrefix, -1) == "#") then
        if p140 == p141 then
            if v486.tokenType == "string" then
                local v488 = string.sub(v486.text, 1, 1)

                if (v488 == "\"" or v488 == "'" or v488 == "`") and string.sub(v486.text, -1) == v488 and string.find(v486.text, "\\", 1, true) == nil and (v488 ~= "`" or string.find(v486.text, "{", 1, true) == nil) then
                    return (string.sub(v486.text, 2, -2))
                end
            end

            if v486.tokenType == "number" then
                return (tonumber((string.gsub(v486.text, "_", ""))))
            end

            if v486.text == "true" then
                return true
            end

            if v486.text == "false" then
                return false
            end
        end

        if v486.text == "(" and p139[p140] == p141 then
            return v484(p138, p139, p140 + 1, p141 - 1, v485 + 1)
        end
    end

    return nil
end

local t43 = {
    ["+"] = true,
    ["-"] = true,
    ["*"] = true,
    ["/"] = true,
    ["//"] = true,
    ["%"] = true,
    ["^"] = true,
    [".."] = true,
    ["=="] = true,
    ["~="] = true,
    ["<"] = true,
    [">"] = true,
    ["<="] = true,
    [">="] = true
}
local t44 = {
    ["+"] = true,
    ["-"] = true
}
local t45 = {
    ["="] = true,
    [","] = true,
    [";"] = true,
    ["and"] = true,
    ["or"] = true,
    ["then"] = true,
    ["do"] = true,
    ["return"] = true
}

local function v490(p143, p144, p145) -- line: 2647
    -- upvalues: t43 (copy), t45 (copy)
    local v491 = p143[p144 + 1]
    local v492 = p144 + p145
    local v493, v494
    local n31 = 0

    while v492 >= 0 do
        local text, v495, v496

        if v492 < #p143 then
            local v497 = p143[v492 + 1]

            if v497.line == v491.line then
                text = v497.text
                v495 = text == ")" or text == "]" or text == "}"
                v496 = false
            else
                v496 = true
            end
        else
            v496 = true
        end

        if v496 then
            break
        end

        local v498 = text == "(" or text == "[" or text == "{"
        local v499, v500

        if p145 == -1 then
            if v495 then
                v499 = n31 + 1
                v500 = false
            elseif v498 then
                if n31 == 0 then
                    v500 = true
                else
                    v499 = n31 - 1
                    v500 = false
                end
            else
                v499 = n31
                v500 = false
            end
        elseif v498 then
            v499 = n31 + 1
            v500 = false
        elseif v495 then
            if n31 == 0 then
                v500 = true
            else
                v499 = n31 - 1
                v500 = false
            end
        else
            v499 = n31
            v500 = false
        end

        if v500 or v499 == 0 and (t45[text] ~= nil or t43[text] ~= nil) then
            break
        end

        n31 = v499
        v493 = if v493 ~= nil then math.min(v493, v492) else v492
        v494 = if v494 ~= nil then math.max(v494, v492) else v492
        v492 += p145
    end

    return if v493 ~= nil and v494 ~= nil then {
        firstIndex = v493,
        lastIndex = v494
    } else nil
end

local v501

local function v502(p146, p147, p148) -- line: 2693
    -- upvalues: v501 (ref)
    local v503 = v501(p147)
    local v504 = v501(p148)

    if v503 == "number" and v504 == "number" then
        return "number"
    end

    if v503 == "vector2" and v504 == "vector2" then
        return "Vector2"
    end

    if v503 == "vector3" and v504 == "vector3" then
        return "Vector3"
    end

    return if (p146 == "+" or p146 == "-") and v503 == "cframe" and v504 == "vector3" then "CFrame" else nil
end

local function v505(p149, p150, p151, p152, p153, p154) -- line: 2710
    -- upvalues: v474 (ref), ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy), getScriptAnnotationOperatorReturnType (copy), isScriptCustomTableType (copy), v19 (copy), t43 (copy), t44 (copy), v490 (copy), v502 (copy)
    local t46 = {}
    local n32 = 0
    local v506 = false

    repeat
        if v506 then
            n32 += 1
        else
            v506 = true
        end

        if not (n32 < #p150) then
            return t46
        end

        local v507 = false
        local v508 = false
        local v509 = false
        local v510 = false
        local v511 = false

        if p154() then
            v507 = true
        else
            v511 = true
        end

        local v512

        if v507 then
            v512 = p150[n32 + 1]

            if t43[v512.text] ~= nil then
                v508 = true
            else
                v511 = false
            end
        end

        v507 = false

        if v508 then
            if v512.untrackedPrefix ~= nil then
                v507 = true
            else
                v509 = true
            end
        end

        v508 = false

        if v507 then
            if string.find(v512.untrackedPrefix, "[%*/%%%^]") ~= nil then
                v511 = false
            else
                v509 = true
            end
        end

        v507 = false

        local v513, v514

        if v509 then
            v513 = v490(p150, n32, -1)
            v514 = v490(p150, n32, 1)

            if v513 ~= nil then
                v507 = true
            else
                v511 = false
            end
        end

        v509 = false

        if v507 then
            if v514 ~= nil then
                v509 = true
            else
                v511 = false
            end
        end

        v507 = false

        local v515, v516

        if v509 then
            v515 = v474(p149, p150, p151, v513.firstIndex, v513.lastIndex, p152, 0, p153.autocompleteWorkspace)
            v516 = v474(p149, p150, p151, v514.firstIndex, v514.lastIndex, p152, 0, p153.autocompleteWorkspace)

            if v515 ~= nil then
                v507 = true
            else
                v511 = false
            end
        end

        v509 = false

        if v507 then
            if v516 ~= nil then
                v509 = true
            else
                v511 = false
            end
        end

        v507 = false

        local v517

        if v509 then
            local v518 = getScriptAnnotationOperatorReturnType(p149, v515, v512.text, v516, p153.autocompleteWorkspace)

            if v518 ~= nil then
                v517 = v518
                v508 = true
            else
                v507 = true
            end
        end

        v509 = false

        if v507 then
            v517 = getScriptAnnotationOperatorReturnType(p149, v516, v512.text, v515, p153.autocompleteWorkspace)
            v508 = true
        end

        v507 = false

        if v508 then
            if v517 ~= nil then
                v511 = false
            else
                v507 = true
            end
        end

        v508 = false

        if v507 then
            if v502(v512.text, v515, v516) ~= nil then
                v511 = false
            else
                v508 = true
            end
        end

        v507 = false

        local v519

        if v508 then
            local v520 = isScriptCustomTableType(p149, v515, p153.autocompleteWorkspace)

            if v520 then
                v519 = v520
                v509 = true
            else
                v507 = true
            end
        end

        v508 = false

        if v507 then
            v519 = isScriptCustomTableType(p149, v516, p153.autocompleteWorkspace)
            v509 = true
        end

        v507 = false

        local v521

        if v509 then
            local v522 = not v519

            if v522 then
                v507 = true
            else
                v521 = v522
                v508 = true
            end
        end

        v509 = false

        if v507 then
            if t44[v512.text] ~= nil then
                v509 = true
            else
                v510 = true
            end
        end

        v507 = false

        local v523

        if v509 then
            v523 = true
            v507 = true
        end

        if v510 then
            v523 = false
            v507 = true
        end

        if v507 then
            v521 = not v523
            v508 = true
        end

        v507 = false

        if v508 then
            if v521 then
                v511 = false
            else
                v507 = true
            end
        end

        if v507 then
            local v524 = v19(v512, ScriptDiagnosticCode.OPERATOR_TYPE_MISMATCH, "Operator '" .. v512.text .. "' cannot be used with " .. v515 .. " and " .. v516 .. ".", p153, ScriptDiagnosticSeverity.ERROR)

            v511 = false
            table.insert(t46, v524)
        end
    until v511

    return nil
end

v501 = function(p155) -- line: 2770
    local v525 = string.gsub(p155, "^%s*(.-)%s*$", "%1")
    local lower = string.lower

    if v525 == "bool" then
        v525 = "boolean"
    end

    return lower(v525)
end

local function v526(p156, p157, p158) -- line: 2774
    -- upvalues: resolveScriptAnnotationType (copy)
    local v527 = resolveScriptAnnotationType(p156, p157)

    if p158.autocompleteWorkspace == nil then
        return v527
    end

    local n33 = 0
    local v528 = false

    while true do
        if v528 then
            n33 += 1
        else
            v528 = true
        end

        if n33 < 4 then
            local v529 = v527

            for _, v530 in p158.autocompleteWorkspace.scripts do
                v529 = resolveScriptAnnotationType(v530, v529)
            end

            if v529 == v527 then
                v527 = v529
                break
            end

            v527 = v529
            continue
        end

        break
    end

    return v527
end

local function v531(p159, p160, p161) -- line: 2802
    -- upvalues: getScriptAnnotationEnumValues (copy), v526 (copy)
    local t47 = {}
    local v532 = v526(p159, p160, p161)

    local function v533(p162) -- line: 2805
        -- upvalues: p160 (copy), t47 (copy), v532 (copy), getScriptAnnotationEnumValues (copy)
        for _, v534 in { p160, v532 } do
            local v535 = getScriptAnnotationEnumValues(p162, v534)

            if v535 ~= nil then
                for v536 in v535 do
                    t47[v536] = true
                end
            end
        end
    end

    v533(p159)

    if p161.autocompleteWorkspace ~= nil then
        for _, v537 in p161.autocompleteWorkspace.scripts do
            v533(v537)
        end
    end

    return if next(t47) ~= nil then t47 else nil
end

local function v538(p163, p164, p165, p166, p167, p168) -- line: 2823
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy), getArrayElementType (copy), isScriptCustomTableType (copy), isScriptEnumLiteral (copy), v501 (ref), v526 (copy), v531 (copy)
    local v539 = v501(p165)
    local v540 = v526(p163, p164, p167)
    local v541 = v539 == "nil"

    if v541 then
        if p166 then
            v541 = p166
        else
            local v542 = splitScriptAnnotationTypeTopLevel(v540, "|")

            local function v543(p169) -- line: 2831
                return string.sub(string.gsub(p169, "^%s*(.-)%s*$", "%1"), -1) == "?"
            end

            v541 = false

            for v545, v546 in v542 do
                local _ = v545 - 1

                if string.sub(string.gsub(v546, "^%s*(.-)%s*$", "%1"), -1) == "?" then
                    v541 = true
                    break
                end

                v541 = false
            end
        end
    end

    if v541 then
        return true
    end

    for _, v548 in splitScriptAnnotationTypeTopLevel(v540, "|") do
        local v549 = string.gsub(string.gsub(v548, "^%s*(.-)%s*$", "%1"), "%?$", "")
        local v550 = v501(v549)
        local v551 = string.gsub(string.gsub(p165, "^%s*(.-)%s*$", "%1"), "%?$", "")
        local v552 = getArrayElementType(v549)
        local v553 = getArrayElementType(v551)
        local v554 = v550 == v539 or v550 == "any" or v550 == "unknown" or (if v552 == nil or v553 == nil then v550 == "table" and (v553 ~= nil or isScriptCustomTableType(p163, v551, p167.autocompleteWorkspace)) else v501(v552) == "any" or v501(v552) == "unknown" or v501(v552) == v501(v553) or v550 == "table" and (v553 ~= nil or isScriptCustomTableType(p163, v551, p167.autocompleteWorkspace)))

        if not v554 then
            v554 = p168 ~= nil

            if v554 then
                v554 = isScriptEnumLiteral(v549, p168) == true

                if not v554 then
                    local v555 = v531(p163, v549, p167)

                    if v555 ~= nil then
                        v555 = v555[p168] ~= nil
                    end

                    v554 = v555 == true
                end
            end
        end

        if v554 then
            return true
        end
    end

    return false
end

local t48 = {
    boolean = true,
    brickcolor = true,
    cframe = true,
    color3 = true,
    ["nil"] = true,
    number = true,
    string = true,
    table = true,
    udim = true,
    udim2 = true,
    vector2 = true,
    vector3 = true
}

local function v556(p170, p171, p172, p173) -- line: 2893
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy), v501 (ref), v526 (copy), v531 (copy), t48 (copy)
    local v557 = v501(p172)

    for _, v558 in splitScriptAnnotationTypeTopLevel(v526(p170, p171, p173), "|") do
        local v559 = string.gsub(v558, "%?$", "")

        if v531(p170, v559, p173) == nil then
            local v560 = v501(v559)

            if v560 ~= v557 and t48[v560] == nil then
                return false
            end
        end
    end

    return true
end

local function v561(p174) -- line: 2909
    if string.sub(p174, 1, 1) ~= "(" or string.sub(p174, -1) ~= ")" then
        return nil
    end

    local n34 = 0
    local n35 = 1
    local v562 = false

    while true do
        if v562 then
            n35 += 1
        else
            v562 = true
        end

        if not (n35 <= #p174) then
            return (string.sub(p174, 2, -2))
        end

        local v563 = string.sub(p174, n35, n35)
        local v564

        if v563 == "(" then
            v564 = n34 + 1
        elseif v563 == ")" then
            local v565 = n34 - 1

            if v565 == 0 and n35 < #p174 then
                break
            else
                v564 = v565
            end
        else
            v564 = n34
        end

        n34 = v564
    end

    return nil
end

local v566

v566 = function(p175) -- line: 2940
    -- upvalues: v566 (ref), splitScriptAnnotationTypeTopLevel (copy), v561 (copy)
    for v567, v568 in (splitScriptAnnotationTypeTopLevel(p175, "|")) do
        local _ = v567 - 1
        local v569 = string.gsub(v568, "^%s*(.-)%s*$", "%1")
        local v570 = v561(v569)

        if if v570 == nil then v569 == "nil" or v569 == "any" or v569 == "unknown" or string.sub(v569, -1) == "?" else v566(v570) then
            return true
        end
    end

    return false
end

local function v571(p176) -- line: 2967
    -- upvalues: v566 (ref)
    local v572 = p176.parameters or {}
    local v573 = if p176.variadic then #v572 - 1 else #v572
    local n36 = 0
    local n37 = 0
    local v574 = false

    while true do
        if v574 then
            n37 += 1
        else
            v574 = true
        end

        if not (n37 < v573) then
            break
        end

        local v575 = v572[n37 + 1]

        if v575.optional ~= true and not v566(v575.type) then
            n36 = n37 + 1
        end
    end

    return n36
end

local function v576(p177, p178) -- line: 2994
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy), v571 (copy)
    local v577 = p178 ~= nil and p178
    local parameters = p177.parameters

    if parameters == nil then
        return nil
    end

    if v577 then
        local v578 = if p177.variadic then 1e999 else p177.parameterCount

        return {
            minimum = v571(p177),
            maximum = v578
        }
    end

    local function v579(p179) -- line: 3009
        -- upvalues: splitScriptAnnotationTypeTopLevel (copy)
        local v580 = p179.optional ~= true

        if v580 then
            local v581 = splitScriptAnnotationTypeTopLevel(p179.type, "|")

            local function v582(p180) -- line: 3013
                local v583 = string.gsub(p180, "^%s*(.-)%s*$", "%1")

                if v583 == "nil" then
                    return true
                end

                return string.sub(v583, -1) == "?"
            end

            local v584 = false

            for v585, v586 in v581 do
                local _ = v585 - 1
                local v587 = string.gsub(v586, "^%s*(.-)%s*$", "%1")

                if v587 == "nil" or string.sub(v587, -1) == "?" then
                    v584 = true
                    break
                end
            end

            v580 = not v584
        end

        return v580
    end

    local t49 = {}
    local n38 = 0

    for v588, v589 in parameters do
        if v579(v589, v588 - 1, parameters) == true then
            n38 += 1
            t49[n38] = v589
        end
    end

    local v590 = #t49

    if p177.variadic then
        v590 = math.max(0, v590 - 1)
    end

    return {
        minimum = v590,
        maximum = if p177.variadic then 1e999 else p177.parameterCount
    }
end

local function v592(p181, p182) -- line: 3049
    -- upvalues: v576 (copy)
    local v593 = p182 ~= nil and p182
    local t51 = {}
    local t52 = {}

    for _, v594 in p181 do
        local v595 = v576(v594, v593)

        if v595 ~= nil then
            local v596 = if v595.minimum == v595.maximum then tostring(v595.minimum) elseif v595.maximum == 1e999 then "at least " .. tostring(v595.minimum) else tostring(v595.minimum) .. "-" .. tostring(v595.maximum)

            if t52[v596] == nil then
                t52[v596] = true
                table.insert(t51, v596)
            end
        end
    end

    return table.concat(t51, " or ")
end

local t53 = {
    [";"] = true,
    ["end"] = true,
    ["else"] = true,
    ["elseif"] = true,
    ["until"] = true
}
local t54 = {
    [";"] = true,
    ["then"] = true,
    ["do"] = true,
    ["else"] = true,
    ["repeat"] = true
}

local function v598(p183, p184, p185) -- line: 3082
    -- upvalues: t53 (copy), t54 (copy)
    local v599 = p183[p184.startIndex + 1]
    local v600 = p183[p184.startIndex - 1 + 1]
    local v601 = v600 ~= nil and v600.line == v599.line

    v601 = v601 and t54[v600.text] == nil

    if v601 then
        return false
    end

    local v602 = p183[p185 + 1]
    local v603 = p183[p185 + 1 + 1]
    local v604 = v603 == nil or v603.line > v602.line

    if not v604 then
        v604 = t53[v603.text] ~= nil
    end

    return v604
end

local function v605(p186, p187, p188, p189, p190, p191) -- line: 3102
    -- upvalues: v474 (ref), v484 (ref), ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy), getAvailableScriptFunctionSignature (copy), getImplicitReceiverCallSignature (copy), getScriptCallableSignatures (copy), specializeScriptFunctionSignature (copy), v19 (copy), v411 (copy), v422 (copy), v445 (copy), v452 (copy), v538 (copy), v556 (copy), v576 (copy), v592 (copy), v598 (copy)
    local t55 = {}
    local signatures = p189.signatures
    local n39 = 0
    local v606 = false

    while true do
        if v606 then
            n39 += 1
        else
            v606 = true
        end

        if not (n39 < #p187) then
            return t55
        end

        if p191() then
            local v607, v608

            if p187[n39 + 1].text == "(" then
                v607 = v411(p187, n39)

                if v607 ~= nil then
                    v608 = p187[v607.startIndex - 1 + 1]

                    if v608 ~= nil then
                        v608 = v608.text
                    end

                    if v608 ~= "function" then
                        local v609 = p189.getCallSignature(p187[v607.startIndex + 1].startOffset, v607.expression)
                        local v610 = signatures[v607.path]
                        local v611 = if v607.usesColon then getImplicitReceiverCallSignature(v610) else v610
                        local v612 = v611 or v609 or v452(p186, p187, v607, p189, p190.autocompleteWorkspace) or getAvailableScriptFunctionSignature(p186, v607.path)

                        if v612 ~= nil then
                            local v613 = v612.deprecated ~= nil

                            if v613 then
                                local v614 = p187[v607.startIndex - 1 + 1]

                                if v614 ~= nil then
                                    v614 = v614.text
                                end

                                v613 = v614 ~= "function"
                            end

                            if v613 then
                                local v615 = if v612.deprecated == true then "" else " " .. v612.deprecated

                                table.insert(t55, (v19(p187[v607.startIndex + 1], ScriptDiagnosticCode.DEPRECATED_SYMBOL, "'" .. v607.path .. "' is deprecated." .. v615, p190)))
                            end

                            local v617 = signatures[v607.path] ~= nil or v609 ~= nil
                            local v618 = p188[n39]

                            if v618 ~= nil then
                                if v612.nodiscard == true and v598(p187, v607, v618) then
                                    table.insert(t55, (v19(p187[v607.startIndex + 1], ScriptDiagnosticCode.IGNORED_RETURN_VALUE, "Return value of '" .. v607.path .. "' must be used.", p190)))
                                end

                                if not (v618 - n39 > 2048) then
                                    local v620 = v422(p187, n39, v618)
                                    local v621 = getScriptCallableSignatures(v612)

                                    local function v622(p192) -- line: 3176
                                        return p192.parameters ~= nil
                                    end

                                    local t56 = {}
                                    local n40 = 0

                                    for v623, v624 in v621 do
                                        local _ = v623 - 1

                                        if v624.parameters ~= nil == true then
                                            n40 += 1
                                            t56[n40] = v624
                                        end
                                    end

                                    if #t56 ~= 0 then
                                        local v625 = v611 ~= nil

                                        if v625 then
                                            local usesColon = v607.usesColon

                                            if not usesColon then
                                                local parameters

                                                if v610 ~= nil then
                                                    parameters = v610.parameters

                                                    if parameters ~= nil then
                                                        parameters = parameters[1]

                                                        if parameters ~= nil then
                                                            parameters = parameters.name
                                                        end
                                                    end
                                                else
                                                    parameters = v610
                                                end

                                                usesColon = parameters ~= "self"
                                            end

                                            v625 = usesColon
                                        end

                                        local t57 = {}
                                        local n41 = 0

                                        for v626, v627 in t56 do
                                            local _ = v626 - 1
                                            local v628 = v576(v627, v625)

                                            if (#v620 >= v628.minimum and #v620 <= v628.maximum) == true then
                                                n41 += 1
                                                t57[n41] = v627
                                            end
                                        end

                                        if #t57 == 0 then
                                            local v629 = v592(t56, v625)

                                            table.insert(t55, (v19(p187[n39 - 1 + 1], ScriptDiagnosticCode.ARGUMENT_COUNT_MISMATCH, "Function '" .. v607.path .. "' expects " .. v629 .. " argument" .. "s" .. ", but got " .. tostring(#v620) .. ".", p190, ScriptDiagnosticSeverity.ERROR)))
                                        else
                                            local t58 = {}
                                            local t59 = {}
                                            local n42 = 0
                                            local v633 = false

                                            while true do
                                                if v633 then
                                                    n42 += 1
                                                else
                                                    v633 = true
                                                end

                                                if n42 < #v620 then
                                                    if not p191() then
                                                        return nil
                                                    end

                                                    local v634 = v620[n42 + 1]
                                                    local v635 = v474(p186, p187, p188, v634.firstIndex, v634.lastIndex, p189, 0, p190.autocompleteWorkspace)

                                                    if v635 ~= nil then
                                                        t58[n42] = v635
                                                    end

                                                    local v636 = if v445(p186, p187, v634.lastIndex) == nil then v484(p187, p188, v634.firstIndex, v634.lastIndex) else nil

                                                    if v636 ~= nil then
                                                        t59[n42] = v636
                                                    end

                                                    continue
                                                end

                                                break
                                            end

                                            local v637 = table.create(#v620)

                                            for v638, _ in v620 do
                                                local v639 = v638 - 1

                                                v637[v638] = {
                                                    typeName = t58[v639],
                                                    literal = t59[v639]
                                                }
                                            end

                                            local v640 = getScriptCallableSignatures(specializeScriptFunctionSignature(v612, v637).signature)
                                            local t61 = {}
                                            local n43 = 0

                                            for v641, v642 in v640 do
                                                local _ = v641 - 1
                                                local v643 = false

                                                if v642.parameters ~= nil then
                                                    local v644 = v576(v642, v625)

                                                    v643 = #v620 >= v644.minimum and #v620 <= v644.maximum
                                                end

                                                if v643 == true then
                                                    n43 += 1
                                                    t61[n43] = v642
                                                end
                                            end

                                            local v645 = t61[1]
                                            local v646 = 0
                                            local t62 = {}
                                            local v647 = false

                                            while true do
                                                if v647 then
                                                    v646 += 1
                                                else
                                                    v647 = true
                                                end

                                                if v646 < #t61 then
                                                    if not p191() then
                                                        return nil
                                                    end

                                                    local v648 = t61[v646 + 1]
                                                    local parameters = v648.parameters
                                                    local t63 = {}
                                                    local n44 = 0
                                                    local v649 = false

                                                    while true do
                                                        if v649 then
                                                            n44 += 1
                                                        else
                                                            v649 = true
                                                        end

                                                        if not (n44 < #v620) then
                                                            break
                                                        end

                                                        local v650 = parameters[n44 + 1]

                                                        if not v650 then
                                                            v650 = if v648.variadic then parameters[#parameters - 1 + 1] else nil
                                                        end

                                                        if v650 ~= nil then
                                                            local v651 = t58[n44]
                                                            local v652 = v651 == nil or v617 and not v556(p186, v650.type, v651, p190)

                                                            if not v652 then
                                                                v652 = v538(p186, v650.type, v651, v650.optional == true, p190, t59[n44])
                                                            end

                                                            if not v652 then
                                                                table.insert(t63, n44)
                                                            end
                                                        end
                                                    end

                                                    if v646 == 0 or #t63 < #t62 then
                                                        v645 = v648
                                                        t62 = t63
                                                    end

                                                    if #t63 == 0 then
                                                        break
                                                    end

                                                    continue
                                                end

                                                break
                                            end

                                            if #t62 ~= 0 then
                                                local parameters = v645.parameters

                                                for _, v654 in t62 do
                                                    local v655 = parameters[v654 + 1]

                                                    if not v655 then
                                                        v655 = if v645.variadic then parameters[#parameters - 1 + 1] else nil
                                                    end

                                                    local v656 = v620[v654 + 1]
                                                    local v657 = t58[v654]

                                                    if v655 ~= nil and v657 ~= nil then
                                                        table.insert(t55, (v19(p187[v656.firstIndex + 1], ScriptDiagnosticCode.ARGUMENT_TYPE_MISMATCH, "Argument " .. tostring(v654 + 1) .. " of '" .. v607.path .. "' expects " .. v655.type .. ", but got " .. v657 .. ".", p190, ScriptDiagnosticSeverity.ERROR)))
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end

            continue
        end

        break
    end

    return nil
end

local function v661(p193, p194) -- line: 3383
    if p193.startLine < p194.startLine then
        return true
    end

    if p193.startLine == p194.startLine then
        return p193.startColumn <= p194.startColumn
    end

    return false
end

local t64 = {
    [ScriptDiagnosticCode.UNKNOWN_GLOBAL] = { ScriptDiagnosticCode.UNKNOWN_GLOBAL },
    [ScriptDiagnosticCode.UNKNOWN_MEMBER] = { ScriptDiagnosticCode.UNKNOWN_MEMBER },
    [ScriptDiagnosticCode.UNUSED_LOCAL] = { ScriptDiagnosticCode.UNUSED_LOCAL },
    [ScriptDiagnosticCode.UNUSED_PARAMETER] = { ScriptDiagnosticCode.UNUSED_PARAMETER },
    [ScriptDiagnosticCode.DUPLICATE_LOCAL] = { ScriptDiagnosticCode.DUPLICATE_LOCAL },
    [ScriptDiagnosticCode.DUPLICATE_GLOBAL] = { ScriptDiagnosticCode.DUPLICATE_GLOBAL },
    [ScriptDiagnosticCode.SHADOWED_LOCAL] = { ScriptDiagnosticCode.SHADOWED_LOCAL },
    [ScriptDiagnosticCode.UNREACHABLE_CODE] = { ScriptDiagnosticCode.UNREACHABLE_CODE },
    [ScriptDiagnosticCode.ARGUMENT_COUNT_MISMATCH] = { ScriptDiagnosticCode.ARGUMENT_COUNT_MISMATCH },
    [ScriptDiagnosticCode.ARGUMENT_TYPE_MISMATCH] = { ScriptDiagnosticCode.ARGUMENT_TYPE_MISMATCH },
    [ScriptDiagnosticCode.OPERATOR_TYPE_MISMATCH] = { ScriptDiagnosticCode.OPERATOR_TYPE_MISMATCH },
    [ScriptDiagnosticCode.DEPRECATED_SYMBOL] = { ScriptDiagnosticCode.DEPRECATED_SYMBOL },
    [ScriptDiagnosticCode.IGNORED_RETURN_VALUE] = { ScriptDiagnosticCode.IGNORED_RETURN_VALUE },
    [ScriptDiagnosticCode.INACCESSIBLE_MEMBER] = { ScriptDiagnosticCode.INACCESSIBLE_MEMBER },
    ["undefined-global"] = { ScriptDiagnosticCode.UNKNOWN_GLOBAL },
    ["undefined-field"] = { ScriptDiagnosticCode.UNKNOWN_MEMBER },
    ["unused-local"] = {
        ScriptDiagnosticCode.UNUSED_LOCAL,
        ScriptDiagnosticCode.UNUSED_PARAMETER
    },
    ["redefined-local"] = {
        ScriptDiagnosticCode.DUPLICATE_LOCAL,
        ScriptDiagnosticCode.SHADOWED_LOCAL
    },
    ["code-after-break"] = { ScriptDiagnosticCode.UNREACHABLE_CODE },
    ["unreachable-code"] = { ScriptDiagnosticCode.UNREACHABLE_CODE },
    ["missing-parameter"] = { ScriptDiagnosticCode.ARGUMENT_COUNT_MISMATCH },
    ["redundant-parameter"] = { ScriptDiagnosticCode.ARGUMENT_COUNT_MISMATCH },
    ["param-type-mismatch"] = { ScriptDiagnosticCode.ARGUMENT_TYPE_MISMATCH },
    ["unknown-operator"] = { ScriptDiagnosticCode.OPERATOR_TYPE_MISMATCH },
    deprecated = { ScriptDiagnosticCode.DEPRECATED_SYMBOL },
    ["discard-returns"] = { ScriptDiagnosticCode.IGNORED_RETURN_VALUE },
    invisible = { ScriptDiagnosticCode.INACCESSIBLE_MEMBER }
}

local function v662(p195) -- line: 3415
    local t65 = {}

    for v663 in p195 do
        t65[v663] = true
    end

    return t65
end

local function v664(p196) -- line: 3422
    local t66 = {
        all = p196.all
    }
    local t67 = {}

    for v665 in p196.disabled do
        t67[v665] = true
    end

    t66.disabled = t67

    local t68 = {}

    for v666 in p196.enabled do
        t68[v666] = true
    end

    t66.enabled = t68

    return t66
end

local function v667(p197, p198, p199) -- line: 3429
    for v668 in p198 do
        if v668 == "all" then
            p197.all = p199
            table.clear(p197.disabled)
            table.clear(p197.enabled)
        elseif p199 then
            p197.disabled[v668] = true
            p197.enabled[v668] = nil
        else
            p197.disabled[v668] = nil

            if p197.all then
                p197.enabled[v668] = true
            end
        end
    end
end

local function v669(p200) -- line: 3446
    -- upvalues: t64 (copy)
    local t69 = {}

    for _, v670 in string.split(p200, ",") do
        local v671 = string.lower((string.gsub(v670, "^%s*(.-)%s*$", "%1")))

        if v671 == "all" then
            t69.all = true
        else
            for _, v672 in t64[v671] or {} do
                t69[v672] = true
            end
        end
    end

    return t69
end

local function v673(p201, p202, p203) -- line: 3460
    -- upvalues: ScriptDiagnosticCode (copy), v667 (copy), v669 (copy)
    local t70 = {
        all = false,
        disabled = {},
        enabled = {}
    }
    local t71 = {}
    local t72 = {}
    local v674 = string.split(p201, "\n")
    local n45 = 0
    local v675 = false

    while true do
        if v675 then
            n45 += 1
        else
            v675 = true
        end

        if n45 < #v674 then
            if not p203() then
                return false
            end

            local v676 = n45 + 1
            local t73 = {
                all = t70.all
            }
            local t74 = {}

            for v677 in t70.disabled do
                t74[v677] = true
            end

            t73.disabled = t74

            local t75 = {}

            for v678 in t70.enabled do
                t75[v678] = true
            end

            t73.enabled = t75
            v667(t73, t72[v676] or {}, true)

            local v679, v680 = string.match(v674[n45 + 1], "^%s*%-%-%-%s*@diagnostic%s+([%a%-]+)%s*:%s*(.-)%s*$")

            if v679 ~= nil and v680 ~= nil then
                local v681 = v669(v680)

                if v679 == "disable" then
                    v667(t70, v681, true)
                    v667(t73, v681, true)
                elseif v679 == "enable" then
                    v667(t70, v681, false)
                    v667(t73, v681, false)
                elseif v679 == "disable-line" then
                    v667(t73, v681, true)
                elseif v679 == "disable-next-line" then
                    local v682 = t72[v676 + 1]

                    if v682 == nil then
                        v682 = {}
                        t72[v676 + 1] = v682
                    end

                    for v683 in v681 do
                        v682[v683] = true
                    end
                end
            end

            t71[v676] = t73
            continue
        end

        break
    end

    local v684 = false
    local v685 = #p202 - 1

    repeat
        if v684 then
            v685 -= 1
        else
            v684 = true
        end

        if not (v685 >= 0) then
            return true
        end

        local v686 = false
        local v687 = false
        local v688 = false
        local v689 = false
        local v690 = false
        local v691 = false
        local v692 = false

        if p203() then
            v686 = true
        else
            v692 = true
        end

        local v693

        if v686 then
            v693 = p202[v685 + 1]

            if v693.code == ScriptDiagnosticCode.INVALID_LUA_SYNTAX then
                v692 = false
            else
                v687 = true
            end
        end

        v686 = false

        if v687 then
            if v693.code == ScriptDiagnosticCode.SCRIPT_TOO_LONG then
                v692 = false
            else
                v686 = true
            end
        end

        v687 = false

        local v694

        if v686 then
            v694 = t71[v693.startLine]

            if v694 ~= nil then
                v687 = true
            else
                v688 = true
            end
        end

        v686 = false

        local v695

        if v687 then
            v695 = true
            v686 = true
        end

        v687 = false

        if v688 then
            v695 = false
            v686 = true
        end

        v688 = false

        local v696

        if v686 then
            if v695 then
                v688 = true
            else
                v696 = v695
                v687 = true
            end
        end

        v686 = false

        if v688 then
            if v694.disabled[v693.code] ~= nil then
                v686 = true
            else
                v689 = true
            end
        end

        v688 = false

        local v697

        if v686 then
            v697 = true
            v688 = true
        end

        v686 = false

        if v689 then
            v697 = false
            v688 = true
        end

        v689 = false

        local v698

        if v688 then
            if v697 then
                v698 = v697
                v686 = true
            else
                v689 = true
            end
        end

        v688 = false

        local v699

        if v689 then
            local all = v694.all

            if all then
                v688 = true
            else
                v699 = all
                v690 = true
            end
        end

        v689 = false

        if v688 then
            if v694.enabled[v693.code] ~= nil then
                v689 = true
            else
                v691 = true
            end
        end

        v688 = false

        local v700

        if v689 then
            v700 = true
            v688 = true
        end

        if v691 then
            v700 = false
            v688 = true
        end

        if v688 then
            v699 = not v700
            v690 = true
        end

        v688 = false

        if v690 then
            v698 = v699
            v686 = true
        end

        if v686 then
            v696 = v698
            v687 = true
        end

        if v687 then
            if v696 then
                v688 = true
            else
                v692 = false
            end
        end

        if v688 then
            v692 = false
            table.remove(p202, v685 + 1)
        end
    until v692

    return false
end

local function v701(p204, p205) -- line: 3561
    if #p204 < 2 then
        return true
    end

    local v702 = p204
    local v703 = {}
    local v704 = 1
    local v705 = false

    while true do
        if v705 then
            v704 *= 2
        else
            v705 = true
        end

        if v704 < #p204 then
            local n46 = 0
            local v706 = false

            while true do
                if v706 then
                    n46 += v704 * 2
                else
                    v706 = true
                end

                if n46 < #p204 then
                    local v709 = math.min(n46 + v704, #p204)
                    local v712 = math.min(n46 + v704 * 2, #p204)
                    local v713 = n46
                    local v714 = v709
                    local v715 = n46

                    while true do
                        local v716, v717, v718, v719, v720, v721, v722

                        if v713 < v709 then
                            if not p205() then
                                return false
                            end

                            local v723 = true

                            if v712 <= v714 then
                                v723 = false
                            elseif v713 < v709 then
                                v716 = v702[v713 + 1]
                                v717 = v702[v714 + 1]
                                v718 = v716.startLine < v717.startLine or v716.startLine == v717.startLine and v716.startColumn <= v717.startColumn
                                v723 = not v718
                            end

                            if v723 then
                                v721 = v715 + 1
                                v722 = v714 + 1
                                v703[v715 + 1] = v702[v714 + 1]
                                v715 = v721
                                v714 = v722
                            else
                                v719 = v715 + 1
                                v720 = v713 + 1
                                v703[v715 + 1] = v702[v713 + 1]
                                v715 = v719
                                v713 = v720
                            end

                            continue
                        end

                        if v714 < v712 then
                            if not p205() then
                                return false
                            end

                            if v712 <= v714 then
                                v719 = v715 + 1
                                v720 = v713 + 1
                                v703[v715 + 1] = v702[v713 + 1]
                                v715 = v719
                                v713 = v720
                            elseif v713 < v709 then
                                v716 = v702[v713 + 1]
                                v717 = v702[v714 + 1]
                                v718 = v716.startLine < v717.startLine or v716.startLine == v717.startLine and v716.startColumn <= v717.startColumn

                                if v718 then
                                    v719 = v715 + 1
                                    v720 = v713 + 1
                                    v703[v715 + 1] = v702[v713 + 1]
                                    v715 = v719
                                    v713 = v720
                                else
                                    v721 = v715 + 1
                                    v722 = v714 + 1
                                    v703[v715 + 1] = v702[v714 + 1]
                                    v715 = v721
                                    v714 = v722
                                end
                            else
                                v721 = v715 + 1
                                v722 = v714 + 1
                                v703[v715 + 1] = v702[v714 + 1]
                                v715 = v721
                                v714 = v722
                            end

                            continue
                        end

                        break
                    end

                    continue
                end

                break
            end

            v702, v703 = v703, v702
            continue
        end

        break
    end

    if v702 == p204 then
        return true
    end

    local n47 = 0
    local v724 = false

    while true do
        if v724 then
            n47 += 1
        else
            v724 = true
        end

        if not (n47 < #v702) then
            return true
        end

        if p205() then
            p204[n47 + 1] = v702[n47 + 1]
            continue
        end

        break
    end

    return false
end

local function v725() -- line: 3647
    return {
        declarations = {},
        declarationOffsets = {},
        diagnostics = {}
    }
end

local function v726() -- line: 3654
    return {
        names = {},
        diagnostics = {}
    }
end

local function v727(p206, p207, p208) -- line: 3660
    -- upvalues: ScriptDocument (copy), getHighlighterKnownGlobals (copy), scanScriptTokens (copy), v21 (copy), v45 (copy), v65 (copy), v118 (copy), v140 (copy), v189 (copy), v283 (copy), v418 (copy), v725 (copy), v726 (copy)
    if not p208() then
        return nil
    end

    local v728 = p207.tokens or scanScriptTokens(p206)
    local v729 = p207.document or ScriptDocument.new(p206)
    local t76 = {
        __scriptLintAnalysisContext = true,
        source = p206,
        scriptId = p207.scriptId,
        revision = p207.revision,
        tokens = v728,
        document = v729,
        options = p207
    }

    if p207.hasSyntaxError then
        local t77 = {}

        for v730, v731 in t76 do
            t77[v730] = v731
        end

        t77.lexemes = {}
        t77.scopes = {}
        t77.declarationData = v725()
        t77.declarationsByOffset = {}
        t77.identifierLexemeIndices = {}
        t77.resolvedReferenceDeclarations = {}
        t77.typeLexemeOffsets = {}
        t77.scriptGlobals = v726()
        t77.knownGlobals = {}
        t77.blockingDiagnostics = {}

        return t77
    end

    local v732 = v21(v728, v729, p208)

    if v732 == nil then
        return nil
    end

    local v733 = v140(v732, p208)

    if v733 == nil then
        return nil
    end

    local v734 = v189(p206, v732, v733, p207, p208)

    if v734 == nil then
        return nil
    end

    local v735 = v418(v732, p208)

    if v735 == nil then
        return nil
    end

    local v736 = v65(v732, v734.declarationOffsets, v735, p208)

    if v736 == nil then
        return nil
    end

    local v737 = v118(v732, v736, p207, p208)

    if v737 == nil then
        return nil
    end

    if #v737 == 0 then
        local t78 = {}

        for _, v738 in v734.declarations do
            if not p208() then
                return nil
            end

            t78[v738.startOffset] = v738
        end

        local v739 = v45(v732, p208)

        if v739 == nil then
            return nil
        end

        local v740 = v283(p206, v732, v733, v734.declarationOffsets, v736, p207, p208)

        if v740 == nil then
            return nil
        end

        local t79 = {}

        for v741 in getHighlighterKnownGlobals() do
            if not p208() then
                return nil
            end

            t79[v741] = true
        end

        if p207.knownGlobals ~= nil then
            for v742 in p207.knownGlobals do
                if not p208() then
                    return nil
                end

                t79[v742] = true
            end
        end

        for v743 in v740.names do
            if not p208() then
                return nil
            end

            t79[v743] = true
        end

        local t80 = {}

        for v744, v745 in t76 do
            t80[v744] = v745
        end

        t80.lexemes = v732
        t80.scopes = v733
        t80.declarationData = v734
        t80.declarationsByOffset = t78
        t80.identifierLexemeIndices = v739
        t80.resolvedReferenceDeclarations = {}
        t80.typeLexemeOffsets = v736
        t80.scriptGlobals = v740
        t80.knownGlobals = t79
        t80.closingParentheses = v735
        t80.blockingDiagnostics = {}

        return t80
    end

    local t81 = {}

    for v746, v747 in t76 do
        t81[v746] = v747
    end

    t81.lexemes = v732
    t81.scopes = {}
    t81.declarationData = v725()
    t81.declarationsByOffset = {}
    t81.identifierLexemeIndices = {}
    t81.resolvedReferenceDeclarations = {}
    t81.typeLexemeOffsets = v736
    t81.scriptGlobals = v726()
    t81.knownGlobals = {}
    t81.blockingDiagnostics = v737

    return t81
end

local function v748(p209) -- line: 3788
    return p209
end

local function v749(p210, p211, p212) -- line: 3791
    local v750 = math.min(p211, p212)
    local v751 = math.max(p211, p212)
    local v752 = 0
    local v753 = #p210

    while v752 < v753 do
        local v755 = math.floor((v752 + v753) / 2)

        if p210[v755 + 1].startOffset < v750 then
            v752 = v755 + 1
        else
            v753 = v755
        end
    end

    if v750 == v751 then
        local v756 = p210[v752 + 1]
        local v757 = v752 - 1
        local v758 = p210[v757 + 1]
        local v759 = (if v756 == nil then v756 else v756.startOffset) == v750

        if v759 then
            local isWord = v756.isWord

            if not isWord then
                isWord = (if v758 == nil then v758 else v758.endOffset) ~= v750
            end

            v759 = isWord
        end

        if v759 then
            return {
                lexeme = v756,
                index = v752
            }
        end

        return if v758 ~= nil and v750 <= v758.endOffset then {
            lexeme = v758,
            index = v757
        } else nil
    end

    local v760 = p210[v752 + 1]

    return if (if v760 == nil then v760 else v760.startOffset) == v750 and v760.endOffset == v751 then {
        lexeme = v760,
        index = v752
    } else nil
end

local function v761(p213, p214, p215) -- line: 3849
    -- upvalues: t1 (copy), v241 (copy)
    local isWord = p214.isWord

    isWord = isWord and not (t1[p214.text] ~= nil or p214.text == "const" and p214.tokenType == "keyword")

    return isWord and p213.typeLexemeOffsets[p214.startOffset] == nil and not v241(p213.lexemes, p215, p213.source)
end

local function getScriptIdentifierOccurrences(p216, p217, p218) -- line: 3866
    -- upvalues: t1 (copy), v222 (copy), v241 (copy), v749 (copy)
    local v762 = if p218 == nil then p217 else p218

    if #p216.lexemes == 0 or #p216.scopes == 0 then
        return nil
    end

    local v766 = v749(p216.lexemes, math.clamp(p217, 0, #p216.source), (math.clamp(v762, 0, #p216.source)))

    if v766 ~= nil then
        local lexeme, index = v766.lexeme, v766.index
        local isWord = lexeme.isWord

        isWord = isWord and not (t1[lexeme.text] ~= nil or lexeme.text == "const" and lexeme.tokenType == "keyword")

        if isWord and p216.typeLexemeOffsets[lexeme.startOffset] == nil and not v241(p216.lexemes, index, p216.source) then
            local lexeme = v766.lexeme
            local v767 = p216.resolvedReferenceDeclarations[lexeme.startOffset]

            if v767 ~= nil then
                if v767 == false then
                    v767 = nil
                end
            else
                v767 = p216.declarationsByOffset[lexeme.startOffset]

                if v767 == nil then
                    local scopes = p216.scopes

                    v767 = v222(lexeme.text, lexeme.startOffset, lexeme.scopeId, scopes)
                end

                if v767 ~= nil then
                    v767 = v767.startOffset
                end

                local resolvedReferenceDeclarations = p216.resolvedReferenceDeclarations
                local startOffset = lexeme.startOffset

                if v767 ~= nil then
                    resolvedReferenceDeclarations[startOffset] = v767
                else
                    resolvedReferenceDeclarations[startOffset] = false
                end
            end

            local t82 = {}
            local v768 = p216.identifierLexemeIndices[v766.lexeme.text]

            if v768 == nil then
                v768 = {}
            end

            for _, v769 in v768 do
                local v770 = p216.lexemes[v769 + 1]
                local isWord = v770.isWord

                if isWord then
                    local v771 = t1[v770.text] ~= nil

                    if not v771 then
                        v771 = v770.text == "const" and v770.tokenType == "keyword"
                    end

                    isWord = not v771
                end

                if isWord and p216.typeLexemeOffsets[v770.startOffset] == nil and not v241(p216.lexemes, v769, p216.source) then
                    local v772 = p216.resolvedReferenceDeclarations[v770.startOffset]

                    if v772 ~= nil then
                        if v772 == false then
                            v772 = nil
                        end
                    else
                        v772 = p216.declarationsByOffset[v770.startOffset]

                        if v772 == nil then
                            local scopes = p216.scopes

                            v772 = v222(v770.text, v770.startOffset, v770.scopeId, scopes)
                        end

                        if v772 ~= nil then
                            v772 = v772.startOffset
                        end

                        local resolvedReferenceDeclarations = p216.resolvedReferenceDeclarations
                        local startOffset = v770.startOffset

                        if v772 ~= nil then
                            resolvedReferenceDeclarations[startOffset] = v772
                        else
                            resolvedReferenceDeclarations[startOffset] = false
                        end
                    end

                    if v772 == v767 then
                        table.insert(t82, {
                            startOffset = v770.startOffset,
                            endOffset = v770.endOffset
                        })
                    end
                end
            end

            return if #t82 ~= 0 then {
                identifier = v766.lexeme.text,
                ranges = t82
            } else nil
        end
    end

    return nil
end

local function v773(p219, p220) -- line: 3933
    -- upvalues: ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy), t1 (copy), v19 (copy), v222 (copy), v241 (copy), v258 (copy), v264 (copy), v316 (copy), v673 (copy), v701 (copy)
    if p219.fastDiagnostics ~= nil then
        return p219.fastDiagnostics
    end

    if not p220() then
        return nil
    end

    if #p219.blockingDiagnostics ~= 0 or p219.options.hasSyntaxError then
        local t84 = {}
        local v774 = #t84
        local blockingDiagnostics = p219.blockingDiagnostics

        table.move(blockingDiagnostics, 1, #blockingDiagnostics, v774 + 1, t84)
        p219.fastDiagnostics = t84

        return p219.fastDiagnostics
    end

    local source, options, lexemes, scopes = p219.source, p219.options, p219.lexemes, p219.scopes
    local declarationData, typeLexemeOffsets, knownGlobals = p219.declarationData, p219.typeLexemeOffsets, p219.knownGlobals
    local t85 = {}
    local v775 = #t85
    local diagnostics = declarationData.diagnostics
    local v776 = #diagnostics

    table.move(diagnostics, 1, v776, v775 + 1, t85)

    local v777 = v775 + v776
    local diagnostics2 = p219.scriptGlobals.diagnostics

    table.move(diagnostics2, 1, #diagnostics2, v777 + 1, t85)

    local t86 = {}
    local t87 = {}
    local n48 = 0
    local v778 = false

    while true do
        if v778 then
            n48 += 1
        else
            v778 = true
        end

        if n48 < #lexemes then
            if not p220() then
                return nil
            end

            local v779 = lexemes[n48 + 1]
            local v780 = t86[v779.scopeId]
            local v781 = v780 ~= nil and v780 < v779.line
            local v782

            if v781 then
                local v783 = t87[v779.scopeId] == nil

                v782 = v783 and v779.text ~= "end" and v779.text ~= "else" and v779.text ~= "elseif" and v779.text ~= "until"
            else
                v782 = v781
            end

            if v782 then
                table.insert(t85, (v19(v779, ScriptDiagnosticCode.UNREACHABLE_CODE, "This statement is unreachable.", options)))
                t87[v779.scopeId] = true
            end

            local v785 = v258(lexemes, n48)

            if v779.text == "break" or v785 or v779.text == "return" then
                local scopeId = v779.scopeId

                if v779.text == "return" then
                    t86[scopeId] = v264(lexemes, n48)
                else
                    t86[scopeId] = v779.line
                end
            end

            local v786 = not v779.isWord

            if not v786 then
                v786 = t1[v779.text] ~= nil or v779.text == "const" and v779.tokenType == "keyword" or v785
            end

            if not (v786 or declarationData.declarationOffsets[v779.startOffset] ~= nil or typeLexemeOffsets[v779.startOffset] ~= nil or v241(lexemes, n48, source)) then
                local v787 = lexemes[n48 - 1 + 1]

                if v787 ~= nil then
                    v787 = v787.text
                end

                local v788 = v787 == "function"
                local v789

                if v788 then
                    local v790 = lexemes[n48 + 1 + 1]

                    if v790 ~= nil then
                        v790 = v790.text
                    end

                    local v791 = v790 ~= "."

                    if v791 then
                        local v792 = lexemes[n48 + 1 + 1]

                        if v792 ~= nil then
                            v792 = v792.text
                        end

                        v789 = v792 ~= ":"
                    else
                        v789 = v791
                    end
                else
                    v789 = v788
                end

                if not v789 then
                    local v793 = v222(v779.text, v779.startOffset, v779.scopeId, scopes)

                    if v793 ~= nil then
                        v793.usageCount += 1
                    elseif knownGlobals[v779.text] == nil then
                        local v794 = v316(v779.text, knownGlobals, p220)

                        if not p220() then
                            return nil
                        end

                        local v795 = if v794 == nil then "" else " Did you mean '" .. v794 .. "'?"

                        table.insert(t85, (v19(v779, ScriptDiagnosticCode.UNKNOWN_GLOBAL, "Unknown global '" .. v779.text .. "'." .. v795, options, ScriptDiagnosticSeverity.ERROR)))
                    end
                end
            end

            continue
        end

        break
    end

    for _, v797 in declarationData.declarations do
        if not p220() then
            return nil
        end

        if not (v797.usageCount > 0) and v797.loopVariable ~= true and string.sub(v797.text, 1, 1) ~= "_" then
            table.insert(t85, (v19(v797, if v797.kind == "parameter" then ScriptDiagnosticCode.UNUSED_PARAMETER else ScriptDiagnosticCode.UNUSED_LOCAL, "'" .. v797.text .. "' is never used; prefix with '_' to silence.", options)))
        end
    end

    if not v673(source, t85, p220) or not v701(t85, p220) then
        return nil
    end

    p219.fastDiagnostics = t85

    return t85
end

local function v800(p221, p222) -- line: 4059
    -- upvalues: createScriptTypeAnalysisContextCancellable (copy), v229 (copy), v323 (copy), v382 (copy), v418 (copy), v505 (copy), v605 (copy), v673 (copy), v701 (copy), v773 (copy)
    if p221.completeDiagnostics ~= nil then
        return p221.completeDiagnostics
    end

    local v801 = v773(p221, p222)

    if v801 == nil then
        return nil
    end

    if #p221.blockingDiagnostics ~= 0 or p221.options.hasSyntaxError then
        p221.completeDiagnostics = v801

        return v801
    end

    if not p222() then
        return nil
    end

    local typeAnalysis = p221.typeAnalysis

    if not typeAnalysis then
        typeAnalysis = createScriptTypeAnalysisContextCancellable(p221.source, p221.tokens, p221.options.autocompleteWorkspace, function(p223, p224) -- line: 4074
            -- upvalues: p221 (copy), v229 (copy)
            local v802 = v229(p224, p223, p221.lexemes, p221.scopes)

            return if v802 ~= nil then {
                kind = v802.kind,
                name = v802.text,
                startOffset = v802.startOffset,
                typeName = v802.typeName
            } else nil
        end, p222)
    end

    if typeAnalysis == nil then
        return nil
    end

    p221.typeAnalysis = typeAnalysis

    if not p222() then
        return nil
    end

    local source, lexemes, scopes, knownGlobals = p221.source, p221.lexemes, p221.scopes, p221.knownGlobals
    local typeLexemeOffsets, options = p221.typeLexemeOffsets, p221.options
    local t88 = {}
    local v803 = v323(source, lexemes, scopes, knownGlobals, typeLexemeOffsets, typeAnalysis, options, p222)

    if v803 == nil then
        return nil
    end

    for _, v804 in v803 do
        table.insert(t88, v804)
    end

    local v805 = v382(source, lexemes, typeAnalysis, options, p222)

    if v805 == nil then
        return nil
    end

    for _, v806 in v805 do
        table.insert(t88, v806)
    end

    local v807 = p221.closingParentheses or v418(lexemes, p222)

    if v807 == nil then
        return nil
    end

    p221.closingParentheses = v807

    local v808 = v505(source, lexemes, v807, typeAnalysis, options, p222)

    if v808 == nil then
        return nil
    end

    for _, v809 in v808 do
        table.insert(t88, v809)
    end

    local v810 = v605(source, lexemes, v807, typeAnalysis, options, p222)

    if v810 == nil then
        return nil
    end

    for _, v811 in v810 do
        table.insert(t88, v811)
    end

    if not v673(source, t88, p222) then
        return nil
    end

    local t89 = {}
    local v812 = #t89
    local v813 = #v801

    table.move(v801, 1, v813, v812 + 1, t89)

    local v814 = v812 + v813

    table.move(t88, 1, #t88, v814 + 1, t89)

    if not v701(t89, p222) then
        return nil
    end

    p221.completeDiagnostics = t89

    return t89
end

local function v815(p225, p226) -- line: 4147
    local v816 = if p226 == nil then 0.008333333333333333 else p226
    local elapsed = os.clock()
    local v817 = math.max(0.001, v816)

    return function() -- line: 4153
        -- upvalues: p225 (copy), elapsed (ref), v817 (copy)
        if p225() then
            return false
        end

        if os.clock() - elapsed < v817 then
            return true
        end

        task.wait()
        elapsed = os.clock()

        return not p225()
    end
end

return {
    getScriptIdentifierOccurrences = getScriptIdentifierOccurrences,
    createScriptLintAnalysisContext = function(p227, p228) -- createScriptLintAnalysisContext | line: 4165
        -- upvalues: v7 (copy), v727 (copy)
        return (v727(p227, p228, v7))
    end,
    createScriptLintAnalysisContextFrameBudgeted = function(p229, p230, p231, p232) -- createScriptLintAnalysisContextFrameBudgeted | line: 4168
        -- upvalues: v727 (copy)
        local v818 = if p232 == nil then 0.008333333333333333 else p232

        if v818 == nil then
            v818 = 0.008333333333333333
        end

        local elapsed = os.clock()
        local v819 = math.max(0.001, v818)

        return (v727(p229, p230, function() -- line: 4153
            -- upvalues: p231 (copy), elapsed (ref), v819 (copy)
            if p231() then
                return false
            end

            if os.clock() - elapsed < v819 then
                return true
            end

            task.wait()
            elapsed = os.clock()

            return not p231()
        end))
    end,
    lintScriptFast = function(p233) -- lintScriptFast | line: 4174
        -- upvalues: v7 (copy), v773 (copy)
        return (v773(p233, v7))
    end,
    lintScriptFastFrameBudgeted = function(p234, p235, p236) -- lintScriptFastFrameBudgeted | line: 4177
        -- upvalues: v773 (copy)
        local v820 = if p236 == nil then 0.008333333333333333 else p236

        if v820 == nil then
            v820 = 0.008333333333333333
        end

        local elapsed = os.clock()
        local v821 = math.max(0.001, v820)

        return (v773(p234, function() -- line: 4153
            -- upvalues: p235 (copy), elapsed (ref), v821 (copy)
            if p235() then
                return false
            end

            if os.clock() - elapsed < v821 then
                return true
            end

            task.wait()
            elapsed = os.clock()

            return not p235()
        end))
    end,
    lintScriptComplete = function(p237) -- lintScriptComplete | line: 4183
        -- upvalues: v7 (copy), v800 (copy)
        return (v800(p237, v7))
    end,
    lintScriptCompleteFrameBudgeted = function(p238, p239, p240) -- lintScriptCompleteFrameBudgeted | line: 4186
        -- upvalues: v800 (copy)
        local v822 = if p240 == nil then 0.008333333333333333 else p240

        if v822 == nil then
            v822 = 0.008333333333333333
        end

        local elapsed = os.clock()
        local v823 = math.max(0.001, v822)

        return (v800(p238, function() -- line: 4153
            -- upvalues: p239 (copy), elapsed (ref), v823 (copy)
            if p239() then
                return false
            end

            if os.clock() - elapsed < v823 then
                return true
            end

            task.wait()
            elapsed = os.clock()

            return not p239()
        end))
    end,
    getScriptLintTypeAnalysisContext = function(p241) -- getScriptLintTypeAnalysisContext | line: 4193
        return if p241.completeDiagnostics ~= nil then p241.typeAnalysis else nil
    end,
    lintScript = function(p242, p243) -- lintScript | line: 4198
        -- upvalues: v7 (copy), v727 (copy), v800 (copy)
        return (v800(v727(p242, p243, v7), v7))
    end,
    lintScriptFrameBudgeted = function(p244, p245, p246, p247) -- lintScriptFrameBudgeted | line: 4202
        -- upvalues: v727 (copy), v800 (copy)
        local v825 = if p247 == nil then 0.008333333333333333 else p247

        if v825 == nil then
            v825 = 0.008333333333333333
        end

        local elapsed = os.clock()
        local v826 = math.max(0.001, v825)

        local function v827() -- line: 4153
            -- upvalues: p246 (copy), elapsed (ref), v826 (copy)
            if p246() then
                return false
            end

            if os.clock() - elapsed < v826 then
                return true
            end

            task.wait()
            elapsed = os.clock()

            return not p246()
        end

        local v828 = v727(p244, p245, v827)

        return if v828 ~= nil then v800(v828, v827) else nil
    end
}
