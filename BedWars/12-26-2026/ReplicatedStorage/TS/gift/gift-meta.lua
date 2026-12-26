-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local t1 = {}
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local BattlePassGiftDevProduct = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-dev-products").BattlePassGiftDevProduct
local getBattlePassMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-meta").getBattlePassMetadata
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local BundleMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-meta").BundleMeta
local BundleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bundle", "bundle-type").BundleType
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local DevProduct = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "place", "devproduct").DevProduct
local GiftType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "gift", "gift-type").GiftType
local v2 = v1.values(BedwarsKit)

local function v3(p1, p2) -- line: 18
    -- upvalues: getBedwarsKitMeta (copy), DevProduct (copy)
    local v4 = getBedwarsKitMeta(p2)
    local notGiftable = v4.notGiftable
    local v5

    if notGiftable then
        v5 = notGiftable
    else
        local devProductId = v4.devProductId

        if devProductId == 0 or devProductId ~= devProductId then
            devProductId = false
        end

        local v6 = not devProductId

        if v6 then
            local gamepassId = v4.gamepassId

            if gamepassId == 0 or gamepassId ~= gamepassId then
                gamepassId = false
            end

            v5 = not gamepassId
        else
            v5 = v6
        end
    end

    if not v5 then
        local v7 = if v4.basePriceRobux == 399 then DevProduct.KIT_GIFT_399
            elseif v4.basePriceRobux == 479 then DevProduct.KIT_GIFT_479
            elseif v4.basePriceRobux == 599 then DevProduct.KIT_GIFT_599
            else nil
        local t2, basePriceRobux, v8

        if v7 == 0 then
            v8 = true
        elseif v7 == v7 and v7 then
            t2 = {
                giftClassificationName = "Kit",
                name = v4.name,
                imageId = v4.renderImage
            }
            basePriceRobux = v4.basePriceRobux

            if basePriceRobux == nil then
                basePriceRobux = 399
            end

            v8 = false
        else
            v8 = true
        end

        if v8 then
            return p1
        end

        t2.price = basePriceRobux
        t2.devProductId = v7
        p1[p2] = t2
    end

    return p1
end

local v9 = {}

for i = 1, #v2 do
    v9 = v3(v9, v2[i], i - 1, v2)
end

local v10 = v1.values(BedwarsKitSkin)

local function v11(p3, p4) -- line: 68
    -- upvalues: BedwarsKitSkinMeta (copy)
    local v12 = BedwarsKitSkinMeta[p4]

    if v12.product then
        p3[p4] = {
            name = v12.name,
            imageId = v12.renderImage,
            giftClassificationName = v12.name,
            price = v12.product.priceRobux,
            devProductId = v12.product.devProductId
        }
    end

    return p3
end

local t3 = {}

for i = 1, #v10 do
    local v13 = v10[i]
    local _ = i - 1
    local v14 = BedwarsKitSkinMeta[v13]

    if v14.product then
        t3[v13] = {
            name = v14.name,
            imageId = v14.renderImage,
            giftClassificationName = v14.name,
            price = v14.product.priceRobux,
            devProductId = v14.product.devProductId
        }
    end
end

local v15 = v1.values(BundleType)

local function v16(p5, p6) -- line: 91
    -- upvalues: BundleMeta (copy)
    local v17 = BundleMeta[p6]
    local devProductId = v17.devProductId

    if devProductId ~= 0 and devProductId == devProductId and devProductId then
        p5[p6] = {
            name = v17.name,
            giftClassificationName = v17.name,
            imageId = v17.image,
            price = v17.price,
            devProductId = v17.devProductId
        }
    end

    return p5
end

local v18 = {}

for i = 1, #v15 do
    v18 = v16(v18, v15[i], i - 1, v15)
end

local t4 = {}
local BattlePass = GiftType.BattlePass
local name = getBattlePassMetadata(BattlePassUtils.BATTLE_PASS_SEASON).name

if name == nil then
    name = "Battle Pass Season " .. tostring(BattlePassUtils.BATTLE_PASS_SEASON_NUMBER)
end

local t5 = {
    name = name,
    giftClassificationName = "Battle Pass",
    imageId = BattlePassUtils.BATTLE_PASS_SEASON_ICON,
    price = 799
}

t5.devProductId = BattlePassGiftDevProduct
t4[BattlePass] = t5
t4[GiftType.VIP_RANK] = {
    name = "VIP Rank",
    giftClassificationName = "VIP Rank",
    price = 400,
    imageId = BedwarsImageId.BED_RED_RENDER,
    devProductId = DevProduct.VIP_RANK
}
t4[GiftType.BED_COIN_1000] = {
    name = "1000 Bed Coins",
    giftClassificationName = "1000 Bed Coinss",
    price = 49,
    repeatGiftable = true,
    imageId = BedwarsImageId.BED_COIN_ICON,
    devProductId = DevProduct.BED_COIN_1000
}
t4[GiftType.BED_COIN_4500] = {
    name = "4,500 Bed Coins",
    giftClassificationName = "4500 Bed Coins",
    price = 199,
    repeatGiftable = true,
    imageId = BedwarsImageId.BED_COIN_ICON,
    devProductId = DevProduct.BED_COIN_4500
}
t4[GiftType.BED_COIN_12000] = {
    name = "12,000 Bed Coins",
    giftClassificationName = "12000 Bed Coins",
    price = 499,
    repeatGiftable = true,
    imageId = BedwarsImageId.BED_COIN_ICON,
    devProductId = DevProduct.BED_COIN_12000
}
t4[GiftType.BED_COIN_26000] = {
    name = "26,000 Bed Coins",
    giftClassificationName = "26000 Bed Coins",
    price = 999,
    repeatGiftable = true,
    imageId = BedwarsImageId.BED_COIN_ICON,
    devProductId = DevProduct.BED_COIN_26000
}

for v19, v20 in v18 do
    t4[v19] = v20
end

for v21, v22 in v9 do
    t4[v21] = v22
end

for v23, v24 in t3 do
    t4[v23] = v24
end

t1.GiftMeta = t4

function t1.getGiftMeta(p7) -- line: 176
    -- upvalues: t1 (copy)
    return t1.GiftMeta[p7]
end

return t1
