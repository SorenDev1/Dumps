-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local t1 = {}

for v1, v2 in RuntimeLib.import(script, script, "script-brackets") or {} do
    t1[v1] = v2
end

for v3, v4 in RuntimeLib.import(script, script, "script-autocomplete") or {} do
    t1[v3] = v4
end

for v5, v6 in RuntimeLib.import(script, script, "script-annotations") or {} do
    t1[v5] = v6
end

for v7, v8 in RuntimeLib.import(script, script, "script-annotation-type-utils") or {} do
    t1[v7] = v8
end

for v9, v10 in RuntimeLib.import(script, script, "script-document") or {} do
    t1[v9] = v10
end

for v11, v12 in RuntimeLib.import(script, script, "script-editing") or {} do
    t1[v11] = v12
end

for v13, v14 in RuntimeLib.import(script, script, "script-find-replace") or {} do
    t1[v13] = v14
end

for v15, v16 in RuntimeLib.import(script, script, "script-highlighter") or {} do
    t1[v15] = v16
end

for v17, v18 in RuntimeLib.import(script, script, "script-generic-specialization") or {} do
    t1[v17] = v18
end

for v19, v20 in RuntimeLib.import(script, script, "script-linter") or {} do
    t1[v19] = v20
end

for v21, v22 in RuntimeLib.import(script, script, "script-luau-doc") or {} do
    t1[v21] = v22
end

for v23, v24 in RuntimeLib.import(script, script, "script-native-edit-descriptor") or {} do
    t1[v23] = v24
end

for v25, v26 in RuntimeLib.import(script, script, "script-native-window") or {} do
    t1[v25] = v26
end

for v27, v28 in RuntimeLib.import(script, script, "script-word-navigation") or {} do
    t1[v27] = v28
end

return t1
