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
        local v33 = table.create(#v31)

        for v34, v35 in v31 do
            local _ = v34 - 1

            v33[v34] = string.gsub(v35, "^%s*(.-)%s*$", "%1")
        end

        local function v36(p5) -- line: 133
            return p5 ~= ""
        end

        local t2 = {}
        local n7 = 0

        for v37, v38 in v33 do
            local _ = v37 - 1

            if v38 ~= "" == true then
                n7 += 1
                t2[n7] = v38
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
            local v39 = sliceByOffset(p6, n8, n8 + 1)

            if v39 == "\"" or v39 == "'" then
                local v40 = n8 + 1
                local v41 = false
                local v42

                while true do
                    if v40 < #p6 then
                        local v43 = sliceByOffset(p6, v40, v40 + 1)

                        v40 += 1

                        local v44

                        if v41 then
                            v44 = false
                        elseif v43 == "\\" then
                            v44 = true
                        elseif v43 == v39 then
                            v42 = v40
                            break
                        else
                            v44 = v41
                        end

                        v41 = v44
                        continue
                    end

                    v42 = v40
                    break
                end

                local v45 = sliceByOffset(p6, n8, v42)

                n8 = v42
                table.insert(t3, v45)
            else
                local v46, v47, v48

                if v39 == "`" then
                    local v49 = string.find(p6, "`", n8 + 2, true)

                    if v49 ~= nil then
                        v46 = v49 - 1
                        v47 = p7[sliceByOffset(p6, n8 + 1, v46)]

                        if v47 == nil then
                            v47 = sliceByOffset(p6, n8, v46 + 1)
                        end

                        v48 = false
                    else
                        v48 = true
                    end
                else
                    v48 = true
                end

                if v48 then
                    if string.match(v39, "^[%a_]$") ~= nil then
                        local v50 = n8 + 1

                        while v50 < #p6 and string.match(sliceByOffset(p6, v50, v50 + 1), "^[%w_]$") ~= nil do
                            v50 += 1
                        end

                        local v51 = sliceByOffset(p6, n8, v50)

                        n8 = v50

                        local v52 = p7[v51]

                        if v52 ~= nil then
                            v51 = v52
                        end

                        table.insert(t3, v51)
                    else
                        table.insert(t3, v39)
                        n8 += 1
                    end
                else
                    table.insert(t3, v47)
                    n8 = v46 + 1
                end
            end
        end

        return table.concat(t3, "")
    end,
    getScriptInlineAsAnnotation = function(p8) -- line: 214
        -- upvalues: sliceByOffset (copy)
        local n9 = 0
        local v53

        while n9 < #p8 do
            local v54 = string.find(p8, "--[", n9 + 1, true)

            if v54 == nil then
                break
            end

            local v55 = v54 - 1
            local v56 = v55 + 3
            local n10 = 0

            while sliceByOffset(p8, v56, v56 + 1) == "=" do
                n10 += 1
                v56 += 1
            end

            local v57, v58

            if sliceByOffset(p8, v56, v56 + 1) == "[" then
                local v59 = v56 + 1
                local v60 = "]" .. string.rep("=", n10) .. "]"
                local v61 = string.find(p8, v60, v59 + 1, true)

                if v61 ~= nil then
                    local v62 = v61 - 1
                    local v63 = sliceByOffset(p8, v59, v62)
                    local v64 = string.gsub(v63, "^%s*(.-)%s*$", "%1")
                    local v65 = string.match(v64, "^@as%s+(.+)$")

                    if v65 == nil or string.gsub(v65, "^%s*(.-)%s*$", "%1") == "" then
                        v58 = v53
                    else
                        v58 = {
                            typeName = string.gsub(v65, "^%s*(.-)%s*$", "%1"),
                            startOffset = v55,
                            endOffset = v62 + #v60
                        }
                    end

                    v57 = v62 + #v60
                else
                    break
                end
            else
                v58 = v53
                v57 = v55 + 3
            end

            n9 = v57
            v53 = v58
        end

        return v53
    end
}
