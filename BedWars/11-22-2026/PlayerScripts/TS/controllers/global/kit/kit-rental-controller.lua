-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local getConsumableMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-type-meta").getConsumableMeta
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types")
local ConsumableCategory, ConsumableStatus = v2.ConsumableCategory, v2.ConsumableStatus
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local getKitRentalBedCoinProductId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getKitRentalBedCoinProductId
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "KitRentalController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "KitRentalController"
    p1.rentKitRemote = default.Client:Get("RentKit")
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.rentKit(p3, p4) -- line: 37
    return p3.rentKitRemote:CallServer(p4)
end

function self.getEligibleRentalPass(_, p6) -- line: 40
    -- upvalues: KnitClient2 (copy), getConsumableMeta (copy), ConsumableCategory (copy)
    local v5 = KnitClient2.Controllers.ConsumableController:getConsumablesOfCategoryFromInv(ConsumableCategory.KIT_RENTAL)
    local t4 = {}
    local n1 = 0

    for v6, v7 in v5 do
        local _ = v6 - 1
        local _ = v7[1]
        local v9 = getConsumableMeta(v7[2].consumable)
        local v10

        if v9.category == ConsumableCategory.KIT_RENTAL then
            local rentableKits = v9.rentableKits

            v10 = table.find(rentableKits, p6) ~= nil
        end

        if v10 == true then
            n1 += 1
            t4[n1] = v7
        end
    end

    local function v11(p7, p8) -- line: 62
        -- upvalues: getConsumableMeta (copy), ConsumableCategory (copy)
        local _ = p7[1]
        local v12 = p7[2]
        local _ = p8[1]
        local v13 = p8[2]
        local v14 = getConsumableMeta(v12.consumable)
        local v15 = getConsumableMeta(v13.consumable)

        if v14.category ~= ConsumableCategory.KIT_RENTAL or v15.category ~= ConsumableCategory.KIT_RENTAL then
            return false
        end

        return #v14.rentableKits < #v15.rentableKits
    end

    table.sort(t4, v11)

    if #t4 == 0 then
        return
    end

    return t4[1][2]
end

function self.isKitRented(_, p10) -- line: 80
    -- upvalues: v1 (copy), ClientStore (copy), ConsumableStatus (copy)
    local v16

    for v17, v18 in (v1.entries(ClientStore:getState().Consumable.record)) do
        local _ = v17 - 1
        local _ = v18[1]
        local v19 = v18[2]
        local v20 = v19.status == ConsumableStatus.ACTIVE

        if v20 then
            local extraData = v19.extraData

            if extraData ~= nil then
                extraData = extraData.rentedKit
            end

            v20 = extraData == p10
        end

        if v20 == true then
            v16 = v18
            break
        end

        v16 = nil
    end

    if v16 ~= nil then
        v16 = v16[2]
    end

    return v16 ~= nil
end

function self.getRentedKit(_, p12) -- line: 110
    -- upvalues: v1 (copy), ClientStore (copy), ConsumableStatus (copy)
    local v21

    for v22, v23 in (v1.entries(ClientStore:getState().Consumable.record)) do
        local _ = v22 - 1
        local _ = v23[1]
        local v24 = v23[2]
        local v25 = v24.status == ConsumableStatus.ACTIVE

        if v25 then
            local extraData = v24.extraData

            if extraData ~= nil then
                extraData = extraData.rentedKit
            end

            v25 = extraData == p12
        end

        if v25 == true then
            v21 = v23
            break
        end

        v21 = nil
    end

    if v21 ~= nil then
        v21 = v21[2]
    end

    return v21
end

function self.promptBedCoinPurchaseKitRental(_, p14) -- line: 140
    -- upvalues: KnitClient2 (copy), getKitRentalBedCoinProductId (copy)
    local v26 = getKitRentalBedCoinProductId(p14)

    if v26 == nil then
        return false
    end

    KnitClient2.Controllers.BedCoinProductPurchaseController:purchase({
        productId = v26,
        selectedKit = p14
    })

    return true
end

KnitClient.CreateController(self.new())

return nil
