-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-event-language-meta")
local DOCUMENTED_EVENT_FIELDS, DOCUMENTED_EVENT_SIGNATURES = v2.DOCUMENTED_EVENT_FIELDS, v2.DOCUMENTED_EVENT_SIGNATURES
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-language-meta-helpers")
local getFunctionLibraries, getMethodMembers, mergeLanguageMembers = v3.getFunctionLibraries, v3.getMethodMembers, v3.mergeLanguageMembers
local v4 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-object-language-meta")
local DOCUMENTED_OBJECT_FIELDS, DOCUMENTED_OBJECT_SIGNATURES = v4.DOCUMENTED_OBJECT_FIELDS, v4.DOCUMENTED_OBJECT_SIGNATURES
local v5 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-runtime-language-meta")
local DOCUMENTED_RUNTIME_FIELDS, DOCUMENTED_RUNTIME_INSTANCE_FIELDS, DOCUMENTED_RUNTIME_INSTANCE_SIGNATURES, DOCUMENTED_RUNTIME_LIBRARY_GLOBALS = v5.DOCUMENTED_RUNTIME_FIELDS, v5.DOCUMENTED_RUNTIME_INSTANCE_FIELDS, v5.DOCUMENTED_RUNTIME_INSTANCE_SIGNATURES, v5.DOCUMENTED_RUNTIME_LIBRARY_GLOBALS
local DOCUMENTED_RUNTIME_SIGNATURES, DOCUMENTED_SCRIPT_BUILTINS = v5.DOCUMENTED_RUNTIME_SIGNATURES, v5.DOCUMENTED_SCRIPT_BUILTINS
local DOCUMENTED_SERVICE_SIGNATURES = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "script-editor", "script-service-language-meta").DOCUMENTED_SERVICE_SIGNATURES

local function v6(p1) -- line: 22
    -- upvalues: v1 (copy)
    local t1 = {}
    local t2 = {}

    for _, v7 in v1.entries(p1) do
        local v8 = v7[1]

        if v7[2] ~= nil then
            local v9 = string.split(v8, ".")[1]

            if v9 ~= nil and t2[v9] == nil then
                t2[v9] = true
                table.insert(t1, v9)
            end
        end
    end

    return t1
end

local t3 = {}

for v10, v11 in DOCUMENTED_SERVICE_SIGNATURES do
    t3[v10] = v11
end

for v12, v13 in DOCUMENTED_EVENT_SIGNATURES do
    t3[v12] = v13
end

for v14, v15 in DOCUMENTED_RUNTIME_SIGNATURES do
    t3[v14] = v15
end

local v16 = mergeLanguageMembers(getMethodMembers(t3), DOCUMENTED_RUNTIME_FIELDS)
local t4 = {}

for v17, v18 in DOCUMENTED_OBJECT_SIGNATURES do
    t4[v17] = v18
end

for v19, v20 in DOCUMENTED_RUNTIME_INSTANCE_SIGNATURES do
    t4[v19] = v20
end

local v21 = mergeLanguageMembers(getMethodMembers(t4), DOCUMENTED_EVENT_FIELDS, DOCUMENTED_OBJECT_FIELDS, DOCUMENTED_RUNTIME_INSTANCE_FIELDS)
local v22 = v6(DOCUMENTED_SERVICE_SIGNATURES)
local t5 = {}
local v23 = #t5
local v24 = #v22

table.move(v22, 1, v24, v23 + 1, t5)

local v25 = v23 + v24

t5[v25 + 1] = "Events"
table.move(DOCUMENTED_RUNTIME_LIBRARY_GLOBALS, 1, #DOCUMENTED_RUNTIME_LIBRARY_GLOBALS, v25 + 2, t5)

local v26 = getFunctionLibraries(t5, t3)
local t6 = {}
local v27 = #t6
local v28 = #DOCUMENTED_SCRIPT_BUILTINS

table.move(DOCUMENTED_SCRIPT_BUILTINS, 1, v28, v27 + 1, t6)

local v29 = v27 + v28
local v30 = #v22

table.move(v22, 1, v30, v29 + 1, t6)

local v31 = v29 + v30

t6[v31 + 1] = "Events"
table.move(DOCUMENTED_RUNTIME_LIBRARY_GLOBALS, 1, #DOCUMENTED_RUNTIME_LIBRARY_GLOBALS, v31 + 2, t6)

return {
    DOCUMENTED_SCRIPT_SIGNATURES = t3,
    DOCUMENTED_SCRIPT_MEMBERS = v16,
    DOCUMENTED_SCRIPT_INSTANCE_SIGNATURES = t4,
    DOCUMENTED_SCRIPT_INSTANCE_MEMBERS = v21,
    DOCUMENTED_SERVICE_GLOBALS = v22,
    DOCUMENTED_SCRIPT_LIBRARIES = v26,
    DOCUMENTED_SCRIPT_GLOBALS = t6
}
