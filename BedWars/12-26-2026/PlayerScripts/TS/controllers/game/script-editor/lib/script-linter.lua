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

    local v305 = table.create(#p82 + 1)
    local n16 = 0
    local v306 = false

    while true do
        if v306 then
            n16 += 1
        else
            v306 = true
        end

        if n16 <= #p82 then
            v305[n16 + 1] = n16
            continue
        end

        break
    end

    local n17 = 1
    local v307 = false

    while true do
        if v307 then
            n17 += 1
        else
            v307 = true
        end

        if not (n17 <= #p81) then
            return v305[#p82 + 1]
        end

        if p84() then
            local v309 = table.create(#p82 + 1)

            v309[1] = n17

            local v310 = string.sub(p81, n17, n17)
            local v311 = n17
            local n18 = 1
            local v312 = false

            while true do
                if v312 then
                    n18 += 1
                else
                    v312 = true
                end

                if not (n18 <= #p82) then
                    break
                end

                local v313 = if v310 == string.sub(p82, n18, n18) then 0 else 1
                local v317 = math.min(v309[n18 - 1 + 1] + 1, v305[n18 + 1] + 1, v305[n18 - 1 + 1] + v313)

                v309[n18 + 1] = v317
                v311 = math.min(v311, v317)
            end

            if p83 < v311 then
                return p83 + 1
            end

            v305 = v309
            continue
        end

        break
    end

    return nil
end

local function v318(p85, p86, p87) -- line: 1776
    -- upvalues: v302 (copy)
    local v319 = string.lower(p85)
    local v320 = string.sub(v319, 1, 1)
    local n19 = 3
    local v321

    for v322 in p86 do
        if not p87() then
            return nil
        end

        local v323 = string.lower(v322)

        if string.sub(v323, 1, 1) == v320 then
            local v324 = v302(v319, v323, 2, p87)

            if v324 == nil then
                return nil
            end

            if v324 < n19 then
                n19 = v324
                v321 = v322
            end
        end
    end

    return v321
end

local function v325(p88, p89, p90, p91, p92, p93, p94, p95) -- line: 1800
    -- upvalues: ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy), sliceByOffset (copy), getScriptLanguageCompletions (copy), hasScriptLanguageType (copy), v19 (copy), v49 (ref), v222 (copy), v318 (copy)
    local t30 = {}
    local signatures = p93.signatures
    local t31 = {}
    local n20 = 2
    local v326 = false

    while true do
        if v326 then
            n20 += 1
        else
            v326 = true
        end

        if n20 < #p89 then
            if not p95() then
                return nil
            end

            local v327 = p89[n20 - 2 + 1]
            local v328 = p89[n20 - 1 + 1]
            local v329 = p89[n20 + 1]

            if v327.isWord and (v328.text == "." or v328.text == ":") and v329.isWord then
                local v330 = p89[n20 + 1 + 1]

                if v330 ~= nil then
                    v330 = v330.text
                end

                local v331 = v330 == "="

                if v331 then
                    local v332 = p89[n20 + 2 + 1]

                    if v332 ~= nil then
                        v332 = v332.text
                    end

                    v331 = v332 ~= "="
                end

                local v333 = p89[n20 - 3 + 1]

                if v333 ~= nil then
                    v333 = v333.text
                end

                if v333 == "function" or v331 then
                    t31[v327.text .. "." .. v329.text] = true
                end
            end

            continue
        end

        break
    end

    local t32 = {}
    local n21 = 0
    local n22 = 0
    local v334 = false

    while true do
        if v334 then
            n22 += 1
        else
            v334 = true
        end

        if n22 < #p89 then
            if not p95() then
                return nil
            end

            local v335 = p89[n22 + 1]

            if v335.tokenType ~= "string" then
                if v335.text == "{" then
                    n21 += 1

                    local v337 = p89[n22 - 2 + 1]
                    local v338 = p89[n22 - 1 + 1]

                    if v338 ~= nil then
                        v338 = v338.text
                    end

                    local v339 = v338 == "="

                    if v339 then
                        local v340 = v49(v337)

                        if v340 then
                            local v341 = p89[n22 - 3 + 1]

                            v340 = v341 ~= nil and (v341.text == "local" or v341 ~= nil and v341.text == "const" and v341.tokenType == "keyword")
                        end

                        v339 = v340
                    end

                    if v339 then
                        table.insert(t32, {
                            name = v337.text,
                            braceDepth = n21
                        })
                    end
                elseif v335.text == "}" then
                    local v342 = t32[#t32 - 1 + 1]

                    if v342 ~= nil then
                        v342 = v342.braceDepth
                    end

                    if v342 == n21 then
                        t32[#t32] = nil
                    end

                    n21 = math.max(0, n21 - 1)
                else
                    local v344 = t32[#t32 - 1 + 1]
                    local v345 = p89[n22 - 1 + 1]

                    if v345 ~= nil then
                        v345 = v345.text
                    end

                    local v346 = p89[n22 + 1 + 1]
                    local v347 = (if v344 == nil then v344 else v344.braceDepth) == n21
                    local v348

                    if v347 then
                        local v349 = false

                        if v345 == "{" or v345 == "," or v345 == ";" then
                            v349 = v49(v335)
                        end

                        if v349 then
                            local v351 = (if v346 == nil then v346 else v346.text) == "="

                            if v351 then
                                local v352 = v346.untrackedPrefix ~= "~"

                                if v352 then
                                    local v353 = p89[n22 + 2 + 1]

                                    if v353 ~= nil then
                                        v353 = v353.text
                                    end

                                    v348 = v353 ~= "="
                                else
                                    v348 = v352
                                end
                            else
                                v348 = v351
                            end
                        else
                            v348 = v349
                        end
                    else
                        v348 = v347
                    end

                    if v348 then
                        t31[v344.name .. "." .. v335.text] = true
                    end
                end
            end

            continue
        end

        break
    end

    local v354 = false
    local n23 = 2

    while true do
        if v354 then
            n23 += 1
        else
            v354 = true
        end

        if not (n23 < #p89) then
            return t30
        end

        if p95() then
            local v355 = p89[n23 + 1]
            local v356 = p89[n23 - 1 + 1]
            local v357 = p89[n23 - 2 + 1]

            if v355.isWord and (v356.text == "." or v356.text == ":") and v357.isWord and p92[v357.startOffset] == nil and p92[v355.startOffset] == nil then
                local v358 = p89[n23 - 3 + 1]

                if v358 ~= nil then
                    v358 = v358.text
                end

                if v358 ~= "function" then
                    local v359 = n23 - 2

                    while v359 >= 2 and (p89[v359 - 1 + 1].text == "." or p89[v359 - 1 + 1].text == ":") and p89[v359 - 2 + 1].isWord do
                        v359 -= 2
                    end

                    local startOffset = p89[v359 + 1].startOffset
                    local v360 = sliceByOffset(p88, startOffset, v357.endOffset)
                    local v361 = p93.getMemberAccessRestriction(startOffset, v360, v355.text)

                    if v361 ~= nil then
                        local declaringType = v361.declaringType

                        if declaringType == nil then
                            declaringType = v357.text
                        end

                        table.insert(t30, (v19(v355, ScriptDiagnosticCode.INACCESSIBLE_MEMBER, "Member '" .. v355.text .. "' has " .. v361.visibility .. " visibility in '" .. declaringType .. "' and cannot be accessed here.", p94, ScriptDiagnosticSeverity.ERROR)))
                    else
                        local v362 = p93.getExpressionMembers(v357.startOffset, v357.text)
                        local v363 = p93.inferVariableType(v357.startOffset, v357.text)

                        if v362 ~= nil or v363 ~= nil or v222(v357.text, v357.startOffset, v357.scopeId, p90) == nil then
                            local v364 = if v362 == nil then v362 else v362.typeName

                            if v364 == nil then
                                v364 = if v363 ~= nil then v363 elseif p91[v357.text] ~= nil then v357.text else nil
                            end

                            local v365 = if v362 == nil then v362 else v362.instance

                            if v365 == nil then
                                v365 = v363 ~= nil
                            end

                            if v364 ~= nil and (v362 ~= nil or hasScriptLanguageType(v364, v365)) then
                                local v366 = if v362 == nil then v362 else v362.items

                                if v366 == nil then
                                    v366 = getScriptLanguageCompletions(v364, v365)
                                end

                                local t34 = {}
                                local v367 = #t34

                                table.move(v366, 1, #v366, v367 + 1, t34)

                                local v368

                                for v369, v370 in t34 do
                                    local _ = v369 - 1

                                    if v370.label == v355.text == true then
                                        v368 = v370
                                        break
                                    end

                                    v368 = nil
                                end

                                local v371 = v357.text .. "." .. v355.text
                                local v372 = signatures[v371] ~= nil
                                local v373

                                if v372 then
                                    v373 = v372
                                else
                                    local v374 = t31[v371] ~= nil

                                    v373 = v374 and (if v362 == nil then v362 else v362.exact) ~= true
                                end

                                if not v373 then
                                    if v368 ~= nil then
                                        if v368.kind == "Method" then
                                            local v379 = p89[n23 + 1 + 1]

                                            if v379 ~= nil and v379.text == "(" and v379.untrackedPrefix == nil then
                                                local v380 = if v365 then ":" else "."

                                                if v356.text ~= v380 then
                                                    table.insert(t30, (v19(v356, ScriptDiagnosticCode.UNKNOWN_MEMBER, (if v365 then "Instance" else "Static") .. " method '" .. v364 .. "." .. v355.text .. "' must be called with '" .. v380 .. "' instead of '" .. v356.text .. "'.", p94, ScriptDiagnosticSeverity.ERROR)))
                                                end
                                            end
                                        end
                                    else
                                        local t35 = {}

                                        for _, v375 in v366 do
                                            t35[v375.label] = true
                                        end

                                        local v376 = v318(v355.text, t35, p95)

                                        if not p95() then
                                            return nil
                                        end

                                        local v377 = if v376 == nil then "" else " Did you mean '" .. v376 .. "'?"

                                        table.insert(t30, (v19(v355, ScriptDiagnosticCode.UNKNOWN_MEMBER, "Property '" .. v355.text .. "' does not exist on '" .. v364 .. "'." .. v377, p94, ScriptDiagnosticSeverity.ERROR)))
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

local function v384(p96, p97, p98, p99, p100) -- line: 2099
    -- upvalues: ScriptDiagnosticCode (copy), sliceByOffset (copy), v19 (copy)
    local t36 = {}
    local signatures = p98.signatures
    local n24 = 0
    local v385 = false

    while true do
        if v385 then
            n24 += 1
        else
            v385 = true
        end

        if n24 < #p97 then
            if not p100() then
                return nil
            end

            local v386 = p97[n24 + 1]

            if v386.isWord then
                local v387 = n24 - 1
                local v388 = p97[v387 + 1]

                if v388 ~= nil then
                    v388 = v388.text
                end

                local v389 = false

                if v388 == ":" then
                    v389 = true
                elseif v388 == "." then
                    local v390 = p97[v387 - 1 + 1]

                    if v390 ~= nil then
                        v390 = v390.text
                    end

                    local v391 = v390 ~= "."

                    if v391 then
                        local v392 = p97[v387 + 1 + 1]

                        if v392 ~= nil then
                            v392 = v392.text
                        end

                        v389 = v392 ~= "."
                    else
                        v389 = v391
                    end
                end

                if not v389 then
                    local v393 = p97[n24 - 1 + 1]

                    if v393 ~= nil then
                        v393 = v393.text
                    end

                    local v394 = v393 == "function"

                    if not v394 then
                        local v395 = p97[n24 + 1 + 1]

                        v394 = v395 ~= nil and v395.text == "(" and v395.untrackedPrefix == nil
                    end

                    if not v394 then
                        local v396 = signatures[v386.text]

                        if v396 ~= nil then
                            v396 = v396.deprecated
                        end

                        if v396 ~= nil then
                            local v397 = if v396 == true then "" else " " .. v396

                            table.insert(t36, (v19(v386, ScriptDiagnosticCode.DEPRECATED_SYMBOL, "'" .. v386.text .. "' is deprecated." .. v397, p99)))
                        end
                    end
                end
            end

            continue
        end

        break
    end

    local n25 = 2
    local v399 = false

    while true do
        if v399 then
            n25 += 1
        else
            v399 = true
        end

        if not (n25 < #p97) then
            return t36
        end

        if p100() then
            local v400 = p97[n25 + 1]
            local v401 = p97[n25 - 1 + 1]

            if v400.isWord and (v401.text == "." or v401.text == ":") then
                local v402 = p97[n25 + 1 + 1]
                local v403 = v402 ~= nil and v402.text == "(" and v402.untrackedPrefix == nil

                if not v403 then
                    local v404 = p97[n25 + 1 + 1]

                    if v404 ~= nil then
                        v404 = v404.text
                    end

                    v403 = v404 == "="
                end

                if not v403 then
                    local v405 = n25 - 2

                    while v405 >= 2 and (p97[v405 - 1 + 1].text == "." or p97[v405 - 1 + 1].text == ":") and p97[v405 - 2 + 1].isWord do
                        v405 -= 2
                    end

                    local v406 = sliceByOffset(p96, p97[v405 + 1].startOffset, p97[n25 - 2 + 1].endOffset)
                    local v407 = p98.getExpressionMembers(p97[v405 + 1].startOffset, v406)
                    local v408

                    if v407 ~= nil then
                        for v409, v410 in v407.items do
                            local _ = v409 - 1

                            if v410.label == v400.text == true then
                                v408 = v410
                                break
                            end

                            v408 = nil
                        end
                    else
                        v408 = v407
                    end

                    if (if v408 == nil then v408 else v408.deprecated) ~= nil then
                        local v411 = if v408.deprecated == true then "" else " " .. v408.deprecated
                        local DEPRECATED_SYMBOL = ScriptDiagnosticCode.DEPRECATED_SYMBOL

                        if v407 ~= nil then
                            v407 = v407.typeName
                        end

                        if v407 == nil then
                            v407 = p97[n25 - 2 + 1].text
                        end

                        table.insert(t36, (v19(v400, DEPRECATED_SYMBOL, "'" .. v407 .. "." .. v400.text .. "' is deprecated." .. v411, p99)))
                    end
                end
            end

            continue
        end

        break
    end

    return nil
end

local function v413(p101, p102) -- line: 2224
    local v414 = p101[p102 + 1]

    if v414 == nil or v414.text ~= "(" or v414.untrackedPrefix ~= nil then
        return nil
    end

    local v415 = p102 - 1
    local v416 = p101[v415 + 1]

    if v416 ~= nil then
        v416 = v416.isWord
    end

    if not v416 then
        return nil
    end

    local v417 = p101[v415 + 1].text
    local v418 = v417

    while v415 >= 2 and (p101[v415 - 1 + 1].text == "." or p101[v415 - 1 + 1].text == ":") and p101[v415 - 2 + 1].isWord do
        local text = p101[v415 - 1 + 1].text

        v415 -= 2
        v417 = p101[v415 + 1].text .. "." .. v417
        v418 = p101[v415 + 1].text .. text .. v418
    end

    local t37 = {
        path = v417,
        expression = v418
    }
    local v419 = p101[p102 - 2 + 1]

    if v419 ~= nil then
        v419 = v419.text
    end

    t37.usesColon = v419 == ":"
    t37.startIndex = v415

    return t37
end

local function v420(p103, p104) -- line: 2258
    local t38 = {}
    local t39 = {}
    local n26 = 0
    local v421 = false

    while true do
        if v421 then
            n26 += 1
        else
            v421 = true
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
            local v422 = #t38
            local v423 = t38[v422]

            t38[v422] = nil

            if v423 ~= nil then
                t39[v423] = n26
            end
        end
    end

    return nil
end

local function v424(p105, p106, p107) -- line: 2295
    local t40 = {}
    local v425 = p106 + 1
    local scopeId = p105[p106 + 1].scopeId
    local n27 = 0
    local n28 = 0
    local n29 = 0
    local v426 = false
    local v427 = v425
    local v428 = false

    while true do
        if v428 then
            v427 += 1
        else
            v428 = true
        end

        local v429 = false
        local v430 = false
        local v431 = false
        local v432 = false
        local v433 = false
        local v434 = false
        local v435 = false
        local v436 = false
        local v437 = false
        local v438 = false
        local v439 = false

        if v427 < p107 then
            v429 = true
        else
            v439 = true
        end

        local v440, text

        if v429 then
            v440 = p105[v427 + 1]
            text = v440.text

            if text == "(" then
                v431 = true
            else
                v430 = true
            end
        end

        v429 = false

        if v430 then
            if text == ")" then
                v432 = true
            else
                v429 = true
            end
        end

        v430 = false

        if v429 then
            if text == "[" then
                v433 = true
            else
                v430 = true
            end
        end

        v429 = false

        if v430 then
            if text == "]" then
                v434 = true
            else
                v429 = true
            end
        end

        v430 = false

        if v429 then
            if text == "{" then
                v435 = true
            else
                v430 = true
            end
        end

        v429 = false

        if v430 then
            if text == "}" then
                v436 = true
            else
                v429 = true
            end
        end

        v430 = false

        if v429 then
            if v440.isWord then
                v430 = true
            else
                v437 = true
            end
        end

        v429 = false

        if v430 then
            if text == "function" then
                v429 = true
            else
                v437 = true
            end
        end

        v430 = false

        local v441, v442, v443, v444, v445

        if v437 then
            if text == "," then
                v430 = true
            else
                v445 = v425
                v441 = n27
                v442 = n28
                v443 = n29
                v444 = v426
                v439 = false
            end
        end

        v437 = false

        if v430 then
            if n27 == 0 then
                v437 = true
            else
                v445 = v425
                v441 = n27
                v442 = n28
                v443 = n29
                v444 = v426
                v439 = false
            end
        end

        v430 = false

        if v437 then
            if n28 == 0 then
                v430 = true
            else
                v445 = v425
                v441 = n27
                v442 = n28
                v443 = n29
                v444 = v426
                v439 = false
            end
        end

        v437 = false

        if v430 then
            if n29 == 0 then
                v437 = true
            else
                v445 = v425
                v441 = n27
                v442 = n28
                v443 = n29
                v444 = v426
                v439 = false
            end
        end

        v430 = false

        if v437 then
            if v426 then
                v430 = true
            else
                v438 = true
            end
        end

        v437 = false

        if v430 then
            if v440.scopeId == scopeId then
                v438 = true
            else
                v445 = v425
                v441 = n27
                v442 = n28
                v443 = n29
                v444 = v426
                v439 = false
            end
        end

        v430 = false

        if v438 then
            if v425 < v427 then
                v430 = true
            else
                v437 = true
            end
        end

        if v430 then
            local t41 = {
                firstIndex = v425,
                lastIndex = v427 - 1
            }

            v437 = true
            table.insert(t40, t41)
        end

        if v437 then
            v445 = v427 + 1
            v441 = n27
            v442 = n28
            v443 = n29
            v444 = false
            v439 = false
        end

        if v429 then
            v445 = v425
            v441 = n27
            v442 = n28
            v443 = n29
            v444 = true
            v439 = false
        end

        if v436 then
            v445 = v425
            v441 = n27
            v442 = n28
            v443 = n29 - 1
            v444 = v426
            v439 = false
        end

        if v435 then
            v445 = v425
            v441 = n27
            v442 = n28
            v443 = n29 + 1
            v444 = v426
            v439 = false
        end

        if v434 then
            v445 = v425
            v441 = n27
            v442 = n28 - 1
            v443 = n29
            v444 = v426
            v439 = false
        end

        if v433 then
            v445 = v425
            v441 = n27
            v442 = n28 + 1
            v443 = n29
            v444 = v426
            v439 = false
        end

        if v432 then
            v445 = v425
            v441 = n27 - 1
            v442 = n28
            v443 = n29
            v444 = v426
            v439 = false
        end

        if v431 then
            v445 = v425
            v441 = n27 + 1
            v442 = n28
            v443 = n29
            v444 = v426
            v439 = false
        end

        if v439 then
            break
        end

        v426 = v444
        v425 = v445
        n27 = v441
        n28 = v442
        n29 = v443
    end

    if v425 < p107 then
        table.insert(t40, {
            firstIndex = v425,
            lastIndex = p107 - 1
        })
    end

    return t40
end

local function v446(p108) -- line: 2353
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy)
    return if p108 ~= nil and not (#splitScriptAnnotationTypeTopLevel(p108, "|") > 1) then string.gsub(p108, "^%s*(.-)%s*$", "%1") else nil
end

local function v447(p109, p110, p111) -- line: 2359
    -- upvalues: getScriptInlineAsAnnotation (copy), sliceByOffset (copy)
    local v448 = p110[p111 + 1]

    if v448 ~= nil then
        v448 = v448.endOffset
    end

    if v448 ~= nil then
        local v449 = p110[p111 + 1 + 1]

        if v449 ~= nil then
            v449 = v449.startOffset
        end

        if v449 == nil then
            v449 = #p109
        end

        local v450 = sliceByOffset(p109, v448, v449)
        local v451 = string.find(v450, "\n", 1, true)

        if v451 ~= nil then
            v450 = string.sub(v450, 1, v451 - 1)
        end

        local v453 = getScriptInlineAsAnnotation(v450)

        if v453 ~= nil and string.gsub(sliceByOffset(v450, v453.endOffset), "^%s*(.-)%s*$", "%1") == "" then
            return v453.typeName
        end
    end

    return nil
end

local function v454(p112, p113, p114, p115, _) -- line: 2388
    -- upvalues: getAvailableScriptFunctionSignature (copy)
    local v455, v456 = string.match(p114.path, "^([%a_][%w_]*)%.(.+)$")

    if v455 == nil or v456 == nil then
        return nil
    end

    local v457 = p115.inferVariableType(p113[p114.startIndex + 1].startOffset, v455)

    return if v457 ~= nil then getAvailableScriptFunctionSignature(p112, v457 .. "." .. v456, true) else nil
end

local function v458(p117, p118, p119, p120, p121) -- line: 2396
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy), getAvailableScriptFunctionSignature (copy), getImplicitReceiverCallSignature (copy), v454 (copy)
    local v459 = p120.signatures[p119.path]

    if p119.usesColon then
        v459 = getImplicitReceiverCallSignature(v459)
    end

    v459 = v459 or p120.getCallSignature(p118[p119.startIndex + 1].startOffset, p119.expression) or v454(p117, p118, p119, p120, p121) or getAvailableScriptFunctionSignature(p117, p119.path)

    if v459 ~= nil then
        v459 = v459.returnType
    end

    return if v459 ~= nil and not (#splitScriptAnnotationTypeTopLevel(v459, "|") > 1) then string.gsub(v459, "^%s*(.-)%s*$", "%1") else nil
end

local function v460(p122, p123, p124, p125) -- line: 2408
    local text = p122[p124 + 1].text

    if text == "(" then
        local v461 = p123[p124]

        return if v461 ~= nil and v461 <= p125 then v461 else nil
    end

    local v462 = if text == "[" then "]" else "}"
    local n30 = 0
    local v463 = p124
    local v464 = false

    while true do
        if v464 then
            v463 += 1
        else
            v464 = true
        end

        if not (v463 <= p125) then
            return nil
        end

        local text2 = p122[v463 + 1].text
        local v465

        if text2 == text then
            v465 = n30 + 1
        elseif text2 == v462 then
            local v466 = n30 - 1

            if v466 == 0 then
                break
            else
                v465 = v466
            end
        else
            v465 = n30
        end

        n30 = v465
    end

    return v463
end

local function v467(p126, p127, p128, p129) -- line: 2449
    -- upvalues: t1 (copy), v460 (copy)
    local v468 = p126[p128 + 1]
    local v469 = p128 + 1
    local v470

    if v468.text == "(" or v468.text == "{" then
        local v471 = v460(p126, p127, p128, p129)

        if v471 == nil then
            return false
        end

        v470 = v471 + 1
    else
        local v472 = false

        if v468.isWord then
            if t1[v468.text] ~= nil or v468.text == "const" and v468.tokenType == "keyword" then
            else
                v470 = v469
                v472 = true
            end
        end

        if not v472 then
            if v468.tokenType ~= "string" then
                return false
            end

            v470 = v469
        end
    end

    while true do
        if not (v470 <= p129) then
            return true
        end

        local v473 = p126[v470 + 1]

        if v473.untrackedPrefix == nil then
            if v473.text == "." or v473.text == ":" then
                local v474 = p126[v470 + 1 + 1]

                if p129 < v470 + 1 or not v474.isWord or v474.untrackedPrefix ~= nil then
                    return false
                end

                v470 += 2
            elseif v473.text == "(" or v473.text == "[" or v473.text == "{" then
                local v475 = v460(p126, p127, v470, p129)

                if v475 == nil then
                    return false
                end

                v470 = v475 + 1
            else
                if v473.tokenType ~= "string" then
                    return false
                end

                v470 += 1
            end

            continue
        end

        break
    end

    return false
end

local v476

v476 = function(p130, p131, p132, p133, p134, p135, p136, p137) -- line: 2488
    -- upvalues: v476 (ref), splitScriptAnnotationTypeTopLevel (copy), getScriptLanguageMember (copy), v413 (copy), v447 (copy), v458 (copy), v467 (copy)
    local v477 = if p136 == nil then 0 else p136

    if v477 > 8 or p134 < p133 then
        return nil
    end

    local v478 = v447(p130, p131, p134)

    if v478 ~= nil then
        return v478
    end

    local v479 = p131[p133 + 1]

    if v479.untrackedPrefix ~= nil and string.sub(v479.untrackedPrefix, -1) == "#" and v467(p131, p132, p133, p134) then
        return "number"
    end

    if p133 == p134 then
        if v479.tokenType == "string" then
            return "string"
        end

        if v479.tokenType == "number" then
            return "number"
        end

        if v479.text == "true" or v479.text == "false" then
            return "boolean"
        end

        if v479.text == "nil" then
            return "nil"
        end

        if v479.isWord then
            return p135.inferVariableType(v479.startOffset, v479.text)
        end
    end

    if p134 == p133 + 2 and v479.isWord and (p131[p133 + 1 + 1].text == "." or p131[p133 + 1 + 1].text == ":") and p131[p134 + 1].isWord then
        local v480 = p135.inferVariableType(v479.startOffset, v479.text)
        local v482 = getScriptLanguageMember(if v480 == nil then v479.text else v480, p131[p134 + 1].text, v480 ~= nil)

        if v482 ~= nil then
            v482 = v482.type
        end

        return if v482 ~= nil and not (#splitScriptAnnotationTypeTopLevel(v482, "|") > 1) then string.gsub(v482, "^%s*(.-)%s*$", "%1") else nil
    end

    if v479.text == "(" and p132[p133] == p134 then
        return v476(p130, p131, p132, p133 + 1, p134 - 1, p135, v477 + 1, p137)
    end

    local v483 = false
    local v484 = p133 + 1

    while true do
        if v483 then
            v484 += 1
        else
            v483 = true
        end

        if v484 <= p134 then
            if p131[v484 + 1].text ~= "(" then
                continue
            end

            local v485 = v413(p131, v484)

            if (if v485 == nil then v485 else v485.startIndex) ~= p133 or p132[v484] ~= p134 then
                break
            end

            return (v458(p130, p131, v485, p135, p137))
        end

        break
    end

    return nil
end

local v486

v486 = function(p138, p139, p140, p141, p142) -- line: 2577
    -- upvalues: v486 (ref)
    local v487 = if p142 == nil then 0 else p142

    if v487 > 8 or p141 < p140 then
        return nil
    end

    local v488 = p138[p140 + 1]

    if not (v488.untrackedPrefix ~= nil and string.sub(v488.untrackedPrefix, -1) == "#") then
        if p140 == p141 then
            if v488.tokenType == "string" then
                local v490 = string.sub(v488.text, 1, 1)

                if (v490 == "\"" or v490 == "'" or v490 == "`") and string.sub(v488.text, -1) == v490 and string.find(v488.text, "\\", 1, true) == nil and (v490 ~= "`" or string.find(v488.text, "{", 1, true) == nil) then
                    return (string.sub(v488.text, 2, -2))
                end
            end

            if v488.tokenType == "number" then
                return (tonumber((string.gsub(v488.text, "_", ""))))
            end

            if v488.text == "true" then
                return true
            end

            if v488.text == "false" then
                return false
            end
        end

        if v488.text == "(" and p139[p140] == p141 then
            return v486(p138, p139, p140 + 1, p141 - 1, v487 + 1)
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

local function v492(p143, p144, p145) -- line: 2647
    -- upvalues: t43 (copy), t45 (copy)
    local v493 = p143[p144 + 1]
    local v494 = p144 + p145
    local v495, v496
    local n31 = 0

    while v494 >= 0 do
        local text, v497, v498

        if v494 < #p143 then
            local v499 = p143[v494 + 1]

            if v499.line == v493.line then
                text = v499.text
                v497 = text == ")" or text == "]" or text == "}"
                v498 = false
            else
                v498 = true
            end
        else
            v498 = true
        end

        if v498 then
            break
        end

        local v500 = text == "(" or text == "[" or text == "{"
        local v501, v502

        if p145 == -1 then
            if v497 then
                v501 = n31 + 1
                v502 = false
            elseif v500 then
                if n31 == 0 then
                    v502 = true
                else
                    v501 = n31 - 1
                    v502 = false
                end
            else
                v501 = n31
                v502 = false
            end
        elseif v500 then
            v501 = n31 + 1
            v502 = false
        elseif v497 then
            if n31 == 0 then
                v502 = true
            else
                v501 = n31 - 1
                v502 = false
            end
        else
            v501 = n31
            v502 = false
        end

        if v502 or v501 == 0 and (t45[text] ~= nil or t43[text] ~= nil) then
            break
        end

        n31 = v501
        v495 = if v495 ~= nil then math.min(v495, v494) else v494
        v496 = if v496 ~= nil then math.max(v496, v494) else v494
        v494 += p145
    end

    return if v495 ~= nil and v496 ~= nil then {
        firstIndex = v495,
        lastIndex = v496
    } else nil
end

local v503

local function v504(p146, p147, p148) -- line: 2693
    -- upvalues: v503 (ref)
    local v505 = v503(p147)
    local v506 = v503(p148)

    if v505 == "number" and v506 == "number" then
        return "number"
    end

    if v505 == "vector2" and v506 == "vector2" then
        return "Vector2"
    end

    if v505 == "vector3" and v506 == "vector3" then
        return "Vector3"
    end

    return if (p146 == "+" or p146 == "-") and v505 == "cframe" and v506 == "vector3" then "CFrame" else nil
end

local function v507(p149, p150, p151, p152, p153, p154) -- line: 2710
    -- upvalues: v476 (ref), ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy), getScriptAnnotationOperatorReturnType (copy), isScriptCustomTableType (copy), v19 (copy), t43 (copy), t44 (copy), v492 (copy), v504 (copy)
    local t46 = {}
    local n32 = 0
    local v508 = false

    repeat
        if v508 then
            n32 += 1
        else
            v508 = true
        end

        if not (n32 < #p150) then
            return t46
        end

        local v509 = false
        local v510 = false
        local v511 = false
        local v512 = false
        local v513 = false

        if p154() then
            v509 = true
        else
            v513 = true
        end

        local v514

        if v509 then
            v514 = p150[n32 + 1]

            if t43[v514.text] ~= nil then
                v510 = true
            else
                v513 = false
            end
        end

        v509 = false

        if v510 then
            if v514.untrackedPrefix ~= nil then
                v509 = true
            else
                v511 = true
            end
        end

        v510 = false

        if v509 then
            if string.find(v514.untrackedPrefix, "[%*/%%%^]") ~= nil then
                v513 = false
            else
                v511 = true
            end
        end

        v509 = false

        local v515, v516

        if v511 then
            v515 = v492(p150, n32, -1)
            v516 = v492(p150, n32, 1)

            if v515 ~= nil then
                v509 = true
            else
                v513 = false
            end
        end

        v511 = false

        if v509 then
            if v516 ~= nil then
                v511 = true
            else
                v513 = false
            end
        end

        v509 = false

        local v517, v518

        if v511 then
            v517 = v476(p149, p150, p151, v515.firstIndex, v515.lastIndex, p152, 0, p153.autocompleteWorkspace)
            v518 = v476(p149, p150, p151, v516.firstIndex, v516.lastIndex, p152, 0, p153.autocompleteWorkspace)

            if v517 ~= nil then
                v509 = true
            else
                v513 = false
            end
        end

        v511 = false

        if v509 then
            if v518 ~= nil then
                v511 = true
            else
                v513 = false
            end
        end

        v509 = false

        local v519

        if v511 then
            local v520 = getScriptAnnotationOperatorReturnType(p149, v517, v514.text, v518, p153.autocompleteWorkspace)

            if v520 ~= nil then
                v519 = v520
                v510 = true
            else
                v509 = true
            end
        end

        v511 = false

        if v509 then
            v519 = getScriptAnnotationOperatorReturnType(p149, v518, v514.text, v517, p153.autocompleteWorkspace)
            v510 = true
        end

        v509 = false

        if v510 then
            if v519 ~= nil then
                v513 = false
            else
                v509 = true
            end
        end

        v510 = false

        if v509 then
            if v504(v514.text, v517, v518) ~= nil then
                v513 = false
            else
                v510 = true
            end
        end

        v509 = false

        local v521

        if v510 then
            local v522 = isScriptCustomTableType(p149, v517, p153.autocompleteWorkspace)

            if v522 then
                v521 = v522
                v511 = true
            else
                v509 = true
            end
        end

        v510 = false

        if v509 then
            v521 = isScriptCustomTableType(p149, v518, p153.autocompleteWorkspace)
            v511 = true
        end

        v509 = false

        local v523

        if v511 then
            local v524 = not v521

            if v524 then
                v509 = true
            else
                v523 = v524
                v510 = true
            end
        end

        v511 = false

        if v509 then
            if t44[v514.text] ~= nil then
                v511 = true
            else
                v512 = true
            end
        end

        v509 = false

        local v525

        if v511 then
            v525 = true
            v509 = true
        end

        if v512 then
            v525 = false
            v509 = true
        end

        if v509 then
            v523 = not v525
            v510 = true
        end

        v509 = false

        if v510 then
            if v523 then
                v513 = false
            else
                v509 = true
            end
        end

        if v509 then
            local v526 = v19(v514, ScriptDiagnosticCode.OPERATOR_TYPE_MISMATCH, "Operator '" .. v514.text .. "' cannot be used with " .. v517 .. " and " .. v518 .. ".", p153, ScriptDiagnosticSeverity.ERROR)

            v513 = false
            table.insert(t46, v526)
        end
    until v513

    return nil
end

v503 = function(p155) -- line: 2770
    local v527 = string.gsub(p155, "^%s*(.-)%s*$", "%1")
    local lower = string.lower

    if v527 == "bool" then
        v527 = "boolean"
    end

    return lower(v527)
end

local function v528(p156, p157, p158) -- line: 2774
    -- upvalues: resolveScriptAnnotationType (copy)
    local v529 = resolveScriptAnnotationType(p156, p157)

    if p158.autocompleteWorkspace == nil then
        return v529
    end

    local n33 = 0
    local v530 = false

    while true do
        if v530 then
            n33 += 1
        else
            v530 = true
        end

        if n33 < 4 then
            local v531 = v529

            for _, v532 in p158.autocompleteWorkspace.scripts do
                v531 = resolveScriptAnnotationType(v532, v531)
            end

            if v531 == v529 then
                v529 = v531
                break
            end

            v529 = v531
            continue
        end

        break
    end

    return v529
end

local function v533(p159, p160, p161) -- line: 2802
    -- upvalues: getScriptAnnotationEnumValues (copy), v528 (copy)
    local t47 = {}
    local v534 = v528(p159, p160, p161)

    local function v535(p162) -- line: 2805
        -- upvalues: p160 (copy), t47 (copy), v534 (copy), getScriptAnnotationEnumValues (copy)
        for _, v536 in { p160, v534 } do
            local v537 = getScriptAnnotationEnumValues(p162, v536)

            if v537 ~= nil then
                for v538 in v537 do
                    t47[v538] = true
                end
            end
        end
    end

    v535(p159)

    if p161.autocompleteWorkspace ~= nil then
        for _, v539 in p161.autocompleteWorkspace.scripts do
            v535(v539)
        end
    end

    return if next(t47) ~= nil then t47 else nil
end

local function v540(p163, p164, p165, p166, p167, p168) -- line: 2823
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy), getArrayElementType (copy), isScriptCustomTableType (copy), isScriptEnumLiteral (copy), v503 (ref), v528 (copy), v533 (copy)
    local v541 = v503(p165)
    local v542 = v528(p163, p164, p167)
    local v543 = v541 == "nil"

    if v543 then
        if p166 then
            v543 = p166
        else
            local v544 = splitScriptAnnotationTypeTopLevel(v542, "|")

            local function v545(p169) -- line: 2831
                return string.sub(string.gsub(p169, "^%s*(.-)%s*$", "%1"), -1) == "?"
            end

            v543 = false

            for v547, v548 in v544 do
                local _ = v547 - 1

                if string.sub(string.gsub(v548, "^%s*(.-)%s*$", "%1"), -1) == "?" then
                    v543 = true
                    break
                end

                v543 = false
            end
        end
    end

    if v543 then
        return true
    end

    for _, v550 in splitScriptAnnotationTypeTopLevel(v542, "|") do
        local v551 = string.gsub(string.gsub(v550, "^%s*(.-)%s*$", "%1"), "%?$", "")
        local v552 = v503(v551)
        local v553 = string.gsub(string.gsub(p165, "^%s*(.-)%s*$", "%1"), "%?$", "")
        local v554 = getArrayElementType(v551)
        local v555 = getArrayElementType(v553)
        local v556 = v552 == v541 or v552 == "any" or v552 == "unknown" or (if v554 == nil or v555 == nil then v552 == "table" and (v555 ~= nil or isScriptCustomTableType(p163, v553, p167.autocompleteWorkspace)) else v503(v554) == "any" or v503(v554) == "unknown" or v503(v554) == v503(v555) or v552 == "table" and (v555 ~= nil or isScriptCustomTableType(p163, v553, p167.autocompleteWorkspace)))

        if not v556 then
            v556 = p168 ~= nil

            if v556 then
                v556 = isScriptEnumLiteral(v551, p168) == true

                if not v556 then
                    local v557 = v533(p163, v551, p167)

                    if v557 ~= nil then
                        v557 = v557[p168] ~= nil
                    end

                    v556 = v557 == true
                end
            end
        end

        if v556 then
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

local function v558(p170, p171, p172, p173) -- line: 2893
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy), v503 (ref), v528 (copy), v533 (copy), t48 (copy)
    local v559 = v503(p172)

    for _, v560 in splitScriptAnnotationTypeTopLevel(v528(p170, p171, p173), "|") do
        local v561 = string.gsub(v560, "%?$", "")

        if v533(p170, v561, p173) == nil then
            local v562 = v503(v561)

            if v562 ~= v559 and t48[v562] == nil then
                return false
            end
        end
    end

    return true
end

local function v563(p174) -- line: 2909
    if string.sub(p174, 1, 1) ~= "(" or string.sub(p174, -1) ~= ")" then
        return nil
    end

    local n34 = 0
    local n35 = 1
    local v564 = false

    while true do
        if v564 then
            n35 += 1
        else
            v564 = true
        end

        if not (n35 <= #p174) then
            return (string.sub(p174, 2, -2))
        end

        local v565 = string.sub(p174, n35, n35)
        local v566

        if v565 == "(" then
            v566 = n34 + 1
        elseif v565 == ")" then
            local v567 = n34 - 1

            if v567 == 0 and n35 < #p174 then
                break
            else
                v566 = v567
            end
        else
            v566 = n34
        end

        n34 = v566
    end

    return nil
end

local v568

v568 = function(p175) -- line: 2940
    -- upvalues: v568 (ref), splitScriptAnnotationTypeTopLevel (copy), v563 (copy)
    for v569, v570 in (splitScriptAnnotationTypeTopLevel(p175, "|")) do
        local _ = v569 - 1
        local v571 = string.gsub(v570, "^%s*(.-)%s*$", "%1")
        local v572 = v563(v571)

        if if v572 == nil then v571 == "nil" or v571 == "any" or v571 == "unknown" or string.sub(v571, -1) == "?" else v568(v572) then
            return true
        end
    end

    return false
end

local function v573(p176) -- line: 2967
    -- upvalues: v568 (ref)
    local v574 = p176.parameters or {}
    local v575 = if p176.variadic then #v574 - 1 else #v574
    local n36 = 0
    local n37 = 0
    local v576 = false

    while true do
        if v576 then
            n37 += 1
        else
            v576 = true
        end

        if not (n37 < v575) then
            break
        end

        local v577 = v574[n37 + 1]

        if v577.optional ~= true and not v568(v577.type) then
            n36 = n37 + 1
        end
    end

    return n36
end

local function v578(p177, p178) -- line: 2994
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy), v573 (copy)
    local v579 = p178 ~= nil and p178
    local parameters = p177.parameters

    if parameters == nil then
        return nil
    end

    if v579 then
        local v580 = if p177.variadic then 1e999 else p177.parameterCount

        return {
            minimum = v573(p177),
            maximum = v580
        }
    end

    local function v581(p179) -- line: 3009
        -- upvalues: splitScriptAnnotationTypeTopLevel (copy)
        local v582 = p179.optional ~= true

        if v582 then
            local v583 = splitScriptAnnotationTypeTopLevel(p179.type, "|")

            local function v584(p180) -- line: 3013
                local v585 = string.gsub(p180, "^%s*(.-)%s*$", "%1")

                if v585 == "nil" then
                    return true
                end

                return string.sub(v585, -1) == "?"
            end

            local v586 = false

            for v587, v588 in v583 do
                local _ = v587 - 1
                local v589 = string.gsub(v588, "^%s*(.-)%s*$", "%1")

                if v589 == "nil" or string.sub(v589, -1) == "?" then
                    v586 = true
                    break
                end
            end

            v582 = not v586
        end

        return v582
    end

    local t49 = {}
    local n38 = 0

    for v590, v591 in parameters do
        if v581(v591, v590 - 1, parameters) == true then
            n38 += 1
            t49[n38] = v591
        end
    end

    local v592 = #t49

    if p177.variadic then
        v592 = math.max(0, v592 - 1)
    end

    return {
        minimum = v592,
        maximum = if p177.variadic then 1e999 else p177.parameterCount
    }
end

local function v594(p181, p182) -- line: 3049
    -- upvalues: v578 (copy)
    local v595 = p182 ~= nil and p182
    local t51 = {}
    local t52 = {}

    for _, v596 in p181 do
        local v597 = v578(v596, v595)

        if v597 ~= nil then
            local v598 = if v597.minimum == v597.maximum then tostring(v597.minimum) elseif v597.maximum == 1e999 then "at least " .. tostring(v597.minimum) else tostring(v597.minimum) .. "-" .. tostring(v597.maximum)

            if t52[v598] == nil then
                t52[v598] = true
                table.insert(t51, v598)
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

local function v600(p183, p184, p185) -- line: 3082
    -- upvalues: t53 (copy), t54 (copy)
    local v601 = p183[p184.startIndex + 1]
    local v602 = p183[p184.startIndex - 1 + 1]
    local v603 = v602 ~= nil and v602.line == v601.line

    v603 = v603 and t54[v602.text] == nil

    if v603 then
        return false
    end

    local v604 = p183[p185 + 1]
    local v605 = p183[p185 + 1 + 1]
    local v606 = v605 == nil or v605.line > v604.line

    if not v606 then
        v606 = t53[v605.text] ~= nil
    end

    return v606
end

local function v607(p186, p187, p188, p189, p190, p191) -- line: 3102
    -- upvalues: v476 (ref), v486 (ref), ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy), getAvailableScriptFunctionSignature (copy), getImplicitReceiverCallSignature (copy), getScriptCallableSignatures (copy), specializeScriptFunctionSignature (copy), v19 (copy), v413 (copy), v424 (copy), v447 (copy), v454 (copy), v540 (copy), v558 (copy), v578 (copy), v594 (copy), v600 (copy)
    local t55 = {}
    local signatures = p189.signatures
    local n39 = 0
    local v608 = false

    while true do
        if v608 then
            n39 += 1
        else
            v608 = true
        end

        if not (n39 < #p187) then
            return t55
        end

        if p191() then
            local v609, v610

            if p187[n39 + 1].text == "(" then
                v609 = v413(p187, n39)

                if v609 ~= nil then
                    v610 = p187[v609.startIndex - 1 + 1]

                    if v610 ~= nil then
                        v610 = v610.text
                    end

                    if v610 ~= "function" then
                        local v611 = p189.getCallSignature(p187[v609.startIndex + 1].startOffset, v609.expression)
                        local v612 = signatures[v609.path]
                        local v613 = if v609.usesColon then getImplicitReceiverCallSignature(v612) else v612
                        local v614 = v613 or v611 or v454(p186, p187, v609, p189, p190.autocompleteWorkspace) or getAvailableScriptFunctionSignature(p186, v609.path)

                        if v614 ~= nil then
                            local v615 = v614.deprecated ~= nil

                            if v615 then
                                local v616 = p187[v609.startIndex - 1 + 1]

                                if v616 ~= nil then
                                    v616 = v616.text
                                end

                                v615 = v616 ~= "function"
                            end

                            if v615 then
                                local v617 = if v614.deprecated == true then "" else " " .. v614.deprecated

                                table.insert(t55, (v19(p187[v609.startIndex + 1], ScriptDiagnosticCode.DEPRECATED_SYMBOL, "'" .. v609.path .. "' is deprecated." .. v617, p190)))
                            end

                            local v619 = signatures[v609.path] ~= nil or v611 ~= nil
                            local v620 = p188[n39]

                            if v620 ~= nil then
                                if v614.nodiscard == true and v600(p187, v609, v620) then
                                    table.insert(t55, (v19(p187[v609.startIndex + 1], ScriptDiagnosticCode.IGNORED_RETURN_VALUE, "Return value of '" .. v609.path .. "' must be used.", p190)))
                                end

                                if not (v620 - n39 > 2048) then
                                    local v622 = v424(p187, n39, v620)
                                    local v623 = getScriptCallableSignatures(v614)

                                    local function v624(p192) -- line: 3176
                                        return p192.parameters ~= nil
                                    end

                                    local t56 = {}
                                    local n40 = 0

                                    for v625, v626 in v623 do
                                        local _ = v625 - 1

                                        if v626.parameters ~= nil == true then
                                            n40 += 1
                                            t56[n40] = v626
                                        end
                                    end

                                    if #t56 ~= 0 then
                                        local v627 = v613 ~= nil

                                        if v627 then
                                            local usesColon = v609.usesColon

                                            if not usesColon then
                                                local parameters

                                                if v612 ~= nil then
                                                    parameters = v612.parameters

                                                    if parameters ~= nil then
                                                        parameters = parameters[1]

                                                        if parameters ~= nil then
                                                            parameters = parameters.name
                                                        end
                                                    end
                                                else
                                                    parameters = v612
                                                end

                                                usesColon = parameters ~= "self"
                                            end

                                            v627 = usesColon
                                        end

                                        local t57 = {}
                                        local n41 = 0

                                        for v628, v629 in t56 do
                                            local _ = v628 - 1
                                            local v630 = v578(v629, v627)

                                            if (#v622 >= v630.minimum and #v622 <= v630.maximum) == true then
                                                n41 += 1
                                                t57[n41] = v629
                                            end
                                        end

                                        if #t57 == 0 then
                                            local v631 = v594(t56, v627)

                                            table.insert(t55, (v19(p187[n39 - 1 + 1], ScriptDiagnosticCode.ARGUMENT_COUNT_MISMATCH, "Function '" .. v609.path .. "' expects " .. v631 .. " argument" .. "s" .. ", but got " .. tostring(#v622) .. ".", p190, ScriptDiagnosticSeverity.ERROR)))
                                        else
                                            local t58 = {}
                                            local t59 = {}
                                            local n42 = 0
                                            local v635 = false

                                            while true do
                                                if v635 then
                                                    n42 += 1
                                                else
                                                    v635 = true
                                                end

                                                if n42 < #v622 then
                                                    if not p191() then
                                                        return nil
                                                    end

                                                    local v636 = v622[n42 + 1]
                                                    local v637 = v476(p186, p187, p188, v636.firstIndex, v636.lastIndex, p189, 0, p190.autocompleteWorkspace)

                                                    if v637 ~= nil then
                                                        t58[n42] = v637
                                                    end

                                                    local v638 = if v447(p186, p187, v636.lastIndex) == nil then v486(p187, p188, v636.firstIndex, v636.lastIndex) else nil

                                                    if v638 ~= nil then
                                                        t59[n42] = v638
                                                    end

                                                    continue
                                                end

                                                break
                                            end

                                            local v640 = table.create(#v622)

                                            for v641, _ in v622 do
                                                local v642 = v641 - 1

                                                v640[v641] = {
                                                    typeName = t58[v642],
                                                    literal = t59[v642]
                                                }
                                            end

                                            local v643 = getScriptCallableSignatures(specializeScriptFunctionSignature(v614, v640).signature)
                                            local t61 = {}
                                            local n43 = 0

                                            for v644, v645 in v643 do
                                                local _ = v644 - 1
                                                local v646 = false

                                                if v645.parameters ~= nil then
                                                    local v647 = v578(v645, v627)

                                                    v646 = #v622 >= v647.minimum and #v622 <= v647.maximum
                                                end

                                                if v646 == true then
                                                    n43 += 1
                                                    t61[n43] = v645
                                                end
                                            end

                                            local v648 = t61[1]
                                            local v649 = 0
                                            local t62 = {}
                                            local v650 = false

                                            while true do
                                                if v650 then
                                                    v649 += 1
                                                else
                                                    v650 = true
                                                end

                                                if v649 < #t61 then
                                                    if not p191() then
                                                        return nil
                                                    end

                                                    local v651 = t61[v649 + 1]
                                                    local parameters = v651.parameters
                                                    local t63 = {}
                                                    local n44 = 0
                                                    local v652 = false

                                                    while true do
                                                        if v652 then
                                                            n44 += 1
                                                        else
                                                            v652 = true
                                                        end

                                                        if not (n44 < #v622) then
                                                            break
                                                        end

                                                        local v653 = parameters[n44 + 1]

                                                        if not v653 then
                                                            v653 = if v651.variadic then parameters[#parameters - 1 + 1] else nil
                                                        end

                                                        if v653 ~= nil then
                                                            local v654 = t58[n44]
                                                            local v655 = v654 == nil or v619 and not v558(p186, v653.type, v654, p190)

                                                            if not v655 then
                                                                v655 = v540(p186, v653.type, v654, v653.optional == true, p190, t59[n44])
                                                            end

                                                            if not v655 then
                                                                table.insert(t63, n44)
                                                            end
                                                        end
                                                    end

                                                    if v649 == 0 or #t63 < #t62 then
                                                        v648 = v651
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
                                                local parameters = v648.parameters

                                                for _, v657 in t62 do
                                                    local v658 = parameters[v657 + 1]

                                                    if not v658 then
                                                        v658 = if v648.variadic then parameters[#parameters - 1 + 1] else nil
                                                    end

                                                    local v659 = v622[v657 + 1]
                                                    local v660 = t58[v657]

                                                    if v658 ~= nil and v660 ~= nil then
                                                        table.insert(t55, (v19(p187[v659.firstIndex + 1], ScriptDiagnosticCode.ARGUMENT_TYPE_MISMATCH, "Argument " .. tostring(v657 + 1) .. " of '" .. v609.path .. "' expects " .. v658.type .. ", but got " .. v660 .. ".", p190, ScriptDiagnosticSeverity.ERROR)))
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

local function v664(p193, p194) -- line: 3383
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

local function v665(p195) -- line: 3415
    local t65 = {}

    for v666 in p195 do
        t65[v666] = true
    end

    return t65
end

local function v667(p196) -- line: 3422
    local t66 = {
        all = p196.all
    }
    local t67 = {}

    for v668 in p196.disabled do
        t67[v668] = true
    end

    t66.disabled = t67

    local t68 = {}

    for v669 in p196.enabled do
        t68[v669] = true
    end

    t66.enabled = t68

    return t66
end

local function v670(p197, p198, p199) -- line: 3429
    for v671 in p198 do
        if v671 == "all" then
            p197.all = p199
            table.clear(p197.disabled)
            table.clear(p197.enabled)
        elseif p199 then
            p197.disabled[v671] = true
            p197.enabled[v671] = nil
        else
            p197.disabled[v671] = nil

            if p197.all then
                p197.enabled[v671] = true
            end
        end
    end
end

local function v672(p200) -- line: 3446
    -- upvalues: t64 (copy)
    local t69 = {}

    for _, v673 in string.split(p200, ",") do
        local v674 = string.lower((string.gsub(v673, "^%s*(.-)%s*$", "%1")))

        if v674 == "all" then
            t69.all = true
        else
            for _, v675 in t64[v674] or {} do
                t69[v675] = true
            end
        end
    end

    return t69
end

local function v676(p201, p202, p203) -- line: 3460
    -- upvalues: ScriptDiagnosticCode (copy), v670 (copy), v672 (copy)
    local t70 = {
        all = false,
        disabled = {},
        enabled = {}
    }
    local t71 = {}
    local t72 = {}
    local v677 = string.split(p201, "\n")
    local n45 = 0
    local v678 = false

    while true do
        if v678 then
            n45 += 1
        else
            v678 = true
        end

        if n45 < #v677 then
            if not p203() then
                return false
            end

            local v679 = n45 + 1
            local t73 = {
                all = t70.all
            }
            local t74 = {}

            for v680 in t70.disabled do
                t74[v680] = true
            end

            t73.disabled = t74

            local t75 = {}

            for v681 in t70.enabled do
                t75[v681] = true
            end

            t73.enabled = t75
            v670(t73, t72[v679] or {}, true)

            local v682, v683 = string.match(v677[n45 + 1], "^%s*%-%-%-%s*@diagnostic%s+([%a%-]+)%s*:%s*(.-)%s*$")

            if v682 ~= nil and v683 ~= nil then
                local v684 = v672(v683)

                if v682 == "disable" then
                    v670(t70, v684, true)
                    v670(t73, v684, true)
                elseif v682 == "enable" then
                    v670(t70, v684, false)
                    v670(t73, v684, false)
                elseif v682 == "disable-line" then
                    v670(t73, v684, true)
                elseif v682 == "disable-next-line" then
                    local v685 = t72[v679 + 1]

                    if v685 == nil then
                        v685 = {}
                        t72[v679 + 1] = v685
                    end

                    for v686 in v684 do
                        v685[v686] = true
                    end
                end
            end

            t71[v679] = t73
            continue
        end

        break
    end

    local v687 = false
    local v688 = #p202 - 1

    repeat
        if v687 then
            v688 -= 1
        else
            v687 = true
        end

        if not (v688 >= 0) then
            return true
        end

        local v689 = false
        local v690 = false
        local v691 = false
        local v692 = false
        local v693 = false
        local v694 = false
        local v695 = false

        if p203() then
            v689 = true
        else
            v695 = true
        end

        local v696

        if v689 then
            v696 = p202[v688 + 1]

            if v696.code == ScriptDiagnosticCode.INVALID_LUA_SYNTAX then
                v695 = false
            else
                v690 = true
            end
        end

        v689 = false

        if v690 then
            if v696.code == ScriptDiagnosticCode.SCRIPT_TOO_LONG then
                v695 = false
            else
                v689 = true
            end
        end

        v690 = false

        local v697

        if v689 then
            v697 = t71[v696.startLine]

            if v697 ~= nil then
                v690 = true
            else
                v691 = true
            end
        end

        v689 = false

        local v698

        if v690 then
            v698 = true
            v689 = true
        end

        v690 = false

        if v691 then
            v698 = false
            v689 = true
        end

        v691 = false

        local v699

        if v689 then
            if v698 then
                v691 = true
            else
                v699 = v698
                v690 = true
            end
        end

        v689 = false

        if v691 then
            if v697.disabled[v696.code] ~= nil then
                v689 = true
            else
                v692 = true
            end
        end

        v691 = false

        local v700

        if v689 then
            v700 = true
            v691 = true
        end

        v689 = false

        if v692 then
            v700 = false
            v691 = true
        end

        v692 = false

        local v701

        if v691 then
            if v700 then
                v701 = v700
                v689 = true
            else
                v692 = true
            end
        end

        v691 = false

        local v702

        if v692 then
            local all = v697.all

            if all then
                v691 = true
            else
                v702 = all
                v693 = true
            end
        end

        v692 = false

        if v691 then
            if v697.enabled[v696.code] ~= nil then
                v692 = true
            else
                v694 = true
            end
        end

        v691 = false

        local v703

        if v692 then
            v703 = true
            v691 = true
        end

        if v694 then
            v703 = false
            v691 = true
        end

        if v691 then
            v702 = not v703
            v693 = true
        end

        v691 = false

        if v693 then
            v701 = v702
            v689 = true
        end

        if v689 then
            v699 = v701
            v690 = true
        end

        if v690 then
            if v699 then
                v691 = true
            else
                v695 = false
            end
        end

        if v691 then
            v695 = false
            table.remove(p202, v688 + 1)
        end
    until v695

    return false
end

local function v704(p204, p205) -- line: 3561
    if #p204 < 2 then
        return true
    end

    local v705 = p204
    local v706 = {}
    local v707 = 1
    local v708 = false

    while true do
        if v708 then
            v707 *= 2
        else
            v708 = true
        end

        if v707 < #p204 then
            local n46 = 0
            local v709 = false

            while true do
                if v709 then
                    n46 += v707 * 2
                else
                    v709 = true
                end

                if n46 < #p204 then
                    local v712 = math.min(n46 + v707, #p204)
                    local v715 = math.min(n46 + v707 * 2, #p204)
                    local v716 = n46
                    local v717 = v712
                    local v718 = n46

                    while true do
                        local v719, v720, v721, v722, v723, v724, v725

                        if v716 < v712 then
                            if not p205() then
                                return false
                            end

                            local v726 = true

                            if v715 <= v717 then
                                v726 = false
                            elseif v716 < v712 then
                                v719 = v705[v716 + 1]
                                v720 = v705[v717 + 1]
                                v721 = v719.startLine < v720.startLine or v719.startLine == v720.startLine and v719.startColumn <= v720.startColumn
                                v726 = not v721
                            end

                            if v726 then
                                v724 = v718 + 1
                                v725 = v717 + 1
                                v706[v718 + 1] = v705[v717 + 1]
                                v718 = v724
                                v717 = v725
                            else
                                v722 = v718 + 1
                                v723 = v716 + 1
                                v706[v718 + 1] = v705[v716 + 1]
                                v718 = v722
                                v716 = v723
                            end

                            continue
                        end

                        if v717 < v715 then
                            if not p205() then
                                return false
                            end

                            if v715 <= v717 then
                                v722 = v718 + 1
                                v723 = v716 + 1
                                v706[v718 + 1] = v705[v716 + 1]
                                v718 = v722
                                v716 = v723
                            elseif v716 < v712 then
                                v719 = v705[v716 + 1]
                                v720 = v705[v717 + 1]
                                v721 = v719.startLine < v720.startLine or v719.startLine == v720.startLine and v719.startColumn <= v720.startColumn

                                if v721 then
                                    v722 = v718 + 1
                                    v723 = v716 + 1
                                    v706[v718 + 1] = v705[v716 + 1]
                                    v718 = v722
                                    v716 = v723
                                else
                                    v724 = v718 + 1
                                    v725 = v717 + 1
                                    v706[v718 + 1] = v705[v717 + 1]
                                    v718 = v724
                                    v717 = v725
                                end
                            else
                                v724 = v718 + 1
                                v725 = v717 + 1
                                v706[v718 + 1] = v705[v717 + 1]
                                v718 = v724
                                v717 = v725
                            end

                            continue
                        end

                        break
                    end

                    continue
                end

                break
            end

            v705, v706 = v706, v705
            continue
        end

        break
    end

    if v705 == p204 then
        return true
    end

    local n47 = 0
    local v727 = false

    while true do
        if v727 then
            n47 += 1
        else
            v727 = true
        end

        if not (n47 < #v705) then
            return true
        end

        if p205() then
            p204[n47 + 1] = v705[n47 + 1]
            continue
        end

        break
    end

    return false
end

local function v728() -- line: 3647
    return {
        declarations = {},
        declarationOffsets = {},
        diagnostics = {}
    }
end

local function v729() -- line: 3654
    return {
        names = {},
        diagnostics = {}
    }
end

local function v730(p206, p207, p208) -- line: 3660
    -- upvalues: ScriptDocument (copy), getHighlighterKnownGlobals (copy), scanScriptTokens (copy), v21 (copy), v45 (copy), v65 (copy), v118 (copy), v140 (copy), v189 (copy), v283 (copy), v420 (copy), v728 (copy), v729 (copy)
    if not p208() then
        return nil
    end

    local v731 = p207.tokens or scanScriptTokens(p206)
    local v732 = p207.document or ScriptDocument.new(p206)
    local t76 = {
        __scriptLintAnalysisContext = true,
        source = p206,
        scriptId = p207.scriptId,
        revision = p207.revision,
        tokens = v731,
        document = v732,
        options = p207
    }

    if p207.hasSyntaxError then
        local t77 = {}

        for v733, v734 in t76 do
            t77[v733] = v734
        end

        t77.lexemes = {}
        t77.scopes = {}
        t77.declarationData = v728()
        t77.declarationsByOffset = {}
        t77.identifierLexemeIndices = {}
        t77.resolvedReferenceDeclarations = {}
        t77.typeLexemeOffsets = {}
        t77.scriptGlobals = v729()
        t77.knownGlobals = {}
        t77.blockingDiagnostics = {}

        return t77
    end

    local v735 = v21(v731, v732, p208)

    if v735 == nil then
        return nil
    end

    local v736 = v140(v735, p208)

    if v736 == nil then
        return nil
    end

    local v737 = v189(p206, v735, v736, p207, p208)

    if v737 == nil then
        return nil
    end

    local v738 = v420(v735, p208)

    if v738 == nil then
        return nil
    end

    local v739 = v65(v735, v737.declarationOffsets, v738, p208)

    if v739 == nil then
        return nil
    end

    local v740 = v118(v735, v739, p207, p208)

    if v740 == nil then
        return nil
    end

    if #v740 == 0 then
        local t78 = {}

        for _, v741 in v737.declarations do
            if not p208() then
                return nil
            end

            t78[v741.startOffset] = v741
        end

        local v742 = v45(v735, p208)

        if v742 == nil then
            return nil
        end

        local v743 = v283(p206, v735, v736, v737.declarationOffsets, v739, p207, p208)

        if v743 == nil then
            return nil
        end

        local t79 = {}

        for v744 in getHighlighterKnownGlobals() do
            if not p208() then
                return nil
            end

            t79[v744] = true
        end

        if p207.knownGlobals ~= nil then
            for v745 in p207.knownGlobals do
                if not p208() then
                    return nil
                end

                t79[v745] = true
            end
        end

        for v746 in v743.names do
            if not p208() then
                return nil
            end

            t79[v746] = true
        end

        local t80 = {}

        for v747, v748 in t76 do
            t80[v747] = v748
        end

        t80.lexemes = v735
        t80.scopes = v736
        t80.declarationData = v737
        t80.declarationsByOffset = t78
        t80.identifierLexemeIndices = v742
        t80.resolvedReferenceDeclarations = {}
        t80.typeLexemeOffsets = v739
        t80.scriptGlobals = v743
        t80.knownGlobals = t79
        t80.closingParentheses = v738
        t80.blockingDiagnostics = {}

        return t80
    end

    local t81 = {}

    for v749, v750 in t76 do
        t81[v749] = v750
    end

    t81.lexemes = v735
    t81.scopes = {}
    t81.declarationData = v728()
    t81.declarationsByOffset = {}
    t81.identifierLexemeIndices = {}
    t81.resolvedReferenceDeclarations = {}
    t81.typeLexemeOffsets = v739
    t81.scriptGlobals = v729()
    t81.knownGlobals = {}
    t81.blockingDiagnostics = v740

    return t81
end

local function v751(p209) -- line: 3788
    return p209
end

local function v752(p210, p211, p212) -- line: 3791
    local v753 = math.min(p211, p212)
    local v754 = math.max(p211, p212)
    local v755 = 0
    local v756 = #p210

    while v755 < v756 do
        local v758 = math.floor((v755 + v756) / 2)

        if p210[v758 + 1].startOffset < v753 then
            v755 = v758 + 1
        else
            v756 = v758
        end
    end

    if v753 == v754 then
        local v759 = p210[v755 + 1]
        local v760 = v755 - 1
        local v761 = p210[v760 + 1]
        local v762 = (if v759 == nil then v759 else v759.startOffset) == v753

        if v762 then
            local isWord = v759.isWord

            if not isWord then
                isWord = (if v761 == nil then v761 else v761.endOffset) ~= v753
            end

            v762 = isWord
        end

        if v762 then
            return {
                lexeme = v759,
                index = v755
            }
        end

        return if v761 ~= nil and v753 <= v761.endOffset then {
            lexeme = v761,
            index = v760
        } else nil
    end

    local v763 = p210[v755 + 1]

    return if (if v763 == nil then v763 else v763.startOffset) == v753 and v763.endOffset == v754 then {
        lexeme = v763,
        index = v755
    } else nil
end

local function v764(p213, p214, p215) -- line: 3849
    -- upvalues: t1 (copy), v241 (copy)
    local isWord = p214.isWord

    isWord = isWord and not (t1[p214.text] ~= nil or p214.text == "const" and p214.tokenType == "keyword")

    return isWord and p213.typeLexemeOffsets[p214.startOffset] == nil and not v241(p213.lexemes, p215, p213.source)
end

local function getScriptIdentifierOccurrences(p216, p217, p218) -- line: 3866
    -- upvalues: t1 (copy), v222 (copy), v241 (copy), v752 (copy)
    local v765 = if p218 == nil then p217 else p218

    if #p216.lexemes == 0 or #p216.scopes == 0 then
        return nil
    end

    local v769 = v752(p216.lexemes, math.clamp(p217, 0, #p216.source), (math.clamp(v765, 0, #p216.source)))

    if v769 ~= nil then
        local lexeme, index = v769.lexeme, v769.index
        local isWord = lexeme.isWord

        isWord = isWord and not (t1[lexeme.text] ~= nil or lexeme.text == "const" and lexeme.tokenType == "keyword")

        if isWord and p216.typeLexemeOffsets[lexeme.startOffset] == nil and not v241(p216.lexemes, index, p216.source) then
            local lexeme = v769.lexeme
            local v770 = p216.resolvedReferenceDeclarations[lexeme.startOffset]

            if v770 ~= nil then
                if v770 == false then
                    v770 = nil
                end
            else
                v770 = p216.declarationsByOffset[lexeme.startOffset]

                if v770 == nil then
                    local scopes = p216.scopes

                    v770 = v222(lexeme.text, lexeme.startOffset, lexeme.scopeId, scopes)
                end

                if v770 ~= nil then
                    v770 = v770.startOffset
                end

                local resolvedReferenceDeclarations = p216.resolvedReferenceDeclarations
                local startOffset = lexeme.startOffset

                if v770 ~= nil then
                    resolvedReferenceDeclarations[startOffset] = v770
                else
                    resolvedReferenceDeclarations[startOffset] = false
                end
            end

            local t82 = {}
            local v771 = p216.identifierLexemeIndices[v769.lexeme.text]

            if v771 == nil then
                v771 = {}
            end

            for _, v772 in v771 do
                local v773 = p216.lexemes[v772 + 1]
                local isWord = v773.isWord

                if isWord then
                    local v774 = t1[v773.text] ~= nil

                    if not v774 then
                        v774 = v773.text == "const" and v773.tokenType == "keyword"
                    end

                    isWord = not v774
                end

                if isWord and p216.typeLexemeOffsets[v773.startOffset] == nil and not v241(p216.lexemes, v772, p216.source) then
                    local v775 = p216.resolvedReferenceDeclarations[v773.startOffset]

                    if v775 ~= nil then
                        if v775 == false then
                            v775 = nil
                        end
                    else
                        v775 = p216.declarationsByOffset[v773.startOffset]

                        if v775 == nil then
                            local scopes = p216.scopes

                            v775 = v222(v773.text, v773.startOffset, v773.scopeId, scopes)
                        end

                        if v775 ~= nil then
                            v775 = v775.startOffset
                        end

                        local resolvedReferenceDeclarations = p216.resolvedReferenceDeclarations
                        local startOffset = v773.startOffset

                        if v775 ~= nil then
                            resolvedReferenceDeclarations[startOffset] = v775
                        else
                            resolvedReferenceDeclarations[startOffset] = false
                        end
                    end

                    if v775 == v770 then
                        table.insert(t82, {
                            startOffset = v773.startOffset,
                            endOffset = v773.endOffset
                        })
                    end
                end
            end

            return if #t82 ~= 0 then {
                identifier = v769.lexeme.text,
                ranges = t82
            } else nil
        end
    end

    return nil
end

local function v776(p219, p220) -- line: 3933
    -- upvalues: ScriptDiagnosticCode (copy), ScriptDiagnosticSeverity (copy), t1 (copy), v19 (copy), v222 (copy), v241 (copy), v258 (copy), v264 (copy), v318 (copy), v676 (copy), v704 (copy)
    if p219.fastDiagnostics ~= nil then
        return p219.fastDiagnostics
    end

    if not p220() then
        return nil
    end

    if #p219.blockingDiagnostics ~= 0 or p219.options.hasSyntaxError then
        local t84 = {}
        local v777 = #t84
        local blockingDiagnostics = p219.blockingDiagnostics

        table.move(blockingDiagnostics, 1, #blockingDiagnostics, v777 + 1, t84)
        p219.fastDiagnostics = t84

        return p219.fastDiagnostics
    end

    local source, options, lexemes, scopes = p219.source, p219.options, p219.lexemes, p219.scopes
    local declarationData, typeLexemeOffsets, knownGlobals = p219.declarationData, p219.typeLexemeOffsets, p219.knownGlobals
    local t85 = {}
    local v778 = #t85
    local diagnostics = declarationData.diagnostics
    local v779 = #diagnostics

    table.move(diagnostics, 1, v779, v778 + 1, t85)

    local v780 = v778 + v779
    local diagnostics2 = p219.scriptGlobals.diagnostics

    table.move(diagnostics2, 1, #diagnostics2, v780 + 1, t85)

    local t86 = {}
    local t87 = {}
    local n48 = 0
    local v781 = false

    while true do
        if v781 then
            n48 += 1
        else
            v781 = true
        end

        if n48 < #lexemes then
            if not p220() then
                return nil
            end

            local v782 = lexemes[n48 + 1]
            local v783 = t86[v782.scopeId]
            local v784 = v783 ~= nil and v783 < v782.line
            local v785

            if v784 then
                local v786 = t87[v782.scopeId] == nil

                v785 = v786 and v782.text ~= "end" and v782.text ~= "else" and v782.text ~= "elseif" and v782.text ~= "until"
            else
                v785 = v784
            end

            if v785 then
                table.insert(t85, (v19(v782, ScriptDiagnosticCode.UNREACHABLE_CODE, "This statement is unreachable.", options)))
                t87[v782.scopeId] = true
            end

            local v788 = v258(lexemes, n48)

            if v782.text == "break" or v788 or v782.text == "return" then
                local scopeId = v782.scopeId

                if v782.text == "return" then
                    t86[scopeId] = v264(lexemes, n48)
                else
                    t86[scopeId] = v782.line
                end
            end

            local v789 = not v782.isWord

            if not v789 then
                v789 = t1[v782.text] ~= nil or v782.text == "const" and v782.tokenType == "keyword" or v788
            end

            if not (v789 or declarationData.declarationOffsets[v782.startOffset] ~= nil or typeLexemeOffsets[v782.startOffset] ~= nil or v241(lexemes, n48, source)) then
                local v790 = lexemes[n48 - 1 + 1]

                if v790 ~= nil then
                    v790 = v790.text
                end

                local v791 = v790 == "function"
                local v792

                if v791 then
                    local v793 = lexemes[n48 + 1 + 1]

                    if v793 ~= nil then
                        v793 = v793.text
                    end

                    local v794 = v793 ~= "."

                    if v794 then
                        local v795 = lexemes[n48 + 1 + 1]

                        if v795 ~= nil then
                            v795 = v795.text
                        end

                        v792 = v795 ~= ":"
                    else
                        v792 = v794
                    end
                else
                    v792 = v791
                end

                if not v792 then
                    local v796 = v222(v782.text, v782.startOffset, v782.scopeId, scopes)

                    if v796 ~= nil then
                        v796.usageCount += 1
                    elseif knownGlobals[v782.text] == nil then
                        local v797 = v318(v782.text, knownGlobals, p220)

                        if not p220() then
                            return nil
                        end

                        local v798 = if v797 == nil then "" else " Did you mean '" .. v797 .. "'?"

                        table.insert(t85, (v19(v782, ScriptDiagnosticCode.UNKNOWN_GLOBAL, "Unknown global '" .. v782.text .. "'." .. v798, options, ScriptDiagnosticSeverity.ERROR)))
                    end
                end
            end

            continue
        end

        break
    end

    for _, v800 in declarationData.declarations do
        if not p220() then
            return nil
        end

        if not (v800.usageCount > 0) and v800.loopVariable ~= true and string.sub(v800.text, 1, 1) ~= "_" then
            table.insert(t85, (v19(v800, if v800.kind == "parameter" then ScriptDiagnosticCode.UNUSED_PARAMETER else ScriptDiagnosticCode.UNUSED_LOCAL, "'" .. v800.text .. "' is never used; prefix with '_' to silence.", options)))
        end
    end

    if not v676(source, t85, p220) or not v704(t85, p220) then
        return nil
    end

    p219.fastDiagnostics = t85

    return t85
end

local function v803(p221, p222) -- line: 4059
    -- upvalues: createScriptTypeAnalysisContextCancellable (copy), v229 (copy), v325 (copy), v384 (copy), v420 (copy), v507 (copy), v607 (copy), v676 (copy), v704 (copy), v776 (copy)
    if p221.completeDiagnostics ~= nil then
        return p221.completeDiagnostics
    end

    local v804 = v776(p221, p222)

    if v804 == nil then
        return nil
    end

    if #p221.blockingDiagnostics ~= 0 or p221.options.hasSyntaxError then
        p221.completeDiagnostics = v804

        return v804
    end

    if not p222() then
        return nil
    end

    local typeAnalysis = p221.typeAnalysis

    if not typeAnalysis then
        typeAnalysis = createScriptTypeAnalysisContextCancellable(p221.source, p221.tokens, p221.options.autocompleteWorkspace, function(p223, p224) -- line: 4074
            -- upvalues: p221 (copy), v229 (copy)
            local v805 = v229(p224, p223, p221.lexemes, p221.scopes)

            return if v805 ~= nil then {
                kind = v805.kind,
                name = v805.text,
                startOffset = v805.startOffset,
                typeName = v805.typeName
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
    local v806 = v325(source, lexemes, scopes, knownGlobals, typeLexemeOffsets, typeAnalysis, options, p222)

    if v806 == nil then
        return nil
    end

    for _, v807 in v806 do
        table.insert(t88, v807)
    end

    local v808 = v384(source, lexemes, typeAnalysis, options, p222)

    if v808 == nil then
        return nil
    end

    for _, v809 in v808 do
        table.insert(t88, v809)
    end

    local v810 = p221.closingParentheses or v420(lexemes, p222)

    if v810 == nil then
        return nil
    end

    p221.closingParentheses = v810

    local v811 = v507(source, lexemes, v810, typeAnalysis, options, p222)

    if v811 == nil then
        return nil
    end

    for _, v812 in v811 do
        table.insert(t88, v812)
    end

    local v813 = v607(source, lexemes, v810, typeAnalysis, options, p222)

    if v813 == nil then
        return nil
    end

    for _, v814 in v813 do
        table.insert(t88, v814)
    end

    if not v676(source, t88, p222) then
        return nil
    end

    local t89 = {}
    local v815 = #t89
    local v816 = #v804

    table.move(v804, 1, v816, v815 + 1, t89)

    local v817 = v815 + v816

    table.move(t88, 1, #t88, v817 + 1, t89)

    if not v704(t89, p222) then
        return nil
    end

    p221.completeDiagnostics = t89

    return t89
end

local function v818(p225, p226) -- line: 4147
    local v819 = if p226 == nil then 0.008333333333333333 else p226
    local elapsed = os.clock()
    local v820 = math.max(0.001, v819)

    return function() -- line: 4153
        -- upvalues: p225 (copy), elapsed (ref), v820 (copy)
        if p225() then
            return false
        end

        if os.clock() - elapsed < v820 then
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
        -- upvalues: v7 (copy), v730 (copy)
        return (v730(p227, p228, v7))
    end,
    createScriptLintAnalysisContextFrameBudgeted = function(p229, p230, p231, p232) -- createScriptLintAnalysisContextFrameBudgeted | line: 4168
        -- upvalues: v730 (copy)
        local v821 = if p232 == nil then 0.008333333333333333 else p232

        if v821 == nil then
            v821 = 0.008333333333333333
        end

        local elapsed = os.clock()
        local v822 = math.max(0.001, v821)

        return (v730(p229, p230, function() -- line: 4153
            -- upvalues: p231 (copy), elapsed (ref), v822 (copy)
            if p231() then
                return false
            end

            if os.clock() - elapsed < v822 then
                return true
            end

            task.wait()
            elapsed = os.clock()

            return not p231()
        end))
    end,
    lintScriptFast = function(p233) -- lintScriptFast | line: 4174
        -- upvalues: v7 (copy), v776 (copy)
        return (v776(p233, v7))
    end,
    lintScriptFastFrameBudgeted = function(p234, p235, p236) -- lintScriptFastFrameBudgeted | line: 4177
        -- upvalues: v776 (copy)
        local v823 = if p236 == nil then 0.008333333333333333 else p236

        if v823 == nil then
            v823 = 0.008333333333333333
        end

        local elapsed = os.clock()
        local v824 = math.max(0.001, v823)

        return (v776(p234, function() -- line: 4153
            -- upvalues: p235 (copy), elapsed (ref), v824 (copy)
            if p235() then
                return false
            end

            if os.clock() - elapsed < v824 then
                return true
            end

            task.wait()
            elapsed = os.clock()

            return not p235()
        end))
    end,
    lintScriptComplete = function(p237) -- lintScriptComplete | line: 4183
        -- upvalues: v7 (copy), v803 (copy)
        return (v803(p237, v7))
    end,
    lintScriptCompleteFrameBudgeted = function(p238, p239, p240) -- lintScriptCompleteFrameBudgeted | line: 4186
        -- upvalues: v803 (copy)
        local v825 = if p240 == nil then 0.008333333333333333 else p240

        if v825 == nil then
            v825 = 0.008333333333333333
        end

        local elapsed = os.clock()
        local v826 = math.max(0.001, v825)

        return (v803(p238, function() -- line: 4153
            -- upvalues: p239 (copy), elapsed (ref), v826 (copy)
            if p239() then
                return false
            end

            if os.clock() - elapsed < v826 then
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
        -- upvalues: v7 (copy), v730 (copy), v803 (copy)
        return (v803(v730(p242, p243, v7), v7))
    end,
    lintScriptFrameBudgeted = function(p244, p245, p246, p247) -- lintScriptFrameBudgeted | line: 4202
        -- upvalues: v730 (copy), v803 (copy)
        local v828 = if p247 == nil then 0.008333333333333333 else p247

        if v828 == nil then
            v828 = 0.008333333333333333
        end

        local elapsed = os.clock()
        local v829 = math.max(0.001, v828)

        local function v830() -- line: 4153
            -- upvalues: p246 (copy), elapsed (ref), v829 (copy)
            if p246() then
                return false
            end

            if os.clock() - elapsed < v829 then
                return true
            end

            task.wait()
            elapsed = os.clock()

            return not p246()
        end

        local v831 = v730(p244, p245, v830)

        return if v831 ~= nil then v803(v831, v830) else nil
    end
}
