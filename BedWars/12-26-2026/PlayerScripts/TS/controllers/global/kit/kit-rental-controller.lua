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
    local v5 = p3.rentKitRemote:CallServer(p4)

    if v5 == nil then
        v5 = false
    end

    return v5
end

function self.getEligibleRentalPass(_, p6) -- line: 44
    -- upvalues: KnitClient2 (copy), getConsumableMeta (copy), ConsumableCategory (copy)
    local v6 = KnitClient2.Controllers.ConsumableController:getConsumablesOfCategoryFromInv(ConsumableCategory.KIT_RENTAL)
    local t4 = {}
    local n1 = 0

    for v7, v8 in v6 do
        local _ = v7 - 1
        local _ = v8[1]
        local v10 = getConsumableMeta(v8[2].consumable)
        local v11

        if v10.category == ConsumableCategory.KIT_RENTAL then
            local rentableKits = v10.rentableKits

            v11 = table.find(rentableKits, p6) ~= nil
        end

        if v11 == true then
            n1 += 1
            t4[n1] = v8
        end
    end

    local function v12(p7, p8) -- line: 66
        -- upvalues: getConsumableMeta (copy), ConsumableCategory (copy)
        local _ = p7[1]
        local v13 = p7[2]
        local _ = p8[1]
        local v14 = p8[2]
        local v15 = getConsumableMeta(v13.consumable)
        local v16 = getConsumableMeta(v14.consumable)

        if v15.category ~= ConsumableCategory.KIT_RENTAL or v16.category ~= ConsumableCategory.KIT_RENTAL then
            return false
        end

        return #v15.rentableKits < #v16.rentableKits
    end

    table.sort(t4, v12)

    if #t4 == 0 then
        return
    end

    return t4[1][2]
end

function self.isKitRented(_, p10) -- line: 84
    -- upvalues: v1 (copy), ClientStore (copy), ConsumableStatus (copy)
    local v17

    for v18, v19 in (v1.entries(ClientStore:getState().Consumable.record)) do
        local _ = v18 - 1
        local _ = v19[1]
        local v20 = v19[2]
        local v21 = v20.status == ConsumableStatus.ACTIVE

        if v21 then
            local extraData = v20.extraData

            if extraData ~= nil then
                extraData = extraData.rentedKit
            end

            v21 = extraData == p10
        end

        if v21 == true then
            v17 = v19
            break
        end

        v17 = nil
    end

    if v17 ~= nil then
        v17 = v17[2]
    end

    return v17 ~= nil
end

function self.getRentedKit(_, p12) -- line: 114
    -- upvalues: v1 (copy), ClientStore (copy), ConsumableStatus (copy)
    local v22

    for v23, v24 in (v1.entries(ClientStore:getState().Consumable.record)) do
        local _ = v23 - 1
        local _ = v24[1]
        local v25 = v24[2]
        local v26 = v25.status == ConsumableStatus.ACTIVE

        if v26 then
            local extraData = v25.extraData

            if extraData ~= nil then
                extraData = extraData.rentedKit
            end

            v26 = extraData == p12
        end

        if v26 == true then
            v22 = v24
            break
        end

        v22 = nil
    end

    if v22 ~= nil then
        v22 = v22[2]
    end

    return v22
end

function self.promptBedCoinPurchaseKitRental(_, p14) -- line: 144
    -- upvalues: KnitClient2 (copy), getKitRentalBedCoinProductId (copy)
    local v27 = getKitRentalBedCoinProductId(p14)

    if v27 == nil then
        return false
    end

    KnitClient2.Controllers.BedCoinProductPurchaseController:purchase({
        productId = v27,
        selectedKit = p14
    })

    return true
end

KnitClient.CreateController(self.new())

return nil
