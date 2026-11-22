-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WeightedSelect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WeightedSelect
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local MarkupUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "markup", "markup-util").MarkupUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "traveling-merchant", "traveling-merchant-meta")
local MerchantItemCategory, RARITY_TO_COLOR, RARITY_TO_PURCHASE_SOUND, RARITY_TO_STAR_COUNT = v1.MerchantItemCategory, v1.RARITY_TO_COLOR, v1.RARITY_TO_PURCHASE_SOUND, v1.RARITY_TO_STAR_COUNT
local TRAVELING_MERCHANT_ITEM_POOL, TRAVELING_MERCHANT_SPAWN_CHANCE, TRAVELING_MERCHANT_SPAWN_RANGE, TRAVELING_MERCHANT_STUDIO_SPAWN_TIME = v1.TRAVELING_MERCHANT_ITEM_POOL, v1.TRAVELING_MERCHANT_SPAWN_CHANCE, v1.TRAVELING_MERCHANT_SPAWN_RANGE, v1.TRAVELING_MERCHANT_STUDIO_SPAWN_TIME
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "TravelingMerchantUtil"
    end
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 28
end

function self.shouldSpawnMerchant(_) -- line: 30
    -- upvalues: RunService (copy), TRAVELING_MERCHANT_SPAWN_CHANCE (copy)
    local v4 = math.random(0, 100)

    return RunService:IsStudio() or v4 < TRAVELING_MERCHANT_SPAWN_CHANCE
end

function self.selectTimeUntilMerchantSpawn(_) -- line: 34
    -- upvalues: RunService (copy), TRAVELING_MERCHANT_SPAWN_RANGE (copy), TRAVELING_MERCHANT_STUDIO_SPAWN_TIME (copy)
    if RunService:IsStudio() then
        return TRAVELING_MERCHANT_STUDIO_SPAWN_TIME
    end

    return (math.random(TRAVELING_MERCHANT_SPAWN_RANGE[1], TRAVELING_MERCHANT_SPAWN_RANGE[2]))
end

function self.selectShopItems(_, _, _) -- line: 38
    -- upvalues: RuntimeLib (copy), WeightedSelect (copy), MerchantItemCategory (copy), TRAVELING_MERCHANT_ITEM_POOL (copy)
    return RuntimeLib.Promise.new(function(p7) -- line: 42
        -- upvalues: WeightedSelect (copy), MerchantItemCategory (copy), TRAVELING_MERCHANT_ITEM_POOL (copy)
        task.spawn(function() -- line: 43
            -- upvalues: p7 (copy), WeightedSelect (copy), MerchantItemCategory (copy), TRAVELING_MERCHANT_ITEM_POOL (copy)
            local v5 = WeightedSelect.new({})
            local v6 = WeightedSelect.new({})
            local v7 = WeightedSelect.new({})
            local t4 = {}
            local t5 = {}
            local t6 = {}

            for v8, v9 in (TRAVELING_MERCHANT_ITEM_POOL:getObjects()) do
                local _ = v8 - 1

                if v9.category == MerchantItemCategory.DISCOUNT then
                    table.insert(t4, v9)
                end

                if v9.category == MerchantItemCategory.BUFF then
                    table.insert(t5, v9)
                end

                if v9.category == MerchantItemCategory.ITEM then
                    table.insert(t6, v9)
                end
            end

            v5:setObjects(t4)
            v6:setObjects(t5)
            v7:setObjects(t6)

            local t7 = {}

            table.insert(t7, (v5:selectRandom()))
            table.insert(t7, (v6:selectRandom()))
            table.insert(t7, (v7:selectRandom()))
            p7(t7)
        end)
    end)
end

function self.getShopItemByItemType(_, p9) -- line: 89
    -- upvalues: TRAVELING_MERCHANT_ITEM_POOL (copy)
    for v13, v14 in (TRAVELING_MERCHANT_ITEM_POOL:getObjects()) do
        local _ = v13 - 1

        if v14.item == p9 == true then
            return v14
        end
    end

    return nil
end

function self.getStarCountByRarity(_, p11) -- line: 105
    -- upvalues: RARITY_TO_STAR_COUNT (copy)
    return RARITY_TO_STAR_COUNT[p11]
end

function self.getRarityColor(_, p13) -- line: 108
    -- upvalues: RARITY_TO_COLOR (copy)
    return RARITY_TO_COLOR[p13]
end

function self.getPurchaseSoundForRarity(_, p15) -- line: 111
    -- upvalues: RARITY_TO_PURCHASE_SOUND (copy)
    return RARITY_TO_PURCHASE_SOUND[p15]
end

function self.getShopItemBuffDescription(_, p17) -- line: 114
    -- upvalues: MarkupUtil (copy), TRAVELING_MERCHANT_ITEM_POOL (copy)
    local v15

    for v16, v17 in (TRAVELING_MERCHANT_ITEM_POOL:getObjects()) do
        local _ = v16 - 1

        if v17.item == p17 == true then
            v15 = v17
            break
        end

        v15 = nil
    end

    local v18 = not v15

    if not v18 then
        local buffDescription = v15.buffDescription

        if buffDescription == "" then
            buffDescription = false
        end

        v18 = not buffDescription
    end

    if v18 then
        return nil
    end

    return MarkupUtil:transformMarkup(v15.buffDescription)
end

self.TRAVELING_MERCHANT_ENABLED = false

return {
    TravelingMerchantUtil = self
}
