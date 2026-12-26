-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, ConstantManager, WatchCollectionTag = out.AudioCategory, out.AudioManager, out.ConstantManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, Workspace = services.CollectionService, services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AppConfiguration = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "apps").AppConfiguration
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemDropUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item-drop", "item-drop-util").ItemDropUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local ShopUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shop", "shop-util").ShopUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = ConstantManager.registerConstants(script, {
    PickupPerItemCooldown = 0.3,
    RefusedPickupCooldown = 1
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "ItemDropController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 43
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ItemDropController"
end

function self.KnitStart(p2) -- line: 47
    -- upvalues: Flamework (copy), WatchCollectionTag (copy), AppConfiguration (copy), ItemDropUtil (copy)
    WatchCollectionTag("ItemDrop", function(p3) -- line: 49
        -- upvalues: p2 (copy), ItemDropUtil (copy)
        if p2:isOwnedByOtherPlayer(p3) then
            ItemDropUtil.setVisualsHidden(p3, true)
        end
    end)
    task.spawn(function() -- line: 54
        -- upvalues: p2 (copy)
        while true do
            local v4 = task.wait(0.2)

            if v4 ~= 0 and v4 == v4 and v4 then
                task.defer(function() -- line: 60
                    -- upvalues: p2 (copy)
                    return p2:checkForPickup()
                end)
                continue
            end

            break
        end
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        actionId = "drop-item",
        action = "DropItem",
        boundFunction = function(_, p5, _) -- boundFunction | line: 68
            -- upvalues: p2 (copy), Flamework (copy), AppConfiguration (copy)
            if p5 == Enum.UserInputState.Begin and not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(AppConfiguration.INVENTORY) then
                p2:dropItemInHand()
            end
        end
    })
end

function self.dropItemInHand(_) -- line: 108
    -- upvalues: AudioManager (copy), ClientStore (copy), default (copy), GameSound (copy)
    local hand = ClientStore:getState().Inventory.observedInventory.inventory.hand

    if hand ~= nil then
        local v6 = default.Client:Get("DropItem"):CallServer({
            item = hand.tool
        })

        if v6 then
            AudioManager:playAudio(GameSound.DROP_ITEM)
            v6:SetAttribute("ClientDropTime", tick())
        end
    end
end

function self.dropHotbarItem(_, p9) -- line: 120
    -- upvalues: AudioManager (copy), ClientStore (copy), default (copy), GameSound (copy)
    local item = ClientStore:getState().Inventory.observedInventory.hotbar[p9 + 1].item

    if not item then
        return false
    end

    local v7 = default.Client:Get("DropItem"):CallServer({
        item = item.tool,
        amount = item.amount
    })

    if v7 then
        AudioManager:playAudio(GameSound.DROP_ITEM)
        v7:SetAttribute("ClientDropTime", tick())
    end

    return v7 ~= nil
end

function self.isOwnedByOtherPlayer(_, p11) -- line: 136
    -- upvalues: Players (copy)
    local OwnerOnlyUserId = p11:GetAttribute("OwnerOnlyUserId")

    return OwnerOnlyUserId ~= nil and OwnerOnlyUserId ~= Players.LocalPlayer.UserId
end

function self.checkForPickup(p12) -- line: 140
    -- upvalues: AudioCategory (copy), AudioManager (copy), CollectionService (copy), Players (copy), Workspace (copy), InventoryUtil (copy), getItemMeta (copy), ItemType (copy), default (copy), ShopUtil (copy), GameSound (copy), v1 (copy)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer:GetAttribute("BlockItemPickup") == true then
        return nil
    end

    local Character = LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local ItemDrop = CollectionService:GetTagged("ItemDrop")

    if #ItemDrop == 0 then
        return nil
    end

    local CharacterPosition = Character.Position
    local ResourcePickupRange = LocalPlayer:GetAttribute("ResourcePickupRange")
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v8 = tick()
    local v9 = false
    local n1 = 0

    for _, v10 in ItemDrop do
        local v11 = ResourcePickupRange ~= nil and (v10.Name == ItemType.DIAMOND or v10.Name == ItemType.EMERALD) and v10:GetAttribute("OreGenDrop") == true

        if v11 then
            local TeamGeneratorItemDrop = v10:GetAttribute("TeamGeneratorItemDrop")

            if TeamGeneratorItemDrop == 0 then
                TeamGeneratorItemDrop = false
            elseif TeamGeneratorItemDrop ~= TeamGeneratorItemDrop or TeamGeneratorItemDrop == "" then
                TeamGeneratorItemDrop = false
            end

            v11 = not TeamGeneratorItemDrop
        end

        if not ((if v11 then ResourcePickupRange else 6) < (CharacterPosition - v10.Position).Magnitude or p12:isOwnedByOtherPlayer(v10)) then
            local PickupReadyTime = v10:GetAttribute("PickupReadyTime")

            if PickupReadyTime ~= nil and not (ServerTimeNow <= PickupReadyTime) then
                local ClientPickupAttemptTime = v10:GetAttribute("ClientPickupAttemptTime")

                if ClientPickupAttemptTime == nil or not (v8 - ClientPickupAttemptTime <= v1.PickupPerItemCooldown) then
                    local v12 = ShopUtil:getMaxStackForPlayer(LocalPlayer, v10.Name)

                    if v12 ~= nil then
                        local v14 = InventoryUtil.getToolFromInventory(LocalPlayer, v10.Name)

                        if (if v14 == nil then v14 else v14.amount) == nil or not (v12 <= v14.amount) then
                            v10:SetAttribute("ClientPickupAttemptTime", v8)

                            local v15 = default.Client:Get("PickupItemDrop"):CallServerAsync({
                                itemDrop = v10
                            })
                            local Character2 = Character

                            v15:andThen(function(p14) -- line: 208
                                -- upvalues: v9 (ref), v10 (copy), AudioCategory (copy), AudioManager (copy), getItemMeta (copy), GameSound (copy), v1 (copy), Character2 (copy)
                                if not p14 then
                                    v10:SetAttribute("ClientPickupAttemptTime", tick() + v1.RefusedPickupCooldown)

                                    return nil
                                end

                                if v9 then
                                    return nil
                                end

                                v9 = true
                                AudioManager:playAudio(GameSound.PICKUP_ITEM_DROP)

                                local pickUpOverlaySound = getItemMeta(v10.Name).pickUpOverlaySound

                                if pickUpOverlaySound ~= "" and pickUpOverlaySound then
                                    AudioManager:playAudio(pickUpOverlaySound, {
                                        volumeMultiplier = 0.9,
                                        position = Character2.Position,
                                        category = AudioCategory.GAMEPLAY
                                    })
                                end
                            end)
                            n1 += 1

                            if n1 == 5 then
                                break
                            end
                        end
                    else
                        v10:SetAttribute("ClientPickupAttemptTime", v8)

                        local v13 = default.Client:Get("PickupItemDrop"):CallServerAsync({
                            itemDrop = v10
                        })
                        local Character2 = Character

                        v13:andThen(function(p13) -- line: 208
                            -- upvalues: v9 (ref), Character2 (copy), v10 (copy), AudioCategory (copy), AudioManager (copy), getItemMeta (copy), GameSound (copy), v1 (copy)
                            if not p13 then
                                v10:SetAttribute("ClientPickupAttemptTime", tick() + v1.RefusedPickupCooldown)

                                return nil
                            end

                            if v9 then
                                return nil
                            end

                            v9 = true
                            AudioManager:playAudio(GameSound.PICKUP_ITEM_DROP)

                            local pickUpOverlaySound = getItemMeta(v10.Name).pickUpOverlaySound

                            if pickUpOverlaySound ~= "" and pickUpOverlaySound then
                                AudioManager:playAudio(pickUpOverlaySound, {
                                    volumeMultiplier = 0.9,
                                    position = Character2.Position,
                                    category = AudioCategory.GAMEPLAY
                                })
                            end
                        end)
                        n1 += 1

                        if n1 == 5 then
                            break
                        end
                    end
                end
            end
        end
    end
end

return {
    ItemDropController = KnitClient.CreateController(self.new())
}
