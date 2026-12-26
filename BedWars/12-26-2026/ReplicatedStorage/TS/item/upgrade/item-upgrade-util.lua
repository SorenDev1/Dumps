-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local SetUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").SetUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 9
        return "ItemUpgradeUtil"
    end
})

self.__index = self

function self.new(...) -- line: 14
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 18
end

function self.buildUpgrades(p2, p3, p4) -- line: 20
    local v4 = p4[p3]

    if v4 == nil then
        v4 = {}
    end

    local function v5(p5, p6) -- line: 28
        -- upvalues: p2 (copy), p4 (copy)
        local t4 = {}
        local v6 = #t4
        local v7 = #p5

        table.move(p5, 1, v7, v6 + 1, t4)

        local v8 = v6 + v7
        local v9 = p2:buildUpgrades(p6, p4)

        table.move(v9, 1, #v9, v8 + 1, t4)

        return t4
    end

    local v10 = {}
    local v11 = #v10

    table.move(v4, 1, #v4, v11 + 1, v10)

    for i = 1, #v4 do
        v10 = v5(v10, v4[i], i - 1, v4)
    end

    return v10
end

function self.buildDowngrades(p7, p8, p9) -- line: 51
    -- upvalues: SetUtil (copy), v1 (copy)
    local t5 = {}

    for _, v12 in v1.entries(p9) do
        local v13 = v12[1]
        local v14 = v12[2]

        if table.find(v14, p8) ~= nil then
            table.insert(t5, v13)
        end
    end

    local t6 = {}
    local t7 = {
        p8
    }
    local v15 = #t7

    table.move(t5, 1, #t5, v15 + 1, t7)

    for i = 1, #t5 do
        local v16 = t5[i]
        local _ = i - 1

        for _, v17 in p7:buildDowngrades(v16, p9) do
            table.insert(t7, v17)
        end
    end

    for _, v18 in t7 do
        t6[v18] = true
    end

    return (SetUtil.values(t6))
end

function self.buildFullList(_, p11) -- line: 86
    -- upvalues: SetUtil (copy), v1 (copy)
    local t8 = {}
    local v19 = v1.entries(p11)

    local function v20(p12) -- line: 89
        -- upvalues: t8 (copy)
        local v21 = p12[1]
        local v22 = p12[2]

        t8[v21] = true

        for v23, v24 in v22 do
            local _ = v23 - 1

            t8[v24] = true
        end
    end

    for v25, v26 in v19 do
        v20(v26, v25 - 1, v19)
    end

    return SetUtil.values(t8)
end

function self.isUpgrade(_, p14, p15, p16) -- line: 107
    -- upvalues: self (copy)
    local v27 = self:buildUpgrades(p14, p16)

    return table.find(v27, p15) ~= nil
end

function self.getCurrentUpgrade(_, p18, p19) -- line: 112
    -- upvalues: InventoryUtil (copy), self (copy)
    local v28

    for _, v29 in (self:buildFullList(p19)) do
        if InventoryUtil.getToolFromInventory(p18, v29) and (not v28 or self:isUpgrade(v28, v29, p19)) then
            v28 = v29
        end
    end

    return v28
end

return {
    ItemUpgradeUtil = self
}
