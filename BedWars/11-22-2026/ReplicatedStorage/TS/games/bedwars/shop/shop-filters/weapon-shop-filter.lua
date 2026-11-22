-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-melees")
local BaseMelee, EmberCustomUpgradePath, getUpgradePathFromMelee, IceQueenCustomUpgradePath = v1.BaseMelee, v1.EmberCustomUpgradePath, v1.getUpgradePathFromMelee, v1.IceQueenCustomUpgradePath
local LumenCustomUpgradePath = v1.LumenCustomUpgradePath
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsShopFilter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "shop", "bedwars-shop-types").BedwarsShopFilter
local getUpgradePath
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "WeaponShopFilter"
    end,
    __index = BedwarsShopFilter
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 30
    -- upvalues: BedwarsShopFilter (copy)
    BedwarsShopFilter.constructor(p1, ...)
end

function self.apply(_, p3, p4) -- line: 33
    -- upvalues: Players (copy), InventoryUtil (copy), BaseMelee (copy), getUpgradePath (ref)
    local t4 = {}
    local v4 = #t4

    table.move(BaseMelee, 1, #BaseMelee, v4 + 1, t4)

    for _, v5 in BaseMelee do
        local v6 = getUpgradePath(p3, v5)
        local v7 = v5

        for _, v8 in v6 do
            if InventoryUtil.getAmount(Players.LocalPlayer, v8) ~= 0 then
                v7 = v8
            end
        end

        local v9 = (table.find(v6, v7) or 0) - 1
        local v10 = v6[v9 + 1 + 1]
        local v11 = v9 == #v6 - 1
        local n1 = 0
        local v12 = false

        while true do
            if v12 then
                n1 += 1
            else
                v12 = true
            end

            if n1 < #v6 then
                local v13

                for v14, v15 in p4 do
                    local _ = v14 - 1

                    if v15.itemType == v10 == true then
                        v13 = v15
                        break
                    end

                    v13 = nil
                end

                if v13 ~= nil then
                    v13 = v13.nextTier
                end

                if v13 ~= nil and v6[n1 + 1] ~= v10 and (not v11 or n1 ~= #v6 - 1) then
                    table.insert(t4, v6[n1 + 1])
                end

                continue
            end

            break
        end
    end

    local t5 = {}
    local n2 = 0

    for v17, v18 in p4 do
        local _ = v17 - 1
        local itemType = v18.itemType

        if table.find(t4, itemType) == nil == true then
            n2 += 1
            t5[n2] = v18
        end
    end

    return t5
end

function getUpgradePath(p5, p6) -- line: 115
    -- upvalues: ItemType (copy), isUsingKit (copy), EmberCustomUpgradePath (copy), getUpgradePathFromMelee (copy), IceQueenCustomUpgradePath (copy), LumenCustomUpgradePath (copy), BedwarsKit (copy)
    if p6 ~= ItemType.WOOD_SWORD then
        return getUpgradePathFromMelee(p6)
    end

    if isUsingKit(p5, BedwarsKit.ICE_QUEEN) then
        return IceQueenCustomUpgradePath
    end

    if isUsingKit(p5, BedwarsKit.LUMEN) then
        return LumenCustomUpgradePath
    end

    if isUsingKit(p5, BedwarsKit.EMBER) then
        return EmberCustomUpgradePath
    end

    return getUpgradePathFromMelee(p6)
end

return {
    WeaponShopFilter = self,
    default = self.new()
}
