-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, ConstantManager, AudioManager = out.AudioCategory, out.ConstantManager, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, Workspace = services.CollectionService, services.Players, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AppConfiguration = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "apps").AppConfiguration
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local ShopUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shop", "shop-util").ShopUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1 = ConstantManager.registerConstants(script, {
    PickupPerItemCooldown = 0.3
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "ItemDropController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ItemDropController"
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: RuntimeLib (copy), Flamework (copy), AppConfiguration (copy)
    RuntimeLib.Promise.defer(function() -- line: 45
        -- upvalues: p2 (copy), RuntimeLib (copy)
        while true do
            local v4 = task.wait(0.2)

            if v4 ~= 0 and v4 == v4 and v4 then
                RuntimeLib.Promise.defer(function() -- line: 51
                    -- upvalues: p2 (copy)
                    p2:checkForPickup()
                end)
                continue
            end

            break
        end
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        actionId = "drop-item",
        action = "DropItem",
        boundFunction = function(_, p4, _) -- boundFunction | line: 59
            -- upvalues: p2 (copy), Flamework (copy), AppConfiguration (copy)
            if p4 == Enum.UserInputState.Begin and not Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(AppConfiguration.INVENTORY) then
                p2:dropItemInHand()
            end
        end
    })
end

function self.dropItemInHand(_) -- line: 99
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

function self.dropHotbarItem(_, p8) -- line: 111
    -- upvalues: AudioManager (copy), ClientStore (copy), default (copy), GameSound (copy)
    local item = ClientStore:getState().Inventory.observedInventory.hotbar[p8 + 1].item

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

function self.checkForPickup(_) -- line: 127
    -- upvalues: AudioCategory (copy), AudioManager (copy), CollectionService (copy), Players (copy), Workspace (copy), InventoryUtil (copy), getItemMeta (copy), ItemType (copy), default (copy), ShopUtil (copy), GameSound (copy), v1 (copy)
    if Players.LocalPlayer:GetAttribute("BlockItemPickup") == true then
        return nil
    end

    if Players.LocalPlayer.Character then
        local PrimaryPart = Players.LocalPlayer.Character.PrimaryPart

        if PrimaryPart then
            local ItemDrop = CollectionService:GetTagged("ItemDrop")
            local ResourcePickupRange = Players.LocalPlayer:GetAttribute("ResourcePickupRange")

            local function v8(p10) -- line: 138
                -- upvalues: PrimaryPart (copy), ResourcePickupRange (copy), ItemType (copy)
                local v9 = (p10.Name == ItemType.DIAMOND or p10.Name == ItemType.EMERALD) and ResourcePickupRange ~= nil and p10:GetAttribute("OreGenDrop") == true

                if v9 then
                    local TeamGeneratorItemDrop = p10:GetAttribute("TeamGeneratorItemDrop")

                    if TeamGeneratorItemDrop == 0 then
                        TeamGeneratorItemDrop = false
                    elseif TeamGeneratorItemDrop ~= TeamGeneratorItemDrop or TeamGeneratorItemDrop == "" then
                        TeamGeneratorItemDrop = false
                    end

                    v9 = not TeamGeneratorItemDrop
                end

                if v9 then
                    return (PrimaryPart.Position - p10.Position).Magnitude <= ResourcePickupRange
                end

                return (PrimaryPart.Position - p10.Position).Magnitude <= 6
            end

            local t5 = {}
            local n1 = 0

            for v10, v11 in ItemDrop do
                if v8(v11, v10 - 1, ItemDrop) == true then
                    n1 += 1
                    t5[n1] = v11
                end
            end

            local function v12(p11) -- line: 166
                -- upvalues: Workspace (copy)
                local PickupReadyTime = p11:GetAttribute("PickupReadyTime")

                return PickupReadyTime ~= nil and PickupReadyTime < Workspace:GetServerTimeNow()
            end

            local t6 = {}
            local n2 = 0

            for v13, v14 in t5 do
                local _ = v13 - 1
                local PickupReadyTime = v14:GetAttribute("PickupReadyTime")

                if (PickupReadyTime ~= nil and PickupReadyTime < Workspace:GetServerTimeNow()) == true then
                    n2 += 1
                    t6[n2] = v14
                end
            end

            local function v15(p12) -- line: 182
                -- upvalues: v1 (copy)
                local ClientPickupAttemptTime = p12:GetAttribute("ClientPickupAttemptTime")

                if ClientPickupAttemptTime == nil then
                    return true
                end

                return tick() - ClientPickupAttemptTime > v1.PickupPerItemCooldown
            end

            local t7 = {}
            local n3 = 0

            for v16, v17 in t6 do
                local _ = v16 - 1
                local ClientPickupAttemptTime = v17:GetAttribute("ClientPickupAttemptTime")

                if (ClientPickupAttemptTime == nil or tick() - ClientPickupAttemptTime > v1.PickupPerItemCooldown) == true then
                    n3 += 1
                    t7[n3] = v17
                end
            end

            local function v18(p13) -- line: 201
                -- upvalues: Players (copy), InventoryUtil (copy), getItemMeta (copy), ShopUtil (copy)
                getItemMeta(p13.Name)

                local v19 = ShopUtil:getMaxStackForPlayer(Players.LocalPlayer, p13.Name)

                if v19 ~= nil then
                    local v20 = InventoryUtil.getToolFromInventory(Players.LocalPlayer, p13.Name)

                    if (if v20 == nil then v20 else v20.amount) ~= nil and v19 <= v20.amount then
                        return false
                    end
                end

                return true
            end

            local t8 = {}
            local n4 = 0

            for v21, v22 in t7 do
                local _ = v21 - 1

                getItemMeta(v22.Name)

                local v23 = ShopUtil:getMaxStackForPlayer(Players.LocalPlayer, v22.Name)
                local v24 = true

                if v23 ~= nil then
                    local v25 = InventoryUtil.getToolFromInventory(Players.LocalPlayer, v22.Name)

                    v24 = (if v25 == nil then v25 else v25.amount) == nil or not (v23 <= v25.amount)
                end

                if v24 == true then
                    n4 += 1
                    t8[n4] = v22
                end
            end

            local v26 = false
            local v27 = false
            local n5 = 0

            while true do
                if v27 then
                    n5 += 1
                else
                    v27 = true
                end

                if n5 < math.min(5, #t8) then
                    local v29 = t8[n5 + 1]

                    v29:SetAttribute("ClientPickupAttemptTime", tick())
                    default.Client:Get("PickupItemDrop"):CallServerAsync({
                        itemDrop = v29
                    }):andThen(function(p14) -- line: 247
                        -- upvalues: PrimaryPart (copy), v26 (ref), v29 (copy), AudioCategory (copy), AudioManager (copy), getItemMeta (copy), GameSound (copy)
                        if p14 and not v26 then
                            AudioManager:playAudio(GameSound.PICKUP_ITEM_DROP)

                            local pickUpOverlaySound = getItemMeta(v29.Name).pickUpOverlaySound

                            if pickUpOverlaySound ~= "" and pickUpOverlaySound then
                                AudioManager:playAudio(pickUpOverlaySound, {
                                    volumeMultiplier = 0.9,
                                    position = PrimaryPart.Position,
                                    category = AudioCategory.GAMEPLAY
                                })
                            end

                            v26 = true
                        end
                    end)
                    continue
                end

                break
            end
        end
    end
end

return {
    ItemDropController = KnitClient.CreateController(self.new())
}
