-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local StatusEffectMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-meta").StatusEffectMeta
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local t1 = {}
local t2 = {}

local function getTypes(p1) -- line: 15
    -- upvalues: v1 (copy), StatusEffectMeta (copy), t2 (copy)
    local v2 = t2[p1]

    if not v2 then
        local v3 = v1.keys(StatusEffectMeta)

        v2 = {}

        local n1 = 0

        for v4, v5 in v3 do
            local _ = v4 - 1

            if StatusEffectMeta[v5].category == p1 == true then
                n1 += 1
                v2[n1] = v5
            end
        end

        t2[p1] = v2
    end

    return v2
end

t1.getTypes = getTypes

function t1.getActive(p2, p3) -- line: 42
    -- upvalues: StatusEffectUtil (copy), getTypes (copy)
    local v6 = getTypes(p3)
    local t3 = {}
    local n2 = 0

    for v7, v8 in v6 do
        local _ = v7 - 1

        if StatusEffectUtil:isActive(p2, v8) == true then
            n2 += 1
            t3[n2] = v8
        end
    end

    return t3
end

return {
    StatusEffectCategoryUtil = t1
}
