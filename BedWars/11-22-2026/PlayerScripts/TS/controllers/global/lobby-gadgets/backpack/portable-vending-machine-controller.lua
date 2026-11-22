-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local BackpackKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "backpack-knit-controller").BackpackKnitController
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "TreasureChestBackpackController"
    end,
    __index = BackpackKnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: Maid (copy), BackpackKnitController (copy)
    BackpackKnitController.constructor(p1)
    p1.Name = "TreasureChestBackpackController"
    p1.abilityMaid = Maid.new()
end

function self.isRelevantItem(_, p3) -- line: 36
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.PORTABLE_VENDING_MACHINE
end

function self.onEnable(p4, _, _) -- line: 39
    -- upvalues: Flamework (copy), AbilityId (copy), getItemMeta (copy), ItemType (copy)
    local v3 = true

    p4.abilityMaid:GiveTask(function() -- line: 41
        -- upvalues: v3 (ref)
        v3 = false

        return v3
    end)
    task.spawn(function() -- line: 45
        -- upvalues: p4 (copy), v3 (ref), Flamework (copy), AbilityId (copy), getItemMeta (copy), ItemType (copy)
        local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local TREASURE_BACKPACK = AbilityId.TREASURE_BACKPACK
        local image = getItemMeta(ItemType.PORTABLE_VENDING_MACHINE).image

        if image == nil then
            image = ""
        end

        local t4 = {
            abilityButton = {
                icon = image
            }
        }

        t4.abilityType = "MiscPrimary"

        local v5 = v4:enableAbility(TREASURE_BACKPACK, t4):expect()

        if v3 then
            p4.abilityMaid:GiveTask(v5)
        else
            v5.Destroy()
        end
    end)
end

function self.onDisable(p7) -- line: 67
    p7.abilityMaid:DoCleaning()
end

function self.KnitStart(p8) -- line: 70
    -- upvalues: Flamework (copy), Players (copy), ClientSyncEvents (copy), BackpackKnitController (copy), BedwarsAppIds (copy), AbilityId (copy), BalanceFile (copy), CooldownId (copy), InventoryUtil (copy), ItemType (copy), default (copy)
    BackpackKnitController.KnitStart(p8)
    ClientSyncEvents.AbilityUsed:connect(function(p9) -- line: 72
        -- upvalues: Flamework (copy), Players (copy), BedwarsAppIds (copy), AbilityId (copy), InventoryUtil (copy), ItemType (copy)
        local v6 = p9.ability == AbilityId.TREASURE_BACKPACK and p9.userCharacter == Players.LocalPlayer.Character

        if v6 then
            local v7 = InventoryUtil.getBackpackItem(Players.LocalPlayer)

            if v7 ~= nil then
                v7 = v7.itemType
            end

            v6 = v7 == ItemType.PORTABLE_VENDING_MACHINE
        end

        if v6 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.BEDWARS_ITEM_SHOP, {})
        end
    end)
    default.Client:Get("PurchaseFromVendingMachine"):Connect(function() -- line: 85
        -- upvalues: Flamework (copy), BalanceFile (copy), CooldownId (copy)
        if not Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(CooldownId.BACKPACK) then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.BACKPACK, BalanceFile.VENDING_MACHINE_COOLDOWN)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
