-- https://lua.expert

local sliceByOffset = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, script.Parent, "script-document").sliceByOffset
local t1 = {
    {
        name = "alias",
        support = "semantic",
        argumentKind = "name-type",
        syntax = "---@alias <name> [type]",
        description = "Defines a reusable type alias or literal union."
    },
    {
        name = "as",
        support = "semantic",
        argumentKind = "type",
        syntax = "--[[@as <type>]]",
        description = "Forces a type onto an inline expression."
    },
    {
        name = "async",
        support = "compatibility",
        argumentKind = "none",
        syntax = "---@async",
        description = "Marks a function as asynchronous."
    },
    {
        name = "cast",
        support = "semantic",
        argumentKind = "cast",
        syntax = "---@cast <name> [+|-]<type|?>[, ...]",
        description = "Narrows, adds, or removes types from a variable."
    },
    {
        name = "class",
        support = "semantic",
        argumentKind = "class",
        syntax = "---@class [(exact)] <name>[: <parent>[, ...]]",
        description = "Defines a class-like table type and its parents."
    },
    {
        name = "deprecated",
        support = "semantic",
        argumentKind = "none",
        syntax = "---@deprecated",
        description = "Marks the following declaration as deprecated."
    },
    {
        name = "diagnostic",
        support = "semantic",
        argumentKind = "diagnostic",
        syntax = "---@diagnostic <state>: <diagnostic>[, ...]",
        description = "Enables or disables selected editor diagnostics."
    },
    {
        name = "enum",
        support = "semantic",
        argumentKind = "enum",
        syntax = "---@enum [(key)] <name>",
        description = "Defines an enum-like runtime table using values or keys."
    },
    {
        name = "field",
        support = "semantic",
        argumentKind = "name-type",
        syntax = "---@field [scope] <name|[key-type]> <type> [description]",
        description = "Defines a named or indexed class field."
    },
    {
        name = "generic",
        support = "semantic",
        argumentKind = "generic-list",
        syntax = "---@generic <name>[: constraint][, ...]",
        description = "Declares generic type parameters for a function."
    },
    {
        name = "meta",
        support = "compatibility",
        argumentKind = "name",
        syntax = "---@meta [name]",
        description = "Marks a file as an external definition file."
    },
    {
        name = "module",
        support = "compatibility",
        argumentKind = "module",
        syntax = "---@module '<module-name>'",
        description = "Simulates requiring an external module."
    },
    {
        name = "nodiscard",
        support = "semantic",
        argumentKind = "none",
        syntax = "---@nodiscard",
        description = "Requires callers to consume a function return value."
    },
    {
        name = "operator",
        support = "semantic",
        argumentKind = "operator",
        syntax = "---@operator <operation>[(parameter-type)]: <return-type>",
        description = "Declares a class operator metamethod type."
    },
    {
        name = "overload",
        support = "semantic",
        argumentKind = "function-type",
        syntax = "---@overload fun([name: type[, ...]]): [return-type]",
        description = "Adds another callable function signature."
    },
    {
        name = "package",
        support = "semantic",
        argumentKind = "none",
        syntax = "---@package",
        description = "Restricts a member to its defining script package."
    },
    {
        name = "param",
        support = "semantic",
        argumentKind = "name-type",
        syntax = "---@param <name[?]> <type> [description]",
        description = "Documents a function parameter type and description."
    },
    {
        name = "private",
        support = "semantic",
        argumentKind = "none",
        syntax = "---@private",
        description = "Restricts a member to its declaring class."
    },
    {
        name = "protected",
        support = "semantic",
        argumentKind = "none",
        syntax = "---@protected",
        description = "Restricts a member to its class and descendants."
    },
    {
        name = "return",
        support = "semantic",
        argumentKind = "type",
        syntax = "---@return <type> [name [description]][, ...]",
        description = "Documents one or more named function returns."
    },
    {
        name = "see",
        support = "semantic",
        argumentKind = "symbol",
        syntax = "---@see <symbol>",
        description = "References another documented symbol."
    },
    {
        name = "source",
        support = "compatibility",
        argumentKind = "source",
        syntax = "---@source <path>[:line[:column]]",
        description = "Redirects definition lookup to an external source path."
    },
    {
        name = "type",
        support = "semantic",
        argumentKind = "type",
        syntax = "---@type <type>",
        description = "Assigns a documented type to the following declaration."
    },
    {
        name = "vararg",
        support = "deprecated",
        argumentKind = "type",
        syntax = "---@vararg <type>",
        description = "Legacy variadic parameter annotation; use @param ... instead."
    },
    {
        name = "version",
        support = "compatibility",
        argumentKind = "version-list",
        syntax = "---@version [<|>]<version>[, ...]",
        description = "Restricts a declaration to selected Lua versions."
    }
}
local t2 = {}

for _, v1 in t1 do
    t2[v1.name] = v1
end

local function v2(p1) -- line: 171
    return (string.gsub(p1, "^%s*(.-)%s*$", "%1"))
end

return {
    SCRIPT_LUACATS_TAGS = t1,
    SCRIPT_LUACATS_TAG_BY_NAME = t2,
    getScriptLuaCatsTagDefinition = function(p2) -- line: 166
        -- upvalues: t2 (copy)
        local v3 = if string.sub(p2, 1, 1) == "@" then string.sub(p2, 2) else p2

        return t2[string.lower(v3)]
    end,
    splitLuauDocTypeAndDescription = function(p3) -- line: 175
        -- upvalues: sliceByOffset (copy)
        local v5 = string.gsub(p3, "^%s*(.-)%s*$", "%1")
        local n1 = 0
        local n2 = 0
        local n3 = 0
        local n4 = 0
        local v7 = false
        local n5 = 0
        local v8 = false
        local v6

        while true do
            if v8 then
                n5 += 1
            else
                v8 = true
            end

            if n5 < #v5 then
                local v9 = sliceByOffset(v5, n5, n5 + 1)
                local v10, v11, v12, v13, v14, v15

                if v6 ~= nil then
                    v15 = n4

                    if v7 then
                        v10 = v6
                        v11 = false
                    elseif v9 == "\\" then
                        v10 = v6
                        v11 = true
                    else
                        v11 = v7

                        if v9 ~= v6 then
                            v10 = v6
                        end
                    end

                    v12 = n1
                    v13 = n2
                    v14 = n3
                elseif v9 == "\"" or v9 == "'" or v9 == "`" then
                    v11 = v7
                    v12 = n1
                    v13 = n2
                    v14 = n3
                    v15 = n4
                    v10 = v9
                elseif v9 == "(" then
                    v11 = v7
                    v12 = n1 + 1
                    v13 = n2
                    v14 = n3
                    v15 = n4
                    v10 = v6
                elseif v9 == ")" then
                    v11 = v7
                    v12 = math.max(0, n1 - 1)
                    v13 = n2
                    v14 = n3
                    v15 = n4
                    v10 = v6
                elseif v9 == "[" then
                    v12 = n1
                    v13 = n2 + 1
                    v14 = n3
                    v15 = n4
                    v10 = v6
                    v11 = v7
                elseif v9 == "]" then
                    v12 = n1
                    v13 = math.max(0, n2 - 1)
                    v14 = n3
                    v15 = n4
                    v10 = v6
                    v11 = v7
                elseif v9 == "{" then
                    v12 = n1
                    v13 = n2
                    v14 = n3 + 1
                    v15 = n4
                    v10 = v6
                    v11 = v7
                elseif v9 == "}" then
                    v12 = n1
                    v13 = n2
                    v14 = math.max(0, n3 - 1)
                    v15 = n4
                    v10 = v6
                    v11 = v7
                elseif v9 == "<" then
                    v12 = n1
                    v13 = n2
                    v14 = n3
                    v15 = n4 + 1
                    v10 = v6
                    v11 = v7
                elseif v9 == ">" then
                    v12 = n1
                    v13 = n2
                    v14 = n3
                    v15 = math.max(0, n4 - 1)
                    v10 = v6
                    v11 = v7
                elseif string.match(v9, "%s") == nil or n1 ~= 0 or n2 ~= 0 or n3 ~= 0 then
                    v11 = v7
                    v12 = n1
                    v13 = n2
                    v14 = n3
                    v15 = n4
                    v10 = v6
                elseif n4 == 0 then
                    local v20 = n5

                    while true do
                        local v21 = v20 < #v5 and string.match(sliceByOffset(v5, v20, v20 + 1), "%s")

                        if v21 ~= 0 and v21 == v21 and v21 ~= "" and v21 then
                            v20 += 1
                            continue
                        end

                        break
                    end

                    local v22 = sliceByOffset(v5, 0, n5)
                    local v23 = string.gsub(v22, "^%s*(.-)%s*$", "%1")
                    local v25 = sliceByOffset(v23, (math.max(0, #v23 - 1)))
                    local v26 = sliceByOffset(v5, v20, v20 + 1)
                    local v28 = sliceByOffset(v23, (math.max(0, #v23 - 2)))
                    local v29 = sliceByOffset(v5, v20, v20 + 2)

                    if v26 == "#" then
                        local t3 = {
                            typeName = v23
                        }
                        local v30 = sliceByOffset(v5, v20 + 1)
                        local v31 = string.gsub(v30, "^%s*(.-)%s*$", "%1")

                        t3.description = v31 ~= "" and v31 or nil

                        return t3
                    end

                    local v32, t4

                    if v28 == "->" or v28 == "=>" or v29 == "->" or v29 == "=>" then
                        v11 = v7
                        v12 = n1
                        v13 = n2
                        v14 = n3
                        v15 = n4
                        v10 = v6
                    elseif string.find("|&,:<(", v25, 1, true) == nil and string.find("|&)>]},<", v26, 1, true) == nil then
                        local v33 = sliceByOffset(v5, v20)

                        v32 = string.gsub(v33, "^%s*(.-)%s*$", "%1")
                        t4 = {
                            typeName = v23
                        }

                        if v32 == "" then
                            v32 = nil
                        end

                        t4.description = v32

                        return t4
                    else
                        v11 = v7
                        v12 = n1
                        v13 = n2
                        v14 = n3
                        v15 = n4
                        v10 = v6
                    end
                else
                    v11 = v7
                    v12 = n1
                    v13 = n2
                    v14 = n3
                    v15 = n4
                    v10 = v6
                end

                n1 = v12
                n2 = v13
                n3 = v14
                n4 = v15
                v6 = v10
                v7 = v11
                continue
            end

            break
        end

        return {
            description = nil,
            typeName = v5
        }
    end
}
