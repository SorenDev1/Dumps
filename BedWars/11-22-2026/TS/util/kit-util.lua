-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitServer = src.KnitClient, src.KnitServer
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local MarketplaceService, RunService = services.MarketplaceService, services.RunService
local ConfigType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType
local getConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-util").getConfig
local BedCoinProductList = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "bed-coin", "bed-coin-product-list").BedCoinProductList
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta

local function getActiveKits(p1) -- line: 19
    -- upvalues: DeviceUtil (copy), KnitClient (copy), KnitServer (copy), RunService (copy), ConfigType (copy), getConfig (copy), BedwarsKit (copy)
    if DeviceUtil.isHoarceKat() then
        local v1 = getConfig(ConfigType.Kit)

        if v1 then
            return { v1 }
        end

        return { BedwarsKit.BARBARIAN }
    end

    if RunService:IsServer() then
        return KnitServer.Services.KitService:getActiveKits(p1)
    end

    return KnitClient.Controllers.KitController:getActiveKits(p1)
end

local function getPrimaryActiveKit(p2) -- line: 39
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
    if RunService:IsServer() then
        return KnitServer.Services.KitService:getPrimaryActiveKit(p2)
    end

    return KnitClient.Controllers.KitController:getPrimaryActiveKit(p2)
end

local function isUsingKit(p3, p4) -- line: 53
    -- upvalues: KnitClient (copy), KnitServer (copy), RunService (copy)
    if p3 == nil then
        return false
    end

    local v2 = RunService:IsServer()
    local v3, v4

    if v2 then
        v3 = KnitServer.Services.KitService:isUsingKit(p3, p4)
    else
        v4 = KnitClient.Controllers.KitController:isUsingKit(p3, p4)
    end

    return not (v2 and not v3 or not v2 and not v4)
end

local function getPlayerKitSkin(p5) -- line: 68
    -- upvalues: BedwarsKitSkin (copy)
    return p5:GetAttribute("KitSkin") or BedwarsKitSkin.DEFAULT
end

local function isPlayerUsingAnyKitInArray(p6, p7) -- line: 71
    -- upvalues: getActiveKits (copy)
    if p6 == nil then
        return false
    end

    local v5 = getActiveKits(p6)
    local n1 = 0
    local v6 = false

    repeat
        if v6 then
            n1 += 1
        else
            v6 = true
        end

        if not (n1 < #v5) then
            return false
        end

        local v7 = v5[n1 + 1]
    until table.find(p7, v7) ~= nil

    return true
end

local function areThereAnyMatchesInKitArrays(p8, p9) -- line: 96
    local n2 = 0
    local v8 = false

    repeat
        if v8 then
            n2 += 1
        else
            v8 = true
        end

        if not (n2 < #p8) then
            return false
        end

        local v9 = p8[n2 + 1]
    until table.find(p9, v9) ~= nil

    return true
end

local function doesKitArrayHaveAllKitsInAnotherArray(p10, p11) -- line: 117
    local n3 = 0
    local v10 = false

    repeat
        if v10 then
            n3 += 1
        else
            v10 = true
        end

        if not (n3 < #p11) then
            return true
        end

        local v11 = p11[n3 + 1]
    until table.find(p10, v11) == nil

    return false
end

local function getKitPriceRobux(p12) -- line: 144
    -- upvalues: MarketplaceService (copy), getBedwarsKitMeta (copy)
    local v12 = getBedwarsKitMeta(p12)
    local gamepassId = v12.gamepassId

    if gamepassId ~= 0 and gamepassId == gamepassId and gamepassId then
        local function v13() -- line: 148
            -- upvalues: v12 (copy), MarketplaceService (copy)
            return MarketplaceService:GetProductInfo(v12.gamepassId, Enum.InfoType.GamePass)
        end

        local ok, result = pcall(v13)

        return if ok then result.PriceInRobux else nil
    end

    local devProductId = v12.devProductId

    if devProductId == 0 or devProductId ~= devProductId or not devProductId then
        return v12.basePriceRobux
    end

    local function v14() -- line: 155
        -- upvalues: v12 (copy), MarketplaceService (copy)
        return MarketplaceService:GetProductInfo(v12.devProductId, Enum.InfoType.Product)
    end

    local ok, result = pcall(v14)

    return if ok then result.PriceInRobux else nil
end

local function getKitPriceRobuxAsync(p13) -- line: 163
    -- upvalues: RuntimeLib (copy), getKitPriceRobux (copy)
    return RuntimeLib.Promise.new(function(p14, p15) -- line: 164
        -- upvalues: p13 (copy), getKitPriceRobux (copy)
        local v15 = getKitPriceRobux(p13)

        if v15 ~= nil then
            p14(v15)
        else
            p15()
        end
    end)
end

local function getKitSkinPriceRobux(p16) -- line: 179
    -- upvalues: MarketplaceService (copy), BedwarsKitSkinMeta (copy)
    local v16 = BedwarsKitSkinMeta[p16]
    local product = v16.product

    if product ~= nil then
        product = product.devProductId
    end

    if product ~= 0 and product == product and product then
        local function v17() -- line: 186
            -- upvalues: v16 (copy), MarketplaceService (copy)
            return MarketplaceService:GetProductInfo(v16.product.devProductId, Enum.InfoType.Product)
        end

        local ok, result = pcall(v17)

        return if ok then result.PriceInRobux else nil
    end

    local product2 = v16.product

    if product2 ~= nil then
        product2 = product2.priceRobux
    end

    return product2
end

local function getKitSkinPriceRobuxAsync(p17) -- line: 197
    -- upvalues: RuntimeLib (copy), getKitSkinPriceRobux (copy)
    return RuntimeLib.Promise.new(function(p18, p19) -- line: 198
        -- upvalues: p17 (copy), getKitSkinPriceRobux (copy)
        local v18 = getKitSkinPriceRobux(p17)

        if v18 ~= nil then
            p18(v18)
        else
            p19()
        end
    end)
end

local function getKitPriceBedCoins(p20) -- line: 207
    -- upvalues: BedCoinProductList (copy), getBedwarsKitMeta (copy)
    local v19 = getBedwarsKitMeta(p20)

    if not v19.bedCoinProduct then
        return nil
    end

    local v20 = BedCoinProductList.getProductInfo(v19.bedCoinProduct.bedCoinProductId)

    if v20 ~= nil then
        v20 = v20.cost
    end

    return v20
end

local getKitRentalBedCoinProductId

local function getKitRentalBedCoinProduct(p21) -- line: 219
    -- upvalues: BedCoinProductList (copy), getKitRentalBedCoinProductId (ref)
    local v21 = getKitRentalBedCoinProductId(p21)

    if v21 == nil then
        return nil
    end

    return BedCoinProductList.getProductInfo(v21)
end

function getKitRentalBedCoinProductId(p22) -- line: 226
    -- upvalues: getBedwarsKitMeta (copy)
    local v22 = getBedwarsKitMeta(p22)

    if v22.limitedTime then
        return 52
    end

    if v22.battlepassSeason then
        return 51
    end

    return 50
end

local function addExtraKitAttributeToPlayer(p23, p24) -- line: 239
    p23:SetAttribute("ExtraKit_" .. p24, true)
end

local function doesPlayerHaveExtraKitAttribute(p25, p26) -- line: 242
    local Attribute = p25:GetAttribute("ExtraKit_" .. p26)

    return Attribute ~= nil and Attribute
end

local function getCommaSeparatedStringFromKitArray(p27) -- line: 249
    local v23 = ""
    local n4 = 0
    local v24 = false

    while true do
        if v24 then
            n4 += 1
        else
            v24 = true
        end

        if not (n4 < #p27) then
            break
        end

        local v25 = p27[n4 + 1]

        if n4 == #p27 - 1 then
            v23 ..= v25
        else
            v23 ..= v25 .. ","
        end
    end

    return v23
end

local function getKitArrayFromCommaSeparatedString(p28) -- line: 273
    local v26 = string.split(p28, ",")
    local t1 = {}
    local n5 = 0
    local v27 = false

    while true do
        if v27 then
            n5 += 1
        else
            v27 = true
        end

        if n5 < #v26 then
            table.insert(t1, v26[n5 + 1])
            continue
        end

        break
    end

    return t1
end

local v29 = 5 * BLOCK_SIZE
local v30 = 5 * BLOCK_SIZE
local v31 = getConfig(ConfigType.TerminalFallSpeed)

if v31 == nil then
    v31 = 120
end

local function isValidPredictedStartPosition(p29, p30, p31, p32) -- line: 306
    -- upvalues: v29 (copy), v30 (copy), v31 (ref)
    local v32 = if p31 == nil then p29.Position else p31
    local v33 = if p32 == nil then p32 else p32.desyncTolerance

    if v33 == nil then
        v33 = v29
    end

    local v34 = if p32 == nil then p32 else p32.predictionWindow

    if v34 == nil then
        v34 = 0.35
    end

    local v35 = if p32 == nil then p32 else p32.predictionTolerance

    if v35 == nil then
        v35 = v30
    end

    local v36 = if p32 == nil then p32 else p32.maxPredictionSpeed

    if v36 == nil then
        v36 = v31
    end

    if (p30 - v32).Magnitude <= v33 then
        return true
    end

    local AssemblyLinearVelocity = p29.AssemblyLinearVelocity

    if v36 < AssemblyLinearVelocity.Magnitude then
        AssemblyLinearVelocity = AssemblyLinearVelocity.Unit * v36
    end

    local v37 = AssemblyLinearVelocity:Dot(AssemblyLinearVelocity)

    if v37 <= 0 then
        return false
    end

    local _math = math
    local v38 = (v32 - p30):Dot(AssemblyLinearVelocity) / v37
    local v39 = -v34

    return (p30 - (v32 - AssemblyLinearVelocity * _math.clamp(v38, v39, v34))).Magnitude <= v33 + v35
end

return {
    getActiveKits = getActiveKits,
    getPrimaryActiveKit = getPrimaryActiveKit,
    isUsingKit = isUsingKit,
    getPlayerKitSkin = getPlayerKitSkin,
    isPlayerUsingAnyKitInArray = isPlayerUsingAnyKitInArray,
    areThereAnyMatchesInKitArrays = areThereAnyMatchesInKitArrays,
    doesKitArrayHaveAllKitsInAnotherArray = doesKitArrayHaveAllKitsInAnotherArray,
    getKitPriceRobux = getKitPriceRobux,
    getKitPriceRobuxAsync = getKitPriceRobuxAsync,
    getKitSkinPriceRobux = getKitSkinPriceRobux,
    getKitSkinPriceRobuxAsync = getKitSkinPriceRobuxAsync,
    getKitPriceBedCoins = getKitPriceBedCoins,
    getKitRentalBedCoinProduct = getKitRentalBedCoinProduct,
    getKitRentalBedCoinProductId = getKitRentalBedCoinProductId,
    addExtraKitAttributeToPlayer = addExtraKitAttributeToPlayer,
    doesPlayerHaveExtraKitAttribute = doesPlayerHaveExtraKitAttribute,
    getCommaSeparatedStringFromKitArray = getCommaSeparatedStringFromKitArray,
    getKitArrayFromCommaSeparatedString = getKitArrayFromCommaSeparatedString,
    isValidPredictedStartPosition = isValidPredictedStartPosition
}
