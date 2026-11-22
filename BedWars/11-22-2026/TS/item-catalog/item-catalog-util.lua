-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local items = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").items
local t1 = {}

for _, v2 in (v1.entries(items)) do
    local v3 = v2[1]
    local itemCatalog = v2[2].itemCatalog

    if itemCatalog ~= nil then
        itemCatalog = itemCatalog.collection
    end

    if itemCatalog ~= 0 and itemCatalog == itemCatalog and itemCatalog then
        MapUtil.getOrCreate(t1, itemCatalog, {})[v3] = true
    end
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "ItemCatalogUtil"
    end
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 34
end

function self.getAllCollectionElements(_, p3) -- line: 36
    -- upvalues: t1 (copy)
    local v6 = t1[p3]

    if v6 == nil then
        v6 = {}
    end

    return v6
end

return {
    ItemCatalogUtil = self
}
