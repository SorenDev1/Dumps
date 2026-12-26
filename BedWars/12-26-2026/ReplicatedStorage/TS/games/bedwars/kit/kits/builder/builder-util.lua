-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {
    FORTIFY_RANGE = 6 * BLOCK_SIZE
}

function t1.getFortificationCost(p1) -- line: 13
    -- upvalues: BedwarsShop (copy), getItemMeta (copy), ItemType (copy)
    local t2 = {}
    local v1 = getItemMeta(p1)
    local block = v1.block

    if block ~= nil then
        block = block.wool
    end

    local v2 = if block then ItemType.WOOL_WHITE else p1
    local v3 = BedwarsShop.getShopItem(v2, nil)

    if not v3 then
        return nil
    end

    local t3 = {
        currency = v3.currency
    }
    local block2 = v1.block

    if block2 ~= nil then
        block2 = block2.blastProof
    end

    t3.amount = if block2 then math.ceil(v3.price * 1.5 / v3.amount) else math.ceil(v3.price * 2.25 / v3.amount)
    table.insert(t2, t3)

    return t2
end

return {
    BuilderUtil = t1
}
