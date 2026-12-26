-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "BombControllerController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.abilityMaid = Maid.new()
    p1.Name = "BombControllerController"
end

function self.isRelevantItem(_, p3) -- line: 33
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.BOMB_CONTROLLER
end

function self.onEnable(p4, _, _) -- line: 36
    -- upvalues: Flamework (copy), AbilityId (copy), getItemMeta (copy), ItemType (copy)
    p4:setupDestroyableYield(function() -- line: 37
        -- upvalues: Flamework (copy), AbilityId (copy), getItemMeta (copy), ItemType (copy)
        local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local DETONATE_BOMB = AbilityId.DETONATE_BOMB
        local image = getItemMeta(ItemType.BOMB_CONTROLLER).image

        if image == nil then
            image = ""
        end

        local t4 = {
            abilityButton = {
                icon = image
            }
        }

        t4.abilityType = "ItemPrimary"

        return v3:enableAbility(DETONATE_BOMB, t4):expect()
    end)
end

function self.onDisable(p7) -- line: 54
    p7.abilityMaid:DoCleaning()
end

function self.KnitStart(p8) -- line: 57
    -- upvalues: Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), InventoryUtil (copy), ItemType (copy), default (copy)
    HandKnitController.KnitStart(p8)
    ClientSyncEvents.AbilityUsed:connect(function(p9) -- line: 59
        -- upvalues: Players (copy), AbilityId (copy), InventoryUtil (copy), ItemType (copy), default (copy)
        local v4 = p9.ability == AbilityId.DETONATE_BOMB and p9.userCharacter == Players.LocalPlayer.Character

        if v4 then
            local v5 = InventoryUtil.getHandItem(Players.LocalPlayer)

            if v5 ~= nil then
                v5 = v5.itemType
            end

            v4 = v5 == ItemType.BOMB_CONTROLLER
        end

        if v4 then
            default.Client:Get("DetonateBomb"):CallServer()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
