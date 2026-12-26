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
        local v101 = table.create(#overloads)

        for v102, v103 in overloads do
            v101[v102] = v91(v103, v102 - 1, overloads)
        end

        overloads = v101
    end

    t19.overloads = overloads

    return t19
end

local function v104(p28) -- line: 468
    if p28.overloads == nil or #p28.overloads == 0 then
        return { p28 }
    end

    local function v105(p29) -- line: 472
        -- upvalues: p28 (copy)
        local t20 = {}

        for v106, v107 in p29 do
            t20[v106] = v107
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
    local v109 = table.create(#overloads)

    for v110, v111 in overloads do
        v109[v110] = v105(v111, v110 - 1, overloads)
    end

    local parameters = p28.parameters
    local v112 = parameters ~= nil
    local v113

    if v112 then
        local function v114(p30) -- line: 510
            if p30.type == "any" then
                return true
            end

            return p30.type == "unknown"
        end

        local v115 = true

        for v116, v117 in parameters do
            local _ = v116 - 1

            if v117.type ~= "any" and v117.type ~= "unknown" then
                v115 = false
                break
            end
        end

        v113 = v115 and (p28.returnType == nil or p28.returnType == "any" or p28.returnType == "unknown")
    else
        v113 = v112
    end

    if v113 then
        return v109
    end

    local t21 = {}
    local v118 = #t21
    local t22 = {}

    for v119, v120 in p28 do
        t22[v119] = v120
    end

    t22.overloads = nil
    t21[v118 + 1] = t22
    table.move(v109, 1, #v109, v118 + 2, t21)

    return t21
end

local function v121(p31, p32) -- line: 545
    -- upvalues: v104 (copy)
    local v122 = v104(p31)
    local n7 = 0
    local n8 = 1e999
    local v123 = false
    local n9 = 0
    local v124 = false

    while true do
        if v124 then
            n9 += 1
        else
            v124 = true
        end

        if not (n9 < #v122) then
            break
        end

        local v125 = v122[n9 + 1]
        local v126 = if v125.variadic then 1e999 else v125.parameterCount
        local v127, v128

        if v125.variadic then
            v128 = true
        elseif v125.parameterCount <= p32 then
            v127 = not v123

            if v127 then
                local v129 = v122[n7 + 1]

                if v129 ~= nil then
                    v129 = v129.parameterCount
                end

                if v129 == nil then
                    v129 = 0
                end

                v127 = v129 <= v126
            end

            v128 = false
        else
            v128 = true
        end

        if v128 then
            if v126 < n8 then
                n8 = v126
                n7 = n9
            end

            v123 = true
        elseif v127 then
            n7 = n9
        end
    end

    return {
        signature = v122[n7 + 1],
        overloadIndex = n7,
        overloadCount = #v122
    }
end

local v130, v131, v132

local function v133(p33, p34, p35, p36) -- line: 596
    -- upvalues: scanScriptTokens (copy), sliceByOffset (copy), getScriptAnnotationAnalysisCancellable (copy), getScriptAnnotationBlockAtOffset (copy), parseScriptAnnotationFunctionType (copy), v12 (copy), v13 (ref), t1 (ref), v35 (copy), v49 (copy), v60 (copy), v77 (copy), v130 (ref), v131 (ref), v132 (ref)
    local v134 = if p36 == nil then v12 else p36

    if p34 == nil and p35 == nil and p33 == v13 then
        return t1
    end

    local t23 = {}

    p34 = p34 or scanScriptTokens(p33)
    p35 = p35 or getScriptAnnotationAnalysisCancellable(p33, v134)

    if p35 ~= nil then
        local n10 = 0
        local v137 = false

        while true do
            if v137 then
                n10 += 1
            else
                v137 = true
            end

            if n10 < #p34 then
                if v134() then
                    local v138 = p34[n10 + 1]

                    if v138.text == "function" then
                        local v139 = v130(p33, p34, n10)

                        if (if v139 == nil then v139 else v139.closeOffset) ~= nil then
                            local v140 = v131(p33, p34, n10, v139.openOffset) or v132(p33, p34[n10 + 1])

                            if v140 ~= nil then
                                local v141 = v139.closeOffset + 1

                                while true do
                                    if v141 < #p33 then
                                        local v142 = sliceByOffset(p33, v141, v141 + 1)

                                        if string.gsub(v142, "^%s*(.-)%s*$", "%1") == "" then
                                            v141 += 1
                                            continue
                                        end
                                    end

                                    break
                                end

                                local v143 = sliceByOffset(p33, v141, v141 + 1) == ":"
                                local v144 = if v143 then string.find(p33, "\n", v141 + 1, true) else nil
                                local v145 = if v144 == nil then #p33 else v144 - 1
                                local v146 = if v143 then v49(p33, p34, v141, v145) else nil
                                local v147 = v49(p33, p34, v139.openOffset + 1, v139.closeOffset)
                                local v148 = string.match(v140.path, "^(.-):[%a_][%w_]*$")
                                local v149 = v35(v147, v146)
                                local v150 = v49(p33, p34, v138.endOffset, v139.openOffset)
                                local v151 = string.gsub(v150, "^%s*(.-)%s*$", "%1")
                                local v152 = string.match(v151, "(%b<>)%s*$")
                                local v153

                                if v152 ~= nil then
                                    local v154 = parseScriptAnnotationFunctionType("fun" .. v152 .. "()")

                                    if v154 ~= nil then
                                        v154 = v154.genericParameters
                                    end

                                    v153 = v154
                                end

                                if v153 ~= nil and #v153 ~= 0 then
                                    local t24 = {}
                                    local v155 = #t24

                                    table.move(v153, 1, #v153, v155 + 1, t24)
                                    v149.genericParameters = t24
                                end

                                if v148 ~= nil then
                                    v149 = v77(v149, "any")
                                end

                                local v156 = v60(v149, getScriptAnnotationBlockAtOffset(p35, v138.startOffset))

                                if v148 ~= nil then
                                    local parameters = v156.parameters

                                    if parameters ~= nil then
                                        parameters = parameters[1]
                                    end

                                    if parameters ~= nil and (parameters.type == "any" or parameters.type == "unknown") then
                                        parameters.type = v148
                                    end

                                    local v157 = if parameters == nil then parameters else parameters.type

                                    if v157 ~= nil then
                                        v148 = v157
                                    end

                                    if v156.overloads ~= nil then
                                        local overloads = v156.overloads
                                        local v159 = table.create(#overloads)

                                        for v160, v161 in overloads do
                                            local _ = v160 - 1

                                            v159[v160] = v77(v161, v148)
                                        end

                                        v156.overloads = v159
                                    end
                                end

                                t23[string.gsub(v140.path, ":", ".")] = v156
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
    -- upvalues: v12 (copy), v133 (copy)
    return (v133(p37, p38, p39, v12))
end

local function v162(p40) -- line: 733
    local v163 = p40 ~= nil and (p40 >= 48 and p40 <= 57 or p40 >= 65 and p40 <= 90 or p40 == 95 or p40 >= 97 and p40 <= 122)

    return v163
end

local function v164(p41) -- line: 736
    return string.match(p41, "^[%a_][%w_]*$") ~= nil
end

local function v165(p42, p43) -- line: 739
    while p43 > 0 do
        local v167 = string.byte(p42, p43)

        if v167 ~= nil and (v167 >= 48 and v167 <= 57 or v167 >= 65 and v167 <= 90 or v167 == 95 or v167 >= 97 and v167 <= 122) then
            p43 -= 1
            continue
        end

        break
    end

    return p43
end

local function v168(p44, p45) -- line: 749
    local v169 = 0
    local v170 = #p44 - 1

    while v169 <= v170 do
        local v172 = math.floor((v169 + v170) / 2)
        local v173 = p44[v172 + 1]

        if p45 < v173.startOffset then
            v170 = v172 - 1
        else
            if not (v173.endOffset <= p45) then
                if v173.type == "string" then
                    return true
                end

                return v173.type == "comment"
            end

            v169 = v172 + 1
        end
    end

    return false
end

local function v174(p46, p47) -- line: 765
    local v175 = 0
    local v176 = #p46 - 1
    local v177 = nil

    while v175 <= v176 do
        local v179 = math.floor((v175 + v176) / 2)
        local v180 = p46[v179 + 1]

        if v180.endOffset <= p47 then
            v177 = v180
            v175 = v179 + 1
        else
            v176 = v179 - 1
        end
    end

    return v177
end

local v181, v182

local function getScriptSignatureContext(p48, p49, p50, p51, p52) -- line: 782
    -- upvalues: sliceByOffset (copy), v121 (copy), v168 (copy), v174 (copy), v181 (ref), v182 (ref)
    local v183 = if (if p52 == nil then p52 else p52.source) == p48 then p52 else nil
    local v185 = math.max(0, p49 - 4096)
    local v186 = 0
    local v187 = 0
    local v188 = p49 - 1
    local v189 = false

    while true do
        if v189 then
            v188 -= 1
        else
            v189 = true
        end

        if v185 <= v188 then
            if not v168(p50, v188) then
                local v192 = string.sub(p48, v188 + 1, v188 + 1)

                if v192 == ")" or v192 == "]" or v192 == "}" then
                    v186 += 1
                else
                    local v194, v195, expression, v196, v198, t25, description

                    if v192 == "(" then
                        if v186 > 0 then
                            v186 -= 1
                            continue
                        end

                        if v192 ~= "(" then
                            return nil
                        end

                        v194 = v181(p48, v188)

                        if v194 == nil then
                            return nil
                        end

                        v195 = v174(p50, v194.startOffset)

                        if v195 ~= nil then
                            v195 = v195.text
                        end

                        if v195 == "function" then
                            return nil
                        end

                        expression = v194.expression
                        v196 = if v183 ~= nil then v183.getCallSignature(v194.startOffset, expression) else v183

                        if v196 == nil then
                            v196 = if v183 ~= nil or not (#p48 <= 16384) then nil else v182(p48, sliceByOffset(p48, 0, v194.startOffset), expression, p51)
                        end

                        if v196 == nil then
                            return nil
                        end

                        v198 = v121(v196, v187)
                        t25 = {
                            functionPath = expression
                        }

                        for v199, v200 in v198.signature do
                            t25[v199] = v200
                        end

                        description = v198.signature.description

                        if description == nil then
                            description = v196.description
                        end

                        t25.description = description
                        t25.deprecated = v196.deprecated
                        t25.activeParameter = v187
                        t25.overloadIndex = v198.overloadIndex
                        t25.overloadCount = v198.overloadCount

                        return t25
                    end

                    if v192 == "[" then
                        if v186 > 0 then
                            v186 -= 1
                            continue
                        end

                        if v192 ~= "(" then
                            return nil
                        end

                        v194 = v181(p48, v188)

                        if v194 == nil then
                            return nil
                        end

                        v195 = v174(p50, v194.startOffset)

                        if v195 ~= nil then
                            v195 = v195.text
                        end

                        if v195 == "function" then
                            return nil
                        end

                        expression = v194.expression
                        v196 = if v183 ~= nil then v183.getCallSignature(v194.startOffset, expression) else v183

                        if v196 == nil then
                            v196 = if v183 == nil and #p48 <= 16384 then v182(p48, sliceByOffset(p48, 0, v194.startOffset), expression, p51) else nil
                        end

                        if v196 == nil then
                            return nil
                        end

                        v198 = v121(v196, v187)
                        t25 = {
                            functionPath = expression
                        }

                        for v201, v202 in v198.signature do
                            t25[v201] = v202
                        end

                        description = v198.signature.description

                        if description ~= nil then
                            t25.description = description
                            t25.deprecated = v196.deprecated
                            t25.activeParameter = v187
                            t25.overloadIndex = v198.overloadIndex
                            t25.overloadCount = v198.overloadCount

                            return t25
                        end

                        t25.description = v196.description
                        t25.deprecated = v196.deprecated
                        t25.activeParameter = v187
                        t25.overloadIndex = v198.overloadIndex
                        t25.overloadCount = v198.overloadCount

                        return t25
                    end

                    if v192 == "{" then
                        if v186 > 0 then
                            v186 -= 1
                            continue
                        end

                        if v192 ~= "(" then
                            return nil
                        end

                        v194 = v181(p48, v188)

                        if v194 == nil then
                            return nil
                        end

                        v195 = v174(p50, v194.startOffset)

                        if v195 ~= nil then
                            v195 = v195.text
                        end

                        if v195 == "function" then
                            return nil
                        end

                        expression = v194.expression
                        v196 = if v183 ~= nil then v183.getCallSignature(v194.startOffset, expression) else v183

                        if v196 == nil then
                            v196 = if v183 == nil and #p48 <= 16384 then v182(p48, sliceByOffset(p48, 0, v194.startOffset), expression, p51) else nil
                        end

                        if v196 == nil then
                            return nil
                        end

                        v198 = v121(v196, v187)
                        t25 = {
                            functionPath = expression
                        }

                        for v203, v204 in v198.signature do
                            t25[v203] = v204
                        end

                        description = v198.signature.description

                        if description ~= nil then
                            t25.description = description
                            t25.deprecated = v196.deprecated
                            t25.activeParameter = v187
                            t25.overloadIndex = v198.overloadIndex
                            t25.overloadCount = v198.overloadCount

                            return t25
                        end

                        t25.description = v196.description
                        t25.deprecated = v196.deprecated
                        t25.activeParameter = v187
                        t25.overloadIndex = v198.overloadIndex
                        t25.overloadCount = v198.overloadCount

                        return t25
                    end

                    if v192 == "," and v186 == 0 then
                        v187 += 1
                    end
                end
            end

            continue
        end

        break
    end

    return nil
end

local function v205(p53, p54, p55) -- line: 869
    local v206 = string.gsub(p54, "^%s*(.-)%s*$", "%1")

    if v206 == "" or string.sub(v206, 1, 3) == "..." then
        return nil
    end

    local v207, v208 = string.match(v206, "^([%a_][%w_]*)%s*:%s*(.-)%s*$")
    local v209 = string.match(v206, "^([%a_][%w_]*)$")

    if v207 ~= nil then
        v209 = v207
    end

    if v209 == nil then
        return
    end

    local v210 = string.find(p54, v209, 1, true)

    table.insert(p53, {
        name = v209,
        startOffset = p55 + (if v210 == nil then 0 else v210 - 1),
        typeName = v208
    })
end

v130 = function(p56, p57, p58, p59) -- line: 892
    -- upvalues: sliceByOffset (copy), v168 (copy)
    local v211 = if p59 == nil then 1e999 else p59
    local v212 = p57[p58 + 1]

    if v212 == nil then
        return nil
    end

    local v214 = math.min(#p56, v211)
    local v215 = 0
    local v216 = v212.endOffset
    local v217 = false

    while true do
        if v217 then
            v216 += 1
        else
            v217 = true
        end

        if v216 < v214 then
            if not v168(p57, v216) then
                local v218 = sliceByOffset(p56, v216, v216 + 1)

                if v218 == "<" then
                    v215 += 1
                elseif v218 ~= ">" or sliceByOffset(p56, v216 - 1, v216) == "-" then
                    if v218 == "(" and v215 == 0 then
                        break
                    end
                else
                    v215 = math.max(0, v215 - 1)
                end
            end

            continue
        end

        v216 = nil
        break
    end

    if v216 == nil then
        return nil
    end

    local v220 = v216 + 1
    local n11 = 1
    local v221 = false

    while true do
        if v221 then
            v220 += 1
        else
            v221 = true
        end

        if not (v220 < v214) then
            return {
                openOffset = v216
            }
        end

        local v222

        if v168(p57, v220) then
            v222 = n11
        else
            local v223 = sliceByOffset(p56, v220, v220 + 1)

            if v223 == "(" then
                v222 = n11 + 1
            elseif v223 == ")" then
                local v224 = n11 - 1

                if v224 == 0 then
                    break
                else
                    v222 = v224
                end
            else
                v222 = n11
            end
        end

        n11 = v222
    end

    return {
        openOffset = v216,
        closeOffset = v220
    }
end

v131 = function(p60, p61, p62, p63) -- line: 966
    -- upvalues: sliceByOffset (copy), v168 (copy)
    local v225 = p61[p62 + 1]

    if v225 == nil then
        return nil
    end

    local v226 = p63

    while true do
        if v225.endOffset < v226 then
            local v227 = sliceByOffset(p60, v226 - 1, v226)

            if string.gsub(v227, "^%s*(.-)%s*$", "%1") == "" then
                v226 -= 1
                continue
            end
        end

        break
    end

    if sliceByOffset(p60, v226 - 1, v226) == ">" then
        local v229 = 1

        v226 -= 2

        local v228 = false

        while true do
            if v228 then
                v226 -= 1
            else
                v228 = true
            end

            if v225.endOffset <= v226 then
                if not v168(p61, v226) then
                    local v230 = sliceByOffset(p60, v226, v226 + 1)

                    if v230 ~= ">" or sliceByOffset(p60, v226 - 1, v226) == "-" then
                        if v230 == "<" then
                            v229 -= 1

                            if v229 == 0 then
                                break
                            end
                        end
                    else
                        v229 += 1
                    end
                end

                continue
            end

            v226 = nil
            break
        end

        if v226 == nil then
            return nil
        end

        while true do
            if v225.endOffset < v226 then
                local v231 = sliceByOffset(p60, v226 - 1, v226)

                if string.gsub(v231, "^%s*(.-)%s*$", "%1") == "" then
                    v226 -= 1
                    continue
                end
            end

            break
        end
    end

    local v232 = sliceByOffset(p60, v225.endOffset, v226)
    local v233 = string.gsub(v232, "^%s*(.-)%s*$", "%1")

    if string.match(v233, "^([%a_][%w_%.:]*)$") == nil then
        return nil
    end

    local v234 = string.find(v232, v233, 1, true)

    return {
        path = v233,
        startOffset = v225.endOffset + (if v234 == nil then 0 else v234 - 1)
    }
end

v132 = function(p64, p65) -- line: 1024
    -- upvalues: sliceByOffset (copy)
    if p65 == nil then
        return nil
    end

    local v237 = math.clamp(math.floor(p65.startOffset), 0, #p64)

    while v237 > 0 and string.byte(p64, v237) ~= 10 do
        v237 -= 1
    end

    local v238 = sliceByOffset(p64, v237, p65.startOffset)
    local v239 = string.gsub(v238, "^(%s*)const(%s+[%a_])", "%1local%2")
    local v240 = string.match(v239, "^%s*local%s+([%a_][%w_]*)%s*:%s*.-%s*=%s*$")

    if v240 == nil then
        v240 = string.match(v239, "^%s*local%s+([%a_][%w_%.:]*)%s*=%s*$")

        if v240 == nil then
            v240 = string.match(v239, "^%s*([%a_][%w_%.:]*)%s*=%s*$")
        end
    end

    if v240 == nil then
        return nil
    end

    local v241 = string.find(v239, v240, 1, true)

    return {
        path = v240,
        startOffset = p65.startOffset - #v239 + (if v241 == nil then 0 else v241 - 1)
    }
end

local function v242(p66, p67, p68, p69) -- line: 1047
    -- upvalues: sliceByOffset (copy), v130 (ref), v168 (copy), v205 (copy)
    local v243 = if p69 == nil then 1e999 else p69
    local t29 = {}
    local v245 = math.min(#p66, v243)
    local v246 = v130(p66, p67, p68, v243)

    if v246 ~= nil then
        local openOffset = v246.openOffset
        local v247 = openOffset + 1
        local v248 = 1
        local v249 = 0
        local v250 = 0
        local v251 = 0
        local v252 = openOffset + 1
        local v253 = false

        while true do
            if v253 then
                v252 += 1
            else
                v253 = true
            end

            if v252 < v245 then
                if not v168(p67, v252) then
                    local v254 = sliceByOffset(p66, v252, v252 + 1)

                    if v254 == "(" then
                        v248 += 1
                    elseif v254 == ")" then
                        v248 -= 1

                        if v248 == 0 then
                            v205(t29, sliceByOffset(p66, v247, v252), v247)
                            break
                        end
                    elseif v254 == "[" then
                        v249 += 1
                    elseif v254 == "]" then
                        v249 = math.max(0, v249 - 1)
                    elseif v254 == "{" then
                        v250 += 1
                    elseif v254 == "}" then
                        v250 = math.max(0, v250 - 1)
                    elseif v254 == "<" then
                        v251 += 1
                    elseif v254 == ">" then
                        v251 = math.max(0, v251 - 1)
                    elseif v254 == "," and v248 == 1 and v249 == 0 and v250 == 0 and v251 == 0 then
                        v205(t29, sliceByOffset(p66, v247, v252), v247)
                        v247 = v252 + 1
                    end
                end

                continue
            end

            break
        end

        if v248 > 0 and v247 < v245 then
            v205(t29, sliceByOffset(p66, v247, v245), v247)
        end
    end

    return t29
end

local t30 = {}

local function v258(p70, p71, p72) -- line: 1113
    local v259 = p70[p71]

    if v259 ~= nil then
        return v259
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

local v260

local function v261(p73, p74, p75) -- line: 1138
    -- upvalues: v49 (copy), v260 (ref)
    local t32 = {}
    local n12 = 0
    local n13 = 0
    local v263 = false
    local v262

    while true do
        if v263 then
            n13 += 1
        else
            v263 = true
        end

        if not (n13 < #p74) then
            return v262
        end

        if not p75() then
            break
        end

        local v264 = p74[n13 + 1]
        local v265 = v262

        if v264.text == "return" and #t32 == 0 then
            local v266 = string.find(p73, "\n", v264.endOffset + 1, true)
            local v267 = if v266 == nil then #p73 else v266 - 1
            local v268 = v49(p73, p74, v264.startOffset, v267)

            v265 = string.match(v268, "^return%s+([%a_][%w_]*)%s*;?%s*$")

            if v265 == nil then
                v265 = v262
            end
        end

        v262 = v265

        if v264.text ~= "function" and (v264.text ~= "if" or not v260(p73, p74, n13)) then
            if v264.text == "for" or v264.text == "while" then
                table.insert(t32, "end")
                n12 += 1
            elseif v264.text == "repeat" then
                table.insert(t32, "until")
            elseif v264.text == "do" then
                if n12 > 0 then
                    n12 -= 1
                else
                    table.insert(t32, "end")
                end
            elseif v264.text == t32[#t32 - 1 + 1] then
                t32[#t32] = nil
            end
        else
            table.insert(t32, "end")
        end
    end

    return false
end

local function v269(p76, p77, p78, p79) -- line: 1187
    -- upvalues: sliceByOffset (copy), v44 (copy)
    local t33 = {}
    local v270 = p78
    local v271 = v44(p77, p78)
    local v272 = false

    while true do
        if v272 then
            v271 += 1
        else
            v272 = true
        end

        local v273, v274

        if v271 < #p77 then
            local v275 = p77[v271 + 1]

            if p79 <= v275.startOffset then
                v274 = true
            else
                if v275.type == "comment" or v275.type == "string" then
                    local v276 = math.max(p78, v275.startOffset)

                    v273 = math.min(p79, v275.endOffset)

                    if v270 < v276 then
                        table.insert(t33, (sliceByOffset(p76, v270, v276)))
                    end

                    table.insert(t33, (string.gsub(sliceByOffset(p76, v276, v273), "[^\n]", " ")))
                else
                    v273 = v270
                end

                v274 = false
            end
        else
            v274 = true
        end

        if v274 then
            break
        end

        v270 = v273
    end

    if v270 < p79 then
        table.insert(t33, (sliceByOffset(p76, v270, p79)))
    end

    return table.concat(t33, "")
end

local function v280(p80, p81, p82, p83, p84) -- line: 1226
    -- upvalues: v14 (copy), v260 (ref), v269 (copy)
    local t34 = {}

    table.insert(t34, {
        closer = "end",
        functionBlock = true
    })

    local t36 = {}

    local function v281(p85) -- line: 1235
        -- upvalues: p80 (copy), p81 (copy), v269 (copy)
        local v284 = math.clamp(math.floor(p85.startOffset), 0, #p80)

        while v284 > 0 and string.byte(p80, v284) ~= 10 do
            v284 -= 1
        end

        local v285 = string.find(p80, "\n", p85.endOffset + 1, true)
        local v287 = v269(p80, p81, v284, if v285 == nil then #p80 else v285 - 1)

        return (string.gsub(v287, "^%s*(.-)%s*$", "%1"))
    end

    local function v288(p86) -- line: 1241
        -- upvalues: p83 (copy), v14 (copy)
        local v289 = string.match(string.gsub(p86, "^%s*(.-)%s*$", "%1"), "^setmetatable%s*(%b())%s*$")

        if v289 == nil then
            return false
        end

        local v290 = v14((string.sub(v289, 2, -2)))
        local v292 = table.create(#v290)

        for v293, v294 in v290 do
            local _ = v293 - 1

            v292[v293] = string.gsub(v294, "^%s*(.-)%s*$", "%1")
        end

        return v292[2] == p83
    end

    local v295 = 1
    local v296 = 0
    local v297 = p82 + 1
    local v298 = false

    while true do
        if v298 then
            v297 += 1
        else
            v298 = true
        end

        if not (v297 < #p81) or #t34 == 0 then
            return false
        end

        if p84() then
            local v299 = p81[v297 + 1]
            local v300, v301

            if v295 == 1 then
                local v302 = v299.text == "local"
                local v303 = if not v302 then (if v299 == nil then v299 else v299.type) == "keyword" and v299.text == "const" else nil

                if v302 or v303 then
                    local v304 = v281(v299)
                    local v305 = string.gsub(v304, "^(%s*)const(%s+[%a_])", "%1local%2")
                    local v306, v307 = string.match(v305, "^local%s+([%a_][%w_]*)%s*=%s*(.-)%s*;?%s*$")

                    if v306 == nil then
                        v306, v307 = string.match(v305, "^local%s+([%a_][%w_]*)%s*:%s*.-%s*=%s*(.-)%s*;?%s*$")
                    end

                    if v306 ~= nil and v307 ~= nil and v288(v307) then
                        t36[v306] = true
                    end
                elseif v295 == 1 and v299.text == "return" then
                    local v308 = string.match(v281(v299), "^return%s+(.-)%s*;?%s*$")

                    if v308 ~= nil and (v288(v308) or t36[string.gsub(v308, "^%s*(.-)%s*$", "%1")] ~= nil) then
                        return true
                    end
                end

                v301 = v296

                if v299.text == "function" then
                    table.insert(t34, {
                        closer = "end",
                        functionBlock = true
                    })
                    v300 = v295 + 1
                else
                    local v309 = v299.text == "if"
                    local v310

                    if v309 then
                        v310 = v260(p80, p81, v297)
                    end

                    v300 = v295

                    if not v309 or not v310 then
                        local v312 = v299.text == "for"
                        local v313 = if not v312 then v299.text == "while" else nil

                        if v312 or v313 then
                            table.insert(t34, {
                                closer = "end",
                                functionBlock = false
                            })
                            v301 = v296 + 1
                        elseif v299.text == "repeat" then
                            table.insert(t34, {
                                closer = "until",
                                functionBlock = false
                            })
                        elseif v299.text == "do" then
                            if v296 > 0 then
                                v301 = v296 - 1
                            else
                                table.insert(t34, {
                                    closer = "end",
                                    functionBlock = false
                                })
                            end
                        else
                            local text = v299.text
                            local v314 = t34[#t34 - 1 + 1]

                            if v314 ~= nil then
                                v314 = v314.closer
                            end

                            if text == v314 then
                                local v315 = #t34
                                local v316 = t34[v315]

                                t34[v315] = nil

                                if v316 ~= nil then
                                    v316 = v316.functionBlock
                                end

                                if v316 == true then
                                    v300 = v295 - 1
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
                if v295 == 1 and v299.text == "return" then
                    local v317 = string.match(v281(v299), "^return%s+(.-)%s*;?%s*$")

                    if v317 ~= nil and (v288(v317) or t36[string.gsub(v317, "^%s*(.-)%s*$", "%1")] ~= nil) then
                        return true
                    end
                end

                v301 = v296

                if v299.text == "function" then
                    table.insert(t34, {
                        closer = "end",
                        functionBlock = true
                    })
                    v300 = v295 + 1
                else
                    v300 = v295

                    if v299.text == "if" then
                        local v318 = v260

                        if v318(p80, p81, v297) then
                            table.insert(t34, {
                                closer = "end",
                                functionBlock = false
                            })
                        elseif v299.text == "for" or v299.text == "while" then
                            table.insert(t34, {
                                closer = "end",
                                functionBlock = false
                            })
                            v301 = v296 + 1
                        elseif v299.text == "repeat" then
                            table.insert(t34, {
                                closer = "until",
                                functionBlock = false
                            })
                        elseif v299.text == "do" then
                            if v296 > 0 then
                                v301 = v296 - 1
                            else
                                table.insert(t34, {
                                    closer = "end",
                                    functionBlock = false
                                })
                            end
                        else
                            local text = v299.text
                            local v319 = t34[#t34 - 1 + 1]

                            if v319 ~= nil then
                                v319 = v319.closer
                            end

                            if text == v319 then
                                local v320 = #t34
                                local v321 = t34[v320]

                                t34[v320] = nil

                                if v321 ~= nil then
                                    v321 = v321.functionBlock
                                end

                                if v321 == true then
                                    v300 = v295 - 1
                                end
                            end
                        end
                    elseif v299.text == "for" or v299.text == "while" then
                        table.insert(t34, {
                            closer = "end",
                            functionBlock = false
                        })
                        v301 = v296 + 1
                    elseif v299.text == "repeat" then
                        table.insert(t34, {
                            closer = "until",
                            functionBlock = false
                        })
                    elseif v299.text == "do" then
                        if v296 > 0 then
                            v301 = v296 - 1
                        else
                            table.insert(t34, {
                                closer = "end",
                                functionBlock = false
                            })
                        end
                    else
                        local text = v299.text
                        local v322 = t34[#t34 - 1 + 1]

                        if v322 ~= nil then
                            v322 = v322.closer
                        end

                        if text == v322 then
                            local v323 = #t34
                            local v324 = t34[v323]

                            t34[v323] = nil

                            if v324 ~= nil then
                                v324 = v324.functionBlock
                            end

                            if v324 == true then
                                v300 = v295 - 1
                            end
                        end
                    end
                end
            end

            v295 = v300
            v296 = v301
            continue
        end

        break
    end

    return nil
end

local function v325(p87) -- line: 1354
    local v326 = string.gsub(p87, "^%s*(.-)%s*$", "%1")
    local v327 = string.sub(v326, 1, 1)

    if v327 ~= "\"" and v327 ~= "'" and v327 ~= "`" then
        if tonumber(v326) ~= nil then
            return "number"
        end

        if v326 == "true" or v326 == "false" then
            return "bool"
        end

        return if string.sub(v326, 1, 1) == "{" and string.sub(v326, -1) == "}" then "table" else nil
    end

    if string.sub(v326, -1) == v327 then
        return "string"
    end

    if tonumber(v326) ~= nil then
        return "number"
    end

    if v326 == "true" or v326 == "false" then
        return "bool"
    end

    return if string.sub(v326, 1, 1) == "{" and string.sub(v326, -1) == "}" then "table" else nil
end

local v328, v329

local function v330(p88, p89, p90, p91, p92) -- line: 1372
    -- upvalues: v91 (ref), scanScriptTokens (copy), getScriptAnnotationAnalysisCancellable (copy), getScriptAnnotationBlockAtOffset (copy), parseScriptAnnotationFunctionType (copy), parseScriptAnnotationTypeApplication (copy), v12 (copy), v130 (ref), v131 (ref), v132 (ref), v133 (copy), t30 (copy), v258 (copy), v261 (copy), v280 (copy), v325 (copy), v328 (ref), v329 (ref)
    local v331 = p92
    local v332 = p92

    if p92 == nil then
        v332 = v12
        v331 = v12
    end

    local v333 = t30[p88]

    if v333 ~= nil then
        return v333
    end

    local t52 = {}

    p90 = p90 or getScriptAnnotationAnalysisCancellable(p88, v332)

    if p90 == nil then
        return nil
    end

    local n14 = 0

    for _, v335 in string.split(p88, "\n") do
        if not v332() then
            return nil
        end

        local v336 = string.gsub(v335, "%-%-.*$", "")
        local v337 = string.gsub(v336, "^(%s*)const(%s+[%a_])", "%1local%2")
        local v338 = string.match(v337, "^%s*local%s+([%a_][%w_]*)%s*=%s*%{")

        if v338 == nil then
            v338 = string.match(v337, "^%s*local%s+([%a_][%w_]*)%s*:%s*.-%s*=%s*%{")

            if v338 == nil then
                v338 = string.match(v337, "^%s*local%s+([%a_][%w_]*)%s*=%s*table%.freeze%s*%(")

                if v338 == nil then
                    v338 = string.match(v337, "^%s*local%s+([%a_][%w_]*)%s*:%s*.-%s*=%s*table%.freeze%s*%(")
                end
            end
        end

        if v338 ~= nil then
            local v339 = v258(t52, v338, p88)
            local v340 = string.find(v335, v338, 1, true)
            local v342 = getScriptAnnotationBlockAtOffset(p90, n14 + (if v340 == nil then 0 else v340 - 1))
            local v343 = if v342 == nil then v342 else v342.class
            local v344 = if v342 == nil then v342 else v342.enum

            if v343 ~= nil then
                v339.name = v343.name
                v339.parentName = v343.parentName
                v339.parentNames = v343.parentNames
                v339.exact = v343.exact
                v339.genericParameters = v343.genericParameters
                v339.indexFields = v343.indexFields
                v339.operators = v343.operators

                local description = v343.description

                if description == nil then
                    description = if v342 ~= nil then v342.description else v342
                end

                v339.description = description

                for _, v345 in v343.fields do
                    local v346 = parseScriptAnnotationFunctionType(v345.typeName)

                    v339.instanceMembers[v345.name] = {
                        returnsInstance = false,
                        completion = {
                            label = v345.name,
                            kind = v346 == nil and "Field" or "Method",
                            callable = v346 ~= nil or nil,
                            description = v345.description
                        },
                        signature = v346,
                        typeName = if v345.optional then v345.typeName .. "?" else v345.typeName,
                        visibility = v345.visibility,
                        declaringType = v343.name,
                        declaringSource = p88
                    }
                end
            end

            if v344 ~= nil then
                v339.name = v344.name

                local description = v344.description

                if description == nil then
                    description = if v342 ~= nil then v342.description else v342
                end

                v339.description = description

                local t55 = {}

                for v347, v348 in v344.members do
                    t55[if v344.useKeys then v347 else v348.value] = true
                    v339.staticMembers[v347] = {
                        returnsInstance = false,
                        completion = {
                            kind = "Field",
                            label = v347
                        },
                        typeName = v344.name,
                        declaringType = v344.name,
                        declaringSource = p88
                    }
                end

                v339.enumValues = t55
            end

            if (if v342 == nil then v342 else v342.deprecated) ~= nil then
                v339.deprecated = v342.deprecated
            end
        end

        n14 += #v335 + 1
    end

    p89 = p89 or scanScriptTokens(p88)
    p91 = p91 or v133(p88, p89, p90, v332)

    if p91 == nil then
        return nil
    end

    local n15 = 0
    local v351 = false

    while true do
        if v351 then
            n15 += 1
        else
            v351 = true
        end

        if n15 < #p89 then
            if not v332() then
                return nil
            end

            if p89[n15 + 1].text == "function" then
                local v352 = v130(p88, p89, n15)

                if (if v352 == nil then v352 else v352.closeOffset) ~= nil then
                    local v353 = v131(p88, p89, n15, v352.openOffset) or v132(p88, p89[n15 + 1])
                    local v354, v355, v356, v357

                    if v353 ~= nil then
                        local v358

                        v354, v358, v355 = string.match(v353.path, "^([%a_][%w_]*)([%.:])([%a_][%w_]*)$")

                        if v354 ~= nil and v358 ~= nil and v355 ~= nil then
                            v356 = v258(t52, v354, p88)
                            v357 = v358 == ":"

                            local v359 = p91[string.gsub(v353.path, ":", ".")]
                            local v360

                            if v357 then
                                local parameters

                                if v359 ~= nil then
                                    parameters = v359.parameters

                                    if parameters ~= nil then
                                        parameters = parameters[1]

                                        if parameters ~= nil then
                                            parameters = parameters.name
                                        end
                                    end
                                else
                                    parameters = v359
                                end

                                v359 = (if parameters == "self" then v91(v359) else nil) or v359
                                v360 = false
                            else
                                v360 = v280(p88, p89, n15, v354, v332)
                            end

                            if v360 == nil then
                                return nil
                            end

                            local v361 = not v357

                            if v361 then
                                if v360 then
                                    v361 = v360
                                else
                                    local v362 = if v359 == nil then v359 else v359.returnType
                                    local v363 = v328

                                    v361 = v363(v362, p88) == v356.name
                                end
                            end

                            local t57 = {
                                kind = "Method",
                                callable = true,
                                label = v355,
                                description = if v359 == nil then v359 else v359.description
                            }

                            t57.deprecated = if v359 == nil then v359 else v359.deprecated

                            local t56 = {
                                completion = t57,
                                signature = v359,
                                returnsInstance = v361,
                                visibility = if v359 == nil then v359 else v359.visibility
                            }

                            t56.declaringType = v356.name
                            t56.declaringSource = p88;
                            (if v357 then v356.instanceMembers else v356.staticMembers)[v355] = t56

                            if not v357 then
                                local parameters

                                if v359 ~= nil then
                                    parameters = v359.parameters

                                    if parameters ~= nil then
                                        parameters = parameters[1]

                                        if parameters ~= nil then
                                            parameters = parameters.name
                                        end
                                    end
                                else
                                    parameters = v359
                                end

                                local v364 = if parameters == "self" then v91(v359) else nil

                                if v364 ~= nil then
                                    local instanceMembers = v356.instanceMembers
                                    local t58 = {}

                                    for v365, v366 in t56 do
                                        t58[v365] = v366
                                    end

                                    t58.signature = v364
                                    instanceMembers[v355] = t58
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

    for _, v367 in string.split(p88, "\n") do
        if not v332() then
            return nil
        end

        local v368 = string.gsub(v367, "%-%-.*$", "")
        local v369, v370, v371 = string.match(v368, "^%s*([%a_][%w_]*)%.([%a_][%w_]*)%s*=%s*(.-)%s*;?%s*$")

        if v369 ~= nil and v370 ~= nil and v371 ~= nil and string.sub(v370, 1, 2) ~= "__" then
            local v372 = t52[v369]

            if v372 ~= nil and v372.staticMembers[v370] == nil then
                local v373 = string.find(v367, v370, 1, true)
                local v375 = getScriptAnnotationBlockAtOffset(p90, n16 + (if v373 == nil then 0 else v373 - 1))
                local v376 = if v375 == nil then v375 else v375.typeName

                if v376 == nil then
                    v376 = v325(v371)
                end

                local staticMembers = v372.staticMembers
                local t59 = {}
                local t60 = {
                    kind = "Field",
                    label = v370
                }
                local v377 = if v375 == nil then v375 else v375.typeDescription

                if v377 == nil then
                    v377 = if v375 ~= nil then v375.description else v375
                end

                t60.description = v377
                t60.deprecated = if v375 == nil then v375 else v375.deprecated
                t59.completion = t60
                t59.returnsInstance = false
                t59.typeName = v376
                t59.visibility = if v375 ~= nil then v375.visibility else v375
                t59.declaringType = v372.name
                t59.declaringSource = p88
                staticMembers[v370] = t59
            end
        end

        n16 += #v367 + 1
    end

    local t61 = {}

    for _, v378 in t52 do
        t61[v378.name] = v378
    end

    local t62 = {}
    local t63 = {}
    local v379

    v379 = function(p93) -- line: 1676
        -- upvalues: v331 (ref), v379 (ref), t61 (copy), t62 (copy), t63 (copy), parseScriptAnnotationTypeApplication (copy), v329 (ref)
        if not v331() then
            return false
        end

        local v380 = t63[p93.name] ~= nil

        if not v380 then
            v380 = t62[p93.name] ~= nil
        end

        if not v380 then
            t62[p93.name] = true

            for _, v381 in p93.parentNames do
                local v382 = parseScriptAnnotationTypeApplication(v381)

                if v382 ~= nil then
                    v382 = v382.name
                end

                if v382 == nil then
                    v382 = v381
                end

                local v383 = t61[v382]

                if v383 ~= nil then
                    if not v379(v383) then
                        return false
                    end

                    for v384, v385 in v329(v383, v381).instanceMembers do
                        if p93.instanceMembers[v384] == nil then
                            p93.instanceMembers[v384] = v385
                        end
                    end
                end
            end

            t62[p93.name] = nil
            t63[p93.name] = true
        end

        return true
    end

    for _, v386 in t52 do
        if not v379(v386) then
            return nil
        end
    end

    local v387 = v261(p88, p89, v331)

    if v387 == false then
        return nil
    end

    local t64 = {
        tables = t52,
        types = t61,
        exportedTable = if v387 == nil then nil else t52[v387]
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

local function v388(p94, p95, p96, p97) -- line: 1748
    -- upvalues: v12 (copy), v330 (copy)
    return (v330(p94, p95, p96, p97, v12))
end

local v389

v389 = function(p98, p99, p100) -- line: 1752
    -- upvalues: v389 (ref), parseScriptAnnotationTypeApplication (copy), v12 (copy), v329 (ref), v330 (copy)
    local v390 = if p100 == nil then {} else p100

    if p99 == nil or #p98.parentNames == 0 or v390[p98.name] ~= nil then
        return p98
    end

    v390[p98.name] = true

    local t65 = {}

    for _, v391 in p98.parentNames do
        local v392 = parseScriptAnnotationTypeApplication(v391)

        if v392 ~= nil then
            v392 = v392.name
        end

        if v392 == nil then
            v392 = v391
        end

        local v393

        for _, v394 in p99.scripts do
            v393 = v330(v394, nil, nil, nil, v12).types[v392]

            if v393 ~= nil then
                break
            end
        end

        if v393 ~= nil then
            for v395, v396 in v329(v389(v393, p99, v390), v391).instanceMembers do
                t65[v395] = v396
            end
        end
    end

    for v397, v398 in p98.instanceMembers do
        t65[v397] = v398
    end

    local t66 = {}

    for v399, v400 in p98 do
        t66[v399] = v400
    end

    t66.instanceMembers = t65

    return t66
end

local function v401(p101) -- line: 1804
    local v402 = string.split(p101, ".lua")[1]
    local v403 = string.split(v402, ".")
    local v404 = #v403
    local v405 = v403[v404]

    v403[v404] = nil

    if v405 ~= nil then
        v402 = v405
    end

    local v406 = string.split(v402, "/")
    local v407 = #v406
    local v408 = v406[v407]

    v406[v407] = nil

    if v408 ~= nil then
        v402 = v408
    end

    return v402
end

local t67 = {}
local v409

local function getScriptRequiredScriptNames(p102, p103) -- line: 1833
    -- upvalues: scanScriptTokens (copy), v401 (copy), t67 (copy), v409 (ref)
    local v410 = t67[p102]

    if v410 ~= nil then
        return v410
    end

    local t68 = {}
    local v411 = p103 or scanScriptTokens(p102)

    local function v412(p104) -- line: 1841
        -- upvalues: v411 (copy)
        while true do
            if p104 < #v411 then
                local text = v411[p104 + 1].text

                if string.gsub(text, "^%s*(.-)%s*$", "%1") == "" or v411[p104 + 1].type == "comment" then
                    p104 += 1
                    continue
                end
            end

            break
        end

        return p104
    end

    local n18 = 0
    local v414 = false

    repeat
        if v414 then
            n18 += 1
        else
            v414 = true
        end

        local v415 = false
        local v416 = false
        local v417 = false
        local v418 = false
        local v419 = false

        if n18 < #v411 then
            v415 = true
        else
            v419 = true
        end

        if v415 then
            if v411[n18 + 1].text == "require" then
                v416 = true
            else
                v419 = false
            end
        end

        v415 = false

        local v420, v421, v422, v423

        if v416 then
            local v424 = v412(n18 + 1)
            local v425 = v412(v424 + 1)

            v420 = v412(v425 + 1)
            v421 = v411[v425 + 1]
            v422 = v411[v424 + 1]

            if v422 ~= nil then
                v415 = true
            else
                v423 = v422
                v417 = true
            end
        end

        v416 = false

        if v415 then
            v423 = v422.text
            v417 = true
        end

        v415 = false

        if v417 then
            if v423 == "(" then
                v416 = true
            else
                v415 = true
            end
        end

        v417 = false

        local v426

        if v415 then
            v426 = true
            v417 = true
        end

        v415 = false

        if v416 then
            v426 = false
            v417 = true
        end

        v416 = false

        local v427

        if v417 then
            if v426 then
                v427 = v426
                v415 = true
            else
                v416 = true
            end
        end

        v417 = false

        local v428

        if v416 then
            if v421 ~= nil then
                v417 = true
            else
                v428 = v421
                v418 = true
            end
        end

        v416 = false

        if v417 then
            v428 = v421.type
            v418 = true
        end

        v417 = false

        if v418 then
            if v428 == "string" then
                v416 = true
            else
                v417 = true
            end
        end

        v418 = false

        local v429

        if v417 then
            v429 = true
            v418 = true
        end

        v417 = false

        if v416 then
            v429 = false
            v418 = true
        end

        v416 = false

        if v418 then
            if v429 then
                v427 = v429
                v415 = true
            else
                v416 = true
            end
        end

        v418 = false

        local v430, v431

        if v416 then
            v430 = v411[v420 + 1]

            if v430 ~= nil then
                v418 = true
            else
                v431 = v430
                v417 = true
            end
        end

        v416 = false

        if v418 then
            v431 = v430.text
            v417 = true
        end

        v418 = false

        if v417 then
            if v431 == ")" then
                v416 = true
            else
                v418 = true
            end
        end

        if v418 then
            v427 = true
            v415 = true
        end

        if v416 then
            v427 = false
            v415 = true
        end

        v416 = false

        if v415 then
            if v427 then
                v419 = false
            else
                v416 = true
            end
        end

        v415 = false

        local v432

        if v416 then
            v432 = v409(v421.text)

            if v432 ~= nil then
                v415 = true
            else
                v419 = false
            end
        end

        if v415 then
            v419 = false
            t68[v401(v432)] = true
        end
    until v419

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

local function v433(p105, p106) -- line: 1909
    -- upvalues: v401 (copy)
    if p105 == nil then
        return nil
    end

    local v434 = v401(p106)
    local v435 = p105.scripts[v434]

    if v435 ~= nil then
        return v435
    end

    for v436, v437 in p105.scripts do
        if v401(v436) == v434 then
            return v437
        end
    end

    return nil
end

local function getScriptWorkspaceDependencyNames(p107, p108) -- line: 1926
    -- upvalues: getScriptRequiredScriptNames (copy), v433 (copy)
    local t69 = {}
    local t70 = {}

    for v438 in getScriptRequiredScriptNames(p107) do
        table.insert(t70, v438)
    end

    while #t70 ~= 0 do
        local v439 = #t70
        local v440 = t70[v439]

        t70[v439] = nil

        if t69[v440] == nil then
            t69[v440] = true

            local v441 = v433(p108, v440)

            if v441 ~= nil then
                for v442 in getScriptRequiredScriptNames(v441) do
                    if t69[v442] == nil then
                        table.insert(t70, v442)
                    end
                end
            end
        end
    end

    return t69
end

local function didScriptWorkspaceDependenciesChange(p109, p110, p111) -- line: 1955
    -- upvalues: v433 (copy), getScriptWorkspaceDependencyNames (copy)
    local v443 = getScriptWorkspaceDependencyNames(p109, p110)

    for v444 in getScriptWorkspaceDependencyNames(p109, p111) do
        v443[v444] = true
    end

    for v445 in v443 do
        if v433(p110, v445) ~= v433(p111, v445) then
            return true
        end
    end

    return false
end

v409 = function(p112) -- line: 1975
    local v446 = string.gsub(p112, "^%s*(.-)%s*$", "%1")
    local v447 = string.sub(v446, 1, 1)

    return if (v447 == "\"" or v447 == "'") and string.sub(v446, -1) == v447 then string.sub(v446, 2, -2) else nil
end

local v448, v449, v450
local t71 = {}
local t72 = {}

v260 = function(p113, p114, p115) -- line: 1988
    -- upvalues: sliceByOffset (copy)
    local v451 = p114[p115 + 1]
    local v454 = math.clamp(math.floor(v451.startOffset), 0, #p113)

    while v454 > 0 and string.byte(p113, v454) ~= 10 do
        v454 -= 1
    end

    local v455 = sliceByOffset(p113, v454, v451.startOffset)

    if string.gsub(v455, "^%s*(.-)%s*$", "%1") == "" then
        return true
    end

    local v456 = false
    local v457 = p115 - 1
    local v458

    while true do
        if v456 then
            v457 -= 1
        else
            v456 = true
        end

        if v457 >= 0 then
            local text = p114[v457 + 1].text

            v458 = string.gsub(text, "^%s*(.-)%s*$", "%1")

            if v458 == "" then
                continue
            end
        else
            v458 = nil
        end

        break
    end

    if v458 == "do" or v458 == "then" or v458 == "else" or v458 == ";" or v458 == ")" then
        return true
    end

    return v458 == "repeat"
end

local function v459(p116, p117) -- line: 2017
    local v460 = p117 - 1

    while v460 >= 0 do
        local text = p116[v460 + 1].text

        if string.gsub(text, "^%s*(.-)%s*$", "%1") == "" then
            v460 -= 1
            continue
        end

        break
    end

    local v461 = p116[v460 + 1]

    if v461 ~= nil then
        v461 = v461.text
    end

    local v462 = v461 ~= "local"

    if v462 then
        local v463 = p116[v460 + 1]

        v462 = not ((if v463 == nil then v463 else v463.type) == "keyword" and v463.text == "const")
    end

    if v462 then
        return nil
    end

    local v464 = p117 + 1

    while true do
        if v464 < #p116 then
            local text = p116[v464 + 1].text

            if string.gsub(text, "^%s*(.-)%s*$", "%1") == "" then
                v464 += 1
                continue
            end
        end

        break
    end

    return p116[v464 + 1]
end

local function v465(p118, p119, p120, p121) -- line: 2039
    local v466 = p119[p120 + 1]

    if v466 == nil then
        return nil
    end

    local v469 = math.min(#p118, p121, v466.endOffset + 4096)
    local v470 = 0
    local v471 = 0
    local v472 = 0
    local v473 = p120 + 1
    local v474 = false

    while true do
        if v474 then
            v473 += 1
        else
            v474 = true
        end

        if not (v473 < #p119) then
            return nil
        end

        local v475 = p119[v473 + 1]

        if v469 <= v475.startOffset then
            return nil
        end

        if v475.type ~= "string" then
            local n20 = 1
            local v476 = false

            while true do
                if v476 then
                    n20 += 1
                else
                    v476 = true
                end

                if n20 <= #v475.text then
                    local v477 = v475.startOffset + n20 - 1

                    if v469 <= v477 then
                        break
                    end

                    local v478 = string.sub(v475.text, n20, n20)

                    if v470 == 0 and v471 == 0 and v472 == 0 and (v478 == "\n" or v478 == ";") then
                        return v477
                    end

                    if v475.type ~= "comment" then
                        if v478 == "(" then
                            v470 += 1
                        elseif v478 == ")" then
                            v470 = math.max(0, v470 - 1)
                        elseif v478 == "[" then
                            v471 += 1
                        elseif v478 == "]" then
                            v471 = math.max(0, v471 - 1)
                        elseif v478 == "{" then
                            v472 += 1
                        elseif v478 == "}" then
                            v472 = math.max(0, v472 - 1)
                        end
                    end

                    continue
                end

                break
            end
        end
    end
end

local function v482(p122, p123, p124) -- line: 2110
    -- upvalues: v31 (copy), getScriptSignatureContext (copy)
    local v483 = getScriptSignatureContext(p122, p123, p124)

    if v483 ~= nil then
        local parameters = v483.parameters

        if parameters ~= nil then
            v483 = parameters[v483.activeParameter + 1]

            if v483 ~= nil then
                v483 = v483.type
            end
        else
            v483 = parameters
        end
    end

    if v483 == nil then
        return {}
    end

    return (v31(v483))
end

local v484

local function v485(p125, p126, p127, p128, p129, p130, p131) -- line: 2126
    -- upvalues: sliceByOffset (copy), v12 (copy), v130 (ref), v131 (ref), v133 (copy), v242 (copy), v260 (ref), v328 (ref), v459 (copy), v465 (copy), v482 (copy), v484 (ref)
    local v486 = p128 ~= nil and p128
    local v487 = v486 or p130 ~= nil
    local t73 = {}

    table.insert(t73, {
        declarations = {}
    })

    local t75 = {}

    local function v488(p132, p133) -- line: 2136
        -- upvalues: p126 (copy), p127 (copy)
        local t76 = {}
        local n21 = 0
        local n22 = 0
        local n23 = 0
        local n24 = 0
        local v489 = true
        local v490 = false
        local v491 = p132
        local v492 = false

        while true do
            if v492 then
                v491 += 1
            else
                v492 = true
            end

            local v493, v494

            if v491 < #p127 then
                v493 = p127[v491 + 1]

                if v493.startOffset >= p126 then
                    v494 = true
                elseif v493.type == "iden" then
                    local text = v493.text

                    v494 = string.gsub(text, "^%s*(.-)%s*$", "%1") == "" and string.find(v493.text, "\n", 1, true) ~= nil and not v489
                else
                    v494 = false
                end
            else
                v494 = true
            end

            if v494 then
                break
            end

            local v495 = n21 == 0 and n22 == 0 and n23 == 0 and n24 == 0

            if v495 and p133[v493.text] ~= nil then
                break
            end

            local v496 = v489

            if v495 and v489 then
                local text = v493.text

                if string.match(text, "^[%a_][%w_]*$") ~= nil then
                    local t77 = {
                        kind = "local",
                        name = v493.text,
                        startOffset = v493.startOffset
                    }

                    v496 = false
                    table.insert(t76, t77)
                end
            end

            v489 = v496

            if v493.type == "operator" then
                local n25 = 1
                local v497 = false
                local v498

                while true do
                    if v497 then
                        n25 += 1
                    else
                        v497 = true
                    end

                    if n25 <= #v493.text then
                        local v499 = string.sub(v493.text, n25, n25)
                        local v500 = n21 == 0 and n22 == 0 and n23 == 0 and n24 == 0

                        if not v500 or p133[v499] == nil then
                            local v501 = if v500 then v499 == "," else nil

                            if not v500 or not v501 then
                                if v499 == "(" then
                                    n21 += 1
                                elseif v499 == ")" then
                                    n21 = math.max(0, n21 - 1)
                                elseif v499 == "[" then
                                    n22 += 1
                                elseif v499 == "]" then
                                    n22 = math.max(0, n22 - 1)
                                elseif v499 == "{" then
                                    n23 += 1
                                elseif v499 == "}" then
                                    n23 = math.max(0, n23 - 1)
                                elseif v499 == "<" then
                                    n24 += 1
                                elseif v499 == ">" then
                                    n24 = math.max(0, n24 - 1)
                                end
                            else
                                v489 = true
                            end

                            continue
                        end

                        v498 = true
                    else
                        v498 = v490
                    end

                    break
                end

                if v498 then
                    break
                end

                v490 = v498
            end
        end

        return t76
    end

    local n26 = 0
    local v506 = false

    while true do
        if v506 then
            n26 += 1
        else
            v506 = true
        end

        if n26 < #p127 then
            local v507 = p127[n26 + 1]

            if p126 <= v507.startOffset then
                break
            end

            if v507.text ~= "local" and not ((if v507 == nil then v507 else v507.type) == "keyword" and v507.text == "const") then
                if v507.text == "for" then
                    local v508 = n26 + 1
                    local v509 = false
                    local v510

                    while true do
                        if v509 then
                            v508 += 1
                        else
                            v509 = true
                        end

                        if v508 < #p127 then
                            local v511 = p127[v508 + 1]

                            if p126 <= v511.startOffset or v511.text == "in" then
                                v510 = false
                                break
                            end

                            if v511.text == "=" then
                                v510 = true
                                break
                            end

                            continue
                        end

                        v510 = false
                        break
                    end

                    local t78 = {}

                    for _, v512 in v488(n26 + 1, {
                            ["="] = true,
                            ["in"] = true
                        }) do
                        local name = v512.name
                        local v513 = v512

                        if v510 then
                            v513 = {}

                            for v514, v515 in v512 do
                                v513[v514] = v515
                            end

                            v513.typeName = "number"
                        end

                        t78[name] = v513

                        if v510 and p131 ~= nil then
                            p131[v512.startOffset] = "number"
                        end
                    end

                    table.insert(t75, {
                        declarations = t78,
                        parentDepth = #t73
                    })
                elseif v507.text == "while" then
                    table.insert(t75, {
                        declarations = {},
                        parentDepth = #t73
                    })
                elseif v507.text == "function" then
                    local v516 = v130(p125, p127, n26, p126)
                    local v517 = if v516 == nil then nil else v131(p125, p127, n26, v516.openOffset)

                    if v517 ~= nil then
                        local path = v517.path

                        if string.match(path, "^[%a_][%w_]*$") ~= nil and v459(p127, n26) == nil then
                            local t81 = {
                                {
                                    kind = "local",
                                    name = v517.path,
                                    startOffset = v517.startOffset
                                }
                            }
                            local declarations = t73[#t73 - 1 + 1].declarations

                            for _, v518 in t81 do
                                declarations[v518.name] = v518
                            end
                        end
                    end

                    local t82 = {}
                    local v519 = v242(p125, p127, n26, p126)
                    local v520 = if v517 == nil then nil else string.match(v517.path, "^(.-):[%a_][%w_]*$")
                    local v521 = v517 == nil

                    if not v521 then
                        local v522 = v519[1]

                        if v522 ~= nil then
                            v522 = v522.name
                        end

                        v521 = v522 ~= "self"
                    end

                    local v523 = if v521 then nil else string.match(v517.path, "^(.-)%.[%a_][%w_]*$")

                    if v520 ~= nil then
                        v523 = v520
                    end

                    local v524, v525

                    if v517 ~= nil then
                        if v487 then
                            v524 = p129 or v133(p125, nil, nil, v12)
                            v525 = false
                        else
                            v525 = true
                        end
                    else
                        v525 = true
                    end

                    local v526 = if v525 then nil else v524[string.gsub(v517.path, ":", ".")]
                    local parameters

                    if v526 ~= nil then
                        parameters = v526.parameters

                        if parameters ~= nil then
                            local function v527(p134) -- line: 2384
                                return p134.name == "self"
                            end

                            local v528

                            for v529, v530 in parameters do
                                local _ = v529 - 1

                                if v530.name == "self" == true then
                                    v528 = v530
                                    break
                                end

                                v528 = nil
                            end

                            parameters = if v528 ~= nil then v528.type else v528
                        end
                    else
                        parameters = v526
                    end

                    local v531, v532

                    if v523 ~= nil then
                        if v487 then
                            if p130 ~= nil then
                                v531 = if parameters ~= nil then parameters else v523
                            else
                                v531 = v484(sliceByOffset(p125, 0, v507.startOffset), v523)

                                if v531 ~= nil then
                                    v531 = v531.typeName
                                end
                            end

                            v532 = false
                        else
                            v532 = true
                        end
                    else
                        v532 = true
                    end

                    local v533 = if v532 then nil else v531

                    if v520 ~= nil then
                        t82.self = {
                            kind = "parameter",
                            name = "self",
                            startOffset = v507.startOffset,
                            typeName = v533
                        }
                    end

                    local v534 = if v486 then p130 == nil else nil
                    local v535 = if not v486 or not v534 then {} else v482(p125, v507.startOffset, p127)
                    local n27 = 0
                    local v536 = false

                    while true do
                        if v536 then
                            n27 += 1
                        else
                            v536 = true
                        end

                        if n27 < #v519 then
                            local v537 = v519[n27 + 1]
                            local parameters

                            if v526 ~= nil then
                                parameters = v526.parameters

                                if parameters ~= nil then
                                    local v538

                                    for v539, v540 in parameters do
                                        local _ = v539 - 1

                                        if v540.name == v537.name == true then
                                            v538 = v540
                                            break
                                        end

                                        v538 = nil
                                    end

                                    parameters = v538
                                end
                            else
                                parameters = v526
                            end

                            local name = v537.name
                            local t83 = {
                                kind = "parameter",
                                name = v537.name,
                                startOffset = v537.startOffset
                            }

                            if v487 then
                                local v541 = if p130 == nil then p130 else p130[v537.startOffset]
                                local v542, v543

                                if v541 ~= nil then
                                    v543 = v541
                                else
                                    local v544 = v328(v537.typeName, p125)

                                    if v544 ~= nil then
                                        v543 = v544
                                    else
                                        v542 = if parameters ~= nil then parameters.type else parameters
                                        v543 = v328(v542, p125)

                                        if v543 == nil then
                                            v543 = v328(v535[n27 + 1], p125)

                                            if v543 == nil then
                                                v543 = if v537.name == "self" then v533 else nil
                                            end
                                        end
                                    end
                                end

                                t83.typeName = v543
                            else
                                t83.typeName = nil
                            end

                            t82[name] = t83
                            continue
                        end

                        break
                    end

                    if p131 ~= nil then
                        for _, v545 in t82 do
                            if v545.typeName ~= nil then
                                p131[v545.startOffset] = v545.typeName
                            end
                        end
                    end

                    table.insert(t73, {
                        closesWith = "end",
                        declarations = t82
                    })
                elseif v507.text == "if" and v260(p125, p127, n26) then
                    table.insert(t73, {
                        closesWith = "end",
                        kind = "if",
                        declarations = {}
                    })
                elseif v507.text == "else" or v507.text == "elseif" then
                    local v546 = t73[#t73 - 1 + 1]

                    if v546.kind == "if" then
                        table.clear(v546.declarations)
                    end
                elseif v507.text == "do" then
                    local v547 = t75[#t75 - 1 + 1]

                    if (if v547 == nil then v547 else v547.parentDepth) == #t73 then
                        t75[#t75] = nil
                        table.insert(t73, {
                            closesWith = "end",
                            declarations = v547.declarations
                        })
                    else
                        table.insert(t73, {
                            closesWith = "end",
                            declarations = {}
                        })
                    end
                elseif v507.text == "repeat" then
                    table.insert(t73, {
                        closesWith = "until",
                        declarations = {}
                    })
                elseif v507.text == "end" then
                    local v548 = t73[#t73 - 1 + 1]

                    if v548 ~= nil and v548.closesWith == v507.text then
                        t73[#t73] = nil
                    end
                elseif v507.text == "until" then
                    local v549 = v465(p125, p127, n26, p126)
                    local v550 = t73[#t73 - 1 + 1]
                    local v551 = v549 ~= nil and v549 < p126

                    v551 = v551 and (if v550 == nil then v550 else v550.closesWith) == "until"

                    if v551 then
                        t73[#t73] = nil
                    end
                end
            else
                local v552 = n26 + 1

                while true do
                    if v552 < #p127 then
                        local text = p127[v552 + 1].text

                        if string.gsub(text, "^%s*(.-)%s*$", "%1") == "" then
                            v552 += 1
                            continue
                        end
                    end

                    break
                end

                local v553 = p127[v552 + 1]

                if v553 ~= nil then
                    v553 = v553.text
                end

                local v554 = if v553 == "function" then v552 else nil

                if v554 ~= nil then
                    v552 = v554 + 1

                    while true do
                        if v552 < #p127 then
                            local text = p127[v552 + 1].text

                            if string.gsub(text, "^%s*(.-)%s*$", "%1") == "" then
                                v552 += 1
                                continue
                            end
                        end

                        break
                    end
                end

                local v555 = if v554 == nil then nil else p127[v552 + 1]
                local t89 = if v555 == nil or not (v555.startOffset < p126) then nil else {
                    kind = "local",
                    name = v555.text,
                    startOffset = v555.startOffset
                }
                local v556 = false

                if t89 ~= nil then
                    local name = t89.name

                    v556 = string.match(name, "^[%a_][%w_]*$") ~= nil
                end

                if v556 then
                    local t90 = {
                        t89
                    }
                    local declarations = t73[#t73 - 1 + 1].declarations

                    for _, v557 in t90 do
                        declarations[v557.name] = v557
                    end
                else
                    local v558 = v488(n26 + 1, {
                        ["="] = true
                    })
                    local declarations = t73[#t73 - 1 + 1].declarations

                    for _, v559 in v558 do
                        declarations[v559.name] = v559
                    end
                end
            end

            continue
        end

        break
    end

    return t73
end

local function v560(p135, p136) -- line: 2580
    local v561 = #p135 - 1
    local v562 = false
    local v563

    repeat
        if v562 then
            v561 -= 1
        else
            v562 = true
        end

        if not (v561 >= 0) then
            return nil
        end

        v563 = p135[v561 + 1].declarations[p136]
    until v563 ~= nil

    return v563
end

local function v564(p137, p138) -- line: 2603
    -- upvalues: scanScriptTokens (copy), sliceByOffset (copy), v485 (copy), v560 (copy)
    if string.match(p137, "%f[%w_]" .. p138 .. "%f[^%w_]") == nil then
        return false
    end

    local v566 = sliceByOffset(p137, (math.max(0, #p137 - 16384)))
    local v567 = scanScriptTokens(v566)

    return v560(v485(v566, #v566, v567), p138) ~= nil
end

local function v568(p139, p140, p141, p142) -- line: 2611
    -- upvalues: v12 (copy), v133 (copy), v330 (copy), v448 (ref), v449 (ref), v450 (ref), t71 (ref), t72 (copy), v485 (copy)
    local v569 = if (if p142 == nil then p142 else p142.source) == p139 then p142 else nil

    if p141 == v448 and p140 == v449 and v569 == v450 then
        return t71
    end

    local t91 = {}
    local t92 = {}
    local v570 = v569 == nil and #p139 > 16384
    local v571 = if v569 == nil then v569 else v569.signatures

    if v571 == nil then
        v571 = if v570 then t72 else v133(p139, nil, nil, v12)
    end

    local v572 = if not v570 then v330(p139, p141, if v569 == nil then v569 else v569.annotations, if v569 == nil then v569 else v569.signatures, v12) else nil

    for _, v575 in v485(p139, p140, p141, false, v571) do
        for v576 in v575.declarations do
            if t92[v576] == nil then
                t92[v576] = true

                local v577 = v571[v576]
                local v578 = if v572 == nil then v572 else v572.tables[v576]
                local t93 = {
                    kind = "Variable",
                    label = v576
                }
                local v579 = if v577 == nil then v577 else v577.description

                if v579 == nil then
                    v579 = if v578 ~= nil then v578.description else v578
                end

                t93.description = v579

                if v577 ~= nil then
                    v577 = v577.deprecated
                end

                if v577 ~= nil then
                    v578 = v577
                elseif v578 ~= nil then
                    v578 = v578.deprecated
                end

                t93.deprecated = v578
                table.insert(t91, t93)
            end
        end
    end

    v448 = p141
    v449 = p140
    v450 = v569
    t71 = t91

    return t91
end

local function v580(p143, p144, p145) -- line: 2702
    -- upvalues: resolveScriptAnnotationType (copy)
    local v581 = resolveScriptAnnotationType(p143, p144)

    if p145 == nil then
        return v581
    end

    local n28 = 0
    local v582 = false

    while true do
        if v582 then
            n28 += 1
        else
            v582 = true
        end

        if n28 < 4 then
            local v583 = v581

            for _, v584 in p145.scripts do
                v583 = resolveScriptAnnotationType(v584, v583)
            end

            if v583 == v581 then
                v581 = v583
                break
            end

            v581 = v583
            continue
        end

        break
    end

    return v581
end

local function v585(p146, p147, p148) -- line: 2730
    -- upvalues: getScriptAnnotationEnumValues (copy), v580 (copy)
    local t94 = {}
    local v586 = v580(p146, p147, p148)

    local function v587(p149) -- line: 2733
        -- upvalues: p147 (copy), t94 (copy), v586 (copy), getScriptAnnotationEnumValues (copy)
        for _, v588 in { p147, v586 } do
            local v589 = getScriptAnnotationEnumValues(p149, v588)

            if v589 ~= nil then
                for v590 in v589 do
                    t94[v590] = true
                end
            end
        end
    end

    v587(p146)

    if p148 ~= nil then
        for _, v591 in p148.scripts do
            v587(v591)
        end
    end

    return if next(t94) ~= nil then t94 else nil
end

v328 = function(p150, p151, p152) -- line: 2751
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy), v580 (copy)
    if p150 == nil then
        return nil
    end

    local v592 = if p151 == nil then p150 else v580(p151, p150, p152)
    local v593

    for _, v594 in splitScriptAnnotationTypeTopLevel(v592, "|") do
        local v595 = string.gsub(v594, "^%s*(.-)%s*$", "%1")

        if v595 ~= "nil" then
            if v595 == "unknown" or v595 == "any" then
                return nil
            end

            if string.sub(v595, -1) == "?" then
                local v596 = string.sub(v595, 1, -2)

                v595 = string.gsub(v596, "^%s*(.-)%s*$", "%1")
            end

            if v595 ~= "" then
                if v593 ~= nil and v593 ~= v595 then
                    return nil
                end

                v593 = v595
            end
        end
    end

    return v593
end

local function v597(p153, p154) -- line: 2778
    -- upvalues: scanScriptTokensCancellable (copy)
    local v598 = p153.expressionTokens[p154]

    if v598 ~= nil then
        return v598
    end

    local v599 = scanScriptTokensCancellable(p154, p153.checkpoint)

    if v599 ~= nil then
        p153.expressionTokens[p154] = v599
    end

    return v599
end

local function v600(p155, p156, p157, p158) -- line: 2793
    -- upvalues: v130 (ref), v131 (ref), v132 (ref), v242 (copy)
    local t95 = {}
    local n29 = 0
    local v601 = false

    while true do
        if v601 then
            n29 += 1
        else
            v601 = true
        end

        if not (n29 < #p156) then
            return t95
        end

        if p158() then
            local v602 = p156[n29 + 1]

            if v602.text == "function" then
                local v603 = v130(p155, p156, n29)

                if (if v603 == nil then v603 else v603.closeOffset) ~= nil then
                    local v604 = v131(p155, p156, n29, v603.openOffset) or v132(p155, v602)

                    if v604 ~= nil then
                        local v605 = p157[string.gsub(v604.path, ":", ".")]

                        if v605 ~= nil then
                            for _, v606 in (v242(p155, p156, n29, v603.closeOffset + 1)) do
                                if not p158() then
                                    return nil
                                end

                                local parameters = v605.parameters

                                if parameters ~= nil then
                                    local v607

                                    for v608, v609 in parameters do
                                        local _ = v608 - 1

                                        if v609.name == v606.name == true then
                                            v607 = v609
                                            break
                                        end

                                        v607 = nil
                                    end

                                    parameters = v607
                                end

                                local typeName = v606.typeName

                                if typeName ~= nil then
                                    parameters = typeName
                                elseif parameters ~= nil then
                                    parameters = parameters.type
                                end

                                if parameters ~= nil and parameters ~= "any" and parameters ~= "unknown" then
                                    t95[v606.startOffset] = parameters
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

local function v610(p159, p160) -- line: 2872
    -- upvalues: sliceByOffset (copy)
    local v613 = math.clamp(math.floor(p160), 0, #p159.source)
    local v614 = p159.sourcePrefixes[v613]

    if v614 ~= nil then
        return v614
    end

    local v615 = sliceByOffset(p159.source, 0, v613)

    p159.sourcePrefixes[v613] = v615

    return v615
end

local function v616(p161, p162) -- line: 2882
    -- upvalues: v485 (copy)
    local v619 = math.clamp(math.floor(p162), 0, #p161.source)
    local v620 = p161.scopesByOffset[v619]

    if v620 ~= nil then
        return v620
    end

    local v621 = v485(p161.source, v619, p161.tokens, false, p161.signatures, p161.parameterTypesByOffset)

    p161.scopesByOffset[v619] = v621

    return v621
end

local function v622(p163) -- line: 2893
    -- upvalues: v485 (copy)
    if p163.declarationTypes ~= nil then
        return p163.declarationTypes
    end

    local t96 = {}

    v485(p163.source, #p163.source, p163.tokens, false, p163.signatures, p163.parameterTypesByOffset, t96)
    p163.declarationTypes = t96

    return t96
end

local function v623(p164, p165, p166) -- line: 2902
    -- upvalues: v485 (copy), v560 (copy)
    local v626 = math.clamp(math.floor(p165), 0, #p164.source)
    local v627 = tostring(v626) .. ":" .. p166
    local v628 = p164.visibleDeclarations[v627]

    if v628 == nil then
        local v629

        if p164.resolveVisibleDeclaration ~= nil then
            v629 = p164.resolveVisibleDeclaration(v626, p166)
        else
            local v632 = math.clamp(math.floor(v626), 0, #p164.source)
            local v633 = p164.scopesByOffset[v632]

            if v633 == nil then
                v633 = v485(p164.source, v632, p164.tokens, false, p164.signatures, p164.parameterTypesByOffset)
                p164.scopesByOffset[v632] = v633
            end

            v629 = v560(v633, p166)
        end

        local v634
        local v635 = v629

        if p164.resolveVisibleDeclaration == nil or v629 == nil then
        elseif v629.typeName == nil then
            if p164.declarationTypes ~= nil then
                v634 = p164.declarationTypes
            else
                v634 = {}
                v485(p164.source, #p164.source, p164.tokens, false, p164.signatures, p164.parameterTypesByOffset, v634)
                p164.declarationTypes = v634
            end

            local v636 = v634[v629.startOffset]

            if v636 ~= nil then
                v635 = {}

                for v637, v638 in v629 do
                    v635[v637] = v638
                end

                v635.typeName = v636
            end
        end

        if (if v635 == nil then v635 else v635.kind) == "parameter" and v635.typeName == nil then
            local v639 = p164.parameterTypesByOffset[v635.startOffset]

            if v639 ~= nil then
                local t97 = {}

                for v640, v641 in v635 do
                    t97[v640] = v641
                end

                v635 = t97
                t97.typeName = v639
            end
        end

        local visibleDeclarations = p164.visibleDeclarations

        if v635 ~= nil then
            visibleDeclarations[v627] = v635
        else
            visibleDeclarations[v627] = false
        end

        return v635
    end

    return if v628 ~= false then v628 else nil
end

local function v642(p167, p168, p169) -- line: 2952
    -- upvalues: v623 (copy)
    return v623(p167, p168, p169) ~= nil
end

local v643

v643 = function(p170, p171) -- line: 2956
    -- upvalues: v643 (ref), substituteScriptAnnotationType (copy)
    if p170 == nil then
        return nil
    end

    local t98 = {}

    for v644, v645 in p170 do
        t98[v644] = v645
    end

    local parameters = p170.parameters

    if parameters ~= nil then
        local v647 = table.create(#parameters)

        for v648, v649 in parameters do
            local _ = v648 - 1
            local t99 = {}

            for v650, v651 in v649 do
                t99[v650] = v651
            end

            t99.type = substituteScriptAnnotationType(v649.type, p171)
            v647[v648] = t99
        end

        parameters = v647
    end

    t98.parameters = parameters

    local returns = p170.returns

    if returns ~= nil then
        local v653 = table.create(#returns)

        for v654, v655 in returns do
            local _ = v654 - 1
            local t100 = {}

            for v656, v657 in v655 do
                t100[v656] = v657
            end

            t100.typeName = substituteScriptAnnotationType(v655.typeName, p171)
            v653[v654] = t100
        end

        returns = v653
    end

    t98.returns = returns
    t98.returnType = if p170.returnType == nil then nil else substituteScriptAnnotationType(p170.returnType, p171)

    local overloads = p170.overloads

    if overloads ~= nil then
        local v659 = table.create(#overloads)

        for v660, v661 in overloads do
            local _ = v660 - 1

            v659[v660] = v643(v661, p171) or v661
        end

        overloads = v659
    end

    t98.overloads = overloads

    return t98
end

v329 = function(p172, p173) -- line: 3025
    -- upvalues: v643 (ref), parseScriptAnnotationTypeApplication (copy), substituteScriptAnnotationType (copy)
    local v662 = parseScriptAnnotationTypeApplication(p173)

    if v662 == nil or #p172.genericParameters == 0 then
        return p172
    end

    local t101 = {}
    local n30 = 0
    local v663 = false

    while true do
        if v663 then
            n30 += 1
        else
            v663 = true
        end

        if not (n30 < #p172.genericParameters) then
            break
        end

        local v664 = p172.genericParameters[n30 + 1]
        local v665 = v662.arguments[n30 + 1]

        if v665 == nil then
            v665 = v664.constraintTypeName
        end

        if v665 ~= nil then
            t101[v664.name] = v665
        end
    end

    if next(t101) == nil then
        return p172
    end

    local function v666(p174) -- line: 3058
        -- upvalues: t101 (copy), v643 (ref), substituteScriptAnnotationType (copy)
        local t102 = {}

        for v667, v668 in p174 do
            t102[v667] = v668
        end

        t102.signature = v643(p174.signature, t101)
        t102.typeName = if p174.typeName == nil then nil else substituteScriptAnnotationType(p174.typeName, t101)

        return t102
    end

    local t103 = {}
    local t104 = {}

    for v669, v670 in p172.staticMembers do
        t103[v669] = v666(v670)
    end

    for v671, v672 in p172.instanceMembers do
        t104[v671] = v666(v672)
    end

    local t105 = {}

    for v673, v674 in p172 do
        t105[v673] = v674
    end

    t105.name = p173
    t105.parentName = if p172.parentName == nil then nil else substituteScriptAnnotationType(p172.parentName, t101)

    local parentNames = p172.parentNames
    local v676 = table.create(#parentNames)

    for v677, v678 in parentNames do
        local _ = v677 - 1

        v676[v677] = substituteScriptAnnotationType(v678, t101)
    end

    t105.parentNames = v676

    local indexFields = p172.indexFields

    local function v679(p175) -- line: 3097
        -- upvalues: t101 (copy), substituteScriptAnnotationType (copy)
        local t106 = {}

        for v680, v681 in p175 do
            t106[v680] = v681
        end

        t106.keyTypeName = substituteScriptAnnotationType(p175.keyTypeName, t101)
        t106.typeName = substituteScriptAnnotationType(p175.typeName, t101)

        return t106
    end

    local v683 = table.create(#indexFields)

    for v684, v685 in indexFields do
        v683[v684] = v679(v685, v684 - 1, indexFields)
    end

    t105.indexFields = v683

    local operators = p172.operators

    local function v686(p176) -- line: 3115
        -- upvalues: t101 (copy), substituteScriptAnnotationType (copy)
        local t107 = {}

        for v687, v688 in p176 do
            t107[v687] = v688
        end

        t107.parameterTypeName = if p176.parameterTypeName == nil then nil else substituteScriptAnnotationType(p176.parameterTypeName, t101)
        t107.returnTypeName = substituteScriptAnnotationType(p176.returnTypeName, t101)

        return t107
    end

    local v690 = table.create(#operators)

    for v691, v692 in operators do
        v690[v691] = v686(v692, v691 - 1, operators)
    end

    t105.operators = v690
    t105.staticMembers = t103
    t105.instanceMembers = t104

    return t105
end

local function getCustomTableForType(p177, p178, p179) -- line: 3135
    -- upvalues: v389 (ref), parseScriptAnnotationTypeApplication (copy), v12 (copy), v329 (ref), v330 (copy)
    local v693 = parseScriptAnnotationTypeApplication(p178)

    if v693 ~= nil then
        v693 = v693.name
    end

    if v693 == nil then
        v693 = p178
    end

    local v694 = v330(p177, nil, nil, nil, v12).types[v693]

    if v694 ~= nil then
        return v329(v389(v694, p179), p178)
    end

    if p179 ~= nil then
        for _, v695 in p179.scripts do
            local v696 = v330(v695, nil, nil, nil, v12).types[v693]

            if v696 ~= nil then
                return v329(v389(v696, p179), p178)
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

local function v697(p180) -- line: 3180
    local v698 = string.lower((string.gsub(p180, "^%s*(.-)%s*$", "%1")))

    if v698 == "bool" then
        return "boolean"
    end

    return v698
end

local function v699(p181, p182) -- line: 3184
    local v700 = string.lower((string.gsub(p182, "^%s*(.-)%s*$", "%1")))

    if v700 == "bool" then
        v700 = "boolean"
    end

    if p181 == "not" then
        return "boolean"
    end

    if p181 == "-" and (v700 == "number" or v700 == "vector2" or v700 == "vector3") then
        return p182
    end

    return if p181 == "#" and (v700 == "string" or v700 == "table" or string.sub(v700, -2) == "[]" or string.match(v700, "^%{%s*.-%s*%}$") ~= nil) then "number" else nil
end

local function v701(p183, p184, p185) -- line: 3197
    if p183 == "=="
        or p183 == "~="
        or p183 == "<"
        or p183 == ">"
        or p183 == "<="
        or p183 == ">=" then
        return "boolean"
    end

    local v702 = string.lower((string.gsub(p184, "^%s*(.-)%s*$", "%1")))

    if v702 == "bool" then
        v702 = "boolean"
    end

    local v703 = string.lower((string.gsub(p185, "^%s*(.-)%s*$", "%1")))

    if v703 == "bool" then
        v703 = "boolean"
    end

    if p183 == ".." and (v702 == "string" or v702 == "number") and (v703 == "string" or v703 == "number") then
        return "string"
    end

    if table.find({ "+", "-", "*", "/", "//", "%", "^" }, p183) ~= nil then
        if v702 == "number" and v703 == "number" then
            return "number"
        end

        if v702 == v703 and (v702 == "vector2" or v702 == "vector3") or (v702 == "vector2" or v702 == "vector3") and v703 == "number" then
            return p184
        end

        if v702 == "number" and (v703 == "vector2" or v703 == "vector3") then
            return p185
        end
    end

    return if (p183 == "+" or p183 == "-") and v702 == "cframe" and v703 == "vector3" then "CFrame" else nil
end

local function v704(p186, p187, p188, p189, p190) -- line: 3227
    -- upvalues: v328 (ref), getCustomTableForType (copy), t108 (copy)
    local v705 = t108[p188]

    if v705 == nil then
        v705 = p188
    end

    local v706 = getCustomTableForType(p186, p187, p190)

    if v706 ~= nil then
        local operators = v706.operators

        v706 = nil

        for v707, v708 in operators do
            local _ = v707 - 1
            local v709 = false

            if v708.operation == v705 then
                if v708.parameterTypeName == nil or p189 == nil then
                    v709 = true
                else
                    local v710 = v328(v708.parameterTypeName, p186, p190)
                    local v711 = v328(p189, p186, p190)

                    v709 = v710 == nil or v711 == nil or v710 == v711
                end
            end

            if v709 == true then
                v706 = v708
                break
            end

            v706 = nil
        end
    end

    if v706 ~= nil then
        v706 = v706.returnTypeName
    end

    return v706
end

local function v712(p191, p192, p193, p194) -- line: 3267
    -- upvalues: v328 (ref), getCustomTableForType (copy)
    local v713 = p194 == nil or p194
    local v714 = v328(p191, p192, p193)

    return if v714 ~= nil then {
        typeName = v714,
        instance = v713,
        customTable = getCustomTableForType(p192, v714, p193)
    } else nil
end

local v715

local function v716(p195, p196, p197, p198, p199) -- line: 3282
    -- upvalues: v715 (ref)
    local v717 = if p198 == nil then p197 else p198
    local v718

    if p195.customTable ~= nil then
        v718 = (if p195.instance then p195.customTable.instanceMembers else p195.customTable.staticMembers)[p196]

        if v718 == nil or not v715(v718, p197, v717, p199) then
            v718 = nil
        end
    end

    return v718
end

local function v719(p200, p201) -- line: 3293
    -- upvalues: v130 (ref), v131 (ref), v260 (ref)
    local t109 = {}
    local t110 = {}

    table.insert(t110, {
        offset = 0
    })

    local function v720() -- line: 3300
        -- upvalues: t109 (copy)
        local v721 = #t109 - 1
        local v722 = false

        repeat
            if v722 then
                v721 -= 1
            else
                v722 = true
            end

            if not (v721 >= 0) then
                return nil
            end
        until t109[v721 + 1].owner ~= nil

        return t109[v721 + 1].owner
    end

    local n31 = 0
    local n32 = 0
    local v723 = false

    while true do
        if v723 then
            n32 += 1
        else
            v723 = true
        end

        local v724 = false
        local v725 = false
        local v726 = false
        local v727 = false
        local v728 = false
        local v729 = false
        local v730 = false
        local v731 = false
        local v732 = false

        if n32 < #p201 then
            v724 = true
        else
            v732 = true
        end

        local v733

        if v724 then
            v733 = p201[n32 + 1]

            if v733.text == "function" then
                v726 = true
            else
                v725 = true
            end
        end

        v724 = false

        if v725 then
            if v733.text == "if" then
                v724 = true
            else
                v727 = true
            end
        end

        v725 = false

        if v724 then
            if v260(p200, p201, n32) then
                v725 = true
            else
                v727 = true
            end
        end

        v724 = false

        if v727 then
            if v733.text == "for" then
                v728 = true
            else
                v724 = true
            end
        end

        v727 = false

        if v724 then
            if v733.text == "while" then
                v728 = true
            else
                v727 = true
            end
        end

        v724 = false

        if v727 then
            if v733.text == "repeat" then
                v729 = true
            else
                v724 = true
            end
        end

        v727 = false

        if v724 then
            if v733.text == "do" then
                v730 = true
            else
                v727 = true
            end
        end

        v724 = false

        local text, v734, v735

        if v727 then
            text = v733.text
            v734 = t109[#t109 - 1 + 1]

            if v734 ~= nil then
                v724 = true
            else
                v735 = v734
                v731 = true
            end
        end

        if v724 then
            v735 = v734.closer
            v731 = true
        end

        v724 = false

        local v736

        if v731 then
            if text == v735 then
                v724 = true
            else
                v736 = n31
                v732 = false
            end
        end

        v731 = false

        local startOffset, v737

        if v724 then
            t109[#t109] = nil
            startOffset = v733.startOffset
            v737 = v720()

            if t110[#t110 - 1 + 1].owner == v737 then
                v736 = n31
                v732 = false
            else
                v731 = true
            end
        end

        v724 = false

        if v731 then
            table.insert(t110, {
                offset = startOffset,
                owner = v737
            })
            v736 = n31
            v732 = false
        end

        v731 = false

        if v730 then
            if n31 > 0 then
                v724 = true
            else
                v731 = true
            end
        end

        if v731 then
            table.insert(t109, {
                closer = "end"
            })
            v736 = n31
            v732 = false
        end

        v731 = false

        if v724 then
            v736 = n31 - 1
            v732 = false
        end

        v724 = false

        if v729 then
            table.insert(t109, {
                closer = "until"
            })
            v736 = n31
            v732 = false
        end

        if v728 then
            table.insert(t109, {
                closer = "end"
            })
            v736 = n31 + 1
            v732 = false
        end

        if v725 then
            table.insert(t109, {
                closer = "end"
            })
            v736 = n31
            v732 = false
        end

        local v738

        if v726 then
            v738 = v130(p200, p201, n32, #p200)

            if v738 ~= nil then
                v724 = true
            else
                v731 = true
            end
        end

        v726 = false

        local v739

        if v724 then
            v739 = v131(p200, p201, n32, v738.openOffset)
            v726 = true
        end

        v724 = false

        if v731 then
            v739 = nil
            v726 = true
        end

        v731 = false

        if v726 then
            if v739 ~= nil then
                v731 = true
            else
                v724 = true
            end
        end

        v726 = false

        local v740

        if v731 then
            v740 = string.match(v739.path, "^([%a_][%w_]*)[%.:][%a_][%w_]*$")
            v726 = true
        end

        if v724 then
            v740 = nil
            v726 = true
        end

        v724 = false

        local endOffset, v741

        if v726 then
            table.insert(t109, {
                closer = "end",
                owner = v740
            })
            endOffset = v733.endOffset
            v741 = v720()

            if t110[#t110 - 1 + 1].owner == v741 then
                v736 = n31
                v732 = false
            else
                v724 = true
            end
        end

        if v724 then
            table.insert(t110, {
                offset = endOffset,
                owner = v741
            })
            v736 = n31
            v732 = false
        end

        if v732 then
            break
        end

        n31 = v736
    end

    return t110
end

local function v742(p202, p203) -- line: 3390
    local v743 = 0
    local v744 = #p202 - 1
    local owner = nil

    while v743 <= v744 do
        local v746 = math.floor((v743 + v744) / 2)
        local v747 = p202[v746 + 1]

        if v747.offset <= p203 then
            owner = v747.owner
            v743 = v746 + 1
        else
            v744 = v746 - 1
        end
    end

    return owner
end

local function v748(p204) -- line: 3406
    -- upvalues: scanScriptTokens (copy), v719 (copy), v742 (copy)
    return (v742(v719(p204, scanScriptTokens(p204)), #p204))
end

local function v749(p205, p206) -- line: 3409
    -- upvalues: v742 (copy)
    local v750 = v742(p205.methodOwnerBoundaries, p206)

    if v750 == nil then
        v750 = false
    end

    return v750
end

local function v751(p207, p208, p209) -- line: 3416
    -- upvalues: getScriptAnnotationAnalysis (copy), parseScriptAnnotationTypeApplication (copy)
    local classes = getScriptAnnotationAnalysis(p207).classes
    local t119 = {}
    local v752 = classes[p208]

    if v752 ~= nil then
        for _, v753 in v752.parentNames do
            table.insert(t119, v753)
        end
    end

    local t120 = {}

    while true do
        if #t119 == 0 then
            return false
        end

        local v754 = #t119
        local v755 = t119[v754]

        t119[v754] = nil

        local v756 = parseScriptAnnotationTypeApplication(v755)

        if v756 ~= nil then
            v756 = v756.name
        end

        if v756 ~= nil then
            v755 = v756
        end

        if v755 == p209 then
            break
        end

        if t120[v755] == nil then
            t120[v755] = true

            local v757 = classes[v755]

            if v757 ~= nil then
                for _, v758 in v757.parentNames do
                    table.insert(t119, v758)
                end
            end
        end
    end

    return true
end

v715 = function(p210, p211, p212, p213) -- line: 3459
    -- upvalues: scanScriptTokens (copy), v719 (copy), v742 (copy), v751 (copy)
    local v759 = if p212 == nil then p211 else p212

    if p210.visibility == nil or p210.visibility == "public" then
        return true
    end

    if p211 == nil or p210.declaringSource == nil then
        return false
    end

    if p210.visibility == "package" then
        return p210.declaringSource == p211
    end

    if p210.declaringType == nil or p213 == nil and v759 == nil then
        return false
    end

    local v760 = if p213 == nil then v742(v719(v759, scanScriptTokens(v759)), #v759) elseif p213 ~= false then p213 else nil

    if v760 == nil then
        return false
    end

    if p210.visibility == "private" then
        return v760 == p210.declaringType
    end

    if v760 == p210.declaringType then
        return true
    end

    return (v751(p211, v760, p210.declaringType))
end

local function v761(p214, p215, p216, p217, p218) -- line: 3487
    -- upvalues: getScriptFunctionSignature (copy), v12 (copy), v133 (copy), v716 (copy)
    local v763 = v716(p214, p215, p216, if p217 == nil then p216 else p217, p218)

    if v763 ~= nil then
        v763 = v763.signature
    end

    if v763 ~= nil then
        return v763
    end

    local v764 = p214.typeName .. "." .. p215
    local instance = p214.instance

    if instance == nil then
        instance = false
    end

    if instance then
        return (getScriptFunctionSignature(v764, true))
    end

    local v765 = v133(p216, nil, nil, v12)[v764]

    if v765 == nil then
        v765 = getScriptFunctionSignature(v764)
    end

    return v765
end

local function v766(p219, p220, p221, p222) -- line: 3501
    -- upvalues: getScriptLanguageCompletions (copy), v715 (ref)
    local v767 = if p221 == nil then p220 else p221

    if p219.customTable == nil then
        return getScriptLanguageCompletions(p219.typeName, p219.instance)
    end

    local t121 = {}
    local v768 = if p219.instance then p219.customTable.instanceMembers else p219.customTable.staticMembers

    for _, v769 in v768 do
        if v715(v769, p220, v767, p222) then
            table.insert(t121, v769.completion)
        end
    end

    local function v770(p223, p224) -- line: 3516
        return string.lower(p223.label) < string.lower(p224.label)
    end

    table.sort(t121, v770)

    return t121
end

local function v771(p225, p226) -- line: 3522
    -- upvalues: sliceByOffset (copy)
    while true do
        if p226 < #p225 then
            local v773 = sliceByOffset(p225, p226, p226 + 1)

            if string.gsub(v773, "^%s*(.-)%s*$", "%1") == "" then
                p226 += 1
                continue
            end
        end

        break
    end

    return p226
end

local function v774(p227, p228) -- line: 3529
    -- upvalues: sliceByOffset (copy)
    local v775 = sliceByOffset(p227, p228, p228 + 1)

    if string.match(v775, "^[%a_]$") == nil then
        return nil
    end

    local v776 = p228 + 1

    while true do
        if v776 < #p227 then
            local v778 = string.byte(p227, v776 + 1)

            if v778 ~= nil and (v778 >= 48 and v778 <= 57 or v778 >= 65 and v778 <= 90 or v778 == 95 or v778 >= 97 and v778 <= 122) then
                v776 += 1
                continue
            end
        end

        break
    end

    return v776
end

local function v779(p229, p230, p231, p232) -- line: 3540
    -- upvalues: sliceByOffset (copy), v12 (copy), v168 (copy)
    local v780 = if p232 == nil then v12 else p232
    local v781 = sliceByOffset(p229, p230, p230 + 1)
    local v782 = if v781 == "(" then ")"
        elseif v781 == "[" then "]"
        elseif v781 == "{" then "}"
        else nil

    if v782 ~= nil then
        local v783 = 1
        local v784 = p230 + 1
        local v785 = false

        while true do
            if v785 then
                v784 += 1
            else
                v785 = true
            end

            if not (v784 < #p229) then
                return nil
            end

            if v784 % 128 ~= 0 or v780() then
                if not v168(p231, v784) then
                    local v786 = sliceByOffset(p229, v784, v784 + 1)

                    if v786 == v781 then
                        v783 += 1
                    elseif v786 == v782 then
                        v783 -= 1

                        if v783 == 0 then
                            return v784 + 1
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

local function v787(p233, p234) -- line: 3581
    -- upvalues: scanScriptTokens (copy), scanScriptTokensCancellable (copy), sliceByOffset (copy), v12 (copy), v168 (copy)
    local v788 = if p234 == nil then v12 else p234
    local v789 = string.gsub(p233, "^%s*(.-)%s*$", "%1")
    local v790 = if v788 == v12 then scanScriptTokens(v789) else scanScriptTokensCancellable(v789, v788)

    if v790 ~= nil then
        local v791 = 0
        local v792 = 0
        local v793 = 0
        local v794 = #v789 - 1
        local v795 = false

        while true do
            if v795 then
                v794 -= 1
            else
                v795 = true
            end

            if v794 >= 0 then
                if v794 % 128 == 0 and not v788() then
                    return nil
                end

                local v796, v797, v798

                if v168(v790, v794) then
                    v798 = v793
                    v796 = v791
                    v797 = v792
                else
                    local v799 = sliceByOffset(v789, v794, v794 + 1)

                    if v799 == ")" then
                        v798 = v793
                        v796 = v791 + 1
                        v797 = v792
                    elseif v799 == "(" and v791 > 0 then
                        v798 = v793
                        v796 = v791 - 1
                        v797 = v792
                    elseif v799 == "]" then
                        v796 = v791
                        v797 = v792 + 1
                        v798 = v793
                    elseif v799 == "[" and v792 > 0 then
                        v796 = v791
                        v797 = v792 - 1
                        v798 = v793
                    elseif v799 == "}" then
                        v796 = v791
                        v797 = v792
                        v798 = v793 + 1
                    elseif v799 ~= "{" or not (v793 > 0) then
                        if v791 == 0 and v792 == 0 and v793 == 0 and (v799 == "." or v799 == ":") then
                            local v800 = sliceByOffset(v789, 0, v794)
                            local v801 = string.gsub(v800, "^%s*(.-)%s*$", "%1")
                            local v802 = sliceByOffset(v789, v794 + 1)
                            local v803 = string.gsub(v802, "^%s*(.-)%s*$", "%1")

                            return if v801 ~= "" and string.match(v803, "^[%a_][%w_]*$") ~= nil then {
                                receiverExpression = v801,
                                member = v803,
                                separator = v799
                            } else nil
                        end

                        v798 = v793
                        v796 = v791
                        v797 = v792
                    else
                        v796 = v791
                        v797 = v792
                        v798 = v793 - 1
                    end
                end

                v791 = v796
                v792 = v797
                v793 = v798
                continue
            end

            break
        end
    end

    return nil
end

v181 = function(p235, p236) -- line: 3640
    -- upvalues: scanScriptTokens (copy), sliceByOffset (copy), v168 (copy)
    local v805 = math.clamp(p236, 0, #p235)
    local v807 = math.max(0, v805 - 4096)
    local v808 = sliceByOffset(p235, v807, v805)
    local v809 = scanScriptTokens(v808)
    local v810 = #v808

    while v810 > 0 do
        local v811 = sliceByOffset(v808, v810 - 1, v810)

        if string.gsub(v811, "^%s*(.-)%s*$", "%1") == "" then
            v810 -= 1
            continue
        end

        break
    end

    if v810 == 0 then
        return nil
    end

    local v812 = 0
    local v813 = 0
    local v814 = 0
    local v815 = v810
    local v816 = v810 - 1
    local v817 = false

    while true do
        if v817 then
            v816 -= 1
        else
            v817 = true
        end

        local v818 = false
        local v819 = false
        local v820 = false
        local v821 = false
        local v822 = false
        local v823 = false
        local v824 = false
        local v825 = false
        local v826 = false
        local v827 = false
        local v828 = false
        local v829 = false
        local v830 = false

        if v816 >= 0 then
            v818 = true
        else
            v830 = true
        end

        if v818 then
            if v168(v809, v816) then
                v820 = true
            else
                v819 = true
            end
        end

        v818 = false

        local v831

        if v819 then
            v831 = sliceByOffset(v808, v816, v816 + 1)

            if v831 == ")" then
                v821 = true
            else
                v818 = true
            end
        end

        v819 = false

        if v818 then
            if v831 == "(" then
                v819 = true
            else
                v822 = true
            end
        end

        v818 = false

        if v819 then
            if v812 > 0 then
                v818 = true
            else
                v822 = true
            end
        end

        v819 = false

        if v822 then
            if v831 == "]" then
                v823 = true
            else
                v819 = true
            end
        end

        v822 = false

        if v819 then
            if v831 == "[" then
                v822 = true
            else
                v824 = true
            end
        end

        v819 = false

        if v822 then
            if v813 > 0 then
                v819 = true
            else
                v824 = true
            end
        end

        v822 = false

        if v824 then
            if v831 == "}" then
                v825 = true
            else
                v822 = true
            end
        end

        v824 = false

        if v822 then
            if v831 == "{" then
                v824 = true
            else
                v826 = true
            end
        end

        v822 = false

        if v824 then
            if v814 > 0 then
                v822 = true
            else
                v826 = true
            end
        end

        v824 = false

        if v826 then
            if v812 > 0 then
                v827 = true
            else
                v824 = true
            end
        end

        v826 = false

        if v824 then
            if v813 > 0 then
                v827 = true
            else
                v826 = true
            end
        end

        v824 = false

        if v826 then
            if v814 > 0 then
                v827 = true
            else
                v824 = true
            end
        end

        v826 = false

        local v832, v833

        if v824 then
            v832 = string.byte(v808, v816 + 1)

            if v832 ~= nil then
                v826 = true
            else
                v833 = false
                v828 = true
            end
        end

        v824 = false

        if v826 then
            if v832 >= 48 then
                v824 = true
            else
                v829 = true
            end
        end

        v826 = false

        if v824 then
            if v832 <= 57 then
                v833 = true
                v828 = true
            else
                v829 = true
            end
        end

        v824 = false

        if v829 then
            if v832 >= 65 then
                v824 = true
            else
                v826 = true
            end
        end

        v829 = false

        if v824 then
            if v832 <= 90 then
                v833 = true
                v828 = true
            else
                v826 = true
            end
        end

        v824 = false

        if v826 then
            if v832 == 95 then
                v833 = true
                v828 = true
            else
                v824 = true
            end
        end

        v826 = false

        if v824 then
            if v832 >= 97 then
                v826 = true
            else
                v833 = false
                v828 = true
            end
        end

        v824 = false

        if v826 then
            if v832 <= 122 then
                v829 = true
            else
                v824 = true
            end
        end

        if v824 then
            v833 = false
            v828 = true
        end

        v824 = false

        if v829 then
            v833 = true
            v828 = true
        end

        v829 = false

        local v835, v836, v837

        if v828 then
            if v833 then
                v835 = v812
                v836 = v813
                v837 = v814
                v824 = true
            else
                v829 = true
            end
        end

        v828 = false

        if v829 then
            if v831 == "." then
                v835 = v812
                v836 = v813
                v837 = v814
                v824 = true
            else
                v828 = true
            end
        end

        if v828 then
            if v831 == ":" then
                v835 = v812
                v836 = v813
                v837 = v814
                v824 = true
            else
                v830 = true
            end
        end

        v828 = false

        local v838, v839, v840

        if v827 then
            v838 = v812
            v839 = v813
            v840 = v814
            v830 = false
        end

        if v822 then
            v835 = v812
            v836 = v813
            v837 = v814 - 1
            v824 = true
        end

        if v825 then
            v835 = v812
            v836 = v813
            v837 = v814 + 1
            v824 = true
        end

        if v819 then
            v835 = v812
            v836 = v813 - 1
            v837 = v814
            v824 = true
        end

        if v823 then
            v835 = v812
            v836 = v813 + 1
            v837 = v814
            v824 = true
        end

        if v818 then
            v835 = v812 - 1
            v836 = v813
            v837 = v814
            v824 = true
        end

        if v821 then
            v835 = v812 + 1
            v836 = v813
            v837 = v814
            v824 = true
        end

        if v824 then
            v838 = v835
            v839 = v836
            v840 = v837
            v830 = false
        end

        v824 = false

        if v820 then
            if v812 == 0 then
                v828 = true
            else
                v824 = true
            end
        end

        v820 = false

        if v828 then
            if v813 == 0 then
                v820 = true
            else
                v824 = true
            end
        end

        if v820 then
            if v814 == 0 then
                v830 = true
            else
                v824 = true
            end
        end

        if v824 then
            v838 = v812
            v839 = v813
            v840 = v814
            v830 = false
        end

        if v830 then
            break
        end

        v815 = v816
        v812 = v838
        v813 = v839
        v814 = v840
    end

    local v841 = sliceByOffset(v808, v815, v810)
    local v842 = string.gsub(v841, "^%s*(.-)%s*$", "%1")

    return if v842 ~= "" then {
        expression = v842,
        startOffset = v807 + v815
    } else nil
end

local v843, inferScriptVariableResolvedTypeAtOffset, v844, v845

v484 = function(p237, p238, p239, p240, p241, p242, p243, p244) -- line: 3707
    -- upvalues: v389 (ref), getScriptFunctionSignature (copy), getScriptLanguageMember (copy), hasScriptLanguageType (copy), scanScriptTokens (copy), scanScriptTokensCancellable (copy), sliceByOffset (copy), getScriptInlineAsAnnotation (copy), specializeScriptFunctionSignature (copy), v8 (copy), v12 (copy), v14 (copy), v133 (copy), v168 (copy), v328 (ref), v330 (copy), v409 (ref), v433 (copy), v484 (ref), v564 (copy), v580 (copy), v623 (copy), getCustomTableForType (copy), v699 (copy), v701 (copy), v704 (copy), v712 (copy), v716 (copy), v742 (copy), v771 (copy), v774 (copy), v779 (copy), v843 (ref), inferScriptVariableResolvedTypeAtOffset (ref), v844 (ref), v845 (ref)
    local v846 = p239
    local v847 = p240
    local v848 = p242
    local v849 = p244
    local v850 = p239

    if p239 == nil then
        v846 = 0
        v850 = 0
    end

    local v851 = p240

    if p240 == nil then
        v847 = p237
        v851 = p237
    end

    if p242 ~= nil then
        v851 = p242
    else
        v848 = v851
    end

    local v852 = p244

    if p244 == nil then
        v852 = #p237
        v849 = v852
    end

    if v850 > 6 or p243 ~= nil and not p243.checkpoint() then
        return nil
    end

    local v853 = string.gsub(p238, "^%s*(.-)%s*$", "%1")

    if v853 ~= "" then
        local v854 = v8(v853)

        if v854 ~= nil then
            return (v712(v854, v851, p241))
        end

        if v853 == "nil" then
            return (v712("nil", v851, p241))
        end

        local v855, v856, v857

        if string.sub(v853, 1, 1) == "{" and string.sub(v853, -1) == "}" then
            v855 = function(p245) -- line: 3735
                -- upvalues: v846 (ref), v847 (ref), v848 (ref), v849 (ref), p237 (copy), p241 (copy), p243 (copy), v484 (ref)
                local v858 = v484(p237, p245, v846 + 1, v847, p241, v848, p243, v849)

                if v858 ~= nil then
                    v858 = v858.typeName
                end

                return v858
            end

            v856 = if p243 ~= nil then p243.checkpoint else p243
            v857 = false
        else
            v857 = true
        end

        local v859

        if not v857 then
            v859 = v843(v853, v855, v856)

            if v859 == nil then
                v859 = "table"
            end

            return (v712(v859, v848, p241))
        end

        v859 = getScriptInlineAsAnnotation(v853)

        local v860

        if v859 ~= nil then
            v860 = sliceByOffset(v853, 0, v859.startOffset)

            if string.gsub(v860, "^%s*(.-)%s*$", "%1") ~= "" then
                v860 = sliceByOffset(v853, v859.endOffset)

                if string.gsub(v860, "^%s*(.-)%s*$", "%1") == "" then
                    return (v712(v859.typeName, v851, p241))
                end
            end
        end

        if string.match(v853, "^not%s+(.+)$") ~= nil then
            return (v712("boolean", v851, p241))
        end

        v859 = sliceByOffset(v853, 0, 1)

        local typeName, v861, v862, v863, v864

        if v859 == "-" or v859 == "#" then
            v863 = v484
            v861 = sliceByOffset(v853, 1)
            v863 = v863(p237, string.gsub(v861, "^%s*(.-)%s*$", "%1"), v850 + 1, v847, p241, v851, p243, v852)

            if v863 ~= nil then
                v864 = v704
                typeName = v863.typeName
                v862 = if v859 == "-" then "unm" else "len"
                v857 = false
            else
                v857 = true
            end

            if v857 then
                v864 = nil
            else
                v864 = v864(v851, typeName, v862, nil, p241)

                if v864 == nil then
                    v864 = v699(v859, v863.typeName)
                end
            end

            if v864 ~= nil then
                return (v712(v864, v851, p241))
            end
        end

        local v865

        if p243 ~= nil then
            v860 = p243.expressionTokens[v853]

            if v860 ~= nil then
                v857 = true
            else
                v865 = scanScriptTokensCancellable(v853, p243.checkpoint)

                if v865 ~= nil then
                    p243.expressionTokens[v853] = v865
                end

                v857 = false
            end

            if not v857 then
                v860 = v865
            end
        else
            v860 = scanScriptTokens(v853)
        end

        if v860 ~= nil then
            v861 = {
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
            v863 = 0
            v865 = 0
            v864 = 0
            typeName = 0
            v862 = false

            local v866, v867, v868, v869, v870, v871, v872

            while true do
                local typeName2 = typeName

                if v862 then
                    typeName += 1
                    typeName2 = typeName
                else
                    v862 = true
                end

                if typeName < #v853 then
                    if typeName % 128 == 0 and p243 ~= nil and not p243.checkpoint() then
                        return nil
                    end

                    if not v168(v860, typeName) then
                        local v873 = sliceByOffset(v853, typeName, typeName + 1)

                        if v873 == "(" then
                            v863 += 1
                        elseif v873 == ")" then
                            v869 = v863 - 1
                            v863 = math.max(0, v869)
                        elseif v873 == "[" then
                            v865 += 1
                        elseif v873 == "]" then
                            v869 = v865 - 1
                            v865 = math.max(0, v869)
                        elseif v873 == "{" then
                            v864 += 1
                        elseif v873 == "}" then
                            v869 = v864 - 1
                            v864 = math.max(0, v869)
                        end

                        if v863 == 0 and v865 == 0 and v864 == 0 then
                            local v874

                            for v875, v876 in v861 do
                                v866 = v875 - 1

                                local typeName = typeName2

                                v867 = #v876

                                if sliceByOffset(v853, typeName, typeName2 + v867) == v876 == true then
                                    v874 = v876
                                    break
                                end

                                v874 = nil
                            end

                            if v874 ~= nil then
                                v868 = sliceByOffset(v853, 0, typeName2)
                                v869 = string.gsub(v868, "^%s*(.-)%s*$", "%1")
                                v872 = #v874

                                local v877 = sliceByOffset(v853, typeName2 + v872)

                                v870 = string.gsub(v877, "^%s*(.-)%s*$", "%1")

                                if v869 ~= "" and v870 ~= "" then
                                    if v874 == "=="
                                        or v874 == "~="
                                        or v874 == "<"
                                        or v874 == ">"
                                        or v874 == "<="
                                        or v874 == ">=" then
                                        return (v712("boolean", v851, p241))
                                    end

                                    v869 = v484(p237, v869, v850 + 1, v847, p241, v851, p243, v852)
                                    v870 = v484(p237, v870, v850 + 1, v847, p241, v851, p243, v852)

                                    if v869 ~= nil and v870 ~= nil then
                                        v871 = v704(v851, v869.typeName, v874, v870.typeName, p241)

                                        if v871 == nil then
                                            v871 = v704(v851, v870.typeName, v874, v869.typeName, p241)

                                            if v871 == nil then
                                                v871 = v701(v874, v869.typeName, v870.typeName)
                                            end
                                        end

                                        if v871 ~= nil then
                                            return (v712(v871, v851, p241))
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

            v861 = v771(v853, 0)

            v864 = function(p246, p247) -- line: 3895
                -- upvalues: v846 (ref), v847 (ref), v848 (ref), v849 (ref), p237 (copy), p241 (copy), p243 (copy), specializeScriptFunctionSignature (copy), v14 (copy), v409 (ref), v484 (ref)
                local v878 = p246 == nil
                local v879

                if v878 then
                    v879 = v878
                else
                    local v880 = p246.genericParameters == nil

                    if v880 then
                        local overloads = p246.overloads

                        if overloads ~= nil then
                            local function v881(p248) -- line: 3902
                                return p248.genericParameters ~= nil
                            end

                            local v882 = false

                            for v883, v884 in overloads do
                                local _ = v883 - 1

                                if v884.genericParameters ~= nil then
                                    v882 = true
                                    break
                                end
                            end

                            overloads = v882
                        end

                        v879 = not overloads
                    else
                        v879 = v880
                    end
                end

                if v879 then
                    return p246
                end

                local v885 = v14(p247)

                local function v886(p249) -- line: 3924
                    -- upvalues: v846 (ref), v847 (ref), v848 (ref), v849 (ref), p237 (copy), p241 (copy), p243 (copy), v409 (ref), v484 (ref)
                    local v887 = string.gsub(p249, "^%s*(.-)%s*$", "%1")
                    local v888 = v409(v887)
                    local v889 = tonumber(v887)
                    local v890 = v887 == "true" or v887 ~= "false" and nil
                    local v891 = v484(p237, v887, v846 + 1, v847, p241, v848, p243, v849)

                    if v891 ~= nil then
                        v891 = v891.typeName
                    end

                    if v891 == nil then
                        v891 = if v888 ~= nil then "string"
                            elseif v889 ~= nil then "number"
                            elseif v890 ~= nil then "boolean"
                            else nil
                    end

                    local t122 = {
                        typeName = v891
                    }

                    if v888 ~= nil then
                        v890 = v888
                    elseif v889 ~= nil then
                        v890 = v889
                    end

                    t122.literal = v890

                    return t122
                end

                local v893 = table.create(#v885)

                for v894, v895 in v885 do
                    v893[v894] = v886(v895, v894 - 1, v885)
                end

                return specializeScriptFunctionSignature(p246, v893).signature
            end

            local v896, v897, v898, v899, v900, v901, v902, v903

            if sliceByOffset(v853, v861, v861 + 1) == "(" then
                v896 = v779(v853, v861, v860, if p243 == nil then p243 else p243.checkpoint)

                if v896 == nil then
                    return nil
                end

                v872 = v484(p237, sliceByOffset(v853, v861 + 1, v896 - 1), v846 + 1, v847, p241, v848, p243, v849)
                v897 = nil
            else
                v896 = v774(v853, v861)

                if v896 == nil then
                    return nil
                end

                v897 = sliceByOffset(v853, v861, v896)
                v898 = hasScriptLanguageType(v897)
                v899 = if p243 then v623(p243, v849, v897) ~= nil else v564(p237, v897)
                v869 = v898 and v899
                v872 = if v898 and not v869 then nil elseif p243 then inferScriptVariableResolvedTypeAtOffset(p243, v849, v897, v846 + 1) else v844(p237, v897, v846 + 1, p241, v848)

                if v869 and v872 == nil then
                    return nil
                end

                if v899 then
                    v900 = if p243 ~= nil then p243.source else p243
                    v902 = if v900 == v848 then p243.sourceAnalysis else v330(v848, nil, nil, nil, v12)
                    v901 = v902.tables[v897]
                else
                    v901 = nil
                end

                if v899 then
                    v903 = if p243 ~= nil then p243.signatures[v897] else v133(v847, nil, nil, v12)[v897]

                    if v903 == nil then
                        v903 = getScriptFunctionSignature(v897)
                    end
                else
                    v903 = nil
                end

                if v899 and v872 == nil and v901 == nil and v903 == nil then
                    return nil
                end

                if not v872 then
                    if v901 ~= nil then
                        v872 = {
                            instance = false,
                            typeName = v901.name,
                            customTable = v901
                        }
                    else
                        v872 = {
                            instance = false,
                            typeName = v897
                        }
                    end
                end
            end

            while true do
                if v872 == nil then
                    return nil
                end

                if p243 == nil or p243.checkpoint() then
                    local v908 = v771(v853, v896)

                    if #v853 <= v908 then
                        return v872
                    end

                    v896 = sliceByOffset(v853, v908, v908 + 1)

                    if v896 == "(" then
                        if v897 == nil then
                            return nil
                        end

                        v898 = if p243 ~= nil then p243.checkpoint else p243
                        v896 = v779(v853, v908, v860, v898)

                        if v896 == nil then
                            return nil
                        end

                        if v897 == "require" then
                            v900 = v409(sliceByOffset(v853, v908 + 1, v896 - 1))

                            if v900 ~= nil then
                                local exportedTable, v909

                                if p241 ~= nil then
                                    v900 = v433(p241, v900)

                                    if v900 ~= nil then
                                        exportedTable = v330(v900, nil, nil, nil, v12).exportedTable
                                    end

                                    v909 = false
                                else
                                    v909 = true
                                end

                                v897 = if v909 or exportedTable == nil then nil else v389(exportedTable, p241)
                            else
                                v897 = nil
                            end

                            if v897 == nil then
                                return nil
                            end

                            v872 = {
                                instance = false,
                                typeName = v897.name,
                                customTable = v897
                            }
                        else
                            v903 = if p243 ~= nil then p243.signatures[v897] else v133(v847, nil, nil, v12)[v897]

                            if v903 == nil then
                                v903 = getScriptFunctionSignature(v897)
                            end

                            v900 = v864(v903, sliceByOffset(v853, v908 + 1, v896 - 1))

                            if v900 ~= nil then
                                v900 = v900.returnType
                            end

                            if v900 == nil then
                                v900 = v872.customTable

                                if v900 ~= nil then
                                    v901 = v900.operators

                                    v872 = function(p250) -- line: 4059
                                        return p250.operation == "call"
                                    end

                                    v900 = nil

                                    for v911, v912 in v901 do
                                        local _ = v911 - 1

                                        if v912.operation == "call" == true then
                                            v900 = v912
                                            break
                                        end

                                        v900 = nil
                                    end

                                    if v900 ~= nil then
                                        v900 = v900.returnTypeName
                                    end
                                end
                            end

                            v872 = v712(v900, v848, p241)

                            if v872 == nil then
                                return nil
                            end
                        end
                    elseif v896 == "[" then
                        v898 = if p243 ~= nil then p243.checkpoint else p243
                        v896 = v779(v853, v908, v860, v898)

                        if v896 == nil then
                            return nil
                        end

                        v900 = sliceByOffset(v853, v908 + 1, v896 - 1)
                        v871 = string.gsub(v900, "^%s*(.-)%s*$", "%1")

                        local v913 = v409(v871)

                        v900 = tonumber(v871)
                        v898 = if v913 ~= nil then "string" elseif v900 ~= nil then "number" else nil
                        v900 = v872.customTable

                        if v900 ~= nil then
                            v871 = v900.indexFields
                            v900 = nil

                            for v914, v915 in v871 do
                                local v916 = v914 - 1

                                v916 = v580(v848, v915.keyTypeName, p241)
                                v867 = v898 == nil or v916 == v898 or v913 ~= nil and string.find(v916, "\"" .. v913 .. "\"", 1, true) ~= nil

                                if v867 == true then
                                    v900 = v915
                                    break
                                end

                                v900 = nil
                            end
                        end

                        if v900 ~= nil then
                            v900 = v900.typeName
                        end

                        if v900 == nil then
                            v900 = v845(v872.typeName)
                        end

                        if v900 == nil then
                            return nil
                        end

                        v872 = {
                            instance = true,
                            typeName = v900,
                            customTable = getCustomTableForType(v848, v900, p241)
                        }
                    else
                        if v896 ~= "." and v896 ~= ":" then
                            return nil
                        end

                        v897 = v771(v853, v908 + 1)
                        v896 = v774(v853, v897)

                        if v896 == nil then
                            return nil
                        end

                        v897 = sliceByOffset(v853, v897, v896)
                        v899 = v872.typeName .. "." .. v897

                        local v917 = v848

                        if p243 ~= nil then
                            local v918 = v849

                            v903 = v742(p243.methodOwnerBoundaries, v918)

                            if v903 == nil then
                                v903 = false
                            end
                        else
                            v903 = nil
                        end

                        v868 = v716(v872, v897, v917, p237, v903)
                        v900 = if v868 ~= nil then nil else getScriptLanguageMember(v872.typeName, v897, v872.instance)
                        v871 = v771(v853, v896)

                        if sliceByOffset(v853, v871, v871 + 1) == "(" then
                            v896 = if p243 ~= nil then p243.checkpoint else p243
                            v896 = v779(v853, v871, v860, v896)

                            if v896 == nil then
                                return nil
                            end

                            v897 = if v868 ~= nil then v868.returnsInstance else v868

                            if v897 == true and v872.customTable ~= nil then
                                v872 = {
                                    instance = true,
                                    typeName = v872.customTable.name,
                                    customTable = v872.customTable
                                }
                            else
                                local v919 = if v868 == nil then v868 else v868.signature
                                local v920

                                if v919 ~= nil then
                                    v920 = v919
                                else
                                    local instance = v872.instance

                                    if instance == nil then
                                        instance = false
                                    end

                                    if instance then
                                        v920 = getScriptFunctionSignature(v899, true)
                                    else
                                        local v921 = if p243 ~= nil then p243.signatures[v899] else v133(v847, nil, nil, v12)[v899]

                                        if v921 == nil then
                                            v921 = getScriptFunctionSignature(v899)
                                        end

                                        v920 = v921
                                    end
                                end

                                v901 = v864(v920, sliceByOffset(v853, v871 + 1, v896 - 1))

                                if v901 ~= nil then
                                    v901 = v901.returnType
                                end

                                local v923

                                if v901 ~= nil then
                                    v923 = v901
                                else
                                    local v924 = if v868 == nil then v868 else v868.typeName

                                    v923 = if v924 ~= nil then v924 elseif v900 ~= nil then v900.type else v900
                                end

                                v902 = v328(v923, v848, p241)

                                if v902 == nil then
                                    return nil
                                end

                                v901 = {
                                    instance = true,
                                    typeName = v902
                                }

                                local customTable = v872.customTable

                                if customTable ~= nil then
                                    customTable = customTable.name
                                end

                                if v902 == customTable then
                                    v901.customTable = v872.customTable
                                else
                                    v901.customTable = getCustomTableForType(v848, v902, p241)
                                end

                                v872 = v901
                            end
                        else
                            v870 = if v868 ~= nil then v868.completion.kind else v868
                            v901 = v870 == "Method"

                            if not v901 then
                                v901 = (if v900 == nil then v900 else v900.kind) == "Method"
                            end

                            if v901 then
                                return nil
                            end

                            if v868 ~= nil then
                                v868 = v868.typeName
                            end

                            local v925 = if v868 ~= nil then v868 elseif v900 == nil then v900 else v900.type
                            local customTable = v328(v925, v848, p241)

                            if customTable == nil then
                                return nil
                            end

                            v902 = {
                                instance = true,
                                typeName = customTable
                            }
                            v866 = v872.customTable

                            if v866 ~= nil then
                                v866 = v866.name
                            end

                            if customTable == v866 then
                                v902.customTable = v872.customTable
                            else
                                v902.customTable = getCustomTableForType(v848, customTable, p241)
                            end

                            v896 = v871
                            v872 = v902
                        end
                    end

                    v897 = nil
                    continue
                end

                break
            end
        end
    end

    return nil
end

v182 = function(p251, p252, p253, p254) -- line: 4274
    -- upvalues: v91 (ref), getScriptFunctionSignature (copy), v12 (copy), v133 (copy), v484 (ref), v716 (copy), v787 (copy)
    local v926 = v787(p253)

    if v926 == nil then
        local v927 = string.gsub(p253, "^%s*(.-)%s*$", "%1")

        if string.match(v927, "^[%a_][%w_]*$") == nil then
            return nil
        end

        local v928 = v133(p251, nil, nil, v12)[v927]

        if v928 == nil then
            v928 = getScriptFunctionSignature(v927)
        end

        return v928
    end

    local v929 = v484(p252, v926.receiverExpression, 0, p251, p254, p251)

    if v929 == nil then
        return nil
    end

    local member = v926.member
    local v931 = v716(v929, member, p251, if p252 == nil then p251 else p252, nil)

    if v931 ~= nil then
        v931 = v931.signature
    end

    local v932

    if v931 ~= nil then
        v932 = v931
    else
        local v933 = v929.typeName .. "." .. member
        local instance = v929.instance

        if instance == nil then
            instance = false
        end

        if instance then
            v932 = getScriptFunctionSignature(v933, true)
        else
            local v934 = v133(p251, nil, nil, v12)[v933]

            if v934 == nil then
                v934 = getScriptFunctionSignature(v933)
            end

            v932 = v934
        end
    end

    if v926.separator ~= ":" or v929.instance then
        return v932
    end

    return if v932 ~= nil then v91(v932) else nil
end

local function v935(p255, p256) -- line: 4347
    -- upvalues: scanScriptTokensCancellable (copy), sliceByOffset (copy), v168 (copy)
    local v936 = string.gsub(p255, "^%s*(.-)%s*$", "%1")

    if string.sub(v936, 1, 1) ~= "{" or string.sub(v936, -1) ~= "}" then
        return nil
    end

    local v937 = sliceByOffset(v936, 1, #v936 - 1)

    if string.gsub(v937, "^%s*(.-)%s*$", "%1") == "" then
        return {}
    end

    local v938 = scanScriptTokensCancellable(v937, p256)

    if v938 == nil then
        return nil
    end

    local t123 = {}
    local n33 = 0
    local n34 = 0
    local n35 = 0
    local n36 = 0
    local n37 = 0
    local v939 = false

    while true do
        if v939 then
            n37 += 1
        else
            v939 = true
        end

        if n37 < #v937 then
            if n37 % 128 == 0 and not p256() then
                return nil
            end

            local v940 = n34
            local v941 = n35
            local v942 = n36
            local v943 = n33

            if not v168(v938, n37) then
                local v944 = sliceByOffset(v937, n37, n37 + 1)

                if v944 == "(" then
                    v940 = n34 + 1
                elseif v944 == ")" then
                    v940 = math.max(0, n34 - 1)
                elseif v944 == "[" then
                    v941 = n35 + 1
                elseif v944 == "]" then
                    v941 = math.max(0, n35 - 1)
                elseif v944 == "{" then
                    v942 = n36 + 1
                elseif v944 == "}" then
                    v942 = math.max(0, n36 - 1)
                elseif v944 == "," and n34 == 0 and n35 == 0 and n36 == 0 then
                    local v948 = sliceByOffset(v937, n33, n37)
                    local v949 = string.gsub(v948, "^%s*(.-)%s*$", "%1")

                    if v949 ~= "" then
                        table.insert(t123, v949)
                    end

                    v943 = n37 + 1
                end
            end

            n33 = v943
            n34 = v940
            n35 = v941
            n36 = v942
            continue
        end

        break
    end

    local v950 = sliceByOffset(v937, n33)
    local v951 = string.gsub(v950, "^%s*(.-)%s*$", "%1")

    if v951 ~= "" then
        table.insert(t123, v951)
    end

    return t123
end

v843 = function(p257, p258, p259) -- line: 4411
    -- upvalues: v8 (copy), v12 (copy), v935 (copy)
    local v952 = if p259 == nil then v12 else p259
    local v953 = v935(p257, v952)

    if v953 == nil or #v953 == 0 then
        return nil
    end

    local v954

    for _, v955 in v953 do
        if not v952() or string.match(v955, "^[%a_][%w_]*%s*=") ~= nil or string.match(v955, "^%b[]%s*=") ~= nil then
            return nil
        end

        local v956 = v8(v955)

        if v956 == nil then
            v956 = p258(v955)
        end

        if v956 == nil then
            return "{any}"
        end

        if v954 ~= nil then
            if v954 ~= v956 then
                return "{any}"
            end
        else
            v954 = v956
        end
    end

    return if v954 ~= nil then "{" .. v954 .. "}" else nil
end

v845 = function(p260) -- line: 4443
    -- upvalues: splitScriptAnnotationTypeTopLevel (copy)
    if p260 == nil then
        return nil
    end

    local v957

    for _, v958 in splitScriptAnnotationTypeTopLevel(p260, "|") do
        local v959 = string.gsub(v958, "^%s*(.-)%s*$", "%1")

        if v959 ~= "nil" then
            if v959 == "any" or v959 == "unknown" then
                return nil
            end

            if string.sub(v959, -1) == "?" then
                local v960 = string.sub(v959, 1, -2)

                v959 = string.gsub(v960, "^%s*(.-)%s*$", "%1")
            end

            local v961 = string.match(v959, "^%{%s*(.-)%s*%}$")

            if v961 ~= nil then
                v961 = string.gsub(v961, "^%s*(.-)%s*$", "%1")

                if v961 == "" or string.match(v961, "^%b[]%s*:") ~= nil then
                    return nil
                end
            elseif string.sub(v959, -2) == "[]" then
                local v962 = string.sub(v959, 1, -3)

                v961 = string.gsub(v962, "^%s*(.-)%s*$", "%1")

                local v963 = string.match(v961, "^%((.*)%)$")

                if v963 ~= nil then
                    v961 = string.gsub(v963, "^%s*(.-)%s*$", "%1")
                end
            end

            if v961 == nil then
                return nil
            end

            local v964 = splitScriptAnnotationTypeTopLevel(v961, "|")
            local v966 = table.create(#v964)

            for v967, v968 in v964 do
                local _ = v967 - 1

                v966[v967] = string.gsub(v968, "^%s*(.-)%s*$", "%1")
            end

            local v969 = table.concat(v966, " | ")

            if v957 ~= nil and v957 ~= v969 then
                return nil
            end

            v957 = v969
        end
    end

    return v957
end

v844 = function(p261, p262, p263, p264, p265) -- line: 4490
    -- upvalues: scanScriptTokens (copy), sliceByOffset (copy), getScriptAnnotationAnalysis (copy), getScriptAnnotationBlockAtOffset (copy), getScriptInlineAsAnnotation (copy), splitScriptAnnotationTypeTopLevel (copy), v12 (copy), v26 (copy), v330 (copy), v484 (ref), v485 (copy), v560 (copy), v712 (copy), v843 (ref), v845 (ref)
    local v970 = p263
    local v971 = p265
    local v972 = p263

    if p263 == nil then
        v970 = 0
        v972 = 0
    end

    if p265 == nil then
        v971 = p261
    end

    if v972 > 6 then
        return nil
    end

    local v974 = sliceByOffset(p261, (math.max(0, #p261 - 16384)))
    local v975 = scanScriptTokens(v974)
    local v976 = string.split(v974, "\n")
    local t124 = {}
    local n38 = 0

    for _, v977 in v976 do
        table.insert(t124, n38)
        n38 += #v977 + 1
    end

    local v979 = v560(v485(v974, #v974, v975, true), p262)
    local v980 = if v979 == nil then v979 else v979.startOffset
    local v981 = getScriptAnnotationAnalysis(v974)

    local function v982(p266) -- line: 4518
        -- upvalues: v971 (ref), p262 (copy), p264 (copy), v974 (copy), v981 (copy), splitScriptAnnotationTypeTopLevel (copy), v712 (copy)
        if p266 == nil then
            return nil
        end

        local v983 = splitScriptAnnotationTypeTopLevel(p266.typeName, "|")
        local v985 = table.create(#v983)

        for v986, v987 in v983 do
            local _ = v986 - 1

            v985[v986] = string.gsub(v987, "^%s*(.-)%s*$", "%1")
        end

        local function v988(p267) -- line: 4529
            return p267 ~= ""
        end

        local v989 = {}
        local n39 = 0

        for v990, v991 in v985 do
            local _ = v990 - 1

            if v991 ~= "" == true then
                n39 += 1
                v989[n39] = v991
            end
        end

        for _, v992 in v981.blocks do
            if not (v992.endOffset > #v974) then
                local v993 = v989

                for _, v994 in v992.casts do
                    if v994.name == p262 then
                        local v995 = v993

                        for _, v996 in v994.changes do
                            local v997 = if v996.optional then "nil" else v996.typeName

                            if v996.operation == "+" then
                                if table.find(v995, v997) == nil then
                                    table.insert(v995, v997)
                                end
                            elseif v996.operation == "-" then
                                local t125 = {}
                                local n40 = 0

                                for v998, v999 in v995 do
                                    local _ = v998 - 1

                                    if v999 ~= v997 == true then
                                        n40 += 1
                                        t125[n40] = v999
                                    end
                                end

                                v995 = t125
                            else
                                v995 = { v997 }
                            end

                            v993 = v995
                        end
                    end

                    v989 = v993
                end
            end
        end

        local v1000 = table.concat(v989, " | ")

        if v1000 == p266.typeName or v1000 == "" then
            return p266
        end

        local v1001 = v712(v1000, v971, p264)

        if v1001 == nil then
            v1001 = {}

            for v1002, v1003 in p266 do
                v1001[v1002] = v1003
            end

            v1001.typeName = v1000
        end

        return v1001
    end

    local v1004 = #v976 - 1
    local v1005 = false
    local v1006, v1007, v1008, v1009, v1010

    while true do
        if v1005 then
            v1004 -= 1
        else
            v1005 = true
        end

        if not (v1004 >= 0) then
            return (v982((v712(if v979 == nil then v979 else v979.typeName, v971, p264))))
        end

        v1006 = v976[v1004 + 1]

        local v1012 = string.gsub(v1006, "%-%-.*$", "")
        local v1013 = string.gsub(v1012, "^(%s*)const(%s+[%a_])", "%1local%2")
        local v1014 = t124[v1004 + 1]
        local v1015 = v1014 + #v976[v1004 + 1]
        local v1016 = v980 ~= nil and v1014 <= v980 and v980 <= v1015

        v1007 = sliceByOffset(v974, 0, v1014)

        local v1017 = string.find(v976[v1004 + 1], p262, 1, true)

        v1008 = getScriptAnnotationBlockAtOffset(getScriptAnnotationAnalysis(v974), v1014 + (if v1017 == nil then 0 else v1017 - 1))

        if v1008 ~= nil then
            v1008 = v1008.typeName
        end

        local v1020 = v26(v1013, p262)

        if v1020 ~= nil and v1016 then
            local v1021 = v712(v1020, v971, p264)

            if v1021 ~= nil then
                return (v982(v1021))
            end
        end

        local v1022

        v1022, v1009, v1010 = string.match(v1013, "^%s*local%s+([%a_][%w_]*)%s*:%s*(.-)%s*=%s*(.-)%s*;?%s*$")

        if v1022 == nil then
            v1022, v1010 = string.match(v1013, "^%s*local%s+([%a_][%w_]*)%s*=%s*(.-)%s*;?%s*$")
        end

        if v1022 == nil then
            v1022, v1009 = string.match(v1013, "^%s*local%s+([%a_][%w_]*)%s*:%s*(.-)%s*;?%s*$")
        end

        if v1022 == nil then
            v1022 = string.match(v1013, "^%s*local%s+([%a_][%w_]*)%s*;?%s*$")
        end

        if v1022 ~= p262 or v1010 == nil then
            if v1022 == p262 and (v1009 ~= nil or v1008 ~= nil) then
                if v1016 then
                    local v1024 = v712(if v1009 == nil then v1008 else v1009, v971, p264)

                    if v1024 ~= nil then
                        return (v982(v1024))
                    end

                    local v1025, v1026 = string.match(v1013, "^%s*for%s+(.-)%s+in%s+(.-)%s+do%s*$")

                    if v1025 ~= nil and v1026 ~= nil then
                        local v1027 = string.split(v1025, ",")
                        local v1029 = table.create(#v1027)

                        for v1030, v1031 in v1027 do
                            local _ = v1030 - 1

                            v1029[v1030] = string.gsub(v1031, "^%s*(.-)%s*$", "%1")
                        end

                        local v1032 = (table.find(v1029, p262) or 0) - 1

                        if not (v1032 < 0) then
                            local v1033 = string.gsub(v1026, "^%s*(.-)%s*$", "%1")
                            local v1034 = string.match(v1033, "^pairs%s*%((.*)%)$")

                            if v1034 == nil then
                                v1034 = string.match(v1033, "^ipairs%s*%((.*)%)$")
                            end

                            if v1032 > 1 then
                                return nil
                            end

                            local v1035 = if v1034 == nil then v1033 else v1034
                            local v1036 = string.gsub(v1035, "^%s*(.-)%s*$", "%1")
                            local v1038 = v484(v1007, v1036, v972 + 1, v1007, p264, v971)

                            if v1038 ~= nil then
                                v1038 = v1038.typeName
                            end

                            local v1040 = v845(v1038)

                            return if v1040 ~= nil then v982({
                                instance = true,
                                typeName = if v1032 == 0 then "number" else v1040
                            }) else nil
                        end
                    end
                end
            else
                local v1041, v1042 = string.match(v1013, "^%s*for%s+(.-)%s+in%s+(.-)%s+do%s*$")

                if v1041 ~= nil and v1042 ~= nil then
                    local v1043 = string.split(v1041, ",")
                    local v1045 = table.create(#v1043)

                    for v1046, v1047 in v1043 do
                        local _ = v1046 - 1

                        v1045[v1046] = string.gsub(v1047, "^%s*(.-)%s*$", "%1")
                    end

                    local v1048 = (table.find(v1045, p262) or 0) - 1

                    if not (v1048 < 0) and v1016 then
                        local v1049 = string.gsub(v1042, "^%s*(.-)%s*$", "%1")
                        local v1050 = string.match(v1049, "^pairs%s*%((.*)%)$")

                        if v1050 == nil then
                            v1050 = string.match(v1049, "^ipairs%s*%((.*)%)$")
                        end

                        if v1048 > 1 then
                            return nil
                        end

                        local v1051 = if v1050 == nil then v1049 else v1050
                        local v1052 = string.gsub(v1051, "^%s*(.-)%s*$", "%1")
                        local v1054 = v484(v1007, v1052, v972 + 1, v1007, p264, v971)

                        if v1054 ~= nil then
                            v1054 = v1054.typeName
                        end

                        local v1056 = v845(v1054)

                        return if v1056 ~= nil then v982({
                            instance = true,
                            typeName = if v1048 == 0 then "number" else v1056
                        }) else nil
                    end
                end
            end
        elseif v1016 then
            break
        end
    end

    local v1057 = getScriptInlineAsAnnotation(v1006)
    local v1058 = v1057 == nil
    local v1059, v1060

    if not v1058 then
        v1059 = v712(v1057.typeName, v971, p264)
        v1060 = v1059 == nil
    end

    if not (v1058 or v1060) then
        return (v982(v1059))
    end

    if v1009 ~= nil then
        v1008 = v1009
    end

    local v1061 = v712(v1008, v971, p264)

    if v1061 ~= nil then
        return (v982(v1061))
    end

    local v1062 = string.gsub(v1010, "^%s*(.-)%s*$", "%1")
    local v1064 = v843(v1062, function(p268) -- line: 4656
        -- upvalues: v970 (ref), v971 (ref), p264 (copy), v1007 (ref), v484 (ref)
        local v1065 = v484(v1007, p268, v970 + 1, v1007, p264, v971)

        if v1065 ~= nil then
            v1065 = v1065.typeName
        end

        return v1065
    end)

    if v1064 ~= nil then
        return (v982({
            instance = true,
            typeName = v1064
        }))
    end

    local v1066 = v330(v971, nil, nil, nil, v12).tables[p262]

    if v1066 ~= nil then
        return (v982({
            instance = false,
            typeName = v1066.name,
            customTable = v1066
        }))
    end

    local v1067 = string.sub(v1062, 1, 1)
    local v1068, v1069, v1070

    if v1067 ~= "\"" and v1067 ~= "'" and v1067 ~= "`" then
        v1068 = string.gsub(v1062, "_", "")

        if tonumber(v1068) ~= nil then
            return (v982({
                typeName = "number",
                instance = true
            }))
        end

        if v1062 == "true" or v1062 == "false" then
            return (v982({
                typeName = "boolean",
                instance = true
            }))
        end

        if string.sub(v1062, 1, 1) == "{" and string.sub(v1062, -1) == "}" then
            return (v982({
                typeName = "table",
                instance = true
            }))
        end

        v1069 = v484
        v1070 = v970

        return (v982(v1069(v1007, v1062, v1070 + 1, v1007, p264, v971)))
    end

    if string.sub(v1062, -1) == v1067 then
        return (v982({
            typeName = "string",
            instance = true
        }))
    end

    if tonumber((string.gsub(v1062, "_", ""))) ~= nil then
        return (v982({
            typeName = "number",
            instance = true
        }))
    end

    if v1062 == "true" or v1062 == "false" then
        return (v982({
            typeName = "boolean",
            instance = true
        }))
    end

    if string.sub(v1062, 1, 1) == "{" and string.sub(v1062, -1) == "}" then
        return (v982({
            typeName = "table",
            instance = true
        }))
    end

    v1069 = v484
    v1070 = v970

    return (v982(v1069(v1007, v1062, v1070 + 1, v1007, p264, v971)))
end

local function v1071(p269, p270) -- line: 4771
    local v1074 = math.clamp(math.floor(p270), 0, #p269.source)
    local v1075 = 0
    local v1076 = #p269.lineStartOffsets - 1

    while v1075 < v1076 do
        local v1078 = math.ceil((v1075 + v1076) / 2)

        if p269.lineStartOffsets[v1078 + 1] <= v1074 then
            v1075 = v1078
        else
            v1076 = v1078 - 1
        end
    end

    return v1075
end

function inferScriptVariableResolvedTypeAtOffset(p271, p272, p273, p274) -- line: 4785
    -- upvalues: sliceByOffset (copy), getScriptAnnotationBlockAtOffset (copy), getScriptInlineAsAnnotation (copy), splitScriptAnnotationTypeTopLevel (copy), v8 (copy), v26 (copy), v484 (ref), v623 (copy), v712 (copy), v843 (ref), v845 (ref), v1071 (copy)
    local v1079 = p274
    local v1080 = p274

    if p274 == nil then
        v1079 = 0
        v1080 = 0
    end

    if v1080 > 6 or not p271.checkpoint() then
        return nil
    end

    local v1083 = math.clamp(math.floor(p272), 0, #p271.source)
    local v1084 = tostring(v1083) .. ":" .. p273
    local v1085 = p271.variableTypes[v1084]

    if v1085 ~= nil then
        if v1085 == false then
            v1085 = nil
        end

        return v1085
    end

    p271.variableTypes[v1084] = false

    local v1192 = (function() -- line: 4800
        -- upvalues: v1079 (ref), p271 (copy), p273 (copy), v1083 (copy), sliceByOffset (copy), getScriptAnnotationBlockAtOffset (copy), getScriptInlineAsAnnotation (copy), splitScriptAnnotationTypeTopLevel (copy), v8 (copy), v26 (copy), v484 (ref), v623 (copy), v712 (copy), v843 (ref), v845 (ref), v1071 (copy)
        local workspace, source = p271.workspace, p271.source
        local v1088 = math.max(0, v1083 - 16384)
        local v1089 = v623(p271, v1083, p273)
        local v1090 = if v1089 == nil then v1089 else v1089.startOffset

        local function v1091(p275) -- line: 4810
            -- upvalues: workspace (copy), source (copy), p271 (copy), p273 (copy), v1083 (copy), splitScriptAnnotationTypeTopLevel (copy), v712 (copy)
            if p275 == nil then
                return nil
            end

            local v1092 = splitScriptAnnotationTypeTopLevel(p275.typeName, "|")
            local v1094 = table.create(#v1092)

            for v1095, v1096 in v1092 do
                local _ = v1095 - 1

                v1094[v1095] = string.gsub(v1096, "^%s*(.-)%s*$", "%1")
            end

            local function v1097(p276) -- line: 4821
                return p276 ~= ""
            end

            local v1098 = {}
            local n41 = 0

            for v1099, v1100 in v1094 do
                local _ = v1099 - 1

                if v1100 ~= "" == true then
                    n41 += 1
                    v1098[n41] = v1100
                end
            end

            for _, v1101 in p271.annotations.blocks do
                if not p271.checkpoint() then
                    return nil
                end

                if not (v1101.endOffset > v1083) then
                    local v1102 = v1098

                    for _, v1103 in v1101.casts do
                        if v1103.name == p273 then
                            local v1104 = v1102

                            for _, v1105 in v1103.changes do
                                local v1106 = if v1105.optional then "nil" else v1105.typeName

                                if v1105.operation == "+" then
                                    if table.find(v1104, v1106) == nil then
                                        table.insert(v1104, v1106)
                                    end
                                elseif v1105.operation == "-" then
                                    local t128 = {}
                                    local n42 = 0

                                    for v1107, v1108 in v1104 do
                                        local _ = v1107 - 1

                                        if v1108 ~= v1106 == true then
                                            n42 += 1
                                            t128[n42] = v1108
                                        end
                                    end

                                    v1104 = t128
                                else
                                    v1104 = { v1106 }
                                end

                                v1102 = v1104
                            end
                        end

                        v1098 = v1102
                    end
                end
            end

            local v1109 = table.concat(v1098, " | ")

            if v1109 == p275.typeName or v1109 == "" then
                return p275
            end

            local v1110 = v712(v1109, source, workspace)

            if v1110 == nil then
                v1110 = {}

                for v1111, v1112 in p275 do
                    v1110[v1111] = v1112
                end

                v1110.typeName = v1109
            end

            return v1110
        end

        local v1113 = v1071(p271, v1083)
        local v1114 = v1113
        local v1115 = false
        local v1116, v1117, v1118, v1119, v1120

        while true do
            if v1115 then
                v1114 -= 1
            else
                v1115 = true
            end

            if v1114 >= 0 then
                if not p271.checkpoint() then
                    return nil
                end

                v1116 = p271.lineStartOffsets[v1114 + 1]
                v1117 = p271.lines[v1114 + 1]

                if v1116 + #v1117 < v1088 then
                    if v1089 ~= nil then
                        v1089 = v1089.typeName
                    end

                    return (v1091((v712(v1089, source, workspace))))
                end

                if v1114 == v1113 then
                    v1117 = sliceByOffset(v1117, 0, v1083 - v1116)
                end

                local v1121 = string.gsub(v1117, "%-%-.*$", "")
                local v1122 = string.gsub(v1121, "^(%s*)const(%s+[%a_])", "%1local%2")
                local v1123 = v1116 + #v1117
                local v1124 = v1090 ~= nil and v1116 <= v1090 and v1090 <= v1123
                local v1125 = string.find(v1117, p273, 1, true)
                local annotations = p271.annotations
                local v1126 = if v1125 == nil then 0 else v1125 - 1

                v1118 = getScriptAnnotationBlockAtOffset(annotations, v1116 + v1126)

                if v1118 ~= nil then
                    v1118 = v1118.typeName
                end

                local v1127 = v26(v1122, p273)

                if v1127 ~= nil and v1124 then
                    local v1128 = v712(v1127, source, workspace)

                    if v1128 ~= nil then
                        return (v1091(v1128))
                    end
                end

                local v1129

                v1129, v1119, v1120 = string.match(v1122, "^%s*local%s+([%a_][%w_]*)%s*:%s*(.-)%s*=%s*(.-)%s*;?%s*$")

                if v1129 == nil then
                    v1129, v1120 = string.match(v1122, "^%s*local%s+([%a_][%w_]*)%s*=%s*(.-)%s*;?%s*$")
                end

                if v1129 == nil then
                    v1129, v1119 = string.match(v1122, "^%s*local%s+([%a_][%w_]*)%s*:%s*(.-)%s*;?%s*$")
                end

                if v1129 == nil then
                    v1129 = string.match(v1122, "^%s*local%s+([%a_][%w_]*)%s*;?%s*$")
                end

                if v1129 ~= p273 or v1120 == nil then
                    if v1129 == p273 and (v1119 ~= nil or v1118 ~= nil) then
                        if v1124 then
                            local v1131 = v712(if v1119 == nil then v1118 else v1119, source, workspace)

                            if v1131 ~= nil then
                                return (v1091(v1131))
                            end

                            local v1132, v1133 = string.match(v1122, "^%s*for%s+(.-)%s+in%s+(.-)%s+do%s*$")

                            if v1132 ~= nil and v1133 ~= nil then
                                local v1134 = string.split(v1132, ",")
                                local v1136 = table.create(#v1134)

                                for v1137, v1138 in v1134 do
                                    local _ = v1137 - 1

                                    v1136[v1137] = string.gsub(v1138, "^%s*(.-)%s*$", "%1")
                                end

                                local v1139 = (table.find(v1136, p273) or 0) - 1

                                if not (v1139 < 0) then
                                    local v1140 = string.gsub(v1133, "^%s*(.-)%s*$", "%1")
                                    local v1141 = string.match(v1140, "^pairs%s*%((.*)%)$")

                                    if v1141 == nil then
                                        v1141 = string.match(v1140, "^ipairs%s*%((.*)%)$")
                                    end

                                    if v1139 > 1 then
                                        return nil
                                    end

                                    local v1142 = if v1141 == nil then v1140 else v1141
                                    local v1143 = string.gsub(v1142, "^%s*(.-)%s*$", "%1")
                                    local v1146 = math.clamp(math.floor(v1116), 0, #p271.source)
                                    local v1147 = p271.sourcePrefixes[v1146]

                                    if v1147 == nil then
                                        v1147 = sliceByOffset(p271.source, 0, v1146)
                                        p271.sourcePrefixes[v1146] = v1147
                                    end

                                    local v1150 = v484(v1147, v1143, v1079 + 1, v1147, workspace, source, p271, v1116)

                                    if v1150 ~= nil then
                                        v1150 = v1150.typeName
                                    end

                                    local v1152 = v845(v1150)

                                    return if v1152 ~= nil then v1091({
                                        instance = true,
                                        typeName = if v1139 == 0 then "number" else v1152
                                    }) else nil
                                end
                            end
                        end
                    else
                        local v1153, v1154 = string.match(v1122, "^%s*for%s+(.-)%s+in%s+(.-)%s+do%s*$")

                        if v1153 ~= nil and v1154 ~= nil then
                            local v1155 = string.split(v1153, ",")
                            local v1157 = table.create(#v1155)

                            for v1158, v1159 in v1155 do
                                local _ = v1158 - 1

                                v1157[v1158] = string.gsub(v1159, "^%s*(.-)%s*$", "%1")
                            end

                            local v1160 = (table.find(v1157, p273) or 0) - 1

                            if not (v1160 < 0) and v1124 then
                                local v1161 = string.gsub(v1154, "^%s*(.-)%s*$", "%1")
                                local v1162 = string.match(v1161, "^pairs%s*%((.*)%)$")

                                if v1162 == nil then
                                    v1162 = string.match(v1161, "^ipairs%s*%((.*)%)$")
                                end

                                if v1160 > 1 then
                                    return nil
                                end

                                local v1163 = if v1162 == nil then v1161 else v1162
                                local v1164 = string.gsub(v1163, "^%s*(.-)%s*$", "%1")
                                local v1167 = math.clamp(math.floor(v1116), 0, #p271.source)
                                local v1168 = p271.sourcePrefixes[v1167]

                                if v1168 == nil then
                                    v1168 = sliceByOffset(p271.source, 0, v1167)
                                    p271.sourcePrefixes[v1167] = v1168
                                end

                                local v1171 = v484(v1168, v1164, v1079 + 1, v1168, workspace, source, p271, v1116)

                                if v1171 ~= nil then
                                    v1171 = v1171.typeName
                                end

                                local v1173 = v845(v1171)

                                return if v1173 ~= nil then v1091({
                                    instance = true,
                                    typeName = if v1160 == 0 then "number" else v1173
                                }) else nil
                            end
                        end
                    end
                elseif v1124 then
                    break
                end

                continue
            end

            if v1089 ~= nil then
                v1089 = v1089.typeName
            end

            return (v1091((v712(v1089, source, workspace))))
        end

        local v1174 = getScriptInlineAsAnnotation(v1117)
        local v1175 = v1174 == nil
        local v1176, v1177

        if not v1175 then
            v1176 = v712(v1174.typeName, source, workspace)
            v1177 = v1176 == nil
        end

        if not (v1175 or v1177) then
            return (v1091(v1176))
        end

        if v1119 ~= nil then
            v1118 = v1119
        end

        local v1178 = v712(v1118, source, workspace)

        if v1178 ~= nil then
            return (v1091(v1178))
        end

        local v1179 = string.gsub(v1120, "^%s*(.-)%s*$", "%1")
        local v1182 = math.clamp(math.floor(v1116), 0, #p271.source)
        local v1183 = p271.sourcePrefixes[v1182]

        if v1183 == nil then
            v1183 = sliceByOffset(p271.source, 0, v1182)
            p271.sourcePrefixes[v1182] = v1183
        end

        local v1185 = v843(v1179, function(p277) -- line: 4960
            -- upvalues: workspace (copy), source (copy), v1116 (ref), v1183 (ref), v1079 (ref), p271 (copy), v484 (ref)
            local v1186 = v484(v1183, p277, v1079 + 1, v1183, workspace, source, p271, v1116)

            if v1186 ~= nil then
                v1186 = v1186.typeName
            end

            return v1186
        end, p271.checkpoint)

        if v1185 ~= nil then
            return (v1091({
                instance = true,
                typeName = v1185
            }))
        end

        local v1187 = if v8(v1179) ~= nil or v1179 == "nil" or string.sub(v1179, 1, 1) == "#" or string.match(v1179, "^not[%s(]") ~= nil then nil else p271.sourceAnalysis.tables[p273]

        if v1187 ~= nil then
            return (v1091({
                instance = false,
                typeName = v1187.name,
                customTable = v1187
            }))
        end

        local v1188 = string.sub(v1179, 1, 1)
        local v1189, v1190, v1191

        if v1188 ~= "\"" and v1188 ~= "'" and v1188 ~= "`" then
            v1189 = string.gsub(v1179, "_", "")

            if tonumber(v1189) ~= nil then
                return (v1091({
                    typeName = "number",
                    instance = true
                }))
            end

            if v1179 == "true" or v1179 == "false" then
                return (v1091({
                    typeName = "boolean",
                    instance = true
                }))
            end

            if string.sub(v1179, 1, 1) == "{" and string.sub(v1179, -1) == "}" then
                return (v1091({
                    typeName = "table",
                    instance = true
                }))
            end

            v1190 = v484
            v1191 = v1079

            return (v1091(v1190(v1183, v1179, v1191 + 1, v1183, workspace, source, p271, v1116)))
        end

        if string.sub(v1179, -1) == v1188 then
            return (v1091({
                typeName = "string",
                instance = true
            }))
        end

        if tonumber((string.gsub(v1179, "_", ""))) ~= nil then
            return (v1091({
                typeName = "number",
                instance = true
            }))
        end

        if v1179 == "true" or v1179 == "false" then
            return (v1091({
                typeName = "boolean",
                instance = true
            }))
        end

        if string.sub(v1179, 1, 1) == "{" and string.sub(v1179, -1) == "}" then
            return (v1091({
                typeName = "table",
                instance = true
            }))
        end

        v1190 = v484
        v1191 = v1079

        return (v1091(v1190(v1183, v1179, v1191 + 1, v1183, workspace, source, p271, v1116)))
    end)()
    local variableTypes = p271.variableTypes

    if v1192 ~= nil then
        variableTypes[v1084] = v1192
    else
        variableTypes[v1084] = false
    end

    return v1192
end

local function v1193(p278, p279, p280, p281) -- line: 5100
    -- upvalues: v14 (copy), v49 (copy), v260 (ref)
    local t131 = {}

    table.insert(t131, {
        closer = "end",
        functionBlock = true
    })

    local t133 = {}
    local v1194 = 1
    local v1195 = 0
    local v1196 = p280 + 1
    local v1197 = false

    while true do
        if v1197 then
            v1196 += 1
        else
            v1197 = true
        end

        if not (v1196 < #p279) or #t131 == 0 then
            return t133
        end

        local v1198 = false
        local v1199 = false
        local v1200 = false
        local v1201 = false

        if p281() then
            v1198 = true
        else
            v1201 = true
        end

        local v1202

        if v1198 then
            v1202 = p279[v1196 + 1]

            if v1194 == 1 then
                v1199 = true
            else
                v1201 = false
            end
        end

        v1198 = false

        if v1199 then
            if v1202.text == "return" then
                v1198 = true
            else
                v1201 = false
            end
        end

        v1199 = false

        local v1203

        if v1198 then
            v1203 = string.find(p278, "\n", v1202.endOffset + 1, true)

            if v1203 ~= nil then
                v1199 = true
            else
                v1200 = true
            end
        end

        v1198 = false

        local v1204

        if v1199 then
            v1204 = v1203 - 1
            v1198 = true
        end

        v1199 = false

        if v1200 then
            v1204 = #p278
            v1198 = true
        end

        v1200 = false

        local v1205, v1206

        if v1198 then
            local v1207 = v49(p278, p279, v1202.endOffset, v1204)
            local v1208 = string.gsub(v1207, "^%s*(.-)%s*$", "%1")
            local v1209 = string.gsub(v1208, "%s+end%s*$", "")

            v1205 = string.gsub(v1209, "^%s*(.-)%s*$", "%1")

            if string.sub(v1205, -1) == ";" then
                v1200 = true
            else
                v1206 = v1205
                v1199 = true
            end
        end

        v1198 = false

        if v1200 then
            local v1210 = string.sub(v1205, 1, -2)

            v1206 = string.gsub(v1210, "^%s*(.-)%s*$", "%1")
            v1199 = true
        end

        v1200 = false

        if v1199 then
            if v1206 == "" then
                v1198 = true
            else
                v1200 = true
            end
        end

        v1199 = false

        local v1211

        if v1200 then
            v1211 = v14(v1206)[1]
            v1199 = true
        end

        v1200 = false

        if v1198 then
            v1211 = nil
            v1199 = true
        end

        v1198 = false

        local t134

        if v1199 then
            t134 = {}

            if v1211 ~= nil then
                v1198 = true
            else
                v1200 = true
            end
        end

        v1199 = false

        local v1212

        if v1198 then
            v1212 = string.gsub(v1211, "^%s*(.-)%s*$", "%1")
            v1199 = true
        end

        v1198 = false

        if v1200 then
            v1212 = nil
            v1199 = true
        end

        v1200 = false

        if v1199 then
            t134.expression = v1212
            t134.sourceOffset = v1202.startOffset

            if #t131 == 1 then
                v1198 = true
            else
                v1200 = true
            end
        end

        v1199 = false

        local v1213

        if v1200 then
            v1213 = false
            v1199 = true
        end

        if v1198 then
            v1213 = true
            v1199 = true
        end

        if v1199 then
            t134.unconditional = v1213
            v1201 = false
            table.insert(t133, t134)
        end

        if v1201 then
            break
        end

        local v1214
        local v1215 = v1195

        if v1202.text == "function" then
            table.insert(t131, {
                closer = "end",
                functionBlock = true
            })
            v1214 = v1194 + 1
        else
            v1214 = v1194

            if v1202.text == "if" and v260(p278, p279, v1196) then
                table.insert(t131, {
                    closer = "end",
                    functionBlock = false
                })
            elseif v1202.text == "for" or v1202.text == "while" then
                table.insert(t131, {
                    closer = "end",
                    functionBlock = false
                })
                v1215 = v1195 + 1
            elseif v1202.text == "repeat" then
                table.insert(t131, {
                    closer = "until",
                    functionBlock = false
                })
            elseif v1202.text == "do" then
                if v1195 > 0 then
                    v1215 = v1195 - 1
                else
                    table.insert(t131, {
                        closer = "end",
                        functionBlock = false
                    })
                end
            else
                local text = v1202.text
                local v1216 = t131[#t131 - 1 + 1]

                if v1216 ~= nil then
                    v1216 = v1216.closer
                end

                if text == v1216 then
                    local v1217 = #t131
                    local v1218 = t131[v1217]

                    t131[v1217] = nil

                    if v1218 ~= nil then
                        v1218 = v1218.functionBlock
                    end

                    if v1218 == true then
                        v1214 = v1194 - 1
                    end
                end
            end
        end

        v1195 = v1215
        v1194 = v1214
    end

    return nil
end

local function v1219(p282, p283) -- line: 5198
    -- upvalues: sliceByOffset (copy), splitScriptAnnotationTypeTopLevel (copy), v130 (ref), v131 (ref), v132 (ref), v280 (copy), v484 (ref), v1193 (copy)
    local t140 = {}
    local n43 = 0
    local v1220 = false

    while true do
        if v1220 then
            n43 += 1
        else
            v1220 = true
        end

        if n43 < #p282.tokens then
            if not p282.checkpoint() then
                return false
            end

            if p282.tokens[n43 + 1].text == "function" then
                local v1221 = v130(p282.source, p282.tokens, n43)

                if (if v1221 == nil then v1221 else v1221.closeOffset) ~= nil then
                    local v1222 = v131(p282.source, p282.tokens, n43, v1221.openOffset) or v132(p282.source, p282.tokens[n43 + 1])

                    if v1222 ~= nil then
                        local v1223 = string.gsub(v1222.path, ":", ".")
                        local v1224 = p283[v1223]

                        if v1224 ~= nil then
                            v1224 = v1224.returnType
                        end

                        if v1224 == nil then
                            local v1225 = v1193(p282.source, p282.tokens, n43, p282.checkpoint)

                            if v1225 == nil then
                                return false
                            end

                            table.insert(t140, {
                                functionIndex = n43,
                                path = v1223,
                                returnSites = v1225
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
    local v1226 = false

    while true do
        if v1226 then
            n44 += 1
        else
            v1226 = true
        end

        if not (n44 < 4) then
            return true
        end

        local v1227 = false

        for _, v1228 in t140 do
            if not p282.checkpoint() then
                return false
            end

            local v1229 = p283[v1228.path]

            if v1229 ~= nil and v1229.returnType == nil then
                local v1230 = string.match(v1228.path, "^([%a_][%w_]*)%.[%a_][%w_]*$")

                if v1230 == nil or p282.sourceAnalysis.tables[v1230] == nil then
                    local t142 = {}
                    local unconditional = false
                    local v1231 = false
                    local v1232 = false

                    for _, v1233 in v1228.returnSites do
                        if not p282.checkpoint() then
                            return false
                        end

                        unconditional = unconditional or v1233.unconditional

                        local v1234

                        if v1233.expression ~= nil then
                            local v1235 = v484
                            local v1238 = math.clamp(math.floor(v1233.sourceOffset), 0, #p282.source)
                            local v1239 = p282.sourcePrefixes[v1238]

                            if v1239 == nil then
                                v1239 = sliceByOffset(p282.source, 0, v1238)
                                p282.sourcePrefixes[v1238] = v1239
                            end

                            v1234 = v1235(v1239, v1233.expression, 0, p282.source, p282.workspace, p282.source, p282, v1233.sourceOffset)

                            if v1234 ~= nil then
                                v1234 = v1234.typeName
                            end
                        else
                            v1234 = "nil"
                        end

                        if v1234 == nil then
                            v1231 = true
                            v1232 = unconditional
                            break
                        end

                        v1232 = unconditional

                        local v1240 = splitScriptAnnotationTypeTopLevel(v1234, "|")
                        local v1242 = table.create(#v1240)

                        for v1243, v1244 in v1240 do
                            local _ = v1243 - 1

                            v1242[v1243] = string.gsub(v1244, "^%s*(.-)%s*$", "%1")
                        end

                        for _, v1245 in v1242 do
                            if v1245 ~= "" and table.find(t142, v1245) == nil then
                                table.insert(t142, v1245)
                            end
                        end

                        v1231 = false
                    end

                    if not v1231 then
                        if not v1232 and table.find(t142, "nil") == nil then
                            table.insert(t142, "nil")
                        end

                        if #t142 == 0 then
                            table.insert(t142, "nil")
                        end

                        v1227 = true
                        v1229.returnType = table.concat(t142, " | ")
                    end
                else
                    local v1246 = v280(p282.source, p282.tokens, v1228.functionIndex, v1230, p282.checkpoint)

                    if v1246 == nil then
                        return false
                    end

                    if v1246 then
                        local v1247 = p282.sourceAnalysis.tables[v1230]

                        if v1247 ~= nil then
                            v1247 = v1247.name
                        end

                        if v1247 ~= nil then
                            v1230 = v1247
                        end

                        v1227 = true
                        v1229.returnType = v1230
                    else
                        local t143 = {}
                        local unconditional = false
                        local v1248 = false
                        local v1249 = false

                        for _, v1250 in v1228.returnSites do
                            if not p282.checkpoint() then
                                return false
                            end

                            unconditional = unconditional or v1250.unconditional

                            local v1251

                            if v1250.expression ~= nil then
                                local v1252 = v484
                                local v1255 = math.clamp(math.floor(v1250.sourceOffset), 0, #p282.source)
                                local v1256 = p282.sourcePrefixes[v1255]

                                if v1256 == nil then
                                    v1256 = sliceByOffset(p282.source, 0, v1255)
                                    p282.sourcePrefixes[v1255] = v1256
                                end

                                v1251 = v1252(v1256, v1250.expression, 0, p282.source, p282.workspace, p282.source, p282, v1250.sourceOffset)

                                if v1251 ~= nil then
                                    v1251 = v1251.typeName
                                end
                            else
                                v1251 = "nil"
                            end

                            if v1251 == nil then
                                v1248 = true
                                v1249 = unconditional
                                break
                            end

                            v1249 = unconditional

                            local v1257 = splitScriptAnnotationTypeTopLevel(v1251, "|")
                            local v1259 = table.create(#v1257)

                            for v1260, v1261 in v1257 do
                                local _ = v1260 - 1

                                v1259[v1260] = string.gsub(v1261, "^%s*(.-)%s*$", "%1")
                            end

                            for _, v1262 in v1259 do
                                if v1262 ~= "" and table.find(t143, v1262) == nil then
                                    table.insert(t143, v1262)
                                end
                            end

                            v1248 = false
                        end

                        if not v1248 then
                            if not v1249 and table.find(t143, "nil") == nil then
                                table.insert(t143, "nil")
                            end

                            if #t143 == 0 then
                                table.insert(t143, "nil")
                            end

                            v1227 = true
                            v1229.returnType = table.concat(t143, " | ")
                        end
                    end
                end
            end
        end

        if not v1227 then
            return true
        end

        table.clear(p282.variableTypes)
        table.clear(p282.expressionTypes)
    end
end

local function v1263(p284, p285, p286, p287, p288) -- line: 5351
    -- upvalues: v91 (ref), getScriptFunctionSignature (copy), hasScriptLanguageType (copy), sliceByOffset (copy), getScriptAnnotationAnalysisCancellable (copy), v12 (copy), v133 (copy), v330 (copy), v484 (ref), v600 (copy), v623 (copy), v715 (ref), v716 (copy), v719 (copy), v742 (copy), v766 (copy), v787 (copy), inferScriptVariableResolvedTypeAtOffset (ref), v1219 (copy)
    if not p288() then
        return nil
    end

    local v1264 = getScriptAnnotationAnalysisCancellable(p284, p288)

    if v1264 == nil then
        return nil
    end

    local v1265 = v133(p284, p285, v1264, p288)

    if v1265 == nil then
        return nil
    end

    local v1266 = v600(p284, p285, v1265, p288)

    if v1266 == nil then
        return nil
    end

    local v1267 = v330(p284, p285, v1264, v1265, p288)

    if v1267 == nil then
        return nil
    end

    local v1268 = string.split(p284, "\n")
    local t144 = {}
    local n45 = 0

    for _, v1269 in v1268 do
        if not p288() then
            return nil
        end

        table.insert(t144, n45)
        n45 += #v1269 + 1
    end

    if not p288() then
        return nil
    end

    local v1270 = v719(p284, p285)

    if not p288() then
        return nil
    end

    local t145 = {
        source = p284,
        tokens = p285,
        checkpoint = p288,
        workspace = p286,
        annotations = v1264,
        signatures = v1265,
        sourceAnalysis = v1267,
        resolveVisibleDeclaration = p287,
        methodOwnerBoundaries = v1270,
        lines = v1268,
        lineStartOffsets = t144,
        sourcePrefixes = {},
        scopesByOffset = {},
        visibleDeclarations = {},
        parameterTypesByOffset = v1266,
        variableTypes = {},
        expressionTypes = {},
        expressionTokens = {}
    }

    if not v1219(t145, v1265) then
        return nil
    end

    local t146 = {}
    local t147 = {}
    local t148 = {}

    local function v1271(p289, p290) -- line: 5418
        -- upvalues: p284 (copy), p286 (copy), p288 (copy), t145 (copy), sliceByOffset (copy), v484 (ref)
        if not p288() then
            return nil
        end

        local v1274 = math.clamp(math.floor(p289), 0, #p284)
        local v1278 = tostring((math.clamp(math.floor(v1274), 0, #p284))) .. ":" .. p290
        local v1279 = t145.expressionTypes[v1278]

        if v1279 == nil then
            local v1282 = math.clamp(math.floor(v1274), 0, #t145.source)
            local v1283 = t145.sourcePrefixes[v1282]

            if v1283 == nil then
                v1283 = sliceByOffset(t145.source, 0, v1282)
                t145.sourcePrefixes[v1282] = v1283
            end

            local v1284 = v484(v1283, p290, 0, p284, p286, p284, t145, v1274)
            local expressionTypes = t145.expressionTypes

            if v1284 ~= nil then
                expressionTypes[v1278] = v1284
            else
                expressionTypes[v1278] = false
            end

            return v1284
        end

        return if v1279 ~= false then v1279 else nil
    end

    return {
        source = p284,
        tokens = p285,
        annotations = v1264,
        signatures = v1265,
        getVisibleDeclaration = function(p291, p292) -- getVisibleDeclaration | line: 5443
            -- upvalues: t145 (copy), v623 (copy)
            return (v623(t145, p291, p292))
        end,
        inferVariableType = function(p293, p294) -- inferVariableType | line: 5446
            -- upvalues: t145 (copy), inferScriptVariableResolvedTypeAtOffset (ref)
            local v1285 = inferScriptVariableResolvedTypeAtOffset(t145, p293, p294)

            if v1285 ~= nil then
                v1285 = v1285.typeName
            end

            return v1285
        end,
        resolveExpressionType = function(p295, p296) -- resolveExpressionType | line: 5453
            -- upvalues: v1271 (copy)
            local v1286 = v1271(p295, p296)

            if v1286 ~= nil then
                v1286 = v1286.typeName
            end

            return v1286
        end,
        getCallSignature = function(p297, p298) -- getCallSignature | line: 5460
            -- upvalues: p284 (copy), p288 (copy), v1265 (copy), t145 (copy), t146 (copy), v1271 (copy), v91 (ref), getScriptFunctionSignature (copy), v12 (copy), v133 (copy), v716 (copy), v742 (copy), v787 (copy)
            if not p288() then
                return nil
            end

            local v1290 = tostring((math.clamp(math.floor(p297), 0, #p284))) .. ":" .. p298
            local v1291 = t146[v1290]

            if v1291 == nil then
                local v1292 = v787(p298, p288)
                local v1293

                if v1292 ~= nil then
                    local v1295 = v1271(p297, v1292.receiverExpression)

                    if v1295 ~= nil then
                        local member = v1292.member
                        local v1296 = v742(t145.methodOwnerBoundaries, p297)

                        if v1296 == nil then
                            v1296 = false
                        end

                        local v1297 = v716(v1295, member, p284, p284, v1296)

                        if v1297 ~= nil then
                            v1297 = v1297.signature
                        end

                        local v1298

                        if v1297 ~= nil then
                            v1298 = v1297
                        else
                            local v1299 = v1295.typeName .. "." .. member
                            local instance = v1295.instance

                            if instance == nil then
                                instance = false
                            end

                            if instance then
                                v1298 = getScriptFunctionSignature(v1299, true)
                            else
                                local v1300 = v133(p284, nil, nil, v12)[v1299]

                                if v1300 == nil then
                                    v1300 = getScriptFunctionSignature(v1299)
                                end

                                v1298 = v1300
                            end
                        end

                        if v1292.separator ~= ":" or v1295.instance then
                            v1293 = v1298
                        elseif v1298 ~= nil then
                            v1293 = v91(v1298)
                        end
                    end
                else
                    local v1294 = string.gsub(p298, "^%s*(.-)%s*$", "%1")

                    if string.match(v1294, "^[%a_][%w_]*$") ~= nil then
                        v1293 = v1265[v1294]

                        if not v1293 then
                            v1293 = v133(p284, nil, nil, v12)[v1294]

                            if v1293 == nil then
                                v1293 = getScriptFunctionSignature(v1294)
                            end
                        end
                    end
                end

                t146[v1290] = v1293 ~= nil and v1293

                return v1293
            end

            return if v1291 ~= false then v1291 else nil
        end,
        getExpressionMembers = function(p299, p300) -- getExpressionMembers | line: 5488
            -- upvalues: p284 (copy), p288 (copy), t145 (copy), t147 (copy), v1271 (copy), hasScriptLanguageType (copy), v742 (copy), v766 (copy)
            if not p288() then
                return nil
            end

            local v1305 = tostring((math.clamp(math.floor(p299), 0, #p284))) .. ":" .. p300
            local v1306 = t147[v1305]

            if v1306 == nil then
                local v1307 = v1271(p299, p300)
                local t150

                if v1307 ~= nil and (v1307.customTable ~= nil or hasScriptLanguageType(v1307.typeName, v1307.instance)) then
                    t150 = {
                        typeName = v1307.typeName,
                        instance = v1307.instance
                    }

                    local instance = v1307.instance

                    if instance then
                        local customTable = v1307.customTable

                        if customTable ~= nil then
                            customTable = customTable.exact
                        end

                        instance = customTable
                    end

                    t150.exact = instance or nil

                    local v1308 = v742(t145.methodOwnerBoundaries, p299)

                    if v1308 == nil then
                        v1308 = false
                    end

                    t150.items = v766(v1307, p284, p284, v1308)
                end

                t147[v1305] = t150 ~= nil and t150

                return t150
            end

            return if v1306 ~= false then v1306 else nil
        end,
        getMemberAccessRestriction = function(p301, p302, p303) -- getMemberAccessRestriction | line: 5531
            -- upvalues: p284 (copy), p288 (copy), t145 (copy), t148 (copy), v1271 (copy), v715 (ref), v742 (copy)
            if not p288() then
                return nil
            end

            local v1313 = (tostring((math.clamp(math.floor(p301), 0, #p284))) .. ":" .. p302) .. ":" .. p303
            local v1314 = t148[v1313]

            if v1314 == nil then
                local v1315 = v1271(p301, p302)
                local v1316 = if (if v1315 == nil then v1315 else v1315.customTable) == nil then nil else (if v1315.instance then v1315.customTable.instanceMembers else v1315.customTable.staticMembers)[p303]
                local v1317 = (if v1316 == nil then v1316 else v1316.visibility) == nil
                local v1318

                if v1317 then
                    v1318 = v1317
                elseif v1316.visibility == "public" then
                    v1318 = true
                else
                    local v1319 = v715
                    local v1320 = v742(t145.methodOwnerBoundaries, p301)

                    if v1320 == nil then
                        v1320 = false
                    end

                    v1318 = v1319(v1316, p284, p284, v1320)
                end

                local t151 = if v1318 then nil else {
                    visibility = v1316.visibility,
                    declaringType = v1316.declaringType
                }

                t148[v1313] = t151 ~= nil and t151

                return t151
            end

            return if v1314 ~= false then v1314 else nil
        end
    }
end

local function createScriptTypeAnalysisContext(p304, p305, p306, p307) -- line: 5576
    -- upvalues: v12 (copy), v1263 (copy)
    return (v1263(p304, p305, p306, p307, v12))
end

local function createScriptTypeAnalysisContextCancellable(p308, p309, p310, p311, p312) -- line: 5579
    -- upvalues: v1263 (copy)
    return (v1263(p308, p309, p310, p311, p312))
end

local function v1322(p313, p314, p315) -- line: 5582
    -- upvalues: sliceByOffset (copy)
    if p314 < 0 or #p313 < p314 or #p313 == 0 then
        return nil
    end

    local v1323 = if p314 == #p313 then p314 - 1 else p314
    local v1324 = 0
    local v1325 = #p315 - 1

    while v1324 <= v1325 do
        local v1327 = math.floor((v1324 + v1325) / 2)
        local v1328 = p315[v1327 + 1]

        if v1323 < v1328.startOffset then
            v1325 = v1327 - 1
        else
            if not (v1328.endOffset <= v1323) then
                local text = v1328.text

                return if string.match(text, "^[%a_][%w_]*$") ~= nil and v1328.text == sliceByOffset(p313, v1328.startOffset, v1328.endOffset) then {
                    token = v1328,
                    index = v1327
                } else nil
            end

            v1324 = v1327 + 1
        end
    end

    return nil
end

local function v1329(p316, p317, p318, p319, p320) -- line: 5611
    -- upvalues: v91 (ref), v12 (copy), v130 (ref), v131 (ref), v133 (copy)
    local v1330 = p319 - 1
    local v1331 = false

    while true do
        if v1331 then
            v1330 -= 1
        else
            v1331 = true
        end

        if math.max(0, p319 - 32) <= v1330 then
            if p317[v1330 + 1].text == "function" then
                local v1333 = v130(p316, p317, v1330)

                if v1333 == nil or v1333.openOffset < p318.endOffset then
                    return nil
                end

                local v1334 = v131(p316, p317, v1330, v1333.openOffset)

                if v1334 == nil then
                    return nil
                end

                local v1335 = string.match(v1334.path, "([%a_][%w_]*)$")

                if v1335 == nil then
                    return nil
                end

                local v1336 = v1334.startOffset + #v1334.path - #v1335

                if p318.startOffset ~= v1336 or p318.endOffset ~= v1336 + #v1335 then
                    return nil
                end

                local v1337 = string.gsub(v1334.path, ":", ".")
                local v1338 = (p320 or v133(p316, nil, nil, v12))[v1337]

                if v1338 == nil then
                    return nil
                end

                if string.find(v1334.path, ":", 1, true) ~= nil then
                    local parameters

                    if v1338 ~= nil then
                        parameters = v1338.parameters

                        if parameters ~= nil then
                            parameters = parameters[1]

                            if parameters ~= nil then
                                parameters = parameters.name
                            end
                        end
                    else
                        parameters = v1338
                    end

                    local v1339

                    if parameters == "self" then
                        v1339 = v91(v1338)
                    end

                    v1338 = v1339 or v1338
                end

                local v1341 = string.find(v1334.path, ".", 1, true) ~= nil or string.find(v1334.path, ":", 1, true) ~= nil

                return {
                    startOffset = p318.startOffset,
                    endOffset = p318.endOffset,
                    label = p318.text,
                    kind = v1341 and "Method" or "Function",
                    symbolPath = v1337,
                    signature = v1338
                }
            end

            continue
        end

        break
    end

    return nil
end

local function v1342(p321, p322, p323, p324) -- line: 5662
    -- upvalues: sliceByOffset (copy), getScriptAnnotationAnalysis (copy)
    local blocks = (p324 or getScriptAnnotationAnalysis(p321)).blocks
    local v1343 = #blocks - 1
    local v1344 = false
    local v1345

    while true do
        if v1344 then
            v1343 -= 1
        else
            v1344 = true
        end

        if not (v1343 >= 0) then
            return nil
        end

        v1345 = blocks[v1343 + 1]

        if v1345.typeName == nil and v1345.class == nil and v1345.alias == nil and v1345.enum == nil then
            continue
        end

        if v1345.targetStartOffset ~= nil and v1345.targetEndOffset ~= nil and not (p323 <= v1345.targetStartOffset) then
            local v1346 = sliceByOffset(p321, v1345.targetStartOffset, v1345.targetEndOffset)
            local v1347 = string.gsub(v1346, "^(%s*)const(%s+[%a_])", "%1local%2")

            if string.match(v1347, "^local%s+([%a_][%w_]*)") == p322 then
                break
            end
        end
    end

    return v1345
end

local function v1348(p325) -- line: 5692
    local v1349 = if p325 == nil then p325 else p325.class

    if v1349 ~= nil then
        return {
            kind = "class",
            name = v1349.name,
            parentName = v1349.parentName,
            parentNames = v1349.parentNames,
            exact = v1349.exact,
            genericParameters = v1349.genericParameters,
            fields = v1349.fields,
            indexFields = v1349.indexFields,
            operators = v1349.operators
        }
    end

    local v1350 = if p325 == nil then p325 else p325.alias

    if v1350 ~= nil then
        return {
            kind = "alias",
            name = v1350.name,
            typeName = v1350.typeName,
            values = v1350.values
        }
    end

    local v1351 = if p325 == nil then p325 else p325.enum

    return if v1351 ~= nil then {
        kind = "enum",
        name = v1351.name,
        useKeys = v1351.useKeys,
        members = v1351.members
    } else nil
end

local function v1352(p326, p327, p328, p329) -- line: 5736
    -- upvalues: getScriptAnnotationAnalysis (copy), parseScriptAnnotationTypeApplication (copy), splitScriptAnnotationTypeTopLevel (copy), v328 (ref)
    if p327 == nil then
        return nil
    end

    local t153 = {}
    local t154 = {}

    local function v1353(p330) -- line: 5742
        -- upvalues: t153 (copy), t154 (copy), parseScriptAnnotationTypeApplication (copy)
        local v1354 = string.gsub(p330, "^%s*(.-)%s*$", "%1")

        if string.sub(v1354, -1) == "?" then
            local v1355 = string.sub(v1354, 1, -2)

            v1354 = string.gsub(v1355, "^%s*(.-)%s*$", "%1")
        end

        if v1354 == "" or v1354 == "nil" or t154[v1354] ~= nil then
            return nil
        end

        t154[v1354] = true
        table.insert(t153, v1354)

        local v1356 = parseScriptAnnotationTypeApplication(v1354)

        if v1356 ~= nil then
            v1356 = v1356.name
        end

        if v1356 ~= nil and t154[v1356] == nil then
            t154[v1356] = true
            table.insert(t153, v1356)
        end
    end

    v1353(p327)

    for _, v1357 in splitScriptAnnotationTypeTopLevel(p327, "|") do
        v1353(v1357)
    end

    if p329 == nil then
        local v1358 = v328(p327, p326, p328)

        if v1358 ~= nil then
            v1353(v1358)
        end
    end

    local function v1359(p331, p332) -- line: 5779
        -- upvalues: t153 (copy), getScriptAnnotationAnalysis (copy)
        p332 = p332 or getScriptAnnotationAnalysis(p331)

        for _, v1361 in t153 do
            local v1362 = p332.classes[v1361]

            if v1362 ~= nil then
                local v1363

                for v1364, v1365 in p332.blocks do
                    local _ = v1364 - 1
                    local class = v1365.class

                    if class ~= nil then
                        class = class.name
                    end

                    if class == v1361 == true then
                        v1363 = v1365
                        break
                    end

                    v1363 = nil
                end

                local t155 = {
                    annotation = {
                        kind = "class",
                        name = v1362.name,
                        parentName = v1362.parentName,
                        parentNames = v1362.parentNames,
                        exact = v1362.exact,
                        genericParameters = v1362.genericParameters,
                        fields = v1362.fields,
                        indexFields = v1362.indexFields,
                        operators = v1362.operators
                    }
                }
                local description = v1362.description

                if description == nil then
                    description = if v1363 ~= nil then v1363.description else v1363
                end

                t155.description = description
                t155.deprecated = if v1363 ~= nil then v1363.deprecated else v1363

                return t155
            end

            local v1366 = p332.aliases[v1361]

            if v1366 ~= nil then
                local v1367

                for v1368, v1369 in p332.blocks do
                    local _ = v1368 - 1
                    local alias = v1369.alias

                    if alias ~= nil then
                        alias = alias.name
                    end

                    if alias == v1361 == true then
                        v1367 = v1369
                        break
                    end

                    v1367 = nil
                end

                local t156 = {
                    annotation = {
                        kind = "alias",
                        name = v1366.name,
                        typeName = v1366.typeName,
                        values = v1366.values
                    }
                }
                local description = v1366.description

                if description == nil then
                    description = if v1367 ~= nil then v1367.description else v1367
                end

                t156.description = description
                t156.deprecated = if v1367 ~= nil then v1367.deprecated else v1367

                return t156
            end

            local v1370 = p332.enums[v1361]

            if v1370 ~= nil then
                local v1371

                for v1372, v1373 in p332.blocks do
                    local _ = v1372 - 1
                    local enum = v1373.enum

                    if enum ~= nil then
                        enum = enum.name
                    end

                    if enum == v1361 == true then
                        v1371 = v1373
                        break
                    end

                    v1371 = nil
                end

                local t157 = {
                    annotation = {
                        kind = "enum",
                        name = v1370.name,
                        useKeys = v1370.useKeys,
                        members = v1370.members
                    }
                }
                local description = v1370.description

                if description == nil then
                    description = if v1371 ~= nil then v1371.description else v1371
                end

                t157.description = description
                t157.deprecated = if v1371 ~= nil then v1371.deprecated else v1371

                return t157
            end
        end

        return nil
    end

    local v1374 = v1359(p326, p329)

    if v1374 ~= nil or p328 == nil then
        return v1374
    end

    for _, v1375 in p328.scripts do
        local v1376 = v1359(v1375)

        if v1376 ~= nil then
            return v1376
        end
    end

    return nil
end

local function v1377(p333) -- line: 5941
    if p333 == nil then
        return nil
    end

    if p333.kind == "class" then
        local genericParameters = p333.genericParameters

        if genericParameters ~= nil then
            genericParameters = #genericParameters == 0
        end

        local v1378

        if genericParameters == false then
            local genericParameters = p333.genericParameters

            local function v1379(p334) -- line: 5953
                return p334.name
            end

            local v1381 = table.create(#genericParameters)

            for v1382, v1383 in genericParameters do
                local _ = v1382 - 1

                v1381[v1382] = v1383.name
            end

            v1378 = "<" .. table.concat(v1381, ", ") .. ">"
        else
            v1378 = ""
        end

        local parentNames = p333.parentNames

        if not parentNames then
            if p333.parentName ~= nil then
                parentNames = { p333.parentName }
            else
                parentNames = {}
            end
        end

        return "class " .. (if p333.exact == true then "(exact) " else "") .. p333.name .. v1378 .. (if #parentNames == 0 then "" else ": " .. table.concat(parentNames, ", "))
    end

    if p333.kind == "enum" then
        return "enum " .. (if p333.useKeys == true then "(key) " else "") .. p333.name
    end

    local values = p333.values

    local function v1384(p335) -- line: 5974
        if type(p335.value) == "string" then
            return "\"" .. p335.value .. "\""
        end

        return (tostring(p335.value))
    end

    local v1386 = table.create(#values)

    for v1387, v1388 in values do
        local _ = v1387 - 1

        if type(v1388.value) == "string" then
            v1386[v1387] = "\"" .. v1388.value .. "\""
        else
            v1386[v1387] = tostring(v1388.value)
        end
    end

    local v1389 = table.concat(v1386, " | ")
    local typeName = p333.typeName

    if typeName ~= nil then
        v1389 = typeName
    elseif v1389 == "" then
        v1389 = "unknown"
    end

    return "type " .. p333.name .. " = " .. v1389
end

local function v1390(p336, p337) -- line: 5992
    local v1391 = string.find(p336, "\n", p337.endOffset + 1, true)

    if v1391 == nil then
        return #p336
    end

    return v1391 - 1
end

local function v1392(p338, p339, p340) -- line: 5996
    if p340 == nil then
        return {
            offset = p339.startOffset
        }
    end

    local v1393 = p340.getVisibleDeclaration(p339.endOffset, p339.text)

    if v1393 ~= nil then
        v1393 = v1393.startOffset
    end

    local v1394

    if v1393 == p339.startOffset then
        local v1395 = string.find(p338, "\n", p339.endOffset + 1, true)

        v1394 = if v1395 ~= nil then v1395 - 1 else #p338
    else
        v1394 = p339.startOffset
    end

    return {
        offset = v1394,
        declaration = p340.getVisibleDeclaration(v1394, p339.text)
    }
end

local function getScriptHoverContext(p341, p342, p343, p344, p345) -- line: 6015
    -- upvalues: getScriptFunctionSignature (copy), getScriptLanguageMember (copy), getScriptLanguageCompletions (copy), sliceByOffset (copy), getScriptAnnotationAnalysis (copy), getScriptAnnotationBlockAtOffset (copy), v12 (copy), v133 (copy), v181 (ref), v328 (ref), v484 (ref), getCustomTableForType (copy), v716 (copy), v766 (copy), v844 (ref), v1322 (copy), v1329 (copy), v1342 (copy), v1348 (copy), v1352 (copy), v1377 (copy), v1392 (copy)
    local v1396 = v1322(p341, p342, p343)

    if v1396 == nil then
        return nil
    end

    local v1397 = if (if p345 == nil then p345 else p345.source) == p341 then p345 else nil

    if #p341 > 8000 and v1397 == nil then
        return nil
    end

    local token, index = v1396.token, v1396.index

    v1396 = if v1397 ~= nil then v1397.signatures else v1397

    local v1398 = v1329(p341, p343, token, index, v1396)

    if v1398 ~= nil then
        return v1398
    end

    v1398 = {
        startOffset = token.startOffset,
        endOffset = token.endOffset,
        label = token.text
    }

    local v1399 = v1392(p341, token, v1397)

    v1396 = if v1397 ~= nil then v1397.annotations else v1397

    if v1396 == nil then
        v1396 = getScriptAnnotationAnalysis(p341)
    end

    local v1400 = getScriptAnnotationBlockAtOffset(v1396, token.startOffset)
    local v1401 = if v1400 == nil then v1400 else v1400.targetStartOffset
    local v1402, class, v1403

    if v1401 ~= nil and v1400.targetEndOffset ~= nil then
        v1402 = sliceByOffset(p341, v1400.targetStartOffset, v1400.targetEndOffset)

        local v1404 = string.gsub(v1402, "^(%s*)const(%s+[%a_])", "%1local%2")

        if string.match(v1404, "^local%s+([%a_][%w_]*)") == token.text then
            class = v1400.class

            if class ~= nil then
                class = class.name
            end

            v1403 = false
        else
            v1403 = true
        end
    else
        v1403 = true
    end

    local v1405, v1406, alias, v1407, v1408, v1409, class2, alias2, enum

    if not v1403 then
        if class ~= nil then
            v1405 = class
        else
            local alias = v1400.alias

            if alias ~= nil then
                alias = alias.name
            end

            if alias ~= nil then
                v1405 = alias
            else
                local enum = v1400.enum

                if enum ~= nil then
                    enum = enum.name
                end

                v1405 = if enum ~= nil then enum else v1400.typeName
            end
        end

        if v1405 ~= nil then
            local v1410 = if v1397 == nil then v1397 else v1397.inferVariableType(v1399.offset, token.text)
            local v1411

            if v1410 ~= nil then
                alias2 = v1410
            else
                if v1397 == nil then
                    v1411 = v328(v1405, p341, p344)
                end

                alias2 = if v1411 ~= nil then v1411 else v1405
            end

            v1411 = v1348(v1400)
            v1409 = v1352(p341, v1405, p344, v1396)
            v1408 = if v1411 ~= nil then v1411 elseif v1409 ~= nil then v1409.annotation else v1409
            v1406 = {}

            for v1412, v1413 in v1398 do
                v1406[v1412] = v1413
            end

            v1406.kind = "Variable"
            v1406.symbolPath = token.text
            v1406.typeName = alias2
            v1406.declarationText = v1377(v1411)
            v1406.annotation = v1408

            local v1414 = v1400.typeDescription

            if v1414 ~= nil then
                v1407 = v1414
            else
                local class = v1400.class

                if class ~= nil then
                    class = class.description
                end

                if class ~= nil then
                    v1407 = class
                else
                    alias = v1400.alias

                    if alias ~= nil then
                        alias = alias.description
                    end

                    if alias ~= nil then
                        v1407 = alias
                    else
                        class2 = v1400.enum

                        if class2 ~= nil then
                            class2 = class2.description
                        end

                        if class2 ~= nil then
                            v1407 = class2
                        else
                            v1414 = v1400.description

                            if v1414 ~= nil then
                                v1407 = v1414
                            else
                                enum = if v1409 ~= nil then v1409.description else v1409
                                v1407 = enum
                            end
                        end
                    end
                end
            end

            v1406.description = v1407
            v1407 = v1400.deprecated

            if v1407 ~= nil then
                v1406.deprecated = v1407
            elseif v1409 ~= nil then
                v1406.deprecated = v1409.deprecated
            else
                v1406.deprecated = v1409
            end

            return v1406
        end
    end

    local v1415, v1416

    if token.startOffset > 0 then
        v1415 = sliceByOffset(p341, token.startOffset - 1, token.startOffset)
        v1416 = v1415 ~= "." and v1415 ~= ":"
    else
        v1416 = true
    end

    local v1417, v1418, v1419, v1420, v1421, v1422

    if not v1416 then
        v1402 = v181(p341, token.startOffset - 1)

        if v1402 == nil then
            return nil
        end

        local v1423, v1424

        if v1397 == nil then
            v1402 = v484(sliceByOffset(p341, 0, v1402.startOffset), v1402.expression, 0, p341, p344, p341)

            if v1402 == nil or v1415 == ":" and not v1402.instance then
                return nil
            end

            v1400 = v1402.typeName
            v1405 = v1402.instance
            enum = v1400 .. "." .. token.text
            alias2 = sliceByOffset(p341, 0, token.startOffset)
            v1422 = v716(v1402, token.text, p341, alias2)
            v1407 = token.text
            v1424 = if alias2 ~= nil then alias2 else p341

            local v1425 = v716(v1402, v1407, p341, v1424, nil)

            if v1425 ~= nil then
                v1425 = v1425.signature
            end

            if v1425 ~= nil then
                v1417 = v1425
            else
                v1423 = v1402.typeName .. "." .. v1407

                local instance = v1402.instance

                if instance == nil then
                    instance = false
                end

                if instance then
                    v1417 = getScriptFunctionSignature(v1423, true)
                else
                    local v1426 = v133(p341, nil, nil, v12)[v1423]

                    if v1426 == nil then
                        v1426 = getScriptFunctionSignature(v1423)
                    end

                    v1417 = v1426
                end
            end

            v1407 = if v1422 ~= nil then nil else getScriptLanguageMember(v1400, token.text, v1405)
            v1424 = v766(v1402, p341, alias2)
            v1402 = false

            for v1427, v1428 in v1424 do
                local _ = v1427 - 1

                if v1428.label == token.text then
                    v1402 = true
                    break
                end

                v1402 = false
            end

            if v1417 == nil and not v1402 then
                return nil
            end

            alias2 = {}

            for v1429, v1430 in v1398 do
                alias2[v1429] = v1430
            end

            v1405 = if v1422 ~= nil then v1422.completion.kind else v1422

            if v1405 ~= nil then
                alias2.kind = v1405
            else
                v1420 = if v1407 ~= nil then v1407.kind else v1407

                if v1420 ~= nil then
                    alias2.kind = v1420
                else
                    alias2.kind = "Method"
                end
            end

            alias2.symbolPath = enum
            v1421 = if v1422 ~= nil then v1422.typeName else v1422

            if v1421 ~= nil then
                alias2.typeName = v1421
            elseif v1407 ~= nil then
                alias2.typeName = v1407.type
            else
                alias2.typeName = v1407
            end

            alias2.signature = v1417
            v1402 = if v1422 ~= nil then v1422.completion.description else v1422

            if v1402 ~= nil then
                alias2.description = v1402
            elseif v1407 ~= nil then
                alias2.description = v1407.description
            else
                alias2.description = v1407
            end

            if v1422 ~= nil then
                v1422 = v1422.completion.deprecated
            end

            if v1422 ~= nil then
                alias2.deprecated = v1422
            elseif v1417 ~= nil then
                alias2.deprecated = v1417.deprecated
            else
                alias2.deprecated = v1417
            end

            return alias2
        end

        v1418 = v1397.getExpressionMembers(v1402.startOffset, v1402.expression)

        if v1418 == nil or v1415 == ":" and not v1418.instance then
            return nil
        end

        enum = nil

        for v1431, v1432 in v1418.items do
            v1423 = v1431 - 1

            if v1432.label == token.text == true then
                enum = v1432
                break
            end

            enum = nil
        end

        v1419 = v1402.expression .. v1415 .. token.text
        v1409 = v1397.getCallSignature(v1402.startOffset, v1419)

        if enum == nil and v1409 == nil then
            return nil
        end

        v1422 = {}

        for v1433, v1434 in v1398 do
            v1422[v1433] = v1434
        end

        v1406 = if enum ~= nil then enum.kind else enum

        if v1406 == "Value" then
            v1424 = "Variable"
        else
            v1424 = if enum ~= nil then enum.kind else enum

            if v1424 == nil then
                v1424 = "Method"
            end
        end

        v1422.kind = v1424
        v1422.symbolPath = v1418.typeName .. "." .. token.text
        v1422.typeName = v1397.resolveExpressionType(v1402.startOffset, v1419)
        v1422.signature = v1409

        if enum ~= nil then
            v1422.description = enum.description
        else
            v1422.description = enum
        end

        if enum ~= nil then
            enum = enum.deprecated
        end

        if enum ~= nil then
            v1422.deprecated = enum
        elseif v1409 ~= nil then
            v1422.deprecated = v1409.deprecated
        else
            v1422.deprecated = v1409
        end

        return v1422
    end

    v1402 = if v1397 ~= nil then v1397.inferVariableType(v1399.offset, token.text) else v1397

    if v1402 ~= nil then
        v1420 = v1402
    else
        if v1397 ~= nil then
            v1408 = nil
        else
            v1421 = sliceByOffset(p341, 0, token.startOffset)
            alias = token.text
            v1419 = 0
            v1408 = v844(v1421, alias, v1419, p344)

            if v1408 ~= nil then
                v1408 = v1408.typeName
            end
        end

        if v1408 ~= nil then
            v1420 = v1408
        else
            v1418 = v1399.declaration

            if v1418 ~= nil then
                v1418 = v1418.typeName
            end

            v1420 = if v1418 ~= nil then v1418 elseif v1399.declaration ~= nil then "any" else nil
        end
    end

    if v1420 == nil then
        index = if v1397 ~= nil then v1397.signatures[token.text] else v1397

        if index == nil then
            if v1397 ~= nil then
                index = getScriptFunctionSignature(token.text)
            else
                enum = token.text
                index = v133(p341, nil, nil, v12)[enum]

                if index == nil then
                    index = getScriptFunctionSignature(enum)
                end
            end
        end

        if index == nil then
            v1409 = nil

            for v1435, v1436 in (getScriptLanguageCompletions()) do
                v1417 = v1435 - 1

                if v1436.label == token.text == true then
                    v1409 = v1436
                    break
                end

                v1409 = nil
            end

            if v1409 == nil then
                return nil
            end

            v1422 = {}

            for v1437, v1438 in v1398 do
                v1422[v1437] = v1438
            end

            v1422.kind = v1409.kind
            v1422.symbolPath = token.text

            return v1422
        end

        local t158 = {}

        for v1439, v1440 in v1398 do
            t158[v1439] = v1440
        end

        t158.kind = "Function"
        t158.symbolPath = token.text
        t158.signature = index

        return t158
    end

    v1405 = if v1397 ~= nil then nil else getCustomTableForType(p341, v1420, p344)
    v1421 = v1342(p341, token.text, token.startOffset, v1396)
    alias = if v1421 ~= nil then v1421.typeName else v1421

    if alias ~= nil then
        v1422 = alias
    else
        if v1421 ~= nil then
            class2 = v1421.class

            if class2 ~= nil then
                class2 = class2.name
            end
        else
            class2 = v1421
        end

        if class2 ~= nil then
            v1422 = class2
        else
            if v1421 ~= nil then
                alias2 = v1421.alias

                if alias2 ~= nil then
                    alias2 = alias2.name
                end
            else
                alias2 = v1421
            end

            if alias2 ~= nil then
                v1422 = alias2
            else
                if v1421 ~= nil then
                    enum = v1421.enum

                    if enum ~= nil then
                        enum = enum.name
                    end
                else
                    enum = v1421
                end

                v1422 = if enum ~= nil then enum else v1420
            end
        end
    end

    v1407 = v1348(v1421)

    local v1441 = v1352(p341, v1422, p344, v1396)

    v1408 = {}

    for v1442, v1443 in v1398 do
        v1408[v1442] = v1443
    end

    v1408.kind = "Variable"
    v1408.symbolPath = token.text
    v1408.typeName = v1420

    if v1407 ~= nil then
        v1408.annotation = v1407
    elseif v1441 ~= nil then
        v1408.annotation = v1441.annotation
    else
        v1408.annotation = v1441
    end

    local v1444 = if v1421 == nil then v1421 else v1421.typeDescription

    if v1444 ~= nil then
        v1408.description = v1444
    else
        local class

        if v1421 ~= nil then
            class = v1421.class

            if class ~= nil then
                class = class.description
            end
        else
            class = v1421
        end

        if class ~= nil then
            v1408.description = class
        else
            local alias

            if v1421 ~= nil then
                alias = v1421.alias

                if alias ~= nil then
                    alias = alias.description
                end
            else
                alias = v1421
            end

            if alias ~= nil then
                v1408.description = alias
            else
                local enum

                if v1421 ~= nil then
                    enum = v1421.enum

                    if enum ~= nil then
                        enum = enum.description
                    end
                else
                    enum = v1421
                end

                if enum ~= nil then
                    v1408.description = enum
                else
                    local v1445 = if v1421 == nil then v1421 else v1421.description

                    if v1445 ~= nil then
                        v1408.description = v1445
                    else
                        local v1446 = if v1441 == nil then v1441 else v1441.description

                        if v1446 ~= nil then
                            v1408.description = v1446
                        elseif v1405 ~= nil then
                            v1408.description = v1405.description
                        else
                            v1408.description = v1405
                        end
                    end
                end
            end
        end
    end

    if v1421 ~= nil then
        v1421 = v1421.deprecated
    end

    if v1421 ~= nil then
        v1408.deprecated = v1421
    else
        local v1447 = if v1441 == nil then v1441 else v1441.deprecated

        if v1447 ~= nil then
            v1408.deprecated = v1447
        elseif v1405 ~= nil then
            v1408.deprecated = v1405.deprecated
        else
            v1408.deprecated = v1405
        end
    end

    return v1408
end

local function v1448(p346, p347) -- line: 6556
    local v1449 = 0
    local v1450 = #p346 - 1
    local v1451

    while true do
        if not (v1449 <= v1450) then
            return nil
        end

        local v1453 = math.floor((v1449 + v1450) / 2)

        v1451 = p346[v1453 + 1]

        local v1454, v1455

        if p347 < v1451.startOffset then
            v1454 = v1449
            v1455 = v1453 - 1
        elseif v1451.endOffset <= p347 then
            v1455 = v1450
            v1454 = v1453 + 1
        else
            break
        end

        v1450 = v1455
        v1449 = v1454
    end

    return v1451
end

local function v1456(p348, p349, p350) -- line: 6572
    -- upvalues: sliceByOffset (copy), v1448 (copy)
    local v1457 = if p349 < #p348 then v1448(p350, p349) else nil

    if (if v1457 == nil then v1457 else v1457.startOffset) == p349 then
        v1457 = nil
    end

    local v1458 = (if v1457 == nil then v1457 else v1457.type) == "string"

    if not v1458 then
        v1458 = (if v1457 == nil then v1457 else v1457.type) == "comment"
    end

    if not v1458 and not (p349 <= 0) then
        local v1459 = v1448(p350, p349 - 1)

        if (if v1459 == nil then v1459 else v1459.endOffset) == p349 then
            if v1459.type == "comment" then
                if sliceByOffset(p348, p349 - 1, p349) == "\n" then
                    return v1457
                end

                return v1459
            end

            if v1459.type == "string" then
                local v1460 = sliceByOffset(p348, v1459.startOffset, v1459.startOffset + 1)
                local v1461 = sliceByOffset(p348, v1459.endOffset - 1, v1459.endOffset)

                if (v1460 == "\"" or v1460 == "'") and v1461 ~= v1460 then
                    return v1459
                end
            end
        end
    end

    return v1457
end

local function v1462(p351, p352) -- line: 6617
    -- upvalues: sliceByOffset (copy), SCRIPT_LUACATS_TAGS (copy)
    local v1463 = sliceByOffset(p351, 0, p352)
    local v1464 = string.match(v1463, "[^\n]*$")

    if v1464 == nil then
        v1464 = ""
    end

    local v1465 = string.match(v1464, "^%s*%-%-%-@([%a_]*)$")

    if v1465 == nil then
        return nil
    end

    local v1466 = string.lower(v1465)
    local t159 = {}
    local n46 = 0

    for v1467, v1468 in SCRIPT_LUACATS_TAGS do
        local _ = v1467 - 1

        if (v1468.name ~= v1465 and string.sub(v1468.name, 1, #v1466) == v1466) == true then
            n46 += 1
            t159[n46] = v1468
        end
    end

    local function v1471(p353) -- line: 6642
        return {
            kind = "Keyword",
            label = p353.name,
            description = p353.syntax .. "\n" .. p353.description .. (if p353.support == "semantic" then "" elseif p353.support == "deprecated" then "\nLegacy LuaCATS tag." else "\nRecognized for LuaCATS compatibility; it does not change in-game analysis.")
        }
    end

    local v1473 = table.create(#t159)

    for v1474, v1475 in t159 do
        local _ = v1474 - 1

        v1473[v1474] = {
            kind = "Keyword",
            label = v1475.name,
            description = v1475.syntax .. "\n" .. v1475.description .. (if v1475.support == "semantic" then "" elseif v1475.support == "deprecated" then "\nLegacy LuaCATS tag." else "\nRecognized for LuaCATS compatibility; it does not change in-game analysis.")
        }
    end

    return if #v1473 ~= 0 then {
        replaceStartOffset = p352 - #v1465,
        replaceEndOffset = p352,
        items = v1473
    } else nil
end

local function v1476(p354, p355, p356, p357, p358, p359) -- line: 6662
    -- upvalues: getScriptEnumValues (copy), sliceByOffset (copy), splitScriptAnnotationTypeTopLevel (copy), getScriptSignatureContext (copy), v585 (copy)
    local v1477 = sliceByOffset(p354, p357.startOffset, p357.startOffset + 1)

    if v1477 ~= "\"" and v1477 ~= "'" then
        return nil
    end

    local v1478 = sliceByOffset(p354, p357.endOffset - 1, p357.endOffset)
    local v1479 = p357.startOffset + 1
    local v1480 = if v1478 == v1477 then p357.endOffset - 1 else p357.endOffset

    if p355 < v1479 or v1480 < p355 then
        return nil
    end

    local v1481 = sliceByOffset(p354, v1479, p355)
    local v1482, v1483, v1484

    if #v1481 < 1 then
        v1484 = true
    elseif string.find(v1481, "\\", 1, true) ~= nil then
        v1484 = true
    else
        v1482 = getScriptSignatureContext(p354, p355, p356, p358, p359)
        v1483 = if v1482 ~= nil then v1482.parameters else v1482
        v1484 = false
    end

    if v1484 or v1482 == nil or v1483 == nil or #v1483 == 0 then
        return nil
    end

    local v1485 = v1483[v1482.activeParameter + 1]

    if not v1485 then
        v1485 = if v1482.variadic then v1483[#v1483 - 1 + 1] else nil
    end

    if v1485 == nil then
        return nil
    end

    local v1486 = string.lower(v1481)
    local t162 = {}

    for _, v1487 in splitScriptAnnotationTypeTopLevel(v1485.type, "|") do
        local v1488 = string.gsub(string.gsub(v1487, "^%s*(.-)%s*$", "%1"), "%?$", "")
        local v1489 = getScriptEnumValues(v1488) or v585(p354, v1488, p358)

        if v1489 ~= nil then
            for v1490 in v1489 do
                if type(v1490) == "string" and t162[v1490] == nil and string.sub(string.lower(v1490), 1, #v1486) == v1486 then
                    t162[v1490] = true
                end
            end
        end
    end

    if next(t162) == nil then
        return nil
    end

    local t163 = {}

    for v1493 in t162 do
        table.insert(t163, v1493)
    end

    local function v1494(p360, p361) -- line: 6715
        return string.lower(p360) < string.lower(p361)
    end

    table.sort(t163, v1494)

    local t164 = {}
    local n47 = 0

    for v1495, v1496 in t163 do
        local _ = v1495 - 1

        if v1496 ~= v1481 == true then
            n47 += 1
            t164[n47] = v1496
        end
    end

    local function v1497(_, p363) -- line: 6732
        return p363 < 200
    end

    local t165 = {}
    local n48 = 0

    for v1498, v1499 in t164 do
        if v1498 - 1 < 200 == true then
            n48 += 1
            t165[n48] = v1499
        end
    end

    local function v1500(p364) -- line: 6745
        return {
            kind = "Value",
            label = p364
        }
    end

    local v1502 = table.create(#t165)

    for v1503, v1504 in t165 do
        local _ = v1503 - 1

        v1502[v1503] = {
            kind = "Value",
            label = v1504
        }
    end

    return if #v1502 ~= 0 then {
        replaceStartOffset = v1479,
        replaceEndOffset = v1480,
        items = v1502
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
    getScriptCompletionContext = function(p365, p366, p367, p368, p369) -- getScriptCompletionContext | line: 6767
        -- upvalues: getScriptFunctionSignature (copy), getScriptLanguageCompletions (copy), sliceByOffset (copy), v12 (copy), v133 (copy), v181 (ref), v484 (ref), v568 (copy), v716 (copy), v766 (copy), v1456 (copy), v1462 (copy), v1476 (copy)
        local v1505 = if (if p369 == nil then p369 else p369.source) == p365 then p369 else nil
        local v1506 = v1505 == nil and #p365 > 16384
        local v1508 = math.clamp(p366, 0, #p365)

        if p367 ~= nil then
            local v1509 = v1456(p365, v1508, p367)

            if (if v1509 == nil then v1509 else v1509.type) == "comment" then
                return (v1462(p365, v1508))
            end

            if (if v1509 == nil then v1509 else v1509.type) == "string" then
                return (v1476(p365, v1508, p367, v1509, p368, v1505))
            end
        end

        local v1511 = string.byte(p365, v1508 + 1)

        if v1511 ~= nil and (v1511 >= 48 and v1511 <= 57 or v1511 >= 65 and v1511 <= 90 or v1511 == 95 or v1511 >= 97 and v1511 <= 122) then
            return nil
        end

        local v1512 = v1508

        while v1512 > 0 do
            local v1513 = string.byte(p365, v1512)

            if v1513 ~= nil and (v1513 >= 48 and v1513 <= 57 or v1513 >= 65 and v1513 <= 90 or v1513 == 95 or v1513 >= 97 and v1513 <= 122) then
                v1512 -= 1
                continue
            end

            break
        end

        local v1514 = sliceByOffset(p365, v1512, v1508)
        local v1515, v1516, v1517, v1518, v1519

        if v1512 > 0 then
            v1517 = sliceByOffset(p365, v1512 - 1, v1512)

            if v1517 == "." or v1517 == ":" then
                v1519 = v1517
                v1516 = v1517

                local v1520 = v181(p365, v1512 - 1)

                v1515 = v1520
                v1518 = v1520
            end
        end

        if v1518 == nil and (#v1514 < 2 or p367 == nil) then
            return nil
        end

        local v1521 = string.lower(v1514)
        local t166 = {}
        local t167 = {}
        local v1522 = if v1518 == nil then nil elseif v1505 == nil then v1505 else v1505.getExpressionMembers(v1518.startOffset, v1518.expression)
        local v1523 = if v1518 ~= nil and v1505 == nil and not v1506 then v484(sliceByOffset(p365, 0, v1518.startOffset), v1518.expression, 0, p365, p368, p365) else nil

        if v1518 ~= nil and (v1505 ~= nil and v1522 == nil or v1505 == nil and (v1506 or v1523 == nil)) then
            return nil
        end

        local v1524 = if v1522 == nil then v1522 else v1522.typeName
        local v1525 = if v1524 ~= nil then v1524 elseif v1523 == nil then v1523 else v1523.typeName
        local v1526 = if v1522 == nil then v1522 else v1522.instance
        local v1527

        if v1526 ~= nil then
            v1527 = v1526
        else
            local v1528 = if v1523 == nil then v1523 else v1523.instance

            v1527 = v1528 ~= nil and v1528
        end

        if v1525 ~= nil and v1519 == ":" and not v1527 then
            return nil
        end

        local function v1529(p370) -- line: 6859
            -- upvalues: p365 (copy), v1505 (copy), v1508 (copy), v1512 (ref), v1514 (copy), v1515 (ref), v1516 (ref), v1521 (copy), t166 (copy), t167 (copy), v1525 (copy), v1527 (ref), v1506 (copy), v1523 (copy), getScriptFunctionSignature (copy), sliceByOffset (copy), v12 (copy), v133 (copy), v716 (copy)
            if v1527 and v1516 == ":" and p370.kind ~= "Method" or t167[p370.label] ~= nil then
                return nil
            end

            local v1530 = v1514 == ""
            local v1531 = if not v1530 then string.sub(string.lower(p370.label), 1, #v1521) == v1521 else nil

            if not (v1530 or v1531) then
                return nil
            end

            local v1534 = if v1525 == nil then p370.label else v1525 .. "." .. p370.label
            local v1535 = if v1515 == nil then p370.label else v1515.expression .. (v1516 or ".") .. p370.label
            local v1536 = p370.callable == true or p370.kind == "Method"
            local v1537 = false
            local v1538 = false
            local v1539 = false
            local v1540 = false
            local v1541 = false
            local v1542 = false
            local v1543 = false
            local v1544

            if v1536 then
                v1544 = v1536
                v1543 = true
            else
                v1537 = true
            end

            if v1537 then
                if v1505 ~= nil then
                    v1538 = true
                else
                    v1539 = true
                end
            end

            v1537 = false

            local v1545, v1546, v1547

            if v1538 then
                v1545 = v1505
                v1546 = v1515

                if v1546 ~= nil then
                    v1537 = true
                else
                    v1547 = v1546
                    v1540 = true
                end
            end

            v1538 = false

            if v1537 then
                v1547 = v1546.startOffset
                v1540 = true
            end

            v1537 = false

            local v1548

            if v1540 then
                if v1547 ~= nil then
                    v1548 = v1547
                    v1538 = true
                else
                    v1537 = true
                end
            end

            v1540 = false

            if v1537 then
                v1548 = v1512
                v1538 = true
            end

            v1537 = false

            local v1549

            if v1538 then
                v1549 = v1545.getCallSignature(v1548, v1535)
                v1543 = false
            end

            v1538 = false

            if v1539 then
                if v1506 then
                    v1537 = true
                else
                    v1538 = true
                end
            end

            v1539 = false

            if v1538 then
                if v1523 ~= nil then
                    v1539 = true
                else
                    v1540 = true
                end
            end

            v1538 = false

            local v1550, label2, v1551, v1552, v1553

            if v1539 then
                v1550 = v1523
                label2 = p370.label
                v1551 = p365

                local v1554

                v1554, v1552 = sliceByOffset(p365, 0, v1508)

                if v1554 ~= nil then
                    v1553 = v1554
                    v1541 = true
                else
                    v1538 = true
                end
            end

            v1539 = false

            if v1538 then
                v1553 = v1551
                v1541 = true
            end

            v1538 = false

            local v1555, v1556

            if v1541 then
                v1555 = v716(v1550, label2, v1551, v1553, v1552)

                if v1555 ~= nil then
                    v1538 = true
                else
                    v1556 = v1555
                    v1539 = true
                end
            end

            v1541 = false

            if v1538 then
                v1556 = v1555.signature
                v1539 = true
            end

            v1538 = false

            if v1539 then
                if v1556 ~= nil then
                    v1549 = v1556
                    v1543 = false
                else
                    v1538 = true
                end
            end

            v1539 = false

            local v1557, v1558

            if v1538 then
                v1557 = v1550.typeName .. "." .. label2

                local instance = v1550.instance

                if instance ~= nil then
                    v1558 = instance
                    v1541 = true
                else
                    v1539 = true
                end
            end

            v1538 = false

            if v1539 then
                v1558 = false
                v1541 = true
            end

            v1539 = false

            if v1541 then
                if v1558 then
                    v1538 = true
                else
                    v1539 = true
                end
            end

            v1541 = false

            local v1559

            if v1539 then
                local v1560 = v133(v1551, nil, nil, v12)[v1557]

                if v1560 ~= nil then
                    v1559 = v1560
                    v1542 = true
                else
                    v1541 = true
                end
            end

            if v1541 then
                v1559 = getScriptFunctionSignature(v1557)
                v1542 = true
            end

            v1541 = false

            local v1561

            if v1542 then
                v1561 = v1559
                v1541 = true
            end

            v1542 = false

            if v1538 then
                v1561 = getScriptFunctionSignature(v1557, true)
                v1541 = true
            end

            v1538 = false

            if v1541 then
                v1549 = v1561
                v1543 = false
            end

            v1541 = false

            local v1562, v1563

            if v1540 then
                v1562 = p365

                if v1527 ~= nil then
                    v1563 = v1527
                    v1542 = true
                else
                    v1541 = true
                end
            end

            v1540 = false

            if v1541 then
                v1563 = false
                v1542 = true
            end

            v1541 = false

            if v1542 then
                if v1563 then
                    v1540 = true
                else
                    v1541 = true
                end
            end

            v1542 = false

            local v1564

            if v1541 then
                local v1565 = v133(v1562, nil, nil, v12)[v1534]

                if v1565 ~= nil then
                    v1564 = v1565
                    v1538 = true
                else
                    v1542 = true
                end
            end

            if v1542 then
                v1564 = getScriptFunctionSignature(v1534)
                v1538 = true
            end

            v1542 = false

            local v1566

            if v1538 then
                v1566 = v1564
                v1542 = true
            end

            if v1540 then
                v1566 = getScriptFunctionSignature(v1534, true)
                v1542 = true
            end

            if v1542 then
                v1549 = v1566
                v1543 = false
            end

            if v1537 then
                v1549 = nil
                v1543 = false
            end

            if not v1543 then
                v1544 = v1549 ~= nil
            end

            if p370.label == v1514 and (not v1544 or sliceByOffset(p365, v1508, v1508 + 1) == "(") then
                return nil
            end

            t167[p370.label] = true

            local v1567 = v1527

            if v1527 then
                v1567 = v1516 == "." and p370.kind == "Method"
            end

            local v1568 = p370

            if v1544 then
                v1568 = {}

                for v1569, v1570 in p370 do
                    v1568[v1569] = v1570
                end

                v1568.callable = true
                v1568.useColon = v1567
            end

            table.insert(t166, v1568)
        end

        if v1515 == nil and p367 ~= nil then
            for _, v1571 in v568(p365, v1508, p367, v1505) do
                v1529(v1571)
            end
        end

        local v1572 = if v1522 ~= nil then v1522.items elseif v1523 == nil then getScriptLanguageCompletions(v1525, v1527) else v766(v1523, p365, sliceByOffset(p365, 0, v1508))

        for _, v1573 in v1572 do
            v1529(v1573)
        end

        if #t166 == 0 then
            return nil
        end

        local function v1574(p371, p372) -- line: 6923
            -- upvalues: v1514 (copy)
            local v1576 = string.sub(p371.label, 1, #v1514) == v1514

            if v1576 == (string.sub(p372.label, 1, #v1514) == v1514) then
                return string.lower(p371.label) < string.lower(p372.label)
            end

            return v1576
        end

        table.sort(t166, v1574)

        return {
            replaceStartOffset = v1512,
            replaceEndOffset = v1508,
            items = t166
        }
    end,
    getExplicitSelfInstanceSignature = function(p373) -- line: 452
        -- upvalues: v91 (ref)
        local parameters

        if p373 ~= nil then
            parameters = p373.parameters

            if parameters ~= nil then
                parameters = parameters[1]

                if parameters ~= nil then
                    parameters = parameters.name
                end
            end
        else
            parameters = p373
        end

        return if parameters == "self" then v91(p373) else nil
    end,
    getImplicitReceiverCallSignature = function(p374) -- line: 465
        -- upvalues: v91 (ref)
        return if p374 ~= nil then v91(p374) else nil
    end,
    getScriptCallableSignatures = v104,
    getAvailableScriptFunctionSignature = function(p375, p376, p377) -- line: 715
        -- upvalues: getScriptFunctionSignature (copy), v12 (copy), v133 (copy)
        if p377 ~= nil and p377 then
            return (getScriptFunctionSignature(p376, true))
        end

        local v1578 = v133(p375, nil, nil, v12)[p376]

        if v1578 == nil then
            v1578 = getScriptFunctionSignature(p376)
        end

        return v1578
    end,
    getRequiredScriptName = v401,
    getScriptWorkspaceSource = v433,
    isScriptCustomTableType = function(p378, p379, p380) -- line: 3161
        -- upvalues: getCustomTableForType (copy)
        return getCustomTableForType(p378, p379, p380) ~= nil
    end,
    getScriptAnnotationOperatorReturnType = v704,
    getScriptCallSignature = function(p381, p382, p383, p384) -- line: 4288
        -- upvalues: v182 (ref)
        return v182(p381, p382, p383, p384)
    end,
    getScriptMemberAccessRestriction = function(p385, p386, p387, p388, p389) -- line: 4292
        -- upvalues: v484 (ref), v715 (ref)
        local v1579 = v484(p386, p387, 0, p385, p389, p385)

        if (if v1579 == nil then v1579 else v1579.customTable) == nil then
            return nil
        end

        local v1580 = (if v1579.instance then v1579.customTable.instanceMembers else v1579.customTable.staticMembers)[p388]

        return if (if v1580 == nil then v1580 else v1580.visibility) ~= nil and v1580.visibility ~= "public" and not v715(v1580, p385, p386) then {
            visibility = v1580.visibility,
            declaringType = v1580.declaringType
        } else nil
    end,
    getScriptExpressionMembers = function(p390, p391, p392, p393) -- line: 4321
        -- upvalues: hasScriptLanguageType (copy), v484 (ref), v766 (copy)
        local v1581 = v484(p391, p392, 0, p390, p393, p390)

        if v1581 == nil or v1581.customTable == nil and not hasScriptLanguageType(v1581.typeName, v1581.instance) then
            return nil
        end

        local t168 = {
            typeName = v1581.typeName,
            instance = v1581.instance
        }
        local instance = v1581.instance

        if instance then
            local customTable = v1581.customTable

            if customTable ~= nil then
                customTable = customTable.exact
            end

            instance = customTable
        end

        t168.exact = instance or nil
        t168.items = v766(v1581, p390, p391)

        return t168
    end,
    getArrayElementType = v845,
    inferScriptVariableType = function(p394, p395, p396, p397) -- line: 5090
        -- upvalues: v844 (ref)
        local v1582 = if p396 == nil then 0 else p396
        local v1583 = v844(p394, p395, v1582, p397)

        if v1583 ~= nil then
            v1583 = v1583.typeName
        end

        return v1583
    end
}
