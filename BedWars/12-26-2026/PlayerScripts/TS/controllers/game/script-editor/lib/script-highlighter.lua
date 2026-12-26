-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "highlighter", "src")
local language = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "highlighter", "src", "lexer", "language")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local v2 = RuntimeLib.import(script, script.Parent, "script-luau-doc")
local getScriptLuaCatsTagDefinition, splitLuauDocTypeAndDescription = v2.getScriptLuaCatsTagDefinition, v2.splitLuauDocTypeAndDescription
local getTokenColor = src.getTokenColor
local v3 = Color3.fromRGB(234, 234, 234)
local t1 = {}
local t2 = {}
local t3 = {}
local t4 = {}
local t5 = {}
local t6 = {}
local t7 = {}
local n1 = 0
local t8
local t9 = {}
local t10 = {}

local function v4(p1) -- line: 53
    local n2 = 0

    local function v5() -- line: 55
        -- upvalues: p1 (copy), n2 (ref)
        for _, v6 in utf8.graphemes(p1) do
            n2 = v6

            return
        end
    end

    if not (pcall(v5) and n2 > 0) then
        return 1
    end

    return n2
end

local function v7(p2) -- line: 63
    local v8 = string.gsub(p2, "&", "&amp;")
    local v9 = string.gsub(v8, "<", "&lt;")
    local v10 = string.gsub(v9, ">", "&gt;")
    local v11 = string.gsub(v10, "\"", "&quot;")

    return (string.gsub(v11, "'", "&apos;"))
end

local function v12(p3) -- line: 78
    return string.match(p3, "%S") ~= nil
end

local function v13(p4, p5) -- line: 81
    return (string.byte(p4, p5 + 1))
end

local function v15(p6, p7) -- line: 84
    local v17 = string.byte(p6, p7 + 1)

    if v17 == nil or v17 < 128 then
        return 1
    end

    local v18 = if v17 >= 194 and v17 <= 223 then 2
        elseif v17 >= 224 and v17 <= 239 then 3
        elseif v17 >= 240 and v17 <= 244 then 4
        else 1
    local n3 = 1
    local v19 = false

    repeat
        if v19 then
            n3 += 1
        else
            v19 = true
        end

        if not (n3 < v18) then
            return v18
        end

        local v21 = string.byte(p6, p7 + n3 + 1)
    until v21 == nil or v21 < 128 or v21 > 191

    return 1
end

local function v22(p8) -- line: 110
    if p8 <= 32 then
        return true
    end

    return p8 == 127
end

local function v23(p9) -- line: 113
    if p9 >= 65 and p9 <= 90 or p9 >= 97 and p9 <= 122 then
        return true
    end

    return p9 == 95
end

local function v24(p10) -- line: 116
    local v25 = p10 >= 65 and p10 <= 90 or p10 >= 97 and p10 <= 122 or p10 == 95

    if not v25 then
        v25 = p10 >= 48 and p10 <= 57
    end

    return v25
end

local function v26(p11) -- line: 119
    if p11 ~= nil and p11 >= 48 then
        return p11 <= 57
    end

    return false
end

local function v27(p12) -- line: 122
    local v28 = p12 ~= nil and p12 >= 48 and p12 <= 57
    local v29 = v28 or p12 >= 65 and p12 <= 70 or p12 >= 97 and p12 <= 102

    return v29
end

local function v30(p13) -- line: 125
    return p13 == 38
        or p13 == 35
        or p13 == 37
        or p13 == 40
        or p13 == 41
        or p13 == 42
        or p13 == 43
        or p13 == 44
        or p13 == 45
        or p13 == 46
        or p13 == 47
        or p13 == 63
        or p13 == 58
        or p13 == 59
        or p13 == 60
        or p13 == 61
        or p13 == 62
        or p13 == 124
        or p13 == 91
        or p13 == 93
        or p13 == 94
        or p13 == 123
        or p13 == 125
        or p13 == 126
end

local t11 = {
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
local t12 = {
    ["break"] = true,
    ["do"] = true,
    ["else"] = true,
    ["end"] = true,
    ["false"] = true,
    ["nil"] = true,
    ["repeat"] = true,
    ["then"] = true,
    ["true"] = true
}

local function v31(p14) -- line: 164
    -- upvalues: t12 (copy)
    if p14 == nil then
        return true
    end

    if p14.type == "keyword" then
        local v32 = t12[p14.text] ~= nil

        if not v32 then
            v32 = string.sub(p14.text, 1, 1) == "@"
        end

        return v32
    end

    if p14.type == "string" then
        return string.sub(p14.text, -1) ~= "{"
    end

    if p14.type ~= "operator" or string.sub(p14.text, -3) == "..." then
        return true
    end

    local v33 = string.sub(p14.text, -1)

    if v33 == ";" or v33 == ")" or v33 == "]" or v33 == "}" or v33 == ">" then
        return true
    end

    return v33 == "?"
end

local function v34(p15, p16) -- line: 189
    -- upvalues: v15 (copy)
    local v35 = #p15
    local v36 = p16 + 1

    if v35 <= v36 then
        return v36
    end

    local v38 = string.byte(p15, v36 + 1)

    if v38 == 122 then
        local v39 = v36 + 1

        while v39 < v35 do
            local v41 = string.byte(p15, v39 + 1)

            if v41 <= 32 or v41 == 127 then
                v39 += 1
                continue
            end

            break
        end

        return v39
    end

    if not (v38 == 117 and string.byte(p15, v36 + 1 + 1) == 123) then
        if not (v38 == 13 and string.byte(p15, v36 + 1 + 1) == 10) then
            return v36 + v15(p15, v36)
        end

        return v36 + 2
    end

    local v48 = v36 + 2

    while v48 < v35 and string.byte(p15, v48 + 1) ~= 125 do
        v48 += 1
    end

    return (math.min(v35, v48 + 1))
end

local function v51(p17, p18, p19, p20) -- line: 215
    local v52 = if p19 then 93 else 91

    if string.byte(p17, p18 + 1) == v52 then
        local v54 = p18 + 1
        local v55 = v54

        while true and string.byte(p17, v54 + 1) == 61 do
            v54 += 1

            local v57 = v54 - v55 >= 256

            if v57 and not p20() then
                return "cancelled"
            end

            if v57 then
                v55 = v54
            end
        end

        if string.byte(p17, v54 + 1) == v52 then
            return {
                equalsCount = v54 - p18 - 1,
                endOffset = v54 + 1
            }
        end
    end

    return nil
end

local function v59(p21, p22, p23, p24) -- line: 239
    if string.byte(p21, p22 + 1) == 93 then
        local n4 = 0
        local v61 = false

        while true do
            if v61 then
                n4 += 1
            else
                v61 = true
            end

            if n4 < p23 then
                if string.byte(p21, p22 + n4 + 1 + 1) ~= 61 then
                    return nil
                end

                if n4 % 256 == 0 and not p24() then
                    return "cancelled"
                end

                continue
            end

            break
        end

        local v63 = p22 + p23 + 1

        if string.byte(p21, v63 + 1) == 93 then
            return v63 + 1
        end
    end

    return nil
end

local function v65(p25, p26, p27) -- line: 266
    local v67 = math.min(p26 + 4000, p27)

    while p26 < v67 do
        local v69 = string.byte(p25, v67 + 1)

        if v69 == nil or v69 < 128 or v69 > 191 then
            break
        end

        v67 -= 1
    end

    if p26 < v67 then
        return v67
    end

    return (math.min(p26 + 1, p27))
end

local function v71(p28, p29, p30) -- line: 277
    -- upvalues: language (copy), v15 (copy), v30 (copy), t11 (copy), v31 (copy), v34 (copy), v51 (copy), v59 (copy), v65 (copy)
    local t13 = {}

    table.insert(t13, {
        kind = "code"
    })

    local t14 = {}
    local t15
    local v72 = #p28
    local n5 = 0

    local function v73(p31, p32) -- line: 297
        -- upvalues: t14 (copy), t15 (ref)
        if string.match(p32, "%S") == nil then
            return nil
        end

        local t16 = {
            type = p31,
            text = if #p32 <= 4000 then p32 else string.sub(p32, #p32 - 4000 + 1)
        }

        table.insert(t14, t16)

        if #t14 > 3 then
            table.remove(t14, 1)
        end

        if p31 ~= "comment" then
            t15 = t16
        end
    end

    local function v76(p33, p34, p35, p36, p37) -- line: 314
        -- upvalues: p28 (copy), p29 (copy), p30 (copy), n5 (ref), v73 (copy), v65 (copy)
        local v77 = p36 ~= nil and p36
        local v78 = p34

        while true do
            if not (v78 < p35) then
                return true
            end

            local v79 = if v77 then v65(p28, v78, p35) else p35
            local v81 = string.sub(p28, v78 + 1, v79)

            if not p30({
                type = p33,
                text = v81,
                commentKind = p37,
                startOffset = v78,
                endOffset = v79
            }) then
                break
            end

            v73(p33, v81)

            if v79 < n5 then
                n5 = v79
            end

            if not (v79 - n5 < 256) then
                n5 = v79

                if not p29() then
                    return false
                end
            end

            v78 = v79
        end

        return false
    end

    local function v82(p38) -- line: 339
        -- upvalues: t14 (copy), language (copy), t11 (copy)
        if t11[p38] ~= nil then
            return "keyword"
        end

        if p38 == "typeof" then
            return "builtin"
        end

        local builtin = language.builtin

        if builtin ~= nil then
            builtin = builtin[p38]
        end

        if builtin ~= nil then
            return "builtin"
        end

        local v83 = t14[#t14 - 1 + 1]
        local v84 = t14[#t14 - 2 + 1]
        local v85 = t14[#t14 - 3 + 1]
        local v86 = v83 ~= nil and v83.type == "operator" and string.match(v83.text, "%.$") ~= nil and v84 ~= nil
        local v87

        if v86 then
            local libraries = language.libraries

            if libraries ~= nil then
                libraries = libraries[v84.text]

                if libraries ~= nil then
                    libraries = libraries[p38]
                end
            end

            local v88 = libraries ~= nil

            v87 = v88 and (v85 == nil or v85.type ~= "operator" or string.match(v85.text, "%.$") == nil)
        else
            v87 = v86
        end

        if not v87 then
            return "iden"
        end

        local v89 = language.libraries[v84.text]

        if v89 ~= nil then
            v89 = v89[p38]
        end

        if v89 == "field" then
            return "builtin"
        end

        return "func"
    end

    local function v90(p39) -- line: 382
        -- upvalues: p28 (copy), t15 (ref), t11 (copy), v31 (copy)
        if not v31(t15) then
            return false
        end

        local v91 = t15 ~= nil and (t15.type == "keyword" and t15.text == "else" or t15.type == "operator" and string.sub(t15.text, -1) == ">")
        local v93 = string.match(p28, if v91 then "^[ \t]*([%a_][%w_]*)" else "^%s*([%a_][%w_]*)", p39 + 1)
        local v94, v95

        if v93 ~= nil then
            if v93 == "function" then
                v95 = true
            else
                v94 = t11[v93] ~= nil
                v95 = not v94
            end
        else
            v95 = false
        end

        return v95
    end

    if not p29() then
        return false
    end

    local n6 = 0
    local n7 = 0

    while n6 < v72 do
        if n6 < n5 then
            n7 = n6
            n5 = n6
        end

        local v96

        if n6 - n5 < 256 then
            v96 = true
        else
            n5 = n6
            n7 = n6
            v96 = p29()
        end

        if not v96 then
            return false
        end

        v96 = t13[#t13 - 1 + 1]

        local v97 = n6 + 1
        local v98 = string.byte(p28, v97)
        local v99, v100

        if v96.kind == "short-string" then
            if v98 == 92 then
                v99 = v34(p28, n6)

                local v101 = n5

                if v99 < v101 then
                    v100 = v99
                    n5 = v99
                else
                    v100 = n7
                end

                local v102 = n5

                if not (v99 - v102 < 256) then
                    v100 = v99
                    n5 = v99

                    if not p29() then
                        return false
                    end
                end

                local v103 = v99 - v96.chunkStart

                if v103 >= 4000 then
                    v103 = v65(p28, v96.chunkStart, v99)

                    if not v76("string", v96.chunkStart, v103) then
                        return false
                    end

                    v96.chunkStart = v103
                end
            else
                v99 = n6 + v15(p28, n6)

                if v98 == v96.quoteByte or v98 == 10 then
                    if not v76("string", v96.chunkStart, v99, true) then
                        return false
                    end

                    v100 = n7
                    t13[#t13] = nil
                else
                    local v104 = n5

                    if v99 < v104 then
                        v100 = v99
                        n5 = v99
                    else
                        v100 = n7
                    end

                    local v105 = n5

                    if not (v99 - v105 < 256) then
                        v100 = v99
                        n5 = v99

                        if not p29() then
                            return false
                        end
                    end

                    local v106 = v99 - v96.chunkStart

                    if v106 >= 4000 then
                        v106 = v65(p28, v96.chunkStart, v99)

                        if not v76("string", v96.chunkStart, v106) then
                            return false
                        end

                        v96.chunkStart = v106
                    end
                end
            end
        elseif v96.kind == "line-comment" then
            local v107 = n6 + v15(p28, n6)

            if v107 < n5 then
                n7 = v107
                n5 = v107
            end

            local v108

            if v107 - n5 < 256 then
                v100 = n7
                v108 = true
            else
                n5 = v107
                v100 = v107
                v108 = p29()
            end

            if not v108 then
                return false
            end

            if v98 == 10 then
                if not v76("comment", v96.chunkStart, v107, true, "line") then
                    return false
                end

                t13[#t13] = nil
            elseif v107 - v96.chunkStart >= 4000 then
                v108 = v65(p28, v96.chunkStart, v107)

                if not v76("comment", v96.chunkStart, v108, false, "line") then
                    return false
                end

                v96.chunkStart = v108
            end

            v99 = v107
        elseif v96.kind == "long-token" then
            if v98 == 93 then
                local v109 = v59(p28, n6, v96.equalsCount, p29)

                if v109 == "cancelled" then
                    return false
                end

                if v109 ~= nil then
                    local tokenType = v96.tokenType

                    v97 = v96.chunkStart

                    if not v76(tokenType, v97, v109, true, if v96.tokenType == "comment" then "long" else nil) then
                        return false
                    end

                    v99 = v109
                    t13[#t13] = nil
                else
                    n6 += v15(p28, n6)

                    local v110 = n5

                    if n6 < v110 then
                        n7 = n6
                        n5 = n6
                    end

                    local v111 = n5

                    if not (n6 - v111 < 256) then
                        n7 = n6
                        n5 = n6

                        if not p29() then
                            return false
                        end
                    end

                    if n6 - v96.chunkStart >= 4000 then
                        local v112 = v65(p28, v96.chunkStart, n6)

                        if not v76(v96.tokenType, v96.chunkStart, v112, false, if v96.tokenType == "comment" then "long" else nil) then
                            return false
                        end

                        v96.chunkStart = v112
                    end

                    v99 = n6
                end
            else
                n6 += v15(p28, n6)

                local v113 = n5

                if n6 < v113 then
                    n7 = n6
                    n5 = n6
                end

                local v114 = n5

                if not (n6 - v114 < 256) then
                    n7 = n6
                    n5 = n6

                    if not p29() then
                        return false
                    end
                end

                if n6 - v96.chunkStart >= 4000 then
                    local v115 = v65(p28, v96.chunkStart, n6)

                    if not v76(v96.tokenType, v96.chunkStart, v115, false, if v96.tokenType == "comment" then "long" else nil) then
                        return false
                    end

                    v96.chunkStart = v115
                end

                v99 = n6
            end

            v100 = n7
        elseif v96.kind == "interpolated-string" then
            if v98 == 92 then
                v99 = v34(p28, n6)

                local v116 = n5

                if v99 < v116 then
                    v100 = v99
                    n5 = v99
                else
                    v100 = n7
                end

                local v117 = n5

                if not (v99 - v117 < 256) then
                    v100 = v99
                    n5 = v99

                    if not p29() then
                        return false
                    end
                end

                local v118 = v96.chunkStart

                if v118 ~= nil then
                    v118 = v99 - v96.chunkStart

                    if v118 >= 4000 then
                        v118 = v65(p28, v96.chunkStart, v99)

                        if not v76("string", v96.chunkStart, v118) then
                            return false
                        end

                        v96.chunkStart = v118
                    end
                end
            else
                v99 = n6 + v15(p28, n6)

                if v98 == 96 or v98 == 10 then
                    if v96.chunkStart ~= nil and not v76("string", v96.chunkStart, v99, true) then
                        return false
                    end

                    v100 = n7
                    t13[#t13] = nil
                elseif v98 == 123 then
                    if v96.chunkStart ~= nil and not v76("string", v96.chunkStart, v99, true) then
                        return false
                    end

                    v100 = n7
                    v96.chunkStart = nil
                    table.insert(t13, {
                        kind = "code",
                        interpolationDepth = 0
                    })
                else
                    local v119 = n5

                    if v99 < v119 then
                        v100 = v99
                        n5 = v99
                    else
                        v100 = n7
                    end

                    local v120 = n5

                    if not (v99 - v120 < 256) then
                        v100 = v99
                        n5 = v99

                        if not p29() then
                            return false
                        end
                    end

                    local v121 = v96.chunkStart

                    if v121 ~= nil then
                        v121 = v99 - v96.chunkStart

                        if v121 >= 4000 then
                            v121 = v65(p28, v96.chunkStart, v99)

                            if not v76("string", v96.chunkStart, v121) then
                                return false
                            end

                            v96.chunkStart = v121
                        end
                    end
                end
            end
        elseif v96.interpolationDepth ~= nil and v98 == 125 and v96.interpolationDepth == 0 then
            if not v76("string", n6, n6 + 1) then
                return false
            end

            v100 = n7
            v99 = n6 + 1
            t13[#t13] = nil
            t13[#t13 - 1 + 1].chunkStart = v99
        else
            local v122 = v98 == 45
            local v123, v124

            if v122 then
                v124 = n6 + 1 + 1
                v123 = string.byte(p28, v124) == 45
            end

            if not v122 or not v123 then
                if v98 == 91 then
                    local v125 = v51(p28, n6, false, p29)

                    if v125 == "cancelled" then
                        return false
                    end

                    if v125 ~= nil then
                        v100 = n7
                        v98 = {
                            kind = "long-token",
                            tokenType = "string",
                            equalsCount = v125.equalsCount,
                            chunkStart = n6
                        }
                        table.insert(t13, v98)
                        v99 = v125.endOffset
                    else
                        local v126 = v98 == 34
                        local v127 = if not v126 then v98 == 39 else nil

                        if v126 or v127 then
                            v100 = n7
                            v125 = {
                                kind = "short-string",
                                quoteByte = v98,
                                chunkStart = n6
                            }
                            table.insert(t13, v125)
                            v99 = n6 + 1
                        elseif v98 == 96 then
                            v100 = n7
                            v125 = {
                                kind = "interpolated-string",
                                chunkStart = n6
                            }
                            table.insert(t13, v125)
                            v99 = n6 + 1
                        elseif v98 == 64 then
                            v99 = n6 + 1

                            local v128 = v99 + 1

                            if string.byte(p28, v128) == 91 then
                                v99 += 1

                                while v99 < v72 do
                                    v128 = v99 + 1

                                    if string.byte(p28, v128) == 93 then
                                        break
                                    end

                                    v99 += 1
                                end

                                v128 = v99 + 1

                                if string.byte(p28, v128) == 93 then
                                    v99 += 1
                                end
                            else
                                while true do
                                    if v99 < v72 then
                                        v124 = string.byte(p28, v99 + 1)

                                        local v130 = v124 >= 65 and v124 <= 90 or v124 >= 97 and v124 <= 122 or v124 == 95

                                        v98 = v130 or v124 >= 48 and v124 <= 57

                                        if v98 then
                                            v99 += 1
                                            continue
                                        end
                                    end

                                    break
                                end
                            end

                            if not v76("keyword", n6, v99) then
                                return false
                            end

                            v100 = n7
                        elseif v98 <= 32 or v98 == 127 then
                            v99 = n6
                            v100 = n7

                            while true do
                                v99 += 1

                                local v131 = n5

                                if v99 < v131 then
                                    v100 = v99
                                    n5 = v99
                                end

                                local v132 = n5

                                if v99 - v132 < 256 then
                                    v97 = true
                                else
                                    v100 = v99
                                    n5 = v99
                                    v97 = p29()
                                end

                                if not v97 then
                                    return false
                                end

                                if v99 < v72 then
                                    v124 = string.byte(p28, v99 + 1)

                                    if v124 <= 32 or v124 == 127 then
                                        continue
                                    end
                                end

                                break
                            end

                            if not v76("iden", n6, v99, true) then
                                return false
                            end
                        elseif v98 >= 65 and v98 <= 90 or v98 >= 97 and v98 <= 122 or v98 == 95 then
                            v99 = n6
                            v100 = n7

                            while true do
                                v99 += 1

                                local v134 = n5

                                if v99 < v134 then
                                    v100 = v99
                                    n5 = v99
                                end

                                local v135 = n5

                                if v99 - v135 < 256 then
                                    v97 = true
                                else
                                    v100 = v99
                                    n5 = v99
                                    v97 = p29()
                                end

                                if not v97 then
                                    return false
                                end

                                if v99 < v72 then
                                    local v137 = string.byte(p28, v99 + 1)
                                    local v138 = v137 >= 65 and v137 <= 90 or v137 >= 97 and v137 <= 122 or v137 == 95

                                    v98 = v138 or v137 >= 48 and v137 <= 57

                                    if v98 then
                                        continue
                                    end
                                end

                                break
                            end

                            v98 = v99 - n6

                            if v98 <= 4000 then
                                v97 = n6 + 1
                                v98 = string.sub(p28, v97, v99)

                                if not v76(if v98 == "const" and v90(v99) then "keyword" else v82(v98), n6, v99) then
                                    return false
                                end
                            elseif not v76("iden", n6, v99, true) then
                                return false
                            end
                        else
                            local v139 = v98 ~= nil and v98 >= 48 and v98 <= 57
                            local v140, v141

                            if v139 then
                                v141 = false
                            elseif v98 == 46 then
                                v140 = n6 + 1 + 1
                                v97 = string.byte(p28, v140)
                                v125 = v97 ~= nil and v97 >= 48 and v97 <= 57
                                v141 = not v125
                            else
                                v141 = true
                            end

                            if v141 then
                                if v30(v98) then
                                    if v96.interpolationDepth ~= nil and v98 == 123 then
                                        v96.interpolationDepth += 1
                                    end

                                    if v96.interpolationDepth ~= nil and v98 == 125 then
                                        v96.interpolationDepth -= 1
                                    end

                                    v99 = n6 + 1
                                    v100 = n7

                                    while true do
                                        v98 = v96.interpolationDepth

                                        if v98 == nil then
                                            local v142, v143

                                            if v99 < v72 then
                                                v142 = v99 + 1

                                                if v30((string.byte(p28, v142))) then
                                                    v140 = v99 + 1

                                                    if string.byte(p28, v140) == 45 then
                                                        v140 = v99 + 1 + 1
                                                        v143 = string.byte(p28, v140) == 45
                                                    else
                                                        v143 = false
                                                    end
                                                else
                                                    v143 = true
                                                end
                                            else
                                                v143 = true
                                            end

                                            if v143 then
                                                break
                                            end

                                            v140 = v99 + 1

                                            if string.byte(p28, v140) == 46 then
                                                v140 = v99 - 1 + 1

                                                if string.byte(p28, v140) ~= 46 then
                                                    v142 = v99 + 1 + 1
                                                    v124 = string.byte(p28, v142)
                                                    v98 = v124 ~= nil and v124 >= 48 and v124 <= 57

                                                    if not not v98 then
                                                        break
                                                    end
                                                end
                                            end

                                            v99 += 1

                                            local v144 = n5

                                            if v99 < v144 then
                                                v100 = v99
                                                n5 = v99
                                            end

                                            local v145 = n5

                                            if v99 - v145 < 256 then
                                                v97 = true
                                            else
                                                v100 = v99
                                                n5 = v99
                                                v97 = p29()
                                            end

                                            if not v97 then
                                                return false
                                            end

                                            continue
                                        end

                                        break
                                    end

                                    if not v76("operator", n6, v99, true) then
                                        return false
                                    end
                                else
                                    v99 = n6 + v15(p28, n6)
                                    v100 = n7

                                    while v99 < v72 do
                                        v97 = v99 + 1
                                        v98 = string.byte(p28, v97)

                                        if v98 < 128
                                            or v98 <= 32
                                            or v98 == 127
                                            or v98 >= 65 and v98 <= 90
                                            or v98 >= 97 and v98 <= 122
                                            or v98 == 95
                                            or v98 ~= nil and v98 >= 48 and v98 <= 57
                                            or v30(v98) then
                                            break
                                        end

                                        local v146 = v99 + v15(p28, v99)
                                        local v147 = n5

                                        if v146 < v147 then
                                            v100 = v146
                                            n5 = v146
                                        end

                                        local v148 = n5

                                        if not (v146 - v148 < 256) then
                                            v100 = v146
                                            n5 = v146

                                            if not p29() then
                                                return false
                                            end
                                        end

                                        v99 = v146
                                    end

                                    if not v76("iden", n6, v99, true) then
                                        return false
                                    end
                                end
                            else
                                local v149, v150

                                if v98 == 48 then
                                    v149 = n6 + 1 + 1

                                    if string.byte(p28, v149) == 88 then
                                        v150 = true
                                    else
                                        v149 = n6 + 1 + 1
                                        v150 = string.byte(p28, v149) == 120
                                    end
                                else
                                    v150 = false
                                end

                                local tokenType, tokenType2

                                if v98 == 48 then
                                    tokenType2 = n6 + 1 + 1

                                    if string.byte(p28, tokenType2) == 66 then
                                        tokenType = true
                                    else
                                        tokenType2 = n6 + 1 + 1
                                        tokenType = string.byte(p28, tokenType2) == 98
                                    end
                                else
                                    tokenType = false
                                end

                                local v151, v152

                                if v150 then
                                    v99 = n6 + 2

                                    while true do
                                        if v99 < v72 then
                                            tokenType2 = v99 + 1
                                            v140 = string.byte(p28, tokenType2)

                                            local v153 = false
                                            local v154 = false
                                            local v155 = false
                                            local v156 = false

                                            if v140 == 95 then
                                            else
                                                v153 = true
                                            end

                                            if v153 then
                                                v154 = true
                                            end

                                            v153 = false

                                            local v157 = false
                                            local v158 = false
                                            local v159

                                            if v154 then
                                                if v140 ~= nil then
                                                    v158 = true
                                                else
                                                    v159 = false
                                                    v157 = true
                                                end
                                            end

                                            v154 = false

                                            if v158 then
                                                if v140 >= 48 then
                                                    v154 = true
                                                else
                                                    v159 = false
                                                    v157 = true
                                                end
                                            end

                                            v158 = false

                                            if v154 then
                                                if v140 <= 57 then
                                                    v153 = true
                                                else
                                                    v158 = true
                                                end
                                            end

                                            if v158 then
                                                v159 = false
                                                v157 = true
                                            end

                                            v158 = false

                                            if v153 then
                                                v159 = true
                                                v157 = true
                                            end

                                            v153 = false

                                            local v160

                                            if v157 then
                                                if v159 then
                                                    v160 = v159
                                                    v155 = true
                                                else
                                                    v153 = true
                                                end
                                            end

                                            v157 = false

                                            if v153 then
                                                if v140 >= 65 then
                                                    v157 = true
                                                else
                                                    v158 = true
                                                end
                                            end

                                            v153 = false

                                            if v157 then
                                                if v140 <= 70 then
                                                    v160 = true
                                                    v155 = true
                                                else
                                                    v158 = true
                                                end
                                            end

                                            v157 = false

                                            if v158 then
                                                if v140 >= 97 then
                                                    v157 = true
                                                else
                                                    v160 = false
                                                    v155 = true
                                                end
                                            end

                                            v158 = false

                                            if v157 then
                                                if v140 <= 102 then
                                                    v153 = true
                                                else
                                                    v158 = true
                                                end
                                            end

                                            if v158 then
                                                v160 = false
                                                v155 = true
                                            end

                                            if v153 then
                                                v160 = true
                                                v155 = true
                                            end

                                            if v155 then
                                                if v160 then
                                                    v156 = false
                                                else
                                                    v151 = v99
                                                    v152 = n7
                                                    v156 = true
                                                end
                                            end

                                            if v156 then
                                                break
                                            end

                                            v99 += 1

                                            local v161 = n5

                                            if v99 < v161 then
                                                n7 = v99
                                                n5 = v99
                                            end

                                            local v162 = n5

                                            if v99 - v162 < 256 then
                                                v149 = true
                                            else
                                                n7 = v99
                                                n5 = v99
                                                v149 = p29()
                                            end

                                            if not v149 then
                                                return false
                                            end

                                            continue
                                        end

                                        v151 = v99
                                        v152 = n7
                                        break
                                    end
                                elseif tokenType then
                                    v99 = n6 + 2

                                    while true do
                                        if v99 < v72 then
                                            tokenType2 = v99 + 1
                                            v140 = string.byte(p28, tokenType2)

                                            local v163, v164

                                            if v140 == 95 then
                                                v99 += 1
                                                v163 = n5

                                                if v99 < v163 then
                                                    n7 = v99
                                                    n5 = v99
                                                end

                                                v164 = n5

                                                if v99 - v164 < 256 then
                                                    v149 = true
                                                else
                                                    n7 = v99
                                                    n5 = v99
                                                    v149 = p29()
                                                end

                                                if not v149 then
                                                    return false
                                                end

                                                continue
                                            end

                                            if v140 == 48 or v140 == 49 then
                                                v99 += 1
                                                v163 = n5

                                                if v99 < v163 then
                                                    n7 = v99
                                                    n5 = v99
                                                end

                                                v164 = n5

                                                if v99 - v164 < 256 then
                                                    v149 = true
                                                else
                                                    n7 = v99
                                                    n5 = v99
                                                    v149 = p29()
                                                end

                                                if not v149 then
                                                    return false
                                                end

                                                continue
                                            end
                                        end

                                        v151 = v99
                                        v152 = n7
                                        break
                                    end
                                else
                                    v99 = n6

                                    local v165

                                    while v99 < v72 do
                                        v165 = v99 + 1
                                        v149 = string.byte(p28, v165)
                                        v97 = v149 ~= nil and v149 >= 48 and v149 <= 57

                                        local v166, v167

                                        if v97 then
                                            v166 = v99 + 1

                                            local v168 = n5

                                            if v166 < v168 then
                                                v167 = v166
                                                n5 = v166
                                            else
                                                v167 = n7
                                            end
                                        else
                                            tokenType2 = v99 + 1

                                            if string.byte(p28, tokenType2) == 95 then
                                                v166 = v99 + 1

                                                local v169 = n5

                                                if v166 < v169 then
                                                    v167 = v166
                                                    n5 = v166
                                                else
                                                    v167 = n7
                                                end
                                            else
                                                break
                                            end
                                        end

                                        local v170 = n5

                                        if v166 - v170 < 256 then
                                            n7 = v167
                                            v140 = true
                                        else
                                            n7 = v166
                                            n5 = v166
                                            v140 = p29()
                                        end

                                        if not v140 then
                                            return false
                                        end

                                        v99 = v166
                                    end

                                    tokenType2 = v99 + 1
                                    v140 = string.byte(p28, tokenType2)

                                    local v171, v172

                                    if v140 == 46 then
                                        tokenType2 = v99 + 1 + 1
                                        v140 = string.byte(p28, tokenType2)

                                        if v140 == 46 then
                                            v172 = n7
                                            v171 = v99
                                        else
                                            v99 += 1

                                            while true do
                                                if v99 < v72 then
                                                    v165 = v99 + 1
                                                    v149 = string.byte(p28, v165)
                                                    v97 = v149 ~= nil and v149 >= 48 and v149 <= 57

                                                    local v173, v174

                                                    if v97 then
                                                        v173 = v99 + 1

                                                        local v175 = n5

                                                        if v173 < v175 then
                                                            v174 = v173
                                                            n5 = v173
                                                        else
                                                            v174 = n7
                                                        end
                                                    else
                                                        tokenType2 = v99 + 1

                                                        if string.byte(p28, tokenType2) == 95 then
                                                            v173 = v99 + 1

                                                            local v176 = n5

                                                            if v173 < v176 then
                                                                v174 = v173
                                                                n5 = v173
                                                            else
                                                                v174 = n7
                                                            end
                                                        else
                                                            v171 = v99
                                                            v172 = n7
                                                            break
                                                        end
                                                    end

                                                    local v177 = n5

                                                    if v173 - v177 < 256 then
                                                        n7 = v174
                                                        v140 = true
                                                    else
                                                        n7 = v173
                                                        n5 = v173
                                                        v140 = p29()
                                                    end

                                                    if not v140 then
                                                        return false
                                                    end

                                                    v99 = v173
                                                    continue
                                                end

                                                v171 = v99
                                                v172 = n7
                                                break
                                            end
                                        end
                                    else
                                        v172 = n7
                                        v171 = v99
                                    end

                                    tokenType2 = v171 + 1
                                    v140 = string.byte(p28, tokenType2)

                                    local v178 = v140 == 69
                                    local v179 = if not v178 then v140 == 101 else nil

                                    if v178 or v179 then
                                        v99 = v171 + 1
                                        v165 = v99 + 1
                                        v149 = string.byte(p28, v165)

                                        if v149 == 43 or v149 == 45 then
                                            v99 += 1
                                        end

                                        n7 = v172

                                        while true do
                                            if v99 < v72 then
                                                v165 = string.byte(p28, v99 + 1)
                                                v140 = v165 ~= nil and v165 >= 48 and v165 <= 57

                                                local v181, v182

                                                if v140 or string.byte(p28, v99 + 1) == 95 then
                                                    v181 = v99 + 1

                                                    local v183 = n5

                                                    if v181 < v183 then
                                                        v182 = v181
                                                        n5 = v181
                                                    else
                                                        v182 = n7
                                                    end
                                                else
                                                    v151 = v99
                                                    v152 = n7
                                                    break
                                                end

                                                local v186 = n5

                                                if v181 - v186 < 256 then
                                                    n7 = v182
                                                    tokenType2 = true
                                                else
                                                    n7 = v181
                                                    n5 = v181
                                                    tokenType2 = p29()
                                                end

                                                if not tokenType2 then
                                                    return false
                                                end

                                                v99 = v181
                                                continue
                                            end

                                            v151 = v99
                                            v152 = n7
                                            break
                                        end
                                    else
                                        v152 = v172
                                        v151 = v171
                                    end
                                end

                                if not v76("number", n6, v151, true) then
                                    return false
                                end

                                v100 = v152
                                v99 = v151
                            end
                        end
                    end
                elseif v98 == 34 or v98 == 39 then
                    v100 = n7
                    table.insert(t13, {
                        kind = "short-string",
                        quoteByte = v98,
                        chunkStart = n6
                    })
                    v99 = n6 + 1
                elseif v98 == 96 then
                    v100 = n7
                    table.insert(t13, {
                        kind = "interpolated-string",
                        chunkStart = n6
                    })
                    v99 = n6 + 1
                elseif v98 == 64 then
                    v99 = n6 + 1

                    local v187 = v99 + 1

                    if string.byte(p28, v187) == 91 then
                        v99 += 1

                        while v99 < v72 do
                            v187 = v99 + 1

                            if string.byte(p28, v187) == 93 then
                                break
                            end

                            v99 += 1
                        end

                        v187 = v99 + 1

                        if string.byte(p28, v187) == 93 then
                            v99 += 1
                        end
                    else
                        while true do
                            if v99 < v72 then
                                v124 = string.byte(p28, v99 + 1)

                                local v189 = v124 >= 65 and v124 <= 90 or v124 >= 97 and v124 <= 122 or v124 == 95

                                v98 = v189 or v124 >= 48 and v124 <= 57

                                if v98 then
                                    v99 += 1
                                    continue
                                end
                            end

                            break
                        end
                    end

                    if not v76("keyword", n6, v99) then
                        return false
                    end

                    v100 = n7
                elseif v98 <= 32 or v98 == 127 then
                    v99 = n6
                    v100 = n7

                    while true do
                        v99 += 1

                        local v190 = n5

                        if v99 < v190 then
                            v100 = v99
                            n5 = v99
                        end

                        local v191 = n5

                        if v99 - v191 < 256 then
                            v97 = true
                        else
                            v100 = v99
                            n5 = v99
                            v97 = p29()
                        end

                        if not v97 then
                            return false
                        end

                        if v99 < v72 then
                            v124 = string.byte(p28, v99 + 1)

                            if v124 <= 32 or v124 == 127 then
                                continue
                            end
                        end

                        break
                    end

                    if not v76("iden", n6, v99, true) then
                        return false
                    end
                elseif v98 >= 65 and v98 <= 90 or v98 >= 97 and v98 <= 122 or v98 == 95 then
                    v99 = n6
                    v100 = n7

                    while true do
                        v99 += 1

                        local v193 = n5

                        if v99 < v193 then
                            v100 = v99
                            n5 = v99
                        end

                        local v194 = n5

                        if v99 - v194 < 256 then
                            v97 = true
                        else
                            v100 = v99
                            n5 = v99
                            v97 = p29()
                        end

                        if not v97 then
                            return false
                        end

                        if v99 < v72 then
                            local v196 = string.byte(p28, v99 + 1)
                            local v197 = v196 >= 65 and v196 <= 90 or v196 >= 97 and v196 <= 122 or v196 == 95

                            v98 = v197 or v196 >= 48 and v196 <= 57

                            if v98 then
                                continue
                            end
                        end

                        break
                    end

                    v98 = v99 - n6

                    if v98 <= 4000 then
                        v97 = n6 + 1
                        v98 = string.sub(p28, v97, v99)

                        if not v76(if v98 == "const" and v90(v99) then "keyword" else v82(v98), n6, v99) then
                            return false
                        end
                    elseif not v76("iden", n6, v99, true) then
                        return false
                    end
                elseif v98 ~= nil and v98 >= 48 and v98 <= 57 then
                    local v198, v199

                    if v98 == 48 then
                        v198 = n6 + 1 + 1

                        if string.byte(p28, v198) == 88 then
                            v199 = true
                        else
                            v198 = n6 + 1 + 1
                            v199 = string.byte(p28, v198) == 120
                        end
                    else
                        v199 = false
                    end

                    local tokenType, tokenType2

                    if v98 == 48 then
                        tokenType2 = n6 + 1 + 1

                        if string.byte(p28, tokenType2) == 66 then
                            tokenType = true
                        else
                            tokenType2 = n6 + 1 + 1
                            tokenType = string.byte(p28, tokenType2) == 98
                        end
                    else
                        tokenType = false
                    end

                    local v200, v201

                    if v199 then
                        v99 = n6 + 2

                        while true do
                            if v99 < v72 then
                                tokenType2 = v99 + 1

                                local v202 = string.byte(p28, tokenType2)
                                local v203, v204

                                if v202 == 95 then
                                    v99 += 1
                                    v203 = n5

                                    if v99 < v203 then
                                        n7 = v99
                                        n5 = v99
                                    end

                                    v204 = n5

                                    if v99 - v204 < 256 then
                                        v198 = true
                                    else
                                        n7 = v99
                                        n5 = v99
                                        v198 = p29()
                                    end

                                    if not v198 then
                                        return false
                                    end

                                    continue
                                end

                                if v202 ~= nil and v202 >= 48 and v202 <= 57 or v202 >= 65 and v202 <= 70 or v202 >= 97 and v202 <= 102 then
                                    v99 += 1
                                    v203 = n5

                                    if v99 < v203 then
                                        n7 = v99
                                        n5 = v99
                                    end

                                    v204 = n5

                                    if v99 - v204 < 256 then
                                        v198 = true
                                    else
                                        n7 = v99
                                        n5 = v99
                                        v198 = p29()
                                    end

                                    if not v198 then
                                        return false
                                    end

                                    continue
                                end
                            end

                            v200 = v99
                            v201 = n7
                            break
                        end
                    elseif tokenType then
                        v99 = n6 + 2

                        while true do
                            if v99 < v72 then
                                tokenType2 = v99 + 1

                                local v205 = string.byte(p28, tokenType2)
                                local v206, v207

                                if v205 == 95 then
                                    v99 += 1
                                    v206 = n5

                                    if v99 < v206 then
                                        n7 = v99
                                        n5 = v99
                                    end

                                    v207 = n5

                                    if v99 - v207 < 256 then
                                        v198 = true
                                    else
                                        n7 = v99
                                        n5 = v99
                                        v198 = p29()
                                    end

                                    if not v198 then
                                        return false
                                    end

                                    continue
                                end

                                if v205 == 48 or v205 == 49 then
                                    v99 += 1
                                    v206 = n5

                                    if v99 < v206 then
                                        n7 = v99
                                        n5 = v99
                                    end

                                    v207 = n5

                                    if v99 - v207 < 256 then
                                        v198 = true
                                    else
                                        n7 = v99
                                        n5 = v99
                                        v198 = p29()
                                    end

                                    if not v198 then
                                        return false
                                    end

                                    continue
                                end
                            end

                            v200 = v99
                            v201 = n7
                            break
                        end
                    else
                        v99 = n6

                        local v208, v209

                        while true do
                            if v99 < v72 then
                                v209 = v99 + 1
                                v198 = string.byte(p28, v209)
                                v97 = v198 ~= nil and v198 >= 48 and v198 <= 57

                                local v210, v211, v212, v213

                                if v97 then
                                    v210 = v99 + 1
                                    v211 = n5

                                    if v210 < v211 then
                                        v212 = v210
                                        n5 = v210
                                    else
                                        v212 = n7
                                    end

                                    v213 = n5

                                    if v210 - v213 < 256 then
                                        n7 = v212
                                        v208 = true
                                    else
                                        n7 = v210
                                        n5 = v210
                                        v208 = p29()
                                    end

                                    if not v208 then
                                        return false
                                    end

                                    v99 = v210
                                    continue
                                end

                                tokenType2 = v99 + 1
                                v208 = string.byte(p28, tokenType2)

                                if v208 == 95 then
                                    v210 = v99 + 1
                                    v211 = n5

                                    if v210 < v211 then
                                        v212 = v210
                                        n5 = v210
                                    else
                                        v212 = n7
                                    end

                                    v213 = n5

                                    if v210 - v213 < 256 then
                                        n7 = v212
                                        v208 = true
                                    else
                                        n7 = v210
                                        n5 = v210
                                        v208 = p29()
                                    end

                                    if not v208 then
                                        return false
                                    end

                                    v99 = v210
                                    continue
                                end
                            end

                            break
                        end

                        tokenType2 = v99 + 1
                        v208 = string.byte(p28, tokenType2)

                        local v214, v215

                        if v208 == 46 then
                            tokenType2 = v99 + 1 + 1
                            v208 = string.byte(p28, tokenType2)

                            if v208 == 46 then
                                v215 = n7
                                v214 = v99
                            else
                                v99 += 1

                                while true do
                                    if v99 < v72 then
                                        v209 = v99 + 1
                                        v198 = string.byte(p28, v209)
                                        v97 = v198 ~= nil and v198 >= 48 and v198 <= 57

                                        local v216, v217, v218, v219

                                        if v97 then
                                            v216 = v99 + 1
                                            v217 = n5

                                            if v216 < v217 then
                                                v218 = v216
                                                n5 = v216
                                            else
                                                v218 = n7
                                            end

                                            v219 = n5

                                            if v216 - v219 < 256 then
                                                n7 = v218
                                                v208 = true
                                            else
                                                n7 = v216
                                                n5 = v216
                                                v208 = p29()
                                            end

                                            if not v208 then
                                                return false
                                            end

                                            v99 = v216
                                            continue
                                        end

                                        tokenType2 = v99 + 1
                                        v208 = string.byte(p28, tokenType2)

                                        if v208 == 95 then
                                            v216 = v99 + 1
                                            v217 = n5

                                            if v216 < v217 then
                                                v218 = v216
                                                n5 = v216
                                            else
                                                v218 = n7
                                            end

                                            v219 = n5

                                            if v216 - v219 < 256 then
                                                n7 = v218
                                                v208 = true
                                            else
                                                n7 = v216
                                                n5 = v216
                                                v208 = p29()
                                            end

                                            if not v208 then
                                                return false
                                            end

                                            v99 = v216
                                            continue
                                        end
                                    end

                                    v214 = v99
                                    v215 = n7
                                    break
                                end
                            end
                        else
                            v215 = n7
                            v214 = v99
                        end

                        tokenType2 = v214 + 1
                        v208 = string.byte(p28, tokenType2)

                        if v208 == 69 or v208 == 101 then
                            v99 = v214 + 1
                            v209 = v99 + 1
                            v198 = string.byte(p28, v209)

                            if v198 == 43 or v198 == 45 then
                                v99 += 1
                            end

                            n7 = v215

                            while true do
                                if v99 < v72 then
                                    v209 = string.byte(p28, v99 + 1)
                                    v208 = v209 ~= nil and v209 >= 48 and v209 <= 57

                                    local v221, v222, v223, v224

                                    if v208 then
                                        v221 = v99 + 1
                                        v222 = n5

                                        if v221 < v222 then
                                            v223 = v221
                                            n5 = v221
                                        else
                                            v223 = n7
                                        end

                                        v224 = n5

                                        if v221 - v224 < 256 then
                                            n7 = v223
                                            tokenType2 = true
                                        else
                                            n7 = v221
                                            n5 = v221
                                            tokenType2 = p29()
                                        end

                                        if not tokenType2 then
                                            return false
                                        end

                                        v99 = v221
                                        continue
                                    end

                                    tokenType2 = string.byte(p28, v99 + 1)

                                    if tokenType2 == 95 then
                                        v221 = v99 + 1
                                        v222 = n5

                                        if v221 < v222 then
                                            v223 = v221
                                            n5 = v221
                                        else
                                            v223 = n7
                                        end

                                        v224 = n5

                                        if v221 - v224 < 256 then
                                            n7 = v223
                                            tokenType2 = true
                                        else
                                            n7 = v221
                                            n5 = v221
                                            tokenType2 = p29()
                                        end

                                        if not tokenType2 then
                                            return false
                                        end

                                        v99 = v221
                                        continue
                                    end
                                end

                                v200 = v99
                                v201 = n7
                                break
                            end
                        else
                            v201 = v215
                            v200 = v214
                        end
                    end

                    if not v76("number", n6, v200, true) then
                        return false
                    end

                    v100 = v201
                    v99 = v200
                elseif v98 == 46 then
                    local v232 = n6 + 1 + 1

                    v97 = string.byte(p28, v232)

                    if v97 ~= nil and v97 >= 48 and v97 <= 57 then
                        local v233, v234

                        if v98 == 48 then
                            v233 = n6 + 1 + 1

                            if string.byte(p28, v233) == 88 then
                                v234 = true
                            else
                                v233 = n6 + 1 + 1
                                v234 = string.byte(p28, v233) == 120
                            end
                        else
                            v234 = false
                        end

                        local tokenType, tokenType2

                        if v98 == 48 then
                            tokenType2 = n6 + 1 + 1

                            if string.byte(p28, tokenType2) == 66 then
                                tokenType = true
                            else
                                tokenType2 = n6 + 1 + 1
                                tokenType = string.byte(p28, tokenType2) == 98
                            end
                        else
                            tokenType = false
                        end

                        local v235, v236

                        if v234 then
                            v99 = n6 + 2

                            while true do
                                if v99 < v72 then
                                    tokenType2 = v99 + 1
                                    v232 = string.byte(p28, tokenType2)

                                    local v237, v238

                                    if v232 == 95 then
                                        v99 += 1
                                        v237 = n5

                                        if v99 < v237 then
                                            n7 = v99
                                            n5 = v99
                                        end

                                        v238 = n5

                                        if v99 - v238 < 256 then
                                            v233 = true
                                        else
                                            n7 = v99
                                            n5 = v99
                                            v233 = p29()
                                        end

                                        if not v233 then
                                            return false
                                        end

                                        continue
                                    end

                                    if v232 ~= nil and v232 >= 48 and v232 <= 57 or v232 >= 65 and v232 <= 70 or v232 >= 97 and v232 <= 102 then
                                        v99 += 1
                                        v237 = n5

                                        if v99 < v237 then
                                            n7 = v99
                                            n5 = v99
                                        end

                                        v238 = n5

                                        if v99 - v238 < 256 then
                                            v233 = true
                                        else
                                            n7 = v99
                                            n5 = v99
                                            v233 = p29()
                                        end

                                        if not v233 then
                                            return false
                                        end

                                        continue
                                    end
                                end

                                v235 = v99
                                v236 = n7
                                break
                            end
                        elseif tokenType then
                            v99 = n6 + 2

                            while true do
                                if v99 < v72 then
                                    tokenType2 = v99 + 1
                                    v232 = string.byte(p28, tokenType2)

                                    local v239, v240

                                    if v232 == 95 then
                                        v99 += 1
                                        v239 = n5

                                        if v99 < v239 then
                                            n7 = v99
                                            n5 = v99
                                        end

                                        v240 = n5

                                        if v99 - v240 < 256 then
                                            v233 = true
                                        else
                                            n7 = v99
                                            n5 = v99
                                            v233 = p29()
                                        end

                                        if not v233 then
                                            return false
                                        end

                                        continue
                                    end

                                    if v232 == 48 or v232 == 49 then
                                        v99 += 1
                                        v239 = n5

                                        if v99 < v239 then
                                            n7 = v99
                                            n5 = v99
                                        end

                                        v240 = n5

                                        if v99 - v240 < 256 then
                                            v233 = true
                                        else
                                            n7 = v99
                                            n5 = v99
                                            v233 = p29()
                                        end

                                        if not v233 then
                                            return false
                                        end

                                        continue
                                    end
                                end

                                v235 = v99
                                v236 = n7
                                break
                            end
                        else
                            v99 = n6

                            local v241

                            while true do
                                if v99 < v72 then
                                    v241 = v99 + 1
                                    v233 = string.byte(p28, v241)
                                    v97 = v233 ~= nil and v233 >= 48 and v233 <= 57

                                    local v242, v243, v244, v245

                                    if v97 then
                                        v242 = v99 + 1
                                        v243 = n5

                                        if v242 < v243 then
                                            v244 = v242
                                            n5 = v242
                                        else
                                            v244 = n7
                                        end

                                        v245 = n5

                                        if v242 - v245 < 256 then
                                            n7 = v244
                                            v232 = true
                                        else
                                            n7 = v242
                                            n5 = v242
                                            v232 = p29()
                                        end

                                        if not v232 then
                                            return false
                                        end

                                        v99 = v242
                                        continue
                                    end

                                    tokenType2 = v99 + 1
                                    v232 = string.byte(p28, tokenType2)

                                    if v232 == 95 then
                                        v242 = v99 + 1
                                        v243 = n5

                                        if v242 < v243 then
                                            v244 = v242
                                            n5 = v242
                                        else
                                            v244 = n7
                                        end

                                        v245 = n5

                                        if v242 - v245 < 256 then
                                            n7 = v244
                                            v232 = true
                                        else
                                            n7 = v242
                                            n5 = v242
                                            v232 = p29()
                                        end

                                        if not v232 then
                                            return false
                                        end

                                        v99 = v242
                                        continue
                                    end
                                end

                                break
                            end

                            tokenType2 = v99 + 1
                            v232 = string.byte(p28, tokenType2)

                            local v246, v247

                            if v232 == 46 then
                                tokenType2 = v99 + 1 + 1
                                v232 = string.byte(p28, tokenType2)

                                if v232 == 46 then
                                    v247 = n7
                                    v246 = v99
                                else
                                    v99 += 1

                                    while true do
                                        if v99 < v72 then
                                            v241 = v99 + 1
                                            v233 = string.byte(p28, v241)
                                            v97 = v233 ~= nil and v233 >= 48 and v233 <= 57

                                            local v248, v249, v250, v251

                                            if v97 then
                                                v248 = v99 + 1
                                                v249 = n5

                                                if v248 < v249 then
                                                    v250 = v248
                                                    n5 = v248
                                                else
                                                    v250 = n7
                                                end

                                                v251 = n5

                                                if v248 - v251 < 256 then
                                                    n7 = v250
                                                    v232 = true
                                                else
                                                    n7 = v248
                                                    n5 = v248
                                                    v232 = p29()
                                                end

                                                if not v232 then
                                                    return false
                                                end

                                                v99 = v248
                                                continue
                                            end

                                            tokenType2 = v99 + 1
                                            v232 = string.byte(p28, tokenType2)

                                            if v232 == 95 then
                                                v248 = v99 + 1
                                                v249 = n5

                                                if v248 < v249 then
                                                    v250 = v248
                                                    n5 = v248
                                                else
                                                    v250 = n7
                                                end

                                                v251 = n5

                                                if v248 - v251 < 256 then
                                                    n7 = v250
                                                    v232 = true
                                                else
                                                    n7 = v248
                                                    n5 = v248
                                                    v232 = p29()
                                                end

                                                if not v232 then
                                                    return false
                                                end

                                                v99 = v248
                                                continue
                                            end
                                        end

                                        v246 = v99
                                        v247 = n7
                                        break
                                    end
                                end
                            else
                                v247 = n7
                                v246 = v99
                            end

                            tokenType2 = v246 + 1
                            v232 = string.byte(p28, tokenType2)

                            if v232 == 69 or v232 == 101 then
                                v99 = v246 + 1
                                v241 = v99 + 1
                                v233 = string.byte(p28, v241)

                                if v233 == 43 or v233 == 45 then
                                    v99 += 1
                                end

                                n7 = v247

                                while true do
                                    if v99 < v72 then
                                        v241 = string.byte(p28, v99 + 1)
                                        v232 = v241 ~= nil and v241 >= 48 and v241 <= 57

                                        local v253, v254, v255, v256

                                        if v232 then
                                            v253 = v99 + 1
                                            v254 = n5

                                            if v253 < v254 then
                                                v255 = v253
                                                n5 = v253
                                            else
                                                v255 = n7
                                            end

                                            v256 = n5

                                            if v253 - v256 < 256 then
                                                n7 = v255
                                                tokenType2 = true
                                            else
                                                n7 = v253
                                                n5 = v253
                                                tokenType2 = p29()
                                            end

                                            if not tokenType2 then
                                                return false
                                            end

                                            v99 = v253
                                            continue
                                        end

                                        tokenType2 = string.byte(p28, v99 + 1)

                                        if tokenType2 == 95 then
                                            v253 = v99 + 1
                                            v254 = n5

                                            if v253 < v254 then
                                                v255 = v253
                                                n5 = v253
                                            else
                                                v255 = n7
                                            end

                                            v256 = n5

                                            if v253 - v256 < 256 then
                                                n7 = v255
                                                tokenType2 = true
                                            else
                                                n7 = v253
                                                n5 = v253
                                                tokenType2 = p29()
                                            end

                                            if not tokenType2 then
                                                return false
                                            end

                                            v99 = v253
                                            continue
                                        end
                                    end

                                    v235 = v99
                                    v236 = n7
                                    break
                                end
                            else
                                v236 = v247
                                v235 = v246
                            end
                        end

                        if not v76("number", n6, v235, true) then
                            return false
                        end

                        v100 = v236
                        v99 = v235
                    elseif v30(v98) then
                        if v96.interpolationDepth ~= nil and v98 == 123 then
                            v96.interpolationDepth += 1
                        end

                        if v96.interpolationDepth ~= nil and v98 == 125 then
                            v96.interpolationDepth -= 1
                        end

                        v99 = n6 + 1
                        v100 = n7

                        while true do
                            v98 = v96.interpolationDepth

                            if v98 == nil and v99 < v72 then
                                local v264 = v99 + 1

                                v98 = v30((string.byte(p28, v264)))

                                if v98 then
                                    v232 = v99 + 1

                                    if string.byte(p28, v232) == 45 then
                                        v232 = v99 + 1 + 1

                                        if string.byte(p28, v232) == 45 then
                                            break
                                        end
                                    end

                                    v232 = v99 + 1

                                    if string.byte(p28, v232) == 46 then
                                        v232 = v99 - 1 + 1

                                        if string.byte(p28, v232) ~= 46 then
                                            v264 = v99 + 1 + 1
                                            v124 = string.byte(p28, v264)
                                            v98 = v124 ~= nil and v124 >= 48 and v124 <= 57

                                            if v98 then
                                                break
                                            end
                                        end
                                    end

                                    v99 += 1

                                    local v265 = n5

                                    if v99 < v265 then
                                        v100 = v99
                                        n5 = v99
                                    end

                                    local v266 = n5

                                    if v99 - v266 < 256 then
                                        v97 = true
                                    else
                                        v100 = v99
                                        n5 = v99
                                        v97 = p29()
                                    end

                                    if not v97 then
                                        return false
                                    end

                                    continue
                                end
                            end

                            break
                        end

                        if not v76("operator", n6, v99, true) then
                            return false
                        end
                    else
                        v99 = n6 + v15(p28, n6)
                        v100 = n7

                        while v99 < v72 do
                            v97 = v99 + 1
                            v98 = string.byte(p28, v97)

                            if v98 < 128
                                or v98 <= 32
                                or v98 == 127
                                or v98 >= 65 and v98 <= 90
                                or v98 >= 97 and v98 <= 122
                                or v98 == 95
                                or v98 ~= nil and v98 >= 48 and v98 <= 57
                                or v30(v98) then
                                break
                            end

                            local v267 = v99 + v15(p28, v99)
                            local v268 = n5

                            if v267 < v268 then
                                v100 = v267
                                n5 = v267
                            end

                            local v269 = n5

                            if not (v267 - v269 < 256) then
                                v100 = v267
                                n5 = v267

                                if not p29() then
                                    return false
                                end
                            end

                            v99 = v267
                        end

                        if not v76("iden", n6, v99, true) then
                            return false
                        end
                    end
                elseif v30(v98) then
                    if v96.interpolationDepth ~= nil and v98 == 123 then
                        v96.interpolationDepth += 1
                    end

                    if v96.interpolationDepth ~= nil and v98 == 125 then
                        v96.interpolationDepth -= 1
                    end

                    v99 = n6 + 1
                    v100 = n7

                    while true do
                        v98 = v96.interpolationDepth

                        if v98 == nil and v99 < v72 then
                            local v270 = v99 + 1

                            v98 = v30((string.byte(p28, v270)))

                            if v98 then
                                local v271 = v99 + 1

                                if string.byte(p28, v271) == 45 then
                                    v271 = v99 + 1 + 1

                                    if string.byte(p28, v271) == 45 then
                                        break
                                    end
                                end

                                v271 = v99 + 1

                                if string.byte(p28, v271) == 46 then
                                    v271 = v99 - 1 + 1

                                    if string.byte(p28, v271) ~= 46 then
                                        v270 = v99 + 1 + 1
                                        v124 = string.byte(p28, v270)
                                        v98 = v124 ~= nil and v124 >= 48 and v124 <= 57

                                        if v98 then
                                            break
                                        end
                                    end
                                end

                                v99 += 1

                                local v272 = n5

                                if v99 < v272 then
                                    v100 = v99
                                    n5 = v99
                                end

                                local v273 = n5

                                if v99 - v273 < 256 then
                                    v97 = true
                                else
                                    v100 = v99
                                    n5 = v99
                                    v97 = p29()
                                end

                                if not v97 then
                                    return false
                                end

                                continue
                            end
                        end

                        break
                    end

                    if not v76("operator", n6, v99, true) then
                        return false
                    end
                else
                    v99 = n6 + v15(p28, n6)
                    v100 = n7

                    while v99 < v72 do
                        v97 = v99 + 1
                        v98 = string.byte(p28, v97)

                        if v98 < 128
                            or v98 <= 32
                            or v98 == 127
                            or v98 >= 65 and v98 <= 90
                            or v98 >= 97 and v98 <= 122
                            or v98 == 95
                            or v98 ~= nil and v98 >= 48 and v98 <= 57
                            or v30(v98) then
                            break
                        end

                        local v274 = v99 + v15(p28, v99)
                        local v275 = n5

                        if v274 < v275 then
                            v100 = v274
                            n5 = v274
                        end

                        local v276 = n5

                        if not (v274 - v276 < 256) then
                            v100 = v274
                            n5 = v274

                            if not p29() then
                                return false
                            end
                        end

                        v99 = v274
                    end

                    if not v76("iden", n6, v99, true) then
                        return false
                    end
                end
            else
                local v277 = v51(p28, n6 + 2, false, p29)

                if v277 == "cancelled" then
                    return false
                end

                v100 = n7

                if v277 ~= nil then
                    v98 = {
                        kind = "long-token",
                        tokenType = "comment",
                        equalsCount = v277.equalsCount,
                        chunkStart = n6
                    }
                    table.insert(t13, v98)
                    v99 = v277.endOffset
                else
                    v98 = {
                        kind = "line-comment",
                        chunkStart = n6
                    }
                    table.insert(t13, v98)
                    v99 = n6 + 2
                end
            end
        end

        n7 = v100
        n6 = v99
    end

    while true do
        if not (#t13 > 1) then
            return true
        end

        v90 = #t13
        v82 = t13[v90]
        t13[v90] = nil

        if v82.kind ~= "short-string" or v76("string", v82.chunkStart, n6, true) then
            if v82.kind == "line-comment" and not v76("comment", v82.chunkStart, n6, true, "line") or v82.kind == "long-token" and not v76(v82.tokenType, v82.chunkStart, n6, true, if v82.tokenType == "comment" then "long" else nil) or v82.kind == "interpolated-string" and v82.chunkStart ~= nil and not v76("string", v82.chunkStart, n6, true) then
                return false
            end

            continue
        end

        break
    end

    return false
end

local t21 = {
    public = true,
    protected = true,
    private = true,
    package = true
}

local function v278(p40, p41) -- line: 756
    -- upvalues: v7 (copy)
    if p40 == "" then
        return ""
    end

    return "<font color=\"#" .. p41 .. "\">" .. v7(p40) .. "</font>"
end

local function v279(p42, p43) -- line: 759
    -- upvalues: getTokenColor (copy), v7 (copy)
    local v280 = getTokenColor(p42)

    if v280 == nil then
        return (v7(p43))
    end

    local v281 = v280:ToHex()

    if p43 == "" then
        return ""
    end

    return "<font color=\"#" .. v281 .. "\">" .. v7(p43) .. "</font>"
end

local function v282(p44) -- line: 763
    local v283, v284, v285 = string.match(p44, "^(%s*)(%S+)(.*)$")

    return if v283 ~= nil and v284 ~= nil and v285 ~= nil then {
        leading = v283,
        token = v284,
        trailing = v285
    } else nil
end

local function v286(p45) -- line: 771
    -- upvalues: splitLuauDocTypeAndDescription (copy), getTokenColor (copy), v7 (copy)
    local v287 = splitLuauDocTypeAndDescription(p45)

    if v287.typeName == "" then
        local comment = getTokenColor("comment")

        if comment == nil then
            return (v7(p45))
        end

        local v288 = comment:ToHex()

        if p45 == "" then
            return ""
        end

        return "<font color=\"#" .. v288 .. "\">" .. v7(p45) .. "</font>"
    end

    local v289 = string.find(p45, v287.typeName, 1, true)

    if v289 == nil then
        local comment = getTokenColor("comment")

        if comment == nil then
            return (v7(p45))
        end

        local v290 = comment:ToHex()

        if p45 == "" then
            return ""
        end

        return "<font color=\"#" .. v290 .. "\">" .. v7(p45) .. "</font>"
    end

    local v291 = v289 + #v287.typeName - 1
    local concat = table.concat
    local v293 = string.sub(p45, 1, v289 - 1)
    local comment = getTokenColor("comment")
    local v294

    if comment ~= nil then
        local v295 = comment:ToHex()

        v294 = if v293 == "" then "" else "<font color=\"#" .. v295 .. "\">" .. v7(v293) .. "</font>"
    else
        v294 = v7(v293)
    end

    local typeName = v287.typeName
    local v296 = if typeName == "" then "" else "<font color=\"#" .. "4EC9B0" .. "\">" .. v7(typeName) .. "</font>"
    local v298 = string.sub(p45, v291 + 1)
    local comment2 = getTokenColor("comment")
    local v299

    if comment2 ~= nil then
        local v300 = comment2:ToHex()

        v299 = if v298 == "" then "" else "<font color=\"#" .. v300 .. "\">" .. v7(v298) .. "</font>"
    else
        v299 = v7(v298)
    end

    return concat({
        v294,
        v296,
        v299
    }, "")
end

local function v301(p46, p47) -- line: 783
    -- upvalues: getTokenColor (copy), v7 (copy), t21 (copy), v286 (copy)
    local v302 = p47 ~= nil and p47
    local t23 = {}
    local v303, v304, v305 = string.match(p46, "^(%s*)(%S+)(.*)$")
    local t24 = if v303 ~= nil and v304 ~= nil and v305 ~= nil then {
        leading = v303,
        token = v304,
        trailing = v305
    } else nil

    if t24 == nil then
        local comment = getTokenColor("comment")

        if comment == nil then
            return (v7(p46))
        end

        local v306 = comment:ToHex()

        if p46 == "" then
            return ""
        end

        return "<font color=\"#" .. v306 .. "\">" .. v7(p46) .. "</font>"
    end

    local leading = t24.leading
    local comment = getTokenColor("comment")
    local v307

    if comment ~= nil then
        local v308 = comment:ToHex()

        v307 = if leading == "" then "" else "<font color=\"#" .. v308 .. "\">" .. v7(leading) .. "</font>"
    else
        v307 = v7(leading)
    end

    table.insert(t23, v307)

    local v309 = v302 and t21[t24.token] ~= nil
    local t25

    if v309 then
        local token = t24.token

        table.insert(t23, if token == "" then "" else "<font color=\"#" .. "569CD6" .. "\">" .. v7(token) .. "</font>")

        local trailing = t24.trailing
        local v311, v312, v313 = string.match(trailing, "^(%s*)(%S+)(.*)$")

        if v311 ~= nil and v312 ~= nil and v313 ~= nil then
            t25 = {
                leading = v311,
                token = v312,
                trailing = v313
            }
        end

        if t25 == nil then
            local comment = getTokenColor("comment")
            local v314

            if comment ~= nil then
                local v315 = comment:ToHex()

                v314 = if trailing == "" then "" else "<font color=\"#" .. v315 .. "\">" .. v7(trailing) .. "</font>"
            else
                v314 = v7(trailing)
            end

            table.insert(t23, v314)

            return table.concat(t23, "")
        end

        local leading = t25.leading
        local comment = getTokenColor("comment")
        local v316

        if comment ~= nil then
            local v317 = comment:ToHex()

            v316 = if leading == "" then "" else "<font color=\"#" .. v317 .. "\">" .. v7(leading) .. "</font>"
        else
            v316 = v7(leading)
        end

        table.insert(t23, v316)
    else
        t25 = t24
    end

    local token = t25.token
    local v318 = if not v302 or string.match(t25.token, "^%b[]%??$") == nil then "9CDCFE" else "4EC9B0"

    table.insert(t23, if token == "" then "" else "<font color=\"#" .. v318 .. "\">" .. v7(token) .. "</font>")
    table.insert(t23, (v286(t25.trailing)))

    return table.concat(t23, "")
end

local function v321(p48, p49) -- line: 818
    -- upvalues: getTokenColor (copy), v7 (copy), v286 (copy)
    local v322, v323, v324 = string.match(p48, "^(%s*)(%S+)(.*)$")
    local t26 = if v322 ~= nil and v323 ~= nil and v324 ~= nil then {
        leading = v322,
        token = v323,
        trailing = v324
    } else nil

    if t26 == nil then
        local comment = getTokenColor("comment")

        if comment == nil then
            return (v7(p48))
        end

        local v325 = comment:ToHex()

        if p48 == "" then
            return ""
        end

        return "<font color=\"#" .. v325 .. "\">" .. v7(p48) .. "</font>"
    end

    local t27 = {}
    local leading = t26.leading
    local comment = getTokenColor("comment")

    if comment ~= nil then
        local v326 = comment:ToHex()

        t27[1] = if leading == "" then "" else "<font color=\"#" .. v326 .. "\">" .. v7(leading) .. "</font>"
    else
        t27[1] = v7(leading)
    end

    local v327 = if p49 == "class" then "(exact)" elseif p49 == "enum" then "(key)" else nil
    local v328, t28

    if v327 ~= nil then
        if t26.token == v327 then
            local token = t26.token

            v328 = if token == "" then "" else "<font color=\"#" .. "569CD6" .. "\">" .. v7(token) .. "</font>"
            table.insert(t27, v328)

            local trailing = t26.trailing
            local v329, v330, v331 = string.match(trailing, "^(%s*)(%S+)(.*)$")

            if v329 ~= nil and v330 ~= nil and v331 ~= nil then
                t28 = {
                    leading = v329,
                    token = v330,
                    trailing = v331
                }
            else
                t28 = nil
            end

            if t28 == nil then
                local comment = getTokenColor("comment")
                local v332

                if comment ~= nil then
                    local v333 = comment:ToHex()

                    v332 = if trailing == "" then "" else "<font color=\"#" .. v333 .. "\">" .. v7(trailing) .. "</font>"
                else
                    v332 = v7(trailing)
                end

                table.insert(t27, v332)

                return table.concat(t27, "")
            end

            local leading = t28.leading
            local comment = getTokenColor("comment")
            local v334

            if comment ~= nil then
                local v335 = comment:ToHex()

                v334 = if leading == "" then "" else "<font color=\"#" .. v335 .. "\">" .. v7(leading) .. "</font>"
            else
                v334 = v7(leading)
            end

            table.insert(t27, v334)
        else
            t28 = t26
        end
    else
        t28 = t26
    end

    local token = t28.token

    table.insert(t27, if token == "" then "" else "<font color=\"#" .. "4EC9B0" .. "\">" .. v7(token) .. "</font>")

    local v337 = p49 == "class" and (string.find(t28.token, ":", 1, true) ~= nil or string.match(t28.trailing, "^%s*:") ~= nil)
    local v338

    if p49 == "alias" or v337 then
        v338 = v286(t28.trailing)
    else
        local trailing = t28.trailing
        local comment = getTokenColor("comment")

        if comment ~= nil then
            local v339 = comment:ToHex()

            v338 = if trailing == "" then "" else "<font color=\"#" .. v339 .. "\">" .. v7(trailing) .. "</font>"
        else
            v338 = v7(trailing)
        end
    end

    table.insert(t27, v338)

    return table.concat(t27, "")
end

local function v340(p50) -- line: 845
    -- upvalues: splitLuauDocTypeAndDescription (copy), getTokenColor (copy), v7 (copy)
    local v341 = splitLuauDocTypeAndDescription(p50)

    if v341.typeName == "" then
        local comment = getTokenColor("comment")

        if comment == nil then
            return (v7(p50))
        end

        local v342 = comment:ToHex()

        if p50 == "" then
            return ""
        end

        return "<font color=\"#" .. v342 .. "\">" .. v7(p50) .. "</font>"
    end

    local v343 = string.find(p50, v341.typeName, 1, true)

    if v343 == nil then
        local comment = getTokenColor("comment")

        if comment == nil then
            return (v7(p50))
        end

        local v344 = comment:ToHex()

        if p50 == "" then
            return ""
        end

        return "<font color=\"#" .. v344 .. "\">" .. v7(p50) .. "</font>"
    end

    local v345 = v343 + #v341.typeName - 1
    local v347 = string.sub(p50, 1, v343 - 1)
    local comment = getTokenColor("comment")
    local v348

    if comment ~= nil then
        local v349 = comment:ToHex()

        v348 = if v347 == "" then "" else "<font color=\"#" .. v349 .. "\">" .. v7(v347) .. "</font>"
    else
        v348 = v7(v347)
    end

    local typeName = v341.typeName
    local t29 = {
        v348,
        if typeName == "" then "" else "<font color=\"#" .. "4EC9B0" .. "\">" .. v7(typeName) .. "</font>"
    }
    local v352 = string.sub(p50, v345 + 1)
    local v353, v354, v355 = string.match(v352, "^(%s*)(%S+)(.*)$")
    local t30 = if v353 ~= nil and v354 ~= nil and v355 ~= nil then {
        leading = v353,
        token = v354,
        trailing = v355
    } else nil

    if t30 ~= nil and string.match(t30.token, "^[%a_][%w_]*$") ~= nil and string.sub(t30.token, 1, 1) ~= "#" then
        local leading = t30.leading
        local comment = getTokenColor("comment")
        local v357

        if comment ~= nil then
            local v358 = comment:ToHex()

            v357 = if leading == "" then "" else "<font color=\"#" .. v358 .. "\">" .. v7(leading) .. "</font>"
        else
            v357 = v7(leading)
        end

        table.insert(t29, v357)

        local token = t30.token

        table.insert(t29, if token == "" then "" else "<font color=\"#" .. "9CDCFE" .. "\">" .. v7(token) .. "</font>")

        local trailing = t30.trailing
        local comment2 = getTokenColor("comment")
        local v360

        if comment2 ~= nil then
            local v361 = comment2:ToHex()

            v360 = if trailing == "" then "" else "<font color=\"#" .. v361 .. "\">" .. v7(trailing) .. "</font>"
        else
            v360 = v7(trailing)
        end

        table.insert(t29, v360)
    else
        local comment = getTokenColor("comment")
        local v362

        if comment ~= nil then
            local v363 = comment:ToHex()

            v362 = if v352 == "" then "" else "<font color=\"#" .. v363 .. "\">" .. v7(v352) .. "</font>"
        else
            v362 = v7(v352)
        end

        table.insert(t29, v362)
    end

    return table.concat(t29, "")
end

local function v364(p51) -- line: 871
    local t31 = {}
    local n8 = 0
    local n9 = 0
    local n10 = 0
    local n11 = 0
    local n12 = 0
    local v366 = false
    local n13 = 0
    local v367 = false
    local v365

    while true do
        if v367 then
            n13 += 1
        else
            v367 = true
        end

        if not (n13 < #p51) then
            break
        end

        local v370 = string.sub(p51, n13 + 1, n13 + 1)
        local v371 = v366
        local v372 = n9
        local v373 = n10
        local v374 = n11
        local v375 = n12
        local v376 = n8

        if v365 ~= nil then
            if v366 then
                v370 = v365
                v371 = false
            elseif v370 == "\\" then
                v370 = v365
                v371 = true
            else
                v370 = if v370 == v365 then nil else v365
            end
        elseif v370 ~= "\"" and v370 ~= "'" and v370 ~= "`" then
            if v370 == "(" then
                v372 = n9 + 1
            elseif v370 == ")" then
                v372 = math.max(0, n9 - 1)
            elseif v370 == "[" then
                v373 = n10 + 1
            elseif v370 == "]" then
                v373 = math.max(0, n10 - 1)
            elseif v370 == "{" then
                v374 = n11 + 1
            elseif v370 == "}" then
                v374 = math.max(0, n11 - 1)
            elseif v370 == "<" then
                v375 = n12 + 1
            elseif v370 == ">" then
                v375 = math.max(0, n12 - 1)
            elseif v370 == "," and n9 == 0 and n10 == 0 and n11 == 0 and n12 == 0 then
                table.insert(t31, {
                    startOffset = n8,
                    endOffset = n13
                })
                v376 = n13 + 1
            end

            v370 = v365
        end

        v366 = v371
        n8 = v376
        n9 = v372
        n10 = v373
        n11 = v374
        n12 = v375
        v365 = v370
    end

    table.insert(t31, {
        startOffset = n8,
        endOffset = #p51
    })

    return t31
end

local function v381(p52) -- line: 938
    -- upvalues: getTokenColor (copy), v7 (copy), v340 (copy), v364 (copy)
    local t34 = {}
    local v382 = v364(p52)
    local n14 = 0
    local v383 = false

    while true do
        if v383 then
            n14 += 1
        else
            v383 = true
        end

        if not (n14 < #v382) then
            break
        end

        local v384 = v382[n14 + 1]

        table.insert(t34, (v340((string.sub(p52, v384.startOffset + 1, v384.endOffset)))))

        if n14 < #v382 - 1 then
            local comment = getTokenColor("comment")

            table.insert(t34, if comment == nil then v7(",") else "<font color=\"#" .. comment:ToHex() .. "\">" .. v7(",") .. "</font>")
        end
    end

    return table.concat(t34, "")
end

local function v388(p53) -- line: 964
    -- upvalues: getTokenColor (copy), v7 (copy), v364 (copy)
    local t35 = {}
    local v389 = v364(p53)
    local n15 = 0
    local v390 = false

    while true do
        if v390 then
            n15 += 1
        else
            v390 = true
        end

        local v391 = false
        local v392 = false
        local v393 = false
        local v394 = false
        local v395 = false
        local v396 = false

        if n15 < #v389 then
            v391 = true
        else
            v396 = true
        end

        local v397, v398, v399, v400, v401

        if v391 then
            local v402 = v389[n15 + 1]

            v397 = string.sub(p53, v402.startOffset + 1, v402.endOffset)
            v398, v399, v400, v401 = string.match(v397, "^(%s*)([%a_][%w_]*)(%s*:%s*)(.*)$")

            if v398 ~= nil then
                v392 = true
            else
                v393 = true
            end
        end

        v391 = false

        if v392 then
            if v399 ~= nil then
                v391 = true
            else
                v393 = true
            end
        end

        v392 = false

        if v391 then
            if v400 ~= nil then
                v392 = true
            else
                v393 = true
            end
        end

        v391 = false

        if v392 then
            if v401 ~= nil then
                v391 = true
            else
                v393 = true
            end
        end

        v392 = false

        local comment

        if v391 then
            comment = getTokenColor("comment")

            if comment ~= nil then
                v392 = true
            else
                v394 = true
            end
        end

        v391 = false

        local v404

        if v392 then
            v404 = comment:ToHex()

            if v398 == "" then
                v395 = true
            else
                v391 = true
            end
        end

        v392 = false

        local v405

        if v391 then
            v405 = "<font color=\"#" .. v404 .. "\">" .. v7(v398) .. "</font>"
            v392 = true
        end

        v391 = false

        if v395 then
            v405 = ""
            v392 = true
        end

        v395 = false

        if v394 then
            v405 = v7(v398)
            v392 = true
        end

        v394 = false

        if v392 then
            table.insert(t35, v405)

            if v399 == "" then
                v391 = true
            else
                v395 = true
            end
        end

        v392 = false

        local v406

        if v395 then
            v406 = "<font color=\"#" .. "9CDCFE" .. "\">" .. v7(v399) .. "</font>"
            v392 = true
        end

        v395 = false

        if v391 then
            v406 = ""
            v392 = true
        end

        v391 = false

        local comment2

        if v392 then
            table.insert(t35, v406)
            comment2 = getTokenColor("comment")

            if comment2 ~= nil then
                v391 = true
            else
                v395 = true
            end
        end

        v392 = false

        local v407

        if v391 then
            v407 = comment2:ToHex()

            if v400 == "" then
                v394 = true
            else
                v392 = true
            end
        end

        v391 = false

        local v408

        if v392 then
            v408 = "<font color=\"#" .. v407 .. "\">" .. v7(v400) .. "</font>"
            v391 = true
        end

        v392 = false

        if v394 then
            v408 = ""
            v391 = true
        end

        v394 = false

        if v395 then
            v408 = v7(v400)
            v391 = true
        end

        v395 = false

        if v391 then
            table.insert(t35, v408)

            if v401 == "" then
                v392 = true
            else
                v394 = true
            end
        end

        v391 = false

        local v409

        if v394 then
            v409 = "<font color=\"#" .. "4EC9B0" .. "\">" .. v7(v401) .. "</font>"
            v391 = true
        end

        v394 = false

        if v392 then
            v409 = ""
            v391 = true
        end

        v392 = false

        if v391 then
            v396 = false
            table.insert(t35, v409)
        end

        v391 = false

        local v410, v411, v412

        if v393 then
            v410, v411, v412 = string.match(v397, "^(%s*)(%S+)(.*)$")

            if v410 ~= nil then
                v391 = true
            else
                v392 = true
            end
        end

        v393 = false

        if v391 then
            if v411 ~= nil then
                v393 = true
            else
                v392 = true
            end
        end

        v391 = false

        if v393 then
            if v412 ~= nil then
                v391 = true
            else
                v392 = true
            end
        end

        v393 = false

        local t36

        if v391 then
            t36 = {
                leading = v410,
                token = v411,
                trailing = v412
            }
            v393 = true
        end

        v391 = false

        if v392 then
            t36 = nil
            v393 = true
        end

        v392 = false

        if v393 then
            if t36 ~= nil then
                v391 = true
            else
                v392 = true
            end
        end

        v393 = false

        local leading, comment3

        if v391 then
            leading = t36.leading
            comment3 = getTokenColor("comment")

            if comment3 ~= nil then
                v393 = true
            else
                v394 = true
            end
        end

        v391 = false

        local v413

        if v393 then
            v413 = comment3:ToHex()

            if leading == "" then
                v395 = true
            else
                v391 = true
            end
        end

        v393 = false

        local v414

        if v391 then
            v414 = "<font color=\"#" .. v413 .. "\">" .. v7(leading) .. "</font>"
            v393 = true
        end

        v391 = false

        if v395 then
            v414 = ""
            v393 = true
        end

        v395 = false

        if v394 then
            v414 = v7(leading)
            v393 = true
        end

        v394 = false

        local token

        if v393 then
            table.insert(t35, v414)
            token = t36.token

            if token == "" then
                v391 = true
            else
                v395 = true
            end
        end

        v393 = false

        local v415

        if v395 then
            v415 = "<font color=\"#" .. "9CDCFE" .. "\">" .. v7(token) .. "</font>"
            v393 = true
        end

        v395 = false

        if v391 then
            v415 = ""
            v393 = true
        end

        v391 = false

        local trailing, comment4

        if v393 then
            table.insert(t35, v415)
            trailing = t36.trailing
            comment4 = getTokenColor("comment")

            if comment4 ~= nil then
                v391 = true
            else
                v395 = true
            end
        end

        v393 = false

        local v416

        if v391 then
            v416 = comment4:ToHex()

            if trailing == "" then
                v394 = true
            else
                v393 = true
            end
        end

        v391 = false

        local v417

        if v393 then
            v417 = "<font color=\"#" .. v416 .. "\">" .. v7(trailing) .. "</font>"
            v391 = true
        end

        v393 = false

        if v394 then
            v417 = ""
            v391 = true
        end

        v394 = false

        if v395 then
            v417 = v7(trailing)
            v391 = true
        end

        if v391 then
            v396 = false
            table.insert(t35, v417)
        end

        v391 = false

        local comment5

        if v392 then
            comment5 = getTokenColor("comment")

            if comment5 ~= nil then
                v391 = true
            else
                v394 = true
            end
        end

        v392 = false

        local v418

        if v391 then
            v418 = comment5:ToHex()

            if v397 == "" then
                v393 = true
            else
                v392 = true
            end
        end

        v391 = false

        local v419

        if v392 then
            v419 = "<font color=\"#" .. v418 .. "\">" .. v7(v397) .. "</font>"
            v391 = true
        end

        if v393 then
            v419 = ""
            v391 = true
        end

        if v394 then
            v419 = v7(v397)
            v391 = true
        end

        if v391 then
            v396 = false
            table.insert(t35, v419)
        end

        if v396 then
            break
        end

        if n15 < #v389 - 1 then
            local comment = getTokenColor("comment")

            table.insert(t35, if comment == nil then v7(",") else "<font color=\"#" .. comment:ToHex() .. "\">" .. v7(",") .. "</font>")
        end
    end

    return table.concat(t35, "")
end

local function v421(p54) -- line: 1013
    -- upvalues: getTokenColor (copy), v7 (copy)
    local v422, v423, v424 = string.match(p54, "^(%s*)([%a_][%w_]*)(.*)$")

    if v422 ~= nil and v423 ~= nil and v424 ~= nil then
        local comment = getTokenColor("comment")
        local v425

        if comment ~= nil then
            local v426 = comment:ToHex()

            v425 = if v422 == "" then "" else "<font color=\"#" .. v426 .. "\">" .. v7(v422) .. "</font>"
        else
            v425 = v7(v422)
        end

        return v425 .. (if v423 == "" then "" else "<font color=\"#" .. "9CDCFE" .. "\">" .. v7(v423) .. "</font>") .. (if v424 == "" then "" else "<font color=\"#" .. "4EC9B0" .. "\">" .. v7(v424) .. "</font>")
    end

    local comment = getTokenColor("comment")

    if comment == nil then
        return (v7(p54))
    end

    local v427 = comment:ToHex()

    if p54 == "" then
        return ""
    end

    return "<font color=\"#" .. v427 .. "\">" .. v7(p54) .. "</font>"
end

local function v428(p55) -- line: 1020
    -- upvalues: getTokenColor (copy), v7 (copy), v364 (copy)
    local t37 = {}
    local v429 = v364(p55)
    local n16 = 0
    local v430 = false

    while true do
        if v430 then
            n16 += 1
        else
            v430 = true
        end

        local v431 = false
        local v432 = false
        local v433 = false
        local v434 = false
        local v435 = false
        local v436 = false

        if n16 < #v429 then
            v431 = true
        else
            v436 = true
        end

        local v437, v438, v439, v440, v441, v442

        if v431 then
            local v443 = v429[n16 + 1]

            v437 = string.sub(p55, v443.startOffset + 1, v443.endOffset)
            v438, v439, v440, v441, v442 = string.match(v437, "^(%s*)([%a_][%w_]*)(%s*)([+%-]?)(.*)$")

            if v438 ~= nil then
                v432 = true
            else
                v433 = true
            end
        end

        v431 = false

        if v432 then
            if v439 ~= nil then
                v431 = true
            else
                v433 = true
            end
        end

        v432 = false

        if v431 then
            if v440 ~= nil then
                v432 = true
            else
                v433 = true
            end
        end

        v431 = false

        if v432 then
            if v441 ~= nil then
                v431 = true
            else
                v433 = true
            end
        end

        v432 = false

        if v431 then
            if v442 ~= nil then
                v432 = true
            else
                v433 = true
            end
        end

        v431 = false

        local comment

        if v432 then
            comment = getTokenColor("comment")

            if comment ~= nil then
                v431 = true
            else
                v434 = true
            end
        end

        v432 = false

        local v445

        if v431 then
            v445 = comment:ToHex()

            if v438 == "" then
                v435 = true
            else
                v432 = true
            end
        end

        v431 = false

        local v446

        if v432 then
            v446 = "<font color=\"#" .. v445 .. "\">" .. v7(v438) .. "</font>"
            v431 = true
        end

        v432 = false

        if v435 then
            v446 = ""
            v431 = true
        end

        v435 = false

        if v434 then
            v446 = v7(v438)
            v431 = true
        end

        v434 = false

        if v431 then
            table.insert(t37, v446)

            if v439 == "" then
                v432 = true
            else
                v435 = true
            end
        end

        v431 = false

        local v447

        if v435 then
            v447 = "<font color=\"#" .. "9CDCFE" .. "\">" .. v7(v439) .. "</font>"
            v431 = true
        end

        v435 = false

        if v432 then
            v447 = ""
            v431 = true
        end

        v432 = false

        local comment2

        if v431 then
            table.insert(t37, v447)
            comment2 = getTokenColor("comment")

            if comment2 ~= nil then
                v432 = true
            else
                v435 = true
            end
        end

        v431 = false

        local v448

        if v432 then
            v448 = comment2:ToHex()

            if v440 == "" then
                v434 = true
            else
                v431 = true
            end
        end

        v432 = false

        local v449

        if v431 then
            v449 = "<font color=\"#" .. v448 .. "\">" .. v7(v440) .. "</font>"
            v432 = true
        end

        v431 = false

        if v434 then
            v449 = ""
            v432 = true
        end

        v434 = false

        if v435 then
            v449 = v7(v440)
            v432 = true
        end

        if v432 then
            table.insert(t37, v449)

            if v441 == "" then
                v431 = true
            else
                v434 = true
            end
        end

        v432 = false

        local v450

        if v434 then
            v450 = "<font color=\"#" .. "569CD6" .. "\">" .. v7(v441) .. "</font>"
            v432 = true
        end

        v434 = false

        if v431 then
            v450 = ""
            v432 = true
        end

        v431 = false

        if v432 then
            table.insert(t37, v450)

            if v442 == "" then
                v434 = true
            else
                v431 = true
            end
        end

        v432 = false

        local v451

        if v431 then
            v451 = "<font color=\"#" .. "4EC9B0" .. "\">" .. v7(v442) .. "</font>"
            v432 = true
        end

        v431 = false

        if v434 then
            v451 = ""
            v432 = true
        end

        v434 = false

        if v432 then
            v436 = false
            table.insert(t37, v451)
        end

        v432 = false

        local comment3

        if v433 then
            comment3 = getTokenColor("comment")

            if comment3 ~= nil then
                v432 = true
            else
                v434 = true
            end
        end

        v433 = false

        local v452

        if v432 then
            v452 = comment3:ToHex()

            if v437 == "" then
                v431 = true
            else
                v433 = true
            end
        end

        v432 = false

        local v453

        if v433 then
            v453 = "<font color=\"#" .. v452 .. "\">" .. v7(v437) .. "</font>"
            v432 = true
        end

        if v431 then
            v453 = ""
            v432 = true
        end

        if v434 then
            v453 = v7(v437)
            v432 = true
        end

        if v432 then
            v436 = false
            table.insert(t37, v453)
        end

        if v436 then
            break
        end

        if n16 < #v429 - 1 then
            local comment = getTokenColor("comment")

            table.insert(t37, if comment == nil then v7(",") else "<font color=\"#" .. comment:ToHex() .. "\">" .. v7(",") .. "</font>")
        end
    end

    return table.concat(t37, "")
end

local function v455(p56) -- line: 1061
    -- upvalues: getTokenColor (copy), v7 (copy)
    local v456, v457, v458, v459 = string.match(p56, "^(%s*)([%a_%-]+)(%s*:%s*)(.*)$")

    if v456 ~= nil and v457 ~= nil and v458 ~= nil and v459 ~= nil then
        local comment = getTokenColor("comment")
        local v460

        if comment ~= nil then
            local v461 = comment:ToHex()

            v460 = if v456 == "" then "" else "<font color=\"#" .. v461 .. "\">" .. v7(v456) .. "</font>"
        else
            v460 = v7(v456)
        end

        local v462 = if v457 == "" then "" else "<font color=\"#" .. "569CD6" .. "\">" .. v7(v457) .. "</font>"
        local comment2 = getTokenColor("comment")
        local v463

        if comment2 ~= nil then
            local v464 = comment2:ToHex()

            v463 = if v458 == "" then "" else "<font color=\"#" .. v464 .. "\">" .. v7(v458) .. "</font>"
        else
            v463 = v7(v458)
        end

        local t38 = {
            v460,
            v462,
            v463
        }
        local v465 = string.split(v459, ",")
        local v466 = false
        local n17 = 0

        while true do
            if v466 then
                n17 += 1
            else
                v466 = true
            end

            if not (n17 < #v465) then
                break
            end

            local v467 = v465[n17 + 1]
            local v468, v469, v470 = string.match(v467, "^(%s*)(%S+)(.*)$")
            local t39 = if v468 == nil or v469 == nil or v470 == nil then nil else {
                leading = v468,
                token = v469,
                trailing = v470
            }

            if t39 ~= nil then
                local leading = t39.leading
                local comment = getTokenColor("comment")
                local v474

                if comment ~= nil then
                    local v475 = comment:ToHex()

                    v474 = if leading == "" then "" else "<font color=\"#" .. v475 .. "\">" .. v7(leading) .. "</font>"
                else
                    v474 = v7(leading)
                end

                table.insert(t38, v474)

                local token = t39.token

                table.insert(t38, if token == "" then "" else "<font color=\"#" .. "9CDCFE" .. "\">" .. v7(token) .. "</font>")

                local trailing = t39.trailing
                local comment2 = getTokenColor("comment")
                local v477

                if comment2 ~= nil then
                    local v478 = comment2:ToHex()

                    v477 = if trailing == "" then "" else "<font color=\"#" .. v478 .. "\">" .. v7(trailing) .. "</font>"
                else
                    v477 = v7(trailing)
                end

                table.insert(t38, v477)
            else
                local v471 = v465[n17 + 1]
                local comment = getTokenColor("comment")
                local v472

                if comment ~= nil then
                    local v473 = comment:ToHex()

                    v472 = if v471 == "" then "" else "<font color=\"#" .. v473 .. "\">" .. v7(v471) .. "</font>"
                else
                    v472 = v7(v471)
                end

                table.insert(t38, v472)
            end

            if n17 < #v465 - 1 then
                local comment = getTokenColor("comment")

                table.insert(t38, if comment == nil then v7(",") else "<font color=\"#" .. comment:ToHex() .. "\">" .. v7(",") .. "</font>")
            end
        end

        return table.concat(t38, "")
    end

    local comment = getTokenColor("comment")

    if comment == nil then
        return (v7(p56))
    end

    local v480 = comment:ToHex()

    if p56 == "" then
        return ""
    end

    return "<font color=\"#" .. v480 .. "\">" .. v7(p56) .. "</font>"
end

local function v481(p57) -- line: 1100
    -- upvalues: getTokenColor (copy), v7 (copy)
    local v482, v483, v484 = string.match(p57, "^(%s*)(%S+)(.*)$")
    local t40 = if v482 ~= nil and v483 ~= nil and v484 ~= nil then {
        leading = v482,
        token = v483,
        trailing = v484
    } else nil

    if t40 == nil then
        local comment = getTokenColor("comment")

        if comment == nil then
            return (v7(p57))
        end

        local v485 = comment:ToHex()

        if p57 == "" then
            return ""
        end

        return "<font color=\"#" .. v485 .. "\">" .. v7(p57) .. "</font>"
    end

    local leading = t40.leading
    local comment = getTokenColor("comment")
    local v486

    if comment ~= nil then
        local v487 = comment:ToHex()

        v486 = if leading == "" then "" else "<font color=\"#" .. v487 .. "\">" .. v7(leading) .. "</font>"
    else
        v486 = v7(leading)
    end

    local token = t40.token
    local v488 = if token == "" then "" else "<font color=\"#" .. "9CDCFE" .. "\">" .. v7(token) .. "</font>"
    local trailing = t40.trailing
    local comment2 = getTokenColor("comment")
    local v489

    if comment2 ~= nil then
        local v490 = comment2:ToHex()

        v489 = if trailing == "" then "" else "<font color=\"#" .. v490 .. "\">" .. v7(trailing) .. "</font>"
    else
        v489 = v7(trailing)
    end

    return v486 .. v488 .. v489
end

local function v491(p58) -- line: 1107
    -- upvalues: getScriptLuaCatsTagDefinition (copy), splitLuauDocTypeAndDescription (copy), getTokenColor (copy), v7 (copy), v286 (copy), v301 (copy), v321 (copy), v381 (copy), v388 (copy), v421 (copy), v428 (copy), v455 (copy), v481 (copy)
    local v492, v493, v494, v495, v496 = string.match(p58, "^(%-%-%[%[)(@as)(%s+)(.-)(%]%])$")

    if v492 ~= nil and v493 ~= nil and v494 ~= nil and v495 ~= nil and v496 ~= nil and getScriptLuaCatsTagDefinition("as") ~= nil then
        local comment = getTokenColor("comment")
        local v497

        if comment ~= nil then
            local v498 = comment:ToHex()

            v497 = if v492 == "" then "" else "<font color=\"#" .. v498 .. "\">" .. v7(v492) .. "</font>"
        else
            v497 = v7(v492)
        end

        local v499 = if v493 == "" then "" else "<font color=\"#" .. "569CD6" .. "\">" .. v7(v493) .. "</font>"
        local comment2 = getTokenColor("comment")
        local v500

        if comment2 ~= nil then
            local v501 = comment2:ToHex()

            v500 = if v494 == "" then "" else "<font color=\"#" .. v501 .. "\">" .. v7(v494) .. "</font>"
        else
            v500 = v7(v494)
        end

        local v502 = if v495 == "" then "" else "<font color=\"#" .. "4EC9B0" .. "\">" .. v7(v495) .. "</font>"
        local comment3 = getTokenColor("comment")
        local v503

        if comment3 ~= nil then
            local v504 = comment3:ToHex()

            v503 = if v496 == "" then "" else "<font color=\"#" .. v504 .. "\">" .. v7(v496) .. "</font>"
        else
            v503 = v7(v496)
        end

        return v497 .. v499 .. v500 .. v502 .. v503
    end

    local v505, v506, v507 = string.match(p58, "^(%-%-%-%s*)(@[%a_][%w_]*)(.*)$")

    if v505 ~= nil and v506 ~= nil and v507 ~= nil then
        local v508 = string.sub(v506, 2)

        if getScriptLuaCatsTagDefinition(v508) == nil then
            return nil
        end

        local comment = getTokenColor("comment")
        local v509

        if comment ~= nil then
            local v510 = comment:ToHex()

            v509 = if v505 == "" then "" else "<font color=\"#" .. v510 .. "\">" .. v7(v505) .. "</font>"
        else
            v509 = v7(v505)
        end

        local t41 = {
            v509,
            if v506 == "" then "" else "<font color=\"#" .. "569CD6" .. "\">" .. v7(v506) .. "</font>"
        }

        if v508 == "param" or v508 == "field" then
            table.insert(t41, (v301(v507, v508 == "field")))
        elseif v508 == "return" then
            table.insert(t41, (v381(v507)))
        elseif v508 ~= "type" and v508 ~= "as" and v508 ~= "overload" and v508 ~= "vararg" then
            if v508 ~= "class" and v508 ~= "alias" and v508 ~= "enum" then
                if v508 == "generic" then
                    table.insert(t41, (v388(v507)))
                elseif v508 == "operator" then
                    table.insert(t41, (v421(v507)))
                elseif v508 == "cast" then
                    table.insert(t41, (v428(v507)))
                elseif v508 == "diagnostic" then
                    table.insert(t41, (v455(v507)))
                elseif v508 ~= "meta" and v508 ~= "module" and v508 ~= "see" and v508 ~= "source" then
                    if v508 == "version" then
                        table.insert(t41, (v286(v507)))
                    else
                        local comment = getTokenColor("comment")
                        local v520

                        if comment ~= nil then
                            local v521 = comment:ToHex()

                            v520 = if v507 == "" then "" else "<font color=\"#" .. v521 .. "\">" .. v7(v507) .. "</font>"
                        else
                            v520 = v7(v507)
                        end

                        table.insert(t41, v520)
                    end
                else
                    table.insert(t41, (v481(v507)))
                end
            else
                table.insert(t41, (v321(v507, v508)))
            end
        else
            table.insert(t41, (v286(v507)))
        end

        return table.concat(t41, "")
    end

    local v525, v526, v527 = string.match(p58, "^(%-%-%-%s*)(|)(.*)$")

    if v525 == nil or v526 == nil or v527 == nil then
        return nil
    end

    local v528 = splitLuauDocTypeAndDescription(v527)
    local v529 = string.find(v527, v528.typeName, 1, true)

    if v529 == nil then
        return nil
    end

    local v530 = v529 + #v528.typeName - 1
    local v531 = if string.match(v528.typeName, "^['\\\"]") ~= nil then "string"
        elseif tonumber((string.gsub(v528.typeName, "_", ""))) ~= nil then "number"
        elseif v528.typeName == "true" or v528.typeName == "false" then "keyword"
        else "comment"
    local concat = table.concat
    local comment = getTokenColor("comment")
    local v533

    if comment ~= nil then
        local v534 = comment:ToHex()

        v533 = if v525 == "" then "" else "<font color=\"#" .. v534 .. "\">" .. v7(v525) .. "</font>"
    else
        v533 = v7(v525)
    end

    local v535 = if v526 == "" then "" else "<font color=\"#" .. "569CD6" .. "\">" .. v7(v526) .. "</font>"
    local v537 = string.sub(v527, 1, v529 - 1)
    local comment2 = getTokenColor("comment")
    local v538

    if comment2 ~= nil then
        local v539 = comment2:ToHex()

        v538 = if v537 == "" then "" else "<font color=\"#" .. v539 .. "\">" .. v7(v537) .. "</font>"
    else
        v538 = v7(v537)
    end

    local typeName = v528.typeName
    local v540 = getTokenColor(v531)
    local v541

    if v540 ~= nil then
        local v542 = v540:ToHex()

        v541 = if typeName == "" then "" else "<font color=\"#" .. v542 .. "\">" .. v7(typeName) .. "</font>"
    else
        v541 = v7(typeName)
    end

    local v544 = string.sub(v527, v530 + 1)
    local comment3 = getTokenColor("comment")
    local v545

    if comment3 ~= nil then
        local v546 = comment3:ToHex()

        v545 = if v544 == "" then "" else "<font color=\"#" .. v546 .. "\">" .. v7(v544) .. "</font>"
    else
        v545 = v7(v544)
    end

    return concat({
        v533,
        v535,
        v538,
        v541,
        v545
    }, "")
end

local function v547(p59, p60, p61, p62) -- line: 1168
    -- upvalues: getTokenColor (copy), v7 (copy), v491 (copy)
    local v548 = p62 ~= nil and p62

    if p59 == "comment" and v548 then
        local v549 = v491(p60)

        if v549 ~= nil then
            return v549
        end
    end

    local v550 = string.match(p60, "^%s*([%a_][%w_]*)%s*$")
    local v552 = getTokenColor(if v550 ~= nil and (if p61 == nil then p61 else p61[v550] ~= nil) then "custom" else p59)
    local iden = getTokenColor("iden")
    local v553 = v7(p60)

    if v552 ~= nil and v552 ~= iden and string.match(p60, "%S") ~= nil then
        return "<font color=\"#" .. v552:ToHex() .. "\">" .. v553 .. "</font>"
    end

    return v553
end

local function scanScriptTokens(p63) -- line: 1197
    -- upvalues: v71 (copy)
    local t43 = {}

    v71(p63, function() -- line: 1199
        return true
    end, function(p64) -- line: 1201
        -- upvalues: t43 (copy)
        table.insert(t43, p64)

        return true
    end)

    return t43
end

local function scanScriptTokensCancellable(p65, p66) -- line: 1209
    -- upvalues: v71 (copy)
    local t44 = {}

    return if v71(p65, p66, function(p67) -- line: 1211
        -- upvalues: t44 (copy)
        table.insert(t44, p67)

        return true
    end) then t44 else nil
end

local function v554(p68, p69, p70, p71) -- line: 1218
    -- upvalues: n1 (ref), v71 (copy), v547 (copy)
    local t45 = {}
    local t46 = {}
    local t47 = {}
    local t48 = {}
    local t49 = {}
    local n18 = 0
    local v555 = false
    local n19 = 0
    local elapsed = os.clock()

    local function v556() -- line: 1228
        -- upvalues: p70 (copy), p71 (copy), elapsed (ref)
        local v557 = p70

        if p70 ~= nil then
            v557 = p70()
        end

        if v557 == true then
            return false
        end

        if p71 == nil or os.clock() - elapsed < p71 then
            return true
        end

        task.wait()
        elapsed = os.clock()

        local v558 = p70

        if p70 ~= nil then
            v558 = p70()
        end

        return v558 ~= true
    end

    local function v559() -- line: 1247
        -- upvalues: t47 (ref), t48 (ref), t49 (ref), n18 (ref)
        local t50 = t47

        table.insert(t50, {
            sourceText = table.concat(t48, ""),
            richText = table.concat(t49, "")
        })
        t48 = {}
        t49 = {}
        n18 = 0
    end

    local function v560(p72, p73, p74) -- line: 1267
        -- upvalues: p69 (copy), t48 (ref), t49 (ref), n18 (ref), n19 (ref), v556 (copy), v559 (copy), v547 (copy)
        local v561 = p74 ~= nil and p74 and #p73 <= 4000
        local v562 = v561

        if v562 then
            local v563 = n18 > 0

            if v563 then
                local v564 = n18

                v563 = v564 + #p73 > 4000
            end

            v562 = v563
        end

        if v562 then
            v559()
        end

        local v565 = p73

        while true do
            if not (#v565 > 0) then
                return true
            end

            local v566 = 4000 - n18
            local v567

            if #v565 <= v566 then
                v567 = #v565
            else
                local n20 = 0
                local v568 = v565

                local function v569() -- line: 39
                    -- upvalues: v566 (copy), n20 (ref), v568 (copy)
                    for _, v570 in utf8.graphemes(v568) do
                        if v566 < v570 then
                            break
                        end

                        n20 = v570
                    end
                end

                v567 = if pcall(v569) then n20 else math.min(v566, #v565)
            end

            if v567 == 0 then
                if n18 > 0 then
                    v559()
                    continue
                end

                local n21 = 0
                local v572 = v565

                local function v573() -- line: 55
                    -- upvalues: n21 (ref), v572 (copy)
                    for _, v574 in utf8.graphemes(v572) do
                        n21 = v574

                        return
                    end
                end

                v567 = if pcall(v573) and n21 > 0 then n21 else 1
            end

            local v575 = string.sub(v565, 1, v567)

            table.insert(t48, v575)

            local t53 = t49

            table.insert(t53, (v547(p72, v575, p69, v561)))

            local v577 = n18

            n18 = v577 + #v575

            local v578 = n19

            n19 = v578 + #v575
            v565 = string.sub(v565, #v575 + 1)

            if n18 >= 4000 then
                v559()
            end

            if n19 >= 256 then
                n19 = 0

                if v556() then
                    continue
                end

                break
            end
        end

        return false
    end

    if not v71(p68, v556, function(p75) -- line: 1307
        -- upvalues: t45 (copy), t46 (copy), t47 (ref), n18 (ref), v555 (ref), v559 (copy), v560 (copy)
        table.insert(t45, p75)

        local v580 = p75.commentKind == "line" and not v555 and string.match(p75.text, "^%-%-%-%s*[@|]") ~= nil
        local v581 = p75.commentKind == "long" and string.match(p75.text, "^%-%-%[%[@as%s+.-%]%]$") ~= nil
        local v582 = v580 or v581
        local v583 = string.split(p75.text, "\n")
        local n22 = 0
        local v584 = false

        while true do
            if v584 then
                n22 += 1
            else
                v584 = true
            end

            if not (n22 < #v583) then
                return true
            end

            if not v560(p75.type, v583[n22 + 1], v582 and n22 == 0) then
                break
            end

            if string.match(v583[n22 + 1], "%S") ~= nil then
                v555 = true
            end

            if n22 < #v583 - 1 then
                if n18 > 0 or #t47 == 0 then
                    v559()
                end

                table.insert(t46, t47)
                t47 = {}
                v555 = false
            end
        end

        return false
    end) or not v556() then
        return nil
    end

    if n18 > 0 or #t47 == 0 then
        v559()
    end

    table.insert(t46, t47)
    t47 = {}
    v555 = false

    return {
        source = p68,
        languageVersion = n1,
        lines = t46,
        tokens = t45
    }
end

local function buildSyntaxHighlightCache(p76, p77) -- line: 1354
    -- upvalues: v554 (copy)
    return (v554(p76, p77))
end

local function buildSyntaxHighlightCacheFrameBudgeted(p78, p79, p80) -- line: 1358
    -- upvalues: v554 (copy)
    return (v554(p78, p80, p79, 0.008333333333333333))
end

local function registerScriptLanguage(p81, p82, p83, p84, p85, p86) -- line: 1361
    -- upvalues: language (copy), v1 (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t6 (copy), t7 (copy), n1 (ref), t8 (ref), t9 (copy), t10 (copy)
    local v585 = if p83 == nil then {} else p83
    local v586 = if p84 == nil then {} else p84
    local v587 = if p85 == nil then {} else p85
    local v588 = if p86 == nil then {} else p86

    n1 += 1
    t8 = nil
    table.clear(t9)
    table.clear(t10)
    table.clear(t1)
    table.clear(t2)
    table.clear(t3)
    table.clear(t4)
    table.clear(t5)
    table.clear(t6)
    table.clear(t7)

    local t56 = {}

    for _, v589 in p81 do
        t56[v589] = true
    end

    local t57 = {}

    for _, v590 in v1.entries(p82) do
        local v591 = v590[1]
        local v592 = v590[2]

        if v592 ~= nil then
            local t58 = {}

            for _, v593 in v592 do
                t58[v593] = true
            end

            t57[v591] = t58
        end
    end

    for _, v594 in v1.entries(v585) do
        local v595 = v594[1]
        local v596 = v594[2]

        if v596 ~= nil then
            local v597 = string.split(v595, ".")
            local v598

            if #v597 == 1 then
                v598 = t56[v595] ~= nil
            else
                v598 = #v597 == 2

                if v598 then
                    local v599 = t57[v597[1]]

                    if v599 ~= nil then
                        v599 = v599[v597[2]] ~= nil
                    end

                    v598 = v599 == true
                end
            end

            if v598 then
                t2[v595] = v596
            end
        end
    end

    for _, v600 in v1.entries(v587) do
        local v601 = v600[1]
        local v602 = v600[2]

        if v602 ~= nil then
            t3[v601] = v602

            local v603 = string.split(v601, ".")[1]

            if v603 ~= nil then
                t6[v603] = true
            end
        end
    end

    local t59 = {}
    local t60 = {}

    language.builtin = t59
    language.libraries = t60

    for _, v604 in p81 do
        t59[v604] = t2[v604] == nil and "table" or "function"
        t1[v604] = true
    end

    for _, v605 in v1.entries(p82) do
        local v606 = v605[1]
        local v607 = v605[2]

        if v607 ~= nil then
            local t61 = {}

            for _, v608 in v607 do
                t61[v608] = "function"
            end

            t60[v606] = t61
            t1[v606] = true
        end
    end

    for _, v609 in v1.entries(v586) do
        local v610 = v609[1]
        local v611 = v609[2]

        if v611 ~= nil and t1[v610] ~= nil then
            local t62 = {}
            local t63 = {}

            for _, v612 in v611 do
                local v613 = v612.kind == "Method"

                v613 = v613 and t2[v610 .. "." .. v612.name] == nil

                if not v613 then
                    t62[v612.name] = v612

                    if v612.enumValue ~= nil then
                        t63[v612.enumValue] = true
                    end
                end
            end

            t4[v610] = t62

            local n23 = 0

            for _ in t63 do
                n23 += 1
            end

            if n23 > 0 then
                t7[v610] = t63
            end

            local v615 = t60[v610] or {}

            for _, v616 in t62 do
                v615[v616.name] = v616.kind == "Field" and "field" or "function"
            end

            t60[v610] = v615
        end
    end

    for _, v617 in v1.entries(v588) do
        local v618 = v617[1]
        local v619 = v617[2]

        if v619 ~= nil then
            local t64 = {}

            for _, v620 in v619 do
                t64[v620.name] = v620
            end

            t5[v618] = t64
            t6[v618] = true
        end
    end
end

return {
    MAX_HIGHLIGHT_SEGMENT_BYTES = 4000,
    scanScriptTokens = scanScriptTokens,
    scanScriptTokensCancellable = scanScriptTokensCancellable,
    buildSyntaxHighlightCache = buildSyntaxHighlightCache,
    buildSyntaxHighlightCacheFrameBudgeted = buildSyntaxHighlightCacheFrameBudgeted,
    registerScriptLanguage = registerScriptLanguage,
    getScriptFunctionSignature = function(p87, p88) -- getScriptFunctionSignature | line: 1521
        -- upvalues: t2 (copy), t3 (copy)
        return (if p88 ~= nil and p88 then t3 else t2)[p87]
    end,
    getScriptLanguageMember = function(p89, p90, p91) -- getScriptLanguageMember | line: 1529
        -- upvalues: t4 (copy), t5 (copy)
        local v621 = (if p91 ~= nil and p91 then t5 else t4)[p89]

        if v621 ~= nil then
            v621 = v621[p90]
        end

        return v621
    end,
    hasScriptLanguageType = function(p92, p93) -- hasScriptLanguageType | line: 1542
        -- upvalues: t1 (copy), t6 (copy)
        if p93 ~= nil and p93 then
            return t6[p92] ~= nil
        end

        return t1[p92] ~= nil
    end,
    isScriptEnumLiteral = function(p94, p95) -- isScriptEnumLiteral | line: 1557
        -- upvalues: t7 (copy)
        local v622 = t7[p94]

        if v622 ~= nil then
            v622 = v622[p95] ~= nil
        end

        return v622
    end,
    getScriptEnumValues = function(p96) -- getScriptEnumValues | line: 1566
        -- upvalues: t7 (copy)
        return t7[p96]
    end,
    getScriptLanguageCompletions = function(p97, p98) -- getScriptLanguageCompletions | line: 1570
        -- upvalues: language (copy), v1 (copy), t1 (copy), t2 (copy), t3 (copy), t4 (copy), t5 (copy), t8 (ref), t9 (copy), t10 (copy)
        local v623 = p98 ~= nil and p98

        if p97 == nil then
            if t8 ~= nil then
                return t8
            end

            local t65 = {}
            local t66 = {}

            local function v624(p99, p100, p101) -- line: 1659
                -- upvalues: t65 (copy), t66 (copy)
                local v625 = p101 ~= nil and p101

                if t66[p99] ~= nil then
                    return nil
                end

                t66[p99] = true
                table.insert(t65, if v625 then {
                    callable = true,
                    label = p99,
                    kind = p100
                } else {
                    label = p99,
                    kind = p100
                })
            end

            for _, v626 in v1.keys(language.keyword or {}) do
                v624(v626, "Keyword")
            end

            v624("const", "Keyword")

            for _, v627 in v1.keys(language.builtin or {}) do
                v624(v627, "Global", t2[v627] ~= nil)
            end

            for _, v628 in v1.keys(language.libraries or {}) do
                v624(v628, "Global")
            end

            for v629 in t1 do
                v624(v629, "Global", t2[v629] ~= nil)
            end

            local function v630(p102, p103) -- line: 1693
                return string.lower(p102.label) < string.lower(p103.label)
            end

            table.sort(t65, v630)
            t8 = t65

            return t65
        end

        local t68 = if v623 then t10 else t9
        local t69 = if v623 then t3 else t2
        local t70 = if v623 then t5 else t4
        local v631 = t68[p97]

        if v631 ~= nil then
            return v631
        end

        local t71 = {}
        local t72 = {}

        local function v632(p104, p105, p106) -- line: 1585
            -- upvalues: p97 (copy), t71 (copy), t72 (copy), t69 (copy)
            local v633 = if p105 == nil then "Method" else p105
            local v634

            if p106 ~= nil then
                v634 = p106
            else
                local v635 = v633 == "Method"

                if v635 then
                    v634 = v635
                else
                    local v636 = p97 .. "." .. p104

                    v634 = t69[v636] ~= nil
                end
            end

            if t72[p104] ~= nil then
                return nil
            end

            t72[p104] = true
            table.insert(t71, if v634 then {
                callable = true,
                label = p104,
                kind = v633
            } else {
                label = p104,
                kind = v633
            })
        end

        local v637 = t70[p97]

        if v637 ~= nil then
            for _, v638 in v637 do
                v632(v638.name, v638.kind)
            end
        end

        if not v623 then
            local libraries = language.libraries

            if libraries ~= nil then
                libraries = libraries[p97]
            end

            if libraries == nil then
                libraries = {}
            end

            for _, v639 in v1.entries(libraries) do
                local v640 = v639[1]
                local v641 = v639[2]

                v632(v640, v641 == "function" and "Method" or "Field", v641 == "function")
            end
        end

        local v642 = p97 .. "."

        for v643 in t69 do
            if string.sub(v643, 1, #v642) == v642 then
                local v646 = string.sub(v643, #v642 + 1)

                if string.find(v646, ".", 1, true) == nil then
                    v632(v646)
                end
            end
        end

        local function v647(p107, p108) -- line: 1646
            return string.lower(p107.label) < string.lower(p108.label)
        end

        table.sort(t71, v647)
        t68[p97] = t71

        return t71
    end,
    getHighlighterKnownGlobals = function() -- getHighlighterKnownGlobals | line: 1701
        -- upvalues: language (copy), v1 (copy), t1 (copy)
        local t74 = {}

        for v648 in t1 do
            t74[v648] = true
        end

        for _, v649 in v1.keys(language.builtin or {}) do
            t74[v649] = true
        end

        for _, v650 in v1.keys(language.libraries or {}) do
            t74[v650] = true
        end

        return t74
    end,
    getScriptTokenColor = function(p109) -- line: 14
        -- upvalues: getTokenColor (copy), v3 (copy)
        local v651 = getTokenColor(p109)
        local iden = getTokenColor("iden")

        if v651 == nil or v651 == iden then
            return v3
        end

        return v651
    end,
    getUtf8SafePrefixLength = function(p110, p111) -- line: 34
        if #p110 <= p111 then
            return #p110
        end

        local n24 = 0

        local function v652() -- line: 39
            -- upvalues: p110 (copy), p111 (copy), n24 (ref)
            for _, v653 in utf8.graphemes(p110) do
                if p111 < v653 then
                    break
                end

                n24 = v653
            end
        end

        if pcall(v652) then
            return n24
        end

        return (math.min(p111, #p110))
    end,
    escapeScriptEditorRichText = v7,
    getPlainSyntaxHighlightLine = function(p112) -- line: 72
        -- upvalues: v7 (copy)
        return {
            {
                sourceText = p112,
                richText = v7(p112)
            }
        }
    end,
    getScriptLanguageVersion = function() -- line: 1518
        -- upvalues: n1 (ref)
        return n1
    end
}
