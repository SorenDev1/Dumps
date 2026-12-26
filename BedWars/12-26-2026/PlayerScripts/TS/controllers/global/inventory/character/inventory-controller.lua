-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, StarterGui, Workspace = services.Players, services.StarterGui, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "collection", "collection-util").CollectionTagAdded
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "InventoryController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: Maid (copy), StarterGui (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "InventoryController"
    p1.playerMaid = Maid.new()
    task.spawn(function() -- line: 42
        -- upvalues: StarterGui (copy)
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
    end)
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: Flamework (copy), KnitClient2 (copy), Players (copy), ClientStore (copy), BedwarsAppIds (copy), getItemMeta (copy), PlaceUtil (copy)
    ClientStore.changed:connect(function(p3, p4) -- line: 47
        -- upvalues: p2 (copy), Players (copy)
        if p3.Inventory.observedPlayer and p3.Inventory.observedPlayer ~= p4.Inventory.observedPlayer then
            local observedPlayer = p3.Inventory.observedPlayer

            task.spawn(function() -- line: 50
                -- upvalues: observedPlayer (copy), p2 (copy), Players (copy)
                p2:hookObservedPlayer(Players.LocalPlayer, observedPlayer)
            end)
        end
    end)

    local observedPlayer = ClientStore:getState().Inventory.observedPlayer

    if observedPlayer then
        p2:hookObservedPlayer(Players.LocalPlayer, observedPlayer)
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        actionId = "inventory-toggle",
        action = "Inventory",
        priority = -1,
        boundFunction = function(_, p6, _) -- boundFunction | line: 63
            -- upvalues: Flamework (copy), KnitClient2 (copy), BedwarsAppIds (copy), PlaceUtil (copy)
            if p6 == Enum.UserInputState.Begin then
                if PlaceUtil.isLobbyServer() then
                    local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

                    if v4:isAppOpen(BedwarsAppIds.INVENTORY) then
                        v4:closeApp(BedwarsAppIds.INVENTORY)
                    else
                        v4:openApp(BedwarsAppIds.INVENTORY, {})
                    end
                elseif PlaceUtil.isGameServer() then
                    if KnitClient2.Controllers.GamemodeController:isLocalPlayerInCreativeMode() then
                        KnitClient2.Controllers.GamemodeController:toggleCreativeInventory()
                    else
                        local v5 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")

                        if v5:isAppOpen(BedwarsAppIds.INVENTORY) then
                            v5:closeApp(BedwarsAppIds.INVENTORY)
                        else
                            v5:openApp(BedwarsAppIds.INVENTORY, {})
                        end
                    end
                end
            end
        end
    })

    local items = ClientStore:getState().Inventory.observedInventory.inventory.items
    local n1 = 0
    local v6 = false

    while true do
        if v6 then
            n1 += 1
        else
            v6 = true
        end

        if n1 < 9 and n1 < #items then
            ClientStore:dispatch({
                type = "InventoryAddToHotbar",
                item = items[n1 + 1],
                slot = n1
            })
            continue
        end

        break
    end

    for _, v7 in ClientStore:getState().Inventory.observedInventory.inventory.items do
        local v8 = getItemMeta(v7.itemType)

        if v8.armor and ClientStore:getState().Inventory.observedInventory.inventory.armor[v8.armor.slot + 1] == "empty" then
            ClientStore:dispatch({
                type = "InventorySetArmorItem",
                armorSlot = v8.armor.slot,
                item = v7
            })
        end

        if v8.backpack and ClientStore:getState().Inventory.observedInventory.inventory.backpack == nil then
            ClientStore:dispatch({
                type = "InventorySetBackpack",
                item = v7
            })
        end
    end

    p2:inventoryReplication()
end

function self.inventoryReplication(_) -- line: 132
    -- upvalues: v1 (copy), default (copy), Maid (copy), Players (copy), Workspace (copy), CollectionTagAdded (copy), InventoryEntity (copy), ArmorSlot (copy)
    CollectionTagAdded("inventory-entity", function(p9) -- line: 133
        -- upvalues: v1 (copy), default (copy), Maid (copy), Players (copy), Workspace (copy), InventoryEntity (copy), ArmorSlot (copy)
        if Players.LocalPlayer.Name == p9.Name then
            return nil
        end

        local v9 = Maid.new()
        local v10 = InventoryEntity.new(p9)

        if not v10 then
            error("Failed to find entity during client entity replication.")
        end

        local HandInvItem = v10:waitForEquippedValue("HandInvItem")

        if if HandInvItem == nil then HandInvItem else HandInvItem:IsA("ObjectValue") then
            local Value = HandInvItem.Value

            if Value then
                v10:equipItem(Value)
            else
                v10:unequipItemInHand()
            end

            v9:GiveTask(HandInvItem.Changed:Connect(function(p10) -- line: 169
                -- upvalues: v10 (copy)
                if p10 then
                    v10:equipItem(p10)
                else
                    v10:unequipItemInHand()
                end
            end))

            local n2 = 0
            local v11 = false

            while true do
                local v12 = n2

                if v11 then
                    n2 += 1
                    v12 = n2
                else
                    v11 = true
                end

                if not (n2 < #v1.values(ArmorSlot)) then
                    break
                end

                local v13 = v10:waitForEquippedValue("ArmorInvItem_" .. tostring(n2))

                if if v13 == nil then v13 else v13:IsA("ObjectValue") then
                    local function v14(p11, p12) -- line: 204
                        -- upvalues: v10 (copy)
                        if not p12 then
                            v10:unequipArmorSlot(p11)

                            return
                        end

                        local v15 = v10:getPlayer()

                        if v15 ~= nil then
                            v15 = v15:GetAttribute("ArmorTrimType")
                        end

                        local v16 = v10:getPlayer()

                        if v16 ~= nil then
                            v16 = v16:GetAttribute("ArmorTrimColor")
                        end

                        local v17 = v10:getPlayer()

                        if v17 ~= nil then
                            v17 = v17:GetAttribute("ArmorTrimEffectRank")
                        end

                        v10:equipArmorItem(p12, p11, if v15 and v16 ~= nil and v17 ~= nil then {
                            type = v15,
                            color = v16,
                            effectRank = v17
                        } else nil)
                    end

                    v14(n2, v13.Value)
                    v9:GiveTask(v13.Changed:Connect(function(p13) -- line: 231
                        -- upvalues: v12 (ref), v14 (copy)
                        return v14(v12, p13)
                    end))
                    n2 = v12
                else
                    local v18 = v10:getPlayer()

                    if (not v18 or v18.Character == p9) and p9:IsDescendantOf(Workspace) then
                        default.Warn("[InventoryController] ArmorInvItem_" .. tostring(n2) .. " was not available for " .. p9.Name .. ".")
                    end
                end
            end

            local BedWarsBackpackSlot = v10:waitForEquippedValue("BedWarsBackpackSlot")

            if if BedWarsBackpackSlot == nil then BedWarsBackpackSlot else BedWarsBackpackSlot:IsA("ObjectValue") then
                local Value = BedWarsBackpackSlot.Value

                if Value then
                    v10:equipBackpack(Value)
                else
                    v10:unequipBackpackSlot()
                end

                v9:GiveTask(BedWarsBackpackSlot.Changed:Connect(function(_) -- line: 254
                    -- upvalues: v10 (copy), BedWarsBackpackSlot (copy)
                    local Value = BedWarsBackpackSlot.Value

                    if Value then
                        v10:equipBackpack(Value)
                    else
                        v10:unequipBackpackSlot()
                    end
                end))
                v9:GiveTask(p9.AncestryChanged:Connect(function(_, p16) -- line: 257
                    -- upvalues: v9 (copy)
                    if p16 == nil then
                        v9:DoCleaning()
                    end
                end))

                return
            end

            default.Warn("[InventoryController] BedWarsBackpackSlot was not available for " .. p9.Name .. ".")
        else
            local v19 = v10:getPlayer()

            if not ((not v19 or v19.Character == p9) and p9:IsDescendantOf(Workspace)) then
                return nil
            end

            default.Warn("[InventoryController] HandInvItem was not available for " .. p9.Name .. ".")
        end

        return nil
    end)
end

function self.hookObservedPlayer(p17, _, p19) -- line: 264
    -- upvalues: Maid (copy), ClientSyncEvents (copy), ClientStore (copy), InventoryEntity (copy)
    p17.playerMaid:DoCleaning()

    local t5 = {}
    local v20 = Maid.new()

    local function v21(p20) -- line: 268
        -- upvalues: t5 (copy), v20 (copy), Maid (copy), ClientSyncEvents (copy), ClientStore (copy)
        t5[p20] = true

        local v22 = Maid.new()

        v20:GiveTask(v22)
        v22:GiveTask(p20:GetAttributeChangedSignal("Amount"):Connect(function() -- line: 273
            -- upvalues: p20 (copy), ClientStore (copy)
            ClientStore:dispatch({
                type = "InventorySetItemAmount",
                tool = p20,
                amount = p20:GetAttribute("Amount")
            })
        end))
        v22:GiveTask(p20.AncestryChanged:Connect(function(_, p22) -- line: 280
            -- upvalues: p20 (copy), v22 (copy), ClientSyncEvents (copy)
            if p22 == nil then
                ClientSyncEvents.ItemRemoved:fire(p20.Name)
                v22:DoCleaning()
            end
        end))
        v22:GiveTask(function() -- line: 286
            -- upvalues: p20 (copy), t5 (copy), ClientStore (copy)
            t5[p20] = nil
            ClientStore:dispatch({
                type = "InventoryRemoveItem",
                tool = p20
            })
        end)
        task.spawn(function() -- line: 296
            -- upvalues: p20 (copy), ClientSyncEvents (copy)
            ClientSyncEvents.ItemAdded:fire(p20)
        end)

        return v22
    end

    local function v23(p23) -- line: 301
        -- upvalues: t5 (copy), v20 (copy), v21 (copy), Maid (copy), ClientStore (copy), InventoryEntity (copy)
        v20:DoCleaning()

        local v24 = InventoryEntity.new(p23)

        if not v24 then
            error("character not found!")
        end

        local function v25(p24) -- line: 308
            -- upvalues: t5 (copy), v20 (copy), v21 (copy), ClientStore (copy)
            for _, child in p24:GetChildren() do
                if t5[child] == nil then
                    ClientStore:dispatch({
                        type = "InventoryAddItem",
                        tool = child
                    })
                    v21(child)
                end
            end

            v20:GiveTask(p24.ChildAdded:Connect(function(p25) -- line: 318
                -- upvalues: t5 (copy), v21 (copy), ClientStore (copy)
                if t5[p25] == nil then
                    ClientStore:dispatch({
                        type = "InventoryAddItem",
                        tool = p25
                    })
                    v21(p25)
                end
            end))
        end

        local v26 = v24:getInventoryFolder()

        if v26 then
            v25(v26)
        end

        v20:GiveTask(v24:inventoryFolderAddedEvent(function(p26) -- line: 333
            -- upvalues: v25 (copy)
            v25(p26)
        end))
        v20:GiveTask(p23.AncestryChanged:Connect(function(_, p28) -- line: 336
            -- upvalues: v20 (copy)
            if p28 == nil then
                v20:DoCleaning()
            end
        end))
        v20:GiveTask(function() -- line: 341
        end)

        local v27 = Maid.new()

        local function v28(p29) -- line: 347
            -- upvalues: v27 (copy), ClientStore (copy)
            for _, child in p29:GetChildren() do
                if child:IsA("Accessory") then
                    ClientStore:dispatch({
                        type = "ChestAddItem",
                        itemInstance = child
                    })
                    v27:GiveTask(child:GetAttributeChangedSignal("Amount"):Connect(function() -- line: 349
                        -- upvalues: child (copy), ClientStore (copy)
                        ClientStore:dispatch({
                            type = "ChestItemSetAmount",
                            itemInstance = child,
                            amount = child:GetAttribute("Amount")
                        })
                    end))
                end
            end

            v27:GiveTask(p29.ChildAdded:Connect(function(p30) -- line: 366
                -- upvalues: v27 (copy), ClientStore (copy)
                if not p30:IsA("Accessory") then
                    return
                end

                ClientStore:dispatch({
                    type = "ChestAddItem",
                    itemInstance = p30
                })
                v27:GiveTask(p30:GetAttributeChangedSignal("Amount"):Connect(function() -- line: 349
                    -- upvalues: p30 (copy), ClientStore (copy)
                    ClientStore:dispatch({
                        type = "ChestItemSetAmount",
                        itemInstance = p30,
                        amount = p30:GetAttribute("Amount")
                    })
                end))
            end))
            v27:GiveTask(p29.ChildRemoved:Connect(function(p31) -- line: 375
                -- upvalues: ClientStore (copy)
                ClientStore:dispatch({
                    type = "ChestRemoveItem",
                    itemInstance = p31
                })
            end))
        end

        v20:GiveTask(function() -- line: 388
            -- upvalues: v27 (copy), ClientStore (copy)
            v27:DoCleaning()
            ClientStore:dispatch({
                type = "ChestClear"
            })
        end)

        local ObservedChestFolder = p23:FindFirstChild("ObservedChestFolder")

        if if ObservedChestFolder == nil then ObservedChestFolder else ObservedChestFolder:IsA("ObjectValue") then
            if ObservedChestFolder.Value then
                v28(ObservedChestFolder.Value)
            end

            v20:GiveTask(ObservedChestFolder.Changed:Connect(function(p32) -- line: 395
                -- upvalues: v27 (copy), v28 (copy), ClientStore (copy)
                if p32 then
                    v28(p32)
                else
                    v27:DoCleaning()
                    ClientStore:dispatch({
                        type = "ChestClear"
                    })
                end
            end))
        else
            v20:GiveTask(p23.ChildAdded:Connect(function(p33) -- line: 411
                -- upvalues: v27 (copy), v28 (copy), v20 (copy), ClientStore (copy)
                if p33.Name == "ObservedChestFolder" and p33:IsA("ObjectValue") then
                    if p33.Value then
                        v28(p33.Value)
                    end

                    v20:GiveTask(p33.Changed:Connect(function(p34) -- line: 395
                        -- upvalues: v27 (copy), v28 (copy), ClientStore (copy)
                        if p34 then
                            v28(p34)
                        else
                            v27:DoCleaning()
                            ClientStore:dispatch({
                                type = "ChestClear"
                            })
                        end
                    end))
                end
            end))
        end
    end

    p17.playerMaid:GiveTask(p19.CharacterAdded:Connect(function(p35) -- line: 418
        -- upvalues: v23 (copy)
        v23(p35)
    end))

    if p19.Character then
        v23(p19.Character)
    end

    p17.playerMaid:GiveTask(function() -- line: 424
        -- upvalues: v20 (copy)
        v20:DoCleaning()
    end)
end

function self.setObservedPlayer(_, p37) -- line: 428
    -- upvalues: ClientStore (copy)
    ClientStore:dispatch({
        type = "SetObservedPlayer",
        observedPlayer = p37
    })
end

function self.getEquippedArmor(_, p39) -- line: 434
    -- upvalues: ClientStore (copy), getItemMeta (copy)
    p39 = p39 or ClientStore:getState().Inventory.observedInventory.inventory.armor

    local function v30(p40, p41) -- line: 436
        -- upvalues: getItemMeta (copy)
        if p41 ~= "empty" then
            local v31 = getItemMeta(p41.itemType)

            if v31.armor then
                p40[v31.armor.slot] = p41.itemType
            end
        end

        return p40
    end

    local t6 = {}

    for i = 1, #p39 do
        local v32 = p39[i]
        local _ = i - 1

        if v32 ~= "empty" then
            local v33 = getItemMeta(v32.itemType)

            if v33.armor then
                t6[v33.armor.slot] = v32.itemType
            end
        end
    end

    return t6
end

return {
    InventoryController = KnitClient.CreateController(self.new())
}
