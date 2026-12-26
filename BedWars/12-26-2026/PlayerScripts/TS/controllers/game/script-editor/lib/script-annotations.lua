-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local sliceByOffset = RuntimeLib.import(script, script.Parent, "script-document").sliceByOffset
local scanScriptTokens = RuntimeLib.import(script, script.Parent, "script-highlighter").scanScriptTokens
local splitLuauDocTypeAndDescription = RuntimeLib.import(script, script.Parent, "script-luau-doc").splitLuauDocTypeAndDescription
local t1 = {
    add = true,
    sub = true,
    mul = true,
    div = true,
    idiv = true,
    mod = true,
    pow = true,
    unm = true,
    band = true,
    bor = true,
    bxor = true,
    bnot = true,
    shl = true,
    shr = true,
    concat = true,
    len = true,
    eq = true,
    lt = true,
    le = true,
    call = true
}
local t2 = {
    ["disable-next-line"] = true,
    ["disable-line"] = true,
    disable = true,
    enable = true
}

local function v1(p1) -- line: 34
    return (string.gsub(p1, "^%s*(.-)%s*$", "%1"))
end

local t3 = {}

local function v2(p2, p3) -- line: 39
    -- upvalues: sliceByOffset (copy)
    local t4 = {}
    local n1 = 0
    local n2 = 0
    local n3 = 0
    local n4 = 0
    local n5 = 0
    local v4 = false
    local n6 = 0
    local v5 = false
    local v3

    while true do
        if v5 then
            n6 += 1
        else
            v5 = true
        end

        if not (n6 < #p2) then
            break
        end

        local v6 = sliceByOffset(p2, n6, n6 + 1)
        local v7 = v4
        local v8 = n2
        local v9 = n3
        local v10 = n4
        local v11 = n5
        local v12 = n1

        if v3 ~= nil then
            if v4 then
                v6 = v3
                v7 = false
            elseif v6 == "\\" then
                v6 = v3
                v7 = true
            else
                v6 = if v6 == v3 then nil else v3
            end
        elseif v6 ~= "\"" and v6 ~= "'" and v6 ~= "`" then
            if v6 == "(" then
                v8 = n2 + 1
            elseif v6 == ")" then
                v8 = math.max(0, n2 - 1)
            elseif v6 == "[" then
                v9 = n3 + 1
            elseif v6 == "]" then
                v9 = math.max(0, n3 - 1)
            elseif v6 == "{" then
                v10 = n4 + 1
            elseif v6 == "}" then
                v10 = math.max(0, n4 - 1)
            elseif v6 == "<" then
                v11 = n5 + 1
            elseif v6 == ">" then
                v11 = math.max(0, n5 - 1)
            elseif v6 == p3 and n2 == 0 and n3 == 0 and n4 == 0 and n5 == 0 then
                table.insert(t4, (sliceByOffset(p2, n1, n6)))
                v12 = n6 + 1
            end

            v6 = v3
        end

        v4 = v7
        n1 = v12
        n2 = v8
        n3 = v9
        n4 = v10
        n5 = v11
        v3 = v6
    end

    table.insert(t4, (sliceByOffset(p2, n1)))

    return t4
end

local function v19(p4, p5) -- line: 102
    -- upvalues: sliceByOffset (copy)
    local n7 = 0
    local n8 = 0
    local n9 = 0
    local n10 = 0
    local v21 = false
    local n11 = 0
    local v22 = false
    local v20

    while true do
        if v22 then
            n11 += 1
        else
            v22 = true
        end

        if not (n11 < #p4) then
            return nil
        end

        local v23 = sliceByOffset(p4, n11, n11 + 1)

        if v20 ~= nil then
            if v21 then
                v21 = false
            elseif v23 == "\\" then
                v21 = true
            elseif v23 == v20 then
                v20 = nil
            end

            continue
        end

        if v23 == "\"" or v23 == "'" then
            v20 = v23
        else
            if v23 == "`" then
                v20 = v23
                continue
            end

            if v23 == p5 and n7 == 0 and n8 == 0 and n9 == 0 and n10 == 0 then
                break
            end

            if v23 == "(" then
                n7 += 1
            elseif v23 == ")" then
                n7 = math.max(0, n7 - 1)
            elseif v23 == "[" then
                n8 += 1
            elseif v23 == "]" then
                n8 = math.max(0, n8 - 1)
            elseif v23 == "{" then
                n9 += 1
            elseif v23 == "}" then
                n9 = math.max(0, n9 - 1)
            elseif v23 == "<" then
                n10 += 1
            elseif v23 == ">" then
                n10 = math.max(0, n10 - 1)
            end
        end
    end

    return n11
end

local function v28(p6) -- line: 160
    -- upvalues: sliceByOffset (copy), v2 (copy), v19 (copy)
    local t5 = {}

    for _, v29 in v2(p6, ",") do
        local v30 = string.gsub(v29, "^%s*(.-)%s*$", "%1")

        if v30 ~= "" then
            local v31 = v19(v30, ":")
            local v32 = if v31 == nil then v30 else sliceByOffset(v30, 0, v31)
            local v33 = string.gsub(v32, "^%s*(.-)%s*$", "%1")

            if string.match(v33, "^[%a_][%w_]*$") ~= nil then
                local v34

                if v31 ~= nil then
                    local v35 = sliceByOffset(v30, v31 + 1)
                    local v36 = string.gsub(v35, "^%s*(.-)%s*$", "%1")

                    v34 = v36 ~= "" and v36 or nil
                end

                table.insert(t5, {
                    name = v33,
                    constraintTypeName = v34
                })
            end
        end
    end

    return t5
end

local function v37(p7) -- line: 191
    -- upvalues: sliceByOffset (copy)
    local v38 = string.gsub(p7, "^%s*(.-)%s*$", "%1")
    local v39 = sliceByOffset(v38, 0, 1)
    local v40, v41
    local v42 = v38

    if (v39 == "\"" or v39 == "'") and sliceByOffset(v38, (math.max(0, #v38 - 1))) == v39 then
        v40 = sliceByOffset(v38, 1, #v38 - 1)
        v41 = sliceByOffset(v40, 0, 1)

        if v41 == v39 then
        elseif (v41 == "\"" or v41 == "'") and sliceByOffset(v40, (math.max(0, #v40 - 1))) == v41 then
            v42 = v40
        end
    end

    local v45 = sliceByOffset(v42, 0, 1)

    if (v45 == "\"" or v45 == "'") and sliceByOffset(v42, (math.max(0, #v42 - 1))) == v45 then
        return {
            typeName = "string",
            value = sliceByOffset(v42, 1, #v42 - 1)
        }
    end

    local v48 = tonumber((string.gsub(v42, "_", "")))

    if v48 ~= nil then
        return {
            typeName = "number",
            value = v48
        }
    end

    if v42 == "true" then
        return {
            value = true,
            typeName = "boolean"
        }
    end

    return if v42 == "false" then {
        value = false,
        typeName = "boolean"
    } else nil
end

local function v49(p8) -- line: 229
    -- upvalues: v2 (copy), v37 (copy)
    local t7 = {}

    for _, v50 in v2(p8, "|") do
        local v51 = v37(v50)

        if v51 ~= nil then
            table.insert(t7, v51)
        end
    end

    return t7
end

local function v52(p9) -- line: 239
    -- upvalues: sliceByOffset (copy), splitLuauDocTypeAndDescription (copy), v2 (copy)
    local t8 = {}

    for _, v53 in v2(p9, ",") do
        local v54 = string.gsub(v53, "^%s*(.-)%s*$", "%1")

        if v54 ~= "" then
            local v55 = splitLuauDocTypeAndDescription(v54)

            if v55.typeName ~= "" then
                local v56 = sliceByOffset(v54, #v55.typeName)
                local v57 = string.gsub(v56, "^%s*(.-)%s*$", "%1")
                local v58, v59

                if string.sub(v57, 1, 1) == "#" then
                    local v60 = string.sub(v57, 2)
                    local v61 = string.gsub(v60, "^%s*(.-)%s*$", "%1")

                    v59 = v61 ~= "" and v61 or nil
                elseif string.sub(v57, 1, 3) == "..." then
                    local v62 = sliceByOffset(v57, 3)
                    local v63 = string.gsub(v62, "^%s*(.-)%s*$", "%1")

                    if string.sub(v63, 1, 1) == "#" then
                        local v64 = string.sub(v63, 2)

                        v63 = string.gsub(v64, "^%s*(.-)%s*$", "%1")
                    end

                    v59 = v63 ~= "" and v63 or nil
                    v58 = "..."
                else
                    local v65

                    v58, v65 = string.match(v57, "^([%a_][%w_]*)%s*(.-)%s*$")

                    if v58 ~= nil then
                        if v65 == nil then
                            v65 = ""
                        end

                        local v66 = string.gsub(v65, "^%s*(.-)%s*$", "%1")

                        if string.sub(v66, 1, 1) == "#" then
                            local v67 = string.sub(v66, 2)

                            v66 = string.gsub(v67, "^%s*(.-)%s*$", "%1")
                        end

                        v59 = v66 ~= "" and v66 or nil
                    else
                        v58 = nil
                        v59 = v55.description
                    end
                end

                table.insert(t8, {
                    typeName = v55.typeName,
                    name = v58,
                    variadic = v58 == "..." or nil,
                    description = v59
                })
            end
        end
    end

    return t8
end

local function v68(p10) -- line: 301
    -- upvalues: sliceByOffset (copy), v2 (copy), v28 (copy), v52 (copy)
    local v69 = string.gsub(p10, "^%s*(.-)%s*$", "%1")

    if sliceByOffset(v69, 0, 3) ~= "fun" then
        return nil
    end

    local n12 = 3

    while true do
        if n12 < #v69 then
            local v70 = sliceByOffset(v69, n12, n12 + 1)

            if string.gsub(v70, "^%s*(.-)%s*$", "%1") == "" then
                n12 += 1
                continue
            end
        end

        break
    end

    local v71

    if sliceByOffset(v69, n12, n12 + 1) == "<" then
        local v72 = string.match(sliceByOffset(v69, n12), "^(%b<>)")

        if v72 == nil then
            return nil
        end

        v71 = v28(sliceByOffset(v72, 1, #v72 - 1))

        if #v71 == 0 then
            v71 = nil
        end

        n12 += #v72

        while true do
            if n12 < #v69 then
                local v73 = sliceByOffset(v69, n12, n12 + 1)

                if string.gsub(v73, "^%s*(.-)%s*$", "%1") == "" then
                    n12 += 1
                    continue
                end
            end

            break
        end
    end

    local v74 = string.match(sliceByOffset(v69, n12), "^(%b())")

    if v74 == nil then
        return nil
    end

    local v75 = n12 + #v74
    local t10 = {}
    local v76 = false

    for _, v77 in v2(sliceByOffset(v74, 1, #v74 - 1), ",") do
        local v78 = string.gsub(v77, "^%s*(.-)%s*$", "%1")

        if v78 ~= "" then
            if string.sub(v78, 1, 3) == "..." then
                local v79 = string.match(v78, "^%.%.%.%s*:%s*(.-)%s*$")
                local t11 = {
                    name = "..."
                }

                t11.type = if v79 == nil then "any" else v79
                v76 = true
                table.insert(t10, t11)
            else
                local v80, v81 = string.match(v78, "^([%a_][%w_]*%??)%s*:%s*(.-)%s*$")

                if v80 == nil or v81 == nil then
                    table.insert(t10, {
                        name = "arg" .. tostring(#t10 + 1),
                        type = v78
                    })
                else
                    local v83 = string.sub(v80, -1) == "?"

                    if v83 then
                        v80 = string.sub(v80, 1, -2)
                    end

                    table.insert(t10, {
                        name = v80,
                        type = v81,
                        optional = v83 or nil
                    })
                end
            end
        end
    end

    local v84 = sliceByOffset(v69, v75)
    local v85 = string.gsub(v84, "^%s*(.-)%s*$", "%1")
    local v86 = string.match(v85, "^:%s*(.-)%s*$")
    local v87 = if v86 == nil then {} else v52(v86)
    local t14 = {
        parameterCount = #t10,
        variadic = v76,
        parameters = t10,
        genericParameters = v71,
        returns = if #v87 == 0 then nil else v87
    }
    local v88 = v87[1]

    t14.returnType = if v88 ~= nil then v88.typeName else v88

    local v89 = v87[1]

    t14.description = if v89 ~= nil then v89.description else v89

    return t14
end

local function v90(p11, p12) -- line: 393
    -- upvalues: sliceByOffset (copy), scanScriptTokens (copy), v2 (copy), v37 (copy)
    local t15 = {}

    if p12 ~= nil then
        local v93 = sliceByOffset(p11, p12, (math.min(#p11, p12 + 32768)))
        local v94 = scanScriptTokens(v93)
        local v95, v96
        local n13 = 0
        local v97, v98

        for _, v99 in v94 do
            if v99.type ~= "comment" and v99.type ~= "string" then
                local n14 = 0
                local v100 = false

                while true do
                    if v100 then
                        n14 += 1
                    else
                        v100 = true
                    end

                    if n14 < #v99.text then
                        local v101 = sliceByOffset(v99.text, n14, n14 + 1)

                        if v101 == "{" then
                            if v95 == nil then
                                v95 = v99.startOffset + n14
                            end

                            n13 += 1
                        elseif v101 == "}" and v95 ~= nil then
                            n13 -= 1

                            if n13 == 0 then
                                v96 = v99.startOffset + n14 + 1
                                break
                            end
                        end

                        continue
                    end

                    break
                end

                if v96 ~= nil then
                    v97 = v95
                    v98 = v96
                    break
                end
            end

            v98 = v96
            v97 = v95
        end

        if v97 ~= nil and v98 ~= nil then
            local t16 = {}
            local v102 = v97

            for _, v103 in v94 do
                if v103.type == "comment" and not (v103.endOffset <= v97 or v98 <= v103.startOffset) then
                    local v104 = math.max(v97, v103.startOffset)
                    local v105 = math.min(v98, v103.endOffset)

                    if v102 < v104 then
                        table.insert(t16, (sliceByOffset(v93, v102, v104)))
                    end

                    v102 = v105
                    table.insert(t16, (string.gsub(sliceByOffset(v93, v104, v105), "[^\n]", " ")))
                end
            end

            if v102 < v98 then
                table.insert(t16, (sliceByOffset(v93, v102, v98)))
            end

            local v109 = table.concat(t16, "")

            for _, v110 in v2(sliceByOffset(v109, 1, #v109 - 1), ",") do
                local v111, v112 = string.match(v110, "^%s*([%a_][%w_]*)%s*=%s*(.-)%s*$")

                if v111 ~= nil and v112 ~= nil then
                    local v113 = v37(v112)

                    if v113 ~= nil then
                        t15[v111] = v113
                    end
                end
            end
        end
    end

    return t15
end

local function v114(p13) -- line: 475
    -- upvalues: sliceByOffset (copy), splitLuauDocTypeAndDescription (copy), v2 (copy), v19 (copy), v28 (copy)
    local v115 = string.gsub(p13, "^%s*(.-)%s*$", "%1")
    local v116 = string.match(v115, "^%(%s*exact%s*%)%s*(.*)$")
    local v117 = false

    if v116 ~= nil then
        v115 = string.gsub(v116, "^%s*(.-)%s*$", "%1")
        v117 = true
    end

    local v118 = v19(v115, ":")
    local v119 = if v118 == nil then v115 else sliceByOffset(v115, 0, v118)
    local v120 = string.gsub(v119, "^%s*(.-)%s*$", "%1")
    local v121

    if v118 ~= nil then
        local v122 = sliceByOffset(v115, v118 + 1)

        v121 = string.gsub(v122, "^%s*(.-)%s*$", "%1")
    end

    local v123, v124 = string.match(v120, "^([%a_][%w_%.]*)(.*)$")

    if v123 == nil then
        return nil
    end

    if v124 == nil then
        v124 = ""
    end

    local v125 = string.gsub(v124, "^%s*(.-)%s*$", "%1")
    local v126 = {}

    if string.sub(v125, 1, 1) == "<" then
        local v127 = string.match(v125, "^(%b<>)")

        if v127 ~= nil then
            v126 = v28(sliceByOffset(v127, 1, #v127 - 1))

            local v128 = sliceByOffset(v125, #v127)

            v125 = string.gsub(v128, "^%s*(.-)%s*$", "%1")
        end
    end

    local t17 = {}
    local v129

    if v121 == nil or v121 == "" then
        v129 = v125
    else
        local v130 = v2(v121, ",")
        local n15 = 0
        local v131 = false

        while true do
            if v131 then
                n15 += 1
            else
                v131 = true
            end

            if not (n15 < #v130) then
                v129 = v125
                break
            end

            local v132 = splitLuauDocTypeAndDescription(v130[n15 + 1])

            if v132.typeName ~= "" then
                table.insert(t17, v132.typeName)
            end

            if n15 == #v130 - 1 and v125 == "" and v132.description ~= nil then
                v125 = v132.description
            end
        end
    end

    local t18 = {
        name = v123,
        parentNames = t17,
        exact = v117,
        genericParameters = v126
    }

    t18.description = if v129 == "" or not v129 then nil else v129

    return t18
end

local function v133(p14) -- line: 543
    -- upvalues: sliceByOffset (copy), splitLuauDocTypeAndDescription (copy), v19 (copy)
    local v134 = string.gsub(p14, "^%s*(.-)%s*$", "%1")
    local v135 = v19(v134, ":")

    if v135 == nil then
        return nil
    end

    local v136 = sliceByOffset(v134, 0, v135)
    local v137 = string.gsub(v136, "^%s*(.-)%s*$", "%1")
    local v138 = splitLuauDocTypeAndDescription(sliceByOffset(v134, v135 + 1))

    if v138.typeName == "" then
        return nil
    end

    local v139, v140 = string.match(v137, "^([%a_][%w_]*)%s*(%b())%s*$")

    if v139 == nil then
        v139 = string.match(v137, "^([%a_][%w_]*)$")
        v140 = nil
    end

    if v139 == nil then
        return nil
    end

    local v141

    if v140 ~= nil then
        local v142 = sliceByOffset(v140, 1, #v140 - 1)
        local v143 = string.gsub(v142, "^%s*(.-)%s*$", "%1")

        v141 = v143 ~= "" and v143 or nil
    end

    return {
        operation = v139,
        parameterTypeName = v141,
        returnTypeName = v138.typeName,
        description = v138.description
    }
end

local function v144(p15) -- line: 580
    -- upvalues: sliceByOffset (copy), t2 (copy), v2 (copy), v19 (copy)
    local v145 = string.gsub(p15, "^%s*(.-)%s*$", "%1")
    local v146 = v19(v145, ":")

    if v146 == nil then
        return nil
    end

    local v147 = sliceByOffset(v145, 0, v146)
    local v148 = string.gsub(v147, "^%s*(.-)%s*$", "%1")

    if t2[v148] == nil then
        return nil
    end

    local v149 = v2(sliceByOffset(v145, v146 + 1), ",")
    local v151 = table.create(#v149)

    for v152, v153 in v149 do
        local _ = v152 - 1

        v151[v152] = string.gsub(v153, "^%s*(.-)%s*$", "%1")
    end

    local function v154(p16) -- line: 597
        return p16 ~= ""
    end

    local t19 = {}
    local n16 = 0

    for v155, v156 in v151 do
        local _ = v155 - 1

        if v156 ~= "" == true then
            n16 += 1
            t19[n16] = v156
        end
    end

    return if #t19 ~= 0 then {
        state = v148,
        codes = t19
    } else nil
end

local function v157(p17) -- line: 619
    -- upvalues: v2 (copy)
    local v158, v159 = string.match(p17, "^%s*([%a_][%w_]*)%s+(.+)$")

    if v158 == nil or v159 == nil then
        return nil
    end

    local t20 = {}

    for _, v160 in v2(v159, ",") do
        local v161 = string.gsub(v160, "^%s*(.-)%s*$", "%1")
        local v162 = string.sub(v161, 1, 1)

        if v162 == "+" or v162 == "-" then
            local v163 = string.sub(v161, 2)

            v161 = string.gsub(v163, "^%s*(.-)%s*$", "%1")
        else
            v162 = nil
        end

        if v161 ~= "" then
            table.insert(t20, {
                operation = v162,
                typeName = v161,
                optional = v161 == "?"
            })
        end
    end

    return if #t20 ~= 0 then {
        name = v158,
        changes = t20
    } else nil
end

local function v164(p18, p19, p20, p21, p22, p23) -- line: 648
    -- upvalues: sliceByOffset (copy), splitLuauDocTypeAndDescription (copy), v28 (copy), v37 (copy), v49 (copy), v52 (copy), v68 (copy), v90 (copy), v114 (copy), v133 (copy), v144 (copy), v157 (copy)
    local t22 = {}
    local t23 = {}
    local t24 = {}
    local t25 = {}
    local t26 = {}
    local t27 = {}
    local t28 = {}
    local t29 = {}
    local t30 = {}
    local t31 = {}
    local t32 = {}
    local t33 = {}
    local name = nil
    local v165 = {}
    local v166 = false
    local v167 = {}
    local description = nil
    local v168 = nil
    local typeName = nil
    local description2 = nil
    local v169 = nil
    local v170 = false
    local v171 = nil
    local v172 = nil
    local description3 = nil
    local v173 = nil
    local v174 = nil
    local v175 = nil

    for _, v176 in p19 do
        local v177 = string.gsub(v176, "^%s*(.-)%s*$", "%1")
        local v178, v179 = string.match(v177, "^@([%a_][%w_]*)%s*(.-)%s*$")

        if v178 ~= nil then
            if v179 == nil then
                v179 = ""
            end

            if v178 == "param" then
                local t34 = if string.sub(v179, 1, 3) == "..." then { string.match(v179, "^(%.%.%.)%s+(.+)$") } else { string.match(v179, "^([%a_][%w_]*%??)%s+(.+)$") }
                local v182 = t34[1]
                local v183 = t34[2]

                if v182 ~= nil and v183 ~= nil then
                    local v184 = splitLuauDocTypeAndDescription(v183)
                    local v185 = string.sub(v182, -1) == "?"

                    if v185 then
                        v182 = string.sub(v182, 1, -2)
                    end

                    t22[v182] = {
                        name = v182,
                        type = v184.typeName,
                        optional = v185 or nil,
                        description = v184.description
                    }
                end
            elseif v178 == "return" then
                for _, v186 in v52(v179) do
                    table.insert(t23, v186)
                end
            elseif v178 == "generic" then
                for _, v187 in v28(v179) do
                    table.insert(t24, v187)
                end
            elseif v178 == "type" then
                local v188 = splitLuauDocTypeAndDescription(v179)
                local typeName = v188.typeName

                v172 = typeName ~= "" and typeName or nil
                description3 = v188.description
            elseif v178 == "class" then
                local v189 = v114(v179)

                if v189 ~= nil then
                    name = v189.name
                    v165 = v189.parentNames
                    v166 = v189.exact
                    v167 = v189.genericParameters
                    description = v189.description
                end
            elseif v178 == "field" then
                local v190 = string.match(v179, "^([%a_]+)%s+")

                if v190 ~= nil then
                    if v190 == "public" or v190 == "protected" or v190 == "private" or v190 == "package" then
                        local v191 = sliceByOffset(v179, #v190)

                        v179 = string.gsub(v191, "^%s*(.-)%s*$", "%1")
                    else
                        v190 = nil
                    end
                end

                local v192, v193 = string.match(v179, "^(%b[])%s+(.+)$")

                if v192 == nil or v193 == nil then
                    local v194, v195 = string.match(v179, "^([%a_][%w_]*%??)%s+(.+)$")

                    if v194 ~= nil and v195 ~= nil then
                        local v196 = splitLuauDocTypeAndDescription(v195)
                        local v197 = string.sub(v194, -1) == "?"

                        if v197 then
                            v194 = string.sub(v194, 1, -2)
                        end

                        table.insert(t25, {
                            name = v194,
                            typeName = v196.typeName,
                            optional = v197,
                            visibility = v190,
                            description = v196.description
                        })
                    end
                else
                    local v198 = splitLuauDocTypeAndDescription(v193)
                    local v199 = sliceByOffset(v192, 1, #v192 - 1)
                    local v200 = string.gsub(v199, "^%s*(.-)%s*$", "%1")

                    if v200 ~= "" and v198.typeName ~= "" then
                        table.insert(t26, {
                            keyTypeName = v200,
                            typeName = v198.typeName,
                            visibility = v190,
                            description = v198.description
                        })
                    end
                end
            elseif v178 == "alias" then
                local v201

                v168, v201 = string.match(v179, "^([%a_][%w_%.]*)%s*(.-)%s*$")

                if v201 ~= nil and v201 ~= "" then
                    local v202 = splitLuauDocTypeAndDescription(v201)

                    typeName = v202.typeName
                    description2 = v202.description

                    for _, v203 in v49(v202.typeName) do
                        table.insert(t33, v203)
                    end
                end
            elseif v178 == "enum" then
                local v204 = string.match(v179, "^%(%s*key%s*%)%s*(.*)$")

                v170 = v204 ~= nil

                if v204 ~= nil then
                    v179 = v204
                end

                v169, v171 = string.match(v179, "^([%a_][%w_%.]*)%s*(.-)%s*$")

                if v171 == "" then
                    v171 = nil
                end
            elseif v178 == "operator" then
                local v205 = v133(v179)

                if v205 ~= nil then
                    table.insert(t27, v205)
                end
            elseif v178 == "overload" then
                local v206 = v68(v179)

                if v206 ~= nil then
                    table.insert(t28, v206)
                end
            elseif v178 == "deprecated" then
                v173 = string.gsub(v179, "^%s*(.-)%s*$", "%1")

                if v173 == "" then
                    v173 = true
                end
            elseif v178 == "nodiscard" then
                v174 = true
            elseif v178 == "private" or v178 == "protected" or v178 == "package" then
                v175 = v178
            elseif v178 == "diagnostic" then
                local v207 = v144(v179)

                if v207 ~= nil then
                    table.insert(t29, v207)
                end
            elseif v178 == "cast" then
                local v208 = v157(v179)

                if v208 ~= nil then
                    table.insert(t30, v208)
                end
            elseif v178 == "see" then
                local v209 = string.gsub(v179, "^%s*(.-)%s*$", "%1")

                if v209 ~= "" then
                    table.insert(t31, v209)
                end
            end
        elseif string.sub(v177, 1, 1) == "|" then
            local v181 = v37(splitLuauDocTypeAndDescription(sliceByOffset(v177, 1)).typeName)

            if v181 ~= nil then
                table.insert(t33, v181)
            end
        else
            table.insert(t32, v177)
        end
    end

    local v210 = table.concat(t32, "\n")
    local v211 = string.gsub(v210, "^%s*(.-)%s*$", "%1")
    local t37 = if name == nil then nil else {
        name = name,
        parentName = v165[1],
        parentNames = v165,
        exact = v166,
        genericParameters = v167,
        description = description,
        fields = t25,
        indexFields = t26,
        operators = t27
    }
    local t38 = if v168 == nil then nil else {
        name = v168,
        typeName = typeName,
        description = description2,
        values = t33
    }
    local t39 = if v169 == nil then nil else {
        name = v169,
        useKeys = v170,
        description = v171,
        members = v90(p18, p22)
    }

    return {
        startOffset = p20,
        endOffset = p21,
        targetStartOffset = p22,
        targetEndOffset = p23,
        description = if v211 == "" then nil else v211,
        parameters = t22,
        returns = t23,
        generics = t24,
        typeName = v172,
        typeDescription = description3,
        class = t37,
        alias = t38,
        enum = t39,
        operators = t27,
        overloads = t28,
        deprecated = v173,
        nodiscard = v174,
        visibility = v175,
        diagnostics = t29,
        casts = t30,
        see = t31
    }
end

local function getScriptAnnotationAnalysisCancellable(p24, p25) -- line: 879
    -- upvalues: t3 (copy), v164 (copy)
    local v212 = t3[p24]

    if v212 ~= nil then
        return v212
    end

    local t41 = {}
    local t42 = {}
    local t43 = {}
    local t44 = {}
    local t45 = {}
    local t46 = {}

    local function v213(p26) -- line: 894
        -- upvalues: t41 (copy), t42 (copy), t43 (copy), t44 (copy), t45 (copy)
        table.insert(t41, p26)

        if p26.targetStartOffset ~= nil and p26.targetEndOffset ~= nil then
            table.insert(t42, p26)
        end

        if p26.class ~= nil then
            t43[p26.class.name] = p26.class
        end

        if p26.alias ~= nil then
            t44[p26.alias.name] = p26.alias
        end

        if p26.enum == nil then
            return
        end

        t45[p26.enum.name] = p26.enum
    end

    local n17 = 0
    local n18 = 0
    local v214

    for _, v215 in string.split(p24, "\n") do
        if not p25() then
            return nil
        end

        local v216 = string.match(v215, "^%s*%-%-%-%s?(.-)%s*$")

        if v216 ~= nil then
            if v214 == nil then
                v214 = n18
            end

            table.insert(t46, v216)
            n17 = n18 + #v215
        elseif v214 ~= nil then
            local v217 = string.gsub(v215, "^%s*(.-)%s*$", "%1")
            local v218 = string.match(v215, "^(%s*)")
            local v219

            if v217 ~= "" then
                if v218 ~= nil then
                    v218 = #v218
                end

                if v218 == nil then
                    v218 = 0
                end

                v219 = n18 + v218
            end

            v213((v164(p24, t46, v214, n17, v219, if v217 == "" then nil else n18 + #v215)))
            v214 = nil
            table.clear(t46)
        end

        n18 += #v215 + 1
    end

    if v214 ~= nil then
        if not p25() then
            return nil
        end

        v213((v164(p24, t46, v214, n17)))
    end

    local t47 = {
        blocks = t41,
        targetedBlocks = t42,
        classes = t43,
        aliases = t44,
        enums = t45
    }
    local n19 = 0

    for _ in t3 do
        n19 += 1
    end

    if n19 >= 32 then
        table.clear(t3)
    end

    t3[p24] = t47

    return t47
end

local function getScriptAnnotationAnalysis(p27) -- line: 981
    -- upvalues: getScriptAnnotationAnalysisCancellable (copy)
    return (getScriptAnnotationAnalysisCancellable(p27, function() -- line: 982
        return true
    end))
end

local function getScriptAnnotationBlockAtOffset(p28, p29) -- line: 986
    local targetedBlocks = p28.targetedBlocks
    local v221 = 0
    local v222 = #targetedBlocks - 1

    while v221 <= v222 do
        local v224 = math.floor((v221 + v222) / 2)

        if targetedBlocks[v224 + 1].targetStartOffset <= p29 then
            v221 = v224 + 1
        else
            v222 = v224 - 1
        end
    end

    if not (v222 < 0) then
        local v225 = targetedBlocks[v222 + 1]

        if p29 <= v225.targetEndOffset then
            return v225
        end
    end

    return nil
end

local function resolveScriptAnnotationType(p30, p31, p32) -- line: 1006
    -- upvalues: v2 (copy), getScriptAnnotationAnalysisCancellable (copy), resolveScriptAnnotationType (copy)
    local v226 = p32
    local v227 = p32

    if p32 == nil then
        v226 = 0
        v227 = 0
    end

    if v227 > 8 then
        return p31
    end

    local v228 = string.gsub(p31, "^%s*(.-)%s*$", "%1")
    local v229 = string.sub(v228, -1) == "?"
    local v230, v231

    if v229 then
        local v232 = string.sub(v228, 1, -2)

        v230 = string.gsub(v232, "^%s*(.-)%s*$", "%1")
        v231 = v230 == ""
    end

    if v229 and not v231 then
        return resolveScriptAnnotationType(p30, v230, v227 + 1) .. " | nil"
    end

    if string.sub(v228, -2) == "[]" then
        local v234 = string.sub(v228, 1, -3)
        local v235 = string.gsub(v234, "^%s*(.-)%s*$", "%1")
        local v233

        if v235 ~= "" then
            local v236 = resolveScriptAnnotationType(p30, v235, v227 + 1)

            v233 = if string.find(v236, "|", 1, true) ~= nil then "(" .. v236 .. ")[]" else v236 .. "[]"

            return v233
        end
    end

    local v237 = string.match(v228, "^%{%s*([%a_][%w_%.]*)%s*%}$")

    if v237 ~= nil then
        return "{" .. resolveScriptAnnotationType(p30, v237, v227 + 1) .. "}"
    end

    local v238 = getScriptAnnotationAnalysisCancellable(p30, function() -- line: 982
        return true
    end).aliases[v228]

    if (if v238 == nil then v238 else v238.typeName) ~= nil and v238.typeName ~= v228 then
        return resolveScriptAnnotationType(p30, v238.typeName, v227 + 1)
    end

    local v239 = v2(v228, "|")

    if #v239 <= 1 then
        return v228
    end

    local v241 = table.create(#v239)

    for v242, v243 in v239 do
        local _ = v242 - 1

        v241[v242] = resolveScriptAnnotationType(p30, v243, v226 + 1)
    end

    return table.concat(v241, " | ")
end

return {
    getScriptAnnotationAnalysisCancellable = getScriptAnnotationAnalysisCancellable,
    getScriptAnnotationAnalysis = getScriptAnnotationAnalysis,
    getScriptAnnotationBlockAtOffset = getScriptAnnotationBlockAtOffset,
    resolveScriptAnnotationType = resolveScriptAnnotationType,
    getScriptAnnotationEnumValues = function(p33, p34) -- getScriptAnnotationEnumValues | line: 1059
        -- upvalues: v2 (copy), v37 (copy), getScriptAnnotationAnalysisCancellable (copy)
        local v244 = getScriptAnnotationAnalysisCancellable(p33, function() -- line: 982
            return true
        end)
        local t48 = {}
        local t49 = {}
        local v245

        v245 = function(p35, p36) -- line: 1064
            -- upvalues: v245 (ref), v244 (copy), t48 (copy), t49 (copy), v2 (copy), v37 (copy)
            if p36 > 8 then
                return nil
            end

            for _, v246 in v2(p35, "|") do
                local v247 = string.gsub(v246, "^%s*(.-)%s*$", "%1")
                local v248 = v37(v247)

                if v248 ~= nil then
                    t48[v248.value] = true
                end

                if t49[v247] == nil then
                    t49[v247] = true

                    local v249 = v244.aliases[v247]

                    if v249 ~= nil then
                        for _, v250 in v249.values do
                            t48[v250.value] = true
                        end

                        if v249.typeName ~= nil then
                            v245(v249.typeName, p36 + 1)
                        end
                    end

                    local v251 = v244.enums[v247]

                    if v251 ~= nil then
                        for v252, v253 in v251.members do
                            t48[if v251.useKeys then v252 else v253.value] = true
                        end
                    end
                end
            end
        end

        v245(p34, 0)

        return if next(t48) ~= nil then t48 else nil
    end,
    SCRIPT_ANNOTATION_OPERATOR_NAMES = t1,
    SCRIPT_ANNOTATION_DIAGNOSTIC_STATES = t2,
    parseScriptAnnotationFunctionType = v68
}
