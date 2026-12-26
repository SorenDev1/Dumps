-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local GiftType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-type").GiftType
local DevProduct = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "devproduct").DevProduct
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.BED_COIN_1000 = "BED_COIN_1000"
t1.BED_COIN_1000 = "BED_COIN_1000"
self.BED_COIN_4500 = "BED_COIN_4500"
t1.BED_COIN_4500 = "BED_COIN_4500"
self.BED_COIN_12000 = "BED_COIN_12000"
t1.BED_COIN_12000 = "BED_COIN_12000"
self.BED_COIN_26000 = "BED_COIN_26000"
t1.BED_COIN_26000 = "BED_COIN_26000"

local t4 = {
    [self.BED_COIN_1000] = {
        amount = 1000,
        robuxPrice = 49,
        devProductId = DevProduct.BED_COIN_1000,
        giftType = GiftType.BED_COIN_1000
    },
    [self.BED_COIN_4500] = {
        amount = 4500,
        robuxPrice = 199,
        devProductId = DevProduct.BED_COIN_4500,
        giftType = GiftType.BED_COIN_4500
    },
    [self.BED_COIN_12000] = {
        amount = 12000,
        robuxPrice = 499,
        devProductId = DevProduct.BED_COIN_12000,
        giftType = GiftType.BED_COIN_12000
    },
    [self.BED_COIN_26000] = {
        amount = 26000,
        robuxPrice = 999,
        devProductId = DevProduct.BED_COIN_26000,
        giftType = GiftType.BED_COIN_26000
    }
}
local v3 = v1.values(t4)

local function v4(p1) -- line: 66
    return p1.devProductId
end

local v6 = table.create(#v3)

for v7, v8 in v3 do
    local _ = v7 - 1

    v6[v7] = v8.devProductId
end

return {
    BedCoinDevProduct = self,
    BedCoinDevProductInfoList = t4,
    GetBedCoinDevProductInfo = function(p2) -- line: 48
        -- upvalues: v1 (copy), t4 (copy)
        local v9

        for v10, v11 in (v1.values(t4)) do
            local _ = v10 - 1

            if v11.devProductId == p2 == true then
                v9 = v11
                break
            end

            v9 = nil
        end

        return v9
    end,
    BedCoinDevProductIds = v6
}
