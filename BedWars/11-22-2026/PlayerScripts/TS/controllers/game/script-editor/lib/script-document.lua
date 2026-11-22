-- https://lua.expert

local sliceByOffset

local function v1(p1, p2, p3, p4) -- line: 3
    -- upvalues: sliceByOffset (ref)
    local v2 = p2
    local v3 = p3
    local v4 = p4
    local v5 = p2

    if p2 == nil then
        v2 = 0
        v5 = 0
    end

    local v6 = p3

    if p3 == nil then
        v6 = #p1
        v3 = v6
    end

    if p4 == nil then
        v4 = true
    end

    local t1 = {
        v5
    }
    local t2 = {}
    local n1 = 0
    local v7 = sliceByOffset(p1, v5, v6)

    local function v8() -- line: 22
        -- upvalues: v2 (ref), v3 (ref), v4 (ref), t1 (copy), t2 (copy), n1 (ref), v7 (copy)
        for v9, v10 in utf8.codes(v7) do
            local v11 = v2 + v9

            if v10 == 10 then
                table.insert(t2, n1)
                n1 = 0

                if v11 < v3 or v4 then
                    table.insert(t1, v11)
                end
            else
                n1 += v10 == 9 and 4 or 1
            end
        end
    end

    if not pcall(v8) then
        table.clear(t1)
        table.insert(t1, v2)
        table.clear(t2)
        n1 = 0

        local v15 = v2
        local v16 = false

        while true do
            if v16 then
                v15 += 1
            else
                v16 = true
            end

            if not (v15 < v3) then
                break
            end

            local v18 = string.byte(p1, v15 + 1)

            if v18 == 10 then
                table.insert(t2, n1)
                n1 = 0

                local v20 = v15 + 1

                if v20 < v3 or v4 then
                    table.insert(t1, v20)
                end
            else
                local v21 = if v18 == 9 then 4 else 1
                local v22 = n1

                n1 = v22 + v21
            end
        end
    end

    if #t2 < #t1 then
        table.insert(t2, n1)
        n1 = 0
    end

    return {
        lineStarts = t1,
        lineCharacterCounts = t2
    }
end

local function v24(p5, p6, p7) -- line: 74
    local n2 = 0
    local n3 = 0
    local n4 = 0
    local v26 = false
    local v25

    for _, v27 in p7 do
        if v27.kind == "retain" then
            if v25 ~= nil and v27.count > 0 then
                v26 = true
            end

            n2 += v27.count
            n3 += v27.count
        else
            if v26 then
                return nil
            end

            if v25 == nil then
                n4 = n2
                v25 = n2
            end

            if v27.kind == "delete" then
                n2 += v27.count
                n4 = n2
            else
                n3 += #v27.text
            end
        end
    end

    return if v25 ~= nil and n2 == p5 and n3 == p6 then {
        previousStartOffset = v25,
        previousEndOffset = n4
    } else nil
end

local function normalizeScriptLineEndings(p8) -- line: 112
    if string.find(p8, "\r", 1, true) == nil then
        return p8
    end

    local v28 = string.gsub(p8, "\r\n", "\n")

    return (string.gsub(v28, "\r", "\n"))
end

local function normalizeScriptLineEndingOffset(p9, p10) -- line: 120
    -- upvalues: sliceByOffset (ref)
    local v29 = sliceByOffset(p9, 0, p10)

    if string.find(v29, "\r", 1, true) ~= nil then
        local v30 = string.gsub(v29, "\r\n", "\n")

        v29 = string.gsub(v30, "\r", "\n")
    end

    return #v29
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 131
        return "ScriptDocument"
    end
})

self.__index = self

function self.new(...) -- line: 136
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p11, p12, p13) -- line: 140
    -- upvalues: v1 (copy)
    local v33 = if p13 == nil then v1(p12) else p13

    p11.source = p12

    local lineStarts, lineCharacterCounts, maxLineCharacterCount = v33.lineStarts, v33.lineCharacterCounts, v33.maxLineCharacterCount

    if maxLineCharacterCount == nil then
        maxLineCharacterCount = 0
    end

    local widestLineIndex = v33.widestLineIndex

    if widestLineIndex == nil then
        widestLineIndex = 0
    end

    local maxLineCharacterCount2, widestLineIndex2

    if v33.maxLineCharacterCount == nil or v33.widestLineIndex == nil then
        local n5 = 0
        local v34 = false

        while true do
            if v34 then
                n5 += 1
            else
                v34 = true
            end

            if not (n5 < #lineCharacterCounts) then
                maxLineCharacterCount2 = maxLineCharacterCount
                widestLineIndex2 = widestLineIndex
                break
            end

            local v35 = lineCharacterCounts[n5 + 1]

            if maxLineCharacterCount < v35 then
                widestLineIndex = n5
            else
                v35 = maxLineCharacterCount
            end

            maxLineCharacterCount = v35
        end
    else
        widestLineIndex2 = widestLineIndex
        maxLineCharacterCount2 = maxLineCharacterCount
    end

    p11.lineStarts = lineStarts
    p11.lineCharacterCounts = lineCharacterCounts
    p11.maxLineCharacterCount = maxLineCharacterCount2
    p11.widestLineIndex = widestLineIndex2

    local v36 = lineStarts[widestLineIndex2 + 1]

    p11.widestLineStartOffset = if v36 == nil then 0 else v36

    if lineStarts[widestLineIndex2 + 1 + 1] ~= nil then
        p11.widestLineEndOffset = lineStarts[widestLineIndex2 + 1 + 1] - 1
    else
        p11.widestLineEndOffset = #p12
    end
end

function self.withTextOperation(p14, p15, p16) -- line: 190
    -- upvalues: v1 (copy), v24 (copy), self (copy)
    local v37 = v24(#p14.source, #p15, p16)

    if v37 == nil then
        return self.new(p15)
    end

    local v38 = p14:offsetToPosition(v37.previousStartOffset).line - 1
    local v39 = p14:offsetToPosition(v37.previousEndOffset).line - 1 + 1
    local v40 = p14.lineStarts[v38 + 1]
    local v41 = p14.lineStarts[v39 + 1]

    if v41 == nil then
        v41 = #p14.source
    end

    local v42 = v41 + #p15 - #p14.source

    if v42 < v40 or #p15 < v42 then
        return self.new(p15)
    end

    local v44 = v1(p15, v40, v42, #p14.lineStarts <= v39)
    local lineStarts = p14.lineStarts
    local t6 = {}
    local n6 = 0

    for v45, v46 in lineStarts do
        if v45 - 1 < v38 == true then
            n6 += 1
            t6[n6] = v46
        end
    end

    for _, v47 in v44.lineStarts do
        table.insert(t6, v47)
    end

    local v48 = #p15 - #p14.source
    local v49 = false
    local v50 = v39

    while true do
        if v49 then
            v50 += 1
        else
            v49 = true
        end

        if v50 < #p14.lineStarts then
            table.insert(t6, p14.lineStarts[v50 + 1] + v48)
            continue
        end

        break
    end

    local lineCharacterCounts = p14.lineCharacterCounts
    local t7 = {}
    local n7 = 0

    for v52, v53 in lineCharacterCounts do
        if v52 - 1 < v38 == true then
            n7 += 1
            t7[n7] = v53
        end
    end

    for _, v54 in v44.lineCharacterCounts do
        table.insert(t7, v54)
    end

    local v55 = false
    local v56 = v39

    while true do
        if v55 then
            v56 += 1
        else
            v55 = true
        end

        if v56 < #p14.lineCharacterCounts then
            table.insert(t7, p14.lineCharacterCounts[v56 + 1])
            continue
        end

        break
    end

    local maxLineCharacterCount, v58

    if p14.widestLineIndex < v38 or v39 <= p14.widestLineIndex then
        local maxLineCharacterCount2 = p14.maxLineCharacterCount
        local v59 = if p14.widestLineIndex < v38 then p14.widestLineIndex else v38 + #v44.lineCharacterCounts + (p14.widestLineIndex - v39)
        local n8 = 0
        local v60 = false

        while true do
            if v60 then
                n8 += 1
            else
                v60 = true
            end

            if not (n8 < #v44.lineCharacterCounts) then
                maxLineCharacterCount = maxLineCharacterCount2
                v58 = v59
                break
            end

            local v61 = v44.lineCharacterCounts[n8 + 1]
            local v62 = v38 + n8

            if not (maxLineCharacterCount2 < v61) and (v61 ~= maxLineCharacterCount2 or not (v62 < v59)) then
                v62 = v59
                v61 = maxLineCharacterCount2
            end

            v59 = v62
            maxLineCharacterCount2 = v61
        end
    end

    return self.new(p15, {
        lineStarts = t6,
        lineCharacterCounts = t7,
        maxLineCharacterCount = maxLineCharacterCount,
        widestLineIndex = v58
    })
end

function self.getLineCount(p17) -- line: 312
    return #p17.lineStarts
end

function self.clampOffset(p18, p19) -- line: 315
    return (math.clamp(math.floor(p19), 0, #p18.source))
end

function self.offsetToPosition(p20, p21) -- line: 318
    local v65 = p20:clampOffset(p21)
    local v66 = 0
    local v67 = #p20.lineStarts - 1

    while v66 < v67 do
        local v69 = math.ceil((v66 + v67) / 2)

        if p20.lineStarts[v69 + 1] <= v65 then
            v66 = v69
        else
            v67 = v69 - 1
        end
    end

    return {
        line = v66 + 1,
        column = v65 - p20.lineStarts[v66 + 1] + 1
    }
end

function self.positionToOffset(p22, p23, p24) -- line: 335
    local v70 = if p24 == nil then 1 else p24
    local v72 = math.clamp(math.floor(p23), 1, p22:getLineCount()) - 1
    local v73 = p22.lineStarts[v72 + 1]
    local v74 = p22:getLineEndOffset(v72 + 1)

    return (math.clamp(v73 + math.max(1, (math.floor(v70))) - 1, v73, v74))
end

function self.getLineStartOffset(p25, p26) -- line: 344
    local v78 = math.clamp(math.floor(p26), 1, p25:getLineCount()) - 1

    return p25.lineStarts[v78 + 1]
end

function self.getLineEndOffset(p27, p28) -- line: 348
    local v80 = math.clamp(math.floor(p28), 1, p27:getLineCount()) - 1
    local v81 = p27.lineStarts[v80 + 1 + 1]

    if v81 == nil then
        return #p27.source
    end

    return v81 - 1
end

function self.getLine(p29, p30) -- line: 353
    -- upvalues: sliceByOffset (ref)
    local v82 = p29:getLineStartOffset(p30)
    local v83 = p29:getLineEndOffset(p30)

    return sliceByOffset(p29.source, v82, v83)
end

function sliceByOffset(p31, p32, p33) -- line: 360
    local v84 = if p33 == nil then #p31 else p33
    local v87 = math.clamp(math.floor(p32), 0, #p31)
    local v90 = math.clamp(math.floor(v84), v87, #p31)

    if v87 == v90 then
        return ""
    end

    return (string.sub(p31, v87 + 1, v90))
end

local function getVisibleLineRange(p34, p35, p36, p37, p38) -- line: 372
    local v92 = if p38 == nil then 1 else p38
    local v94 = math.max(1, (math.floor(p34)))
    local v95 = math.max(1, p37)
    local v96 = math.max(0, p36)
    local v98 = math.floor(math.max(0, p35) / v95) + 1
    local v101 = math.max(1, (math.ceil(v96 / v95)))
    local v103 = math.ceil(v101 * math.max(0, v92))

    return {
        firstLine = math.clamp(v98 - v103, 1, v94),
        lastLine = math.clamp(v98 + v101 - 1 + v103, 1, v94)
    }
end

return {
    normalizeScriptLineEndings = normalizeScriptLineEndings,
    normalizeScriptLineEndingOffset = normalizeScriptLineEndingOffset,
    sliceByOffset = sliceByOffset,
    getVisibleLineRange = getVisibleLineRange,
    ScriptDocument = self
}
