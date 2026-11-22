-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}
local n1 = 0

for _, v2 in v1.values(ItemType) do
    t1[v2] = n1
    n1 += 1
end

return {
    getItemTypeId = function(p1) -- getItemTypeId | line: 17
        -- upvalues: t1 (copy)
        return t1[p1]
    end,
    getItemTypeFromId = function(p2) -- getItemTypeFromId | line: 21
        -- upvalues: t1 (copy)
        for v3, v4 in t1 do
            if v4 == p2 then
                return v3
            end
        end

        error("Invalid item type id: " .. tostring(p2))
    end,
    ItemTypeIds = t1
}
