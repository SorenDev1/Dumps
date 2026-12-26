-- https://lua.expert

local sliceByOffset = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, script.Parent, "script-document").sliceByOffset

local function v1(p1) -- line: 4
    local v2 = p1 ~= nil and (p1 >= 48 and p1 <= 57 or p1 >= 65 and p1 <= 90 or p1 >= 97 and p1 <= 122 or p1 == 95)

    return v2
end

local function v3(p2, p3) -- line: 7
    return if not (p3 < 0) and not (#p2 <= p3) then string.byte(p2, p3 + 1) else nil
end

local function v5(p4, p5) -- line: 13
    local v6 = p5.startOffset - 1
    local v7 = if not (v6 < 0) and not (#p4 <= v6) then string.byte(p4, v6 + 1) else nil
    local v9 = v7 ~= nil and (v7 >= 48 and v7 <= 57 or v7 >= 65 and v7 <= 90 or v7 >= 97 and v7 <= 122 or v7 == 95)
    local v10 = not v9

    if not v10 then
        return v10
    end

    local endOffset = p5.endOffset
    local v11 = if not (endOffset < 0) and not (#p4 <= endOffset) then string.byte(p4, endOffset + 1) else nil
    local v13 = v11 ~= nil and (v11 >= 48 and v11 <= 57 or v11 >= 65 and v11 <= 90 or v11 >= 97 and v11 <= 122 or v11 == 95)

    return not v13
end

local function findLiteralMatches(p6, p7, p8) -- line: 17
    local v14 = if p8 == nil then {} else p8
    local t1 = {}

    if #p7 ~= 0 then
        local v15 = if v14.matchCase then p6 else string.lower(p6)
        local v16 = if v14.matchCase then p7 else string.lower(p7)
        local _math = math
        local _math2 = math
        local startOffset = v14.startOffset

        if startOffset == nil then
            startOffset = 0
        end

        local v17 = _math2.floor(startOffset)
        local v18 = #p6
        local v19 = _math.clamp(v17, 0, v18)
        local _math3 = math
        local _math4 = math
        local endOffset = v14.endOffset

        if endOffset == nil then
            endOffset = #p6
        end

        local v20 = _math4.floor(endOffset)
        local v21 = #p6
        local v22 = _math3.clamp(v20, v19, v21)
        local v23 = v19 + 1

        while v23 <= v22 do
            local v24, v25 = string.find(v15, v16, v23, true)
            local v26 = false
            local v27 = false
            local v28 = false
            local v29 = false
            local v30 = false
            local v31 = false
            local v32 = false

            if v24 ~= nil then
                v26 = true
            else
                v32 = true
            end

            if v26 then
                if v25 ~= nil then
                    v27 = true
                else
                    v32 = true
                end
            end

            v26 = false

            if v27 then
                if v22 < v25 then
                    v32 = true
                else
                    v26 = true
                end
            end

            v27 = false

            local t2

            if v26 then
                t2 = {
                    startOffset = v24 - 1,
                    endOffset = v25
                }

                if v14.wholeWord then
                    v27 = true
                else
                    v28 = true
                end
            end

            v26 = false

            local v33

            if v27 then
                v33 = t2.startOffset - 1

                if v33 < 0 then
                    v29 = true
                else
                    v26 = true
                end
            end

            v27 = false

            if v26 then
                if #p6 <= v33 then
                    v29 = true
                else
                    v27 = true
                end
            end

            v26 = false

            local v34

            if v27 then
                v34 = string.byte(p6, v33 + 1)
                v26 = true
            end

            v27 = false

            if v29 then
                v34 = nil
                v26 = true
            end

            v29 = false

            local v36

            if v26 then
                if v34 ~= nil then
                    v27 = true
                else
                    v36 = false
                    v29 = true
                end
            end

            v26 = false

            if v27 then
                if v34 >= 48 then
                    v26 = true
                else
                    v30 = true
                end
            end

            v27 = false

            if v26 then
                if v34 <= 57 then
                    v36 = true
                    v29 = true
                else
                    v30 = true
                end
            end

            v26 = false

            if v30 then
                if v34 >= 65 then
                    v26 = true
                else
                    v27 = true
                end
            end

            v30 = false

            if v26 then
                if v34 <= 90 then
                    v36 = true
                    v29 = true
                else
                    v27 = true
                end
            end

            v26 = false

            if v27 then
                if v34 >= 97 then
                    v26 = true
                else
                    v30 = true
                end
            end

            v27 = false

            if v26 then
                if v34 <= 122 then
                    v36 = true
                    v29 = true
                else
                    v30 = true
                end
            end

            v26 = false

            if v30 then
                if v34 == 95 then
                    v27 = true
                else
                    v26 = true
                end
            end

            v30 = false

            if v26 then
                v36 = false
                v29 = true
            end

            v26 = false

            if v27 then
                v36 = true
                v29 = true
            end

            v27 = false

            local v37

            if v29 then
                local v38 = not v36

                if v38 then
                    v27 = true
                else
                    v37 = v38
                    v26 = true
                end
            end

            v29 = false

            local endOffset

            if v27 then
                endOffset = t2.endOffset

                if endOffset < 0 then
                    v30 = true
                else
                    v29 = true
                end
            end

            v27 = false

            if v29 then
                if #p6 <= endOffset then
                    v30 = true
                else
                    v27 = true
                end
            end

            v29 = false

            local v39

            if v27 then
                v39 = string.byte(p6, endOffset + 1)
                v29 = true
            end

            v27 = false

            if v30 then
                v39 = nil
                v29 = true
            end

            v30 = false

            local v41

            if v29 then
                if v39 ~= nil then
                    v27 = true
                else
                    v41 = false
                    v30 = true
                end
            end

            v29 = false

            if v27 then
                if v39 >= 48 then
                    v29 = true
                else
                    v31 = true
                end
            end

            v27 = false

            if v29 then
                if v39 <= 57 then
                    v41 = true
                    v30 = true
                else
                    v31 = true
                end
            end

            v29 = false

            if v31 then
                if v39 >= 65 then
                    v29 = true
                else
                    v27 = true
                end
            end

            v31 = false

            if v29 then
                if v39 <= 90 then
                    v41 = true
                    v30 = true
                else
                    v27 = true
                end
            end

            v29 = false

            if v27 then
                if v39 >= 97 then
                    v29 = true
                else
                    v31 = true
                end
            end

            v27 = false

            if v29 then
                if v39 <= 122 then
                    v41 = true
                    v30 = true
                else
                    v31 = true
                end
            end

            v29 = false

            if v31 then
                if v39 == 95 then
                    v27 = true
                else
                    v29 = true
                end
            end

            if v29 then
                v41 = false
                v30 = true
            end

            if v27 then
                v41 = true
                v30 = true
            end

            if v30 then
                v37 = not v41
                v26 = true
            end

            if v26 then
                if v37 then
                    v28 = true
                else
                    v32 = false
                end
            end

            if v28 then
                v32 = false
                table.insert(t1, t2)
            end

            if v32 then
                break
            end

            v23 = v25 + 1
        end
    end

    return t1
end

local function replaceMatch(p9, p10, p11) -- line: 58
    -- upvalues: sliceByOffset (copy)
    local v44 = math.clamp(math.floor(p10.startOffset), 0, #p9)
    local v47 = math.clamp(math.floor(p10.endOffset), v44, #p9)
    local v48 = v44 + #p11

    return {
        replacementCount = 1,
        source = sliceByOffset(p9, 0, v44) .. p11 .. sliceByOffset(p9, v47),
        selection = {
            startOffset = v44,
            endOffset = v48
        }
    }
end

return {
    findLiteralMatches = findLiteralMatches,
    replaceMatch = replaceMatch,
    replaceAllLiteral = function(p12, p13, p14, p15) -- replaceAllLiteral | line: 71
        -- upvalues: sliceByOffset (copy), findLiteralMatches (copy)
        local v50 = findLiteralMatches(p12, p13, if p15 == nil then {} else p15)

        if #v50 == 0 then
            return {
                replacementCount = 0,
                source = p12
            }
        end

        local t3 = {}
        local n1 = 0

        for _, v51 in v50 do
            table.insert(t3, (sliceByOffset(p12, n1, v51.startOffset)))
            table.insert(t3, p14)
            n1 = v51.endOffset
        end

        table.insert(t3, (sliceByOffset(p12, n1)))

        return {
            source = table.concat(t3, ""),
            replacementCount = #v50
        }
    end
}
