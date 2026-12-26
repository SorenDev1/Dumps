-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GamepadAction, WatchPlayer, WatchPlayerCharacter = out.GamepadAction, out.WatchPlayer, out.WatchPlayerCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players = services.ContextActionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AppConfiguration = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "apps").AppConfiguration
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local inventorySlotToItem = RuntimeLib.import(script, script.Parent.Parent, "inventory", "inventory-slot-to-item").inventorySlotToItem
local HotbarApp = RuntimeLib.import(script, script.Parent, "ui", "hotbar-app").HotbarApp
local t1 = {
    "HotbarSlot1",
    "HotbarSlot2",
    "HotbarSlot3",
    "HotbarSlot4",
    "HotbarSlot5",
    "HotbarSlot6",
    "HotbarSlot7",
    "HotbarSlot8",
    "HotbarSlot9"
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "HotbarController"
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
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HotbarController"
    p1.maid = Maid.new()
    p1.hotbarHiddenIds = {}
end

function self.KnitStart(p2) -- line: 46
    -- upvalues: RuntimeLib (copy), Flamework (copy), GamepadAction (copy), WatchPlayer (copy), WatchPlayerCharacter (copy), v1 (copy), Maid (copy), ContextActionService (copy), Players (copy), ClientSyncEvents (copy), AppConfiguration (copy), ClientStore (copy), EntityUtil (copy), ArmorSlot (copy), inventorySlotToItem (copy), t1 (copy)
    WatchPlayer(function(p3) -- line: 48
        -- upvalues: p2 (copy), Players (copy)
        if p3.UserId == Players.LocalPlayer.UserId then
            p2:mountHotbar()
        end
    end)
    Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 54
        -- upvalues: p2 (copy)
        p2:mountHotbar()
    end)

    local function v4(p4) -- line: 58
        -- upvalues: p2 (copy), Flamework (copy), AppConfiguration (copy), ClientStore (copy)
        local v5 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
            action = p4,
            actionId = "keyboard-" .. p4,
            boundFunction = function(p5, p6, _) -- boundFunction | line: 62
                -- upvalues: p2 (copy), Flamework (copy), AppConfiguration (copy), ClientStore (copy)
                if #p2.hotbarHiddenIds ~= 0 then
                    return Enum.ContextActionResult.Pass
                end

                local v7 = tonumber(string.split(p5, "HotbarSlot")[2])

                if v7 == nil then
                    v7 = 1
                end

                local v8 = v7 - 1

                if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(AppConfiguration.INVENTORY) or Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(AppConfiguration.CHEST_INVENTORY) then
                    if p6 ~= Enum.UserInputState.Begin or not Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):swapHoveredToHotbar(v8) then
                        return Enum.ContextActionResult.Pass
                    end

                    return Enum.ContextActionResult.Sink
                end

                if p6 == Enum.UserInputState.Begin then
                    ClientStore:dispatch({
                        type = "InventorySelectHotbarSlot",
                        slot = v8
                    })

                    return Enum.ContextActionResult.Sink
                end
            end,
            priority = Enum.ContextActionPriority.High.Value
        })

        p2.maid:GiveTask(v5)
    end

    for v9, v10 in t1 do
        v4(v10, v9 - 1, t1)
    end

    ContextActionService:BindAction("hotbar-gamepad", function(_, p9, p10) -- line: 92
        -- upvalues: p2 (copy), Flamework (copy), GamepadAction (copy), AppConfiguration (copy), ClientStore (copy)
        if #p2.hotbarHiddenIds ~= 0 then
            return nil
        end

        if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(AppConfiguration.INVENTORY) or Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(AppConfiguration.CHEST_INVENTORY) then
            return Enum.ContextActionResult.Pass
        end

        if p9 ~= Enum.UserInputState.Begin then
            return
        end

        local hotbarSlot = ClientStore:getState().Inventory.observedInventory.hotbarSlot

        if p10.KeyCode == GamepadAction.HotbarRight then
            hotbarSlot = math.clamp(hotbarSlot + 1, 0, 8)
        elseif p10.KeyCode == GamepadAction.HotbarLeft then
            hotbarSlot = math.clamp(hotbarSlot - 1, 0, 8)
        end

        ClientStore:dispatch({
            type = "InventorySelectHotbarSlot",
            slot = hotbarSlot
        })
    end, false, GamepadAction.HotbarRight, GamepadAction.HotbarLeft)
    p2.maid:GiveTask(function() -- line: 112
        -- upvalues: ContextActionService (copy)
        ContextActionService:UnbindAction("hotbar-gamepad")
    end)

    local function v13(p11) -- line: 116
        -- upvalues: Players (copy), EntityUtil (copy)
        if p11.Inventory.observedPlayer == Players.LocalPlayer and p11.Inventory.observedPlayer.Character then
            local v14 = EntityUtil:getEntity(p11.Inventory.observedPlayer)

            if v14 and v14:isAlive() then
                local hand = p11.Inventory.observedInventory.inventory.hand

                if hand then
                    v14:equipItem(hand.tool)
                else
                    v14:unequipItemInHand()
                end
            end
        end
    end

    local function v15(p12, p13) -- line: 131
        -- upvalues: RuntimeLib (copy), Players (copy), ClientStore (copy), EntityUtil (copy), inventorySlotToItem (copy)
        if p12.Inventory.observedPlayer ~= Players.LocalPlayer then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if not Character then
            return nil
        end

        RuntimeLib.Promise.defer(function() -- line: 139
            -- upvalues: p13 (copy), Character (copy), Players (copy), ClientStore (copy), EntityUtil (copy), inventorySlotToItem (copy)
            local Inventory = ClientStore:getState().Inventory

            if Inventory.observedPlayer ~= Players.LocalPlayer or Players.LocalPlayer.Character ~= Character then
                return nil
            end

            local v16 = EntityUtil:getEntity(Players.LocalPlayer)

            if (if v16 == nil then v16 else v16:isAlive()) and Character:FindFirstChild("ArmorInvItem_" .. tostring(p13)) then
                local inventory = Inventory.observedInventory.inventory
                local slotSnapshot = Inventory.slotSnapshot

                if slotSnapshot ~= nil then
                    local v17

                    for v18, v19 in slotSnapshot.player.slots do
                        local _ = v18 - 1

                        if (v19.container == "armor" and v19.index == p13) == true then
                            v17 = v19
                            break
                        end

                        v17 = nil
                    end

                    slotSnapshot = v17
                end

                local v20 = if Inventory.slotSnapshot then inventorySlotToItem(slotSnapshot, inventory.items) else inventory.armor[p13 + 1]

                if not slotSnapshot or v20 then
                    local tool, v21, t5

                    if v20 and v20 ~= "empty" then
                        local ArmorTrimType = Players.LocalPlayer:GetAttribute("ArmorTrimType")
                        local ArmorTrimColor = Players.LocalPlayer:GetAttribute("ArmorTrimColor")
                        local ArmorTrimEffectRank = Players.LocalPlayer:GetAttribute("ArmorTrimEffectRank")

                        tool = v20.tool
                        v21 = p13

                        if ArmorTrimType and ArmorTrimColor ~= nil and ArmorTrimEffectRank ~= nil then
                            t5 = {
                                type = ArmorTrimType,
                                color = ArmorTrimColor,
                                effectRank = ArmorTrimEffectRank
                            }
                        end

                        v16:equipArmorItem(tool, v21, t5)

                        return
                    end

                    v16:unequipArmorSlot(p13)
                end
            end

            return nil
        end)
    end

    local function v22(p14) -- line: 194
        -- upvalues: RuntimeLib (copy), Players (copy), ClientStore (copy), EntityUtil (copy), inventorySlotToItem (copy)
        if p14.Inventory.observedPlayer ~= Players.LocalPlayer then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if not Character then
            return nil
        end

        RuntimeLib.Promise.defer(function() -- line: 202
            -- upvalues: Character (copy), Players (copy), ClientStore (copy), EntityUtil (copy), inventorySlotToItem (copy)
            local Inventory = ClientStore:getState().Inventory

            if Inventory.observedPlayer ~= Players.LocalPlayer or Players.LocalPlayer.Character ~= Character then
                return nil
            end

            local v23 = EntityUtil:getEntity(Players.LocalPlayer)

            if not (if v23 == nil then v23 else v23:isAlive()) or not Character:FindFirstChild("BedWarsBackpackSlot") then
                return nil
            end

            local inventory = Inventory.observedInventory.inventory
            local slotSnapshot = Inventory.slotSnapshot

            if slotSnapshot ~= nil then
                local slots = slotSnapshot.player.slots

                local function v24(p15) -- line: 223
                    return p15.container == "backpack"
                end

                slotSnapshot = nil

                for v25, v26 in slots do
                    local _ = v25 - 1

                    if v26.container == "backpack" == true then
                        slotSnapshot = v26
                        break
                    end

                    slotSnapshot = nil
                end
            end

            local v27 = if Inventory.slotSnapshot then inventorySlotToItem(slotSnapshot, inventory.items) else inventory.backpack

            if slotSnapshot and not v27 then
                return nil
            end

            if v27 then
                v23:equipBackpack(v27.tool)
            else
                v23:unequipBackpackSlot()
            end
        end)
    end

    ClientStore.changed:connect(function(p16, p17) -- line: 249
        -- upvalues: v13 (copy), RuntimeLib (copy), Flamework (copy), v1 (copy), Players (copy), ClientSyncEvents (copy), ClientStore (copy), EntityUtil (copy), ArmorSlot (copy), inventorySlotToItem (copy)
        if p16.Inventory.observedPlayer == Players.LocalPlayer and p16.Inventory.observedInventory.hotbarSlot ~= p17.Inventory.observedInventory.hotbarSlot and p16.Inventory.slotSnapshot then
            local hotbarSlot = p16.Inventory.observedInventory.hotbarSlot

            task.defer(function() -- line: 253
                -- upvalues: hotbarSlot (copy), Flamework (copy)
                Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):transact({
                    operation = "select_hotbar",
                    target = {
                        container = "hotbar",
                        index = hotbarSlot
                    }
                })
            end)
        end

        local hand = p16.Inventory.observedInventory.inventory.hand

        if hand ~= nil then
            hand = hand.tool
        end

        local hand2 = p17.Inventory.observedInventory.inventory.hand

        if hand2 ~= nil then
            hand2 = hand2.tool
        end

        if hand ~= hand2 then
            v13(p16)
        end

        local v28 = false
        local n1 = 0

        while true do
            if v28 then
                n1 += 1
            else
                v28 = true
            end

            if not (n1 < #v1.values(ArmorSlot)) then
                break
            end

            if p16.Inventory.observedInventory.inventory.armor[n1 + 1] ~= p17.Inventory.observedInventory.inventory.armor[n1 + 1] and p16.Inventory.observedPlayer == Players.LocalPlayer then
                local Character = Players.LocalPlayer.Character

                if Character then
                    local defer = RuntimeLib.Promise.defer
                    local v29 = n1

                    defer(function() -- line: 139
                        -- upvalues: Character (copy), v29 (copy), Players (copy), ClientStore (copy), EntityUtil (copy), inventorySlotToItem (copy)
                        local Inventory = ClientStore:getState().Inventory

                        if Inventory.observedPlayer ~= Players.LocalPlayer or Players.LocalPlayer.Character ~= Character then
                            return nil
                        end

                        local v30 = EntityUtil:getEntity(Players.LocalPlayer)

                        if (if v30 == nil then v30 else v30:isAlive()) and Character:FindFirstChild("ArmorInvItem_" .. tostring(v29)) then
                            local inventory = Inventory.observedInventory.inventory
                            local slotSnapshot = Inventory.slotSnapshot

                            if slotSnapshot ~= nil then
                                local v31

                                for v32, v33 in slotSnapshot.player.slots do
                                    local _ = v32 - 1

                                    if (v33.container == "armor" and v33.index == v29) == true then
                                        v31 = v33
                                        break
                                    end

                                    v31 = nil
                                end

                                slotSnapshot = v31
                            end

                            local v34 = if Inventory.slotSnapshot then inventorySlotToItem(slotSnapshot, inventory.items) else inventory.armor[v29 + 1]

                            if not slotSnapshot or v34 then
                                local tool, v35, t6

                                if v34 and v34 ~= "empty" then
                                    local ArmorTrimType = Players.LocalPlayer:GetAttribute("ArmorTrimType")
                                    local ArmorTrimColor = Players.LocalPlayer:GetAttribute("ArmorTrimColor")
                                    local ArmorTrimEffectRank = Players.LocalPlayer:GetAttribute("ArmorTrimEffectRank")

                                    tool = v34.tool
                                    v35 = v29

                                    if ArmorTrimType and ArmorTrimColor ~= nil and ArmorTrimEffectRank ~= nil then
                                        t6 = {
                                            type = ArmorTrimType,
                                            color = ArmorTrimColor,
                                            effectRank = ArmorTrimEffectRank
                                        }
                                    end

                                    v30:equipArmorItem(tool, v35, t6)

                                    return
                                end

                                v30:unequipArmorSlot(v29)
                            end
                        end

                        return nil
                    end)
                end
            end
        end

        if p16.Inventory.observedInventory.inventory.backpack == p17.Inventory.observedInventory.inventory.backpack then
            return
        end

        if p16.Inventory.observedPlayer == Players.LocalPlayer then
            local Character = Players.LocalPlayer.Character

            if Character then
                RuntimeLib.Promise.defer(function() -- line: 202
                    -- upvalues: Character (copy), Players (copy), ClientStore (copy), EntityUtil (copy), inventorySlotToItem (copy)
                    local Inventory = ClientStore:getState().Inventory

                    if Inventory.observedPlayer ~= Players.LocalPlayer or Players.LocalPlayer.Character ~= Character then
                        return nil
                    end

                    local v36 = EntityUtil:getEntity(Players.LocalPlayer)

                    if not (if v36 == nil then v36 else v36:isAlive()) or not Character:FindFirstChild("BedWarsBackpackSlot") then
                        return nil
                    end

                    local inventory = Inventory.observedInventory.inventory
                    local slotSnapshot = Inventory.slotSnapshot

                    if slotSnapshot ~= nil then
                        local slots = slotSnapshot.player.slots

                        local function v37(p18) -- line: 223
                            return p18.container == "backpack"
                        end

                        slotSnapshot = nil

                        for v38, v39 in slots do
                            local _ = v38 - 1

                            if v39.container == "backpack" == true then
                                slotSnapshot = v39
                                break
                            end

                            slotSnapshot = nil
                        end
                    end

                    local v40 = if Inventory.slotSnapshot then inventorySlotToItem(slotSnapshot, inventory.items) else inventory.backpack

                    if slotSnapshot and not v40 then
                        return nil
                    end

                    if v40 then
                        v36:equipBackpack(v40.tool)
                    else
                        v36:unequipBackpackSlot()
                    end
                end)
            end
        end

        local BackpackEquipEvent = ClientSyncEvents.BackpackEquipEvent
        local backpack = p16.Inventory.observedInventory.inventory.backpack

        if backpack ~= nil then
            backpack = backpack.itemType
        end

        BackpackEquipEvent:fire(backpack, Players.LocalPlayer, p16.Inventory.observedInventory.inventory.backpack)
    end)
    p2.maid:GiveTask(WatchPlayerCharacter(Players.LocalPlayer, function(p19, p20) -- line: 302
        -- upvalues: v13 (copy), RuntimeLib (copy), v1 (copy), Maid (copy), Players (copy), ClientStore (copy), EntityUtil (copy), ArmorSlot (copy), inventorySlotToItem (copy)
        if Players.LocalPlayer.Character ~= p19 then
            return nil
        end

        local v41 = Maid.new()

        p20:GiveTask(v41)

        local v42 = true
        local v43 = false

        v41:GiveTask(function() -- line: 310
            -- upvalues: v42 (ref)
            v42 = false

            return v42
        end)

        local function v44() -- line: 314
            -- upvalues: p19 (copy), v41 (copy), v42 (ref), v43 (ref), v13 (copy), RuntimeLib (copy), v1 (copy), Players (copy), ClientStore (copy), EntityUtil (copy), ArmorSlot (copy), inventorySlotToItem (copy)
            if not v42 or v43 then
                return nil
            end

            v43 = true
            task.defer(function() -- line: 319
                -- upvalues: p19 (copy), v41 (copy), v42 (ref), v43 (ref), v13 (copy), RuntimeLib (copy), v1 (copy), Players (copy), ClientStore (copy), EntityUtil (copy), ArmorSlot (copy), inventorySlotToItem (copy)
                v43 = false

                if not v42 or Players.LocalPlayer.Character ~= p19 then
                    return nil
                end

                local v46 = EntityUtil:getEntity(Players.LocalPlayer)

                if v46 ~= nil then
                    v46 = v46:isAlive()
                end

                if not v46 then
                    return nil
                end

                for _, v47 in { "HandInvItem", "ArmorInvItem_0", "ArmorInvItem_1", "ArmorInvItem_2", "BedWarsBackpackSlot" } do
                    local v48 = p19:FindFirstChild(v47)

                    if v48 ~= nil then
                        v48 = v48:IsA("ObjectValue")
                    end

                    if not v48 then
                        return nil
                    end
                end

                v41:DoCleaning()

                local v49 = ClientStore:getState()

                v13(v49)

                local n2 = 0
                local v50 = false

                while true do
                    if v50 then
                        n2 += 1
                    else
                        v50 = true
                    end

                    if not (n2 < #v1.values(ArmorSlot)) then
                        break
                    end

                    if v49.Inventory.observedPlayer == Players.LocalPlayer then
                        local Character = Players.LocalPlayer.Character

                        if Character then
                            local defer = RuntimeLib.Promise.defer
                            local v51 = n2

                            defer(function() -- line: 139
                                -- upvalues: Character (copy), v51 (copy), Players (copy), ClientStore (copy), EntityUtil (copy), inventorySlotToItem (copy)
                                local Inventory = ClientStore:getState().Inventory

                                if Inventory.observedPlayer ~= Players.LocalPlayer or Players.LocalPlayer.Character ~= Character then
                                    return nil
                                end

                                local v52 = EntityUtil:getEntity(Players.LocalPlayer)
                                local v53 = not (if v52 == nil then v52 else v52:isAlive())

                                if not v53 then
                                    v53 = not Character:FindFirstChild("ArmorInvItem_" .. tostring(v51))
                                end

                                if not v53 then
                                    local inventory = Inventory.observedInventory.inventory
                                    local slotSnapshot = Inventory.slotSnapshot

                                    if slotSnapshot ~= nil then
                                        local v54

                                        for v55, v56 in slotSnapshot.player.slots do
                                            local _ = v55 - 1

                                            if (v56.container == "armor" and v56.index == v51) == true then
                                                v54 = v56
                                                break
                                            end

                                            v54 = nil
                                        end

                                        slotSnapshot = v54
                                    end

                                    local v57 = if Inventory.slotSnapshot then inventorySlotToItem(slotSnapshot, inventory.items) else inventory.armor[v51 + 1]

                                    if not slotSnapshot or v57 then
                                        local tool, v58, t7

                                        if v57 and v57 ~= "empty" then
                                            local ArmorTrimType = Players.LocalPlayer:GetAttribute("ArmorTrimType")
                                            local ArmorTrimColor = Players.LocalPlayer:GetAttribute("ArmorTrimColor")
                                            local ArmorTrimEffectRank = Players.LocalPlayer:GetAttribute("ArmorTrimEffectRank")

                                            tool = v57.tool
                                            v58 = v51

                                            if ArmorTrimType and ArmorTrimColor ~= nil and ArmorTrimEffectRank ~= nil then
                                                t7 = {
                                                    type = ArmorTrimType,
                                                    color = ArmorTrimColor,
                                                    effectRank = ArmorTrimEffectRank
                                                }
                                            end

                                            v52:equipArmorItem(tool, v58, t7)

                                            return
                                        end

                                        v52:unequipArmorSlot(v51)
                                    end
                                end

                                return nil
                            end)
                        end
                    end
                end

                if v49.Inventory.observedPlayer == Players.LocalPlayer then
                    local Character = Players.LocalPlayer.Character

                    if Character then
                        RuntimeLib.Promise.defer(function() -- line: 202
                            -- upvalues: Character (copy), Players (copy), ClientStore (copy), EntityUtil (copy), inventorySlotToItem (copy)
                            local Inventory = ClientStore:getState().Inventory

                            if Inventory.observedPlayer ~= Players.LocalPlayer or Players.LocalPlayer.Character ~= Character then
                                return nil
                            end

                            local v59 = EntityUtil:getEntity(Players.LocalPlayer)

                            if not (if v59 == nil then v59 else v59:isAlive()) or not Character:FindFirstChild("BedWarsBackpackSlot") then
                                return nil
                            end

                            local inventory = Inventory.observedInventory.inventory
                            local slotSnapshot = Inventory.slotSnapshot

                            if slotSnapshot ~= nil then
                                local slots = slotSnapshot.player.slots

                                local function v60(p21) -- line: 223
                                    return p21.container == "backpack"
                                end

                                slotSnapshot = nil

                                for v61, v62 in slots do
                                    local _ = v61 - 1

                                    if v62.container == "backpack" == true then
                                        slotSnapshot = v62
                                        break
                                    end

                                    slotSnapshot = nil
                                end
                            end

                            local v63 = if Inventory.slotSnapshot then inventorySlotToItem(slotSnapshot, inventory.items) else inventory.backpack

                            if slotSnapshot and not v63 then
                                return nil
                            end

                            if v63 then
                                v59:equipBackpack(v63.tool)
                            else
                                v59:unequipBackpackSlot()
                            end
                        end)
                    end
                end
            end)
        end

        v41:GiveTask(p19.ChildAdded:Connect(function(p22) -- line: 367
            -- upvalues: p19 (copy), v41 (copy), v42 (ref), v43 (ref), v44 (copy), v13 (copy), RuntimeLib (copy), v1 (copy), Players (copy), ClientStore (copy), EntityUtil (copy), ArmorSlot (copy), inventorySlotToItem (copy)
            if p22:IsA("Humanoid") then
                v41:GiveTask(p22.HealthChanged:Connect(v44))
            end

            if not v42 or v43 then
                return
            end

            v43 = true
            task.defer(function() -- line: 319
                -- upvalues: p19 (copy), v41 (copy), v42 (ref), v43 (ref), v13 (copy), RuntimeLib (copy), v1 (copy), Players (copy), ClientStore (copy), EntityUtil (copy), ArmorSlot (copy), inventorySlotToItem (copy)
                v43 = false

                if not v42 or Players.LocalPlayer.Character ~= p19 then
                    return nil
                end

                local v64 = EntityUtil:getEntity(Players.LocalPlayer)

                if v64 ~= nil then
                    v64 = v64:isAlive()
                end

                if not v64 then
                    return nil
                end

                for _, v65 in { "HandInvItem", "ArmorInvItem_0", "ArmorInvItem_1", "ArmorInvItem_2", "BedWarsBackpackSlot" } do
                    local v66 = p19:FindFirstChild(v65)

                    if v66 ~= nil then
                        v66 = v66:IsA("ObjectValue")
                    end

                    if not v66 then
                        return nil
                    end
                end

                v41:DoCleaning()

                local v67 = ClientStore:getState()

                v13(v67)

                local n3 = 0
                local v68 = false

                while true do
                    if v68 then
                        n3 += 1
                    else
                        v68 = true
                    end

                    if not (n3 < #v1.values(ArmorSlot)) then
                        break
                    end

                    if v67.Inventory.observedPlayer == Players.LocalPlayer then
                        local Character = Players.LocalPlayer.Character

                        if Character then
                            local defer = RuntimeLib.Promise.defer
                            local v69 = n3

                            defer(function() -- line: 139
                                -- upvalues: Players (copy), ClientStore (copy), EntityUtil (copy), inventorySlotToItem (copy), Character (copy), v69 (copy)
                                local Inventory = ClientStore:getState().Inventory

                                if Inventory.observedPlayer ~= Players.LocalPlayer or Players.LocalPlayer.Character ~= Character then
                                    return nil
                                end

                                local v70 = EntityUtil:getEntity(Players.LocalPlayer)
                                local v71 = not (if v70 == nil then v70 else v70:isAlive())

                                if not v71 then
                                    v71 = not Character:FindFirstChild("ArmorInvItem_" .. tostring(v69))
                                end

                                if not v71 then
                                    local inventory = Inventory.observedInventory.inventory
                                    local slotSnapshot = Inventory.slotSnapshot

                                    if slotSnapshot ~= nil then
                                        local v72

                                        for v73, v74 in slotSnapshot.player.slots do
                                            local _ = v73 - 1

                                            if (v74.container == "armor" and v74.index == v69) == true then
                                                v72 = v74
                                                break
                                            end

                                            v72 = nil
                                        end

                                        slotSnapshot = v72
                                    end

                                    local v75 = if Inventory.slotSnapshot then inventorySlotToItem(slotSnapshot, inventory.items) else inventory.armor[v69 + 1]

                                    if not slotSnapshot or v75 then
                                        local tool, v76, t8

                                        if v75 and v75 ~= "empty" then
                                            local ArmorTrimType = Players.LocalPlayer:GetAttribute("ArmorTrimType")
                                            local ArmorTrimColor = Players.LocalPlayer:GetAttribute("ArmorTrimColor")
                                            local ArmorTrimEffectRank = Players.LocalPlayer:GetAttribute("ArmorTrimEffectRank")

                                            tool = v75.tool
                                            v76 = v69

                                            if ArmorTrimType and ArmorTrimColor ~= nil and ArmorTrimEffectRank ~= nil then
                                                t8 = {
                                                    type = ArmorTrimType,
                                                    color = ArmorTrimColor,
                                                    effectRank = ArmorTrimEffectRank
                                                }
                                            end

                                            v70:equipArmorItem(tool, v76, t8)

                                            return
                                        end

                                        v70:unequipArmorSlot(v69)
                                    end
                                end

                                return nil
                            end)
                        end
                    end
                end

                if v67.Inventory.observedPlayer == Players.LocalPlayer then
                    local Character = Players.LocalPlayer.Character

                    if Character then
                        RuntimeLib.Promise.defer(function() -- line: 202
                            -- upvalues: Players (copy), ClientStore (copy), EntityUtil (copy), inventorySlotToItem (copy), Character (copy)
                            local Inventory = ClientStore:getState().Inventory

                            if Inventory.observedPlayer ~= Players.LocalPlayer or Players.LocalPlayer.Character ~= Character then
                                return nil
                            end

                            local v77 = EntityUtil:getEntity(Players.LocalPlayer)

                            if not (if v77 == nil then v77 else v77:isAlive()) or not Character:FindFirstChild("BedWarsBackpackSlot") then
                                return nil
                            end

                            local inventory = Inventory.observedInventory.inventory
                            local slotSnapshot = Inventory.slotSnapshot

                            if slotSnapshot ~= nil then
                                local slots = slotSnapshot.player.slots

                                local function v78(p23) -- line: 223
                                    return p23.container == "backpack"
                                end

                                slotSnapshot = nil

                                for v79, v80 in slots do
                                    local _ = v79 - 1

                                    if v80.container == "backpack" == true then
                                        slotSnapshot = v80
                                        break
                                    end

                                    slotSnapshot = nil
                                end
                            end

                            local v81 = if Inventory.slotSnapshot then inventorySlotToItem(slotSnapshot, inventory.items) else inventory.backpack

                            if slotSnapshot and not v81 then
                                return nil
                            end

                            if v81 then
                                v77:equipBackpack(v81.tool)
                            else
                                v77:unequipBackpackSlot()
                            end
                        end)
                    end
                end
            end)
        end))
        v41:GiveTask(p19:GetAttributeChangedSignal("Health"):Connect(v44))
        v41:GiveTask(p19:GetAttributeChangedSignal("Dead"):Connect(v44))
        v41:GiveTask(p19.AncestryChanged:Connect(v44))

        for v82, child in (p19:GetChildren()) do
            local _ = v82 - 1

            if child:IsA("Humanoid") then
                v41:GiveTask(child.HealthChanged:Connect(v44))
            end
        end

        if not v42 or v43 then
            return
        end

        v43 = true
        task.defer(function() -- line: 319
            -- upvalues: p19 (copy), v41 (copy), v42 (ref), v43 (ref), v13 (copy), RuntimeLib (copy), v1 (copy), Players (copy), ClientStore (copy), EntityUtil (copy), ArmorSlot (copy), inventorySlotToItem (copy)
            v43 = false

            if not v42 or Players.LocalPlayer.Character ~= p19 then
                return nil
            end

            local v83 = EntityUtil:getEntity(Players.LocalPlayer)

            if v83 ~= nil then
                v83 = v83:isAlive()
            end

            if not v83 then
                return nil
            end

            for _, v84 in { "HandInvItem", "ArmorInvItem_0", "ArmorInvItem_1", "ArmorInvItem_2", "BedWarsBackpackSlot" } do
                local v85 = p19:FindFirstChild(v84)

                if v85 ~= nil then
                    v85 = v85:IsA("ObjectValue")
                end

                if not v85 then
                    return nil
                end
            end

            v41:DoCleaning()

            local v86 = ClientStore:getState()

            v13(v86)

            local n4 = 0
            local v87 = false

            while true do
                if v87 then
                    n4 += 1
                else
                    v87 = true
                end

                if not (n4 < #v1.values(ArmorSlot)) then
                    break
                end

                if v86.Inventory.observedPlayer == Players.LocalPlayer then
                    local Character = Players.LocalPlayer.Character

                    if Character then
                        local defer = RuntimeLib.Promise.defer
                        local v88 = n4

                        defer(function() -- line: 139
                            -- upvalues: Players (copy), ClientStore (copy), EntityUtil (copy), inventorySlotToItem (copy), Character (copy), v88 (copy)
                            local Inventory = ClientStore:getState().Inventory

                            if Inventory.observedPlayer ~= Players.LocalPlayer or Players.LocalPlayer.Character ~= Character then
                                return nil
                            end

                            local v89 = EntityUtil:getEntity(Players.LocalPlayer)
                            local v90 = not (if v89 == nil then v89 else v89:isAlive())

                            if not v90 then
                                v90 = not Character:FindFirstChild("ArmorInvItem_" .. tostring(v88))
                            end

                            if not v90 then
                                local inventory = Inventory.observedInventory.inventory
                                local slotSnapshot = Inventory.slotSnapshot

                                if slotSnapshot ~= nil then
                                    local v91

                                    for v92, v93 in slotSnapshot.player.slots do
                                        local _ = v92 - 1

                                        if (v93.container == "armor" and v93.index == v88) == true then
                                            v91 = v93
                                            break
                                        end

                                        v91 = nil
                                    end

                                    slotSnapshot = v91
                                end

                                local v94 = if Inventory.slotSnapshot then inventorySlotToItem(slotSnapshot, inventory.items) else inventory.armor[v88 + 1]

                                if not slotSnapshot or v94 then
                                    local tool, v95, t9

                                    if v94 and v94 ~= "empty" then
                                        local ArmorTrimType = Players.LocalPlayer:GetAttribute("ArmorTrimType")
                                        local ArmorTrimColor = Players.LocalPlayer:GetAttribute("ArmorTrimColor")
                                        local ArmorTrimEffectRank = Players.LocalPlayer:GetAttribute("ArmorTrimEffectRank")

                                        tool = v94.tool
                                        v95 = v88

                                        if ArmorTrimType and ArmorTrimColor ~= nil and ArmorTrimEffectRank ~= nil then
                                            t9 = {
                                                type = ArmorTrimType,
                                                color = ArmorTrimColor,
                                                effectRank = ArmorTrimEffectRank
                                            }
                                        end

                                        v89:equipArmorItem(tool, v95, t9)

                                        return
                                    end

                                    v89:unequipArmorSlot(v88)
                                end
                            end

                            return nil
                        end)
                    end
                end
            end

            if v86.Inventory.observedPlayer == Players.LocalPlayer then
                local Character = Players.LocalPlayer.Character

                if Character then
                    RuntimeLib.Promise.defer(function() -- line: 202
                        -- upvalues: Players (copy), ClientStore (copy), EntityUtil (copy), inventorySlotToItem (copy), Character (copy)
                        local Inventory = ClientStore:getState().Inventory

                        if Inventory.observedPlayer ~= Players.LocalPlayer or Players.LocalPlayer.Character ~= Character then
                            return nil
                        end

                        local v96 = EntityUtil:getEntity(Players.LocalPlayer)

                        if not (if v96 == nil then v96 else v96:isAlive()) or not Character:FindFirstChild("BedWarsBackpackSlot") then
                            return nil
                        end

                        local inventory = Inventory.observedInventory.inventory
                        local slotSnapshot = Inventory.slotSnapshot

                        if slotSnapshot ~= nil then
                            local slots = slotSnapshot.player.slots

                            local function v97(p24) -- line: 223
                                return p24.container == "backpack"
                            end

                            slotSnapshot = nil

                            for v98, v99 in slots do
                                local _ = v98 - 1

                                if v99.container == "backpack" == true then
                                    slotSnapshot = v99
                                    break
                                end

                                slotSnapshot = nil
                            end
                        end

                        local v100 = if Inventory.slotSnapshot then inventorySlotToItem(slotSnapshot, inventory.items) else inventory.backpack

                        if slotSnapshot and not v100 then
                            return nil
                        end

                        if v100 then
                            v96:equipBackpack(v100.tool)
                        else
                            v96:unequipBackpackSlot()
                        end
                    end)
                end
            end
        end)
    end))
end

function self.mountHotbar(p25) -- line: 381
    -- upvalues: CreateRoduxApp (copy), HotbarApp (copy)
    p25:unmountHotbar()

    if #p25.hotbarHiddenIds ~= 0 then
        return nil
    end

    p25.hotbar = CreateRoduxApp("hotbar", HotbarApp)
end

function self.unmountHotbar(p26) -- line: 388
    -- upvalues: src (copy)
    if p26.hotbar then
        src.unmount(p26.hotbar)
        p26.hotbar = nil
    end
end

function self.selectHotbarItemGroup(_, p28) -- line: 394
    -- upvalues: ClientStore (copy)
    ClientStore:dispatch({
        type = "InventorySelectHotbarItemGroup",
        itemGroup = p28
    })
end

function self.hideHotbar(p29, p30) -- line: 400
    table.insert(p29.hotbarHiddenIds, p30)
    p29:unmountHotbar()
end

function self.unhideHotbar(p31, p32) -- line: 406
    local hotbarHiddenIds = p31.hotbarHiddenIds
    local v101 = (table.find(hotbarHiddenIds, p32) or 0) - 1

    if v101 ~= -1 then
        table.remove(p31.hotbarHiddenIds, v101 + 1)
    end

    if #p31.hotbarHiddenIds == 0 then
        p31:mountHotbar()
    end
end

return {
    HotbarController = KnitClient.CreateController(self.new())
}
