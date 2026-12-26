-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")

return {
    scriptSignature = function(p1, p2, p3, p4) -- line: 4
        local v2 = p4 ~= nil and p4

        return {
            parameterCount = #p1,
            variadic = v2,
            parameters = p1,
            returnType = p2,
            description = p3
        }
    end,
    qualifySignatures = function(p5, p6) -- line: 16
        -- upvalues: v1 (copy)
        local t1 = {}

        for _, v3 in v1.entries(p6) do
            local v4 = v3[1]
            local v5 = v3[2]

            if v5 ~= nil then
                t1[p5 .. "." .. v4] = v5
            end
        end

        return t1
    end,
    mergeLanguageMembers = function(...) -- line: 27
        -- upvalues: v1 (copy)
        local t2 = { ... }
        local t3 = {}

        for _, v6 in t2 do
            for _, v7 in v1.entries(v6) do
                local v8 = v7[1]
                local v9 = v7[2]

                if v9 ~= nil then
                    local v10 = t3[v8] or {}
                    local t4 = {}

                    local function v11(p7) -- line: 39
                        return p7.name
                    end

                    local v13 = table.create(#v10)

                    for v14, v15 in v10 do
                        local _ = v14 - 1

                        v13[v14] = v15.name
                    end

                    for _, v16 in v13 do
                        t4[v16] = true
                    end

                    for _, v17 in v9 do
                        if t4[v17.name] == nil then
                            table.insert(v10, v17)
                            t4[v17.name] = true
                        end
                    end

                    t3[v8] = v10
                end
            end
        end

        return t3
    end,
    getMethodMembers = function(p8) -- line: 66
        -- upvalues: v1 (copy)
        local t5 = {}

        for _, v18 in v1.entries(p8) do
            local v19 = v18[1]
            local v20 = v18[2]

            if v20 ~= nil then
                local v21 = string.split(v19, ".")
                local v22 = v21[1]
                local v23 = v21[2]
                local v24 = v21[3]

                if v22 ~= nil and v23 ~= nil and v24 == nil then
                    local v25 = t5[v22] or {}

                    table.insert(v25, {
                        kind = "Method",
                        name = v23,
                        type = v20.returnType,
                        description = v20.description
                    })
                    t5[v22] = v25
                end
            end
        end

        return t5
    end,
    getFunctionLibraries = function(p9, p10) -- line: 93
        -- upvalues: v1 (copy)
        local t7 = {}

        for _, v26 in p9 do
            t7[v26] = true
        end

        local t8 = {}

        for _, v27 in v1.entries(p10) do
            local v28 = v27[1]

            if v27[2] ~= nil then
                local v29 = string.split(v28, ".")
                local v30 = v29[1]
                local v31 = v29[2]
                local v32 = v29[3]

                if v30 ~= nil and v31 ~= nil and v32 == nil and t7[v30] ~= nil then
                    local v33 = t8[v30] or {}

                    table.insert(v33, v31)
                    t8[v30] = v33
                end
            end
        end

        return t8
    end,
    enumFields = function(p11, p12) -- line: 119
        -- upvalues: v1 (copy)
        local t9 = {}

        for _, v34 in v1.entries(p11) do
            local v35 = v34[1]
            local v36 = v34[2]

            table.insert(t9, {
                kind = "Field",
                name = v35,
                type = p12,
                enumValue = if type(v36) ~= "string" and type(v36) ~= "number" and type(v36) ~= "boolean" then nil else v36
            })
        end

        return t9
    end,
    robloxEnumFields = function(p13, p14) -- line: 134
        local EnumItems = p13:GetEnumItems()
        local v38 = table.create(#EnumItems)

        for v39, v40 in EnumItems do
            local _ = v39 - 1

            v38[v39] = {
                kind = "Field",
                name = v40.Name,
                type = p14
            }
        end

        return v38
    end
}
