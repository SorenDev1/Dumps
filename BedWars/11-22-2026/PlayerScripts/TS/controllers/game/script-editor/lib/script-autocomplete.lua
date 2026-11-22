-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, script.Parent, "script-highlighter")
local getScriptEnumValues, getScriptFunctionSignature, getScriptLanguageMember, getScriptLanguageCompletions = v1.getScriptEnumValues, v1.getScriptFunctionSignature, v1.getScriptLanguageMember, v1.getScriptLanguageCompletions
local hasScriptLanguageType, scanScriptTokens, scanScriptTokensCancellable = v1.hasScriptLanguageType, v1.scanScriptTokens, v1.scanScriptTokensCancellable
local sliceByOffset = RuntimeLib.import(script, script.Parent, "script-document").sliceByOffset
local v2 = RuntimeLib.import(script, script.Parent, "script-annotations")
local getScriptAnnotationAnalysis, getScriptAnnotationAnalysisCancellable, getScriptAnnotationBlockAtOffset, getScriptAnnotationEnumValues = v2.getScriptAnnotationAnalysis, v2.getScriptAnnotationAnalysisCancellable, v2.getScriptAnnotationBlockAtOffset, v2.getScriptAnnotationEnumValues
local parseScriptAnnotationFunctionType, resolveScriptAnnotationType = v2.parseScriptAnnotationFunctionType, v2.resolveScriptAnnotationType
local v3 = RuntimeLib.import(script, script.Parent, "script-annotation-type-utils")
local getScriptInlineAsAnnotation, parseScriptAnnotationTypeApplication, splitScriptAnnotationTypeTopLevel, substituteScriptAnnotationType = v3.getScriptInlineAsAnnotation, v3.parseScriptAnnotationTypeApplication, v3.splitScriptAnnotationTypeTopLevel, v3.substituteScriptAnnotationType
local specializeScriptFunctionSignature = RuntimeLib.import(script, script.Parent, "script-generic-specialization").specializeScriptFunctionSignature
local SCRIPT_LUACATS_TAGS = RuntimeLib.import(script, script.Parent, "script-luau-doc").SCRIPT_LUACATS_TAGS

RuntimeLib = function(p1) -- line: 26
    return (string.gsub(p1, "^%s*(.-)%s*$", "%1"))
end

local function v4(p2, p3) -- line: 30
    local v7 = math.clamp(math.floor(p3), 0, #p2)

    while v7 > 0 and string.byte(p2, v7) ~= 10 do
        v7 -= 1
    end

    return v7
end

local function v8(p4) -- line: 37
    local v9 = string.gsub(p4, "^%s*(.-)%s*$", "%1")
    local v10 = string.sub(v9, 1, 1)

    if v10 ~= "\"" and v10 ~= "'" and v10 ~= "`" then
        local v11 = string.gsub(v9, "_", "")

        if tonumber(v11) ~= nil then
            return "number"
        end

        return if v9 == "true" or v9 == "false" then "boolean" else nil
    end

    if string.sub(v9, -1) == v10 then
        return "string"
    end

    if tonumber((string.gsub(v9, "_", ""))) ~= nil then
        return "number"
    end

    return if v9 == "true" or v9 == "false" then "boolean" else nil
end

local function v12() -- line: 53
    return true
end

local v13
local t1 = {}

local function v14(p5) -- line: 58
    -- upvalues: sliceByOffset (copy)
    local t2 = {}
    local n1 = 0
    local n2 = 0
    local n3 = 0
    local v15 = false

    while true do
        if v15 then
            n3 += 1
        else
            v15 = true
        end

        if not (n3 < #p5) then
            break
        end

        local v18 = string.sub(p5, n3 + 1, n3 + 1)
        local v19
        local v20 = n1

        if v18 == "(" or v18 == "{" or v18 == "[" or v18 == "<" then
            v19 = n2 + 1
        elseif v18 == ")" or v18 == "}" or v18 == "]" or v18 == ">" then
            v19 = math.max(0, n2 - 1)
        else
            v19 = n2

            if v18 == "," and n2 == 0 then
                table.insert(t2, (sliceByOffset(p5, n1, n3)))
                v20 = n3 + 1
            end
        end

        n2 = v19
        n1 = v20
    end

    table.insert(t2, (sliceByOffset(p5, n1)))

    return t2
end

local function v24(p6) -- line: 95
    return (string.gsub(p6, "^(%s*)const(%s+[%a_])", "%1local%2"))
end

local function v25(p7) -- line: 99
    return (if p7 == nil then p7 else p7.type) == "keyword" and p7.text == "const"
end

local function v26(p8, p9) -- line: 110
    -- upvalues: v14 (copy)
    local v27 = string.match(p8, "^%s*local%s+(.-)%s*=")

    if v27 == nil then
        v27 = string.match(p8, "^%s*local%s+(.-)%s*;?%s*$")
    end

    if v27 ~= nil then
        for _, v28 in v14(v27) do
            local v29, v30 = string.match(v28, "^%s*([%a_][%w_]*)%s*:%s*(.-)%s*$")

            if v29 == p9 and v30 ~= nil then
                return v30
            end
        end
    end

    return nil
end

local function v31(p10) -- line: 127
    -- upvalues: v14 (copy)
    local v32 = string.match(p10, "^%s*%((.-)%)%s*=>")
    local t3 = {}

    if v32 ~= nil then
        for _, v33 in v14(v32) do
            local v34 = string.match(v33, "^[%a_][%w_]*%??%s*:%s*(.-)%s*$")

            if v34 == nil or v34 == "" then
                v34 = "unknown"
            end

            table.insert(t3, v34)
        end
    end

    return t3
end

local function v35(p11, p12) -- line: 140
    -- upvalues: v14 (copy)
    local t4 = {}
    local v36 = false

    for _, v37 in v14(p11) do
        local v38 = string.gsub(v37, "^%s*(.-)%s*$", "%1")

        if v38 ~= "" then
            if string.sub(v38, 1, 3) == "..." then
                local v39 = string.match(v38, "^%.%.%.%s*:%s*(.-)%s*$")
                local t5 = {
                    name = "..."
                }

                t5.type = if v39 == nil then "any" else v39
                v36 = true
                table.insert(t4, t5)
            else
                local v40, v41 = string.match(v38, "^([%a_][%w_]*)%s*:%s*(.-)%s*$")
                local v42 = string.match(v38, "^([%a_][%w_]*)$")

                if v40 ~= nil then
                    v42 = v40
                end

                if v42 ~= nil then
                    local t6 = {
                        name = v42
                    }

                    if v41 == nil then
                        v41 = "any"
                    end

                    t6.type = v41
                    table.insert(t4, t6)
                end
            end
        end
    end

    local v43 = if p12 == nil then nil else string.match(p12, "^%s*:%s*(.-)%s*$")

    return {
        parameterCount = #t4,
        variadic = v36,
        parameters = t4,
        returnType = if v43 == "" then nil else v43
    }
end

local function v44(p13, p14) -- line: 191
    local v45 = 0
    local v46 = #p13

    while v45 < v46 do
        local v48 = math.floor((v45 + v46) / 2)

        if p13[v48 + 1].endOffset <= p14 then
            v45 = v48 + 1
        else
            v46 = v48
        end
    end

    return v45
end

local function v49(p15, p16, p17, p18) -- line: 204
    -- upvalues: sliceByOffset (copy), v44 (copy)
    local t8 = {}
    local v50 = p17
    local v51 = v44(p16, p17)
    local v52 = false

    while true do
        if v52 then
            v51 += 1
        else
            v52 = true
        end

        local v53, v54

        if v51 < #p16 then
            local v55 = p16[v51 + 1]

            if p18 <= v55.startOffset then
                v54 = true
            else
                if v55.type == "comment" then
                    local v56 = math.max(p17, v55.startOffset)

                    v53 = math.min(p18, v55.endOffset)

                    if v50 < v56 then
                        table.insert(t8, (sliceByOffset(p15, v50, v56)))
                    end

                    table.insert(t8, (string.gsub(sliceByOffset(p15, v56, v53), "[^\n]", " ")))
                else
                    v53 = v50
                end

                v54 = false
            end
        else
            v54 = true
        end

        if v54 then
            break
        end

        v50 = v53
    end

    if v50 < p18 then
        table.insert(t8, (sliceByOffset(p15, v50, p18)))
    end

    return table.concat(t8, "")
end

local function v60(p19, p20) -- line: 243
    if p20 == nil then
        return p19
    end

    for _, v61 in p19.parameters or {} do
        local v62 = p20.parameters[v61.name]

        if v62 ~= nil then
            if v61.type == "any" or v61.type == "unknown" then
                v61.type = v62.type
            end

            if v62.optional == true then
                v61.optional = true
            end

            if v62.description ~= nil then
                v61.description = v62.description
            end
        end
    end

    if p19.returnType == nil and p20.returns[1] ~= nil then
        p19.returnType = p20.returns[1].typeName
    end

    local t9 = {}

    if p20.description ~= nil then
        table.insert(t9, p20.description)
    end

    for _, v63 in p19.parameters or {} do
        local v64 = p20.parameters[v63.name]

        if v64 ~= nil then
            table.insert(t9, "@param " .. v63.name .. (if v63.optional then "?" else "") .. ": " .. v63.type .. (if v64.description == nil then "" else " — " .. v64.description))
        end
    end

    for _, v66 in p20.returns do
        table.insert(t9, "@return " .. v66.typeName .. (if v66.name == nil then "" else " " .. v66.name) .. (if v66.description == nil then "" else " — " .. v66.description))
    end

    for _, v68 in p20.see do
        table.insert(t9, "@see " .. v68)
    end

    if #t9 ~= 0 then
        p19.description = table.concat(t9, "\n")
    end

    if #p20.generics ~= 0 then
        local t10 = {}
        local v70 = #t10
        local v71 = p19.genericParameters or {}

        table.move(v71, 1, #v71, v70 + 1, t10)

        for _, v72 in p20.generics do
            ({})[1] = v72

            local n4 = -1

            for v73, v74 in t10 do
                local _ = v73 - 1

                if v74.name == v72.name == true then
                    n4 = v73 - 1
                    break
                end
            end

            if n4 < 0 then
                table.insert(t10, v72)
            elseif t10[n4 + 1].constraintTypeName == nil and v72.constraintTypeName ~= nil then
                t10[n4 + 1] = v72
            end
        end

        p19.genericParameters = t10
    end

    if #p20.returns ~= 0 then
        local t11 = {}
        local v75 = #t11
        local returns = p20.returns

        table.move(returns, 1, #returns, v75 + 1, t11)
        p19.returns = t11
    end

    if #p20.overloads ~= 0 then
        local t12 = {}
        local v76 = #t12
        local overloads = p20.overloads

        table.move(overloads, 1, #overloads, v76 + 1, t12)
        p19.overloads = t12
    end

    if p20.deprecated ~= nil then
        p19.deprecated = p20.deprecated
    end

    if p20.nodiscard == true then
        p19.nodiscard = true
    end

    if p20.visibility ~= nil then
        p19.visibility = p20.visibility
    end

    return p19
end

local function v77(p21, p22) -- line: 346
    local parameters = p21.parameters
    local v78

    if parameters ~= nil then
        v78 = parameters[1]

        if v78 ~= nil then
            v78 = v78.name
        end
    else
        v78 = parameters
    end

    if v78 == "self" then
        local v79 = parameters[1]
        local t13 = {}

        for v80, v81 in p21 do
            t13[v80] = v81
        end

        local t14 = {}
        local v82 = #t14
        local t15 = {}

        for v83, v84 in v79 do
            t15[v83] = v84
        end

        t15.type = if v79.type == "any" or v79.type == "unknown" then p22 else v79.type
        t14[v82 + 1] = t15

        local function v85(_, p24) -- line: 370
            return p24 > 0
        end

        local t16 = {}
        local n5 = 0

        for v86, v87 in parameters do
            if v86 - 1 > 0 == true then
                n5 += 1
                t16[n5] = v87
            end
        end

        table.move(t16, 1, #t16, v82 + 2, t14)
        t13.parameters = t14

        return t13
    end

    local t17 = {}

    for v88, v89 in p21 do
        t17[v88] = v89
    end

    t17.parameterCount = p21.parameterCount + 1

    local t18

    if parameters ~= nil then
        t18 = {
            {
                name = "self",
                type = p22
            }
        }

        local v90 = #t18

        table.move(parameters, 1, #parameters, v90 + 1, t18)
    end

    t17.parameters = t18

    return t17
end

local v91

v91 = function(p25) -- line: 409
    -- upvalues: v91 (ref)
    local parameters = p25.parameters
    local v92 = parameters ~= nil and #parameters ~= 0
    local t19 = {}

    for v93, v94 in p25 do
        t19[v93] = v94
    end

    local v95

    if v92 then
        t19.parameterCount = math.max(0, p25.parameterCount - 1)

        local function v97(_, p27) -- line: 420
            return p27 > 0
        end

        v95 = {}

        local n6 = 0

        for v98, v99 in parameters do
            if v98 - 1 > 0 == true then
                n6 += 1
                v95[n6] = v99
            end
        end
    else
        v95 = parameters
        t19.parameterCount = p25.parameterCount
    end

    t19.parameters = v95

    local overloads = p25.overloads

    if overloads ~= nil then
        local v100 = table.create(#overloads)

        for v101, v102 in overloads do
            v100[v101] = v91(v102, v101 - 1, overloads)
        end

        overloads = v100
    end

    t19.overloads = overloads

    return t19
end

local function v103(p28) -- line: 468
    if p28.overloads == nil or #p28.overloads == 0 then
        return { p28 }
    end

    local function v104(p29) -- line: 472
        -- upvalues: p28 (copy)
        local t20 = {}

        for v105, v106 in p29 do
            t20[v105] = v106
        end

        t20.genericParameters = p29.genericParameters or p28.genericParameters

        local description = p29.description

        t20.description = if description == nil then p28.description else description

        local deprecated = p29.deprecated

        t20.deprecated = if deprecated == nil then p28.deprecated else deprecated

        local nodiscard = p29.nodiscard

        t20.nodiscard = if nodiscard == nil then p28.nodiscard else nodiscard
        t20.visibility = p29.visibility or p28.visibility

        return t20
    end

    local overloads = p28.overloads
    local v107 = table.create(#overloads)

    for v108, v109 in overloads do
        v107[v108] = v104(v109, v108 - 1, overloads)
    end

    local parameters = p28.parameters
    local v110 = parameters ~= nil
    local v111

    if v110 then
        local function v112(p30) -- line: 510
            if p30.type == "any" then
                return true
            end

            return p30.type == "unknown"
        end

        local v113 = true

        for v114, v115 in parameters do
            local _ = v114 - 1

            if v115.type ~= "any" and v115.type ~= "unknown" then
                v113 = false
                break
            end
        end

        v111 = v113 and (p28.returnType == nil or p28.returnType == "any" or p28.returnType == "unknown")
    else
        v111 = v110
    end

    if v111 then
        return v107
    end

    local t21 = {}
    local v116 = #t21
    local t22 = {}

    for v117, v118 in p28 do
        t22[v117] = v118
    end

    t22.overloads = nil
    t21[v116 + 1] = t22
    table.move(v107, 1, #v107, v116 + 2, t21)

    return t21
end

local function v119(p31, p32) -- line: 545
    -- upvalues: v103 (copy)
    local v120 = v103(p31)
    local n7 = 0
    local n8 = 1e999
    local v121 = false
    local n9 = 0
    local v122 = false

    while true do
        if v122 then
            n9 += 1
        else
            v122 = true
        end

        if not (n9 < #v120) then
            break
        end

        local v123 = v120[n9 + 1]
        local v124 = if v123.variadic then 1e999 else v123.parameterCount
        local v125, v126

        if v123.variadic then
            v126 = true
        elseif v123.parameterCount <= p32 then
            v125 = not v121

            if v125 then
                local v127 = v120[n7 + 1]

                if v127 ~= nil then
                    v127 = v127.parameterCount
                end

                if v127 == nil then
                    v127 = 0
                end

                v125 = v127 <= v124
            end

            v126 = false
        else
            v126 = true
        end

        if v126 then
            if v124 < n8 then
                n8 = v124
                n7 = n9
            end

            v121 = true
        elseif v125 then
            n7 = n9
        end
    end

    return {
        signature = v120[n7 + 1],
        overloadIndex = n7,
        overloadCount = #v120
    }
end

local v128, v129, v130

local function v131(p33, p34, p35, p36) -- line: 596
    -- upvalues: scanScriptTokens (copy), sliceByOffset (copy), getScriptAnnotationAnalysisCancellable (copy), getScriptAnnotationBlockAtOffset (copy), parseScriptAnnotationFunctionType (copy), v12 (copy), v13 (ref), t1 (ref), v35 (copy), v49 (copy), v60 (copy), v77 (copy), v128 (ref), v129 (ref), v130 (ref)
    local v132 = if p36 == nil then v12 else p36

    if p34 == nil and p35 == nil and p33 == v13 then
        return t1
    end

    local t23 = {}

    p34 = p34 or scanScriptTokens(p33)
    p35 = p35 or getScriptAnnotationAnalysisCancellable(p33, v132)

    if p35 ~= nil then
        local n10 = 0
        local v135 = false

        while true do
            if v135 then
                n10 += 1
            else
                v135 = true
            end

            if n10 < #p34 then
                if v132() then
                    local v136 = p34[n10 + 1]

                    if v136.text == "function" then
                        local v137 = v128(p33, p34, n10)

                        if (if v137 == nil then v137 else v137.closeOffset) ~= nil then
                            local v138 = v129(p33, p34, n10, v137.openOffset) or v130(p33, p34[n10 + 1])

                            if v138 ~= nil then
                                local v139 = v137.closeOffset + 1

                                while true do
                                    if v139 < #p33 then
                                        local v140 = sliceByOffset(p33, v139, v139 + 1)

                                        if string.gsub(v140, "^%s*(.-)%s*$", "%1") == "" then
                                            v139 += 1
                                            continue
                                        end
                                    end

                                    break
                                end

                                local v141 = sliceByOffset(p33, v139, v139 + 1) == ":"
                                local v142 = if v141 then string.find(p33, "\n", v139 + 1, true) else nil
                                local v143 = if v142 == nil then #p33 else v142 - 1
                                local v144 = if v141 then v49(p33, p34, v139, v143) else nil
                                local v145 = v49(p33, p34, v137.openOffset + 1, v137.closeOffset)
                                local v146 = string.match(v138.path, "^(.-):[%a_][%w_]*$")
                                local v147 = v35(v145, v144)
                                local v148 = v49(p33, p34, v136.endOffset, v137.openOffset)
                                local v149 = string.gsub(v148, "^%s*(.-)%s*$", "%1")
                                local v150 = string.match(v149, "(%b<>)%s*$")
                                local v151

                                if v150 ~= nil then
                                    local v152 = parseScriptAnnotationFunctionType("fun" .. v150 .. "()")

                                    if v152 ~= nil then
                                        v152 = v152.genericParameters
                                    end

                                    v151 = v152
                                end

                                if v151 ~= nil and #v151 ~= 0 then
                                    local t24 = {}
                                    local v153 = #t24

                                    table.move(v151, 1, #v151, v153 + 1, t24)
                                    v147.genericParameters = t24
                                end

                                if v146 ~= nil then
                                    v147 = v77(v147, "any")
                                end

                                local v154 = v60(v147, getScriptAnnotationBlockAtOffset(p35, v136.startOffset))

                                if v146 ~= nil then
                                    local parameters = v154.parameters

                                    if parameters ~= nil then
                                        parameters = parameters[1]
                                    end

                                    if parameters ~= nil and (parameters.type == "any" or parameters.type == "unknown") then
                                        parameters.type = v146
                                    end

                                    local v155 = if parameters == nil then parameters else parameters.type

                                    if v155 ~= nil then
                                        v146 = v155
                                    end

                                    if v154.overloads ~= nil then
                                        local overloads = v154.overloads
                                        local v156 = table.create(#overloads)

                                        for v157, v158 in overloads do
                                            local _ = v157 - 1

                                            v156[v157] = v77(v158, v146)
                                        end

                                        v154.overloads = v156
                                    end
                                end

                                t23[string.gsub(v138.path, ":", ".")] = v154
                            end
                        end
                    end

                    continue
                end

                break
            end

            v13 = p33
            t1 = t23

            return t23
        end
    end

    return nil
end

local function getScriptDefinedFunctionSignatures(p37, p38, p39) -- line: 712
    -- upvalues: v12 (copy), v131 (copy)
    return (v131(p37, p38, p39, v12))
end

local function v159(p40) -- line: 733
    local v160 = p40 ~= nil and (p40 >= 48 and p40 <= 57 or p40 >= 65 and p40 <= 90 or p40 == 95 or p40 >= 97 and p40 <= 122)

    return v160
end

local function v161(p41) -- line: 736
    return string.match(p41, "^[%a_][%w_]*$") ~= nil
end

local function v162(p42, p43) -- line: 739
    while p43 > 0 do
        local v164 = string.byte(p42, p43)

        if v164 ~= nil and (v164 >= 48 and v164 <= 57 or v164 >= 65 and v164 <= 90 or v164 == 95 or v164 >= 97 and v164 <= 122) then
            p43 -= 1
            continue
        end

        break
    end

    return p43
end

local function v165(p44, p45) -- line: 749
    local v166 = 0
    local v167 = #p44 - 1

    while v166 <= v167 do
        local v169 = math.floor((v166 + v167) / 2)
        local v170 = p44[v169 + 1]

        if p45 < v170.startOffset then
            v167 = v169 - 1
        else
            if not (v170.endOffset <= p45) then
                if v170.type == "string" then
                    return true
                end

                return v170.type == "comment"
            end

            v166 = v169 + 1
        end
    end

    return false
end

local function v171(p46, p47) -- line: 765
    local v172 = 0
    local v173 = #p46 - 1
    local v174 = nil

    while v172 <= v173 do
        local v176 = math.floor((v172 + v173) / 2)
        local v177 = p46[v176 + 1]

        if v177.endOffset <= p47 then
            v174 = v177
            v172 = v176 + 1
        else
            v173 = v176 - 1
        end
    end

    return v174
end

local v178, v179

local function getScriptSignatureContext(p48, p49, p50, p51, p52) -- line: 782
    -- upvalues: sliceByOffset (copy), v119 (copy), v165 (copy), v171 (copy), v178 (ref), v179 (ref)
    local v180 = if (if p52 == nil then p52 else p52.source) == p48 then p52 else nil
    local v182 = math.max(0, p49 - 4096)
    local v183 = 0
    local v184 = 0
    local v185 = p49 - 1
    local v186 = false

    while true do
        if v186 then
            v185 -= 1
        else
            v186 = true
        end

        if v182 <= v185 then
            if not v165(p50, v185) then
                local v189 = string.sub(p48, v185 + 1, v185 + 1)

                if v189 == ")" or v189 == "]" or v189 == "}" then
                    v183 += 1
                else
                    local v191, v192, expression, v193, v195, t25, description

                    if v189 == "(" then
                        if v183 > 0 then
                            v183 -= 1
                            continue
                        end

                        if v189 ~= "(" then
                            return nil
                        end

                        v191 = v178(p48, v185)

                        if v191 == nil then
                            return nil
                        end

                        v192 = v171(p50, v191.startOffset)

                        if v192 ~= nil then
                            v192 = v192.text
                        end

                        if v192 == "function" then
                            return nil
                        end

                        expression = v191.expression
                        v193 = if v180 ~= nil then v180.getCallSignature(v191.startOffset, expression) else v180

                        if v193 == nil then
                            v193 = if v180 ~= nil or not (#p48 <= 16384) then nil else v179(p48, sliceByOffset(p48, 0, v191.startOffset), expression, p51)
                        end

                        if v193 == nil then
                            return nil
                        end

                        v195 = v119(v193, v184)
                        t25 = {
                            functionPath = expression
                        }

                        for v196, v197 in v195.signature do
                            t25[v196] = v197
                        end

                        description = v195.signature.description

                        if description == nil then
                            description = v193.description
                        end

                        t25.description = description
                        t25.deprecated = v193.deprecated
                        t25.activeParameter = v184
                        t25.overloadIndex = v195.overloadIndex
                        t25.overloadCount = v195.overloadCount

                        return t25
                    end

                    if v189 == "[" then
                        if v183 > 0 then
                            v183 -= 1
                            continue
                        end

                        if v189 ~= "(" then
                            return nil
                        end

                        v191 = v178(p48, v185)

                        if v191 == nil then
                            return nil
                        end

                        v192 = v171(p50, v191.startOffset)

                        if v192 ~= nil then
                            v192 = v192.text
                        end

                        if v192 == "function" then
                            return nil
                        end

                        expression = v191.expression
                        v193 = if v180 ~= nil then v180.getCallSignature(v191.startOffset, expression) else v180

                        if v193 == nil then
                            v193 = if v180 == nil and #p48 <= 16384 then v179(p48, sliceByOffset(p48, 0, v191.startOffset), expression, p51) else nil
                        end

                        if v193 == nil then
                            return nil
                        end

                        v195 = v119(v193, v184)
                        t25 = {
                            functionPath = expression
                        }

                        for v198, v199 in v195.signature do
                            t25[v198] = v199
                        end

                        description = v195.signature.description

                        if description ~= nil then
                            t25.description = description
                            t25.deprecated = v193.deprecated
                            t25.activeParameter = v184
                            t25.overloadIndex = v195.overloadIndex
                            t25.overloadCount = v195.overloadCount

                            return t25
                        end

                        t25.description = v193.description
                        t25.deprecated = v193.deprecated
                        t25.activeParameter = v184
                        t25.overloadIndex = v195.overloadIndex
                        t25.overloadCount = v195.overloadCount

                        return t25
                    end

                    if v189 == "{" then
                        if v183 > 0 then
                            v183 -= 1
                            continue
                        end

                        if v189 ~= "(" then
                            return nil
                        end

                        v191 = v178(p48, v185)

                        if v191 == nil then
                            return nil
                        end

                        v192 = v171(p50, v191.startOffset)

                        if v192 ~= nil then
                            v192 = v192.text
                        end

                        if v192 == "function" then
                            return nil
                        end

                        expression = v191.expression
                        v193 = if v180 ~= nil then v180.getCallSignature(v191.startOffset, expression) else v180

                        if v193 == nil then
                            v193 = if v180 == nil and #p48 <= 16384 then v179(p48, sliceByOffset(p48, 0, v191.startOffset), expression, p51) else nil
                        end

                        if v193 == nil then
                            return nil
                        end

                        v195 = v119(v193, v184)
                        t25 = {
                            functionPath = expression
                        }

                        for v200, v201 in v195.signature do
                            t25[v200] = v201
                        end

                        description = v195.signature.description

                        if description ~= nil then
                            t25.description = description
                            t25.deprecated = v193.deprecated
                            t25.activeParameter = v184
                            t25.overloadIndex = v195.overloadIndex
                            t25.overloadCount = v195.overloadCount

                            return t25
                        end

                        t25.description = v193.description
                        t25.deprecated = v193.deprecated
                        t25.activeParameter = v184
                        t25.overloadIndex = v195.overloadIndex
                        t25.overloadCount = v195.overloadCount

                        return t25
                    end

                    if v189 == "," and v183 == 0 then
                        v184 += 1
                    end
                end
            end

            continue
        end

        break
    end

    return nil
end

local function v202(p53, p54, p55) -- line: 869
    local v203 = string.gsub(p54, "^%s*(.-)%s*$", "%1")

    if v203 == "" or string.sub(v203, 1, 3) == "..." then
        return nil
    end

    local v204, v205 = string.match(v203, "^([%a_][%w_]*)%s*:%s*(.-)%s*$")
    local v206 = string.match(v203, "^([%a_][%w_]*)$")

    if v204 ~= nil then
        v206 = v204
    end

    if v206 == nil then
        return
    end

    local v207 = string.find(p54, v206, 1, true)

    table.insert(p53, {
        name = v206,
        startOffset = p55 + (if v207 == nil then 0 else v207 - 1),
        typeName = v205
    })
end

v128 = function(p56, p57, p58, p59) -- line: 892
    -- upvalues: sliceByOffset (copy), v165 (copy)
    local v208 = if p59 == nil then 1e999 else p59
    local v209 = p57[p58 + 1]

    if v209 == nil then
        return nil
    end

    local v211 = math.min(#p56, v208)
    local v212 = 0
    local v213 = v209.endOffset
    local v214 = false

    while true do
        if v214 then
            v213 += 1
        else
            v214 = true
        end

        if v213 < v211 then
            if not v165(p57, v213) then
                local v215 = sliceByOffset(p56, v213, v213 + 1)

                if v215 == "<" then
                    v212 += 1
                elseif v215 ~= ">" or sliceByOffset(p56, v213 - 1, v213) == "-" then
                    if v215 == "(" and v212 == 0 then
                        break
                    end
                else
                    v212 = math.max(0, v212 - 1)
                end
            end

            continue
        end

        v213 = nil
        break
    end

    if v213 == nil then
        return nil
    end

    local v217 = v213 + 1
    local n11 = 1
    local v218 = false

    while true do
        if v218 then
            v217 += 1
        else
            v218 = true
        end

        if not (v217 < v211) then
            return {
                openOffset = v213
            }
        end

        local v219

        if v165(p57, v217) then
            v219 = n11
        else
            local v220 = sliceByOffset(p56, v217, v217 + 1)

            if v220 == "(" then
                v219 = n11 + 1
            elseif v220 == ")" then
                local v221 = n11 - 1

                if v221 == 0 then
                    break
                else
                    v219 = v221
                end
            else
                v219 = n11
            end
        end

        n11 = v219
    end

    return {
        openOffset = v213,
        closeOffset = v217
    }
end

v129 = function(p60, p61, p62, p63) -- line: 966
    -- upvalues: sliceByOffset (copy), v165 (copy)
    local v222 = p61[p62 + 1]

    if v222 == nil then
        return nil
    end

    local v223 = p63

    while true do
        if v222.endOffset < v223 then
            local v224 = sliceByOffset(p60, v223 - 1, v223)

            if string.gsub(v224, "^%s*(.-)%s*$", "%1") == "" then
                v223 -= 1
                continue
            end
        end

        break
    end

    if sliceByOffset(p60, v223 - 1, v223) == ">" then
        local v226 = 1

        v223 -= 2

        local v225 = false

        while true do
            if v225 then
                v223 -= 1
            else
                v225 = true
            end

            if v222.endOffset <= v223 then
                if not v165(p61, v223) then
                    local v227 = sliceByOffset(p60, v223, v223 + 1)

                    if v227 ~= ">" or sliceByOffset(p60, v223 - 1, v223) == "-" then
                        if v227 == "<" then
                            v226 -= 1

                            if v226 == 0 then
                                break
                            end
                        end
                    else
                        v226 += 1
                    end
                end

                continue
            end

            v223 = nil
            break
        end

        if v223 == nil then
            return nil
        end

        while true do
            if v222.endOffset < v223 then
                local v228 = sliceByOffset(p60, v223 - 1, v223)

                if string.gsub(v228, "^%s*(.-)%s*$", "%1") == "" then
                    v223 -= 1
                    continue
                end
            end

            break
        end
    end

    local v229 = sliceByOffset(p60, v222.endOffset, v223)
    local v230 = string.gsub(v229, "^%s*(.-)%s*$", "%1")

    if string.match(v230, "^([%a_][%w_%.:]*)$") == nil then
        return nil
    end

    local v231 = string.find(v229, v230, 1, true)

    return {
        path = v230,
        startOffset = v222.endOffset + (if v231 == nil then 0 else v231 - 1)
    }
end

v130 = function(p64, p65) -- line: 1024
    -- upvalues: sliceByOffset (copy)
    if p65 == nil then
        return nil
    end

    local v234 = math.clamp(math.floor(p65.startOffset), 0, #p64)

    while v234 > 0 and string.byte(p64, v234) ~= 10 do
        v234 -= 1
    end

    local v235 = sliceByOffset(p64, v234, p65.startOffset)
    local v236 = string.gsub(v235, "^(%s*)const(%s+[%a_])", "%1local%2")
    local v237 = string.match(v236, "^%s*local%s+([%a_][%w_]*)%s*:%s*.-%s*=%s*$")

    if v237 == nil then
        v237 = string.match(v236, "^%s*local%s+([%a_][%w_%.:]*)%s*=%s*$")

        if v237 == nil then
            v237 = string.match(v236, "^%s*([%a_][%w_%.:]*)%s*=%s*$")
        end
    end

    if v237 == nil then
        return nil
    end

    local v238 = string.find(v236, v237, 1, true)

    return {
        path = v237,
        startOffset = p65.startOffset - #v236 + (if v238 == nil then 0 else v238 - 1)
    }
end

local function v239(p66, p67, p68, p69) -- line: 1047
    -- upvalues: sliceByOffset (copy), v128 (ref), v165 (copy), v202 (copy)
    local v240 = if p69 == nil then 1e999 else p69
    local t29 = {}
    local v242 = math.min(#p66, v240)
    local v243 = v128(p66, p67, p68, v240)

    if v243 ~= nil then
        local openOffset = v243.openOffset
        local v244 = openOffset + 1
        local v245 = 1
        local v246 = 0
        local v247 = 0
        local v248 = 0
        local v249 = openOffset + 1
        local v250 = false

        while true do
            if v250 then
                v249 += 1
            else
                v250 = true
            end

            if v249 < v242 then
                if not v165(p67, v249) then
                    local v251 = sliceByOffset(p66, v249, v249 + 1)

                    if v251 == "(" then
                        v245 += 1
                    elseif v251 == ")" then
                        v245 -= 1

                        if v245 == 0 then
                            v202(t29, sliceByOffset(p66, v244, v249), v244)
                            break
                        end
                    elseif v251 == "[" then
                        v246 += 1
                    elseif v251 == "]" then
                        v246 = math.max(0, v246 - 1)
                    elseif v251 == "{" then
                        v247 += 1
                    elseif v251 == "}" then
                        v247 = math.max(0, v247 - 1)
                    elseif v251 == "<" then
                        v248 += 1
                    elseif v251 == ">" then
                        v248 = math.max(0, v248 - 1)
                    elseif v251 == "," and v245 == 1 and v246 == 0 and v247 == 0 and v248 == 0 then
                        v202(t29, sliceByOffset(p66, v244, v249), v244)
                        v244 = v249 + 1
                    end
                end

                continue
            end

            break
        end

        if v245 > 0 and v244 < v242 then
            v202(t29, sliceByOffset(p66, v244, v242), v244)
        end
    end

    return t29
end

local t30 = {}

local function v255(p70, p71, p72) -- line: 1113
    local v256 = p70[p71]

    if v256 ~= nil then
        return v256
    end

    local t31 = {
        exact = false,
        name = p71,
        parentNames = {},
        genericParameters = {},
        indexFields = {},
        operators = {},
        source = p72,
        staticMembers = {},
        instanceMembers = {}
    }

    p70[p71] = t31

    return t31
end

local v257

local function v258(p73, p74, p75) -- line: 1138
    -- upvalues: v49 (copy), v257 (ref)
    local t32 = {}
    local n12 = 0
    local n13 = 0
    local v260 = false
    local v259

    while true do
        if v260 then
            n13 += 1
        else
            v260 = true
        end

        if not (n13 < #p74) then
            return v259
        end

        if not p75() then
            break
        end

        local v261 = p74[n13 + 1]
        local v262 = v259

        if v261.text == "return" and #t32 == 0 then
            local v263 = string.find(p73, "\n", v261.endOffset + 1, true)
            local v264 = if v263 == nil then #p73 else v263 - 1
            local v265 = v49(p73, p74, v261.startOffset, v264)

            v262 = string.match(v265, "^return%s+([%a_][%w_]*)%s*;?%s*$")

            if v262 == nil then
                v262 = v259
            end
        end

        v259 = v262

        if v261.text ~= "function" and (v261.text ~= "if" or not v257(p73, p74, n13)) then
            if v261.text == "for" or v261.text == "while" then
                table.insert(t32, "end")
                n12 += 1
            elseif v261.text == "repeat" then
                table.insert(t32, "until")
            elseif v261.text == "do" then
                if n12 > 0 then
                    n12 -= 1
                else
                    table.insert(t32, "end")
                end
            elseif v261.text == t32[#t32 - 1 + 1] then
                t32[#t32] = nil
            end
        else
            table.insert(t32, "end")
        end
    end

    return false
end

local function v266(p76, p77, p78, p79) -- line: 1187
    -- upvalues: sliceByOffset (copy), v44 (copy)
    local t33 = {}
    local v267 = p78
    local v268 = v44(p77, p78)
    local v269 = false

    while true do
        if v269 then
            v268 += 1
        else
            v269 = true
        end

        local v270, v271

        if v268 < #p77 then
            local v272 = p77[v268 + 1]

            if p79 <= v272.startOffset then
                v271 = true
            else
                if v272.type == "comment" or v272.type == "string" then
                    local v273 = math.max(p78, v272.startOffset)

                    v270 = math.min(p79, v272.endOffset)

                    if v267 < v273 then
                        table.insert(t33, (sliceByOffset(p76, v267, v273)))
                    end

                    table.insert(t33, (string.gsub(sliceByOffset(p76, v273, v270), "[^\n]", " ")))
                else
                    v270 = v267
                end

                v271 = false
            end
        else
            v271 = true
        end

        if v271 then
            break
        end

        v267 = v270
    end

    if v267 < p79 then
        table.insert(t33, (sliceByOffset(p76, v267, p79)))
    end

    return table.concat(t33, "")
end

local function v277(p80, p81, p82, p83, p84) -- line: 1226
    -- upvalues: v14 (copy), v257 (ref), v266 (copy)
    local t34 = {}

    table.insert(t34, {
        closer = "end",
        functionBlock = true
    })

    local t36 = {}

    local function v278(p85) -- line: 1235
        -- upvalues: p80 (copy), p81 (copy), v266 (copy)
        local v281 = math.clamp(math.floor(p85.startOffset), 0, #p80)

        while v281 > 0 and string.byte(p80, v281) ~= 10 do
            v281 -= 1
        end

        local v282 = string.find(p80, "\n", p85.endOffset + 1, true)
        local v284 = v266(p80, p81, v281, if v282 == nil then #p80 else v282 - 1)

        return (string.gsub(v284, "^%s*(.-)%s*$", "%1"))
    end

    local function v285(p86) -- line: 1241
        -- upvalues: p83 (copy), v14 (copy)
        local v286 = string.match(string.gsub(p86, "^%s*(.-)%s*$", "%1"), "^setmetatable%s*(%b())%s*$")

        if v286 == nil then
            return false
        end

        local v287 = v14((string.sub(v286, 2, -2)))
        local v288 = table.create(#v287)

        for v289, v290 in v287 do
            local _ = v289 - 1

            v288[v289] = string.gsub(v290, "^%s*(.-)%s*$", "%1")
        end

        return v288[2] == p83
    end

    local v291 = 1
    local v292 = 0
    local v293 = p82 + 1
    local v294 = false

    while true do
        if v294 then
            v293 += 1
        else
            v294 = true
        end

        if not (v293 < #p81) or #t34 == 0 then
            return false
        end

        if p84() then
            local v295 = p81[v293 + 1]
            local v296, v297

            if v291 == 1 then
                local v298 = v295.text == "local"
                local v299 = if not v298 then (if v295 == nil then v295 else v295.type) == "keyword" and v295.text == "const" else nil

                if v298 or v299 then
                    local v300 = v278(v295)
                    local v301 = string.gsub(v300, "^(%s*)const(%s+[%a_])", "%1local%2")
                    local v302, v303 = string.match(v301, "^local%s+([%a_][%w_]*)%s*=%s*(.-)%s*;?%s*$")

                    if v302 == nil then
                        v302, v303 = string.match(v301, "^local%s+([%a_][%w_]*)%s*:%s*.-%s*=%s*(.-)%s*;?%s*$")
                    end

                    if v302 ~= nil and v303 ~= nil and v285(v303) then
                        t36[v302] = true
                    end
                elseif v291 == 1 and v295.text == "return" then
                    local v304 = string.match(v278(v295), "^return%s+(.-)%s*;?%s*$")

                    if v304 ~= nil and (v285(v304) or t36[string.gsub(v304, "^%s*(.-)%s*$", "%1")] ~= nil) then
                        return true
                    end
                end

                v297 = v292

                if v295.text == "function" then
                    table.insert(t34, {
                        closer = "end",
                        functionBlock = true
                    })
                    v296 = v291 + 1
                else
                    local v305 = v295.text == "if"
                    local v306

                    if v305 then
                        v306 = v257(p80, p81, v293)
                    end

                    v296 = v291

                    if not v305 or not v306 then
                        local v308 = v295.text == "for"
                        local v309 = if not v308 then v295.text == "while" else nil

                        if v308 or v309 then
                            table.insert(t34, {
                                closer = "end",
                                functionBlock = false
                            })
                            v297 = v292 + 1
                        elseif v295.text == "repeat" then
                            table.insert(t34, {
                                closer = "until",
                                functionBlock = false
                            })
                        elseif v295.text == "do" then
                            if v292 > 0 then
                                v297 = v292 - 1
                            else
                                table.insert(t34, {
                                    closer = "end",
                                    functionBlock = false
                                })
                            end
                        else
                            local text = v295.text
                            local v310 = t34[#t34 - 1 + 1]

                            if v310 ~= nil then
                                v310 = v310.closer
                            end

                            if text == v310 then
                                local v311 = #t34
                                local v312 = t34[v311]

                                t34[v311] = nil

                                if v312 ~= nil then
                                    v312 = v312.functionBlock
                                end

                                if v312 == true then
                                    v296 = v291 - 1
                                end
                            end
                        end
                    else
                        table.insert(t34, {
                            closer = "end",
                            functionBlock = false
                        })
                    end
                end
            else
                if v291 == 1 and v295.text == "return" then
                    local v313 = string.match(v278(v295), "^return%s+(.-)%s*;?%s*$")

                    if v313 ~= nil and (v285(v313) or t36[string.gsub(v313, "^%s*(.-)%s*$", "%1")] ~= nil) then
                        return true
                    end
                end

                v297 = v292

                if v295.text == "function" then
                    table.insert(t34, {
                        closer = "end",
                        functionBlock = true
                    })
                    v296 = v291 + 1
                else
                    v296 = v291

                    if v295.text == "if" then
                        local v314 = v257

                        if v314(p80, p81, v293) then
                            table.insert(t34, {
                                closer = "end",
                                functionBlock = false
                            })
                        elseif v295.text == "for" or v295.text == "while" then
                            table.insert(t34, {
                                closer = "end",
                                functionBlock = false
                            })
                            v297 = v292 + 1
                        elseif v295.text == "repeat" then
                            table.insert(t34, {
                                closer = "until",
                                functionBlock = false
                            })
                        elseif v295.text == "do" then
                            if v292 > 0 then
                                v297 = v292 - 1
                            else
                                table.insert(t34, {
                                    closer = "end",
                                    functionBlock = false
                                })
                            end
                        else
                            local text = v295.text
                            local v315 = t34[#t34 - 1 + 1]

                            if v315 ~= nil then
                                v315 = v315.closer
                            end

                            if text == v315 then
                                local v316 = #t34
                                local v317 = t34[v316]

                                t34[v316] = nil

                                if v317 ~= nil then
                                    v317 = v317.functionBlock
                                end

                                if v317 == true then
                                    v296 = v291 - 1
                                end
                            end
                        end
                    elseif v295.text == "for" or v295.text == "while" then
                        table.insert(t34, {
                            closer = "end",
                            functionBlock = false
                        })
                        v297 = v292 + 1
                    elseif v295.text == "repeat" then
                        table.insert(t34, {
                            closer = "until",
                            functionBlock = false
                        })
                    elseif v295.text == "do" then
                        if v292 > 0 then
                            v297 = v292 - 1
                        else
                            table.insert(t34, {
                                closer = "end",
                                functionBlock = false
                            })
                        end
                    else
                        local text = v295.text
                        local v318 = t34[#t34 - 1 + 1]

                        if v318 ~= nil then
                            v318 = v318.closer
                        end

                        if text == v318 then
                            local v319 = #t34
                            local v320 = t34[v319]

                            t34[v319] = nil

                            if v320 ~= nil then
                                v320 = v320.functionBlock
                            end

                            if v320 == true then
                                v296 = v291 - 1
                            end
                        end
                    end
                end
            end

            v291 = v296
            v292 = v297
            continue
        end

        break
    end

    return nil
end

local function v321(p87) -- line: 1354
    local v322 = string.gsub(p87, "^%s*(.-)%s*$", "%1")
    local v323 = string.sub(v322, 1, 1)

    if v323 ~= "\"" and v323 ~= "'" and v323 ~= "`" then
        if tonumber(v322) ~= nil then
            return "number"
        end

        if v322 == "true" or v322 == "false" then
            return "bool"
        end

        return if string.sub(v322, 1, 1) == "{" and string.sub(v322, -1) == "}" then "table" else nil
    end

    if string.sub(v322, -1) == v323 then
        return "string"
    end

    if tonumber(v322) ~= nil then
        return "number"
    end

    if v322 == "true" or v322 == "false" then
        return "bool"
    end

    return if string.sub(v322, 1, 1) == "{" and string.sub(v322, -1) == "}" then "table" else nil
end

local v324, v325

local function v326(p88, p89, p90, p91, p92) -- line: 1372
    -- upvalues: v91 (ref), scanScriptTokens (copy), getScriptAnnotationAnalysisCancellable (copy), getScriptAnnotationBlockAtOffset (copy), parseScriptAnnotationFunctionType (copy), parseScriptAnnotationTypeApplication (copy), v12 (copy), v128 (ref), v129 (ref), v130 (ref), v131 (copy), t30 (copy), v255 (copy), v258 (copy), v277 (copy), v321 (copy), v324 (ref), v325 (ref)
    local v327 = p92
    local v328 = p92

    if p92 == nil then
        v328 = v12
        v327 = v12
    end

    local v329 = t30[p88]

    if v329 ~= nil then
        return v329
    end

    local t52 = {}

    p90 = p90 or getScriptAnnotationAnalysisCancellable(p88, v328)

    if p90 == nil then
        return nil
    end

    local n14 = 0

    for _, v331 in string.split(p88, "\n") do
        if not v328() then
            return nil
        end

        local v332 = string.gsub(v331, "%-%-.*$", "")
        local v333 = string.gsub(v332, "^(%s*)const(%s+[%a_])", "%1local%2")
        local v334 = string.match(v333, "^%s*local%s+([%a_][%w_]*)%s*=%s*%{")

        if v334 == nil then
            v334 = string.match(v333, "^%s*local%s+([%a_][%w_]*)%s*:%s*.-%s*=%s*%{")

            if v334 == nil then
                v334 = string.match(v333, "^%s*local%s+([%a_][%w_]*)%s*=%s*table%.freeze%s*%(")

                if v334 == nil then
                    v334 = string.match(v333, "^%s*local%s+([%a_][%w_]*)%s*:%s*.-%s*=%s*table%.freeze%s*%(")
                end
            end
        end

        if v334 ~= nil then
            local v335 = v255(t52, v334, p88)
            local v336 = string.find(v331, v334, 1, true)
            local v338 = getScriptAnnotationBlockAtOffset(p90, n14 + (if v336 == nil then 0 else v336 - 1))
            local v339 = if v338 == nil then v338 else v338.class
            local v340 = if v338 == nil then v338 else v338.enum

            if v339 ~= nil then
                v335.name = v339.name
                v335.parentName = v339.parentName
                v335.parentNames = v339.parentNames
                v335.exact = v339.exact
                v335.genericParameters = v339.genericParameters
                v335.indexFields = v339.indexFields
                v335.operators = v339.operators

                local description = v339.description

                if description == nil then
                    description = if v338 ~= nil then v338.description else v338
                end

                v335.description = description

                for _, v341 in v339.fields do
                    local v342 = parseScriptAnnotationFunctionType(v341.typeName)

                    v335.instanceMembers[v341.name] = {
                        returnsInstance = false,
                        completion = {
                            label = v341.name,
                            kind = v342 == nil and "Field" or "Method",
                            callable = v342 ~= nil or nil,
                            description = v341.description
                        },
                        signature = v342,
                        typeName = if v341.optional then v341.typeName .. "?" else v341.typeName,
                        visibility = v341.visibility,
                        declaringType = v339.name,
                        declaringSource = p88
                    }
                end
            end

            if v340 ~= nil then
                v335.name = v340.name

                local description = v340.description

                if description == nil then
                    description = if v338 ~= nil then v338.description else v338
                end

                v335.description = description

                local t55 = {}

                for v343, v344 in v340.members do
                    t55[if v340.useKeys then v343 else v344.value] = true
                    v335.staticMembers[v343] = {
                        returnsInstance = false,
                        completion = {
                            kind = "Field",
                            label = v343
                        },
                        typeName = v340.name,
                        declaringType = v340.name,
                        declaringSource = p88
                    }
                end

                v335.enumValues = t55
            end

            if (if v338 == nil then v338 else v338.deprecated) ~= nil then
                v335.deprecated = v338.deprecated
            end
        end

        n14 += #v331 + 1
    end

    p89 = p89 or scanScriptTokens(p88)
    p91 = p91 or v131(p88, p89, p90, v328)

    if p91 == nil then
        return nil
    end

    local n15 = 0
    local v347 = false

    while true do
        if v347 then
            n15 += 1
        else
            v347 = true
        end

        if n15 < #p89 then
            if not v328() then
                return nil
            end

            if p89[n15 + 1].text == "function" then
                local v348 = v128(p88, p89, n15)

                if (if v348 == nil then v348 else v348.closeOffset) ~= nil then
                    local v349 = v129(p88, p89, n15, v348.openOffset) or v130(p88, p89[n15 + 1])
                    local v350, v351, v352, v353

                    if v349 ~= nil then
                        local v354

                        v350, v354, v351 = string.match(v349.path, "^([%a_][%w_]*)([%.:])([%a_][%w_]*)$")

                        if v350 ~= nil and v354 ~= nil and v351 ~= nil then
                            v352 = v255(t52, v350, p88)
                            v353 = v354 == ":"

                            local v355 = p91[string.gsub(v349.path, ":", ".")]
                            local v356

                            if v353 then
                                local parameters

                                if v355 ~= nil then
                                    parameters = v355.parameters

                                    if parameters ~= nil then
                                        parameters = parameters[1]

                                        if parameters ~= nil then
                                            parameters = parameters.name
                                        end
                                    end
                                else
                                    parameters = v355
                                end

                                v355 = (if parameters == "self" then v91(v355) else nil) or v355
                                v356 = false
                            else
                                v356 = v277(p88, p89, n15, v350, v328)
                            end

                            if v356 == nil then
                                return nil
                            end

                            local v357 = not v353

                            if v357 then
                                if v356 then
                                    v357 = v356
                                else
                                    local v358 = if v355 == nil then v355 else v355.returnType
                                    local v359 = v324

                                    v357 = v359(v358, p88) == v352.name
                                end
                            end

                            local t57 = {
                                kind = "Method",
                                callable = true,
                                label = v351,
                                description = if v355 == nil then v355 else v355.description
                            }

                            t57.deprecated = if v355 == nil then v355 else v355.deprecated

                            local t56 = {
                                completion = t57,
                                signature = v355,
                                returnsInstance = v357,
                                visibility = if v355 == nil then v355 else v355.visibility
                            }

                            t56.declaringType = v352.name
                            t56.declaringSource = p88;
                            (if v353 then v352.instanceMembers else v352.staticMembers)[v351] = t56

                            if not v353 then
                                local parameters

                                if v355 ~= nil then
                                    parameters = v355.parameters

                                    if parameters ~= nil then
                                        parameters = parameters[1]

                                        if parameters ~= nil then
                                            parameters = parameters.name
                                        end
                                    end
                                else
                                    parameters = v355
                                end

                                local v360 = if parameters == "self" then v91(v355) else nil

                                if v360 ~= nil then
                                    local instanceMembers = v352.instanceMembers
                                    local t58 = {}

                                    for v361, v362 in t56 do
                                        t58[v361] = v362
                                    end

                                    t58.signature = v360
                                    instanceMembers[v351] = t58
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

    local n16 = 0

    for _, v363 in string.split(p88, "\n") do
        if not v328() then
            return nil
        end

        local v364 = string.gsub(v363, "%-%-.*$", "")
        local v365, v366, v367 = string.match(v364, "^%s*([%a_][%w_]*)%.([%a_][%w_]*)%s*=%s*(.-)%s*;?%s*$")

        if v365 ~= nil and v366 ~= nil and v367 ~= nil and string.sub(v366, 1, 2) ~= "__" then
            local v368 = t52[v365]

            if v368 ~= nil and v368.staticMembers[v366] == nil then
                local v369 = string.find(v363, v366, 1, true)
                local v371 = getScriptAnnotationBlockAtOffset(p90, n16 + (if v369 == nil then 0 else v369 - 1))
                local v372 = if v371 == nil then v371 else v371.typeName

                if v372 == nil then
                    v372 = v321(v367)
                end

                local staticMembers = v368.staticMembers
                local t59 = {}
                local t60 = {
                    kind = "Field",
                    label = v366
                }
                local v373 = if v371 == nil then v371 else v371.typeDescription

                if v373 == nil then
                    v373 = if v371 ~= nil then v371.description else v371
                end

                t60.description = v373
                t60.deprecated = if v371 == nil then v371 else v371.deprecated
                t59.completion = t60
                t59.returnsInstance = false
                t59.typeName = v372
                t59.visibility = if v371 ~= nil then v371.visibility else v371
                t59.declaringType = v368.name
                t59.declaringSource = p88
                staticMembers[v366] = t59
            end
        end

        n16 += #v363 + 1
    end

    local t61 = {}

    for _, v374 in t52 do
        t61[v374.name] = v374
    end

    local t62 = {}
    local t63 = {}
    local v375

    v375 = function(p93) -- line: 1676
        -- upvalues: v327 (ref), v375 (ref), t61 (copy), t62 (copy), t63 (copy), parseScriptAnnotationTypeApplication (copy), v325 (ref)
        if not v327() then
            return false
        end

        local v376 = t63[p93.name] ~= nil

        if not v376 then
            v376 = t62[p93.name] ~= nil
        end

        if not v376 then
            t62[p93.name] = true

            for _, v377 in p93.parentNames do
                local v378 = parseScriptAnnotationTypeApplication(v377)

                if v378 ~= nil then
                    v378 = v378.name
                end

                if v378 == nil then
                    v378 = v377
                end

                local v379 = t61[v378]

                if v379 ~= nil then
                    if not v375(v379) then
                        return false
                    end

                    for v380, v381 in v325(v379, v377).instanceMembers do
                        if p93.instanceMembers[v380] == nil then
                            p93.instanceMembers[v380] = v381
                        end
                    end
                end
            end

            t62[p93.name] = nil
            t63[p93.name] = true
        end

        return true
    end

    for _, v382 in t52 do
        if not v375(v382) then
            return nil
        end
    end

    local v383 = v258(p88, p89, v327)

    if v383 == false then
        return nil
    end

    local t64 = {
        tables = t52,
        types = t61,
        exportedTable = if v383 == nil then nil else t52[v383]
    }
    local n17 = 0

    for _ in t30 do
        n17 += 1
    end

    if n17 >= 32 then
        table.clear(t30)
    end

    t30[p88] = t64

    return t64
end

local function v384(p94, p95, p96, p97) -- line: 1748
    -- upvalues: v12 (copy), v326 (copy)
    return (v326(p94, p95, p96, p97, v12))
end

local v385

v385 = function(p98, p99, p100) -- line: 1752
    -- upvalues: v385 (ref), parseScriptAnnotationTypeApplication (copy), v12 (copy), v325 (ref), v326 (copy)
    local v386 = if p100 == nil then {} else p100

    if p99 == nil or #p98.parentNames == 0 or v386[p98.name] ~= nil then
        return p98
    end

    v386[p98.name] = true

    local t65 = {}

    for _, v387 in p98.parentNames do
        local v388 = parseScriptAnnotationTypeApplication(v387)

        if v388 ~= nil then
            v388 = v388.name
        end

        if v388 == nil then
            v388 = v387
        end

        local v389

        for _, v390 in p99.scripts do
            v389 = v326(v390, nil, nil, nil, v12).types[v388]

            if v389 ~= nil then
                break
            end
        end

        if v389 ~= nil then
            for v391, v392 in v325(v385(v389, p99, v386), v387).instanceMembers do
                t65[v391] = v392
            end
        end
    end

    for v393, v394 in p98.instanceMembers do
        t65[v393] = v394
    end

    local t66 = {}

    for v395, v396 in p98 do
        t66[v395] = v396
    end

    t66.instanceMembers = t65

    return t66
end

local function v397(p101) -- line: 1804
    local v398 = string.split(p101, ".lua")[1]
    local v399 = string.split(v398, ".")
    local v400 = #v399
    local v401 = v399[v400]

    v399[v400] = nil

    if v401 ~= nil then
        v398 = v401
    end

    local v402 = string.split(v398, "/")
    local v403 = #v402
    local v404 = v402[v403]

    v402[v403] = nil

    if v404 ~= nil then
        v398 = v404
    end

    return v398
end

local t67 = {}
local v405

local function getScriptRequiredScriptNames(p102, p103) -- line: 1833
    -- upvalues: scanScriptTokens (copy), v397 (copy), t67 (copy), v405 (ref)
    local v406 = t67[p102]

    if v406 ~= nil then
        return v406
    end

    local t68 = {}
    local v407 = p103 or scanScriptTokens(p102)

    local function v408(p104) -- line: 1841
        -- upvalues: v407 (copy)
        while true do
            if p104 < #v407 then
                local text = v407[p104 + 1].text

                if string.gsub(text, "^%s*(.-)%s*$", "%1") == "" or v407[p104 + 1].type == "comment" then
                    p104 += 1
                    continue
                end
            end

            break
        end

        return p104
    end

    local n18 = 0
    local v410 = false

    repeat
        if v410 then
            n18 += 1
        else
            v410 = true
        end

        local v411 = false
        local v412 = false
        local v413 = false
        local v414 = false
        local v415 = false

        if n18 < #v407 then
            v411 = true
        else
            v415 = true
        end

        if v411 then
            if v407[n18 + 1].text == "require" then
                v412 = true
            else
                v415 = false
            end
        end

        v411 = false

        local v416, v417, v418, v419

        if v412 then
            local v420 = v408(n18 + 1)
            local v421 = v408(v420 + 1)

            v416 = v408(v421 + 1)
            v417 = v407[v421 + 1]
            v418 = v407[v420 + 1]

            if v418 ~= nil then
                v411 = true
            else
                v419 = v418
                v413 = true
            end
        end

        v412 = false

        if v411 then
            v419 = v418.text
            v413 = true
        end

        v411 = false

        if v413 then
            if v419 == "(" then
                v412 = true
            else
                v411 = true
            end
        end

        v413 = false

        local v422

        if v411 then
            v422 = true
            v413 = true
        end

        v411 = false

        if v412 then
            v422 = false
            v413 = true
        end

        v412 = false

        local v423

        if v413 then
            if v422 then
                v423 = v422
                v411 = true
            else
                v412 = true
            end
        end

        v413 = false

        local v424

        if v412 then
            if v417 ~= nil then
                v413 = true
            else
                v424 = v417
                v414 = true
            end
        end

        v412 = false

        if v413 then
            v424 = v417.type
            v414 = true
        end

        v413 = false

        if v414 then
            if v424 == "string" then
                v412 = true
            else
                v413 = true
            end
        end

        v414 = false

        local v425

        if v413 then
            v425 = true
            v414 = true
        end

        v413 = false

        if v412 then
            v425 = false
            v414 = true
        end

        v412 = false

        if v414 then
            if v425 then
                v423 = v425
                v411 = true
            else
                v412 = true
            end
        end

        v414 = false

        local v426, v427

        if v412 then
            v426 = v407[v416 + 1]

            if v426 ~= nil then
                v414 = true
            else
                v427 = v426
                v413 = true
            end
        end

        v412 = false

        if v414 then
            v427 = v426.text
            v413 = true
        end

        v414 = false

        if v413 then
            if v427 == ")" then
                v412 = true
            else
                v414 = true
            end
        end

        if v414 then
            v423 = true
            v411 = true
        end

        if v412 then
            v423 = false
            v411 = true
        end

        v412 = false

        if v411 then
            if v423 then
                v415 = false
            else
                v412 = true
            end
        end

        v411 = false

        local v428

        if v412 then
            v428 = v405(v417.text)

            if v428 ~= nil then
                v411 = true
            else
                v415 = false
            end
        end

        if v411 then
            v415 = false
            t68[v397(v428)] = true
        end
    until v415

    local n19 = 0

    for _ in t67 do
        n19 += 1
    end

    if n19 >= 64 then
        table.clear(t67)
    end

    t67[p102] = t68

    return t68
end

local function v429(p105, p106) -- line: 1909
    -- upvalues: v397 (copy)
    if p105 == nil then
        return nil
    end

    local v430 = v397(p106)
    local v431 = p105.scripts[v430]

    if v431 ~= nil then
        return v431
    end

    for v432, v433 in p105.scripts do
        if v397(v432) == v430 then
            return v433
        end
    end

    return nil
end

local function getScriptWorkspaceDependencyNames(p107, p108) -- line: 1926
    -- upvalues: getScriptRequiredScriptNames (copy), v429 (copy)
    local t69 = {}
    local t70 = {}

    for v434 in getScriptRequiredScriptNames(p107) do
        table.insert(t70, v434)
    end

    while #t70 ~= 0 do
        local v435 = #t70
        local v436 = t70[v435]

        t70[v435] = nil

        if t69[v436] == nil then
            t69[v436] = true

            local v437 = v429(p108, v436)

            if v437 ~= nil then
                for v438 in getScriptRequiredScriptNames(v437) do
                    if t69[v438] == nil then
                        table.insert(t70, v438)
                    end
                end
            end
        end
    end

    return t69
end

local function didScriptWorkspaceDependenciesChange(p109, p110, p111) -- line: 1955
    -- upvalues: v429 (copy), getScriptWorkspaceDependencyNames (copy)
    local v439 = getScriptWorkspaceDependencyNames(p109, p110)

    for v440 in getScriptWorkspaceDependencyNames(p109, p111) do
        v439[v440] = true
    end

    for v441 in v439 do
        if v429(p110, v441) ~= v429(p111, v441) then
            return true
        end
    end

    return false
end

v405 = function(p112) -- line: 1975
    local v442 = string.gsub(p112, "^%s*(.-)%s*$", "%1")
    local v443 = string.sub(v442, 1, 1)

    return if (v443 == "\"" or v443 == "'") and string.sub(v442, -1) == v443 then string.sub(v442, 2, -2) else nil
end

local v444, v445, v446
local t71 = {}
local t72 = {}

v257 = function(p113, p114, p115) -- line: 1988
    -- upvalues: sliceByOffset (copy)
    local v447 = p114[p115 + 1]
    local v450 = math.clamp(math.floor(v447.startOffset), 0, #p113)

    while v450 > 0 and string.byte(p113, v450) ~= 10 do
        v450 -= 1
    end

    local v451 = sliceByOffset(p113, v450, v447.startOffset)

    if string.gsub(v451, "^%s*(.-)%s*$", "%1") == "" then
        return true
    end

    local v452 = false
    local v453 = p115 - 1
    local v454

    while true do
        if v452 then
            v453 -= 1
        else
            v452 = true
        end

        if v453 >= 0 then
            local text = p114[v453 + 1].text

            v454 = string.gsub(text, "^%s*(.-)%s*$", "%1")

            if v454 == "" then
                continue
            end
        else
            v454 = nil
        end

        break
    end

    if v454 == "do" or v454 == "then" or v454 == "else" or v454 == ";" or v454 == ")" then
        return true
    end

    return v454 == "repeat"
end

local function v455(p116, p117) -- line: 2017
    local v456 = p117 - 1

    while v456 >= 0 do
        local text = p116[v456 + 1].text

        if string.gsub(text, "^%s*(.-)%s*$", "%1") == "" then
            v456 -= 1
            continue
        end

        break
    end

    local v457 = p116[v456 + 1]

    if v457 ~= nil then
        v457 = v457.text
    end

    local v458 = v457 ~= "local"

    if v458 then
        local v459 = p116[v456 + 1]

        v458 = not ((if v459 == nil then v459 else v459.type) == "keyword" and v459.text == "const")
    end

    if v458 then
        return nil
    end

    local v460 = p117 + 1

    while true do
        if v460 < #p116 then
            local text = p116[v460 + 1].text

            if string.gsub(text, "^%s*(.-)%s*$", "%1") == "" then
                v460 += 1
                continue
            end
        end

        break
    end

    return p116[v460 + 1]
end

local function v461(p118, p119, p120, p121) -- line: 2039
    local v462 = p119[p120 + 1]

    if v462 == nil then
        return nil
    end

    local v465 = math.min(#p118, p121, v462.endOffset + 4096)
    local v466 = 0
    local v467 = 0
    local v468 = 0
    local v469 = p120 + 1
    local v470 = false

    while true do
        if v470 then
            v469 += 1
        else
            v470 = true
        end

        if not (v469 < #p119) then
            return nil
        end

        local v471 = p119[v469 + 1]

        if v465 <= v471.startOffset then
            return nil
        end

        if v471.type ~= "string" then
            local n20 = 1
            local v472 = false

            while true do
                if v472 then
                    n20 += 1
                else
                    v472 = true
                end

                if n20 <= #v471.text then
                    local v473 = v471.startOffset + n20 - 1

                    if v465 <= v473 then
                        break
                    end

                    local v474 = string.sub(v471.text, n20, n20)

                    if v466 == 0 and v467 == 0 and v468 == 0 and (v474 == "\n" or v474 == ";") then
                        return v473
                    end

                    if v471.type ~= "comment" then
                        if v474 == "(" then
                            v466 += 1
                        elseif v474 == ")" then
                            v466 = math.max(0, v466 - 1)
                        elseif v474 == "[" then
                            v467 += 1
                        elseif v474 == "]" then
                            v467 = math.max(0, v467 - 1)
                        elseif v474 == "{" then
                            v468 += 1
                        elseif v474 == "}" then
                            v468 = math.max(0, v468 - 1)
                        end
                    end

                    continue
                end

                break
            end
        end
    end
end

local function v478(p122, p123, p124) -- line: 2110
    -- upvalues: v31 (copy), getScriptSignatureContext (copy)
    local v479 = getScriptSignatureContext(p122, p123, p124)

    if v479 ~= nil then
        local parameters = v479.parameters

        if parameters ~= nil then
            v479 = parameters[v479.activeParameter + 1]

            if v479 ~= nil then
                v479 = v479.type
            end
        else
            v479 = parameters
        end
    end

    if v479 == nil then
        return {}
    end

    return (v31(v479))
end

local v480

local function v481(p125, p126, p127, p128, p129, p130, p131) -- line: 2126
    -- upvalues: sliceByOffset (copy), v12 (copy), v128 (ref), v129 (ref), v131 (copy), v239 (copy), v257 (ref), v324 (ref), v455 (copy), v461 (copy), v478 (copy), v480 (ref)
    local v482 = p128 ~= nil and p128
    local v483 = v482 or p130 ~= nil
    local t73 = {}

    table.insert(t73, {
        declarations = {}
    })

    local t75 = {}

    local function v484(p132, p133) -- line: 2136
        -- upvalues: p126 (copy), p127 (copy)
        local t76 = {}
        local n21 = 0
        local n22 = 0
        local n23 = 0
        local n24 = 0
        local v485 = true
        local v486 = false
        local v487 = p132
        local v488 = false

        while true do
            if v488 then
                v487 += 1
            else
                v488 = true
            end

            local v489, v490

            if v487 < #p127 then
                v489 = p127[v487 + 1]

                if v489.startOffset >= p126 then
                    v490 = true
                elseif v489.type == "iden" then
                    local text = v489.text

                    v490 = string.gsub(text, "^%s*(.-)%s*$", "%1") == "" and string.find(v489.text, "\n", 1, true) ~= nil and not v485
                else
                    v490 = false
                end
            else
                v490 = true
            end

            if v490 then
                break
            end

            local v491 = n21 == 0 and n22 == 0 and n23 == 0 and n24 == 0

            if v491 and p133[v489.text] ~= nil then
                break
            end

            local v492 = v485

            if v491 and v485 then
                local text = v489.text

                if string.match(text, "^[%a_][%w_]*$") ~= nil then
                    local t77 = {
                        kind = "local",
                        name = v489.text,
                        startOffset = v489.startOffset
                    }

                    v492 = false
                    table.insert(t76, t77)
                end
            end

            v485 = v492

            if v489.type == "operator" then
                local n25 = 1
                local v493 = false
                local v494

                while true do
                    if v493 then
                        n25 += 1
                    else
                        v493 = true
                    end

                    if n25 <= #v489.text then
                        local v495 = string.sub(v489.text, n25, n25)
                        local v496 = n21 == 0 and n22 == 0 and n23 == 0 and n24 == 0

                        if not v496 or p133[v495] == nil then
                            local v497 = if v496 then v495 == "," else nil

                            if not v496 or not v497 then
                                if v495 == "(" then
                                    n21 += 1
                                elseif v495 == ")" then
                                    n21 = math.max(0, n21 - 1)
                                elseif v495 == "[" then
                                    n22 += 1
                                elseif v495 == "]" then
                                    n22 = math.max(0, n22 - 1)
                                elseif v495 == "{" then
                                    n23 += 1
                                elseif v495 == "}" then
                                    n23 = math.max(0, n23 - 1)
                                elseif v495 == "<" then
                                    n24 += 1
                                elseif v495 == ">" then
                                    n24 = math.max(0, n24 - 1)
                                end
                            else
                                v485 = true
                            end

                            continue
                        end

                        v494 = true
                    else
                        v494 = v486
                    end

                    break
                end

                if v494 then
                    break
                end

                v486 = v494
            end
        end

        return t76
    end

    local n26 = 0
    local v502 = false

    while true do
        if v502 then
            n26 += 1
        else
            v502 = true
        end

        if n26 < #p127 then
            local v503 = p127[n26 + 1]

            if p126 <= v503.startOffset then
                break
            end

            if v503.text ~= "local" and not ((if v503 == nil then v503 else v503.type) == "keyword" and v503.text == "const") then
                if v503.text == "for" then
                    local v504 = n26 + 1
                    local v505 = false
                    local v506

                    while true do
                        if v505 then
                            v504 += 1
                        else
                            v505 = true
                        end

                        if v504 < #p127 then
                            local v507 = p127[v504 + 1]

                            if p126 <= v507.startOffset or v507.text == "in" then
                                v506 = false
                                break
                            end

                            if v507.text == "=" then
                                v506 = true
                                break
                            end

                            continue
                        end

                        v506 = false
                        break
                    end

                    local t78 = {}

                    for _, v508 in v484(n26 + 1, {
                            ["="] = true,
                            ["in"] = true
                        }) do
                        local name = v508.name
                        local v509 = v508

                        if v506 then
                            v509 = {}

                            for v510, v511 in v508 do
                                v509[v510] = v511
                            end

                            v509.typeName = "number"
                        end

                        t78[name] = v509

                        if v506 and p131 ~= nil then
                            p131[v508.startOffset] = "number"
                        end
                    end

                    table.insert(t75, {
                        declarations = t78,
                        parentDepth = #t73
                    })
                elseif v503.text == "while" then
                    table.insert(t75, {
                        declarations = {},
                        parentDepth = #t73
                    })
                elseif v503.text == "function" then
                    local v512 = v128(p125, p127, n26, p126)
                    local v513 = if v512 == nil then nil else v129(p125, p127, n26, v512.openOffset)

                    if v513 ~= nil then
                        local path = v513.path

                        if string.match(path, "^[%a_][%w_]*$") ~= nil and v455(p127, n26) == nil then
                            local t81 = {
                                {
                                    kind = "local",
                                    name = v513.path,
                                    startOffset = v513.startOffset
                                }
                            }
                            local declarations = t73[#t73 - 1 + 1].declarations

                            for _, v514 in t81 do
                                declarations[v514.name] = v514
                            end
                        end
                    end

                    local t82 = {}
                    local v515 = v239(p125, p127, n26, p126)
                    local v516 = if v513 == nil then nil else string.match(v513.path, "^(.-):[%a_][%w_]*$")
                    local v517 = v513 == nil

                    if not v517 then
                        local v518 = v515[1]

                        if v518 ~= nil then
                            v518 = v518.name
                        end

                        v517 = v518 ~= "self"
                    end

                    local v519 = if v517 then nil else string.match(v513.path, "^(.-)%.[%a_][%w_]*$")

                    if v516 ~= nil then
                        v519 = v516
                    end

                    local v520, v521

                    if v513 ~= nil then
                        if v483 then
                            v520 = p129 or v131(p125, nil, nil, v12)
                            v521 = false
                        else
                            v521 = true
                        end
                    else
                        v521 = true
                    end

                    local v522 = if v521 then nil else v520[string.gsub(v513.path, ":", ".")]
                    local parameters

                    if v522 ~= nil then
                        parameters = v522.parameters

                        if parameters ~= nil then
                            local function v523(p134) -- line: 2384
                                return p134.name == "self"
                            end

                            local v524

                            for v525, v526 in parameters do
                                local _ = v525 - 1

                                if v526.name == "self" == true then
                                    v524 = v526
                                    break
                                end

                                v524 = nil
                            end

                            parameters = if v524 ~= nil then v524.type else v524
                        end
                    else
                        parameters = v522
                    end

                    local v527, v528

                    if v519 ~= nil then
                        if v483 then
                            if p130 ~= nil then
                                v527 = if parameters ~= nil then parameters else v519
                            else
                                v527 = v480(sliceByOffset(p125, 0, v503.startOffset), v519)

                                if v527 ~= nil then
                                    v527 = v527.typeName
                                end
                            end

                            v528 = false
                        else
                            v528 = true
                        end
                    else
                        v528 = true
                    end

                    local v529 = if v528 then nil else v527

                    if v516 ~= nil then
                        t82.self = {
                            kind = "parameter",
                            name = "self",
                            startOffset = v503.startOffset,
                            typeName = v529
                        }
                    end

                    local v530 = if v482 then p130 == nil else nil
                    local v531 = if not v482 or not v530 then {} else v478(p125, v503.startOffset, p127)
                    local n27 = 0
                    local v532 = false

                    while true do
                        if v532 then
                            n27 += 1
                        else
                            v532 = true
                        end

                        if n27 < #v515 then
                            local v533 = v515[n27 + 1]
                            local parameters

                            if v522 ~= nil then
                                parameters = v522.parameters

                                if parameters ~= nil then
                                    local v534

                                    for v535, v536 in parameters do
                                        local _ = v535 - 1

                                        if v536.name == v533.name == true then
                                            v534 = v536
                                            break
                                        end

                                        v534 = nil
                                    end

                                    parameters = v534
                                end
                            else
                                parameters = v522
                            end

                            local name = v533.name
                            local t83 = {
                                kind = "parameter",
                                name = v533.name,
                                startOffset = v533.startOffset
                            }

                            if v483 then
                                local v537 = if p130 == nil then p130 else p130[v533.startOffset]
                                local v538, v539

                                if v537 ~= nil then
                                    v539 = v537
                                else
                                    local v540 = v324(v533.typeName, p125)

                                    if v540 ~= nil then
                                        v539 = v540
                                    else
                                        v538 = if parameters ~= nil then parameters.type else parameters
                                        v539 = v324(v538, p125)

                                        if v539 == nil then
                                            v539 = v324(v531[n27 + 1], p125)

                                            if v539 == nil then
                                                v539 = if v533.name == "self" then v529 else nil
                                            end
                                        end
                                    end
                                end

                                t83.typeName = v539
                            else
                                t83.typeName = nil
                            end

                            t82[name] = t83
                            continue
                        end

                        break
                    end

                    if p131 ~= nil then
                        for _, v541 in t82 do
                            if v541.typeName ~= nil then
                                p131[v541.startOffset] = v541.typeName
                            end
                        end
                    end

                    table.insert(t73, {
                        closesWith = "end",
                        declarations = t82
                    })
                elseif v503.text == "if" and v257(p125, p127, n26) then
                    table.insert(t73, {
                        closesWith = "end",
                        kind = "if",
                        declarations = {}
                    })
                elseif v503.text == "else" or v503.text == "elseif" then
                    local v542 = t73[#t73 - 1 + 1]

                    if v542.kind == "if" then
                        table.clear(v542.declarations)
                    end
                elseif v503.text == "do" then
                    local v543 = t75[#t75 - 1 + 1]

                    if (if v543 == nil then v543 else v543.parentDepth) == #t73 then
                        t75[#t75] = nil
                        table.insert(t73, {
                            closesWith = "end",
                            declarations = v543.declarations
                        })
                    else
                        table.insert(t73, {
                            closesWith = "end",
                            declarations = {}
                        })
                    end
                elseif v503.text == "repeat" then
                    table.insert(t73, {
                        closesWith = "until",
                        declarations = {}
                    })
                elseif v503.text == "end" then
                    local v544 = t73[#t73 - 1 + 1]

                    if v544 ~= nil and v544.closesWith == v503.text then
                        t73[#t73] = nil
                    end
                elseif v503.text == "until" then
                    local v545 = v461(p125, p127, n26, p126)
                    local v546 = t73[#t73 - 1 + 1]
                    local v547 = v545 ~= nil and v545 < p126

                    v547 = v547 and (if v546 == nil then v546 else v546.closesWith) == "until"

                    if v547 then
                        t73[#t73] = nil
                    end
                end
            else
                local v548 = n26 + 1

                while true do
                    if v548 < #p127 then
                        local text = p127[v548 + 1].text

                        if string.gsub(text, "^%s*(.-)%s*$", "%1") == "" then
                            v548 += 1
                            continue
                        end
                    end

                    break
                end

                local v549 = p127[v548 + 1]

                if v549 ~= nil then
                    v549 = v549.text
                end

                local v550 = if v549 == "function" then v548 else nil

                if v550 ~= nil then
                    v548 = v550 + 1

                    while true do
                        if v548 < #p127 then
                            local text = p127[v548 + 1].text

                            if string.gsub(text, "^%s*(.-)%s*$", "%1") == "" then
                                v548 += 1
                                continue
                            end
                        end

                        break
                    end
                end

                local v551 = if v550 == nil then nil else p127[v548 + 1]
                local t89 = if v551 == nil or not (v551.startOffset < p126) then nil else {
                    kind = "local",
                    name = v551.text,
                    startOffset = v551.startOffset
                }
                local v552 = false

                if t89 ~= nil then
                    local name = t89.name

                    v552 = string.match(name, "^[%a_][%w_]*$") ~= nil
                end

                if v552 then
                    local t90 = {
                        t89
                    }
                    local declarations = t73[#t73 - 1 + 1].declarations

                    for _, v553 in t90 do
                        declarations[v553.name] = v553
                    end
                else
                    local v554 = v484(n26 + 1, {
                        ["="] = true
                    })
                    local declarations = t73[#t73 - 1 + 1].declarations

                    for _, v555 in v554 do
                        declarations[v555.name] = v555
                    end
                end
            end

            continue
        end

        break
    end

    return t73
end

local function v556(p135, p136) -- line: 2580
    local v557 = #p135 - 1
    local v558 = false
    local v559

    repeat
        if v558 then
            v557 -= 1
        else
            v558 = true
        end

        if not (v557 >= 0) then
            return nil
        end

        v559 = p135[v557 + 1].declarations[p136]
    until v559 ~= nil

    return v559
end

local function v560(p137, p138) -- line: 2603
    -- upvalues: scanScriptTokens (copy), sliceByOffset (copy), v481 (copy), v556 (copy)
    if string.match(p137, "%f[%w_]" .. p138 .. "%f[^%w_]") == nil then
        return false
    end

    local v562 = sliceByOffset(p137, (math.max(0, #p137 - 16384)))
    local v563 = scanScriptTokens(v562)

    return v556(v481(v562, #v562, v563), p138) ~= nil
end

local function v564(p139, p140, p141, p142) -- line: 2611
    -- upvalues: v12 (copy), v131 (copy), v326 (copy), v444 (ref), v445 (ref), v446 (ref), t71 (ref), t72 (copy), v481 (copy)
    local v565 = if (if p142 == nil then p142 else p142.source) == p139 then p142 else nil

    if p141 == v444 and p140 == v445 and v565 == v446 then
        return t71
    end

    local t91 = {}
    local t92 = {}
    local v566 = v565 == nil and #p139 > 16384
    local v567 = if v565 == nil then v565 else v565.signatures

    if v567 == nil then
        v567 = if v566 then t72 else v131(p139, nil, nil, v12)
    end

    local v568 = if not v566 then v326(p139, p141, if v565 == nil then v565 else v565.annotations, if v565 == nil then v565 else v565.signatures, v12) else nil

    for _, v571 in v481(p139, p140, p141, false, v567) do
        for v572 in v571.declarations do
            if t92[v572] == nil then
                t92[v572] = true

                local v573 = v567[v572]
                local v574 = if v568 == nil then v568 else v568.tables[v572]
                local t93 = {
                    kind = "Variable",
                    label = v572
                }
                local v575 = if v573 == nil then v573 else v573.description

                if v575 == nil then
                    v575 = if v574 ~= nil then v574.description else v574
                end

                t93.description = v575

                if v573 ~= nil then
                    v573 = v573.deprecated
                end

                if v573 ~= nil then
                    v574 = v573
                elseif v574 ~= nil then
                    v574 = v574.deprecated
                end

                t93.deprecated = v574
                table.insert(t91, t93)
            end
        end
    end

    v444 = p141
    v445 = p140
    v446 = v565
    t71 = t91

    return t91
end

local function v576(p143, p144, p145) -- line: 2702
    -- upvalues: resolveScriptAnnotationType (copy)
    local v577 = resolveScriptAnnotationType(p143, p144)

    if p145 == nil then
        return v577
    end

    local n28 = 0
    local v578 = false

    while true do
        if v578 then
            n28 += 1
        else
            v578 = true
        end

        if n28 < 4 then
            local v579 = v577

            for _, v580 in p145.scripts do
                v579 = resolveScriptAnnotationType(v580, v579)
            end

            if v579 == v577 then
                v577 = v579
                break
            end

            v577 = v579
            continue
        end

        break
    end

    return v577
end

local function v581(p146, p147, p148) -- line: 2730
    -- upvalues: getScriptAnnotationEnumValues (copy), v576 (copy)
    local t94 = {}
    local v582 = v576(p146, p147, p148)

    local function v583(p149) -- line: 2733
        -- upvalues: p147 (copy), t94 (copy), v582 (copy), getScriptAnnotationEnumValues (copy)
        for _, v584 in { p147, v582 } do
            local v585 = getScriptAnnotationEnumValues(p149, v584)

            if v585 ~= nil then
                for v586 in v585 do
                    t94[v586] = true
                end
            end
        end
    end

    v583(p146)

    if p148 ~= nil then
        for _, v587 in p148.scripts do
            v583(v587)
        end
    end

    return if next(t94) ~= nil then t94 else nil
end

v324 = function(p150, p151, p152) -- line: 2751
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy), v576 (copy)
    if p150 == nil then
        return nil
    end

    local v588 = if p151 == nil then p150 else v576(p151, p150, p152)
    local v589

    for _, v590 in splitScriptAnnotationTypeTopLevel(v588, "|") do
        local v591 = string.gsub(v590, "^%s*(.-)%s*$", "%1")

        if v591 ~= "nil" then
            if v591 == "unknown" or v591 == "any" then
                return nil
            end

            if string.sub(v591, -1) == "?" then
                local v592 = string.sub(v591, 1, -2)

                v591 = string.gsub(v592, "^%s*(.-)%s*$", "%1")
            end

            if v591 ~= "" then
                if v589 ~= nil and v589 ~= v591 then
                    return nil
                end

                v589 = v591
            end
        end
    end

    return v589
end

local function v593(p153, p154) -- line: 2778
    -- upvalues: scanScriptTokensCancellable (copy)
    local v594 = p153.expressionTokens[p154]

    if v594 ~= nil then
        return v594
    end

    local v595 = scanScriptTokensCancellable(p154, p153.checkpoint)

    if v595 ~= nil then
        p153.expressionTokens[p154] = v595
    end

    return v595
end

local function v596(p155, p156, p157, p158) -- line: 2793
    -- upvalues: v128 (ref), v129 (ref), v130 (ref), v239 (copy)
    local t95 = {}
    local n29 = 0
    local v597 = false

    while true do
        if v597 then
            n29 += 1
        else
            v597 = true
        end

        if not (n29 < #p156) then
            return t95
        end

        if p158() then
            local v598 = p156[n29 + 1]

            if v598.text == "function" then
                local v599 = v128(p155, p156, n29)

                if (if v599 == nil then v599 else v599.closeOffset) ~= nil then
                    local v600 = v129(p155, p156, n29, v599.openOffset) or v130(p155, v598)

                    if v600 ~= nil then
                        local v601 = p157[string.gsub(v600.path, ":", ".")]

                        if v601 ~= nil then
                            for _, v602 in (v239(p155, p156, n29, v599.closeOffset + 1)) do
                                if not p158() then
                                    return nil
                                end

                                local parameters = v601.parameters

                                if parameters ~= nil then
                                    local v603

                                    for v604, v605 in parameters do
                                        local _ = v604 - 1

                                        if v605.name == v602.name == true then
                                            v603 = v605
                                            break
                                        end

                                        v603 = nil
                                    end

                                    parameters = v603
                                end

                                local typeName = v602.typeName

                                if typeName ~= nil then
                                    parameters = typeName
                                elseif parameters ~= nil then
                                    parameters = parameters.type
                                end

                                if parameters ~= nil and parameters ~= "any" and parameters ~= "unknown" then
                                    t95[v602.startOffset] = parameters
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

local function v606(p159, p160) -- line: 2872
    -- upvalues: sliceByOffset (copy)
    local v609 = math.clamp(math.floor(p160), 0, #p159.source)
    local v610 = p159.sourcePrefixes[v609]

    if v610 ~= nil then
        return v610
    end

    local v611 = sliceByOffset(p159.source, 0, v609)

    p159.sourcePrefixes[v609] = v611

    return v611
end

local function v612(p161, p162) -- line: 2882
    -- upvalues: v481 (copy)
    local v615 = math.clamp(math.floor(p162), 0, #p161.source)
    local v616 = p161.scopesByOffset[v615]

    if v616 ~= nil then
        return v616
    end

    local v617 = v481(p161.source, v615, p161.tokens, false, p161.signatures, p161.parameterTypesByOffset)

    p161.scopesByOffset[v615] = v617

    return v617
end

local function v618(p163) -- line: 2893
    -- upvalues: v481 (copy)
    if p163.declarationTypes ~= nil then
        return p163.declarationTypes
    end

    local t96 = {}

    v481(p163.source, #p163.source, p163.tokens, false, p163.signatures, p163.parameterTypesByOffset, t96)
    p163.declarationTypes = t96

    return t96
end

local function v619(p164, p165, p166) -- line: 2902
    -- upvalues: v481 (copy), v556 (copy)
    local v622 = math.clamp(math.floor(p165), 0, #p164.source)
    local v623 = tostring(v622) .. ":" .. p166
    local v624 = p164.visibleDeclarations[v623]

    if v624 == nil then
        local v625

        if p164.resolveVisibleDeclaration ~= nil then
            v625 = p164.resolveVisibleDeclaration(v622, p166)
        else
            local v628 = math.clamp(math.floor(v622), 0, #p164.source)
            local v629 = p164.scopesByOffset[v628]

            if v629 == nil then
                v629 = v481(p164.source, v628, p164.tokens, false, p164.signatures, p164.parameterTypesByOffset)
                p164.scopesByOffset[v628] = v629
            end

            v625 = v556(v629, p166)
        end

        local v630
        local v631 = v625

        if p164.resolveVisibleDeclaration == nil or v625 == nil then
        elseif v625.typeName == nil then
            if p164.declarationTypes ~= nil then
                v630 = p164.declarationTypes
            else
                v630 = {}
                v481(p164.source, #p164.source, p164.tokens, false, p164.signatures, p164.parameterTypesByOffset, v630)
                p164.declarationTypes = v630
            end

            local v632 = v630[v625.startOffset]

            if v632 ~= nil then
                v631 = {}

                for v633, v634 in v625 do
                    v631[v633] = v634
                end

                v631.typeName = v632
            end
        end

        if (if v631 == nil then v631 else v631.kind) == "parameter" and v631.typeName == nil then
            local v635 = p164.parameterTypesByOffset[v631.startOffset]

            if v635 ~= nil then
                local t97 = {}

                for v636, v637 in v631 do
                    t97[v636] = v637
                end

                v631 = t97
                t97.typeName = v635
            end
        end

        local visibleDeclarations = p164.visibleDeclarations

        if v631 ~= nil then
            visibleDeclarations[v623] = v631
        else
            visibleDeclarations[v623] = false
        end

        return v631
    end

    return if v624 ~= false then v624 else nil
end

local function v638(p167, p168, p169) -- line: 2952
    -- upvalues: v619 (copy)
    return v619(p167, p168, p169) ~= nil
end

local v639

v639 = function(p170, p171) -- line: 2956
    -- upvalues: v639 (ref), substituteScriptAnnotationType (copy)
    if p170 == nil then
        return nil
    end

    local t98 = {}

    for v640, v641 in p170 do
        t98[v640] = v641
    end

    local parameters = p170.parameters

    if parameters ~= nil then
        local v642 = table.create(#parameters)

        for v643, v644 in parameters do
            local _ = v643 - 1
            local t99 = {}

            for v645, v646 in v644 do
                t99[v645] = v646
            end

            t99.type = substituteScriptAnnotationType(v644.type, p171)
            v642[v643] = t99
        end

        parameters = v642
    end

    t98.parameters = parameters

    local returns = p170.returns

    if returns ~= nil then
        local v647 = table.create(#returns)

        for v648, v649 in returns do
            local _ = v648 - 1
            local t100 = {}

            for v650, v651 in v649 do
                t100[v650] = v651
            end

            t100.typeName = substituteScriptAnnotationType(v649.typeName, p171)
            v647[v648] = t100
        end

        returns = v647
    end

    t98.returns = returns
    t98.returnType = if p170.returnType == nil then nil else substituteScriptAnnotationType(p170.returnType, p171)

    local overloads = p170.overloads

    if overloads ~= nil then
        local v652 = table.create(#overloads)

        for v653, v654 in overloads do
            local _ = v653 - 1

            v652[v653] = v639(v654, p171) or v654
        end

        overloads = v652
    end

    t98.overloads = overloads

    return t98
end

v325 = function(p172, p173) -- line: 3025
    -- upvalues: v639 (ref), parseScriptAnnotationTypeApplication (copy), substituteScriptAnnotationType (copy)
    local v655 = parseScriptAnnotationTypeApplication(p173)

    if v655 == nil or #p172.genericParameters == 0 then
        return p172
    end

    local t101 = {}
    local n30 = 0
    local v656 = false

    while true do
        if v656 then
            n30 += 1
        else
            v656 = true
        end

        if not (n30 < #p172.genericParameters) then
            break
        end

        local v657 = p172.genericParameters[n30 + 1]
        local v658 = v655.arguments[n30 + 1]

        if v658 == nil then
            v658 = v657.constraintTypeName
        end

        if v658 ~= nil then
            t101[v657.name] = v658
        end
    end

    if next(t101) == nil then
        return p172
    end

    local function v659(p174) -- line: 3058
        -- upvalues: t101 (copy), v639 (ref), substituteScriptAnnotationType (copy)
        local t102 = {}

        for v660, v661 in p174 do
            t102[v660] = v661
        end

        t102.signature = v639(p174.signature, t101)
        t102.typeName = if p174.typeName == nil then nil else substituteScriptAnnotationType(p174.typeName, t101)

        return t102
    end

    local t103 = {}
    local t104 = {}

    for v662, v663 in p172.staticMembers do
        t103[v662] = v659(v663)
    end

    for v664, v665 in p172.instanceMembers do
        t104[v664] = v659(v665)
    end

    local t105 = {}

    for v666, v667 in p172 do
        t105[v666] = v667
    end

    t105.name = p173
    t105.parentName = if p172.parentName == nil then nil else substituteScriptAnnotationType(p172.parentName, t101)

    local parentNames = p172.parentNames
    local v668 = table.create(#parentNames)

    for v669, v670 in parentNames do
        local _ = v669 - 1

        v668[v669] = substituteScriptAnnotationType(v670, t101)
    end

    t105.parentNames = v668

    local indexFields = p172.indexFields

    local function v671(p175) -- line: 3097
        -- upvalues: t101 (copy), substituteScriptAnnotationType (copy)
        local t106 = {}

        for v672, v673 in p175 do
            t106[v672] = v673
        end

        t106.keyTypeName = substituteScriptAnnotationType(p175.keyTypeName, t101)
        t106.typeName = substituteScriptAnnotationType(p175.typeName, t101)

        return t106
    end

    local v674 = table.create(#indexFields)

    for v675, v676 in indexFields do
        v674[v675] = v671(v676, v675 - 1, indexFields)
    end

    t105.indexFields = v674

    local operators = p172.operators

    local function v677(p176) -- line: 3115
        -- upvalues: t101 (copy), substituteScriptAnnotationType (copy)
        local t107 = {}

        for v678, v679 in p176 do
            t107[v678] = v679
        end

        t107.parameterTypeName = if p176.parameterTypeName == nil then nil else substituteScriptAnnotationType(p176.parameterTypeName, t101)
        t107.returnTypeName = substituteScriptAnnotationType(p176.returnTypeName, t101)

        return t107
    end

    local v680 = table.create(#operators)

    for v681, v682 in operators do
        v680[v681] = v677(v682, v681 - 1, operators)
    end

    t105.operators = v680
    t105.staticMembers = t103
    t105.instanceMembers = t104

    return t105
end

local function getCustomTableForType(p177, p178, p179) -- line: 3135
    -- upvalues: v385 (ref), parseScriptAnnotationTypeApplication (copy), v12 (copy), v325 (ref), v326 (copy)
    local v683 = parseScriptAnnotationTypeApplication(p178)

    if v683 ~= nil then
        v683 = v683.name
    end

    if v683 == nil then
        v683 = p178
    end

    local v684 = v326(p177, nil, nil, nil, v12).types[v683]

    if v684 ~= nil then
        return v325(v385(v684, p179), p178)
    end

    if p179 ~= nil then
        for _, v685 in p179.scripts do
            local v686 = v326(v685, nil, nil, nil, v12).types[v683]

            if v686 ~= nil then
                return v325(v385(v686, p179), p178)
            end
        end
    end

    return nil
end

local t108 = {
    ["+"] = "add",
    ["-"] = "sub",
    ["*"] = "mul",
    ["/"] = "div",
    ["//"] = "idiv",
    ["%"] = "mod",
    ["^"] = "pow",
    [".."] = "concat",
    ["=="] = "eq",
    ["~="] = "eq",
    ["<"] = "lt",
    [">"] = "lt",
    ["<="] = "le",
    [">="] = "le"
}

local function v687(p180) -- line: 3180
    local v688 = string.lower((string.gsub(p180, "^%s*(.-)%s*$", "%1")))

    if v688 == "bool" then
        return "boolean"
    end

    return v688
end

local function v689(p181, p182) -- line: 3184
    local v690 = string.lower((string.gsub(p182, "^%s*(.-)%s*$", "%1")))

    if v690 == "bool" then
        v690 = "boolean"
    end

    if p181 == "not" then
        return "boolean"
    end

    if p181 == "-" and (v690 == "number" or v690 == "vector2" or v690 == "vector3") then
        return p182
    end

    return if p181 == "#" and (v690 == "string" or v690 == "table" or string.sub(v690, -2) == "[]" or string.match(v690, "^%{%s*.-%s*%}$") ~= nil) then "number" else nil
end

local function v691(p183, p184, p185) -- line: 3197
    if p183 == "=="
        or p183 == "~="
        or p183 == "<"
        or p183 == ">"
        or p183 == "<="
        or p183 == ">=" then
        return "boolean"
    end

    local v692 = string.lower((string.gsub(p184, "^%s*(.-)%s*$", "%1")))

    if v692 == "bool" then
        v692 = "boolean"
    end

    local v693 = string.lower((string.gsub(p185, "^%s*(.-)%s*$", "%1")))

    if v693 == "bool" then
        v693 = "boolean"
    end

    if p183 == ".." and (v692 == "string" or v692 == "number") and (v693 == "string" or v693 == "number") then
        return "string"
    end

    if table.find({ "+", "-", "*", "/", "//", "%", "^" }, p183) ~= nil then
        if v692 == "number" and v693 == "number" then
            return "number"
        end

        if v692 == v693 and (v692 == "vector2" or v692 == "vector3") or (v692 == "vector2" or v692 == "vector3") and v693 == "number" then
            return p184
        end

        if v692 == "number" and (v693 == "vector2" or v693 == "vector3") then
            return p185
        end
    end

    return if (p183 == "+" or p183 == "-") and v692 == "cframe" and v693 == "vector3" then "CFrame" else nil
end

local function v694(p186, p187, p188, p189, p190) -- line: 3227
    -- upvalues: v324 (ref), getCustomTableForType (copy), t108 (copy)
    local v695 = t108[p188]

    if v695 == nil then
        v695 = p188
    end

    local v696 = getCustomTableForType(p186, p187, p190)

    if v696 ~= nil then
        local operators = v696.operators

        v696 = nil

        for v697, v698 in operators do
            local _ = v697 - 1
            local v699 = false

            if v698.operation == v695 then
                if v698.parameterTypeName == nil or p189 == nil then
                    v699 = true
                else
                    local v700 = v324(v698.parameterTypeName, p186, p190)
                    local v701 = v324(p189, p186, p190)

                    v699 = v700 == nil or v701 == nil or v700 == v701
                end
            end

            if v699 == true then
                v696 = v698
                break
            end

            v696 = nil
        end
    end

    if v696 ~= nil then
        v696 = v696.returnTypeName
    end

    return v696
end

local function v702(p191, p192, p193, p194) -- line: 3267
    -- upvalues: v324 (ref), getCustomTableForType (copy)
    local v703 = p194 == nil or p194
    local v704 = v324(p191, p192, p193)

    return if v704 ~= nil then {
        typeName = v704,
        instance = v703,
        customTable = getCustomTableForType(p192, v704, p193)
    } else nil
end

local function v705(p195, p196) -- line: 3293
    -- upvalues: v128 (ref), v129 (ref), v257 (ref)
    local t109 = {}
    local t110 = {}

    table.insert(t110, {
        offset = 0
    })

    local function v706() -- line: 3300
        -- upvalues: t109 (copy)
        local v707 = #t109 - 1
        local v708 = false

        repeat
            if v708 then
                v707 -= 1
            else
                v708 = true
            end

            if not (v707 >= 0) then
                return nil
            end
        until t109[v707 + 1].owner ~= nil

        return t109[v707 + 1].owner
    end

    local n31 = 0
    local n32 = 0
    local v709 = false

    while true do
        if v709 then
            n32 += 1
        else
            v709 = true
        end

        local v710 = false
        local v711 = false
        local v712 = false
        local v713 = false
        local v714 = false
        local v715 = false
        local v716 = false
        local v717 = false
        local v718 = false

        if n32 < #p196 then
            v710 = true
        else
            v718 = true
        end

        local v719

        if v710 then
            v719 = p196[n32 + 1]

            if v719.text == "function" then
                v712 = true
            else
                v711 = true
            end
        end

        v710 = false

        if v711 then
            if v719.text == "if" then
                v710 = true
            else
                v713 = true
            end
        end

        v711 = false

        if v710 then
            if v257(p195, p196, n32) then
                v711 = true
            else
                v713 = true
            end
        end

        v710 = false

        if v713 then
            if v719.text == "for" then
                v714 = true
            else
                v710 = true
            end
        end

        v713 = false

        if v710 then
            if v719.text == "while" then
                v714 = true
            else
                v713 = true
            end
        end

        v710 = false

        if v713 then
            if v719.text == "repeat" then
                v715 = true
            else
                v710 = true
            end
        end

        v713 = false

        if v710 then
            if v719.text == "do" then
                v716 = true
            else
                v713 = true
            end
        end

        v710 = false

        local text, v720, v721

        if v713 then
            text = v719.text
            v720 = t109[#t109 - 1 + 1]

            if v720 ~= nil then
                v710 = true
            else
                v721 = v720
                v717 = true
            end
        end

        if v710 then
            v721 = v720.closer
            v717 = true
        end

        v710 = false

        local v722

        if v717 then
            if text == v721 then
                v710 = true
            else
                v722 = n31
                v718 = false
            end
        end

        v717 = false

        local startOffset, v723

        if v710 then
            t109[#t109] = nil
            startOffset = v719.startOffset
            v723 = v706()

            if t110[#t110 - 1 + 1].owner == v723 then
                v722 = n31
                v718 = false
            else
                v717 = true
            end
        end

        v710 = false

        if v717 then
            table.insert(t110, {
                offset = startOffset,
                owner = v723
            })
            v722 = n31
            v718 = false
        end

        v717 = false

        if v716 then
            if n31 > 0 then
                v710 = true
            else
                v717 = true
            end
        end

        if v717 then
            table.insert(t109, {
                closer = "end"
            })
            v722 = n31
            v718 = false
        end

        v717 = false

        if v710 then
            v722 = n31 - 1
            v718 = false
        end

        v710 = false

        if v715 then
            table.insert(t109, {
                closer = "until"
            })
            v722 = n31
            v718 = false
        end

        if v714 then
            table.insert(t109, {
                closer = "end"
            })
            v722 = n31 + 1
            v718 = false
        end

        if v711 then
            table.insert(t109, {
                closer = "end"
            })
            v722 = n31
            v718 = false
        end

        local v724

        if v712 then
            v724 = v128(p195, p196, n32, #p195)

            if v724 ~= nil then
                v710 = true
            else
                v717 = true
            end
        end

        v712 = false

        local v725

        if v710 then
            v725 = v129(p195, p196, n32, v724.openOffset)
            v712 = true
        end

        v710 = false

        if v717 then
            v725 = nil
            v712 = true
        end

        v717 = false

        if v712 then
            if v725 ~= nil then
                v717 = true
            else
                v710 = true
            end
        end

        v712 = false

        local v726

        if v717 then
            v726 = string.match(v725.path, "^([%a_][%w_]*)[%.:][%a_][%w_]*$")
            v712 = true
        end

        if v710 then
            v726 = nil
            v712 = true
        end

        v710 = false

        local endOffset, v727

        if v712 then
            table.insert(t109, {
                closer = "end",
                owner = v726
            })
            endOffset = v719.endOffset
            v727 = v706()

            if t110[#t110 - 1 + 1].owner == v727 then
                v722 = n31
                v718 = false
            else
                v710 = true
            end
        end

        if v710 then
            table.insert(t110, {
                offset = endOffset,
                owner = v727
            })
            v722 = n31
            v718 = false
        end

        if v718 then
            break
        end

        n31 = v722
    end

    return t110
end

local function v728(p197, p198) -- line: 3390
    local v729 = 0
    local v730 = #p197 - 1
    local owner = nil

    while v729 <= v730 do
        local v732 = math.floor((v729 + v730) / 2)
        local v733 = p197[v732 + 1]

        if v733.offset <= p198 then
            owner = v733.owner
            v729 = v732 + 1
        else
            v730 = v732 - 1
        end
    end

    return owner
end

local function v734(p199) -- line: 3406
    -- upvalues: scanScriptTokens (copy), v705 (copy), v728 (copy)
    return (v728(v705(p199, scanScriptTokens(p199)), #p199))
end

local function v735(p200, p201) -- line: 3409
    -- upvalues: v728 (copy)
    local v736 = v728(p200.methodOwnerBoundaries, p201)

    if v736 == nil then
        v736 = false
    end

    return v736
end

local function v737(p202, p203, p204) -- line: 3416
    -- upvalues: getScriptAnnotationAnalysis (copy), parseScriptAnnotationTypeApplication (copy)
    local classes = getScriptAnnotationAnalysis(p202).classes
    local t119 = {}
    local v738 = classes[p203]

    if v738 ~= nil then
        for _, v739 in v738.parentNames do
            table.insert(t119, v739)
        end
    end

    local t120 = {}

    while true do
        if #t119 == 0 then
            return false
        end

        local v740 = #t119
        local v741 = t119[v740]

        t119[v740] = nil

        local v742 = parseScriptAnnotationTypeApplication(v741)

        if v742 ~= nil then
            v742 = v742.name
        end

        if v742 ~= nil then
            v741 = v742
        end

        if v741 == p204 then
            break
        end

        if t120[v741] == nil then
            t120[v741] = true

            local v743 = classes[v741]

            if v743 ~= nil then
                for _, v744 in v743.parentNames do
                    table.insert(t119, v744)
                end
            end
        end
    end

    return true
end

local function v745(p205, p206, p207, p208) -- line: 3459
    -- upvalues: scanScriptTokens (copy), v705 (copy), v728 (copy), v737 (copy)
    local v746 = if p207 == nil then p206 else p207

    if p205.visibility == nil or p205.visibility == "public" then
        return true
    end

    if p206 == nil or p205.declaringSource == nil then
        return false
    end

    if p205.visibility == "package" then
        return p205.declaringSource == p206
    end

    if p205.declaringType == nil or p208 == nil and v746 == nil then
        return false
    end

    local v747 = if p208 == nil then v728(v705(v746, scanScriptTokens(v746)), #v746) elseif p208 ~= false then p208 else nil

    if v747 == nil then
        return false
    end

    if p205.visibility == "private" then
        return v747 == p205.declaringType
    end

    if v747 == p205.declaringType then
        return true
    end

    return (v737(p206, v747, p205.declaringType))
end

local function v748(p209, p210, p211, p212) -- line: 3501
    -- upvalues: getScriptLanguageCompletions (copy), v745 (copy)
    local v749 = if p211 == nil then p210 else p211

    if p209.customTable == nil then
        return getScriptLanguageCompletions(p209.typeName, p209.instance)
    end

    local t121 = {}
    local v750 = if p209.instance then p209.customTable.instanceMembers else p209.customTable.staticMembers

    for _, v751 in v750 do
        if v745(v751, p210, v749, p212) then
            table.insert(t121, v751.completion)
        end
    end

    local function v752(p213, p214) -- line: 3516
        return string.lower(p213.label) < string.lower(p214.label)
    end

    table.sort(t121, v752)

    return t121
end

local function v753(p215, p216) -- line: 3522
    -- upvalues: sliceByOffset (copy)
    while true do
        if p216 < #p215 then
            local v755 = sliceByOffset(p215, p216, p216 + 1)

            if string.gsub(v755, "^%s*(.-)%s*$", "%1") == "" then
                p216 += 1
                continue
            end
        end

        break
    end

    return p216
end

local function v756(p217, p218) -- line: 3529
    -- upvalues: sliceByOffset (copy)
    local v757 = sliceByOffset(p217, p218, p218 + 1)

    if string.match(v757, "^[%a_]$") == nil then
        return nil
    end

    local v758 = p218 + 1

    while true do
        if v758 < #p217 then
            local v760 = string.byte(p217, v758 + 1)

            if v760 ~= nil and (v760 >= 48 and v760 <= 57 or v760 >= 65 and v760 <= 90 or v760 == 95 or v760 >= 97 and v760 <= 122) then
                v758 += 1
                continue
            end
        end

        break
    end

    return v758
end

local function v761(p219, p220, p221, p222) -- line: 3540
    -- upvalues: sliceByOffset (copy), v12 (copy), v165 (copy)
    local v762 = if p222 == nil then v12 else p222
    local v763 = sliceByOffset(p219, p220, p220 + 1)
    local v764 = if v763 == "(" then ")"
        elseif v763 == "[" then "]"
        elseif v763 == "{" then "}"
        else nil

    if v764 ~= nil then
        local v765 = 1
        local v766 = p220 + 1
        local v767 = false

        while true do
            if v767 then
                v766 += 1
            else
                v767 = true
            end

            if not (v766 < #p219) then
                return nil
            end

            if v766 % 128 ~= 0 or v762() then
                if not v165(p221, v766) then
                    local v768 = sliceByOffset(p219, v766, v766 + 1)

                    if v768 == v763 then
                        v765 += 1
                    elseif v768 == v764 then
                        v765 -= 1

                        if v765 == 0 then
                            return v766 + 1
                        end
                    end
                end

                continue
            end

            break
        end
    end

    return nil
end

local function v769(p223, p224) -- line: 3581
    -- upvalues: scanScriptTokens (copy), scanScriptTokensCancellable (copy), sliceByOffset (copy), v12 (copy), v165 (copy)
    local v770 = if p224 == nil then v12 else p224
    local v771 = string.gsub(p223, "^%s*(.-)%s*$", "%1")
    local v772 = if v770 == v12 then scanScriptTokens(v771) else scanScriptTokensCancellable(v771, v770)

    if v772 ~= nil then
        local v773 = 0
        local v774 = 0
        local v775 = 0
        local v776 = #v771 - 1
        local v777 = false

        while true do
            if v777 then
                v776 -= 1
            else
                v777 = true
            end

            if v776 >= 0 then
                if v776 % 128 == 0 and not v770() then
                    return nil
                end

                local v778, v779, v780

                if v165(v772, v776) then
                    v780 = v775
                    v778 = v773
                    v779 = v774
                else
                    local v781 = sliceByOffset(v771, v776, v776 + 1)

                    if v781 == ")" then
                        v780 = v775
                        v778 = v773 + 1
                        v779 = v774
                    elseif v781 == "(" and v773 > 0 then
                        v780 = v775
                        v778 = v773 - 1
                        v779 = v774
                    elseif v781 == "]" then
                        v778 = v773
                        v779 = v774 + 1
                        v780 = v775
                    elseif v781 == "[" and v774 > 0 then
                        v778 = v773
                        v779 = v774 - 1
                        v780 = v775
                    elseif v781 == "}" then
                        v778 = v773
                        v779 = v774
                        v780 = v775 + 1
                    elseif v781 ~= "{" or not (v775 > 0) then
                        if v773 == 0 and v774 == 0 and v775 == 0 and (v781 == "." or v781 == ":") then
                            local v782 = sliceByOffset(v771, 0, v776)
                            local v783 = string.gsub(v782, "^%s*(.-)%s*$", "%1")
                            local v784 = sliceByOffset(v771, v776 + 1)
                            local v785 = string.gsub(v784, "^%s*(.-)%s*$", "%1")

                            return if v783 ~= "" and string.match(v785, "^[%a_][%w_]*$") ~= nil then {
                                receiverExpression = v783,
                                member = v785,
                                separator = v781
                            } else nil
                        end

                        v780 = v775
                        v778 = v773
                        v779 = v774
                    else
                        v778 = v773
                        v779 = v774
                        v780 = v775 - 1
                    end
                end

                v773 = v778
                v774 = v779
                v775 = v780
                continue
            end

            break
        end
    end

    return nil
end

v178 = function(p225, p226) -- line: 3640
    -- upvalues: scanScriptTokens (copy), sliceByOffset (copy), v165 (copy)
    local v787 = math.clamp(p226, 0, #p225)
    local v789 = math.max(0, v787 - 4096)
    local v790 = sliceByOffset(p225, v789, v787)
    local v791 = scanScriptTokens(v790)
    local v792 = #v790

    while v792 > 0 do
        local v793 = sliceByOffset(v790, v792 - 1, v792)

        if string.gsub(v793, "^%s*(.-)%s*$", "%1") == "" then
            v792 -= 1
            continue
        end

        break
    end

    if v792 == 0 then
        return nil
    end

    local v794 = 0
    local v795 = 0
    local v796 = 0
    local v797 = v792
    local v798 = v792 - 1
    local v799 = false

    while true do
        if v799 then
            v798 -= 1
        else
            v799 = true
        end

        local v800 = false
        local v801 = false
        local v802 = false
        local v803 = false
        local v804 = false
        local v805 = false
        local v806 = false
        local v807 = false
        local v808 = false
        local v809 = false
        local v810 = false
        local v811 = false
        local v812 = false

        if v798 >= 0 then
            v800 = true
        else
            v812 = true
        end

        if v800 then
            if v165(v791, v798) then
                v802 = true
            else
                v801 = true
            end
        end

        v800 = false

        local v813

        if v801 then
            v813 = sliceByOffset(v790, v798, v798 + 1)

            if v813 == ")" then
                v803 = true
            else
                v800 = true
            end
        end

        v801 = false

        if v800 then
            if v813 == "(" then
                v801 = true
            else
                v804 = true
            end
        end

        v800 = false

        if v801 then
            if v794 > 0 then
                v800 = true
            else
                v804 = true
            end
        end

        v801 = false

        if v804 then
            if v813 == "]" then
                v805 = true
            else
                v801 = true
            end
        end

        v804 = false

        if v801 then
            if v813 == "[" then
                v804 = true
            else
                v806 = true
            end
        end

        v801 = false

        if v804 then
            if v795 > 0 then
                v801 = true
            else
                v806 = true
            end
        end

        v804 = false

        if v806 then
            if v813 == "}" then
                v807 = true
            else
                v804 = true
            end
        end

        v806 = false

        if v804 then
            if v813 == "{" then
                v806 = true
            else
                v808 = true
            end
        end

        v804 = false

        if v806 then
            if v796 > 0 then
                v804 = true
            else
                v808 = true
            end
        end

        v806 = false

        if v808 then
            if v794 > 0 then
                v809 = true
            else
                v806 = true
            end
        end

        v808 = false

        if v806 then
            if v795 > 0 then
                v809 = true
            else
                v808 = true
            end
        end

        v806 = false

        if v808 then
            if v796 > 0 then
                v809 = true
            else
                v806 = true
            end
        end

        v808 = false

        local v814, v815

        if v806 then
            v814 = string.byte(v790, v798 + 1)

            if v814 ~= nil then
                v808 = true
            else
                v815 = false
                v810 = true
            end
        end

        v806 = false

        if v808 then
            if v814 >= 48 then
                v806 = true
            else
                v811 = true
            end
        end

        v808 = false

        if v806 then
            if v814 <= 57 then
                v815 = true
                v810 = true
            else
                v811 = true
            end
        end

        v806 = false

        if v811 then
            if v814 >= 65 then
                v806 = true
            else
                v808 = true
            end
        end

        v811 = false

        if v806 then
            if v814 <= 90 then
                v815 = true
                v810 = true
            else
                v808 = true
            end
        end

        v806 = false

        if v808 then
            if v814 == 95 then
                v815 = true
                v810 = true
            else
                v806 = true
            end
        end

        v808 = false

        if v806 then
            if v814 >= 97 then
                v808 = true
            else
                v815 = false
                v810 = true
            end
        end

        v806 = false

        if v808 then
            if v814 <= 122 then
                v811 = true
            else
                v806 = true
            end
        end

        if v806 then
            v815 = false
            v810 = true
        end

        v806 = false

        if v811 then
            v815 = true
            v810 = true
        end

        v811 = false

        local v817, v818, v819

        if v810 then
            if v815 then
                v817 = v794
                v818 = v795
                v819 = v796
                v806 = true
            else
                v811 = true
            end
        end

        v810 = false

        if v811 then
            if v813 == "." then
                v817 = v794
                v818 = v795
                v819 = v796
                v806 = true
            else
                v810 = true
            end
        end

        if v810 then
            if v813 == ":" then
                v817 = v794
                v818 = v795
                v819 = v796
                v806 = true
            else
                v812 = true
            end
        end

        v810 = false

        local v820, v821, v822

        if v809 then
            v820 = v794
            v821 = v795
            v822 = v796
            v812 = false
        end

        if v804 then
            v817 = v794
            v818 = v795
            v819 = v796 - 1
            v806 = true
        end

        if v807 then
            v817 = v794
            v818 = v795
            v819 = v796 + 1
            v806 = true
        end

        if v801 then
            v817 = v794
            v818 = v795 - 1
            v819 = v796
            v806 = true
        end

        if v805 then
            v817 = v794
            v818 = v795 + 1
            v819 = v796
            v806 = true
        end

        if v800 then
            v817 = v794 - 1
            v818 = v795
            v819 = v796
            v806 = true
        end

        if v803 then
            v817 = v794 + 1
            v818 = v795
            v819 = v796
            v806 = true
        end

        if v806 then
            v820 = v817
            v821 = v818
            v822 = v819
            v812 = false
        end

        v806 = false

        if v802 then
            if v794 == 0 then
                v810 = true
            else
                v806 = true
            end
        end

        v802 = false

        if v810 then
            if v795 == 0 then
                v802 = true
            else
                v806 = true
            end
        end

        if v802 then
            if v796 == 0 then
                v812 = true
            else
                v806 = true
            end
        end

        if v806 then
            v820 = v794
            v821 = v795
            v822 = v796
            v812 = false
        end

        if v812 then
            break
        end

        v797 = v798
        v794 = v820
        v795 = v821
        v796 = v822
    end

    local v823 = sliceByOffset(v790, v797, v792)
    local v824 = string.gsub(v823, "^%s*(.-)%s*$", "%1")

    return if v824 ~= "" then {
        expression = v824,
        startOffset = v789 + v797
    } else nil
end

local v825, inferScriptVariableResolvedTypeAtOffset, v826, v827

v480 = function(p227, p228, p229, p230, p231, p232, p233, p234) -- line: 3707
    -- upvalues: v385 (ref), getScriptFunctionSignature (copy), getScriptLanguageMember (copy), hasScriptLanguageType (copy), scanScriptTokens (copy), scanScriptTokensCancellable (copy), sliceByOffset (copy), getScriptInlineAsAnnotation (copy), specializeScriptFunctionSignature (copy), v8 (copy), v12 (copy), v14 (copy), v131 (copy), v165 (copy), v324 (ref), v326 (copy), v405 (ref), v429 (copy), v480 (ref), v560 (copy), v576 (copy), v619 (copy), getCustomTableForType (copy), v689 (copy), v691 (copy), v694 (copy), v702 (copy), v745 (copy), v728 (copy), v753 (copy), v756 (copy), v761 (copy), v825 (ref), inferScriptVariableResolvedTypeAtOffset (ref), v826 (ref), v827 (ref)
    local v828 = p229
    local v829 = p230
    local v830 = p232
    local v831 = p234
    local v832 = p229

    if p229 == nil then
        v828 = 0
        v832 = 0
    end

    local v833 = p230

    if p230 == nil then
        v829 = p227
        v833 = p227
    end

    if p232 ~= nil then
        v833 = p232
    else
        v830 = v833
    end

    local v834 = p234

    if p234 == nil then
        v834 = #p227
        v831 = v834
    end

    if v832 > 6 or p233 ~= nil and not p233.checkpoint() then
        return nil
    end

    local v835 = string.gsub(p228, "^%s*(.-)%s*$", "%1")

    if v835 ~= "" then
        local v836 = v8(v835)

        if v836 ~= nil then
            return (v702(v836, v833, p231))
        end

        if v835 == "nil" then
            return (v702("nil", v833, p231))
        end

        local v837, v838, v839

        if string.sub(v835, 1, 1) == "{" and string.sub(v835, -1) == "}" then
            v837 = function(p235) -- line: 3735
                -- upvalues: v828 (ref), v829 (ref), v830 (ref), v831 (ref), p227 (copy), p231 (copy), p233 (copy), v480 (ref)
                local v840 = v480(p227, p235, v828 + 1, v829, p231, v830, p233, v831)

                if v840 ~= nil then
                    v840 = v840.typeName
                end

                return v840
            end

            v838 = if p233 ~= nil then p233.checkpoint else p233
            v839 = false
        else
            v839 = true
        end

        local v841

        if not v839 then
            v841 = v825(v835, v837, v838)

            if v841 == nil then
                v841 = "table"
            end

            return (v702(v841, v830, p231))
        end

        v841 = getScriptInlineAsAnnotation(v835)

        local v842

        if v841 ~= nil then
            v842 = sliceByOffset(v835, 0, v841.startOffset)

            if string.gsub(v842, "^%s*(.-)%s*$", "%1") ~= "" then
                v842 = sliceByOffset(v835, v841.endOffset)

                if string.gsub(v842, "^%s*(.-)%s*$", "%1") == "" then
                    return (v702(v841.typeName, v833, p231))
                end
            end
        end

        if string.match(v835, "^not%s+(.+)$") ~= nil then
            return (v702("boolean", v833, p231))
        end

        v841 = sliceByOffset(v835, 0, 1)

        local typeName, v843, v844, v845, v846

        if v841 == "-" or v841 == "#" then
            v845 = v480
            v843 = sliceByOffset(v835, 1)
            v845 = v845(p227, string.gsub(v843, "^%s*(.-)%s*$", "%1"), v832 + 1, v829, p231, v833, p233, v834)

            if v845 ~= nil then
                v846 = v694
                typeName = v845.typeName
                v844 = if v841 == "-" then "unm" else "len"
                v839 = false
            else
                v839 = true
            end

            if v839 then
                v846 = nil
            else
                v846 = v846(v833, typeName, v844, nil, p231)

                if v846 == nil then
                    v846 = v689(v841, v845.typeName)
                end
            end

            if v846 ~= nil then
                return (v702(v846, v833, p231))
            end
        end

        local v847

        if p233 ~= nil then
            v842 = p233.expressionTokens[v835]

            if v842 ~= nil then
                v839 = true
            else
                v847 = scanScriptTokensCancellable(v835, p233.checkpoint)

                if v847 ~= nil then
                    p233.expressionTokens[v835] = v847
                end

                v839 = false
            end

            if not v839 then
                v842 = v847
            end
        else
            v842 = scanScriptTokens(v835)
        end

        if v842 ~= nil then
            v843 = {
                "//",
                "..",
                "==",
                "~=",
                "<=",
                ">=",
                "+",
                "-",
                "*",
                "/",
                "%",
                "^",
                "<",
                ">"
            }
            v845 = 0
            v847 = 0
            v846 = 0
            typeName = 0
            v844 = false

            local v848, v849, v850, v851, v852, v853

            while true do
                local typeName2 = typeName

                if v844 then
                    typeName += 1
                    typeName2 = typeName
                else
                    v844 = true
                end

                if typeName < #v835 then
                    if typeName % 128 == 0 and p233 ~= nil and not p233.checkpoint() then
                        return nil
                    end

                    if not v165(v842, typeName) then
                        local v854 = sliceByOffset(v835, typeName, typeName + 1)

                        if v854 == "(" then
                            v845 += 1
                        elseif v854 == ")" then
                            v850 = v845 - 1
                            v845 = math.max(0, v850)
                        elseif v854 == "[" then
                            v847 += 1
                        elseif v854 == "]" then
                            v850 = v847 - 1
                            v847 = math.max(0, v850)
                        elseif v854 == "{" then
                            v846 += 1
                        elseif v854 == "}" then
                            v850 = v846 - 1
                            v846 = math.max(0, v850)
                        end

                        if v845 == 0 and v847 == 0 and v846 == 0 then
                            local v855

                            for v856, v857 in v843 do
                                v848 = v856 - 1

                                local typeName = typeName2

                                v849 = #v857

                                if sliceByOffset(v835, typeName, typeName2 + v849) == v857 == true then
                                    v855 = v857
                                    break
                                end

                                v855 = nil
                            end

                            if v855 ~= nil then
                                local v858 = sliceByOffset(v835, 0, typeName2)

                                v850 = string.gsub(v858, "^%s*(.-)%s*$", "%1")
                                v853 = #v855

                                local v859 = sliceByOffset(v835, typeName2 + v853)

                                v851 = string.gsub(v859, "^%s*(.-)%s*$", "%1")

                                if v850 ~= "" and v851 ~= "" then
                                    if v855 == "=="
                                        or v855 == "~="
                                        or v855 == "<"
                                        or v855 == ">"
                                        or v855 == "<="
                                        or v855 == ">=" then
                                        return (v702("boolean", v833, p231))
                                    end

                                    v850 = v480(p227, v850, v832 + 1, v829, p231, v833, p233, v834)
                                    v851 = v480(p227, v851, v832 + 1, v829, p231, v833, p233, v834)

                                    if v850 ~= nil and v851 ~= nil then
                                        v852 = v694(v833, v850.typeName, v855, v851.typeName, p231)

                                        if v852 == nil then
                                            v852 = v694(v833, v851.typeName, v855, v850.typeName, p231)

                                            if v852 == nil then
                                                v852 = v691(v855, v850.typeName, v851.typeName)
                                            end
                                        end

                                        if v852 ~= nil then
                                            return (v702(v852, v833, p231))
                                        end
                                    end
                                end
                            end

                            typeName = typeName2
                        end
                    end

                    continue
                end

                break
            end

            v843 = v753(v835, 0)

            v846 = function(p236, p237) -- line: 3895
                -- upvalues: v828 (ref), v829 (ref), v830 (ref), v831 (ref), p227 (copy), p231 (copy), p233 (copy), specializeScriptFunctionSignature (copy), v14 (copy), v405 (ref), v480 (ref)
                local v860 = p236 == nil
                local v861

                if v860 then
                    v861 = v860
                else
                    local v862 = p236.genericParameters == nil

                    if v862 then
                        local overloads = p236.overloads

                        if overloads ~= nil then
                            local function v863(p238) -- line: 3902
                                return p238.genericParameters ~= nil
                            end

                            local v864 = false

                            for v865, v866 in overloads do
                                local _ = v865 - 1

                                if v866.genericParameters ~= nil then
                                    v864 = true
                                    break
                                end
                            end

                            overloads = v864
                        end

                        v861 = not overloads
                    else
                        v861 = v862
                    end
                end

                if v861 then
                    return p236
                end

                local v867 = v14(p237)

                local function v868(p239) -- line: 3924
                    -- upvalues: v828 (ref), v829 (ref), v830 (ref), v831 (ref), p227 (copy), p231 (copy), p233 (copy), v405 (ref), v480 (ref)
                    local v869 = string.gsub(p239, "^%s*(.-)%s*$", "%1")
                    local v870 = v405(v869)
                    local v871 = tonumber(v869)
                    local v872 = v869 == "true" or v869 ~= "false" and nil
                    local v873 = v480(p227, v869, v828 + 1, v829, p231, v830, p233, v831)

                    if v873 ~= nil then
                        v873 = v873.typeName
                    end

                    if v873 == nil then
                        v873 = if v870 ~= nil then "string"
                            elseif v871 ~= nil then "number"
                            elseif v872 ~= nil then "boolean"
                            else nil
                    end

                    local t122 = {
                        typeName = v873
                    }

                    if v870 ~= nil then
                        v872 = v870
                    elseif v871 ~= nil then
                        v872 = v871
                    end

                    t122.literal = v872

                    return t122
                end

                local v874 = table.create(#v867)

                for v875, v876 in v867 do
                    v874[v875] = v868(v876, v875 - 1, v867)
                end

                return specializeScriptFunctionSignature(p236, v874).signature
            end

            local v877, v878, v879, v880, v881, v882, v883, v884

            if sliceByOffset(v835, v843, v843 + 1) == "(" then
                v877 = v761(v835, v843, v842, if p233 == nil then p233 else p233.checkpoint)

                if v877 == nil then
                    return nil
                end

                v853 = v480(p227, sliceByOffset(v835, v843 + 1, v877 - 1), v828 + 1, v829, p231, v830, p233, v831)
                v878 = nil
            else
                v877 = v756(v835, v843)

                if v877 == nil then
                    return nil
                end

                v878 = sliceByOffset(v835, v843, v877)
                v879 = hasScriptLanguageType(v878)
                v880 = if p233 then v619(p233, v831, v878) ~= nil else v560(p227, v878)
                v850 = v879 and v880
                v853 = if v879 and not v850 then nil elseif p233 then inferScriptVariableResolvedTypeAtOffset(p233, v831, v878, v828 + 1) else v826(p227, v878, v828 + 1, p231, v830)

                if v850 and v853 == nil then
                    return nil
                end

                if v880 then
                    v881 = if p233 ~= nil then p233.source else p233
                    v883 = if v881 == v830 then p233.sourceAnalysis else v326(v830, nil, nil, nil, v12)
                    v882 = v883.tables[v878]
                else
                    v882 = nil
                end

                if v880 then
                    v884 = if p233 ~= nil then p233.signatures[v878] else v131(v829, nil, nil, v12)[v878]

                    if v884 == nil then
                        v884 = getScriptFunctionSignature(v878)
                    end
                else
                    v884 = nil
                end

                if v880 and v853 == nil and v882 == nil and v884 == nil then
                    return nil
                end

                if not v853 then
                    if v882 ~= nil then
                        v853 = {
                            instance = false,
                            typeName = v882.name,
                            customTable = v882
                        }
                    else
                        v853 = {
                            instance = false,
                            typeName = v878
                        }
                    end
                end
            end

            while true do
                if v853 == nil then
                    return nil
                end

                if p233 == nil or p233.checkpoint() then
                    local v889 = v753(v835, v877)

                    if #v835 <= v889 then
                        return v853
                    end

                    v877 = sliceByOffset(v835, v889, v889 + 1)

                    if v877 == "(" then
                        if v878 == nil then
                            return nil
                        end

                        v879 = if p233 ~= nil then p233.checkpoint else p233
                        v877 = v761(v835, v889, v842, v879)

                        if v877 == nil then
                            return nil
                        end

                        if v878 == "require" then
                            v881 = v405(sliceByOffset(v835, v889 + 1, v877 - 1))

                            if v881 ~= nil then
                                local exportedTable, v890

                                if p231 ~= nil then
                                    v881 = v429(p231, v881)

                                    if v881 ~= nil then
                                        exportedTable = v326(v881, nil, nil, nil, v12).exportedTable
                                    end

                                    v890 = false
                                else
                                    v890 = true
                                end

                                v878 = if v890 or exportedTable == nil then nil else v385(exportedTable, p231)
                            else
                                v878 = nil
                            end

                            if v878 == nil then
                                return nil
                            end

                            v853 = {
                                instance = false,
                                typeName = v878.name,
                                customTable = v878
                            }
                        else
                            v884 = if p233 ~= nil then p233.signatures[v878] else v131(v829, nil, nil, v12)[v878]

                            if v884 == nil then
                                v884 = getScriptFunctionSignature(v878)
                            end

                            v881 = v846(v884, sliceByOffset(v835, v889 + 1, v877 - 1))

                            if v881 ~= nil then
                                v881 = v881.returnType
                            end

                            if v881 == nil then
                                v881 = v853.customTable

                                if v881 ~= nil then
                                    v882 = v881.operators

                                    v853 = function(p240) -- line: 4059
                                        return p240.operation == "call"
                                    end

                                    v881 = nil

                                    for v892, v893 in v882 do
                                        local _ = v892 - 1

                                        if v893.operation == "call" == true then
                                            v881 = v893
                                            break
                                        end

                                        v881 = nil
                                    end

                                    if v881 ~= nil then
                                        v881 = v881.returnTypeName
                                    end
                                end
                            end

                            v853 = v702(v881, v830, p231)

                            if v853 == nil then
                                return nil
                            end
                        end
                    elseif v877 == "[" then
                        v879 = if p233 ~= nil then p233.checkpoint else p233
                        v877 = v761(v835, v889, v842, v879)

                        if v877 == nil then
                            return nil
                        end

                        v881 = sliceByOffset(v835, v889 + 1, v877 - 1)
                        v852 = string.gsub(v881, "^%s*(.-)%s*$", "%1")

                        local v894 = v405(v852)

                        v881 = tonumber(v852)
                        v879 = if v894 ~= nil then "string" elseif v881 ~= nil then "number" else nil
                        v881 = v853.customTable

                        if v881 ~= nil then
                            v852 = v881.indexFields
                            v881 = nil

                            for v895, v896 in v852 do
                                local v897 = v895 - 1

                                v897 = v576(v830, v896.keyTypeName, p231)
                                v849 = v879 == nil or v897 == v879 or v894 ~= nil and string.find(v897, "\"" .. v894 .. "\"", 1, true) ~= nil

                                if v849 == true then
                                    v881 = v896
                                    break
                                end

                                v881 = nil
                            end
                        end

                        if v881 ~= nil then
                            v881 = v881.typeName
                        end

                        if v881 == nil then
                            v881 = v827(v853.typeName)
                        end

                        if v881 == nil then
                            return nil
                        end

                        v853 = {
                            instance = true,
                            typeName = v881,
                            customTable = getCustomTableForType(v830, v881, p231)
                        }
                    else
                        if v877 ~= "." and v877 ~= ":" then
                            return nil
                        end

                        v878 = v753(v835, v889 + 1)
                        v877 = v756(v835, v878)

                        if v877 == nil then
                            return nil
                        end

                        v878 = sliceByOffset(v835, v878, v877)
                        v880 = v853.typeName .. "." .. v878

                        local v898 = v830
                        local v899

                        if p233 ~= nil then
                            local v900 = v831

                            v899 = v728(p233.methodOwnerBoundaries, v900)

                            if v899 == nil then
                                v899 = false
                            end
                        end

                        v882 = if p227 ~= nil then p227 else v898

                        if v853.customTable ~= nil then
                            v848 = (if v853.instance then v853.customTable.instanceMembers else v853.customTable.staticMembers)[v878]

                            if v848 == nil or not v745(v848, v898, v882, v899) then
                                v848 = nil
                            end
                        else
                            v848 = nil
                        end

                        v881 = if v848 ~= nil then nil else getScriptLanguageMember(v853.typeName, v878, v853.instance)
                        v852 = v753(v835, v877)

                        if sliceByOffset(v835, v852, v852 + 1) == "(" then
                            v877 = if p233 ~= nil then p233.checkpoint else p233
                            v877 = v761(v835, v852, v842, v877)

                            if v877 == nil then
                                return nil
                            end

                            v878 = if v848 ~= nil then v848.returnsInstance else v848

                            if v878 == true and v853.customTable ~= nil then
                                v853 = {
                                    instance = true,
                                    typeName = v853.customTable.name,
                                    customTable = v853.customTable
                                }
                            else
                                local v901 = if v848 == nil then v848 else v848.signature
                                local v902

                                if v901 ~= nil then
                                    v902 = v901
                                else
                                    local instance = v853.instance

                                    if instance == nil then
                                        instance = false
                                    end

                                    if instance then
                                        v902 = getScriptFunctionSignature(v880, true)
                                    else
                                        local v903 = if p233 ~= nil then p233.signatures[v880] else v131(v829, nil, nil, v12)[v880]

                                        if v903 == nil then
                                            v903 = getScriptFunctionSignature(v880)
                                        end

                                        v902 = v903
                                    end
                                end

                                v882 = v846(v902, sliceByOffset(v835, v852 + 1, v877 - 1))

                                if v882 ~= nil then
                                    v882 = v882.returnType
                                end

                                local v905

                                if v882 ~= nil then
                                    v905 = v882
                                else
                                    local v906 = if v848 == nil then v848 else v848.typeName

                                    v905 = if v906 ~= nil then v906 elseif v881 ~= nil then v881.type else v881
                                end

                                v883 = v324(v905, v830, p231)

                                if v883 == nil then
                                    return nil
                                end

                                v882 = {
                                    instance = true,
                                    typeName = v883
                                }

                                local customTable = v853.customTable

                                if customTable ~= nil then
                                    customTable = customTable.name
                                end

                                if v883 == customTable then
                                    v882.customTable = v853.customTable
                                else
                                    v882.customTable = getCustomTableForType(v830, v883, p231)
                                end

                                v853 = v882
                            end
                        else
                            v851 = if v848 ~= nil then v848.completion.kind else v848
                            v882 = v851 == "Method"

                            if not v882 then
                                v882 = (if v881 == nil then v881 else v881.kind) == "Method"
                            end

                            if v882 then
                                return nil
                            end

                            if v848 ~= nil then
                                v848 = v848.typeName
                            end

                            local v907 = if v848 ~= nil then v848 elseif v881 == nil then v881 else v881.type
                            local customTable = v324(v907, v830, p231)

                            if customTable == nil then
                                return nil
                            end

                            v883 = {
                                instance = true,
                                typeName = customTable
                            }
                            v848 = v853.customTable

                            if v848 ~= nil then
                                v848 = v848.name
                            end

                            if customTable == v848 then
                                v883.customTable = v853.customTable
                            else
                                v883.customTable = getCustomTableForType(v830, customTable, p231)
                            end

                            v877 = v852
                            v853 = v883
                        end
                    end

                    v878 = nil
                    continue
                end

                break
            end
        end
    end

    return nil
end

v179 = function(p241, p242, p243, p244) -- line: 4274
    -- upvalues: v91 (ref), getScriptFunctionSignature (copy), v12 (copy), v131 (copy), v480 (ref), v745 (copy), v769 (copy)
    local v908 = v769(p243)

    if v908 == nil then
        local v909 = string.gsub(p243, "^%s*(.-)%s*$", "%1")

        if string.match(v909, "^[%a_][%w_]*$") == nil then
            return nil
        end

        local v910 = v131(p241, nil, nil, v12)[v909]

        if v910 == nil then
            v910 = getScriptFunctionSignature(v909)
        end

        return v910
    end

    local v911 = v480(p242, v908.receiverExpression, 0, p241, p244, p241)

    if v911 == nil then
        return nil
    end

    local member = v908.member
    local v912 = if p242 == nil then p241 else p242

    if v912 == nil then
        v912 = p241
    end

    local v913

    if v911.customTable ~= nil then
        v913 = (if v911.instance then v911.customTable.instanceMembers else v911.customTable.staticMembers)[member]

        if v913 == nil or not v745(v913, p241, v912, nil) then
            v913 = nil
        end
    end

    if v913 ~= nil then
        v913 = v913.signature
    end

    local v914

    if v913 ~= nil then
        v914 = v913
    else
        local v915 = v911.typeName .. "." .. member
        local instance = v911.instance

        if instance == nil then
            instance = false
        end

        if instance then
            v914 = getScriptFunctionSignature(v915, true)
        else
            local v916 = v131(p241, nil, nil, v12)[v915]

            if v916 == nil then
                v916 = getScriptFunctionSignature(v915)
            end

            v914 = v916
        end
    end

    if v908.separator ~= ":" or v911.instance then
        return v914
    end

    return if v914 ~= nil then v91(v914) else nil
end

local function v917(p245, p246) -- line: 4347
    -- upvalues: scanScriptTokensCancellable (copy), sliceByOffset (copy), v165 (copy)
    local v918 = string.gsub(p245, "^%s*(.-)%s*$", "%1")

    if string.sub(v918, 1, 1) ~= "{" or string.sub(v918, -1) ~= "}" then
        return nil
    end

    local v919 = sliceByOffset(v918, 1, #v918 - 1)

    if string.gsub(v919, "^%s*(.-)%s*$", "%1") == "" then
        return {}
    end

    local v920 = scanScriptTokensCancellable(v919, p246)

    if v920 == nil then
        return nil
    end

    local t123 = {}
    local n33 = 0
    local n34 = 0
    local n35 = 0
    local n36 = 0
    local n37 = 0
    local v921 = false

    while true do
        if v921 then
            n37 += 1
        else
            v921 = true
        end

        if n37 < #v919 then
            if n37 % 128 == 0 and not p246() then
                return nil
            end

            local v922 = n34
            local v923 = n35
            local v924 = n36
            local v925 = n33

            if not v165(v920, n37) then
                local v926 = sliceByOffset(v919, n37, n37 + 1)

                if v926 == "(" then
                    v922 = n34 + 1
                elseif v926 == ")" then
                    v922 = math.max(0, n34 - 1)
                elseif v926 == "[" then
                    v923 = n35 + 1
                elseif v926 == "]" then
                    v923 = math.max(0, n35 - 1)
                elseif v926 == "{" then
                    v924 = n36 + 1
                elseif v926 == "}" then
                    v924 = math.max(0, n36 - 1)
                elseif v926 == "," and n34 == 0 and n35 == 0 and n36 == 0 then
                    local v930 = sliceByOffset(v919, n33, n37)
                    local v931 = string.gsub(v930, "^%s*(.-)%s*$", "%1")

                    if v931 ~= "" then
                        table.insert(t123, v931)
                    end

                    v925 = n37 + 1
                end
            end

            n33 = v925
            n34 = v922
            n35 = v923
            n36 = v924
            continue
        end

        break
    end

    local v932 = sliceByOffset(v919, n33)
    local v933 = string.gsub(v932, "^%s*(.-)%s*$", "%1")

    if v933 ~= "" then
        table.insert(t123, v933)
    end

    return t123
end

v825 = function(p247, p248, p249) -- line: 4411
    -- upvalues: v8 (copy), v12 (copy), v917 (copy)
    local v934 = if p249 == nil then v12 else p249
    local v935 = v917(p247, v934)

    if v935 == nil or #v935 == 0 then
        return nil
    end

    local v936

    for _, v937 in v935 do
        if not v934() or string.match(v937, "^[%a_][%w_]*%s*=") ~= nil or string.match(v937, "^%b[]%s*=") ~= nil then
            return nil
        end

        local v938 = v8(v937)

        if v938 == nil then
            v938 = p248(v937)
        end

        if v938 == nil then
            return "{any}"
        end

        if v936 ~= nil then
            if v936 ~= v938 then
                return "{any}"
            end
        else
            v936 = v938
        end
    end

    return if v936 ~= nil then "{" .. v936 .. "}" else nil
end

v827 = function(p250) -- line: 4443
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy)
    if p250 == nil then
        return nil
    end

    local v939

    for _, v940 in splitScriptAnnotationTypeTopLevel(p250, "|") do
        local v941 = string.gsub(v940, "^%s*(.-)%s*$", "%1")

        if v941 ~= "nil" then
            if v941 == "any" or v941 == "unknown" then
                return nil
            end

            if string.sub(v941, -1) == "?" then
                local v942 = string.sub(v941, 1, -2)

                v941 = string.gsub(v942, "^%s*(.-)%s*$", "%1")
            end

            local v943 = string.match(v941, "^%{%s*(.-)%s*%}$")

            if v943 ~= nil then
                v943 = string.gsub(v943, "^%s*(.-)%s*$", "%1")

                if v943 == "" or string.match(v943, "^%b[]%s*:") ~= nil then
                    return nil
                end
            elseif string.sub(v941, -2) == "[]" then
                local v944 = string.sub(v941, 1, -3)

                v943 = string.gsub(v944, "^%s*(.-)%s*$", "%1")

                local v945 = string.match(v943, "^%((.*)%)$")

                if v945 ~= nil then
                    v943 = string.gsub(v945, "^%s*(.-)%s*$", "%1")
                end
            end

            if v943 == nil then
                return nil
            end

            local v946 = splitScriptAnnotationTypeTopLevel(v943, "|")
            local v947 = table.create(#v946)

            for v948, v949 in v946 do
                local _ = v948 - 1

                v947[v948] = string.gsub(v949, "^%s*(.-)%s*$", "%1")
            end

            local v950 = table.concat(v947, " | ")

            if v939 ~= nil and v939 ~= v950 then
                return nil
            end

            v939 = v950
        end
    end

    return v939
end

v826 = function(p251, p252, p253, p254, p255) -- line: 4490
    -- upvalues: scanScriptTokens (copy), sliceByOffset (copy), getScriptAnnotationAnalysis (copy), getScriptAnnotationBlockAtOffset (copy), getScriptInlineAsAnnotation (copy), splitScriptAnnotationTypeTopLevel (copy), v12 (copy), v26 (copy), v326 (copy), v480 (ref), v481 (copy), v556 (copy), v702 (copy), v825 (ref), v827 (ref)
    local v951 = p253
    local v952 = p255
    local v953 = p253

    if p253 == nil then
        v951 = 0
        v953 = 0
    end

    if p255 == nil then
        v952 = p251
    end

    if v953 > 6 then
        return nil
    end

    local v955 = sliceByOffset(p251, (math.max(0, #p251 - 16384)))
    local v956 = scanScriptTokens(v955)
    local v957 = string.split(v955, "\n")
    local t124 = {}
    local n38 = 0

    for _, v958 in v957 do
        table.insert(t124, n38)
        n38 += #v958 + 1
    end

    local v960 = v556(v481(v955, #v955, v956, true), p252)
    local v961 = if v960 == nil then v960 else v960.startOffset
    local v962 = getScriptAnnotationAnalysis(v955)

    local function v963(p256) -- line: 4518
        -- upvalues: v952 (ref), p252 (copy), p254 (copy), v955 (copy), v962 (copy), splitScriptAnnotationTypeTopLevel (copy), v702 (copy)
        if p256 == nil then
            return nil
        end

        local v964 = splitScriptAnnotationTypeTopLevel(p256.typeName, "|")
        local v965 = table.create(#v964)

        for v966, v967 in v964 do
            local _ = v966 - 1

            v965[v966] = string.gsub(v967, "^%s*(.-)%s*$", "%1")
        end

        local function v968(p257) -- line: 4529
            return p257 ~= ""
        end

        local v969 = {}
        local n39 = 0

        for v970, v971 in v965 do
            local _ = v970 - 1

            if v971 ~= "" == true then
                n39 += 1
                v969[n39] = v971
            end
        end

        for _, v972 in v962.blocks do
            if not (v972.endOffset > #v955) then
                local v973 = v969

                for _, v974 in v972.casts do
                    if v974.name == p252 then
                        local v975 = v973

                        for _, v976 in v974.changes do
                            local v977 = if v976.optional then "nil" else v976.typeName

                            if v976.operation == "+" then
                                if table.find(v975, v977) == nil then
                                    table.insert(v975, v977)
                                end
                            elseif v976.operation == "-" then
                                local t125 = {}
                                local n40 = 0

                                for v978, v979 in v975 do
                                    local _ = v978 - 1

                                    if v979 ~= v977 == true then
                                        n40 += 1
                                        t125[n40] = v979
                                    end
                                end

                                v975 = t125
                            else
                                v975 = { v977 }
                            end

                            v973 = v975
                        end
                    end

                    v969 = v973
                end
            end
        end

        local v980 = table.concat(v969, " | ")

        if v980 == p256.typeName or v980 == "" then
            return p256
        end

        local v981 = v702(v980, v952, p254)

        if v981 == nil then
            v981 = {}

            for v982, v983 in p256 do
                v981[v982] = v983
            end

            v981.typeName = v980
        end

        return v981
    end

    local v984 = #v957 - 1
    local v985 = false
    local v986, v987, v988, v989, v990

    while true do
        if v985 then
            v984 -= 1
        else
            v985 = true
        end

        if not (v984 >= 0) then
            return (v963((v702(if v960 == nil then v960 else v960.typeName, v952, p254))))
        end

        v986 = v957[v984 + 1]

        local v992 = string.gsub(v986, "%-%-.*$", "")
        local v993 = string.gsub(v992, "^(%s*)const(%s+[%a_])", "%1local%2")
        local v994 = t124[v984 + 1]
        local v995 = v994 + #v957[v984 + 1]
        local v996 = v961 ~= nil and v994 <= v961 and v961 <= v995

        v987 = sliceByOffset(v955, 0, v994)

        local v997 = string.find(v957[v984 + 1], p252, 1, true)

        v988 = getScriptAnnotationBlockAtOffset(getScriptAnnotationAnalysis(v955), v994 + (if v997 == nil then 0 else v997 - 1))

        if v988 ~= nil then
            v988 = v988.typeName
        end

        local v1000 = v26(v993, p252)

        if v1000 ~= nil and v996 then
            local v1001 = v702(v1000, v952, p254)

            if v1001 ~= nil then
                return (v963(v1001))
            end
        end

        local v1002

        v1002, v989, v990 = string.match(v993, "^%s*local%s+([%a_][%w_]*)%s*:%s*(.-)%s*=%s*(.-)%s*;?%s*$")

        if v1002 == nil then
            v1002, v990 = string.match(v993, "^%s*local%s+([%a_][%w_]*)%s*=%s*(.-)%s*;?%s*$")
        end

        if v1002 == nil then
            v1002, v989 = string.match(v993, "^%s*local%s+([%a_][%w_]*)%s*:%s*(.-)%s*;?%s*$")
        end

        if v1002 == nil then
            v1002 = string.match(v993, "^%s*local%s+([%a_][%w_]*)%s*;?%s*$")
        end

        if v1002 ~= p252 or v990 == nil then
            if v1002 == p252 and (v989 ~= nil or v988 ~= nil) then
                if v996 then
                    local v1004 = v702(if v989 == nil then v988 else v989, v952, p254)

                    if v1004 ~= nil then
                        return (v963(v1004))
                    end

                    local v1005, v1006 = string.match(v993, "^%s*for%s+(.-)%s+in%s+(.-)%s+do%s*$")

                    if v1005 ~= nil and v1006 ~= nil then
                        local v1007 = string.split(v1005, ",")
                        local v1008 = table.create(#v1007)

                        for v1009, v1010 in v1007 do
                            local _ = v1009 - 1

                            v1008[v1009] = string.gsub(v1010, "^%s*(.-)%s*$", "%1")
                        end

                        local v1011 = (table.find(v1008, p252) or 0) - 1

                        if not (v1011 < 0) then
                            local v1012 = string.gsub(v1006, "^%s*(.-)%s*$", "%1")
                            local v1013 = string.match(v1012, "^pairs%s*%((.*)%)$")

                            if v1013 == nil then
                                v1013 = string.match(v1012, "^ipairs%s*%((.*)%)$")
                            end

                            if v1011 > 1 then
                                return nil
                            end

                            local v1014 = if v1013 == nil then v1012 else v1013
                            local v1015 = string.gsub(v1014, "^%s*(.-)%s*$", "%1")
                            local v1017 = v480(v987, v1015, v953 + 1, v987, p254, v952)

                            if v1017 ~= nil then
                                v1017 = v1017.typeName
                            end

                            local v1019 = v827(v1017)

                            return if v1019 ~= nil then v963({
                                instance = true,
                                typeName = if v1011 == 0 then "number" else v1019
                            }) else nil
                        end
                    end
                end
            else
                local v1020, v1021 = string.match(v993, "^%s*for%s+(.-)%s+in%s+(.-)%s+do%s*$")

                if v1020 ~= nil and v1021 ~= nil then
                    local v1022 = string.split(v1020, ",")
                    local v1023 = table.create(#v1022)

                    for v1024, v1025 in v1022 do
                        local _ = v1024 - 1

                        v1023[v1024] = string.gsub(v1025, "^%s*(.-)%s*$", "%1")
                    end

                    local v1026 = (table.find(v1023, p252) or 0) - 1

                    if not (v1026 < 0) and v996 then
                        local v1027 = string.gsub(v1021, "^%s*(.-)%s*$", "%1")
                        local v1028 = string.match(v1027, "^pairs%s*%((.*)%)$")

                        if v1028 == nil then
                            v1028 = string.match(v1027, "^ipairs%s*%((.*)%)$")
                        end

                        if v1026 > 1 then
                            return nil
                        end

                        local v1029 = if v1028 == nil then v1027 else v1028
                        local v1030 = string.gsub(v1029, "^%s*(.-)%s*$", "%1")
                        local v1032 = v480(v987, v1030, v953 + 1, v987, p254, v952)

                        if v1032 ~= nil then
                            v1032 = v1032.typeName
                        end

                        local v1034 = v827(v1032)

                        return if v1034 ~= nil then v963({
                            instance = true,
                            typeName = if v1026 == 0 then "number" else v1034
                        }) else nil
                    end
                end
            end
        elseif v996 then
            break
        end
    end

    local v1035 = getScriptInlineAsAnnotation(v986)
    local v1036 = v1035 == nil
    local v1037, v1038

    if not v1036 then
        v1037 = v702(v1035.typeName, v952, p254)
        v1038 = v1037 == nil
    end

    if not (v1036 or v1038) then
        return (v963(v1037))
    end

    if v989 ~= nil then
        v988 = v989
    end

    local v1039 = v702(v988, v952, p254)

    if v1039 ~= nil then
        return (v963(v1039))
    end

    local v1040 = string.gsub(v990, "^%s*(.-)%s*$", "%1")
    local v1042 = v825(v1040, function(p258) -- line: 4656
        -- upvalues: v951 (ref), v952 (ref), p254 (copy), v987 (ref), v480 (ref)
        local v1043 = v480(v987, p258, v951 + 1, v987, p254, v952)

        if v1043 ~= nil then
            v1043 = v1043.typeName
        end

        return v1043
    end)

    if v1042 ~= nil then
        return (v963({
            instance = true,
            typeName = v1042
        }))
    end

    local v1044 = v326(v952, nil, nil, nil, v12).tables[p252]

    if v1044 ~= nil then
        return (v963({
            instance = false,
            typeName = v1044.name,
            customTable = v1044
        }))
    end

    local v1045 = string.sub(v1040, 1, 1)
    local v1046, v1047, v1048

    if v1045 ~= "\"" and v1045 ~= "'" and v1045 ~= "`" then
        v1046 = string.gsub(v1040, "_", "")

        if tonumber(v1046) ~= nil then
            return (v963({
                typeName = "number",
                instance = true
            }))
        end

        if v1040 == "true" or v1040 == "false" then
            return (v963({
                typeName = "boolean",
                instance = true
            }))
        end

        if string.sub(v1040, 1, 1) == "{" and string.sub(v1040, -1) == "}" then
            return (v963({
                typeName = "table",
                instance = true
            }))
        end

        v1047 = v480
        v1048 = v951

        return (v963(v1047(v987, v1040, v1048 + 1, v987, p254, v952)))
    end

    if string.sub(v1040, -1) == v1045 then
        return (v963({
            typeName = "string",
            instance = true
        }))
    end

    if tonumber((string.gsub(v1040, "_", ""))) ~= nil then
        return (v963({
            typeName = "number",
            instance = true
        }))
    end

    if v1040 == "true" or v1040 == "false" then
        return (v963({
            typeName = "boolean",
            instance = true
        }))
    end

    if string.sub(v1040, 1, 1) == "{" and string.sub(v1040, -1) == "}" then
        return (v963({
            typeName = "table",
            instance = true
        }))
    end

    v1047 = v480
    v1048 = v951

    return (v963(v1047(v987, v1040, v1048 + 1, v987, p254, v952)))
end

local function v1049(p259, p260) -- line: 4771
    local v1052 = math.clamp(math.floor(p260), 0, #p259.source)
    local v1053 = 0
    local v1054 = #p259.lineStartOffsets - 1

    while v1053 < v1054 do
        local v1056 = math.ceil((v1053 + v1054) / 2)

        if p259.lineStartOffsets[v1056 + 1] <= v1052 then
            v1053 = v1056
        else
            v1054 = v1056 - 1
        end
    end

    return v1053
end

function inferScriptVariableResolvedTypeAtOffset(p261, p262, p263, p264) -- line: 4785
    -- upvalues: sliceByOffset (copy), getScriptAnnotationBlockAtOffset (copy), getScriptInlineAsAnnotation (copy), splitScriptAnnotationTypeTopLevel (copy), v8 (copy), v26 (copy), v480 (ref), v619 (copy), v702 (copy), v825 (ref), v827 (ref), v1049 (copy)
    local v1057 = p264
    local v1058 = p264

    if p264 == nil then
        v1057 = 0
        v1058 = 0
    end

    if v1058 > 6 or not p261.checkpoint() then
        return nil
    end

    local v1061 = math.clamp(math.floor(p262), 0, #p261.source)
    local v1062 = tostring(v1061) .. ":" .. p263
    local v1063 = p261.variableTypes[v1062]

    if v1063 ~= nil then
        if v1063 == false then
            v1063 = nil
        end

        return v1063
    end

    p261.variableTypes[v1062] = false

    local v1167 = (function() -- line: 4800
        -- upvalues: v1057 (ref), p261 (copy), p263 (copy), v1061 (copy), sliceByOffset (copy), getScriptAnnotationBlockAtOffset (copy), getScriptInlineAsAnnotation (copy), splitScriptAnnotationTypeTopLevel (copy), v8 (copy), v26 (copy), v480 (ref), v619 (copy), v702 (copy), v825 (ref), v827 (ref), v1049 (copy)
        local workspace, source = p261.workspace, p261.source
        local v1066 = math.max(0, v1061 - 16384)
        local v1067 = v619(p261, v1061, p263)
        local v1068 = if v1067 == nil then v1067 else v1067.startOffset

        local function v1069(p265) -- line: 4810
            -- upvalues: workspace (copy), source (copy), p261 (copy), p263 (copy), v1061 (copy), splitScriptAnnotationTypeTopLevel (copy), v702 (copy)
            if p265 == nil then
                return nil
            end

            local v1070 = splitScriptAnnotationTypeTopLevel(p265.typeName, "|")
            local v1071 = table.create(#v1070)

            for v1072, v1073 in v1070 do
                local _ = v1072 - 1

                v1071[v1072] = string.gsub(v1073, "^%s*(.-)%s*$", "%1")
            end

            local function v1074(p266) -- line: 4821
                return p266 ~= ""
            end

            local v1075 = {}
            local n41 = 0

            for v1076, v1077 in v1071 do
                local _ = v1076 - 1

                if v1077 ~= "" == true then
                    n41 += 1
                    v1075[n41] = v1077
                end
            end

            for _, v1078 in p261.annotations.blocks do
                if not p261.checkpoint() then
                    return nil
                end

                if not (v1078.endOffset > v1061) then
                    local v1079 = v1075

                    for _, v1080 in v1078.casts do
                        if v1080.name == p263 then
                            local v1081 = v1079

                            for _, v1082 in v1080.changes do
                                local v1083 = if v1082.optional then "nil" else v1082.typeName

                                if v1082.operation == "+" then
                                    if table.find(v1081, v1083) == nil then
                                        table.insert(v1081, v1083)
                                    end
                                elseif v1082.operation == "-" then
                                    local t128 = {}
                                    local n42 = 0

                                    for v1084, v1085 in v1081 do
                                        local _ = v1084 - 1

                                        if v1085 ~= v1083 == true then
                                            n42 += 1
                                            t128[n42] = v1085
                                        end
                                    end

                                    v1081 = t128
                                else
                                    v1081 = { v1083 }
                                end

                                v1079 = v1081
                            end
                        end

                        v1075 = v1079
                    end
                end
            end

            local v1086 = table.concat(v1075, " | ")

            if v1086 == p265.typeName or v1086 == "" then
                return p265
            end

            local v1087 = v702(v1086, source, workspace)

            if v1087 == nil then
                v1087 = {}

                for v1088, v1089 in p265 do
                    v1087[v1088] = v1089
                end

                v1087.typeName = v1086
            end

            return v1087
        end

        local v1090 = v1049(p261, v1061)
        local v1091 = v1090
        local v1092 = false
        local v1093, v1094, v1095, v1096, v1097

        while true do
            if v1092 then
                v1091 -= 1
            else
                v1092 = true
            end

            if v1091 >= 0 then
                if not p261.checkpoint() then
                    return nil
                end

                v1093 = p261.lineStartOffsets[v1091 + 1]
                v1094 = p261.lines[v1091 + 1]

                if v1093 + #v1094 < v1066 then
                    if v1067 ~= nil then
                        v1067 = v1067.typeName
                    end

                    return (v1069((v702(v1067, source, workspace))))
                end

                if v1091 == v1090 then
                    v1094 = sliceByOffset(v1094, 0, v1061 - v1093)
                end

                local v1098 = string.gsub(v1094, "%-%-.*$", "")
                local v1099 = string.gsub(v1098, "^(%s*)const(%s+[%a_])", "%1local%2")
                local v1100 = v1093 + #v1094
                local v1101 = v1068 ~= nil and v1093 <= v1068 and v1068 <= v1100
                local v1102 = string.find(v1094, p263, 1, true)
                local annotations = p261.annotations
                local v1103 = if v1102 == nil then 0 else v1102 - 1

                v1095 = getScriptAnnotationBlockAtOffset(annotations, v1093 + v1103)

                if v1095 ~= nil then
                    v1095 = v1095.typeName
                end

                local v1104 = v26(v1099, p263)

                if v1104 ~= nil and v1101 then
                    local v1105 = v702(v1104, source, workspace)

                    if v1105 ~= nil then
                        return (v1069(v1105))
                    end
                end

                local v1106

                v1106, v1096, v1097 = string.match(v1099, "^%s*local%s+([%a_][%w_]*)%s*:%s*(.-)%s*=%s*(.-)%s*;?%s*$")

                if v1106 == nil then
                    v1106, v1097 = string.match(v1099, "^%s*local%s+([%a_][%w_]*)%s*=%s*(.-)%s*;?%s*$")
                end

                if v1106 == nil then
                    v1106, v1096 = string.match(v1099, "^%s*local%s+([%a_][%w_]*)%s*:%s*(.-)%s*;?%s*$")
                end

                if v1106 == nil then
                    v1106 = string.match(v1099, "^%s*local%s+([%a_][%w_]*)%s*;?%s*$")
                end

                if v1106 ~= p263 or v1097 == nil then
                    if v1106 == p263 and (v1096 ~= nil or v1095 ~= nil) then
                        if v1101 then
                            local v1108 = v702(if v1096 == nil then v1095 else v1096, source, workspace)

                            if v1108 ~= nil then
                                return (v1069(v1108))
                            end

                            local v1109, v1110 = string.match(v1099, "^%s*for%s+(.-)%s+in%s+(.-)%s+do%s*$")

                            if v1109 ~= nil and v1110 ~= nil then
                                local v1111 = string.split(v1109, ",")
                                local v1112 = table.create(#v1111)

                                for v1113, v1114 in v1111 do
                                    local _ = v1113 - 1

                                    v1112[v1113] = string.gsub(v1114, "^%s*(.-)%s*$", "%1")
                                end

                                local v1115 = (table.find(v1112, p263) or 0) - 1

                                if not (v1115 < 0) then
                                    local v1116 = string.gsub(v1110, "^%s*(.-)%s*$", "%1")
                                    local v1117 = string.match(v1116, "^pairs%s*%((.*)%)$")

                                    if v1117 == nil then
                                        v1117 = string.match(v1116, "^ipairs%s*%((.*)%)$")
                                    end

                                    if v1115 > 1 then
                                        return nil
                                    end

                                    local v1118 = if v1117 == nil then v1116 else v1117
                                    local v1119 = string.gsub(v1118, "^%s*(.-)%s*$", "%1")
                                    local v1122 = math.clamp(math.floor(v1093), 0, #p261.source)
                                    local v1123 = p261.sourcePrefixes[v1122]

                                    if v1123 == nil then
                                        v1123 = sliceByOffset(p261.source, 0, v1122)
                                        p261.sourcePrefixes[v1122] = v1123
                                    end

                                    local v1126 = v480(v1123, v1119, v1057 + 1, v1123, workspace, source, p261, v1093)

                                    if v1126 ~= nil then
                                        v1126 = v1126.typeName
                                    end

                                    local v1128 = v827(v1126)

                                    return if v1128 ~= nil then v1069({
                                        instance = true,
                                        typeName = if v1115 == 0 then "number" else v1128
                                    }) else nil
                                end
                            end
                        end
                    else
                        local v1129, v1130 = string.match(v1099, "^%s*for%s+(.-)%s+in%s+(.-)%s+do%s*$")

                        if v1129 ~= nil and v1130 ~= nil then
                            local v1131 = string.split(v1129, ",")
                            local v1132 = table.create(#v1131)

                            for v1133, v1134 in v1131 do
                                local _ = v1133 - 1

                                v1132[v1133] = string.gsub(v1134, "^%s*(.-)%s*$", "%1")
                            end

                            local v1135 = (table.find(v1132, p263) or 0) - 1

                            if not (v1135 < 0) and v1101 then
                                local v1136 = string.gsub(v1130, "^%s*(.-)%s*$", "%1")
                                local v1137 = string.match(v1136, "^pairs%s*%((.*)%)$")

                                if v1137 == nil then
                                    v1137 = string.match(v1136, "^ipairs%s*%((.*)%)$")
                                end

                                if v1135 > 1 then
                                    return nil
                                end

                                local v1138 = if v1137 == nil then v1136 else v1137
                                local v1139 = string.gsub(v1138, "^%s*(.-)%s*$", "%1")
                                local v1142 = math.clamp(math.floor(v1093), 0, #p261.source)
                                local v1143 = p261.sourcePrefixes[v1142]

                                if v1143 == nil then
                                    v1143 = sliceByOffset(p261.source, 0, v1142)
                                    p261.sourcePrefixes[v1142] = v1143
                                end

                                local v1146 = v480(v1143, v1139, v1057 + 1, v1143, workspace, source, p261, v1093)

                                if v1146 ~= nil then
                                    v1146 = v1146.typeName
                                end

                                local v1148 = v827(v1146)

                                return if v1148 ~= nil then v1069({
                                    instance = true,
                                    typeName = if v1135 == 0 then "number" else v1148
                                }) else nil
                            end
                        end
                    end
                elseif v1101 then
                    break
                end

                continue
            end

            if v1067 ~= nil then
                v1067 = v1067.typeName
            end

            return (v1069((v702(v1067, source, workspace))))
        end

        local v1149 = getScriptInlineAsAnnotation(v1094)
        local v1150 = v1149 == nil
        local v1151, v1152

        if not v1150 then
            v1151 = v702(v1149.typeName, source, workspace)
            v1152 = v1151 == nil
        end

        if not (v1150 or v1152) then
            return (v1069(v1151))
        end

        if v1096 ~= nil then
            v1095 = v1096
        end

        local v1153 = v702(v1095, source, workspace)

        if v1153 ~= nil then
            return (v1069(v1153))
        end

        local v1154 = string.gsub(v1097, "^%s*(.-)%s*$", "%1")
        local v1157 = math.clamp(math.floor(v1093), 0, #p261.source)
        local v1158 = p261.sourcePrefixes[v1157]

        if v1158 == nil then
            v1158 = sliceByOffset(p261.source, 0, v1157)
            p261.sourcePrefixes[v1157] = v1158
        end

        local v1160 = v825(v1154, function(p267) -- line: 4960
            -- upvalues: workspace (copy), source (copy), v1093 (ref), v1158 (ref), v1057 (ref), p261 (copy), v480 (ref)
            local v1161 = v480(v1158, p267, v1057 + 1, v1158, workspace, source, p261, v1093)

            if v1161 ~= nil then
                v1161 = v1161.typeName
            end

            return v1161
        end, p261.checkpoint)

        if v1160 ~= nil then
            return (v1069({
                instance = true,
                typeName = v1160
            }))
        end

        local v1162 = if v8(v1154) ~= nil or v1154 == "nil" or string.sub(v1154, 1, 1) == "#" or string.match(v1154, "^not[%s(]") ~= nil then nil else p261.sourceAnalysis.tables[p263]

        if v1162 ~= nil then
            return (v1069({
                instance = false,
                typeName = v1162.name,
                customTable = v1162
            }))
        end

        local v1163 = string.sub(v1154, 1, 1)
        local v1164, v1165, v1166

        if v1163 ~= "\"" and v1163 ~= "'" and v1163 ~= "`" then
            v1164 = string.gsub(v1154, "_", "")

            if tonumber(v1164) ~= nil then
                return (v1069({
                    typeName = "number",
                    instance = true
                }))
            end

            if v1154 == "true" or v1154 == "false" then
                return (v1069({
                    typeName = "boolean",
                    instance = true
                }))
            end

            if string.sub(v1154, 1, 1) == "{" and string.sub(v1154, -1) == "}" then
                return (v1069({
                    typeName = "table",
                    instance = true
                }))
            end

            v1165 = v480
            v1166 = v1057

            return (v1069(v1165(v1158, v1154, v1166 + 1, v1158, workspace, source, p261, v1093)))
        end

        if string.sub(v1154, -1) == v1163 then
            return (v1069({
                typeName = "string",
                instance = true
            }))
        end

        if tonumber((string.gsub(v1154, "_", ""))) ~= nil then
            return (v1069({
                typeName = "number",
                instance = true
            }))
        end

        if v1154 == "true" or v1154 == "false" then
            return (v1069({
                typeName = "boolean",
                instance = true
            }))
        end

        if string.sub(v1154, 1, 1) == "{" and string.sub(v1154, -1) == "}" then
            return (v1069({
                typeName = "table",
                instance = true
            }))
        end

        v1165 = v480
        v1166 = v1057

        return (v1069(v1165(v1158, v1154, v1166 + 1, v1158, workspace, source, p261, v1093)))
    end)()
    local variableTypes = p261.variableTypes

    if v1167 ~= nil then
        variableTypes[v1062] = v1167
    else
        variableTypes[v1062] = false
    end

    return v1167
end

local function v1168(p268, p269, p270, p271) -- line: 5100
    -- upvalues: v14 (copy), v49 (copy), v257 (ref)
    local t131 = {}

    table.insert(t131, {
        closer = "end",
        functionBlock = true
    })

    local t133 = {}
    local v1169 = 1
    local v1170 = 0
    local v1171 = p270 + 1
    local v1172 = false

    while true do
        if v1172 then
            v1171 += 1
        else
            v1172 = true
        end

        if not (v1171 < #p269) or #t131 == 0 then
            return t133
        end

        local v1173 = false
        local v1174 = false
        local v1175 = false
        local v1176 = false

        if p271() then
            v1173 = true
        else
            v1176 = true
        end

        local v1177

        if v1173 then
            v1177 = p269[v1171 + 1]

            if v1169 == 1 then
                v1174 = true
            else
                v1176 = false
            end
        end

        v1173 = false

        if v1174 then
            if v1177.text == "return" then
                v1173 = true
            else
                v1176 = false
            end
        end

        v1174 = false

        local v1178

        if v1173 then
            v1178 = string.find(p268, "\n", v1177.endOffset + 1, true)

            if v1178 ~= nil then
                v1174 = true
            else
                v1175 = true
            end
        end

        v1173 = false

        local v1179

        if v1174 then
            v1179 = v1178 - 1
            v1173 = true
        end

        v1174 = false

        if v1175 then
            v1179 = #p268
            v1173 = true
        end

        v1175 = false

        local v1180, v1181

        if v1173 then
            local v1182 = v49(p268, p269, v1177.endOffset, v1179)
            local v1183 = string.gsub(v1182, "^%s*(.-)%s*$", "%1")
            local v1184 = string.gsub(v1183, "%s+end%s*$", "")

            v1180 = string.gsub(v1184, "^%s*(.-)%s*$", "%1")

            if string.sub(v1180, -1) == ";" then
                v1175 = true
            else
                v1181 = v1180
                v1174 = true
            end
        end

        v1173 = false

        if v1175 then
            local v1185 = string.sub(v1180, 1, -2)

            v1181 = string.gsub(v1185, "^%s*(.-)%s*$", "%1")
            v1174 = true
        end

        v1175 = false

        if v1174 then
            if v1181 == "" then
                v1173 = true
            else
                v1175 = true
            end
        end

        v1174 = false

        local v1186

        if v1175 then
            v1186 = v14(v1181)[1]
            v1174 = true
        end

        v1175 = false

        if v1173 then
            v1186 = nil
            v1174 = true
        end

        v1173 = false

        local t134

        if v1174 then
            t134 = {}

            if v1186 ~= nil then
                v1173 = true
            else
                v1175 = true
            end
        end

        v1174 = false

        local v1187

        if v1173 then
            v1187 = string.gsub(v1186, "^%s*(.-)%s*$", "%1")
            v1174 = true
        end

        v1173 = false

        if v1175 then
            v1187 = nil
            v1174 = true
        end

        v1175 = false

        if v1174 then
            t134.expression = v1187
            t134.sourceOffset = v1177.startOffset

            if #t131 == 1 then
                v1173 = true
            else
                v1175 = true
            end
        end

        v1174 = false

        local v1188

        if v1175 then
            v1188 = false
            v1174 = true
        end

        if v1173 then
            v1188 = true
            v1174 = true
        end

        if v1174 then
            t134.unconditional = v1188
            v1176 = false
            table.insert(t133, t134)
        end

        if v1176 then
            break
        end

        local v1189
        local v1190 = v1170

        if v1177.text == "function" then
            table.insert(t131, {
                closer = "end",
                functionBlock = true
            })
            v1189 = v1169 + 1
        else
            v1189 = v1169

            if v1177.text == "if" and v257(p268, p269, v1171) then
                table.insert(t131, {
                    closer = "end",
                    functionBlock = false
                })
            elseif v1177.text == "for" or v1177.text == "while" then
                table.insert(t131, {
                    closer = "end",
                    functionBlock = false
                })
                v1190 = v1170 + 1
            elseif v1177.text == "repeat" then
                table.insert(t131, {
                    closer = "until",
                    functionBlock = false
                })
            elseif v1177.text == "do" then
                if v1170 > 0 then
                    v1190 = v1170 - 1
                else
                    table.insert(t131, {
                        closer = "end",
                        functionBlock = false
                    })
                end
            else
                local text = v1177.text
                local v1191 = t131[#t131 - 1 + 1]

                if v1191 ~= nil then
                    v1191 = v1191.closer
                end

                if text == v1191 then
                    local v1192 = #t131
                    local v1193 = t131[v1192]

                    t131[v1192] = nil

                    if v1193 ~= nil then
                        v1193 = v1193.functionBlock
                    end

                    if v1193 == true then
                        v1189 = v1169 - 1
                    end
                end
            end
        end

        v1170 = v1190
        v1169 = v1189
    end

    return nil
end

local function v1194(p272, p273) -- line: 5198
    -- upvalues: sliceByOffset (copy), splitScriptAnnotationTypeTopLevel (copy), v128 (ref), v129 (ref), v130 (ref), v277 (copy), v480 (ref), v1168 (copy)
    local t140 = {}
    local n43 = 0
    local v1195 = false

    while true do
        if v1195 then
            n43 += 1
        else
            v1195 = true
        end

        if n43 < #p272.tokens then
            if not p272.checkpoint() then
                return false
            end

            if p272.tokens[n43 + 1].text == "function" then
                local v1196 = v128(p272.source, p272.tokens, n43)

                if (if v1196 == nil then v1196 else v1196.closeOffset) ~= nil then
                    local v1197 = v129(p272.source, p272.tokens, n43, v1196.openOffset) or v130(p272.source, p272.tokens[n43 + 1])

                    if v1197 ~= nil then
                        local v1198 = string.gsub(v1197.path, ":", ".")
                        local v1199 = p273[v1198]

                        if v1199 ~= nil then
                            v1199 = v1199.returnType
                        end

                        if v1199 == nil then
                            local v1200 = v1168(p272.source, p272.tokens, n43, p272.checkpoint)

                            if v1200 == nil then
                                return false
                            end

                            table.insert(t140, {
                                functionIndex = n43,
                                path = v1198,
                                returnSites = v1200
                            })
                        end
                    end
                end
            end

            continue
        end

        break
    end

    local n44 = 0
    local v1201 = false

    while true do
        if v1201 then
            n44 += 1
        else
            v1201 = true
        end

        if not (n44 < 4) then
            return true
        end

        local v1202 = false

        for _, v1203 in t140 do
            if not p272.checkpoint() then
                return false
            end

            local v1204 = p273[v1203.path]

            if v1204 ~= nil and v1204.returnType == nil then
                local v1205 = string.match(v1203.path, "^([%a_][%w_]*)%.[%a_][%w_]*$")

                if v1205 == nil or p272.sourceAnalysis.tables[v1205] == nil then
                    local t142 = {}
                    local unconditional = false
                    local v1206 = false
                    local v1207 = false

                    for _, v1208 in v1203.returnSites do
                        if not p272.checkpoint() then
                            return false
                        end

                        unconditional = unconditional or v1208.unconditional

                        local v1209

                        if v1208.expression ~= nil then
                            local v1210 = v480
                            local v1213 = math.clamp(math.floor(v1208.sourceOffset), 0, #p272.source)
                            local v1214 = p272.sourcePrefixes[v1213]

                            if v1214 == nil then
                                v1214 = sliceByOffset(p272.source, 0, v1213)
                                p272.sourcePrefixes[v1213] = v1214
                            end

                            v1209 = v1210(v1214, v1208.expression, 0, p272.source, p272.workspace, p272.source, p272, v1208.sourceOffset)

                            if v1209 ~= nil then
                                v1209 = v1209.typeName
                            end
                        else
                            v1209 = "nil"
                        end

                        if v1209 == nil then
                            v1206 = true
                            v1207 = unconditional
                            break
                        end

                        v1207 = unconditional

                        local v1215 = splitScriptAnnotationTypeTopLevel(v1209, "|")
                        local v1216 = table.create(#v1215)

                        for v1217, v1218 in v1215 do
                            local _ = v1217 - 1

                            v1216[v1217] = string.gsub(v1218, "^%s*(.-)%s*$", "%1")
                        end

                        for _, v1219 in v1216 do
                            if v1219 ~= "" and table.find(t142, v1219) == nil then
                                table.insert(t142, v1219)
                            end
                        end

                        v1206 = false
                    end

                    if not v1206 then
                        if not v1207 and table.find(t142, "nil") == nil then
                            table.insert(t142, "nil")
                        end

                        if #t142 == 0 then
                            table.insert(t142, "nil")
                        end

                        v1202 = true
                        v1204.returnType = table.concat(t142, " | ")
                    end
                else
                    local v1220 = v277(p272.source, p272.tokens, v1203.functionIndex, v1205, p272.checkpoint)

                    if v1220 == nil then
                        return false
                    end

                    if v1220 then
                        local v1221 = p272.sourceAnalysis.tables[v1205]

                        if v1221 ~= nil then
                            v1221 = v1221.name
                        end

                        if v1221 ~= nil then
                            v1205 = v1221
                        end

                        v1202 = true
                        v1204.returnType = v1205
                    else
                        local t143 = {}
                        local unconditional = false
                        local v1222 = false
                        local v1223 = false

                        for _, v1224 in v1203.returnSites do
                            if not p272.checkpoint() then
                                return false
                            end

                            unconditional = unconditional or v1224.unconditional

                            local v1225

                            if v1224.expression ~= nil then
                                local v1226 = v480
                                local v1229 = math.clamp(math.floor(v1224.sourceOffset), 0, #p272.source)
                                local v1230 = p272.sourcePrefixes[v1229]

                                if v1230 == nil then
                                    v1230 = sliceByOffset(p272.source, 0, v1229)
                                    p272.sourcePrefixes[v1229] = v1230
                                end

                                v1225 = v1226(v1230, v1224.expression, 0, p272.source, p272.workspace, p272.source, p272, v1224.sourceOffset)

                                if v1225 ~= nil then
                                    v1225 = v1225.typeName
                                end
                            else
                                v1225 = "nil"
                            end

                            if v1225 == nil then
                                v1222 = true
                                v1223 = unconditional
                                break
                            end

                            v1223 = unconditional

                            local v1231 = splitScriptAnnotationTypeTopLevel(v1225, "|")
                            local v1232 = table.create(#v1231)

                            for v1233, v1234 in v1231 do
                                local _ = v1233 - 1

                                v1232[v1233] = string.gsub(v1234, "^%s*(.-)%s*$", "%1")
                            end

                            for _, v1235 in v1232 do
                                if v1235 ~= "" and table.find(t143, v1235) == nil then
                                    table.insert(t143, v1235)
                                end
                            end

                            v1222 = false
                        end

                        if not v1222 then
                            if not v1223 and table.find(t143, "nil") == nil then
                                table.insert(t143, "nil")
                            end

                            if #t143 == 0 then
                                table.insert(t143, "nil")
                            end

                            v1202 = true
                            v1204.returnType = table.concat(t143, " | ")
                        end
                    end
                end
            end
        end

        if not v1202 then
            return true
        end

        table.clear(p272.variableTypes)
        table.clear(p272.expressionTypes)
    end
end

local function v1236(p274, p275, p276, p277, p278) -- line: 5351
    -- upvalues: v91 (ref), getScriptFunctionSignature (copy), hasScriptLanguageType (copy), sliceByOffset (copy), getScriptAnnotationAnalysisCancellable (copy), v12 (copy), v131 (copy), v326 (copy), v480 (ref), v596 (copy), v619 (copy), v745 (copy), v705 (copy), v728 (copy), v748 (copy), v769 (copy), inferScriptVariableResolvedTypeAtOffset (ref), v1194 (copy)
    if not p278() then
        return nil
    end

    local v1237 = getScriptAnnotationAnalysisCancellable(p274, p278)

    if v1237 == nil then
        return nil
    end

    local v1238 = v131(p274, p275, v1237, p278)

    if v1238 == nil then
        return nil
    end

    local v1239 = v596(p274, p275, v1238, p278)

    if v1239 == nil then
        return nil
    end

    local v1240 = v326(p274, p275, v1237, v1238, p278)

    if v1240 == nil then
        return nil
    end

    local v1241 = string.split(p274, "\n")
    local t144 = {}
    local n45 = 0

    for _, v1242 in v1241 do
        if not p278() then
            return nil
        end

        table.insert(t144, n45)
        n45 += #v1242 + 1
    end

    if not p278() then
        return nil
    end

    local v1243 = v705(p274, p275)

    if not p278() then
        return nil
    end

    local t145 = {
        source = p274,
        tokens = p275,
        checkpoint = p278,
        workspace = p276,
        annotations = v1237,
        signatures = v1238,
        sourceAnalysis = v1240,
        resolveVisibleDeclaration = p277,
        methodOwnerBoundaries = v1243,
        lines = v1241,
        lineStartOffsets = t144,
        sourcePrefixes = {},
        scopesByOffset = {},
        visibleDeclarations = {},
        parameterTypesByOffset = v1239,
        variableTypes = {},
        expressionTypes = {},
        expressionTokens = {}
    }

    if not v1194(t145, v1238) then
        return nil
    end

    local t146 = {}
    local t147 = {}
    local t148 = {}

    local function v1244(p279, p280) -- line: 5418
        -- upvalues: p274 (copy), p276 (copy), p278 (copy), t145 (copy), sliceByOffset (copy), v480 (ref)
        if not p278() then
            return nil
        end

        local v1247 = math.clamp(math.floor(p279), 0, #p274)
        local v1251 = tostring((math.clamp(math.floor(v1247), 0, #p274))) .. ":" .. p280
        local v1252 = t145.expressionTypes[v1251]

        if v1252 == nil then
            local v1255 = math.clamp(math.floor(v1247), 0, #t145.source)
            local v1256 = t145.sourcePrefixes[v1255]

            if v1256 == nil then
                v1256 = sliceByOffset(t145.source, 0, v1255)
                t145.sourcePrefixes[v1255] = v1256
            end

            local v1257 = v480(v1256, p280, 0, p274, p276, p274, t145, v1247)
            local expressionTypes = t145.expressionTypes

            if v1257 ~= nil then
                expressionTypes[v1251] = v1257
            else
                expressionTypes[v1251] = false
            end

            return v1257
        end

        return if v1252 ~= false then v1252 else nil
    end

    return {
        source = p274,
        tokens = p275,
        annotations = v1237,
        signatures = v1238,
        getVisibleDeclaration = function(p281, p282) -- getVisibleDeclaration | line: 5443
            -- upvalues: t145 (copy), v619 (copy)
            return (v619(t145, p281, p282))
        end,
        inferVariableType = function(p283, p284) -- inferVariableType | line: 5446
            -- upvalues: t145 (copy), inferScriptVariableResolvedTypeAtOffset (ref)
            local v1258 = inferScriptVariableResolvedTypeAtOffset(t145, p283, p284)

            if v1258 ~= nil then
                v1258 = v1258.typeName
            end

            return v1258
        end,
        resolveExpressionType = function(p285, p286) -- resolveExpressionType | line: 5453
            -- upvalues: v1244 (copy)
            local v1259 = v1244(p285, p286)

            if v1259 ~= nil then
                v1259 = v1259.typeName
            end

            return v1259
        end,
        getCallSignature = function(p287, p288) -- getCallSignature | line: 5460
            -- upvalues: p274 (copy), p278 (copy), v1238 (copy), t145 (copy), t146 (copy), v1244 (copy), v91 (ref), getScriptFunctionSignature (copy), v12 (copy), v131 (copy), v745 (copy), v728 (copy), v769 (copy)
            if not p278() then
                return nil
            end

            local v1263 = tostring((math.clamp(math.floor(p287), 0, #p274))) .. ":" .. p288
            local v1264 = t146[v1263]

            if v1264 == nil then
                local v1265 = v769(p288, p278)
                local v1266

                if v1265 ~= nil then
                    local v1268 = v1244(p287, v1265.receiverExpression)

                    if v1268 ~= nil then
                        local member = v1265.member
                        local v1269 = v728(t145.methodOwnerBoundaries, p287)

                        if v1269 == nil then
                            v1269 = false
                        end

                        local v1270

                        if v1268.customTable ~= nil then
                            v1270 = (if v1268.instance then v1268.customTable.instanceMembers else v1268.customTable.staticMembers)[member]

                            if v1270 == nil or not v745(v1270, p274, p274, v1269) then
                                v1270 = nil
                            end
                        end

                        if v1270 ~= nil then
                            v1270 = v1270.signature
                        end

                        local v1271

                        if v1270 ~= nil then
                            v1271 = v1270
                        else
                            local v1272 = v1268.typeName .. "." .. member
                            local instance = v1268.instance

                            if instance == nil then
                                instance = false
                            end

                            if instance then
                                v1271 = getScriptFunctionSignature(v1272, true)
                            else
                                local v1273 = v131(p274, nil, nil, v12)[v1272]

                                if v1273 == nil then
                                    v1273 = getScriptFunctionSignature(v1272)
                                end

                                v1271 = v1273
                            end
                        end

                        if v1265.separator ~= ":" or v1268.instance then
                            v1266 = v1271
                        elseif v1271 ~= nil then
                            v1266 = v91(v1271)
                        end
                    end
                else
                    local v1267 = string.gsub(p288, "^%s*(.-)%s*$", "%1")

                    if string.match(v1267, "^[%a_][%w_]*$") ~= nil then
                        v1266 = v1238[v1267]

                        if not v1266 then
                            v1266 = v131(p274, nil, nil, v12)[v1267]

                            if v1266 == nil then
                                v1266 = getScriptFunctionSignature(v1267)
                            end
                        end
                    end
                end

                t146[v1263] = v1266 ~= nil and v1266

                return v1266
            end

            return if v1264 ~= false then v1264 else nil
        end,
        getExpressionMembers = function(p289, p290) -- getExpressionMembers | line: 5488
            -- upvalues: p274 (copy), p278 (copy), t145 (copy), t147 (copy), v1244 (copy), hasScriptLanguageType (copy), v728 (copy), v748 (copy)
            if not p278() then
                return nil
            end

            local v1278 = tostring((math.clamp(math.floor(p289), 0, #p274))) .. ":" .. p290
            local v1279 = t147[v1278]

            if v1279 == nil then
                local v1280 = v1244(p289, p290)
                local t150

                if v1280 ~= nil and (v1280.customTable ~= nil or hasScriptLanguageType(v1280.typeName, v1280.instance)) then
                    t150 = {
                        typeName = v1280.typeName,
                        instance = v1280.instance
                    }

                    local instance = v1280.instance

                    if instance then
                        local customTable = v1280.customTable

                        if customTable ~= nil then
                            customTable = customTable.exact
                        end

                        instance = customTable
                    end

                    t150.exact = instance or nil

                    local v1281 = v728(t145.methodOwnerBoundaries, p289)

                    if v1281 == nil then
                        v1281 = false
                    end

                    t150.items = v748(v1280, p274, p274, v1281)
                end

                t147[v1278] = t150 ~= nil and t150

                return t150
            end

            return if v1279 ~= false then v1279 else nil
        end,
        getMemberAccessRestriction = function(p291, p292, p293) -- getMemberAccessRestriction | line: 5531
            -- upvalues: p274 (copy), p278 (copy), t145 (copy), t148 (copy), v1244 (copy), v745 (copy), v728 (copy)
            if not p278() then
                return nil
            end

            local v1286 = (tostring((math.clamp(math.floor(p291), 0, #p274))) .. ":" .. p292) .. ":" .. p293
            local v1287 = t148[v1286]

            if v1287 == nil then
                local v1288 = v1244(p291, p292)
                local v1289 = if (if v1288 == nil then v1288 else v1288.customTable) == nil then nil else (if v1288.instance then v1288.customTable.instanceMembers else v1288.customTable.staticMembers)[p293]
                local v1290 = (if v1289 == nil then v1289 else v1289.visibility) == nil
                local v1291

                if v1290 then
                    v1291 = v1290
                elseif v1289.visibility == "public" then
                    v1291 = true
                else
                    local v1292 = v728(t145.methodOwnerBoundaries, p291)

                    if v1292 == nil then
                        v1292 = false
                    end

                    v1291 = v745(v1289, p274, p274, v1292)
                end

                local t151 = if v1291 then nil else {
                    visibility = v1289.visibility,
                    declaringType = v1289.declaringType
                }

                t148[v1286] = t151 ~= nil and t151

                return t151
            end

            return if v1287 ~= false then v1287 else nil
        end
    }
end

local function createScriptTypeAnalysisContext(p294, p295, p296, p297) -- line: 5576
    -- upvalues: v12 (copy), v1236 (copy)
    return (v1236(p294, p295, p296, p297, v12))
end

local function createScriptTypeAnalysisContextCancellable(p298, p299, p300, p301, p302) -- line: 5579
    -- upvalues: v1236 (copy)
    return (v1236(p298, p299, p300, p301, p302))
end

local function v1294(p303, p304, p305) -- line: 5582
    -- upvalues: sliceByOffset (copy)
    if p304 < 0 or #p303 < p304 or #p303 == 0 then
        return nil
    end

    local v1295 = if p304 == #p303 then p304 - 1 else p304
    local v1296 = 0
    local v1297 = #p305 - 1

    while v1296 <= v1297 do
        local v1299 = math.floor((v1296 + v1297) / 2)
        local v1300 = p305[v1299 + 1]

        if v1295 < v1300.startOffset then
            v1297 = v1299 - 1
        else
            if not (v1300.endOffset <= v1295) then
                local text = v1300.text

                return if string.match(text, "^[%a_][%w_]*$") ~= nil and v1300.text == sliceByOffset(p303, v1300.startOffset, v1300.endOffset) then {
                    token = v1300,
                    index = v1299
                } else nil
            end

            v1296 = v1299 + 1
        end
    end

    return nil
end

local function v1301(p306, p307, p308, p309, p310) -- line: 5611
    -- upvalues: v91 (ref), v12 (copy), v128 (ref), v129 (ref), v131 (copy)
    local v1302 = p309 - 1
    local v1303 = false

    while true do
        if v1303 then
            v1302 -= 1
        else
            v1303 = true
        end

        if math.max(0, p309 - 32) <= v1302 then
            if p307[v1302 + 1].text == "function" then
                local v1305 = v128(p306, p307, v1302)

                if v1305 == nil or v1305.openOffset < p308.endOffset then
                    return nil
                end

                local v1306 = v129(p306, p307, v1302, v1305.openOffset)

                if v1306 == nil then
                    return nil
                end

                local v1307 = string.match(v1306.path, "([%a_][%w_]*)$")

                if v1307 == nil then
                    return nil
                end

                local v1308 = v1306.startOffset + #v1306.path - #v1307

                if p308.startOffset ~= v1308 or p308.endOffset ~= v1308 + #v1307 then
                    return nil
                end

                local v1309 = string.gsub(v1306.path, ":", ".")
                local v1310 = (p310 or v131(p306, nil, nil, v12))[v1309]

                if v1310 == nil then
                    return nil
                end

                if string.find(v1306.path, ":", 1, true) ~= nil then
                    local parameters

                    if v1310 ~= nil then
                        parameters = v1310.parameters

                        if parameters ~= nil then
                            parameters = parameters[1]

                            if parameters ~= nil then
                                parameters = parameters.name
                            end
                        end
                    else
                        parameters = v1310
                    end

                    local v1311

                    if parameters == "self" then
                        v1311 = v91(v1310)
                    end

                    v1310 = v1311 or v1310
                end

                local v1313 = string.find(v1306.path, ".", 1, true) ~= nil or string.find(v1306.path, ":", 1, true) ~= nil

                return {
                    startOffset = p308.startOffset,
                    endOffset = p308.endOffset,
                    label = p308.text,
                    kind = v1313 and "Method" or "Function",
                    symbolPath = v1309,
                    signature = v1310
                }
            end

            continue
        end

        break
    end

    return nil
end

local function v1314(p311, p312, p313, p314) -- line: 5662
    -- upvalues: sliceByOffset (copy), getScriptAnnotationAnalysis (copy)
    local blocks = (p314 or getScriptAnnotationAnalysis(p311)).blocks
    local v1315 = #blocks - 1
    local v1316 = false
    local v1317

    while true do
        if v1316 then
            v1315 -= 1
        else
            v1316 = true
        end

        if not (v1315 >= 0) then
            return nil
        end

        v1317 = blocks[v1315 + 1]

        if v1317.typeName == nil and v1317.class == nil and v1317.alias == nil and v1317.enum == nil then
            continue
        end

        if v1317.targetStartOffset ~= nil and v1317.targetEndOffset ~= nil and not (p313 <= v1317.targetStartOffset) then
            local v1318 = sliceByOffset(p311, v1317.targetStartOffset, v1317.targetEndOffset)
            local v1319 = string.gsub(v1318, "^(%s*)const(%s+[%a_])", "%1local%2")

            if string.match(v1319, "^local%s+([%a_][%w_]*)") == p312 then
                break
            end
        end
    end

    return v1317
end

local function v1320(p315) -- line: 5692
    local v1321 = if p315 == nil then p315 else p315.class

    if v1321 ~= nil then
        return {
            kind = "class",
            name = v1321.name,
            parentName = v1321.parentName,
            parentNames = v1321.parentNames,
            exact = v1321.exact,
            genericParameters = v1321.genericParameters,
            fields = v1321.fields,
            indexFields = v1321.indexFields,
            operators = v1321.operators
        }
    end

    local v1322 = if p315 == nil then p315 else p315.alias

    if v1322 ~= nil then
        return {
            kind = "alias",
            name = v1322.name,
            typeName = v1322.typeName,
            values = v1322.values
        }
    end

    local v1323 = if p315 == nil then p315 else p315.enum

    return if v1323 ~= nil then {
        kind = "enum",
        name = v1323.name,
        useKeys = v1323.useKeys,
        members = v1323.members
    } else nil
end

local function v1324(p316, p317, p318, p319) -- line: 5736
    -- upvalues: getScriptAnnotationAnalysis (copy), parseScriptAnnotationTypeApplication (copy), splitScriptAnnotationTypeTopLevel (copy), v324 (ref)
    if p317 == nil then
        return nil
    end

    local t153 = {}
    local t154 = {}

    local function v1325(p320) -- line: 5742
        -- upvalues: t153 (copy), t154 (copy), parseScriptAnnotationTypeApplication (copy)
        local v1326 = string.gsub(p320, "^%s*(.-)%s*$", "%1")

        if string.sub(v1326, -1) == "?" then
            local v1327 = string.sub(v1326, 1, -2)

            v1326 = string.gsub(v1327, "^%s*(.-)%s*$", "%1")
        end

        if v1326 == "" or v1326 == "nil" or t154[v1326] ~= nil then
            return nil
        end

        t154[v1326] = true
        table.insert(t153, v1326)

        local v1328 = parseScriptAnnotationTypeApplication(v1326)

        if v1328 ~= nil then
            v1328 = v1328.name
        end

        if v1328 ~= nil and t154[v1328] == nil then
            t154[v1328] = true
            table.insert(t153, v1328)
        end
    end

    v1325(p317)

    for _, v1329 in splitScriptAnnotationTypeTopLevel(p317, "|") do
        v1325(v1329)
    end

    if p319 == nil then
        local v1330 = v324(p317, p316, p318)

        if v1330 ~= nil then
            v1325(v1330)
        end
    end

    local function v1331(p321, p322) -- line: 5779
        -- upvalues: t153 (copy), getScriptAnnotationAnalysis (copy)
        p322 = p322 or getScriptAnnotationAnalysis(p321)

        for _, v1333 in t153 do
            local v1334 = p322.classes[v1333]

            if v1334 ~= nil then
                local v1335

                for v1336, v1337 in p322.blocks do
                    local _ = v1336 - 1
                    local class = v1337.class

                    if class ~= nil then
                        class = class.name
                    end

                    if class == v1333 == true then
                        v1335 = v1337
                        break
                    end

                    v1335 = nil
                end

                local t155 = {
                    annotation = {
                        kind = "class",
                        name = v1334.name,
                        parentName = v1334.parentName,
                        parentNames = v1334.parentNames,
                        exact = v1334.exact,
                        genericParameters = v1334.genericParameters,
                        fields = v1334.fields,
                        indexFields = v1334.indexFields,
                        operators = v1334.operators
                    }
                }
                local description = v1334.description

                if description == nil then
                    description = if v1335 ~= nil then v1335.description else v1335
                end

                t155.description = description
                t155.deprecated = if v1335 ~= nil then v1335.deprecated else v1335

                return t155
            end

            local v1338 = p322.aliases[v1333]

            if v1338 ~= nil then
                local v1339

                for v1340, v1341 in p322.blocks do
                    local _ = v1340 - 1
                    local alias = v1341.alias

                    if alias ~= nil then
                        alias = alias.name
                    end

                    if alias == v1333 == true then
                        v1339 = v1341
                        break
                    end

                    v1339 = nil
                end

                local t156 = {
                    annotation = {
                        kind = "alias",
                        name = v1338.name,
                        typeName = v1338.typeName,
                        values = v1338.values
                    }
                }
                local description = v1338.description

                if description == nil then
                    description = if v1339 ~= nil then v1339.description else v1339
                end

                t156.description = description
                t156.deprecated = if v1339 ~= nil then v1339.deprecated else v1339

                return t156
            end

            local v1342 = p322.enums[v1333]

            if v1342 ~= nil then
                local v1343

                for v1344, v1345 in p322.blocks do
                    local _ = v1344 - 1
                    local enum = v1345.enum

                    if enum ~= nil then
                        enum = enum.name
                    end

                    if enum == v1333 == true then
                        v1343 = v1345
                        break
                    end

                    v1343 = nil
                end

                local t157 = {
                    annotation = {
                        kind = "enum",
                        name = v1342.name,
                        useKeys = v1342.useKeys,
                        members = v1342.members
                    }
                }
                local description = v1342.description

                if description == nil then
                    description = if v1343 ~= nil then v1343.description else v1343
                end

                t157.description = description
                t157.deprecated = if v1343 ~= nil then v1343.deprecated else v1343

                return t157
            end
        end

        return nil
    end

    local v1346 = v1331(p316, p319)

    if v1346 ~= nil or p318 == nil then
        return v1346
    end

    for _, v1347 in p318.scripts do
        local v1348 = v1331(v1347)

        if v1348 ~= nil then
            return v1348
        end
    end

    return nil
end

local function v1349(p323) -- line: 5941
    if p323 == nil then
        return nil
    end

    if p323.kind == "class" then
        local genericParameters = p323.genericParameters

        if genericParameters ~= nil then
            genericParameters = #genericParameters == 0
        end

        local v1350

        if genericParameters == false then
            local genericParameters = p323.genericParameters

            local function v1351(p324) -- line: 5953
                return p324.name
            end

            local v1352 = table.create(#genericParameters)

            for v1353, v1354 in genericParameters do
                local _ = v1353 - 1

                v1352[v1353] = v1354.name
            end

            v1350 = "<" .. table.concat(v1352, ", ") .. ">"
        else
            v1350 = ""
        end

        local parentNames = p323.parentNames

        if not parentNames then
            if p323.parentName ~= nil then
                parentNames = { p323.parentName }
            else
                parentNames = {}
            end
        end

        return "class " .. (if p323.exact == true then "(exact) " else "") .. p323.name .. v1350 .. (if #parentNames == 0 then "" else ": " .. table.concat(parentNames, ", "))
    end

    if p323.kind == "enum" then
        return "enum " .. (if p323.useKeys == true then "(key) " else "") .. p323.name
    end

    local values = p323.values

    local function v1355(p325) -- line: 5974
        if type(p325.value) == "string" then
            return "\"" .. p325.value .. "\""
        end

        return (tostring(p325.value))
    end

    local v1356 = table.create(#values)

    for v1357, v1358 in values do
        local _ = v1357 - 1

        if type(v1358.value) == "string" then
            v1356[v1357] = "\"" .. v1358.value .. "\""
        else
            v1356[v1357] = tostring(v1358.value)
        end
    end

    local v1359 = table.concat(v1356, " | ")
    local typeName = p323.typeName

    if typeName ~= nil then
        v1359 = typeName
    elseif v1359 == "" then
        v1359 = "unknown"
    end

    return "type " .. p323.name .. " = " .. v1359
end

local function v1360(p326, p327) -- line: 5992
    local v1361 = string.find(p326, "\n", p327.endOffset + 1, true)

    if v1361 == nil then
        return #p326
    end

    return v1361 - 1
end

local function v1362(p328, p329, p330) -- line: 5996
    if p330 == nil then
        return {
            offset = p329.startOffset
        }
    end

    local v1363 = p330.getVisibleDeclaration(p329.endOffset, p329.text)

    if v1363 ~= nil then
        v1363 = v1363.startOffset
    end

    local v1364

    if v1363 == p329.startOffset then
        local v1365 = string.find(p328, "\n", p329.endOffset + 1, true)

        v1364 = if v1365 ~= nil then v1365 - 1 else #p328
    else
        v1364 = p329.startOffset
    end

    return {
        offset = v1364,
        declaration = p330.getVisibleDeclaration(v1364, p329.text)
    }
end

local function getScriptHoverContext(p331, p332, p333, p334, p335) -- line: 6015
    -- upvalues: getScriptFunctionSignature (copy), getScriptLanguageMember (copy), getScriptLanguageCompletions (copy), sliceByOffset (copy), getScriptAnnotationAnalysis (copy), getScriptAnnotationBlockAtOffset (copy), v12 (copy), v131 (copy), v178 (ref), v324 (ref), v480 (ref), getCustomTableForType (copy), v745 (copy), v748 (copy), v826 (ref), v1294 (copy), v1301 (copy), v1314 (copy), v1320 (copy), v1324 (copy), v1349 (copy), v1362 (copy)
    local v1366 = v1294(p331, p332, p333)

    if v1366 == nil then
        return nil
    end

    local v1367 = if (if p335 == nil then p335 else p335.source) == p331 then p335 else nil

    if #p331 > 8000 and v1367 == nil then
        return nil
    end

    local token, index = v1366.token, v1366.index

    v1366 = if v1367 ~= nil then v1367.signatures else v1367

    local v1368 = v1301(p331, p333, token, index, v1366)

    if v1368 ~= nil then
        return v1368
    end

    v1368 = {
        startOffset = token.startOffset,
        endOffset = token.endOffset,
        label = token.text
    }

    local v1369 = v1362(p331, token, v1367)

    v1366 = if v1367 ~= nil then v1367.annotations else v1367

    if v1366 == nil then
        v1366 = getScriptAnnotationAnalysis(p331)
    end

    local v1370 = getScriptAnnotationBlockAtOffset(v1366, token.startOffset)
    local v1371 = if v1370 == nil then v1370 else v1370.targetStartOffset
    local v1372, class, v1373

    if v1371 ~= nil and v1370.targetEndOffset ~= nil then
        v1372 = sliceByOffset(p331, v1370.targetStartOffset, v1370.targetEndOffset)

        local v1374 = string.gsub(v1372, "^(%s*)const(%s+[%a_])", "%1local%2")

        if string.match(v1374, "^local%s+([%a_][%w_]*)") == token.text then
            class = v1370.class

            if class ~= nil then
                class = class.name
            end

            v1373 = false
        else
            v1373 = true
        end
    else
        v1373 = true
    end

    local v1375, v1376, alias, v1377, v1378, v1379, class2, alias2, enum

    if not v1373 then
        if class ~= nil then
            v1375 = class
        else
            local alias = v1370.alias

            if alias ~= nil then
                alias = alias.name
            end

            if alias ~= nil then
                v1375 = alias
            else
                local enum = v1370.enum

                if enum ~= nil then
                    enum = enum.name
                end

                v1375 = if enum ~= nil then enum else v1370.typeName
            end
        end

        if v1375 ~= nil then
            local v1380 = if v1367 == nil then v1367 else v1367.inferVariableType(v1369.offset, token.text)
            local v1381

            if v1380 ~= nil then
                alias2 = v1380
            else
                if v1367 == nil then
                    v1381 = v324(v1375, p331, p334)
                end

                alias2 = if v1381 ~= nil then v1381 else v1375
            end

            v1381 = v1320(v1370)
            v1379 = v1324(p331, v1375, p334, v1366)
            v1378 = if v1381 ~= nil then v1381 elseif v1379 ~= nil then v1379.annotation else v1379
            v1376 = {}

            for v1382, v1383 in v1368 do
                v1376[v1382] = v1383
            end

            v1376.kind = "Variable"
            v1376.symbolPath = token.text
            v1376.typeName = alias2
            v1376.declarationText = v1349(v1381)
            v1376.annotation = v1378

            local v1384 = v1370.typeDescription

            if v1384 ~= nil then
                v1377 = v1384
            else
                local class = v1370.class

                if class ~= nil then
                    class = class.description
                end

                if class ~= nil then
                    v1377 = class
                else
                    alias = v1370.alias

                    if alias ~= nil then
                        alias = alias.description
                    end

                    if alias ~= nil then
                        v1377 = alias
                    else
                        class2 = v1370.enum

                        if class2 ~= nil then
                            class2 = class2.description
                        end

                        if class2 ~= nil then
                            v1377 = class2
                        else
                            v1384 = v1370.description

                            if v1384 ~= nil then
                                v1377 = v1384
                            else
                                enum = if v1379 ~= nil then v1379.description else v1379
                                v1377 = enum
                            end
                        end
                    end
                end
            end

            v1376.description = v1377
            v1377 = v1370.deprecated

            if v1377 ~= nil then
                v1376.deprecated = v1377
            elseif v1379 ~= nil then
                v1376.deprecated = v1379.deprecated
            else
                v1376.deprecated = v1379
            end

            return v1376
        end
    end

    local v1385, v1386

    if token.startOffset > 0 then
        v1385 = sliceByOffset(p331, token.startOffset - 1, token.startOffset)
        v1386 = v1385 ~= "." and v1385 ~= ":"
    else
        v1386 = true
    end

    local v1387, v1388, v1389, v1390, v1391, v1392

    if not v1386 then
        v1372 = v178(p331, token.startOffset - 1)

        if v1372 == nil then
            return nil
        end

        local v1393, v1394

        if v1367 == nil then
            v1372 = v480(sliceByOffset(p331, 0, v1372.startOffset), v1372.expression, 0, p331, p334, p331)

            if v1372 == nil or v1385 == ":" and not v1372.instance then
                return nil
            end

            v1370 = v1372.typeName
            v1375 = v1372.instance
            enum = v1370 .. "." .. token.text
            alias2 = sliceByOffset(p331, 0, token.startOffset)
            v1378 = token.text
            v1377 = if alias2 ~= nil then alias2 else p331

            local v1395

            if v1372.customTable ~= nil then
                v1394 = if v1372.instance then v1372.customTable.instanceMembers else v1372.customTable.staticMembers
                v1395 = v1394[v1378]

                if v1395 == nil or not v745(v1395, p331, v1377, nil) then
                    v1395 = nil
                end
            end

            v1377 = token.text
            v1394 = if alias2 ~= nil then alias2 else p331

            if v1394 == nil then
                v1394 = p331
            end

            local v1396

            if v1372.customTable ~= nil then
                v1396 = (if v1372.instance then v1372.customTable.instanceMembers else v1372.customTable.staticMembers)[v1377]

                if v1396 == nil or not v745(v1396, p331, v1394, nil) then
                    v1396 = nil
                end
            end

            if v1396 ~= nil then
                v1396 = v1396.signature
            end

            if v1396 ~= nil then
                v1387 = v1396
            else
                v1393 = v1372.typeName .. "." .. v1377

                local instance = v1372.instance

                if instance == nil then
                    instance = false
                end

                if instance then
                    v1387 = getScriptFunctionSignature(v1393, true)
                else
                    local v1397 = v131(p331, nil, nil, v12)[v1393]

                    if v1397 == nil then
                        v1397 = getScriptFunctionSignature(v1393)
                    end

                    v1387 = v1397
                end
            end

            v1377 = if v1395 ~= nil then nil else getScriptLanguageMember(v1370, token.text, v1375)
            v1394 = v748(v1372, p331, alias2)
            v1372 = false

            for v1398, v1399 in v1394 do
                local _ = v1398 - 1

                if v1399.label == token.text then
                    v1372 = true
                    break
                end

                v1372 = false
            end

            if v1387 == nil and not v1372 then
                return nil
            end

            alias2 = {}

            for v1400, v1401 in v1368 do
                alias2[v1400] = v1401
            end

            v1375 = if v1395 ~= nil then v1395.completion.kind else v1395

            if v1375 ~= nil then
                alias2.kind = v1375
            else
                v1388 = if v1377 ~= nil then v1377.kind else v1377

                if v1388 ~= nil then
                    alias2.kind = v1388
                else
                    alias2.kind = "Method"
                end
            end

            alias2.symbolPath = enum
            v1391 = if v1395 ~= nil then v1395.typeName else v1395

            if v1391 ~= nil then
                alias2.typeName = v1391
            elseif v1377 ~= nil then
                alias2.typeName = v1377.type
            else
                alias2.typeName = v1377
            end

            alias2.signature = v1387
            v1372 = if v1395 ~= nil then v1395.completion.description else v1395

            if v1372 ~= nil then
                alias2.description = v1372
            elseif v1377 ~= nil then
                alias2.description = v1377.description
            else
                alias2.description = v1377
            end

            if v1395 ~= nil then
                v1395 = v1395.completion.deprecated
            end

            if v1395 ~= nil then
                alias2.deprecated = v1395
            elseif v1387 ~= nil then
                alias2.deprecated = v1387.deprecated
            else
                alias2.deprecated = v1387
            end

            return alias2
        end

        v1389 = v1367.getExpressionMembers(v1372.startOffset, v1372.expression)

        if v1389 == nil or v1385 == ":" and not v1389.instance then
            return nil
        end

        enum = nil

        for v1402, v1403 in v1389.items do
            v1393 = v1402 - 1

            if v1403.label == token.text == true then
                enum = v1403
                break
            end

            enum = nil
        end

        v1390 = v1372.expression .. v1385 .. token.text
        v1379 = v1367.getCallSignature(v1372.startOffset, v1390)

        if enum == nil and v1379 == nil then
            return nil
        end

        v1392 = {}

        for v1404, v1405 in v1368 do
            v1392[v1404] = v1405
        end

        v1376 = if enum ~= nil then enum.kind else enum

        if v1376 == "Value" then
            v1394 = "Variable"
        else
            v1394 = if enum ~= nil then enum.kind else enum

            if v1394 == nil then
                v1394 = "Method"
            end
        end

        v1392.kind = v1394
        v1392.symbolPath = v1389.typeName .. "." .. token.text
        v1392.typeName = v1367.resolveExpressionType(v1372.startOffset, v1390)
        v1392.signature = v1379

        if enum ~= nil then
            v1392.description = enum.description
        else
            v1392.description = enum
        end

        if enum ~= nil then
            enum = enum.deprecated
        end

        if enum ~= nil then
            v1392.deprecated = enum
        elseif v1379 ~= nil then
            v1392.deprecated = v1379.deprecated
        else
            v1392.deprecated = v1379
        end

        return v1392
    end

    v1372 = if v1367 ~= nil then v1367.inferVariableType(v1369.offset, token.text) else v1367

    if v1372 ~= nil then
        v1388 = v1372
    else
        if v1367 ~= nil then
            v1378 = nil
        else
            v1391 = sliceByOffset(p331, 0, token.startOffset)
            alias = token.text
            v1390 = 0
            v1378 = v826(v1391, alias, v1390, p334)

            if v1378 ~= nil then
                v1378 = v1378.typeName
            end
        end

        if v1378 ~= nil then
            v1388 = v1378
        else
            v1389 = v1369.declaration

            if v1389 ~= nil then
                v1389 = v1389.typeName
            end

            v1388 = if v1389 ~= nil then v1389 elseif v1369.declaration ~= nil then "any" else nil
        end
    end

    if v1388 == nil then
        index = if v1367 ~= nil then v1367.signatures[token.text] else v1367

        if index == nil then
            if v1367 ~= nil then
                index = getScriptFunctionSignature(token.text)
            else
                enum = token.text
                index = v131(p331, nil, nil, v12)[enum]

                if index == nil then
                    index = getScriptFunctionSignature(enum)
                end
            end
        end

        if index == nil then
            v1379 = nil

            for v1406, v1407 in (getScriptLanguageCompletions()) do
                v1387 = v1406 - 1

                if v1407.label == token.text == true then
                    v1379 = v1407
                    break
                end

                v1379 = nil
            end

            if v1379 == nil then
                return nil
            end

            v1392 = {}

            for v1408, v1409 in v1368 do
                v1392[v1408] = v1409
            end

            v1392.kind = v1379.kind
            v1392.symbolPath = token.text

            return v1392
        end

        local t158 = {}

        for v1410, v1411 in v1368 do
            t158[v1410] = v1411
        end

        t158.kind = "Function"
        t158.symbolPath = token.text
        t158.signature = index

        return t158
    end

    v1375 = if v1367 ~= nil then nil else getCustomTableForType(p331, v1388, p334)
    v1391 = v1314(p331, token.text, token.startOffset, v1366)
    alias = if v1391 ~= nil then v1391.typeName else v1391

    if alias ~= nil then
        v1392 = alias
    else
        if v1391 ~= nil then
            class2 = v1391.class

            if class2 ~= nil then
                class2 = class2.name
            end
        else
            class2 = v1391
        end

        if class2 ~= nil then
            v1392 = class2
        else
            if v1391 ~= nil then
                alias2 = v1391.alias

                if alias2 ~= nil then
                    alias2 = alias2.name
                end
            else
                alias2 = v1391
            end

            if alias2 ~= nil then
                v1392 = alias2
            else
                if v1391 ~= nil then
                    enum = v1391.enum

                    if enum ~= nil then
                        enum = enum.name
                    end
                else
                    enum = v1391
                end

                v1392 = if enum ~= nil then enum else v1388
            end
        end
    end

    v1377 = v1320(v1391)

    local v1412 = v1324(p331, v1392, p334, v1366)

    v1378 = {}

    for v1413, v1414 in v1368 do
        v1378[v1413] = v1414
    end

    v1378.kind = "Variable"
    v1378.symbolPath = token.text
    v1378.typeName = v1388

    if v1377 ~= nil then
        v1378.annotation = v1377
    elseif v1412 ~= nil then
        v1378.annotation = v1412.annotation
    else
        v1378.annotation = v1412
    end

    local v1415 = if v1391 == nil then v1391 else v1391.typeDescription

    if v1415 ~= nil then
        v1378.description = v1415
    else
        local class

        if v1391 ~= nil then
            class = v1391.class

            if class ~= nil then
                class = class.description
            end
        else
            class = v1391
        end

        if class ~= nil then
            v1378.description = class
        else
            local alias

            if v1391 ~= nil then
                alias = v1391.alias

                if alias ~= nil then
                    alias = alias.description
                end
            else
                alias = v1391
            end

            if alias ~= nil then
                v1378.description = alias
            else
                local enum

                if v1391 ~= nil then
                    enum = v1391.enum

                    if enum ~= nil then
                        enum = enum.description
                    end
                else
                    enum = v1391
                end

                if enum ~= nil then
                    v1378.description = enum
                else
                    local v1416 = if v1391 == nil then v1391 else v1391.description

                    if v1416 ~= nil then
                        v1378.description = v1416
                    else
                        local v1417 = if v1412 == nil then v1412 else v1412.description

                        if v1417 ~= nil then
                            v1378.description = v1417
                        elseif v1375 ~= nil then
                            v1378.description = v1375.description
                        else
                            v1378.description = v1375
                        end
                    end
                end
            end
        end
    end

    if v1391 ~= nil then
        v1391 = v1391.deprecated
    end

    if v1391 ~= nil then
        v1378.deprecated = v1391
    else
        local v1418 = if v1412 == nil then v1412 else v1412.deprecated

        if v1418 ~= nil then
            v1378.deprecated = v1418
        elseif v1375 ~= nil then
            v1378.deprecated = v1375.deprecated
        else
            v1378.deprecated = v1375
        end
    end

    return v1378
end

local function v1419(p336, p337) -- line: 6556
    local v1420 = 0
    local v1421 = #p336 - 1
    local v1422

    while true do
        if not (v1420 <= v1421) then
            return nil
        end

        local v1424 = math.floor((v1420 + v1421) / 2)

        v1422 = p336[v1424 + 1]

        local v1425, v1426

        if p337 < v1422.startOffset then
            v1425 = v1420
            v1426 = v1424 - 1
        elseif v1422.endOffset <= p337 then
            v1426 = v1421
            v1425 = v1424 + 1
        else
            break
        end

        v1421 = v1426
        v1420 = v1425
    end

    return v1422
end

local function v1427(p338, p339, p340) -- line: 6572
    -- upvalues: sliceByOffset (copy), v1419 (copy)
    local v1428 = if p339 < #p338 then v1419(p340, p339) else nil

    if (if v1428 == nil then v1428 else v1428.startOffset) == p339 then
        v1428 = nil
    end

    local v1429 = (if v1428 == nil then v1428 else v1428.type) == "string"

    if not v1429 then
        v1429 = (if v1428 == nil then v1428 else v1428.type) == "comment"
    end

    if not v1429 and not (p339 <= 0) then
        local v1430 = v1419(p340, p339 - 1)

        if (if v1430 == nil then v1430 else v1430.endOffset) == p339 then
            if v1430.type == "comment" then
                if sliceByOffset(p338, p339 - 1, p339) == "\n" then
                    return v1428
                end

                return v1430
            end

            if v1430.type == "string" then
                local v1431 = sliceByOffset(p338, v1430.startOffset, v1430.startOffset + 1)
                local v1432 = sliceByOffset(p338, v1430.endOffset - 1, v1430.endOffset)

                if (v1431 == "\"" or v1431 == "'") and v1432 ~= v1431 then
                    return v1430
                end
            end
        end
    end

    return v1428
end

local function v1433(p341, p342) -- line: 6617
    -- upvalues: sliceByOffset (copy), SCRIPT_LUACATS_TAGS (copy)
    local v1434 = sliceByOffset(p341, 0, p342)
    local v1435 = string.match(v1434, "[^\n]*$")

    if v1435 == nil then
        v1435 = ""
    end

    local v1436 = string.match(v1435, "^%s*%-%-%-@([%a_]*)$")

    if v1436 == nil then
        return nil
    end

    local v1437 = string.lower(v1436)
    local t159 = {}
    local n46 = 0

    for v1438, v1439 in SCRIPT_LUACATS_TAGS do
        local _ = v1438 - 1

        if (v1439.name ~= v1436 and string.sub(v1439.name, 1, #v1437) == v1437) == true then
            n46 += 1
            t159[n46] = v1439
        end
    end

    local function v1442(p343) -- line: 6642
        return {
            kind = "Keyword",
            label = p343.name,
            description = p343.syntax .. "\n" .. p343.description .. (if p343.support == "semantic" then "" elseif p343.support == "deprecated" then "\nLegacy LuaCATS tag." else "\nRecognized for LuaCATS compatibility; it does not change in-game analysis.")
        }
    end

    local v1443 = table.create(#t159)

    for v1444, v1445 in t159 do
        local _ = v1444 - 1

        v1443[v1444] = {
            kind = "Keyword",
            label = v1445.name,
            description = v1445.syntax .. "\n" .. v1445.description .. (if v1445.support == "semantic" then "" elseif v1445.support == "deprecated" then "\nLegacy LuaCATS tag." else "\nRecognized for LuaCATS compatibility; it does not change in-game analysis.")
        }
    end

    return if #v1443 ~= 0 then {
        replaceStartOffset = p342 - #v1436,
        replaceEndOffset = p342,
        items = v1443
    } else nil
end

local function v1446(p344, p345, p346, p347, p348, p349) -- line: 6662
    -- upvalues: getScriptEnumValues (copy), sliceByOffset (copy), splitScriptAnnotationTypeTopLevel (copy), getScriptSignatureContext (copy), v581 (copy)
    local v1447 = sliceByOffset(p344, p347.startOffset, p347.startOffset + 1)

    if v1447 ~= "\"" and v1447 ~= "'" then
        return nil
    end

    local v1448 = sliceByOffset(p344, p347.endOffset - 1, p347.endOffset)
    local v1449 = p347.startOffset + 1
    local v1450 = if v1448 == v1447 then p347.endOffset - 1 else p347.endOffset

    if p345 < v1449 or v1450 < p345 then
        return nil
    end

    local v1451 = sliceByOffset(p344, v1449, p345)
    local v1452, v1453, v1454

    if #v1451 < 1 then
        v1454 = true
    elseif string.find(v1451, "\\", 1, true) ~= nil then
        v1454 = true
    else
        v1452 = getScriptSignatureContext(p344, p345, p346, p348, p349)
        v1453 = if v1452 ~= nil then v1452.parameters else v1452
        v1454 = false
    end

    if v1454 or v1452 == nil or v1453 == nil or #v1453 == 0 then
        return nil
    end

    local v1455 = v1453[v1452.activeParameter + 1]

    if not v1455 then
        v1455 = if v1452.variadic then v1453[#v1453 - 1 + 1] else nil
    end

    if v1455 == nil then
        return nil
    end

    local v1456 = string.lower(v1451)
    local t162 = {}

    for _, v1457 in splitScriptAnnotationTypeTopLevel(v1455.type, "|") do
        local v1458 = string.gsub(string.gsub(v1457, "^%s*(.-)%s*$", "%1"), "%?$", "")
        local v1459 = getScriptEnumValues(v1458) or v581(p344, v1458, p348)

        if v1459 ~= nil then
            for v1460 in v1459 do
                if type(v1460) == "string" and t162[v1460] == nil and string.sub(string.lower(v1460), 1, #v1456) == v1456 then
                    t162[v1460] = true
                end
            end
        end
    end

    if next(t162) == nil then
        return nil
    end

    local t163 = {}

    for v1463 in t162 do
        table.insert(t163, v1463)
    end

    local function v1464(p350, p351) -- line: 6715
        return string.lower(p350) < string.lower(p351)
    end

    table.sort(t163, v1464)

    local t164 = {}
    local n47 = 0

    for v1465, v1466 in t163 do
        local _ = v1465 - 1

        if v1466 ~= v1451 == true then
            n47 += 1
            t164[n47] = v1466
        end
    end

    local function v1467(_, p353) -- line: 6732
        return p353 < 200
    end

    local t165 = {}
    local n48 = 0

    for v1468, v1469 in t164 do
        if v1468 - 1 < 200 == true then
            n48 += 1
            t165[n48] = v1469
        end
    end

    local function v1470(p354) -- line: 6745
        return {
            kind = "Value",
            label = p354
        }
    end

    local v1471 = table.create(#t165)

    for v1472, v1473 in t165 do
        local _ = v1472 - 1

        v1471[v1472] = {
            kind = "Value",
            label = v1473
        }
    end

    return if #v1471 ~= 0 then {
        replaceStartOffset = v1449,
        replaceEndOffset = v1450,
        items = v1471
    } else nil
end

return {
    getScriptDefinedFunctionSignatures = getScriptDefinedFunctionSignatures,
    getScriptSignatureContext = getScriptSignatureContext,
    getScriptRequiredScriptNames = getScriptRequiredScriptNames,
    getScriptWorkspaceDependencyNames = getScriptWorkspaceDependencyNames,
    didScriptWorkspaceDependenciesChange = didScriptWorkspaceDependenciesChange,
    createScriptTypeAnalysisContext = createScriptTypeAnalysisContext,
    createScriptTypeAnalysisContextCancellable = createScriptTypeAnalysisContextCancellable,
    getScriptHoverContext = getScriptHoverContext,
    getScriptCompletionContext = function(p355, p356, p357, p358, p359) -- getScriptCompletionContext | line: 6767
        -- upvalues: getScriptFunctionSignature (copy), getScriptLanguageCompletions (copy), sliceByOffset (copy), v12 (copy), v131 (copy), v178 (ref), v480 (ref), v564 (copy), v745 (copy), v748 (copy), v1427 (copy), v1433 (copy), v1446 (copy)
        local v1474 = if (if p359 == nil then p359 else p359.source) == p355 then p359 else nil
        local v1475 = v1474 == nil and #p355 > 16384
        local v1477 = math.clamp(p356, 0, #p355)

        if p357 ~= nil then
            local v1478 = v1427(p355, v1477, p357)

            if (if v1478 == nil then v1478 else v1478.type) == "comment" then
                return (v1433(p355, v1477))
            end

            if (if v1478 == nil then v1478 else v1478.type) == "string" then
                return (v1446(p355, v1477, p357, v1478, p358, v1474))
            end
        end

        local v1480 = string.byte(p355, v1477 + 1)

        if v1480 ~= nil and (v1480 >= 48 and v1480 <= 57 or v1480 >= 65 and v1480 <= 90 or v1480 == 95 or v1480 >= 97 and v1480 <= 122) then
            return nil
        end

        local v1481 = v1477

        while v1481 > 0 do
            local v1482 = string.byte(p355, v1481)

            if v1482 ~= nil and (v1482 >= 48 and v1482 <= 57 or v1482 >= 65 and v1482 <= 90 or v1482 == 95 or v1482 >= 97 and v1482 <= 122) then
                v1481 -= 1
                continue
            end

            break
        end

        local v1483 = sliceByOffset(p355, v1481, v1477)
        local v1484, v1485, v1486, v1487, v1488

        if v1481 > 0 then
            v1486 = sliceByOffset(p355, v1481 - 1, v1481)

            if v1486 == "." or v1486 == ":" then
                v1488 = v1486
                v1485 = v1486

                local v1489 = v178(p355, v1481 - 1)

                v1484 = v1489
                v1487 = v1489
            end
        end

        if v1487 == nil and (#v1483 < 2 or p357 == nil) then
            return nil
        end

        local v1490 = string.lower(v1483)
        local t166 = {}
        local t167 = {}
        local v1491 = if v1487 == nil then nil elseif v1474 == nil then v1474 else v1474.getExpressionMembers(v1487.startOffset, v1487.expression)
        local v1492 = if v1487 ~= nil and v1474 == nil and not v1475 then v480(sliceByOffset(p355, 0, v1487.startOffset), v1487.expression, 0, p355, p358, p355) else nil

        if v1487 ~= nil and (v1474 ~= nil and v1491 == nil or v1474 == nil and (v1475 or v1492 == nil)) then
            return nil
        end

        local v1493 = if v1491 == nil then v1491 else v1491.typeName
        local v1494 = if v1493 ~= nil then v1493 elseif v1492 == nil then v1492 else v1492.typeName
        local v1495 = if v1491 == nil then v1491 else v1491.instance
        local v1496

        if v1495 ~= nil then
            v1496 = v1495
        else
            local v1497 = if v1492 == nil then v1492 else v1492.instance

            v1496 = v1497 ~= nil and v1497
        end

        if v1494 ~= nil and v1488 == ":" and not v1496 then
            return nil
        end

        local function v1498(p360) -- line: 6859
            -- upvalues: p355 (copy), v1474 (copy), v1477 (copy), v1481 (ref), v1483 (copy), v1484 (ref), v1485 (ref), v1490 (copy), t166 (copy), t167 (copy), v1494 (copy), v1496 (ref), v1475 (copy), v1492 (copy), getScriptFunctionSignature (copy), sliceByOffset (copy), v12 (copy), v131 (copy), v745 (copy)
            if v1496 and v1485 == ":" and p360.kind ~= "Method" or t167[p360.label] ~= nil then
                return nil
            end

            local v1499 = v1483 == ""
            local v1500 = if not v1499 then string.sub(string.lower(p360.label), 1, #v1490) == v1490 else nil

            if not (v1499 or v1500) then
                return nil
            end

            local v1503 = if v1494 == nil then p360.label else v1494 .. "." .. p360.label
            local v1504 = if v1484 == nil then p360.label else v1484.expression .. (v1485 or ".") .. p360.label
            local v1505 = p360.callable == true or p360.kind == "Method"
            local v1506 = false
            local v1507 = false
            local v1508 = false
            local v1509 = false
            local v1510 = false
            local v1511 = false
            local v1512 = false
            local v1513

            if v1505 then
                v1513 = v1505
                v1512 = true
            else
                v1506 = true
            end

            if v1506 then
                if v1474 ~= nil then
                    v1507 = true
                else
                    v1508 = true
                end
            end

            v1506 = false

            local v1514, v1515, v1516

            if v1507 then
                v1514 = v1474
                v1515 = v1484

                if v1515 ~= nil then
                    v1506 = true
                else
                    v1516 = v1515
                    v1509 = true
                end
            end

            v1507 = false

            if v1506 then
                v1516 = v1515.startOffset
                v1509 = true
            end

            v1506 = false

            local v1517

            if v1509 then
                if v1516 ~= nil then
                    v1517 = v1516
                    v1507 = true
                else
                    v1506 = true
                end
            end

            v1509 = false

            if v1506 then
                v1517 = v1481
                v1507 = true
            end

            v1506 = false

            local v1518

            if v1507 then
                v1518 = v1514.getCallSignature(v1517, v1504)
                v1512 = false
            end

            v1507 = false

            if v1508 then
                if v1475 then
                    v1506 = true
                else
                    v1507 = true
                end
            end

            v1508 = false

            if v1507 then
                if v1492 ~= nil then
                    v1508 = true
                else
                    v1509 = true
                end
            end

            v1507 = false

            local v1519, label2, v1520, v1521, v1522

            if v1508 then
                v1519 = v1492
                label2 = p360.label
                v1520 = p355

                local v1523

                v1523, v1521 = sliceByOffset(p355, 0, v1477)

                if v1523 ~= nil then
                    v1522 = v1523
                    v1510 = true
                else
                    v1507 = true
                end
            end

            v1508 = false

            if v1507 then
                v1522 = v1520
                v1510 = true
            end

            v1507 = false

            local v1524

            if v1510 then
                if v1522 ~= nil then
                    v1524 = v1522
                    v1508 = true
                else
                    v1507 = true
                end
            end

            v1510 = false

            if v1507 then
                v1524 = v1520
                v1508 = true
            end

            v1507 = false

            if v1508 then
                if v1519.customTable ~= nil then
                    v1507 = true
                else
                    v1510 = true
                end
            end

            v1508 = false

            if v1507 then
                if v1519.instance then
                    v1511 = true
                else
                    v1508 = true
                end
            end

            v1507 = false

            local v1525

            if v1508 then
                v1525 = v1519.customTable.staticMembers
                v1507 = true
            end

            v1508 = false

            if v1511 then
                v1525 = v1519.customTable.instanceMembers
                v1507 = true
            end

            v1511 = false

            local v1526

            if v1507 then
                v1526 = v1525[label2]

                if v1526 ~= nil then
                    v1511 = true
                else
                    v1508 = true
                end
            end

            v1507 = false

            if v1511 then
                if v745(v1526, v1520, v1524, v1521) then
                    v1507 = true
                else
                    v1508 = true
                end
            end

            v1511 = false

            if v1508 then
                v1511 = true
            end

            v1508 = false

            local v1527

            if v1507 then
                v1527 = v1526
                v1511 = true
            end

            v1507 = false

            if v1510 then
                v1527 = nil
                v1511 = true
            end

            v1510 = false

            local v1528

            if v1511 then
                if v1527 ~= nil then
                    v1507 = true
                else
                    v1528 = v1527
                    v1508 = true
                end
            end

            v1511 = false

            if v1507 then
                v1528 = v1527.signature
                v1508 = true
            end

            v1507 = false

            if v1508 then
                if v1528 ~= nil then
                    v1518 = v1528
                    v1512 = false
                else
                    v1507 = true
                end
            end

            v1508 = false

            local v1529, v1530

            if v1507 then
                v1529 = v1519.typeName .. "." .. label2

                local instance = v1519.instance

                if instance ~= nil then
                    v1530 = instance
                    v1511 = true
                else
                    v1508 = true
                end
            end

            v1507 = false

            if v1508 then
                v1530 = false
                v1511 = true
            end

            v1508 = false

            if v1511 then
                if v1530 then
                    v1507 = true
                else
                    v1508 = true
                end
            end

            v1511 = false

            local v1531

            if v1508 then
                local v1532 = v131(v1520, nil, nil, v12)[v1529]

                if v1532 ~= nil then
                    v1531 = v1532
                    v1510 = true
                else
                    v1511 = true
                end
            end

            if v1511 then
                v1531 = getScriptFunctionSignature(v1529)
                v1510 = true
            end

            v1511 = false

            local v1533

            if v1510 then
                v1533 = v1531
                v1511 = true
            end

            v1510 = false

            if v1507 then
                v1533 = getScriptFunctionSignature(v1529, true)
                v1511 = true
            end

            v1507 = false

            if v1511 then
                v1518 = v1533
                v1512 = false
            end

            v1511 = false

            local v1534, v1535

            if v1509 then
                v1534 = p355

                if v1496 ~= nil then
                    v1535 = v1496
                    v1510 = true
                else
                    v1511 = true
                end
            end

            v1509 = false

            if v1511 then
                v1535 = false
                v1510 = true
            end

            v1511 = false

            if v1510 then
                if v1535 then
                    v1509 = true
                else
                    v1511 = true
                end
            end

            v1510 = false

            local v1536

            if v1511 then
                local v1537 = v131(v1534, nil, nil, v12)[v1503]

                if v1537 ~= nil then
                    v1536 = v1537
                    v1507 = true
                else
                    v1510 = true
                end
            end

            if v1510 then
                v1536 = getScriptFunctionSignature(v1503)
                v1507 = true
            end

            v1510 = false

            local v1538

            if v1507 then
                v1538 = v1536
                v1510 = true
            end

            if v1509 then
                v1538 = getScriptFunctionSignature(v1503, true)
                v1510 = true
            end

            if v1510 then
                v1518 = v1538
                v1512 = false
            end

            if v1506 then
                v1518 = nil
                v1512 = false
            end

            if not v1512 then
                v1513 = v1518 ~= nil
            end

            if p360.label == v1483 and (not v1513 or sliceByOffset(p355, v1477, v1477 + 1) == "(") then
                return nil
            end

            t167[p360.label] = true

            local v1539 = v1496

            if v1496 then
                v1539 = v1485 == "." and p360.kind == "Method"
            end

            local v1540 = p360

            if v1513 then
                v1540 = {}

                for v1541, v1542 in p360 do
                    v1540[v1541] = v1542
                end

                v1540.callable = true
                v1540.useColon = v1539
            end

            table.insert(t166, v1540)
        end

        if v1484 == nil and p357 ~= nil then
            for _, v1543 in v564(p355, v1477, p357, v1474) do
                v1498(v1543)
            end
        end

        local v1544 = if v1491 ~= nil then v1491.items elseif v1492 == nil then getScriptLanguageCompletions(v1494, v1496) else v748(v1492, p355, sliceByOffset(p355, 0, v1477))

        for _, v1545 in v1544 do
            v1498(v1545)
        end

        if #t166 == 0 then
            return nil
        end

        local function v1546(p361, p362) -- line: 6923
            -- upvalues: v1483 (copy)
            local v1548 = string.sub(p361.label, 1, #v1483) == v1483

            if v1548 == (string.sub(p362.label, 1, #v1483) == v1483) then
                return string.lower(p361.label) < string.lower(p362.label)
            end

            return v1548
        end

        table.sort(t166, v1546)

        return {
            replaceStartOffset = v1481,
            replaceEndOffset = v1477,
            items = t166
        }
    end,
    getExplicitSelfInstanceSignature = function(p363) -- line: 452
        -- upvalues: v91 (ref)
        local parameters

        if p363 ~= nil then
            parameters = p363.parameters

            if parameters ~= nil then
                parameters = parameters[1]

                if parameters ~= nil then
                    parameters = parameters.name
                end
            end
        else
            parameters = p363
        end

        return if parameters == "self" then v91(p363) else nil
    end,
    getImplicitReceiverCallSignature = function(p364) -- line: 465
        -- upvalues: v91 (ref)
        return if p364 ~= nil then v91(p364) else nil
    end,
    getScriptCallableSignatures = v103,
    getAvailableScriptFunctionSignature = function(p365, p366, p367) -- line: 715
        -- upvalues: getScriptFunctionSignature (copy), v12 (copy), v131 (copy)
        if p367 ~= nil and p367 then
            return (getScriptFunctionSignature(p366, true))
        end

        local v1550 = v131(p365, nil, nil, v12)[p366]

        if v1550 == nil then
            v1550 = getScriptFunctionSignature(p366)
        end

        return v1550
    end,
    getRequiredScriptName = v397,
    getScriptWorkspaceSource = v429,
    isScriptCustomTableType = function(p368, p369, p370) -- line: 3161
        -- upvalues: getCustomTableForType (copy)
        return getCustomTableForType(p368, p369, p370) ~= nil
    end,
    getScriptAnnotationOperatorReturnType = v694,
    getScriptCallSignature = function(p371, p372, p373, p374) -- line: 4288
        -- upvalues: v179 (ref)
        return v179(p371, p372, p373, p374)
    end,
    getScriptMemberAccessRestriction = function(p375, p376, p377, p378, p379) -- line: 4292
        -- upvalues: v480 (ref), v745 (copy)
        local v1551 = v480(p376, p377, 0, p375, p379, p375)

        if (if v1551 == nil then v1551 else v1551.customTable) == nil then
            return nil
        end

        local v1552 = (if v1551.instance then v1551.customTable.instanceMembers else v1551.customTable.staticMembers)[p378]

        return if (if v1552 == nil then v1552 else v1552.visibility) ~= nil and v1552.visibility ~= "public" and not v745(v1552, p375, p376) then {
            visibility = v1552.visibility,
            declaringType = v1552.declaringType
        } else nil
    end,
    getScriptExpressionMembers = function(p380, p381, p382, p383) -- line: 4321
        -- upvalues: hasScriptLanguageType (copy), v480 (ref), v748 (copy)
        local v1553 = v480(p381, p382, 0, p380, p383, p380)

        if v1553 == nil or v1553.customTable == nil and not hasScriptLanguageType(v1553.typeName, v1553.instance) then
            return nil
        end

        local t168 = {
            typeName = v1553.typeName,
            instance = v1553.instance
        }
        local instance = v1553.instance

        if instance then
            local customTable = v1553.customTable

            if customTable ~= nil then
                customTable = customTable.exact
            end

            instance = customTable
        end

        t168.exact = instance or nil
        t168.items = v748(v1553, p380, p381)

        return t168
    end,
    getArrayElementType = v827,
    inferScriptVariableType = function(p384, p385, p386, p387) -- line: 5090
        -- upvalues: v826 (ref)
        local v1554 = if p386 == nil then 0 else p386
        local v1555 = v826(p384, p385, v1554, p387)

        if v1555 ~= nil then
            v1555 = v1555.typeName
        end

        return v1555
    end
}
