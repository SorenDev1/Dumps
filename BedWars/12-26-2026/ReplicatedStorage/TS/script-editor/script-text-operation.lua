-- https://lua.expert

local function v1(p1, p2, p3) -- line: 3
    local v2 = if p3 == nil then #p1 else p3

    if v2 <= p2 then
        return ""
    end

    return (string.sub(p1, p2 + 1, v2))
end

local function v4(p4, p5) -- line: 12
    if p5.kind == "insert" and p5.text == "" then
        return nil
    end

    local v5, kind, v6

    if p5.kind == "insert" then
        v5 = p4[#p4 - 1 + 1]
        kind = if v5 ~= nil then v5.kind else v5
        v6 = false
    elseif p5.count <= 0 then
        v6 = true
    else
        v5 = p4[#p4 - 1 + 1]
        kind = if v5 ~= nil then v5.kind else v5
        v6 = false
    end

    if not v6 then
        if kind == p5.kind then
            if p5.kind == "insert" and v5.kind == "insert" then
                p4[#p4 - 1 + 1] = {
                    kind = "insert",
                    text = v5.text .. p5.text
                }
            elseif p5.kind ~= "retain" or v5.kind ~= "retain" then
                if p5.kind == "delete" and v5.kind == "delete" then
                    p4[#p4 - 1 + 1] = {
                        kind = "delete",
                        count = v5.count + p5.count
                    }
                end
            else
                p4[#p4 - 1 + 1] = {
                    kind = "retain",
                    count = v5.count + p5.count
                }
            end

            return
        end

        table.insert(p4, p5)

        return nil
    end

    return nil
end

local function v7(p6, p7) -- line: 44
    local t1 = {
        [0] = true
    }

    local function v8() -- line: 48
        -- upvalues: p6 (copy), p7 (copy), t1 (copy)
        for _, v9 in utf8.graphemes(p6) do
            if p7 < v9 then
                break
            end

            t1[v9] = true
        end
    end

    return if pcall(v8) then t1 else nil
end

local function v10(p8, p9) -- line: 58
    local t2 = {
        [0] = true
    }
    local v11 = #p8 - p9 + 1

    local function v12() -- line: 63
        -- upvalues: p8 (copy), t2 (copy), v11 (copy)
        for v13 in utf8.graphemes(p8) do
            if not (v13 < v11) then
                t2[#p8 - v13 + 1] = true
            end
        end
    end

    return if pcall(v12) then t2 else nil
end

local function v15(p10, p11) -- line: 74
    if not p10 or not p11 then
        return 0
    end

    local n1 = 0

    for v16 in p10 do
        if n1 < v16 and p11[v16] ~= nil then
            n1 = v16
        end
    end

    return n1
end

local function v17(p12) -- line: 102
    local n2 = 0

    for _, v18 in p12 do
        if v18.kind == "retain" then
            n2 += v18.count
        elseif v18.kind == "insert" then
            n2 += #v18.text
        end
    end

    return n2
end

local function v19(p13, p14) -- line: 145
    -- upvalues: v4 (copy), v10 (copy)
    if p13 == p14 then
        if p13 == "" then
            return {}
        end

        return {
            {
                kind = "retain",
                count = #p13
            }
        }
    end

    local v22 = math.min(#p13, #p14)
    local n3 = 0

    while n3 < v22 and string.byte(p13, n3 + 1) == string.byte(p14, n3 + 1) do
        n3 += 1
    end

    local t3 = {
        [0] = true
    }

    local function v26() -- line: 48
        -- upvalues: p13 (copy), n3 (ref), t3 (copy)
        for _, v27 in utf8.graphemes(p13) do
            if n3 < v27 then
                break
            end

            t3[v27] = true
        end
    end

    local t4 = if pcall(v26) then t3 else nil
    local t5 = {
        [0] = true
    }

    local function v28() -- line: 48
        -- upvalues: p14 (copy), n3 (ref), t5 (copy)
        for _, v29 in utf8.graphemes(p14) do
            if n3 < v29 then
                break
            end

            t5[v29] = true
        end
    end

    local t6 = if pcall(v28) then t5 else nil
    local n4 = 0

    if t4 and t6 then
        for v30 in t4 do
            if n4 < v30 and t6[v30] ~= nil then
                n4 = v30
            end
        end
    end

    local v33 = math.min(#p13 - n4, #p14 - n4)
    local n5 = 0

    while n5 < v33 and string.byte(p13, #p13 - n5) == string.byte(p14, #p14 - n5) do
        n5 += 1
    end

    local v37 = v10(p13, n5)
    local v38 = v10(p14, n5)
    local n6 = 0

    if v37 and v38 then
        for v39 in v37 do
            if n6 < v39 and v38[v39] ~= nil then
                n6 = v39
            end
        end
    end

    local t7 = {}

    v4(t7, {
        kind = "retain",
        count = n4
    })
    v4(t7, {
        kind = "delete",
        count = #p13 - n4 - n6
    })

    local t8 = {
        kind = "insert"
    }
    local v40 = #p14 - n6

    if v40 == nil then
        v40 = #p14
    end

    t8.text = if v40 <= n4 then "" else string.sub(p14, n4 + 1, v40)
    v4(t7, t8)
    v4(t7, {
        kind = "retain",
        count = n6
    })

    return t7
end

local function v42(p15, p16, p17) -- line: 183
    local n7 = 0
    local n8 = 4096

    while n8 >= 1 do
        while true and n7 + n8 <= p17 and string.sub(p15, n7 + 1, n7 + n8) == string.sub(p16, n7 + 1, n7 + n8) do
            n7 += n8
        end

        n8 = math.floor(n8 / 2)
    end

    return n7
end

local function v49(p18, p19, p20) -- line: 194
    local v50 = #p18
    local v51 = #p19
    local n9 = 0
    local n10 = 4096

    while n10 >= 1 do
        while true and n9 + n10 <= p20 and string.sub(p18, v50 - n9 - n10 + 1, v50 - n9) == string.sub(p19, v51 - n9 - n10 + 1, v51 - n9) do
            n9 += n10
        end

        n10 = math.floor(n10 / 2)
    end

    return n9
end

local function v58(p21) -- line: 257
    if p21.kind == "insert" then
        return {
            kind = "insert",
            text = p21.text
        }
    end

    return {
        kind = p21.kind,
        count = p21.count
    }
end

local function v59(p22) -- line: 266
    if p22.kind == "insert" then
        local text = p22.text

        if text ~= nil then
            text = #text
        end

        if text == nil then
            text = 0
        end

        return text
    end

    local count = p22.count

    if count == nil then
        count = 0
    end

    return count
end

local function v60(p23, p24) -- line: 287
    if p23.kind == "insert" then
        local text = p23.text

        if text == nil then
            text = ""
        end

        local v61 = #text

        if v61 <= p24 then
            p23.text = ""
        else
            p23.text = string.sub(text, p24 + 1, v61)
        end
    else
        local count = p23.count

        if count == nil then
            count = 0
        end

        p23.count = count - p24
    end
end

local function v63(p25, p26) -- line: 302
    local text = p25.text

    if text == nil then
        text = ""
    end

    local v64 = if p26 == nil then #text else p26

    if v64 <= 0 then
        return ""
    end

    return (string.sub(text, 1, v64))
end

return {
    normalizeScriptTextOperation = function(p27) -- line: 86
        -- upvalues: v4 (copy)
        local t9 = {}

        for _, v65 in p27 do
            v4(t9, v65)
        end

        return t9
    end,
    getScriptTextOperationBaseLength = function(p28) -- line: 93
        local n11 = 0

        for _, v66 in p28 do
            if v66.kind ~= "insert" then
                n11 += v66.count
            end
        end

        return n11
    end,
    getScriptTextOperationTargetLength = v17,
    applyScriptTextOperation = function(p29, p30) -- line: 113
        local n12 = 0

        for _, v67 in p30 do
            if v67.kind ~= "insert" then
                n12 += v67.count
            end
        end

        if n12 == #p29 then
            local t10 = {}
            local n13 = 0

            for _, v68 in p30 do
                if v68.kind == "insert" then
                    table.insert(t10, v68.text)
                else
                    local v69 = type(v68.count) ~= "number"

                    if not v69 then
                        v69 = v68.count < 0 or v68.count ~= math.floor(v68.count)
                    end

                    if v69 then
                        return nil
                    end

                    local v70 = n13 + v68.count

                    if #p29 < v70 then
                        return nil
                    end

                    if v68.kind == "retain" then
                        local v71 = if v70 == nil then #p29 else v70

                        table.insert(t10, if v71 <= n13 then "" else string.sub(p29, n13 + 1, v71))
                    end

                    n13 = v70
                end
            end

            if n13 == #p29 then
                return (table.concat(t10, ""))
            end
        end

        return nil
    end,
    createScriptTextOperation = v19,
    createWindowedScriptTextOperation = function(p31, p32) -- line: 212
        -- upvalues: v4 (copy), v19 (copy), v42 (copy), v49 (copy)
        if p31 == p32 then
            return (v19(p31, p32))
        end

        local v74 = #p31
        local v75 = #p32
        local v76 = v42(p31, p32, (math.min(v74, v75)))
        local v77 = v49(p31, p32, math.min(v74, v75) - v76)
        local v78 = false

        while true do
            if v78 then
                v76 -= 1
            else
                v78 = true
            end

            if v76 >= 1 then
                if string.byte(p31, v76) == 10 then
                    break
                end

                continue
            end

            v76 = 0
            break
        end

        local v79 = string.find(p31, "\n", v74 - v77 + 1, true)
        local v80 = if v79 == nil then 0 else v74 - v79
        local t11 = {}

        v4(t11, {
            kind = "retain",
            count = v76
        })

        local v81 = v74 - v80

        if v81 == nil then
            v81 = #p31
        end

        local v82 = if v81 <= v76 then "" else string.sub(p31, v76 + 1, v81)
        local v84 = v75 - v80

        if v84 == nil then
            v84 = #p32
        end

        local v85 = if v84 <= v76 then "" else string.sub(p32, v76 + 1, v84)

        for _, v87 in (v19(v82, v85)) do
            v4(t11, v87)
        end

        v4(t11, {
            kind = "retain",
            count = v80
        })

        return t11
    end,
    transformScriptTextOperations = function(p33, p34) -- line: 311
        -- upvalues: v4 (copy), v58 (copy)
        local n14 = 0

        for _, v88 in p33 do
            if v88.kind ~= "insert" then
                n14 += v88.count
            end
        end

        local n15 = 0

        for _, v89 in p34 do
            if v89.kind ~= "insert" then
                n15 += v89.count
            end
        end

        if n14 == n15 then
            local v91 = table.create(#p33)

            for v92, v93 in p33 do
                v91[v92] = v58(v93, v92 - 1, p33)
            end

            local v95 = table.create(#p34)

            for v96, v97 in p34 do
                v95[v96] = v58(v97, v96 - 1, p34)
            end

            local t12 = {}
            local t13 = {}
            local n16 = 0
            local n17 = 0

            while true do
                if not (n16 < #v91 or n17 < #v95) then
                    return { t12, t13 }
                end

                local v98 = v91[n16 + 1]
                local v99 = v95[n17 + 1]

                if (if v98 == nil then v98 else v98.kind) == "insert" then
                    local text = v98.text

                    if text == nil then
                        text = ""
                    end

                    v4(t12, {
                        kind = "insert",
                        text = text
                    })
                    v4(t13, {
                        kind = "retain",
                        count = #text
                    })
                    n16 += 1
                    continue
                end

                if (if v99 == nil then v99 else v99.kind) == "insert" then
                    local text = v99.text

                    if text == nil then
                        text = ""
                    end

                    v4(t12, {
                        kind = "retain",
                        count = #text
                    })
                    v4(t13, {
                        kind = "insert",
                        text = text
                    })
                    n17 += 1
                    continue
                end

                if not (v98 and v99) then
                    break
                end

                local text

                if v98.kind == "insert" then
                    text = v98.text

                    if text ~= nil then
                        text = #text
                    end
                else
                    text = v98.count
                end

                if text == nil then
                    text = 0
                end

                local v100

                if v99.kind == "insert" then
                    local text = v99.text

                    if text ~= nil then
                        text = #text
                    end

                    v100 = if text ~= nil then text else 0
                else
                    v100 = v99.count

                    if v100 == nil then
                        v100 = 0
                    end
                end

                local v101 = math.min(text, v100)

                if v101 <= 0 then
                    return nil
                end

                if v98.kind == "retain" and v99.kind == "retain" then
                    v4(t12, {
                        kind = "retain",
                        count = v101
                    })
                    v4(t13, {
                        kind = "retain",
                        count = v101
                    })
                elseif v98.kind ~= "delete" or v99.kind ~= "retain" then
                    if v98.kind == "retain" and v99.kind == "delete" then
                        v4(t13, {
                            kind = "delete",
                            count = v101
                        })
                    end
                else
                    v4(t12, {
                        kind = "delete",
                        count = v101
                    })
                end

                if v98.kind == "insert" then
                    local text = v98.text

                    if text == nil then
                        text = ""
                    end

                    local v102 = #text

                    if v102 <= v101 then
                        v98.text = ""
                    else
                        v98.text = string.sub(text, v101 + 1, v102)
                    end
                else
                    local count = v98.count

                    if count == nil then
                        count = 0
                    end

                    v98.count = count - v101
                end

                if v99.kind == "insert" then
                    local text = v99.text

                    if text == nil then
                        text = ""
                    end

                    local v104 = #text

                    if v104 <= v101 then
                        v99.text = ""
                    else
                        v99.text = string.sub(text, v101 + 1, v104)
                    end
                else
                    local count = v99.count

                    if count == nil then
                        count = 0
                    end

                    v99.count = count - v101
                end

                local v106

                if v98.kind == "insert" then
                    local text = v98.text

                    if text ~= nil then
                        text = #text
                    end

                    v106 = if text ~= nil then text else 0
                else
                    v106 = v98.count

                    if v106 == nil then
                        v106 = 0
                    end
                end

                if v106 == 0 then
                    n16 += 1
                end

                local v107

                if v99.kind == "insert" then
                    local text = v99.text

                    if text ~= nil then
                        text = #text
                    end

                    v107 = if text ~= nil then text else 0
                else
                    v107 = v99.count

                    if v107 == nil then
                        v107 = 0
                    end
                end

                if v107 == 0 then
                    n17 += 1
                end
            end
        end

        return nil
    end,
    composeScriptTextOperations = function(p35, p36) -- line: 416
        -- upvalues: v4 (copy), v17 (copy), v58 (copy)
        local v108 = v17(p35)
        local n18 = 0

        for _, v109 in p36 do
            if v109.kind ~= "insert" then
                n18 += v109.count
            end
        end

        if v108 == n18 then
            local v111 = table.create(#p35)

            for v112, v113 in p35 do
                v111[v112] = v58(v113, v112 - 1, p35)
            end

            local v115 = table.create(#p36)

            for v116, v117 in p36 do
                v115[v116] = v58(v117, v116 - 1, p36)
            end

            local t14 = {}
            local n19 = 0
            local n20 = 0

            while true do
                if not (n19 < #v111 or n20 < #v115) then
                    return t14
                end

                local v118 = v111[n19 + 1]
                local v119 = v115[n20 + 1]

                if (if v118 == nil then v118 else v118.kind) == "delete" then
                    local t15 = {
                        kind = "delete"
                    }
                    local count = v118.count

                    t15.count = if count == nil then 0 else count
                    v4(t14, t15)
                    n19 += 1
                    continue
                end

                if (if v119 == nil then v119 else v119.kind) == "insert" then
                    local t16 = {
                        kind = "insert"
                    }
                    local text = v119.text

                    t16.text = if text == nil then "" else text
                    v4(t14, t16)
                    n20 += 1
                    continue
                end

                if not (v118 and v119) then
                    break
                end

                local text

                if v118.kind == "insert" then
                    text = v118.text

                    if text ~= nil then
                        text = #text
                    end
                else
                    text = v118.count
                end

                if text == nil then
                    text = 0
                end

                local v120

                if v119.kind == "insert" then
                    local text = v119.text

                    if text ~= nil then
                        text = #text
                    end

                    v120 = if text ~= nil then text else 0
                else
                    v120 = v119.count

                    if v120 == nil then
                        v120 = 0
                    end
                end

                local v121 = math.min(text, v120)

                if v121 <= 0 then
                    return nil
                end

                if v118.kind == "retain" and v119.kind == "retain" then
                    v4(t14, {
                        kind = "retain",
                        count = v121
                    })
                elseif v118.kind ~= "retain" or v119.kind ~= "delete" then
                    if v118.kind == "insert" and v119.kind == "retain" then
                        local t17 = {
                            kind = "insert"
                        }
                        local text = v118.text

                        if text == nil then
                            text = ""
                        end

                        local v122 = if v121 == nil then #text else v121

                        t17.text = if v122 <= 0 then "" else string.sub(text, 1, v122)
                        v4(t14, t17)
                    end
                else
                    v4(t14, {
                        kind = "delete",
                        count = v121
                    })
                end

                if v118.kind == "insert" then
                    local text = v118.text

                    if text == nil then
                        text = ""
                    end

                    local v123 = #text

                    if v123 <= v121 then
                        v118.text = ""
                    else
                        v118.text = string.sub(text, v121 + 1, v123)
                    end
                else
                    local count = v118.count

                    if count == nil then
                        count = 0
                    end

                    v118.count = count - v121
                end

                if v119.kind == "insert" then
                    local text = v119.text

                    if text == nil then
                        text = ""
                    end

                    local v125 = #text

                    if v125 <= v121 then
                        v119.text = ""
                    else
                        v119.text = string.sub(text, v121 + 1, v125)
                    end
                else
                    local count = v119.count

                    if count == nil then
                        count = 0
                    end

                    v119.count = count - v121
                end

                local v127

                if v118.kind == "insert" then
                    local text = v118.text

                    if text ~= nil then
                        text = #text
                    end

                    v127 = if text ~= nil then text else 0
                else
                    v127 = v118.count

                    if v127 == nil then
                        v127 = 0
                    end
                end

                if v127 == 0 then
                    n19 += 1
                end

                local v128

                if v119.kind == "insert" then
                    local text = v119.text

                    if text ~= nil then
                        text = #text
                    end

                    v128 = if text ~= nil then text else 0
                else
                    v128 = v119.count

                    if v128 == nil then
                        v128 = 0
                    end
                end

                if v128 == 0 then
                    n20 += 1
                end
            end
        end

        return nil
    end,
    invertScriptTextOperation = function(p37, p38) -- line: 510
        -- upvalues: v4 (copy)
        local n21 = 0

        for _, v129 in p38 do
            if v129.kind ~= "insert" then
                n21 += v129.count
            end
        end

        if n21 == #p37 then
            local t18 = {}
            local n22 = 0

            for _, v130 in p38 do
                if v130.kind == "insert" then
                    v4(t18, {
                        kind = "delete",
                        count = #v130.text
                    })
                else
                    local v131 = n22 + v130.count

                    if v130.kind == "retain" then
                        v4(t18, v130)
                    else
                        local t19 = {
                            kind = "insert"
                        }
                        local v132 = if v131 == nil then #p37 else v131

                        t19.text = if v132 <= n22 then "" else string.sub(p37, n22 + 1, v132)
                        v4(t18, t19)
                    end

                    n22 = v131
                end
            end

            if n22 == #p37 then
                return t18
            end
        end

        return nil
    end,
    transformScriptTextOffset = function(p39, p40, p41) -- line: 537
        local v134 = if p41 == nil then "after" else p41
        local v135 = math.floor(p39)
        local n23 = 0

        for _, v136 in p40 do
            if v136.kind ~= "insert" then
                n23 += v136.count
            end
        end

        local v137 = math.clamp(v135, 0, n23)
        local n24 = 0
        local n25 = 0

        for _, v138 in p40 do
            if v138.kind == "insert" then
                if n24 < v137 or v137 == n24 and v134 == "after" then
                    n25 += #v138.text
                end
            else
                local v139 = n24 + v138.count

                if v137 < v139 then
                    if v138.kind == "retain" then
                        return n25 + v137 - n24
                    end

                    return n25
                end

                n24 = v139

                if v138.kind == "retain" then
                    n25 += v138.count
                end
            end
        end

        return n25
    end
}
