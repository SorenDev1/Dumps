-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "PiggyBankUtil"
    end
})

self.__index = self

function self.new(...) -- line: 12
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 16
end

function self.getRewardsFromCoins(p2, p3) -- line: 18
    -- upvalues: ItemType (copy)
    local t4 = {}
    local v4 = math.floor(p3 / 4)
    local v5 = p2:getStageFromCoins(p3)
    local v6 = 0

    if v5 >= 1 then
        v4 += math.floor(p3 / 4)
        v6 = 0 + 1
    end

    local v8 = 0

    if v5 >= 2 then
        v6 += math.floor(p3 / 50)
        v8 = 0 + math.floor(p3 / 60)
    end

    if v5 >= 3 then
        v8 += math.floor((p3 - 400) / 85)
    end

    table.insert(t4, {
        itemType = ItemType.IRON,
        amount = v4
    })

    if v8 > 0 then
        table.insert(t4, {
            itemType = ItemType.EMERALD,
            amount = v8
        })
    end

    if v6 > 0 then
        table.insert(t4, {
            itemType = ItemType.DIAMOND,
            amount = v6
        })
    end

    local function v12(p4) -- line: 57
        p4.amount = math.ceil(p4.amount * 1.3)

        return p4.amount
    end

    for v14, v15 in t4 do
        local _ = v14 - 1

        v15.amount = math.ceil(v15.amount * 1.3)

        local _ = v15.amount
    end

    return t4
end

function self.getStageFromCoins(_, p6) -- line: 66
    if p6 < 50 then
        return 0
    end

    if p6 < 200 then
        return 1
    end

    if p6 < 400 then
        return 2
    end

    return 3
end

return {
    PiggyBankUtil = self
}
