-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, script.Parent, "script-document")
local ScriptDocument, sliceByOffset = v1.ScriptDocument, v1.sliceByOffset
local scanScriptTokens = RuntimeLib.import(script, script.Parent, "script-highlighter").scanScriptTokens

local function isInsideScriptLiteral(p1, p2, p3) -- line: 9
    -- upvalues: sliceByOffset (copy), scanScriptTokens (copy)
    local v4 = math.clamp(math.floor(p2), 0, #p1)
    local v5, v6

    if p3 ~= nil then
        local v7 = 0
        local v8 = #p3 - 1
        local v9

        while true do
            if v7 <= v8 then
                local v11 = math.floor((v7 + v8) / 2)

                v9 = p3[v11 + 1]

                if v4 < v9.startOffset then
                    v8 = v11 - 1
                    continue
                end

                if v9.endOffset <= v4 then
                    v7 = v11 + 1
                    continue
                end

                if v9.startOffset < v4 then
                    if v9.type == "string" or v9.type == "comment" then
                        break
                    end

                    return false
                end
            end

            v5 = scanScriptTokens(sliceByOffset(p1, 0, v4) .. " ")
            v6 = v5[#v5 - 1 + 1]

            if v6 == nil then
                return false
            end

            if v6.type == "string" then
                return true
            end

            return v6.type == "comment"
        end

        local v12 = v4 - v9.startOffset

        if not (v9.type == "comment" and v12 == 1 and string.sub(v9.text, 1, 2) == "--") then
            local v14 = string.match(v9.text, "^%[=*%[")

            if v9.type ~= "string" or v14 == nil or not (v12 < #v14) then
                return true
            end
        end
    end

    v5 = scanScriptTokens(sliceByOffset(p1, 0, v4) .. " ")
    v6 = v5[#v5 - 1 + 1]

    if v6 == nil then
        return false
    end

    if v6.type == "string" then
        return true
    end

    return v6.type == "comment"
end

local function v15(p4, p5) -- line: 46
    local v18 = math.clamp(math.floor(p5.startOffset), 0, #p4)
    local v21 = math.clamp(math.floor(p5.endOffset), 0, #p4)

    if v18 <= v21 then
        return {
            startOffset = v18,
            endOffset = v21
        }
    end

    return {
        startOffset = v21,
        endOffset = v18
    }
end

local function v22(p6, p7, p8) -- line: 57
    -- upvalues: sliceByOffset (copy)
    local t1 = {}

    local function v23(p9, p10) -- line: 60
        -- upvalues: p7 (copy)
        local n1 = 0

        for _, v24 in p7 do
            if p9 < v24.startOffset or p9 == v24.startOffset and not p10 then
                break
            end

            if v24.startOffset ~= v24.endOffset and p9 <= v24.endOffset then
                return v24.startOffset + n1 + #v24.replacement
            end

            n1 += #v24.replacement - (v24.endOffset - v24.startOffset)
        end

        return p9 + n1
    end

    local n2 = 0

    for _, v25 in p7 do
        local v26 = sliceByOffset(p6, n2, v25.startOffset)
        local replacement = v25.replacement

        table.insert(t1, v26)
        table.insert(t1, replacement)
        n2 = v25.endOffset
    end

    table.insert(t1, (sliceByOffset(p6, n2)))

    return {
        source = table.concat(t1, ""),
        startOffset = v23(p8.startOffset, p8.startOffset == p8.endOffset),
        endOffset = v23(p8.endOffset, true)
    }
end

local function v28(p11, p12) -- line: 90
    local line = p11:offsetToPosition(p12.startOffset).line
    local line2 = p11:offsetToPosition(p12.endOffset).line

    if p12.endOffset > p12.startOffset and p11:getLineStartOffset(line2) == p12.endOffset then
        line2 -= 1
    end

    return {
        firstLine = line,
        lastLine = math.max(line, line2)
    }
end

local function indentLines(p13, p14) -- line: 103
    -- upvalues: ScriptDocument (copy), v15 (copy), v22 (copy), v28 (copy)
    local v29 = v15(p13, p14)
    local v30 = ScriptDocument.new(p13)
    local v31 = v28(v30, v29)
    local t2 = {}
    local v32 = v31.firstLine
    local v33 = false

    while true do
        if v33 then
            v32 += 1
        else
            v33 = true
        end

        if v32 <= v31.lastLine then
            local v34 = v30:getLineStartOffset(v32)

            table.insert(t2, {
                replacement = "    ",
                startOffset = v34,
                endOffset = v34
            })
            continue
        end

        break
    end

    return (v22(p13, t2, v29))
end

local function outdentLines(p15, p16) -- line: 132
    -- upvalues: ScriptDocument (copy), v15 (copy), v22 (copy), v28 (copy)
    local v35 = v15(p15, p16)
    local v36 = ScriptDocument.new(p15)
    local v37 = v28(v36, v35)
    local t4 = {}
    local v38 = v37.firstLine
    local v39 = false

    while true do
        if v39 then
            v38 += 1
        else
            v39 = true
        end

        if v38 <= v37.lastLine then
            local v40 = v36:getLineStartOffset(v38)
            local v41 = v36:getLine(v38)
            local v42

            if string.sub(v41, 1, 1) == "\t" then
                v42 = 1
            else
                v42 = 0

                while true and v42 < 4 and string.sub(v41, v42 + 1, v42 + 1) == " " do
                    v42 += 1
                end
            end

            if v42 > 0 then
                table.insert(t4, {
                    replacement = "",
                    startOffset = v40,
                    endOffset = v40 + v42
                })
            end

            continue
        end

        break
    end

    return (v22(p15, t4, v35))
end

local function v45(p17) -- line: 171
    local v46 = string.match(p17, "^[ \t]*")

    if v46 == nil then
        v46 = ""
    end

    return v46
end

local function v47(p18, p19) -- line: 178
    -- upvalues: ScriptDocument (copy), scanScriptTokens (copy)
    local v48 = if p19 == nil then scanScriptTokens(p18) else p19
    local v49 = ScriptDocument.new(p18)
    local t6 = {}
    local n3 = 0
    local v50 = false

    while true do
        if v50 then
            n3 += 1
        else
            v50 = true
        end

        if n3 < v49:getLineCount() then
            table.insert(t6, {
                openCount = 0,
                closeCount = 0,
                leadingCloseCount = 0,
                preserveIndent = false
            })
            continue
        end

        break
    end

    local n4 = 0
    local v51 = true
    local t8 = {}
    local n5 = 0
    local v52 = true
    local v53

    for _, v54 in v48 do
        local v55 = string.split(v54.text, "\n")
        local v56 = v54.type == "comment" or v54.type == "string"

        v56 = v56 and (if v53 == nil then v53 else v53.type) == v54.type and v53.endOffset == v54.startOffset

        local n6 = 0
        local v57 = false

        while true do
            if v57 then
                n6 += 1
            else
                v57 = true
            end

            if n6 < #v55 then
                local v58 = v55[n6 + 1]
                local v59 = t6[n4 + 1]
                local v60, v61

                if v59 ~= nil then
                    if #v58 > 0 then
                        if (v54.type == "comment" or v54.type == "string") and (n6 > 0 or v56) then
                            v59.preserveIndent = true
                        end

                        if v54.type == "keyword" then
                            v61 = n5
                            v60 = v52

                            if v58 == "end" or v58 == "until" then
                                local v62 = #t8
                                local v63 = t8[v62]

                                t8[v62] = nil

                                if v63 == nil then
                                    v63 = true
                                end

                                if v63 then
                                    v59.closeCount += 1
                                end

                                local v64 = v63 == nil or v63

                                if v51 and v64 then
                                    t6[n4 + 1].leadingCloseCount += 1
                                end
                            elseif v58 == "else" then
                                v59.closeCount += 1
                                v59.openCount += 1

                                if v51 then
                                    t6[n4 + 1].leadingCloseCount += 1
                                end
                            elseif v58 == "elseif" then
                                t8[#t8] = nil
                                v59.closeCount += 1

                                if v51 then
                                    t6[n4 + 1].leadingCloseCount += 1
                                end
                            else
                                if v58 ~= "then" and v58 ~= "do" and v58 ~= "repeat" then
                                    if v58 == "function" then
                                        local v65 = n5 == 0

                                        if v65 then
                                            v59.openCount += 1
                                        end

                                        table.insert(t8, v65)
                                    end
                                else
                                    v59.openCount += 1
                                    table.insert(t8, true)
                                end

                                v51 = false
                                v60 = false
                            end
                        elseif v54.type == "operator" then
                            local n7 = 1
                            local v66 = false

                            while true do
                                if v66 then
                                    n7 += 1
                                else
                                    v66 = true
                                end

                                local v67 = false
                                local v68 = false
                                local v69 = false
                                local v70 = false
                                local v71 = false
                                local v72 = false

                                if n7 <= #v58 then
                                    v67 = true
                                else
                                    v61 = n5
                                    v60 = v52
                                    v72 = true
                                end

                                local v73

                                if v67 then
                                    v73 = string.sub(v58, n7, n7)

                                    if v73 == "(" then
                                        v69 = true
                                    else
                                        v68 = true
                                    end
                                end

                                v67 = false

                                if v68 then
                                    if v73 == "[" then
                                        v69 = true
                                    else
                                        v67 = true
                                    end
                                end

                                v68 = false

                                if v67 then
                                    if v73 == "{" then
                                        v69 = true
                                    else
                                        v68 = true
                                    end
                                end

                                v67 = false

                                if v68 then
                                    if v73 == ")" then
                                        v70 = true
                                    else
                                        v67 = true
                                    end
                                end

                                v68 = false

                                if v67 then
                                    if v73 == "]" then
                                        v70 = true
                                    else
                                        v68 = true
                                    end
                                end

                                v67 = false

                                if v68 then
                                    if v73 == "}" then
                                        v70 = true
                                    else
                                        v67 = true
                                    end
                                end

                                v68 = false

                                local v74, v75

                                if v67 then
                                    if string.match(v73, "%S") ~= nil then
                                        v68 = true
                                    else
                                        v74 = n5
                                        v75 = v52
                                        v72 = false
                                    end
                                end

                                v67 = false

                                if v68 then
                                    v67 = true
                                end

                                if v67 then
                                    v71 = true
                                end

                                v67 = false

                                if v71 then
                                    v51 = false
                                    v74 = n5
                                    v75 = false
                                    v72 = false
                                end

                                v71 = false

                                local v76

                                if v70 then
                                    v59.closeCount += 1
                                    v76 = math.max(0, n5 - 1)
                                    v71 = true
                                end

                                local v78

                                if v71 then
                                    v78 = true
                                    v67 = true
                                end

                                v71 = false

                                if v67 then
                                    if v51 then
                                        v71 = true
                                    else
                                        v74 = v76
                                        v75 = v52
                                        v72 = false
                                    end
                                end

                                v67 = false

                                if v71 then
                                    if v78 then
                                        v67 = true
                                    else
                                        v74 = v76
                                        v75 = v52
                                        v72 = false
                                    end
                                end

                                v71 = false

                                if v67 then
                                    t6[n4 + 1].leadingCloseCount += 1
                                    v74 = v76
                                    v75 = v52
                                    v72 = false
                                end

                                v67 = false

                                local v79

                                if v69 then
                                    v59.openCount += 1
                                    v79 = n5 + 1
                                    v67 = true
                                end

                                if v67 then
                                    v71 = true
                                end

                                if v71 then
                                    v51 = false
                                    v74 = v79
                                    v75 = false
                                    v72 = false
                                end

                                if v72 then
                                    break
                                end

                                v52 = v75
                                n5 = v74
                            end
                        else
                            v61 = n5

                            if v54.type ~= "comment" and v54.type ~= "string" and string.match(v58, "%S") ~= nil then
                                v51 = false
                                v60 = false
                            elseif v54.type ~= "comment" and v54.type ~= "string" or string.match(v58, "%S") == nil then
                                v60 = v52
                            else
                                v51 = false
                                v60 = false
                            end
                        end
                    else
                        v60 = v52
                        v61 = n5
                    end
                else
                    v60 = v52
                    v61 = n5
                end

                if n6 < #v55 - 1 then
                    n4 += 1
                    v51 = true
                    n5 = 0
                    v52 = true
                else
                    v52 = v60
                    n5 = v61
                end

                continue
            end

            break
        end

        v53 = v54
    end

    return t6
end

local function v80(p20) -- line: 335
    local t9 = {}
    local n8 = 0

    for _, v81 in p20 do
        table.insert(t9, (math.max(0, n8 - v81.leadingCloseCount)))
        n8 = math.max(0, n8 + v81.openCount - v81.closeCount)
    end

    return t9
end

local function v85(p21) -- line: 345
    local v86 = string.gsub(p21, "%-%-.*$", "")

    if string.match(v86, "[%s%)]then%s*$") == nil and string.match(v86, "[%s%)]do%s*$") == nil and string.match(v86, "^%s*do%s*$") == nil and string.match(v86, "^%s*repeat%s*$") == nil and string.match(v86, "function%s*[%w_%.:]*%s*%b()%s*$") == nil and string.match(v86, "^%s*else%s*$") == nil then
        return string.match(v86, "[%(%{%[]%s*$") ~= nil
    end

    return true
end

local function v87(p22) -- line: 349
    local v88 = string.gsub(p22, "%-%-.*$", "")

    if string.match(v88, "[%s%)]then%s*$") == nil and string.match(v88, "[%s%)]do%s*$") == nil and string.match(v88, "^%s*do%s*$") == nil then
        return string.match(v88, "function%s*[%w_%.:]*%s*%b()%s*$") ~= nil
    end

    return true
end

local function v89(p23, p24) -- line: 353
    -- upvalues: sliceByOffset (copy)
    local v90 = #p24 - 1
    local v91 = false

    while true do
        if v91 then
            v90 -= 1
        else
            v91 = true
        end

        if v90 >= 0 then
            local v92 = p24[v90 + 1]

            if v92.type ~= "keyword" or v92.text ~= "function" then
                continue
            end
        else
            v90 = -1
        end

        break
    end

    if v90 < 0 then
        return false
    end

    local v93 = 0
    local v94 = false
    local v95 = nil
    local v96 = v90 + 1
    local v97 = false

    while true do
        if v97 then
            v96 += 1
        else
            v97 = true
        end

        if v96 < #p24 and v95 == nil then
            local v98 = p24[v96 + 1]

            if v98.type == "operator" then
                local n9 = 1
                local v99 = false

                while true do
                    if v99 then
                        n9 += 1
                    else
                        v99 = true
                    end

                    if n9 <= #v98.text then
                        local v100 = string.sub(v98.text, n9, n9)

                        if v100 == "(" then
                            v93 += 1
                            v94 = true
                        elseif v100 == ")" and v94 then
                            v93 -= 1

                            if v93 == 0 then
                                v95 = v98.startOffset + n9
                                break
                            end
                        end

                        continue
                    end

                    break
                end
            end

            continue
        end

        break
    end

    if v95 == nil then
        return false
    end

    local v101 = sliceByOffset(p23, v95)

    if string.find(v101, "\n", 1, true) ~= nil then
        return false
    end

    local v102 = string.gsub(v101, "%-%-.*$", "")
    local v103 = string.gsub(v102, "%s", "")

    if v103 == "" then
        return true
    end

    return string.sub(v103, 1, 1) == ":"
end

local function v104(p25, p26, p27) -- line: 434
    local v105 = p26 + 1
    local v106 = false

    while true do
        if v106 then
            v105 += 1
        else
            v106 = true
        end

        if not (v105 <= p25:getLineCount()) then
            return false
        end

        local v107 = string.gsub(p25:getLine(v105), "%-%-.*$", "")

        if string.match(v107, "^%s*$") == nil then
            local v108 = string.match(v107, "^[ \t]*")

            if v108 == nil then
                v108 = ""
            end

            if #v108 < #p27 then
                break
            end

            if v108 == p27 and (string.match(v107, "^%s*end[%s;]*$") ~= nil or string.match(v107, "^%s*end%s*%)+[%s;,]*$") ~= nil) then
                return true
            end
        end
    end

    return false
end

local function v109(p28) -- line: 462
    local v110 = false

    for v111, v112 in { "end", "else", "elseif", "until" } do
        local _ = v111 - 1

        if string.match(p28, "^%s*" .. v112 .. "[%s;]") ~= nil or string.match(p28, "^%s*" .. v112 .. "%s*$") ~= nil then
            v110 = true
            break
        end
    end

    return v110 or string.match(p28, "^%s*[%)%}%]]") ~= nil
end

local function v113(p29) -- line: 482
    if string.sub(p29, -1) == "\t" then
        return (string.sub(p29, 1, -2))
    end

    local n10 = 0

    while n10 < 4 and string.sub(p29, #p29 - n10, #p29 - n10) == " " do
        n10 += 1
    end

    if n10 == 0 then
        return p29
    end

    return (string.sub(p29, 1, #p29 - n10))
end

return {
    SCRIPT_INDENT = "    ",
    isInsideScriptLiteral = isInsideScriptLiteral,
    indentLines = indentLines,
    outdentLines = outdentLines,
    insertAutoIndentedNewline = function(p30, p31, p32) -- insertAutoIndentedNewline | line: 493
        -- upvalues: ScriptDocument (copy), sliceByOffset (copy), scanScriptTokens (copy), v85 (copy), v87 (copy), v89 (copy), v104 (copy), v109 (copy)
        local v117 = if p32 == nil then p31 else p32
        local v118 = ScriptDocument.new(p30)
        local v119 = v118:clampOffset(p31)
        local v120 = v118:clampOffset(v117)
        local v121 = math.min(v119, v120)
        local v122 = math.max(v119, v120)
        local v123 = v118:offsetToPosition(v121)
        local v124 = v118:offsetToPosition(v122)
        local v125 = v118:getLineStartOffset(v123.line)
        local v126 = sliceByOffset(p30, v125, v121)
        local v127 = sliceByOffset(p30, v122, v118:getLineEndOffset(v124.line))
        local v128 = string.match(v126, "^[ \t]*")

        if v128 == nil then
            v128 = ""
        end

        local v129 = v128 .. sliceByOffset(v126, #v128)
        local v130 = sliceByOffset(p30, 0, v121)
        local v131 = scanScriptTokens(v130 .. " ")
        local v132 = v131[#v131 - 1 + 1]
        local v133 = v132 ~= nil and v121 < v132.endOffset and (v132.type == "string" or v132.type == "comment" and v132.commentKind == "long")
        local v134 = not v133 and v89(v130, v131)
        local v135 = if not v133 and (v85(v126) or v134) then v128 .. "    " else v128
        local v136 = "\n" .. v135
        local v137 = sliceByOffset(p30, 0, v125) .. v129
        local v138 = #v137 + #v136
        local v139 = v135 ~= v128 and (if v87(v126) or v134 then (string.match(v127, "^%s*$") ~= nil or string.match(v127, "^%s*%)") ~= nil) and not v104(v118, v123.line, v128) else v134)

        if v139 then
            v136 ..= "\n" .. v128 .. "end"
        elseif v135 ~= v128 and v109(v127) then
            v136 ..= "\n" .. v128
        end

        return {
            source = v137 .. v136 .. sliceByOffset(p30, v122),
            startOffset = v138,
            endOffset = v138
        }
    end,
    outdentClosingLine = function(p33, p34) -- outdentClosingLine | line: 534
        -- upvalues: ScriptDocument (copy), v22 (copy), v109 (copy), v113 (copy)
        local v140 = ScriptDocument.new(p33)
        local v141 = v140:clampOffset(p34)
        local line = v140:offsetToPosition(v141).line
        local v142 = v140:getLine(line)

        if not v109(v142) then
            return nil
        end

        local v143 = string.match(v142, "^[ \t]*")

        if v143 == nil then
            v143 = ""
        end

        local v144 = v113(v143)

        if v143 == v144 then
            return nil
        end

        local v145 = v140:getLineStartOffset(line)

        return (v22(p33, {
            {
                startOffset = v145,
                endOffset = v145 + #v143,
                replacement = v144
            }
        }, {
            startOffset = v141,
            endOffset = v141
        }))
    end,
    formatScriptIndentation = function(p35, p36, p37) -- formatScriptIndentation | line: 557
        -- upvalues: ScriptDocument (copy), sliceByOffset (copy), v15 (copy), v22 (copy), v47 (copy), v80 (copy)
        local v146 = v15(p35, p36)
        local v147 = ScriptDocument.new(p35)
        local v148 = v47(p35, p37)
        local v149 = v80(v148)
        local t10 = {}
        local n11 = 1
        local v150 = false

        while true do
            if v150 then
                n11 += 1
            else
                v150 = true
            end

            if not (n11 <= v147:getLineCount()) then
                break
            end

            local v151 = v148[n11 - 1 + 1]

            if v151 ~= nil then
                v151 = v151.preserveIndent
            end

            if not v151 then
                local v152 = v147:getLine(n11)
                local v153 = string.match(v152, "^[ \t]*")

                if v153 == nil then
                    v153 = ""
                end

                local v154

                if #sliceByOffset(v152, #v153) == 0 then
                    v154 = ""
                else
                    local _string = string
                    local v155 = v149[n11 - 1 + 1]

                    if v155 == nil then
                        v155 = 0
                    end

                    v154 = _string.rep("    ", v155)
                end

                if v153 ~= v154 then
                    local v156 = v147:getLineStartOffset(n11)

                    table.insert(t10, {
                        startOffset = v156,
                        endOffset = v156 + #v153,
                        replacement = v154
                    })
                end
            end
        end

        return (v22(p35, t10, v146))
    end,
    beginsWithScriptClosingToken = v109
}
