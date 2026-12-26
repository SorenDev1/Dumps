-- https://lua.expert

local t1 = {
    ["("] = true,
    ["["] = true,
    ["{"] = true
}
local t2 = {
    [")"] = "(",
    ["]"] = "[",
    ["}"] = "{"
}

local function v1(p1, p2) -- line: 13
    return if not (p2 < 0) and not (#p1 <= p2) then string.sub(p1, p2 + 1, p2 + 1) else nil
end

local function v4(p3, p4) -- line: 19
    -- upvalues: t1 (copy), t2 (copy)
    local v7 = math.clamp(math.floor(p4), 0, #p3)
    local v8 = if not (v7 < 0) and not (#p3 <= v7) then string.sub(p3, v7 + 1, v7 + 1) else nil

    if v8 ~= nil and (t1[v8] ~= nil or t2[v8] ~= nil) then
        return v7
    end

    local v11 = v7 - 1
    local v12 = if not (v11 < 0) and not (#p3 <= v11) then string.sub(p3, v11 + 1, v11 + 1) else nil

    return if v12 ~= nil and (t1[v12] ~= nil or t2[v12] ~= nil) then v7 - 1 else nil
end

local function v15(p5) -- line: 31
    if p5.type == "string" then
        return false
    end

    return p5.type ~= "comment"
end

local function v16(p6, p7) -- line: 34
    -- upvalues: t1 (copy), t2 (copy)
    local t3 = {}
    local t4 = {}

    for _, v17 in p6 do
        if p7 and not p7() then
            return nil
        end

        if v17.type ~= "string" and v17.type ~= "comment" then
            local n1 = 0
            local v18 = false

            while true do
                if v18 then
                    n1 += 1
                else
                    v18 = true
                end

                if n1 < #v17.text then
                    if p7 and n1 % 128 == 0 and not p7() then
                        return nil
                    end

                    local v21 = string.sub(v17.text, n1 + 1, n1 + 1)
                    local v22 = v17.startOffset + n1

                    if t1[v21] ~= nil then
                        table.insert(t3, {
                            character = v21,
                            offset = v22
                        })
                    else
                        local v23 = t2[v21]

                        if v23 ~= nil then
                            local v24 = t3[#t3 - 1 + 1]

                            if v24 ~= nil and v24.character == v23 then
                                t3[#t3] = nil
                                t4[v24.offset] = v22
                                t4[v22] = v24.offset
                            end
                        end
                    end

                    continue
                end

                break
            end
        end
    end

    return t4
end

return {
    buildBracketPairIndexFrameBudgeted = function(p8, p9, p10) -- buildBracketPairIndexFrameBudgeted | line: 88
        -- upvalues: v16 (copy)
        local v25 = p10

        if p10 == nil then
            v25 = 0.008333333333333333
        end

        local elapsed = os.clock()

        return (v16(p8, function() -- line: 93
            -- upvalues: v25 (ref), p9 (copy), elapsed (ref)
            if p9() then
                return false
            end

            if os.clock() - elapsed < v25 then
                return true
            end

            task.wait()
            elapsed = os.clock()

            return not p9()
        end))
    end,
    findBracketPairInIndex = function(p11, p12, p13) -- findBracketPairInIndex | line: 107
        -- upvalues: v4 (copy)
        local v27 = v4(p11, p12)

        if v27 == nil then
            return nil
        end

        local v28 = p13[v27]

        return if v28 ~= nil then {
            openOffset = math.min(v27, v28),
            closeOffset = math.max(v27, v28),
            activeOffset = v27
        } else nil
    end
}
