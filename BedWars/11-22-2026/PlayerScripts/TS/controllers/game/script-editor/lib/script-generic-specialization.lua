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
            local v24 = p6[v5]

            if v24 == nil or v24 == "any" or v24 == "unknown" then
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
                local v18 = table.create(#v17)

                for v19, v20 in v17 do
                    local _ = v19 - 1

                    v18[v19] = string.gsub(v20, "^%s*(.-)%s*$", "%1")
                end

                if #v18 > 1 then
                    local v21

                    for v22, v23 in v18 do
                        local _ = v22 - 1

                        if p5[v23] ~= nil == true then
                            v21 = v23
                            break
                        end

                        v21 = nil
                    end

                    if v21 ~= nil then
                        v3(v21, v6, p4, p5, p6, v4 + 1)
                    end
                end

                return
            end

            v3(v10, v11, nil, p5, p6, v4 + 1)
        end
    end

    return nil
end

local v25

v25 = function(p8, p9) -- line: 119
    -- upvalues: v3 (ref), v25 (ref), substituteScriptAnnotationType (copy)
    local t1 = {
        p8
    }
    local v26 = #t1
    local v27 = p8.overloads or {}

    table.move(v27, 1, #v27, v26 + 1, t1)

    local function v28(p10) -- line: 125
        -- upvalues: p9 (copy)
        if p10.parameters == nil then
            return false
        end

        local parameters = p10.parameters

        local function v29(p11) -- line: 130
            return p11.optional ~= true
        end

        local t2 = {}
        local n2 = 0

        for v30, v31 in parameters do
            local _ = v30 - 1

            if v31.optional ~= true == true then
                n2 += 1
                t2[n2] = v31
            end
        end

        local v32 = #t2
        local v33 = if p10.variadic then 1e999 else #p10.parameters

        if v32 <= #p9 then
            return #p9 <= v33
        end

        return false
    end

    local v34

    for v35, v36 in t1 do
        if v28(v36, v35 - 1, t1) == true then
            v34 = v36
            break
        end
    end

    if v34 == nil then
        v34 = p8
    end

    local t3 = {}

    for _, v37 in { p8, v34 } do
        for _, v38 in v37.genericParameters or {} do
            ({})[1] = v38

            local n3 = -1

            for v39, v40 in t3 do
                local _ = v39 - 1

                if v40.name == v38.name == true then
                    n3 = v39 - 1
                    break
                end
            end

            if n3 < 0 then
                table.insert(t3, v38)
            elseif t3[n3 + 1].constraintTypeName == nil and v38.constraintTypeName ~= nil then
                t3[n3 + 1] = v38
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

    for _, v41 in t3 do
        t4[v41.name] = true
    end

    local n4 = 0
    local v42 = false

    while true do
        if v42 then
            n4 += 1
        else
            v42 = true
        end

        if not (n4 < #p9) then
            break
        end

        local parameters = v34.parameters

        if parameters ~= nil then
            parameters = parameters[n4 + 1]
        end

        if parameters == nil then
            local parameters2

            if v34.variadic then
                parameters2 = v34.parameters

                if parameters2 ~= nil then
                    local _math = math
                    local parameters = v34.parameters

                    if parameters ~= nil then
                        parameters = #parameters
                    end

                    if parameters == nil then
                        parameters = 1
                    end

                    local v43 = parameters - 1

                    parameters2 = parameters2[_math.max(0, v43) + 1]
                end
            end

            parameters = parameters2
        end

        local v44 = p9[n4 + 1]

        if (if parameters == nil then parameters else parameters.type) ~= nil and v44.typeName ~= nil then
            v3(parameters.type, v44.typeName, v44.literal, t4, t5)
        end
    end

    for _, v45 in t3 do
        if t5[v45.name] == nil and v45.constraintTypeName ~= nil then
            t5[v45.name] = v45.constraintTypeName
        end
    end

    if next(t5) == nil then
        return {
            signature = p8,
            bindings = t5
        }
    end

    local v46

    v46 = function(p12) -- line: 274
        -- upvalues: v46 (ref), p9 (copy), t5 (copy), v25 (ref), substituteScriptAnnotationType (copy)
        local t6 = {}

        for v47, v48 in p12 do
            t6[v47] = v48
        end

        local parameters = p12.parameters

        if parameters ~= nil then
            local v49 = table.create(#parameters)

            for v50, v51 in parameters do
                local _ = v50 - 1
                local t7 = {}

                for v52, v53 in v51 do
                    t7[v52] = v53
                end

                local type = v51.type
                local v54 = if type == nil then nil else substituteScriptAnnotationType(type, t5)

                t7.type = if v54 == nil then v51.type else v54
                v49[v50] = t7
            end

            parameters = v49
        end

        t6.parameters = parameters

        local returns = p12.returns

        if returns ~= nil then
            local v55 = table.create(#returns)

            for v56, v57 in returns do
                local _ = v56 - 1
                local t8 = {}

                for v58, v59 in v57 do
                    t8[v58] = v59
                end

                local typeName = v57.typeName
                local v60 = if typeName == nil then nil else substituteScriptAnnotationType(typeName, t5)

                t8.typeName = if v60 == nil then v57.typeName else v60
                v55[v56] = t8
            end

            returns = v55
        end

        t6.returns = returns

        local returnType = p12.returnType

        t6.returnType = if returnType == nil then nil else substituteScriptAnnotationType(returnType, t5)

        local overloads = p12.overloads

        if overloads ~= nil then
            local v61 = table.create(#overloads)

            for v62, v63 in overloads do
                local _ = v62 - 1

                v61[v62] = v46(if v63.genericParameters == nil then v63 else v25(v63, p9).signature)
            end

            overloads = v61
        end

        t6.overloads = overloads

        return t6
    end

    return {
        signature = v46(p8),
        bindings = t5
    }
end

return {
    specializeScriptFunctionSignature = v25
}
