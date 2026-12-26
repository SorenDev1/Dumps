-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ConfigType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType
local getConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-util").getConfig
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local BedwarsKitShop = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-shop").BedwarsKitShop
local rankSkins = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rewards", "ranked-rewards-meta").rankSkins
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local UnlocksConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "unlocks", "unlocks-config").UnlocksConfig
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "UnlockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "UnlockController"
    p1.allKitsUnlocked = false
    p1.allKitSkinsUnlocked = false
    p1.testerAccessRankedSkins = true
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: KnitClient2 (copy), ClientStore (copy), ConfigType (copy), getConfig (copy), default (copy)
    default.Client:WaitFor("KitUpdate"):andThen(function(p3) -- line: 40
        -- upvalues: ClientStore (copy), default (copy)
        p3:Connect(function(p4) -- line: 41
            -- upvalues: ClientStore (copy)
            if p4.ownedKits then
                ClientStore:dispatch({
                    type = "AddOwnedKits",
                    kits = p4.ownedKits
                })
            end

            if p4.ownedKitSkins then
                ClientStore:dispatch({
                    type = "SetOwnedKitSkins",
                    ownedKitSkins = p4.ownedKitSkins
                })
            end

            if p4.useKitSkin ~= nil then
                ClientStore:dispatch({
                    type = "SetUseKitSkin",
                    useKitSkin = p4.useKitSkin
                })
            end

            if p4.active then
                ClientStore:dispatch({
                    type = "SetBedwarsKit",
                    kit = p4.active.kit
                })
            end

            if p4.activeKitSkins then
                ClientStore:dispatch({
                    type = "SetEquippedKitSkins",
                    equippedKitSkins = p4.activeKitSkins
                })
            end
        end)
        default.Client:WaitFor("RequestKitUpdate"):andThen(function(p5) -- line: 74
            p5:SendToServer()
        end)
    end)
    task.spawn(function() -- line: 80
        -- upvalues: p2 (copy), KnitClient2 (copy), ConfigType (copy), getConfig (copy)
        KnitClient2.Controllers.PermissionController:waitForLocalPermissions()

        if KnitClient2.Controllers.PermissionController:hasAllKitsUnlocked() and getConfig(ConfigType.DisableOwningAllKits) ~= true then
            p2.allKitsUnlocked = true
        end

        if KnitClient2.Controllers.PermissionController:hasAllKitSkinsUnlocked() then
            p2.allKitSkinsUnlocked = true
        end
    end)
end

function self.isKitOwned(_, p7) -- line: 90
    -- upvalues: ClientStore (copy), BedwarsKit (copy), getBedwarsKitMeta (copy)
    local v3 = p7 == BedwarsKit.NONE or getBedwarsKitMeta(p7).freeKit

    if not v3 then
        local ownedKits = ClientStore:getState().Bedwars.ownedKits

        v3 = table.find(ownedKits, p7) ~= nil
    end

    return v3
end

function self.isKitUnlocked(p8, p9) -- line: 99
    -- upvalues: KnitClient (copy), BedwarsKit (copy), UnlocksConfig (copy)
    if p9 == BedwarsKit.NONE
        or p9 == BedwarsKit.RANDOM
        or p8.allKitsUnlocked
        or KnitClient.Controllers.KitController:isKitFree(p9)
        or p8:isKitOwned(p9)
        or KnitClient.Controllers.KitRentalController:isKitRented(p9) then
        return true
    end

    return not not UnlocksConfig.isFreeKitsEventActive()
end

function self.getUnlockedShopKits(p10) -- line: 128
    -- upvalues: BedwarsKitShop (copy)
    local ShopKits = BedwarsKitShop.ShopKits

    if p10.allKitsUnlocked then
        return ShopKits
    end

    local t4 = {}
    local n1 = 0

    for v4, v5 in ShopKits do
        local _ = v4 - 1

        if p10:isKitUnlocked(v5) == true then
            n1 += 1
            t4[n1] = v5
        end
    end

    return t4
end

function self.isKitSkinOwned(_, p12) -- line: 150
    -- upvalues: ClientStore (copy)
    local ownedKitSkins = ClientStore:getState().Bedwars.ownedKitSkins

    return table.find(ownedKitSkins, p12) ~= nil
end

function self.isKitSkinUnlocked(p13, p14) -- line: 155
    -- upvalues: KnitClient2 (copy), rankSkins (copy)
    local v6 = p13:isKitSkinOwned(p14)
    local allKitSkinsUnlocked = p13.allKitSkinsUnlocked
    local v7

    if table.find(rankSkins, p14) == nil then
        v7 = allKitSkinsUnlocked

        return v6 or v7
    end

    if not v6 then
        allKitSkinsUnlocked = false
    end

    local v8 = if KnitClient2.Controllers.PermissionController:canTesterAccessRankedSkins() and p13.testerAccessRankedSkins then true else allKitSkinsUnlocked

    v7 = if KnitClient2.Controllers.PermissionController:hasPermission("ranked_skins_bypass") then true else v8

    return v6 or v7
end

return {
    UnlockController = KnitClient.CreateController(self.new())
}
