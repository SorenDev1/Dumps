-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, script.Parent, "script-document")
local ScriptDocument, sliceByOffset = v1.ScriptDocument, v1.sliceByOffset
local t1 = {
    ["`"] = true,
    ["~"] = true,
    ["!"] = true,
    ["@"] = true,
    ["#"] = true,
    ["$"] = true,
    ["%"] = true,
    ["^"] = true,
    ["&"] = true,
    ["*"] = true,
    ["("] = true,
    [")"] = true,
    ["-"] = true,
    ["="] = true,
    ["+"] = true,
    ["["] = true,
    ["{"] = true,
    ["]"] = true,
    ["}"] = true,
    ["\\"] = true,
    ["|"] = true,
    [";"] = true,
    [":"] = true,
    ["'"] = true,
    ["\""] = true,
    [","] = true,
    ["."] = true,
    ["<"] = true,
    [">"] = true,
    ["/"] = true,
    ["?"] = true
}

local function classifyCharacter(p1) -- line: 39
    -- upvalues: t1 (copy)
    if p1 == " " or p1 == "\t" then
        return "whitespace"
    end

    if t1[p1] == nil then
        return "regular"
    end

    return "separator"
end

local function getLineCharacters(p2, p3) -- line: 46
    -- upvalues: sliceByOffset (copy), t1 (copy)
    local source = p2.source
    local v2 = p2:getLineStartOffset(p3)
    local v3 = p2:getLineEndOffset(p3)
    local v4 = sliceByOffset(source, v2, v3)
    local t2 = {}

    local function v5() -- line: 52
        -- upvalues: source (copy), v2 (copy), v4 (copy), t2 (copy), sliceByOffset (copy), t1 (copy)
        for v6, v7 in utf8.graphemes(v4) do
            local v8 = v2 + v6 - 1
            local v9 = v2 + v7
            local t3 = {
                startOffset = v8,
                endOffset = v9
            }
            local v10 = sliceByOffset(source, v8, v9)

            t3.kind = if v10 == " " or v10 == "\t" then "whitespace" elseif t1[v10] == nil then "regular" else "separator"
            table.insert(t2, t3)
        end
    end

    if not pcall(v5) then
        table.clear(t2)

        local v11 = v2
        local v12 = false

        while true do
            if v12 then
                v11 += 1
            else
                v12 = true
            end

            if not (v11 < v3) then
                break
            end

            local v13 = v11 + 1
            local t4 = {
                startOffset = v11,
                endOffset = v13
            }
            local v14 = sliceByOffset(source, v11, v13)

            t4.kind = if v14 == " " or v14 == "\t" then "whitespace" elseif t1[v14] == nil then "regular" else "separator"
            table.insert(t2, t4)
        end
    end

    return t2
end

local function moveLeftWithinLine(p4, p5) -- line: 91
    local v15 = #p4 - 1

    while v15 >= 0 and p5 <= p4[v15 + 1].startOffset do
        v15 -= 1
    end

    if v15 < 0 then
        return nil
    end

    while v15 >= 0 and p4[v15 + 1].kind == "whitespace" do
        v15 -= 1
    end

    if v15 < 0 then
        return p4[1].startOffset
    end

    local kind = p4[v15 + 1].kind
    local v16 = v15

    while v16 > 0 and p4[v16 - 1 + 1].kind == kind do
        v16 -= 1
    end

    local v17, v18

    if kind == "separator" and v16 == v15 then
        if v15 + 1 >= #p4 then
            v18 = false
        elseif p4[v15 + 1 + 1].kind == "separator" then
            v17 = v16
            v18 = true
        else
            v18 = false
        end
    else
        v17 = v16
        v18 = true
    end

    if not v18 then
        if v16 > 0 and p4[v16 - 1 + 1].kind == "regular" then
            v17 = v16 - 1

            local kind = p4[v17 + 1].kind

            while v17 > 0 and p4[v17 - 1 + 1].kind == kind do
                v17 -= 1
            end
        else
            v17 = v16
        end
    end

    return p4[v17 + 1].startOffset
end

local function moveRightWithinLine(p6, p7) -- line: 120
    local n1 = 0

    while n1 < #p6 and p6[n1 + 1].endOffset <= p7 do
        n1 += 1
    end

    if #p6 <= n1 then
        return nil
    end

    while n1 < #p6 and p6[n1 + 1].kind == "whitespace" do
        n1 += 1
    end

    if #p6 <= n1 then
        return p6[#p6 - 1 + 1].endOffset
    end

    local kind = p6[n1 + 1].kind
    local v19 = n1

    while v19 + 1 < #p6 and p6[v19 + 1 + 1].kind == kind do
        v19 += 1
    end

    local v20, v21

    if kind == "separator" and v19 == n1 then
        if n1 == 0 then
            v21 = false
        elseif p6[n1 - 1 + 1].kind == "separator" then
            v20 = v19
            v21 = true
        else
            v21 = false
        end
    else
        v20 = v19
        v21 = true
    end

    if not v21 then
        if v19 + 1 < #p6 and p6[v19 + 1 + 1].kind == "regular" then
            v20 = v19 + 1

            while v20 + 1 < #p6 and p6[v20 + 1 + 1].kind == "regular" do
                v20 += 1
            end
        else
            v20 = v19
        end
    end

    return p6[v20 + 1].endOffset
end

return {
    getScriptWordNavigationOffset = function(p8, p9, p10) -- getScriptWordNavigationOffset | line: 149
        -- upvalues: ScriptDocument (copy), getLineCharacters (copy), moveLeftWithinLine (copy), moveRightWithinLine (copy)
        local v22 = if type(p8) == "string" then ScriptDocument.new(p8) else p8
        local v23 = v22:clampOffset(p9)
        local line = v22:offsetToPosition(v23).line
        local v24 = v22:getLineStartOffset(line)
        local v25 = v22:getLineEndOffset(line)

        if p10 ~= "left" or not (v23 <= v24) then
            if p10 ~= "right" or not (v25 <= v23) then
                local v26 = getLineCharacters(v22, line)

                if #v26 == 0 then
                    return v24
                end

                if p10 == "left" then
                    local v27 = moveLeftWithinLine(v26, v23)

                    if v27 ~= nil then
                        v24 = v27
                    end

                    return v24
                end

                local v28 = moveRightWithinLine(v26, v23)

                if v28 ~= nil then
                    v25 = v28
                end

                return v25
            end

            if line == v22:getLineCount() then
                return #v22.source
            end

            local v29 = line + 1
            local v30 = v22:getLineStartOffset(v29)
            local v31 = v22:getLineEndOffset(v29)

            if v30 == v31 then
                return v30
            end

            local v32 = moveRightWithinLine(getLineCharacters(v22, v29), v30)

            if v32 ~= nil then
                v31 = v32
            end

            return v31
        end

        if line == 1 then
            return 0
        end

        local v33 = line - 1
        local v34 = v22:getLineStartOffset(v33)
        local v35 = v22:getLineEndOffset(v33)

        if v34 == v35 then
            return v34
        end

        local v36 = moveLeftWithinLine(getLineCharacters(v22, v33), v35)

        if v36 ~= nil then
            v34 = v36
        end

        return v34
    end
}
