-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local SetUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").SetUtil
local BedwarsShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop").BedwarsShop
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ShopItemLockCause = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shop", "shop-item-lock-cause").ShopItemLockCause
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "ShopUtil"
    end
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 21
end

function self.getMaxStackForPlayer(_, _, p4) -- line: 23
    -- upvalues: getItemMeta (copy)
    local maxStackSize = getItemMeta(p4).maxStackSize

    if maxStackSize ~= nil then
        maxStackSize = maxStackSize.amount
    end

    return maxStackSize
end

function self.isItemLocked(p5, p6, p7) -- line: 31
    -- upvalues: ShopItemLockCause (copy)
    if p7.locked then
        return p7.locked
    end

    return if p5:ownsSuperiorItem(p6, p7) then ShopItemLockCause.DOWNGRADE else nil
end

function self.ownsSuperiorItem(p8, p9, p10) -- line: 40
    -- upvalues: BedwarsShop (copy), InventoryUtil (copy)
    local v3 = p8:getAllSuperiorItems(p9, p10)
    local v4

    for v5, v6 in {
            BedwarsShop.Pickaxes,
            BedwarsShop.Axes
        } do
        local _ = v5 - 1
        local itemType = p10.itemType

        if table.find(v6, itemType) ~= nil == true then
            v4 = v6
            break
        end

        v4 = nil
    end

    if v4 then
        local itemType = p10.itemType
        local v7 = (table.find(v4, itemType) or 0) - 1 + 1
        local v8 = false

        while true do
            if v8 then
                v7 += 1
            else
                v8 = true
            end

            if v7 < #v4 then
                table.insert(v3, v4[v7 + 1])
                continue
            end

            break
        end
    end

    for _, v10 in v3 do
        if InventoryUtil.hasEnough(p9, v10, 1) then
            return true
        end
    end

    return false
end

function self.getAllSuperiorItems(_, p12, p13) -- line: 84
    -- upvalues: SetUtil (copy), BedwarsShop (copy)
    if not (if p13 == nil then p13 else p13.superiorItems) then
        return {}
    end

    local t4 = {}
    local t5 = {}
    local v11 = #t5
    local superiorItems = p13.superiorItems

    table.move(superiorItems, 1, #superiorItems, v11 + 1, t5)

    local t6

    while true do
        local v12 = #t5
        local v13 = t5[v12]

        t5[v12] = nil

        if v13 == nil then
            break
        end

        t4[v13] = true

        if not t6 then
            t6 = {}

            for _, v14 in BedwarsShop.getShop(p12) do
                t6[v14.itemType] = v14
            end
        end

        local v15 = t6[v13]

        if if v15 == nil then v15 else v15.superiorItems then
            for v16, v17 in v15.superiorItems do
                local _ = v16 - 1

                if t4[v17] == nil then
                    table.insert(t5, v17)
                end
            end
        end
    end

    return SetUtil.values(t4)
end

function self.getAllPreviousTieredItems(_, p15, p16) -- line: 143
    -- upvalues: SetUtil (copy), BedwarsShop (copy)
    if not (if p16 == nil then p16 else p16.prevTier) then
        return {}
    end

    local t7 = {}
    local v18 = p16

    while v18.prevTier do
        t7[v18.prevTier] = true
        v18 = BedwarsShop.getShopItem(v18.prevTier, p15)

        if v18 then
            continue
        end

        break
    end

    return SetUtil.values(t7)
end

function self.getAllSuperiorItemsByItemType(p17, p18, p19) -- line: 164
    -- upvalues: BedwarsShop (copy)
    local v19 = BedwarsShop.getShopItem(p19, p18)

    if v19 then
        return (p17:getAllSuperiorItems(p18, v19))
    end

    return {}
end

return {
    ShopUtil = self
}
