-- https://lua.expert

local function v1(p1, p2) -- line: 46
    local v3 = string.byte(p1, p2 + 1)

    if v3 ~= nil and v3 >= 128 then
        return v3 <= 191
    end

    return false
end

local function v4(p3, p4) -- line: 50
    if p4 == 0 then
        return true
    end

    return string.byte(p3, p4) == 10
end

local function v5(p5, p6) -- line: 53
    if p6 == #p5 or p6 == 0 then
        return true
    end

    return string.byte(p5, p6) == 10
end

local function v6(p7, p8) -- line: 57
    local v7 = 0
    local v8 = #p7 - 1

    while v7 < v8 do
        local v10 = math.ceil((v7 + v8) / 2)

        if p7[v10 + 1] <= p8 then
            v7 = v10
        else
            v8 = v10 - 1
        end
    end

    return v7
end

local function v11(p9, p10) -- line: 70
    while p10 > 0 do
        local v14 = string.byte(p9, p10 + 1)

        if v14 ~= nil and v14 >= 128 and v14 <= 191 then
            p10 -= 1
            continue
        end

        break
    end

    return p10
end

local function v15(p11, p12) -- line: 77
    local v16 = #p11
    local v17 = p12

    while v17 < v16 do
        local v19 = string.byte(p11, v17 + 1)

        if v19 ~= nil and v19 >= 128 and v19 <= 191 then
            v17 += 1
            continue
        end

        break
    end

    return v17
end

local function v20(p13, p14, p15) -- line: 85
    -- upvalues: v6 (copy)
    if p14 <= 0 then
        return 0
    end

    if p15 ~= nil then
        local v24 = p15[v6(p15, p14) + 1]

        if v24 ~= nil and p14 - v24 < 4096 and (v24 == 0 or string.byte(p13, v24) == 10) then
            return v24
        end
    else
        local v21 = p14
        local v22 = false

        while true do
            if v22 then
                v21 -= 1
            else
                v22 = true
            end

            if math.max(0, p14 - 4096) < v21 then
                if string.byte(p13, v21) == 10 then
                    return v21
                end

                continue
            end

            break
        end

        if p14 < 4096 then
            return 0
        end
    end

    local v26 = p14

    while v26 > 0 do
        local v28 = string.byte(p13, v26 + 1)

        if v28 ~= nil and v28 >= 128 and v28 <= 191 then
            v26 -= 1
            continue
        end

        break
    end

    return v26
end

local function v29(p16, p17, p18) -- line: 119
    -- upvalues: v6 (copy)
    local v30 = #p16

    if v30 <= p17 then
        return v30
    end

    if p18 ~= nil then
        local v35 = v6(p18, p17)
        local v36

        if p18[v35 + 1] == p17 then
            v36 = p17
        else
            v36 = p18[v35 + 1 + 1]

            if v36 == nil then
                v36 = v30
            end
        end

        if v36 - p17 <= 4096 and (v36 == #p16 or v36 == 0 or string.byte(p16, v36) == 10) then
            return v36
        end
    else
        local v31 = p17
        local v32 = false

        while true do
            if v32 then
                v31 += 1
            else
                v32 = true
            end

            if v31 < math.min(v30, p17 + 4096) then
                if string.byte(p16, v31 + 1) == 10 then
                    return v31 + 1
                end

                continue
            end

            break
        end

        if v30 - p17 <= 4096 then
            return v30
        end
    end

    local v37 = #p16
    local v38 = p17

    while v38 < v37 do
        local v40 = string.byte(p16, v38 + 1)

        if v40 ~= nil and v40 >= 128 and v40 <= 191 then
            v38 += 1
            continue
        end

        break
    end

    return v38
end

local function v41(p19, p20, p21, p22, p23) -- line: 170
    -- upvalues: v20 (copy), v29 (copy)
    local v42 = if p22 == nil then #p19 > 190000 else p22
    local v43 = #p19

    if not v42 then
        return {
            start = 0,
            ["end"] = v43
        }
    end

    local v45 = math.clamp(math.min(p20, p21), 0, v43)
    local v47 = math.clamp(math.max(p20, p21), 0, v43)

    if v47 - v45 > 110000 then
        return nil
    end

    local v52 = math.clamp(math.floor((v45 + v47) / 2) - 75000, 0, (math.max(0, v43 - 150000)))

    return {
        start = v20(p19, v52, p23),
        ["end"] = v29(p19, v52 + 150000, p23)
    }
end

local function v53(p24, p25, p26, p27) -- line: 198
    -- upvalues: v20 (copy), v29 (copy)
    local v54 = #p24
    local v56 = math.clamp(math.min(p25, p26), 0, v54)
    local v58 = math.clamp(math.max(p25, p26), 0, v54)

    if v58 - v56 > 190000 then
        return nil
    end

    local v59 = v20(p24, v56, p27)
    local v60 = v29(p24, v58, p27)

    if v60 - v59 > 190000 then
        while v56 > 0 do
            local v62 = string.byte(p24, v56 + 1)

            if v62 ~= nil and v62 >= 128 and v62 <= 191 then
                v56 -= 1
                continue
            end

            break
        end

        local v63 = #p24

        while true do
            if v58 < v63 then
                local v65 = string.byte(p24, v58 + 1)

                if v65 ~= nil and v65 >= 128 and v65 <= 191 then
                    v58 += 1
                    continue
                end
            end

            break
        end
    else
        v58 = v60
        v56 = v59
    end

    local v68 = math.min(20000, math.floor((190000 - (v58 - v56)) / 2) - 4096)

    if v68 > 0 then
        v56 = v20(p24, math.max(0, v56 - v68), p27)
        v58 = v29(p24, math.min(v54, v58 + v68), p27)
    end

    return {
        start = v56,
        ["end"] = v58
    }
end

local function v71(p28, p29, p30, p31, p32) -- line: 227
    if if p32 == nil then p29 > 190000 else p32 then
        local v72 = math.min(p30, p31)
        local v73 = math.max(p30, p31)

        if v72 < p28.start or p28["end"] < v73 then
            return true
        end

        if v73 - v72 > 110000 then
            return p28["end"] - p28.start > 190000
        end

        if p28["end"] - p28.start > 180000 or p28.start > 0 and v72 - p28.start < 20000 then
            return true
        end

        return p28["end"] < p29 and p28["end"] - v73 < 20000
    end

    if p28.start == 0 then
        return p28["end"] ~= p29
    end

    return true
end

return {
    NATIVE_TEXT_LIMIT = 199999,
    WHOLE_DOCUMENT_LIMIT = 190000,
    WHOLE_DOCUMENT_RESUME_LIMIT = 170000,
    NATIVE_WINDOW_SIZE = 150000,
    NATIVE_WINDOW_MARGIN = 20000,
    NATIVE_WINDOW_RESLICE_LENGTH = 180000,
    ELASTIC_WINDOW_LIMIT = 190000,
    usesNativeWindow = function(p33, p34) -- line: 35
        if p34 ~= nil and p34 then
            return p33 >= 170000
        end

        return p33 > 190000
    end,
    isNativeSelectionStandIn = function(p35, p36) -- line: 42
        return math.abs(p36 - p35) > 190000
    end,
    computeNativeWindow = v41,
    computeElasticNativeWindow = v53,
    needsNativeWindowReslice = v71,
    resolveNativeWindow = function(p37, p38, p39, p40, p41, p42) -- line: 260
        -- upvalues: v41 (copy), v53 (copy), v71 (copy)
        local v75 = #p37

        if not p40 then
            return {
                standIn = false,
                window = {
                    start = 0,
                    ["end"] = v75
                }
            }
        end

        local v76 = math.clamp(p38, 0, v75)
        local v77 = math.clamp(p39, 0, v75)
        local v79 = math.abs(v77 - v76) > 190000

        if v79 then
            v77 = v76
        end

        if p42 ~= nil and p42.start >= 0 and p42.start <= p42["end"] and p42["end"] <= v75 then
            local start = p42.start

            if start == #p37 or start == 0 or string.byte(p37, start) == 10 then
                local v81 = p42["end"]

                if (v81 == #p37 or v81 == 0 or string.byte(p37, v81) == 10) and not v71(p42, v75, v76, v77, true) then
                    return {
                        window = {
                            start = p42.start,
                            ["end"] = p42["end"]
                        },
                        standIn = v79
                    }
                end
            end
        end

        local v82 = v41(p37, v76, v77, true, p41) or v53(p37, v76, v77, p41)

        if v82 == nil then
            return {
                standIn = true,
                window = v41(p37, v76, v76, true, p41)
            }
        end

        return {
            window = v82,
            standIn = v79
        }
    end,
    getNativeWindowResliceUrgency = function(p43, p44, p45, p46, p47) -- line: 297
        -- upvalues: v71 (copy)
        if not p47 and p43.start == 0 and p43["end"] == p44 then
            return "none"
        end

        local v83 = math.clamp(p45, 0, p44)
        local v84 = math.clamp(p46, 0, p44)

        if p47 and math.abs(v84 - v83) > 190000 then
            v84 = v83
        end

        local v86 = math.min(v83, v84)
        local v87 = math.max(v83, v84)

        if v86 < p43.start or p43["end"] < v87 then
            return "immediate"
        end

        if v71(p43, p44, v83, v84, p47) then
            return "deferred"
        end

        if p47 and not (v87 - v86 <= 110000) then
            local v91 = math.floor(math.min(20000, math.floor((190000 - (v87 - v86)) / 2) - 8192) / 2)

            if v91 > 0 and (p43.start > 0 and v83 - p43.start < v91 or p43["end"] < p44 and p43["end"] - v83 < v91) then
                return "deferred"
            end
        end

        return "none"
    end,
    mapNativeSelectionToDocument = function(p48, p49, p50, p51, p52) -- line: 326
        local v92 = p52 ~= nil and p52

        if p51 ~= nil then
            if p49 == p51.nativeCursorOffset and p50 == p51.nativeSelectionStartOffset then
                return {
                    cursorOffset = p51.cursorOffset,
                    selectionStartOffset = p51.selectionStartOffset
                }
            end

            if v92 and p50 == p51.nativeCursorOffset and p49 ~= p50 then
                return {
                    cursorOffset = p48.start + p49,
                    selectionStartOffset = p51.selectionStartOffset
                }
            end
        end

        return {
            cursorOffset = p48.start + p49,
            selectionStartOffset = p48.start + p50
        }
    end,
    getVisualColumn = function(p53, p54, p55) -- line: 350
        local v94 = string.sub(p53, p54 + 1, p55)
        local n1 = 0

        local function v95() -- line: 353
            -- upvalues: v94 (copy), n1 (ref)
            for _, v96 in utf8.codes(v94) do
                n1 += v96 == 9 and 4 or 1
            end
        end

        if pcall(v95) then
            return n1
        end

        return #v94
    end,
    getOffsetAtVisualColumn = function(p56, p57, p58, p59) -- line: 361
        local v99 = string.sub(p56, p57 + 1, p58)
        local v100 = p58
        local n2 = 0

        local function v101() -- line: 365
            -- upvalues: p57 (copy), p59 (copy), v99 (copy), v100 (ref), n2 (ref)
            for v102, v103 in utf8.codes(v99) do
                local v104 = if v103 == 9 then 4 else 1

                if p59 < n2 + v104 / 2 then
                    v100 = p57 + v102 - 1

                    return
                end

                n2 += v104
            end
        end

        if pcall(v101) then
            return v100
        end

        return (math.clamp(p57 + math.floor(p59 + 0.5), p57, p58))
    end,
    getOffsetLinesAway = function(p60, p61, p62, p63, p64) -- line: 382
        -- upvalues: v6 (copy)
        local v111 = math.clamp(v6(p61, (math.clamp(p62, 0, #p60))) + p63, 0, #p61 - 1)
        local v112 = p61[v111 + 1]
        local v113 = if v111 + 1 < #p61 then p61[v111 + 1 + 1] - 1 else #p60
        local v115 = string.sub(p60, v112 + 1, v113)
        local v116 = v113
        local n3 = 0

        local function v117() -- line: 365
            -- upvalues: p64 (copy), v112 (copy), v115 (copy), v116 (ref), n3 (ref)
            for v118, v119 in utf8.codes(v115) do
                local v120 = if v119 == 9 then 4 else 1

                if p64 < n3 + v120 / 2 then
                    v116 = v112 + v118 - 1

                    return
                end

                n3 += v120
            end
        end

        local v122 = if pcall(v117) then v116 else math.clamp(v112 + math.floor(p64 + 0.5), v112, v113)

        while v122 > 0 do
            local v126 = string.byte(p60, v122 + 1)

            if v126 ~= nil and v126 >= 128 and v126 <= 191 then
                v122 -= 1
                continue
            end

            break
        end

        return v122
    end,
    rememberReplacedNativeText = function(p65, p66, p67, p68) -- line: 395
        local v127 = if p68 == nil then 3 else p68
        local t1 = {}
        local n4 = 0

        for v128, v129 in p65 do
            local _ = v128 - 1
            local v130 = v129.text ~= p67

            v130 = v130 and v129.text ~= (if p66 == nil then p66 else p66.text)

            if v130 == true then
                n4 += 1
                t1[n4] = v129
            end
        end

        if p66 ~= nil and p66.text ~= p67 and p66.text ~= "" then
            table.insert(t1, p66)
        end

        while v127 < #t1 do
            table.remove(t1, 1)
        end

        return t1
    end,
    isStaleNativeText = function(p69, p70, p71, p72) -- line: 437
        for v131, v132 in p69 do
            local _ = v131 - 1

            if v132.text == p70 and (v132.prefix ~= p71 or v132.suffix ~= p72) then
                return true
            end
        end

        return false
    end,
    nativeToDocumentOffset = function(p73, p74) -- line: 454
        return p73.start + p74
    end,
    documentToNativeOffset = function(p75, p76, p77) -- line: 458
        local v133 = if p77 == nil then p75["end"] - p75.start else p77

        return (math.clamp(p76 - p75.start, 0, (math.max(0, v133))))
    end,
    spliceNativeWindow = function(p78, p79, p80) -- line: 465
        return string.sub(p78, 1, p79.start) .. p80 .. string.sub(p78, p79["end"] + 1)
    end
}
