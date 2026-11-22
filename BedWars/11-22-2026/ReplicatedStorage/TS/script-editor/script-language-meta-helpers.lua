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

                    local v12 = table.create(#v10)

                    for v13, v14 in v10 do
                        local _ = v13 - 1

                        v12[v13] = v14.name
                    end

                    for _, v15 in v12 do
                        t4[v15] = true
                    end

                    for _, v16 in v9 do
                        if t4[v16.name] == nil then
                            table.insert(v10, v16)
                            t4[v16.name] = true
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

        for _, v17 in v1.entries(p8) do
            local v18 = v17[1]
            local v19 = v17[2]

            if v19 ~= nil then
                local v20 = string.split(v18, ".")
                local v21 = v20[1]
                local v22 = v20[2]
                local v23 = v20[3]

                if v21 ~= nil and v22 ~= nil and v23 == nil then
                    local v24 = t5[v21] or {}

                    table.insert(v24, {
                        kind = "Method",
                        name = v22,
                        type = v19.returnType,
                        description = v19.description
                    })
                    t5[v21] = v24
                end
            end
        end

        return t5
    end,
    getFunctionLibraries = function(p9, p10) -- line: 93
        -- upvalues: v1 (copy)
        local t7 = {}

        for _, v25 in p9 do
            t7[v25] = true
        end

        local t8 = {}

        for _, v26 in v1.entries(p10) do
            local v27 = v26[1]

            if v26[2] ~= nil then
                local v28 = string.split(v27, ".")
                local v29 = v28[1]
                local v30 = v28[2]
                local v31 = v28[3]

                if v29 ~= nil and v30 ~= nil and v31 == nil and t7[v29] ~= nil then
                    local v32 = t8[v29] or {}

                    table.insert(v32, v30)
                    t8[v29] = v32
                end
            end
        end

        return t8
    end,
    enumFields = function(p11, p12) -- line: 119
        -- upvalues: v1 (copy)
        local t9 = {}

        for _, v33 in v1.entries(p11) do
            local v34 = v33[1]
            local v35 = v33[2]

            table.insert(t9, {
                kind = "Field",
                name = v34,
                type = p12,
                enumValue = if type(v35) ~= "string" and type(v35) ~= "number" and type(v35) ~= "boolean" then nil else v35
            })
        end

        return t9
    end,
    robloxEnumFields = function(p13, p14) -- line: 134
        local EnumItems = p13:GetEnumItems()
        local v36 = table.create(#EnumItems)

        for v37, v38 in EnumItems do
            local _ = v37 - 1

            v36[v37] = {
                kind = "Field",
                name = v38.Name,
                type = p14
            }
        end

        return v36
    end
}
