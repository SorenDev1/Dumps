-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, script.Parent, "script-annotation-type-utils")
local parseScriptAnnotationTypeApplication, splitScriptAnnotationTypeTopLevel, substituteScriptAnnotationType = v1.parseScriptAnnotationTypeApplication, v1.splitScriptAnnotationTypeTopLevel, v1.substituteScriptAnnotationType

local function v2(p1) -- line: 7
    return (string.gsub(p1, "^%s*(.-)%s*$", "%1"))
end

local v3

v3 = function(p2, p3, p4, p5, p6, p7) -- line: 11
    -- upvalues: v3 (ref), parseScriptAnnotationTypeApplication (copy), splitScriptAnnotationTypeTopLevel (copy)
    local v4 = if p7 == nil then 0 else p7

    if not (v4 > 8) then
        local v5 = string.gsub(p2, "^%s*(.-)%s*$", "%1")
        local v6 = string.gsub(p3, "^%s*(.-)%s*$", "%1")

        if string.sub(v5, -1) == "?" then
            local v7 = string.sub(v5, 1, -2)

            v5 = string.gsub(v7, "^%s*(.-)%s*$", "%1")
        end

        if string.sub(v6, -1) == "?" then
            local v8 = string.sub(v6, 1, -2)

            v6 = string.gsub(v8, "^%s*(.-)%s*$", "%1")
        end

        local v9 = string.match(v5, "^`([%a_][%w_]*)`$")

        if v9 ~= nil and p5[v9] ~= nil and type(p4) == "string" then
            p6[v9] = p4
        elseif p5[v5] ~= nil then
            local v25 = p6[v5]

            if v25 == nil or v25 == "any" or v25 == "unknown" then
                p6[v5] = v6
            end
        else
            local v10 = string.match(v5, "^%{%s*(.-)%s*%}$")
            local v11 = string.match(v6, "^%{%s*(.-)%s*%}$")

            if v10 == nil then
                if string.sub(v5, -2) == "[]" then
                    local v12 = string.sub(v5, 1, -3)

                    v10 = string.gsub(v12, "^%s*(.-)%s*$", "%1")
                else
                    v10 = nil
                end
            end

            if v11 == nil then
                if string.sub(v6, -2) == "[]" then
                    local v13 = string.sub(v6, 1, -3)

                    v11 = string.gsub(v13, "^%s*(.-)%s*$", "%1")
                else
                    v11 = nil
                end
            end

            if v10 == nil or v11 == nil then
                local v14 = parseScriptAnnotationTypeApplication(v5)
                local v15 = parseScriptAnnotationTypeApplication(v6)

                if v14 ~= nil and v15 ~= nil and v14.name == v15.name and #v14.arguments == #v15.arguments then
                    local n1 = 0
                    local v16 = false

                    while true do
                        if v16 then
                            n1 += 1
                        else
                            v16 = true
                        end

                        if n1 < #v14.arguments then
                            v3(v14.arguments[n1 + 1], v15.arguments[n1 + 1], nil, p5, p6, v4 + 1)
                            continue
                        end

                        break
                    end

                    return nil
                end

                local v17 = splitScriptAnnotationTypeTopLevel(v5, "|")
                local v19 = table.create(#v17)

                for v20, v21 in v17 do
                    local _ = v20 - 1

                    v19[v20] = string.gsub(v21, "^%s*(.-)%s*$", "%1")
                end

                if #v19 > 1 then
                    local v22

                    for v23, v24 in v19 do
                        local _ = v23 - 1

                        if p5[v24] ~= nil == true then
                            v22 = v24
                            break
                        end

                        v22 = nil
                    end

                    if v22 ~= nil then
                        v3(v22, v6, p4, p5, p6, v4 + 1)
                    end
                end

                return
            end

            v3(v10, v11, nil, p5, p6, v4 + 1)
        end
    end

    return nil
end

local v26

v26 = function(p8, p9) -- line: 119
    -- upvalues: v3 (ref), v26 (ref), substituteScriptAnnotationType (copy)
    local t1 = {
        p8
    }
    local v27 = #t1
    local v28 = p8.overloads or {}

    table.move(v28, 1, #v28, v27 + 1, t1)

    local function v29(p10) -- line: 125
        -- upvalues: p9 (copy)
        if p10.parameters == nil then
            return false
        end

        local parameters = p10.parameters

        local function v30(p11) -- line: 130
            return p11.optional ~= true
        end

        local t2 = {}
        local n2 = 0

        for v31, v32 in parameters do
            local _ = v31 - 1

            if v32.optional ~= true == true then
                n2 += 1
                t2[n2] = v32
            end
        end

        local v33 = #t2
        local v34 = if p10.variadic then 1e999 else #p10.parameters

        if v33 <= #p9 then
            return #p9 <= v34
        end

        return false
    end

    local v35

    for v36, v37 in t1 do
        if v29(v37, v36 - 1, t1) == true then
            v35 = v37
            break
        end
    end

    if v35 == nil then
        v35 = p8
    end

    local t3 = {}

    for _, v38 in { p8, v35 } do
        for _, v39 in v38.genericParameters or {} do
            ({})[1] = v39

            local n3 = -1

            for v40, v41 in t3 do
                local _ = v40 - 1

                if v41.name == v39.name == true then
                    n3 = v40 - 1
                    break
                end
            end

            if n3 < 0 then
                table.insert(t3, v39)
            elseif t3[n3 + 1].constraintTypeName == nil and v39.constraintTypeName ~= nil then
                t3[n3 + 1] = v39
            end
        end
    end

    if #t3 == 0 then
        return {
            signature = p8,
            bindings = {}
        }
    end

    local t4 = {}
    local t5 = {}

    for _, v42 in t3 do
        t4[v42.name] = true
    end

    local n4 = 0
    local v43 = false

    while true do
        if v43 then
            n4 += 1
        else
            v43 = true
        end

        if not (n4 < #p9) then
            break
        end

        local parameters = v35.parameters

        if parameters ~= nil then
            parameters = parameters[n4 + 1]
        end

        if parameters == nil then
            local parameters2

            if v35.variadic then
                parameters2 = v35.parameters

                if parameters2 ~= nil then
                    local _math = math
                    local parameters = v35.parameters

                    if parameters ~= nil then
                        parameters = #parameters
                    end

                    if parameters == nil then
                        parameters = 1
                    end

                    local v44 = parameters - 1

                    parameters2 = parameters2[_math.max(0, v44) + 1]
                end
            end

            parameters = parameters2
        end

        local v45 = p9[n4 + 1]

        if (if parameters == nil then parameters else parameters.type) ~= nil and v45.typeName ~= nil then
            v3(parameters.type, v45.typeName, v45.literal, t4, t5)
        end
    end

    for _, v46 in t3 do
        if t5[v46.name] == nil and v46.constraintTypeName ~= nil then
            t5[v46.name] = v46.constraintTypeName
        end
    end

    if next(t5) == nil then
        return {
            signature = p8,
            bindings = t5
        }
    end

    local v47

    v47 = function(p12) -- line: 274
        -- upvalues: v47 (ref), p9 (copy), t5 (copy), v26 (ref), substituteScriptAnnotationType (copy)
        local t6 = {}

        for v48, v49 in p12 do
            t6[v48] = v49
        end

        local parameters = p12.parameters

        if parameters ~= nil then
            local v51 = table.create(#parameters)

            for v52, v53 in parameters do
                local _ = v52 - 1
                local t7 = {}

                for v54, v55 in v53 do
                    t7[v54] = v55
                end

                local type = v53.type
                local v56 = if type == nil then nil else substituteScriptAnnotationType(type, t5)

                t7.type = if v56 == nil then v53.type else v56
                v51[v52] = t7
            end

            parameters = v51
        end

        t6.parameters = parameters

        local returns = p12.returns

        if returns ~= nil then
            local v58 = table.create(#returns)

            for v59, v60 in returns do
                local _ = v59 - 1
                local t8 = {}

                for v61, v62 in v60 do
                    t8[v61] = v62
                end

                local typeName = v60.typeName
                local v63 = if typeName == nil then nil else substituteScriptAnnotationType(typeName, t5)

                t8.typeName = if v63 == nil then v60.typeName else v63
                v58[v59] = t8
            end

            returns = v58
        end

        t6.returns = returns

        local returnType = p12.returnType

        t6.returnType = if returnType == nil then nil else substituteScriptAnnotationType(returnType, t5)

        local overloads = p12.overloads

        if overloads ~= nil then
            local v65 = table.create(#overloads)

            for v66, v67 in overloads do
                local _ = v66 - 1

                v65[v66] = v47(if v67.genericParameters == nil then v67 else v26(v67, p9).signature)
            end

            overloads = v65
        end

        t6.overloads = overloads

        return t6
    end

    return {
        signature = v47(p8),
        bindings = t5
    }
end

return {
    specializeScriptFunctionSignature = v26
}
