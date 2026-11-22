-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local items = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").items
local t1 = {}
local t2 = {}

return {
    getItemTypeEncoding = function(p1) -- getItemTypeEncoding | line: 7
        -- upvalues: v1 (copy), items (copy), t1 (copy), t2 (copy)
        if next(t1) ~= nil then
            return t1[p1]
        end

        local v2 = v1.keys(items)

        local function v3(p2, p3) -- line: 10
            -- upvalues: t1 (copy), t2 (copy)
            t1[p2] = p3
            t2[p3] = p2
        end

        for v4, v5 in v2 do
            local v6 = v4 - 1

            t1[v5] = v6
            t2[v6] = v5
        end

        return t1[p1]
    end,
    getItemTypeByEncoding = function(p4) -- getItemTypeByEncoding | line: 25
        -- upvalues: v1 (copy), items (copy), t1 (copy), t2 (copy)
        if next(t1) ~= nil then
            return t2[p4]
        end

        local v7 = v1.keys(items)

        local function v8(p5, p6) -- line: 28
            -- upvalues: t1 (copy), t2 (copy)
            t1[p5] = p6
            t2[p6] = p5
        end

        for v9, v10 in v7 do
            local v11 = v9 - 1

            t1[v10] = v11
            t2[v11] = v10
        end

        return t2[p4]
    end,
    itemTypeEncodings = t1,
    itemTypeByEncoding = t2
}
