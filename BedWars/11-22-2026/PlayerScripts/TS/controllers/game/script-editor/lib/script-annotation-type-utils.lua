-- https://lua.expert

local sliceByOffset = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, script.Parent, "script-document").sliceByOffset

local function v1(p1) -- line: 4
    return (string.gsub(p1, "^%s*(.-)%s*$", "%1"))
end

local function v2(p2, p3) -- line: 8
    -- upvalues: sliceByOffset (copy)
    local t1 = {}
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
                table.insert(t1, (sliceByOffset(p2, n1, n6)))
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

    table.insert(t1, (sliceByOffset(p2, n1)))

    return t1
end

return {
    splitScriptAnnotationTypeTopLevel = v2,
    parseScriptAnnotationTypeApplication = function(p4) -- line: 72
        -- upvalues: sliceByOffset (copy), v2 (copy)
        local v19 = string.gsub(p4, "^%s*(.-)%s*$", "%1")
        local v20 = string.find(v19, "<", 1, true)

        if v20 == nil or string.sub(v19, -1) ~= ">" then
            return nil
        end

        local v22 = string.sub(v19, 1, v20 - 1)
        local v23 = string.gsub(v22, "^%s*(.-)%s*$", "%1")

        if string.match(v23, "^[%a_][%w_%.]*$") == nil then
            return nil
        end

        local v24 = 0
        local v25 = nil
        local v26 = false
        local v27 = v20 - 1
        local v28 = false

        while true do
            if v28 then
                v27 += 1
            else
                v28 = true
            end

            if v27 < #v19 then
                local v29 = sliceByOffset(v19, v27, v27 + 1)

                if v25 ~= nil then
                    if v26 then
                        v26 = false
                    elseif v29 == "\\" then
                        v26 = true
                    elseif v29 == v25 then
                        v25 = nil
                    end
                elseif v29 == "\"" or v29 == "'" or v29 == "`" then
                    v25 = v29
                elseif v29 == "<" then
                    v24 += 1
                elseif v29 == ">" then
                    v24 -= 1

                    if v24 == 0 and v27 ~= #v19 - 1 then
                        return nil
                    end
                end

                continue
            end

            break
        end

        if v24 ~= 0 then
            return nil
        end

        local v31 = v2(sliceByOffset(v19, v20, #v19 - 1), ",")
        local v32 = table.create(#v31)

        for v33, v34 in v31 do
            local _ = v33 - 1

            v32[v33] = string.gsub(v34, "^%s*(.-)%s*$", "%1")
        end

        local function v35(p5) -- line: 133
            return p5 ~= ""
        end

        local t2 = {}
        local n7 = 0

        for v36, v37 in v32 do
            local _ = v36 - 1

            if v37 ~= "" == true then
                n7 += 1
                t2[n7] = v37
            end
        end

        return {
            name = v23,
            arguments = t2
        }
    end,
    substituteScriptAnnotationType = function(p6, p7) -- line: 153
        -- upvalues: sliceByOffset (copy)
        if next(p7) == nil then
            return p6
        end

        local t3 = {}
        local n8 = 0

        while n8 < #p6 do
            local v38 = sliceByOffset(p6, n8, n8 + 1)

            if v38 == "\"" or v38 == "'" then
                local v39 = n8 + 1
                local v40 = false
                local v41

                while true do
                    if v39 < #p6 then
                        local v42 = sliceByOffset(p6, v39, v39 + 1)

                        v39 += 1

                        local v43

                        if v40 then
                            v43 = false
                        elseif v42 == "\\" then
                            v43 = true
                        elseif v42 == v38 then
                            v41 = v39
                            break
                        else
                            v43 = v40
                        end

                        v40 = v43
                        continue
                    end

                    v41 = v39
                    break
                end

                local v44 = sliceByOffset(p6, n8, v41)

                n8 = v41
                table.insert(t3, v44)
            else
                local v45, v46, v47

                if v38 == "`" then
                    local v48 = string.find(p6, "`", n8 + 2, true)

                    if v48 ~= nil then
                        v45 = v48 - 1
                        v46 = p7[sliceByOffset(p6, n8 + 1, v45)]

                        if v46 == nil then
                            v46 = sliceByOffset(p6, n8, v45 + 1)
                        end

                        v47 = false
                    else
                        v47 = true
                    end
                else
                    v47 = true
                end

                if v47 then
                    if string.match(v38, "^[%a_]$") ~= nil then
                        local v49 = n8 + 1

                        while v49 < #p6 and string.match(sliceByOffset(p6, v49, v49 + 1), "^[%w_]$") ~= nil do
                            v49 += 1
                        end

                        local v50 = sliceByOffset(p6, n8, v49)

                        n8 = v49

                        local v51 = p7[v50]

                        if v51 ~= nil then
                            v50 = v51
                        end

                        table.insert(t3, v50)
                    else
                        table.insert(t3, v38)
                        n8 += 1
                    end
                else
                    table.insert(t3, v46)
                    n8 = v45 + 1
                end
            end
        end

        return table.concat(t3, "")
    end,
    getScriptInlineAsAnnotation = function(p8) -- line: 214
        -- upvalues: sliceByOffset (copy)
        local n9 = 0
        local v52

        while n9 < #p8 do
            local v53 = string.find(p8, "--[", n9 + 1, true)

            if v53 == nil then
                break
            end

            local v54 = v53 - 1
            local v55 = v54 + 3
            local n10 = 0

            while sliceByOffset(p8, v55, v55 + 1) == "=" do
                n10 += 1
                v55 += 1
            end

            local v56, v57

            if sliceByOffset(p8, v55, v55 + 1) == "[" then
                local v58 = v55 + 1
                local v59 = "]" .. string.rep("=", n10) .. "]"
                local v60 = string.find(p8, v59, v58 + 1, true)

                if v60 ~= nil then
                    local v61 = v60 - 1
                    local v62 = sliceByOffset(p8, v58, v61)
                    local v63 = string.gsub(v62, "^%s*(.-)%s*$", "%1")
                    local v64 = string.match(v63, "^@as%s+(.+)$")

                    if v64 == nil or string.gsub(v64, "^%s*(.-)%s*$", "%1") == "" then
                        v57 = v52
                    else
                        v57 = {
                            typeName = string.gsub(v64, "^%s*(.-)%s*$", "%1"),
                            startOffset = v54,
                            endOffset = v61 + #v59
                        }
                    end

                    v56 = v61 + #v59
                else
                    break
                end
            else
                v57 = v52
                v56 = v54 + 3
            end

            n9 = v56
            v52 = v57
        end

        return v52
    end
}
