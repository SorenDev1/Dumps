-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out")
local Reflect, Flamework = out.Reflect, out.Flamework
local out2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, DeviceUtil = out2.AudioManager, out2.DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, GamepadService, GuiService, Players = services.ContextActionService, services.GamepadService, services.GuiService, services.Players
local UserInputService = services.UserInputService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local getInventorySlotPreconditions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-slot-preconditions").getInventorySlotPreconditions
local predictInventorySlotAction = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-slot-prediction").predictInventorySlotAction
local InventorySlotError = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-slot-types").InventorySlotError
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local InventoryTouchSplitIndicator = RuntimeLib.import(script, script.Parent, "ui", "inventory-touch-split-indicator").InventoryTouchSplitIndicator

local function sameSlot(p1, p2) -- line: 37
    if p1.container == p2.container then
        return p1.index == p2.index
    end

    return false
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 43
        return "InventoryDraggingController"
    end
})

self.__index = self

function self.new(...) -- line: 48
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3) -- line: 52
    -- upvalues: RuntimeLib (copy), src (copy), LoggerProvider (copy)
    p3.slots = {}
    p3.inventoryRegions = {}
    p3.interactionVersion = 0
    p3.transactionQueue = RuntimeLib.Promise.resolve()
    p3.pending = {}
    p3.nextSeq = 0
    p3.touchInputSinks = {}
    p3.touchDragging = { src.createBinding(false) }
    p3.cursorRejected = false
    p3.rejectionVersion = 0
    p3.logger = LoggerProvider.getLogger("InventoryDraggingController")
end

function self.onStart(p4) -- line: 65
    -- upvalues: inspect (copy), ContextActionService (copy), GamepadService (copy), GuiService (copy), Players (copy), UserInputService (copy), ClientStore (copy), BedwarsAppIds (copy), default (copy)
    default.Client:GetNamespace("Inventory"):Get("SlotStateChanged"):Connect(function(p5) -- line: 67
        -- upvalues: p4 (copy)
        return p4:applySnapshot(p5)
    end)
    UserInputService.InputBegan:Connect(function(p6) -- line: 70
        -- upvalues: p4 (copy)
        if not (p4.press or p4.gameplayHotbarPress) then
            if not (p4:canInteract() or p4:isInventoryOpen() and (p6.UserInputType == Enum.UserInputType.MouseButton1 or p6.UserInputType == Enum.UserInputType.Touch)) then
                return nil
            end

            if p4:isInventoryOpen() then
                if p6.UserInputType ~= Enum.UserInputType.MouseButton1 and p6.UserInputType ~= Enum.UserInputType.MouseButton2 and p6.UserInputType ~= Enum.UserInputType.Touch and p6.KeyCode ~= Enum.KeyCode.ButtonA then
                    return
                end

                p4:beginPress(p6)
            elseif p6.UserInputType == Enum.UserInputType.MouseButton1 or p6.UserInputType == Enum.UserInputType.Touch then
                p4:beginGameplayHotbarPress(p6)
            end
        end

        return nil
    end)
    UserInputService.InputChanged:Connect(function(p7) -- line: 88
        -- upvalues: p4 (copy), GamepadService (copy)
        local press = p4.press

        if press ~= nil then
            press = press.input
        end

        if press == nil then
            local gameplayHotbarPress = p4.gameplayHotbarPress

            if gameplayHotbarPress ~= nil then
                gameplayHotbarPress = gameplayHotbarPress.input
            end

            press = gameplayHotbarPress
        end

        if (if press == nil then press else press.KeyCode) == Enum.KeyCode.ButtonA and not GamepadService.GamepadCursorEnabled then
            return nil
        end

        if (if press == nil then press else press.UserInputType) == Enum.UserInputType.Touch then
            if p7 ~= press then
                return nil
            end
        elseif p7.UserInputType ~= Enum.UserInputType.MouseMovement then
            return nil
        end

        p4:movePress(Vector2.new(p7.Position.X, p7.Position.Y))
    end)
    UserInputService.InputEnded:Connect(function(p8) -- line: 126
        -- upvalues: p4 (copy)
        local v3 = p8.UserInputState == Enum.UserInputState.Cancel
        local v4

        if v3 then
            local press = p4.press

            if press ~= nil then
                press = press.input
            end

            local v5 = press == p8

            if v5 then
                v4 = v5
            else
                local gameplayHotbarPress = p4.gameplayHotbarPress

                if gameplayHotbarPress ~= nil then
                    gameplayHotbarPress = gameplayHotbarPress.input
                end

                v4 = gameplayHotbarPress == p8
            end
        else
            v4 = v3
        end

        if v4 then
            p4:cancelInteractions()
            p4:returnCursor()

            return nil
        end

        local gameplayHotbarPress = p4.gameplayHotbarPress

        if gameplayHotbarPress ~= nil then
            gameplayHotbarPress = gameplayHotbarPress.input
        end

        if gameplayHotbarPress == p8 then
            p4:endGameplayHotbarPress(p8)

            return nil
        end

        local press = p4.press

        if press ~= nil then
            press = press.input
        end

        if press == p8 then
            p4:endPress(p8)
        end
    end)
    UserInputService.WindowFocusReleased:Connect(function() -- line: 164
        -- upvalues: p4 (copy)
        p4:cancelInteractions()
        p4:returnCursor()
    end)
    Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 168
        -- upvalues: p4 (copy)
        p4:cancelInteractions()
        p4:returnCursor()
    end)
    GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function() -- line: 172
        -- upvalues: p4 (copy), GamepadService (copy)
        local press = p4.press

        if press ~= nil then
            press = press.input
        end

        if (if press == nil then press else press.KeyCode) == Enum.KeyCode.ButtonA and not GamepadService.GamepadCursorEnabled then
            local v6 = p4:getPressPosition(press)

            if v6 then
                p4:movePress(v6)
            end
        end

        p4:updateCursor()
    end)
    UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- line: 194
        -- upvalues: p4 (copy)
        p4:focusGamepadSlot()
        p4:updateCursor()
    end)
    ContextActionService:BindActionAtPriority("inventory-gamepad-quick-move", function(_, p10) -- line: 198
        -- upvalues: p4 (copy), GamepadService (copy)
        if not (p4:canInteract() and p4:isInventoryOpen()) then
            return Enum.ContextActionResult.Pass
        end

        local v7

        if GamepadService.GamepadCursorEnabled then
            v7 = p4:findSlot(p4:getMousePosition())
        else
            v7 = p4:getSelectedSlot()

            if v7 ~= nil then
                v7 = v7.ref
            end
        end

        if not v7 then
            return Enum.ContextActionResult.Pass
        end

        if p10 == Enum.UserInputState.Begin then
            p4:transact({
                operation = "quick_move",
                slot = v7
            })
        end

        return Enum.ContextActionResult.Sink
    end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.ButtonX)
    ClientStore.changed:connect(function(p11, p12) -- line: 224
        -- upvalues: p4 (copy), BedwarsAppIds (copy)
        local openApps = p11.AppInfo.openApps
        local CHEST_INVENTORY = BedwarsAppIds.CHEST_INVENTORY

        if table.find(openApps, CHEST_INVENTORY) == nil then
            p4.openedChest = nil
        end

        local v8 = p4:hasOpenInventoryApp(p12.AppInfo.openApps)
        local v9 = p4:hasOpenInventoryApp(p11.AppInfo.openApps)

        if v8 == v9 and p11.Inventory.observedPlayer == p12.Inventory.observedPlayer then
            return
        end

        p4:cancelInteractions()
        p4:returnCursor()

        if v9 then
            task.defer(function() -- line: 236
                -- upvalues: p4 (copy)
                return p4:focusGamepadSlot()
            end)
        end
    end)
    p4:refresh():catch(function(p13) -- line: 242
        -- upvalues: p4 (copy), inspect (copy)
        p4.logger:Error("Inventory refresh failed: {error}", inspect(p13))
    end)
end

function self.registerSlot(p14, p15, p16, p17) -- line: 246
    -- upvalues: Maid (copy), GuiService (copy)
    local v10 = Maid.new()
    local t4 = {
        ref = p15,
        gui = p16,
        setRejected = p17
    }

    table.insert(p14.slots, t4)
    v10:GiveTask(p16:GetPropertyChangedSignal("AbsolutePosition"):Connect(function() -- line: 254
        -- upvalues: p14 (copy), p16 (copy), GuiService (copy)
        if GuiService.SelectedObject == p16 then
            p14:updateCursor()
        end
    end))

    if p14:isInventoryOpen() then
        task.defer(function() -- line: 260
            -- upvalues: p14 (copy)
            return p14:focusGamepadSlot()
        end)
    end

    v10:GiveTask(function() -- line: 264
        -- upvalues: p14 (copy), t4 (copy)
        if p14.rejectedSlot == t4 then
            p14:clearRejection()
        end

        local v11 = (table.find(p14.slots, t4) or 0) - 1

        if v11 >= 0 then
            table.remove(p14.slots, v11 + 1)
        end
    end)

    return v10
end

function self.registerInventoryRegion(p18, p19) -- line: 275
    -- upvalues: Maid (copy)
    local v12 = Maid.new()

    table.insert(p18.inventoryRegions, p19)

    for _, v13 in { "AbsolutePosition", "AbsoluteSize", "Visible" } do
        v12:GiveTask(p19:GetPropertyChangedSignal(v13):Connect(function() -- line: 281
            -- upvalues: p18 (copy)
            return p18:updateTouchInputSinks()
        end))
    end

    p18:updateTouchInputSinks()
    v12:GiveTask(function() -- line: 286
        -- upvalues: p18 (copy), p19 (copy)
        local inventoryRegions = p18.inventoryRegions
        local v14 = (table.find(inventoryRegions, p19) or 0) - 1

        if v14 >= 0 then
            table.remove(p18.inventoryRegions, v14 + 1)
        end

        p18:updateTouchInputSinks()
    end)

    return v12
end

function self.getSlot(p20, p21) -- line: 297
    -- upvalues: ClientStore (copy)
    local v15 = p20.snapshot or ClientStore:getState().Inventory.slotSnapshot

    if p21.container == "chest" then
        local chest

        if v15 ~= nil then
            chest = v15.chest

            if chest ~= nil then
                chest = chest.slots
            end
        else
            chest = v15
        end

        v15 = chest
    elseif v15 ~= nil then
        v15 = v15.player.slots
    end

    if v15 ~= nil then
        local v16

        for v17, v18 in v15 do
            local _ = v17 - 1

            if (v18.container == p21.container and v18.index == p21.index) == true then
                v16 = v18
                break
            end

            v16 = nil
        end

        v15 = v16
    end

    return v15
end

function self.getScrollingEnabled(p22, p23) -- line: 335
    return p22.touchDragging[1]:map(function(p24) -- line: 336
        -- upvalues: p23 (copy)
        return p23 and not p24
    end)
end

self.refresh = RuntimeLib.async(function(p25, p26) -- line: 340
    -- upvalues: RuntimeLib (copy), default (copy)
    p26 = p26 or p25:getObservedChestFolder()

    local v20 = RuntimeLib.await(default.Client:GetNamespace("Inventory"):Get("GetSlotState"):CallServer(p26))

    if p26 and p25:getObservedChestFolder() ~= p26 then
        return nil
    end

    p25:applySnapshot(v20)
end)

function self.setOpenedChest(p27, p28) -- line: 348
    -- upvalues: inspect (copy)
    p27.openedChest = p28
    p27:refresh(p28):catch(function(p29) -- line: 350
        -- upvalues: p27 (copy), inspect (copy)
        p27.logger:Error("Inventory refresh failed: {error}", inspect(p29))
    end)
end

function self.returnCursor(p30) -- line: 354
    p30:transact({
        operation = "return_cursor"
    })
end

function self.swapHoveredToHotbar(p31, p32) -- line: 359
    -- upvalues: UserInputService (copy)
    if not p31:canInteract() or not p31:isInventoryOpen() or UserInputService:GetFocusedTextBox() then
        return false
    end

    local v21 = p31:findSlot(p31:getMousePosition())

    if not v21 then
        return false
    end

    p31:transact({
        operation = "swap_hotbar",
        slot = v21,
        target = {
            container = "hotbar",
            index = p32
        }
    })

    return true
end

function self.transact(p33, p34) -- line: 377
    -- upvalues: RuntimeLib (copy)
    p33.lastClick = nil

    if p34.operation == "select_hotbar" then
        p33.latestHotbarSelection = p34
    end

    local v22 = p33:getObservedChestFolder()
    local interactionVersion = p33.interactionVersion

    return p33:queueTransaction(function() -- line: 384
        -- upvalues: p33 (copy), p34 (copy), v22 (copy), interactionVersion (copy), RuntimeLib (copy)
        if p34.operation == "select_hotbar" and p33.latestHotbarSelection ~= p34 then
            return RuntimeLib.Promise.resolve(false)
        end

        local v23 = p34.operation == "return_cursor" and p33.snapshot and not p33.snapshot.player.cursor

        if v23 then
            local confirmed = p33.confirmed

            if confirmed ~= nil then
                confirmed = confirmed.player.cursor
            end

            v23 = not confirmed
        end

        if v23 then
            return RuntimeLib.Promise.resolve(true)
        end

        if p34.operation ~= "return_cursor" and (interactionVersion ~= p33.interactionVersion or v22 ~= p33:getObservedChestFolder() or not p33:canInteract()) then
            return RuntimeLib.Promise.resolve(false)
        end

        return p33:sendTransaction(p34, v22)
    end)
end

function self.queueTransaction(p35, p36) -- line: 405
    -- upvalues: inspect (copy)
    local v24 = p35.transactionQueue:andThen(p36):catch(function(p37) -- line: 408
        -- upvalues: p35 (copy), inspect (copy)
        p35.logger:Error("Inventory transaction failed: {error}", inspect(p37))

        return false
    end)

    p35.transactionQueue = v24:andThen(function() -- line: 412
        return nil
    end)

    return v24
end

self.sendTransaction = RuntimeLib.async(function(p38, p39, p40, p41) -- line: 418
    -- upvalues: RuntimeLib (copy), inspect (copy), getInventorySlotPreconditions (copy), predictInventorySlotAction (copy), InventorySlotError (copy), default (copy)
    local v25 = p41

    if p41 == nil then
        v25 = 0
    end

    local interactionVersion = p38.interactionVersion
    local slot = p39.slot

    if slot ~= nil then
        slot = slot.container
    end

    local v26 = slot == "chest"
    local v27

    if v26 then
        v27 = v26
    else
        local target = p39.target

        if target ~= nil then
            target = target.container
        end

        local v28 = target == "chest"

        if v28 then
            v27 = v28
        else
            local slots = p39.slots

            if slots ~= nil then
                local function v29(p42) -- line: 437
                    return p42.container == "chest"
                end

                local v30 = false

                for v31, v32 in slots do
                    local _ = v31 - 1

                    if v32.container == "chest" then
                        v30 = true
                        break
                    end
                end

                slots = v30
            end

            v27 = slots or (p39.operation == "quick_move" or p39.operation == "collect") and p40 ~= nil
        end
    end

    if v27 and (not p40 or p38:getObservedChestFolder() ~= p40) then
        return false
    end

    if not p38.confirmed then
        RuntimeLib.await(p38:refresh())
    end

    local v33

    if v27 then
        local confirmed = p38.confirmed

        if confirmed ~= nil then
            confirmed = confirmed.chest

            if confirmed ~= nil then
                confirmed = confirmed.chestFolder
            end
        end

        v33 = confirmed ~= p40
    else
        v33 = v27
    end

    if v33 then
        RuntimeLib.await(p38:refresh(p40))
    end

    if p39.operation ~= "return_cursor" and (interactionVersion ~= p38.interactionVersion or not p38:canInteract()) then
        return false
    end

    local confirmed, snapshot = p38.confirmed, p38.snapshot

    if not confirmed or not snapshot or v27 and p38:getObservedChestFolder() ~= p40 then
        return false
    end

    local v34 = predictInventorySlotAction(snapshot, p39)

    p38.nextSeq += 1

    local nextSeq = p38.nextSeq

    table.insert(p38.pending, {
        seq = nextSeq,
        request = p39
    })

    local TransactSlots = default.Client:GetNamespace("Inventory"):Get("TransactSlots")
    local t6 = {}

    for v35, v36 in p39 do
        t6[v35] = v36
    end

    t6.chestFolder = if p39.operation == "return_cursor" then nil else p40
    t6.expectedPlayerRevision = confirmed.player.revision

    local chest = confirmed.chest

    t6.expectedChestRevision = if chest ~= nil then chest.revision else chest
    t6.expectedState = getInventorySlotPreconditions(p39, snapshot)
    t6.seq = nextSeq

    local v37 = TransactSlots:CallServerAsync(t6):catch(function(p43) -- line: 510
        -- upvalues: p38 (copy), inspect (copy)
        p38.logger:Error("Inventory transaction failed: {error}", inspect(p43))

        return nil
    end):andThen(function(p44) -- line: 514
        -- upvalues: v25 (ref), p38 (copy), p39 (copy), p40 (copy), interactionVersion (copy), snapshot (copy), nextSeq (copy), RuntimeLib (copy), inspect (copy), InventorySlotError (copy)
        if p44 then
            p38:applySnapshot(p44.state)

            if p44.ok then
                return true
            end

            if p39.operation == "return_cursor" and (p44.error == InventorySlotError.InventoryBusy or p44.error == InventorySlotError.ChestBusy) and v25 < 3 then
                return RuntimeLib.Promise.delay(0.1 * 2 ^ v25):andThen(function() -- line: 545
                    -- upvalues: v25 (ref), p38 (copy), p39 (copy), p40 (copy)
                    return p38:sendTransaction(p39, p40, v25 + 1)
                end)
            end

            local v38 = interactionVersion == p38.interactionVersion
            local v39

            if v38 then
                local t7 = {
                    InventorySlotError.MoveDenied,
                    InventorySlotError.TransferDenied,
                    InventorySlotError.SwapDenied,
                    InventorySlotError.DepositDenied,
                    InventorySlotError.DistributeDenied,
                    InventorySlotError.NoFreeSlot
                }
                local error = p44.error
                local v40 = table.find(t7, error) ~= nil

                v39 = v40 and p40 == p38:getObservedChestFolder() and p38:isInventoryOpen() and p38:canInteract()
            else
                v39 = v38
            end

            if v39 then
                p38:showRejectedChestDeposit(p39, snapshot, p40)
            end

            local v41 = p39.operation ~= "return_cursor" and not p38:isInventoryOpen()

            if v41 then
                local confirmed = p38.confirmed

                if confirmed ~= nil then
                    confirmed = confirmed.player.cursor
                end

                v41 = confirmed and #p38.pending == 0
            end

            if v41 then
                p38:returnCursor()
            end
        else
            local pending = p38.pending
            local t8 = {}
            local n1 = 0

            for v42, v43 in pending do
                local _ = v42 - 1

                if v43.seq ~= nextSeq == true then
                    n1 += 1
                    t8[n1] = v43
                end
            end

            p38.pending = t8

            if p38.confirmed then
                p38:render(p38:replay(p38.confirmed))
            end

            p38:refresh():catch(function(p45) -- line: 534
                -- upvalues: p38 (copy), inspect (copy)
                p38.logger:Error("Inventory refresh failed: {error}", inspect(p45))
            end)
        end

        return false
    end)

    if v34 then
        if v34 ~= snapshot then
            p38:render(v34)
        end

        return true
    end

    if p39.operation ~= "pickup" and p39.operation ~= "place" and p39.operation ~= "distribute" and p39.operation ~= "return_cursor" and (p39.operation ~= "drop" or p39.slot) then
        v37 = false
    end

    return v37
end)

function self.showRejectedChestDeposit(p46, p47, p48, p49) -- line: 588
    -- upvalues: AudioManager (copy), GameSound (copy)
    if not p49 then
        return nil
    end

    local cursor = p48.player.cursor
    local v44 = p48.player.cursorOrigin == "chest"
    local operation = p47.operation
    local v46
    local v45

    if operation == "place" then
        local v47 = not v44

        if v47 then
            local target = p47.target

            if target ~= nil then
                target = target.container
            end

            v47 = target == "chest"
        end

        if v47 then
            v46 = true
        else
            if v44 and p47.target.container ~= "chest" then
                local v48

                for v49, v50 in p48.player.slots do
                    local _ = v49 - 1
                    local target = p47.target

                    if (v50.container == target.container and v50.index == target.index) == true then
                        v48 = v50
                        break
                    end

                    v48 = nil
                end

                v48 = v48 and v48.itemType ~= (if cursor == nil then cursor else cursor.itemType)

                if v48 then
                    v45 = p47.target
                end
            end

            v46 = false
        end
    elseif operation == "distribute" then
        v46 = not v44

        if v46 then
            local slots = p47.slots

            local function v51(p50) -- line: 643
                return p50.container == "chest"
            end

            v46 = false

            for v52, v53 in slots do
                local _ = v52 - 1

                if v53.container == "chest" then
                    v46 = true
                    break
                end

                v46 = false
            end
        end
    elseif operation == "quick_move" then
        local container = p47.slot.container

        if table.find({ "inventory", "hotbar" }, container) ~= nil then
            v45 = p47.slot
        end

        v46 = false
    elseif operation == "collect" then
        local slot = p47.slot

        if (if slot == nil then slot else slot.container) == "chest" then
            local itemType = p47.itemType

            if itemType == nil then
                itemType = p48.chest

                if itemType ~= nil then
                    local slots = itemType.slots

                    itemType = nil

                    for v54, v55 in slots do
                        local _ = v54 - 1

                        if (v55.container == slot.container and v55.index == slot.index) == true then
                            itemType = v55
                            break
                        end

                        itemType = nil
                    end

                    if itemType ~= nil then
                        itemType = itemType.itemType
                    end
                end
            end

            v46 = not v44

            if v46 then
                v46 = cursor ~= nil and cursor.itemType == itemType
            end

            if not v46 then
                local target

                for v56, v57 in p48.player.slots do
                    local _ = v56 - 1

                    if (v57.itemType == itemType and (v57.container == "inventory" or v57.container == "hotbar")) == true then
                        target = v57
                        break
                    end

                    target = nil
                end

                v45 = target
            end
        else
            v46 = false
        end
    else
        if operation == "swap_hotbar" and p47.slot.container == "chest" then
            local chest = p48.chest

            if chest ~= nil then
                local slots = chest.slots

                chest = nil

                for v58, v59 in slots do
                    local _ = v58 - 1
                    local slot = p47.slot

                    if (v59.container == slot.container and v59.index == slot.index) == true then
                        chest = v59
                        break
                    end

                    chest = nil
                end
            end

            local v60

            for v61, v62 in p48.player.slots do
                local _ = v61 - 1
                local target = p47.target

                if (v62.container == target.container and v62.index == target.index) == true then
                    v60 = v62
                    break
                end

                v60 = nil
            end

            v60 = v60 and (v60.itemType ~= (if chest == nil then chest else chest.itemType) or v60.amount > chest.amount)

            if v60 then
                v45 = p47.target
            end
        end

        v46 = false
    end

    if not v46 then
        cursor = nil

        for v63, v64 in p48.player.slots do
            local _ = v63 - 1
            local v65 = v45

            if v45 then
                v65 = v64.container == v45.container and v64.index == v45.index
            end

            if v65 == true then
                cursor = v64
                break
            end

            cursor = nil
        end
    end

    if not cursor then
        return nil
    end

    p46:clearRejection()

    if v46 then
        p46.cursorRejected = true
        p46:updateCursor()
    elseif v45 then
        local v66

        for v67, v68 in p46.slots do
            local _ = v67 - 1
            local ref = v68.ref

            if (ref.container == v45.container and ref.index == v45.index) == true then
                v66 = v68
                break
            end

            v66 = nil
        end

        p46.rejectedSlot = v66

        local rejectedSlot = p46.rejectedSlot

        if rejectedSlot ~= nil then
            local setRejected = rejectedSlot.setRejected

            if setRejected ~= nil then
                setRejected(true)
            end
        end
    end

    p46.rejectionVersion += 1

    local rejectionVersion = p46.rejectionVersion

    task.delay(0.35, function() -- line: 826
        -- upvalues: p46 (copy), rejectionVersion (copy)
        if rejectionVersion == p46.rejectionVersion then
            p46:clearRejection()
        end
    end)
    AudioManager:playAudio(GameSound.UI_ERROR)
end

function self.clearRejection(p51) -- line: 833
    local rejectedSlot = p51.rejectedSlot

    if rejectedSlot ~= nil then
        local setRejected = rejectedSlot.setRejected

        if setRejected ~= nil then
            setRejected(false)
        end
    end

    p51.rejectedSlot = nil
    p51.cursorRejected = false

    if p51.cursorImage then
        p51.cursorImage.ImageColor3 = Color3.fromRGB(255, 255, 255)
    end
end

function self.beginPress(p52, p53) -- line: 847
    -- upvalues: GamepadService (copy), InventoryTouchSplitIndicator (copy)
    local v69 = p52:getPressPosition(p53)

    if not v69 then
        return nil
    end

    p52.pointerPosition = v69

    local v70 = p52:findSlot(v69)

    if p53.KeyCode == Enum.KeyCode.ButtonA and not GamepadService.GamepadCursorEnabled and not v70 then
        return nil
    end

    local v71 = p53.UserInputType == Enum.UserInputType.Touch
    local v72 = if p53.UserInputType == Enum.UserInputType.MouseButton2 then "right" else "left"
    local v73 = p52.pendingPickup and p52:isPressCurrent(p52.pendingPickup)
    local v74 = v70 ~= nil and v72 == "left"
    local v75

    if v71 then
        local snapshot = p52.snapshot

        if snapshot ~= nil then
            snapshot = snapshot.player.cursor
        end

        local v76 = not snapshot

        if v76 then
            v75 = not v73 and v70 ~= nil and p52:isScrollableSlot(v70, v69)
        else
            v75 = v76
        end
    else
        v75 = v71
    end

    local t9 = {
        startedWithCursor = false,
        ref = v70,
        input = p53,
        position = v69,
        pressedAt = os.clock(),
        button = v72,
        visited = if v70 then { v70 } else {},
        version = p52.interactionVersion,
        chestFolder = p52:getObservedChestFolder(),
        waitingForHold = v74 or v75,
        quickMoveOnRelease = v74,
        scrollGesture = v75
    }
    local v78

    if v71 then
        local snapshot = p52.snapshot

        if snapshot ~= nil then
            snapshot = snapshot.player.cursor
        end

        v78 = snapshot or v73
    else
        v78 = v71
    end

    if v78 then
        p52.touchDragging[2](true)
    end

    local touchSplitIndicator = p52.touchSplitIndicator

    if touchSplitIndicator ~= nil then
        touchSplitIndicator:destroy()
    end

    p52.touchSplitIndicator = nil

    local lastClick = p52.lastClick

    p52.lastClick = nil

    if lastClick and v72 == "left" and v70 then
        local ref = lastClick.ref

        if ref.container == v70.container and ref.index == v70.index and os.clock() - lastClick.time < 0.3 and p52:isPressCurrent(lastClick.press) then
            t9.collectItemType = lastClick.itemType
        end
    end

    local v79 = v71 and v70
    local v80

    if v79 then
        local v81 = p52:getSlot(v70)

        if v81 ~= nil then
            v81 = v81.amount
        end

        if v81 == nil then
            v81 = 0
        end

        local v82 = v81 > 1

        if v82 then
            local snapshot = p52.snapshot

            if snapshot ~= nil then
                snapshot = snapshot.player.cursor
            end

            v80 = not snapshot and not v73
        else
            v80 = v82
        end
    else
        v80 = v79
    end

    if v80 then
        local v83 = InventoryTouchSplitIndicator.new()

        t9.splitIndicator = v83
        p52.touchSplitIndicator = v83
        task.delay(0.1, function() -- line: 938
            -- upvalues: p52 (copy), v69 (copy), t9 (copy), v83 (copy)
            if p52.press ~= t9 or not t9.waitingForHold or t9.touchPanned or not p52:isPressCurrent(t9) then
                return nil
            end

            v83:start(v69, 0.35)
        end)
    end

    p52.press = t9

    if t9.waitingForHold then
        if v75 then
            task.delay(0.2, function() -- line: 948
                -- upvalues: p52 (copy), t9 (copy)
                if p52.press ~= t9 or not t9.waitingForHold or t9.touchPanned or not p52:isPressCurrent(t9) then
                    return nil
                end

                t9.scrollGesture = false
                p52.touchDragging[2](true)
            end)
        end

        task.delay(v71 and 0.45 or 0.2, function() -- line: 956
            -- upvalues: p52 (copy), t9 (copy), v71 (copy)
            local v84 = true

            if p52.press ~= t9 or not t9.waitingForHold or t9.touchPanned then
            elseif p52:isPressCurrent(t9) then
                if v71 then
                    t9.button = "right"
                end

                v84 = false
            end

            if v84 then
                local splitIndicator = t9.splitIndicator

                if splitIndicator ~= nil then
                    splitIndicator:destroy()
                end

                return nil
            end

            p52:startPress(t9)
        end)
    else
        p52:startPress(t9)
    end

    p52:moveCursor(v69)
end

function self.movePress(p54, p55) -- line: 974
    -- upvalues: RuntimeLib (copy)
    p54.pointerPosition = p55

    local gameplayHotbarPress = p54.gameplayHotbarPress

    if gameplayHotbarPress and not gameplayHotbarPress.dragging and (p55 - gameplayHotbarPress.position).Magnitude > 8 then
        gameplayHotbarPress.dragging = true
        p54:updateCursor()
    end

    p54:moveCursor(p55)

    local press = p54.press

    if not press then
        return nil
    end

    if press.waitingForHold and (p55 - press.position).Magnitude > 8 then
        local splitIndicator = press.splitIndicator

        if splitIndicator ~= nil then
            splitIndicator:destroy()
        end

        if press.scrollGesture then
            press.touchPanned = true
        elseif not p54:isQuickClick(press) then
            p54:startPress(press)
        end
    end

    if press.waitingForHold then
        return nil
    end

    local v85 = p54:findSlot(p55)
    local v86

    if v85 then
        local v87 = false

        for v88, v89 in press.visited do
            local _ = v88 - 1

            if v89.container == v85.container and v89.index == v85.index then
                v87 = true
                break
            end
        end

        v86 = not v87
    else
        v86 = v85
    end

    if not v86 then
        return
    end

    table.insert(press.visited, v85)

    if press.button == "right" then
        p54:queueTransaction(RuntimeLib.async(function() -- line: 1033
            -- upvalues: p54 (copy), press (copy), v85 (copy), RuntimeLib (copy)
            if RuntimeLib.await(press.ready) and press.startedWithCursor then
                return p54:placeOne(press, v85)
            end

            return false
        end))
    end
end

function self.startPress(p56, p57) -- line: 1042
    p56.lastClick = nil
    p57.waitingForHold = false

    if p57.input.UserInputType == Enum.UserInputType.Touch then
        p56.touchDragging[2](true)
    end

    p57.ready = p56:preparePress(p57)
end

function self.preparePress(p58, p59) -- line: 1050
    -- upvalues: RuntimeLib (copy)
    local ref, button = p59.ref, p59.button
    local snapshot = p58.snapshot

    if snapshot ~= nil then
        snapshot = snapshot.player.cursor
    end

    if not snapshot and ref and p58:getSlot(ref) then
        p58.pendingPickup = p59
    end

    return p58:queueTransaction(RuntimeLib.async(function() -- line: 1065
        -- upvalues: p58 (copy), p59 (copy), ref (copy), button (copy), RuntimeLib (copy)
        if not p58:isPressCurrent(p59) then
            return false
        end

        if not p58.snapshot then
            RuntimeLib.await(p58:refresh(p59.chestFolder))
        end

        if not p58:isPressCurrent(p59) then
            return false
        end

        local snapshot = p58.snapshot

        if snapshot ~= nil then
            snapshot = snapshot.player.cursor
        end

        p59.startedWithCursor = snapshot ~= nil

        if button == "right" and snapshot then
            local splitIndicator = p59.splitIndicator

            if splitIndicator ~= nil then
                splitIndicator:destroy()
            end

            p58.lastClick = nil
            RuntimeLib.await(p58:placeOne(p59, ref, p59.position))

            return true
        end

        if not ref then
            return snapshot ~= nil
        end

        if snapshot then
            return true
        end

        local v90 = p58:getSlot(ref)

        if v90 ~= nil then
            v90 = v90.amount
        end

        if v90 == nil then
            v90 = 0
        end

        local v91 = RuntimeLib.await(p58:sendTransaction({
            operation = "pickup",
            slot = ref,
            mode = button == "right" and "half" or "all"
        }, p59.chestFolder))

        if v91 and button == "right" and v90 > 1 and p58:isPressCurrent(p59) then
            local splitIndicator = p59.splitIndicator

            if splitIndicator ~= nil then
                splitIndicator:complete()
            end

            return v91
        end

        local splitIndicator = p59.splitIndicator

        if splitIndicator ~= nil then
            splitIndicator:destroy()
        end

        return v91
    end)):andThen(function(p60) -- line: 1123
        -- upvalues: p58 (copy), p59 (copy)
        if not p60 then
            local splitIndicator = p59.splitIndicator

            if splitIndicator ~= nil then
                splitIndicator:destroy()
            end
        end

        if p58.pendingPickup == p59 then
            p58.pendingPickup = nil
        end

        return p60
    end)
end

function self.endPress(p61, p62) -- line: 1137
    -- upvalues: RuntimeLib (copy), Flamework (copy), ClientStore (copy), BedwarsAppIds (copy)
    local press = p61.press

    p61.press = nil
    p61.touchDragging[2](false)

    if not press then
        return nil
    end

    local v92 = p61:getPressPosition(p62)

    if not v92 then
        return nil
    end

    local v93 = p61:findSlot(v92)

    if press.waitingForHold then
        local splitIndicator = press.splitIndicator

        if splitIndicator ~= nil then
            splitIndicator:destroy()
        end

        local v94 = (v92 - press.position).Magnitude > 8

        if press.touchPanned or v94 and press.input.UserInputType == Enum.UserInputType.Touch then
            p61.lastClick = nil

            return nil
        end

        if press.quickMoveOnRelease and press.ref and (not v94 or p61:isQuickClick(press)) then
            local ref = press.ref

            if not v94 and (not v93 or not (ref.container == v93.container and ref.index == v93.index)) then
                return nil
            end

            if press.collectItemType then
                p61:queueTransaction(RuntimeLib.async(function() -- line: 1166
                    -- upvalues: p61 (copy), press (copy), ref (copy)
                    if not p61:isPressCurrent(press) then
                        return false
                    end

                    local v95 = p61:getSlot(ref)

                    if v95 == nil then
                        local snapshot = p61.snapshot

                        if snapshot ~= nil then
                            snapshot = snapshot.player.cursor
                        end

                        v95 = snapshot
                    end

                    if not v95 or v95.itemType == press.collectItemType then
                        return p61:sendTransaction({
                            operation = "collect",
                            slot = ref,
                            itemType = press.collectItemType
                        }, press.chestFolder)
                    end

                    return false
                end))
            else
                local snapshot = p61.snapshot

                if snapshot ~= nil then
                    snapshot = snapshot.player.cursor
                end

                if snapshot == nil then
                    local pendingPickup = p61.pendingPickup

                    if pendingPickup ~= nil then
                        pendingPickup = pendingPickup.ref
                    end

                    if pendingPickup == nil then
                        pendingPickup = ref
                    end

                    snapshot = p61:getSlot(pendingPickup)
                end

                local snapshot2 = p61.snapshot

                if snapshot2 ~= nil then
                    snapshot2 = snapshot2.player.cursor
                end

                local v96 = snapshot2 ~= nil or p61.pendingPickup ~= nil
                local v97 = snapshot

                if snapshot then
                    local container = ref.container

                    v97 = table.find({ "inventory", "hotbar", "chest" }, container) ~= nil
                end

                local t12 = if v97 then {
                    ref = ref,
                    press = press,
                    time = os.clock(),
                    itemType = snapshot.itemType
                } else nil

                p61.lastClick = t12
                p61:queueTransaction(RuntimeLib.async(function() -- line: 1229
                    -- upvalues: p61 (copy), press (copy), ref (copy), v96 (copy), t12 (copy), RuntimeLib (copy)
                    if not p61:isPressCurrent(press) then
                        return false
                    end

                    if not p61.snapshot then
                        RuntimeLib.await(p61:refresh(press.chestFolder))
                    end

                    if p61:isPressCurrent(press) then
                        local snapshot = p61.snapshot

                        if snapshot ~= nil then
                            snapshot = snapshot.player.cursor
                        end

                        if v96 == (snapshot ~= nil) then
                            local snapshot = p61.snapshot

                            if snapshot ~= nil then
                                snapshot = snapshot.player.cursor
                            end

                            if snapshot == nil then
                                snapshot = p61:getSlot(ref)
                            end

                            if not (t12 and (if snapshot == nil then snapshot else snapshot.itemType) ~= t12.itemType) then
                                local snapshot = p61.snapshot

                                if snapshot ~= nil then
                                    snapshot = snapshot.player.cursor
                                end

                                if snapshot then
                                    return p61:sendTransaction({
                                        operation = "place",
                                        mode = "all",
                                        target = ref
                                    }, press.chestFolder)
                                end

                                if p61:getSlot(ref) then
                                    return p61:sendTransaction({
                                        operation = "quick_move",
                                        slot = ref
                                    }, press.chestFolder)
                                end
                            end
                        end
                    end

                    return false
                end))
            end

            return nil
        end

        press.ready = p61:preparePress(press)
    end

    local v98 = (press.input.UserInputType == Enum.UserInputType.MouseButton1 or press.input.UserInputType == Enum.UserInputType.Touch) and not press.ref and (v92 - press.position).Magnitude <= 8 and not v93 and p61:isInventoryBackground(press.position) and p61:isInventoryBackground(v92)

    local function v99() -- line: 1298
        -- upvalues: p61 (copy), press (copy), v98 (copy), Flamework (copy), ClientStore (copy), BedwarsAppIds (copy)
        local v100 = v98

        if v98 then
            v100 = press.version == p61.interactionVersion and p61:isInventoryOpen() and press.chestFolder == p61:getObservedChestFolder()
        end

        if v100 then
            local v101 = not p61:canInteract()

            if not v101 then
                local snapshot = p61.snapshot

                if snapshot ~= nil then
                    snapshot = snapshot.player.cursor
                end

                v101 = not snapshot and not p61.pendingPickup
            end

            v100 = v101
        end

        if not v100 then
            return false
        end

        for _, v102 in ClientStore:getState().AppInfo.openApps do
            if v102 == BedwarsAppIds.INVENTORY or v102 == BedwarsAppIds.CHEST_INVENTORY then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(v102)
            end
        end

        return true
    end

    if v99() then
        return nil
    end

    p61:queueTransaction(RuntimeLib.async(function() -- line: 1328
        -- upvalues: p61 (copy), press (copy), v92 (copy), v93 (copy), v99 (copy), RuntimeLib (copy)
        local v103 = RuntimeLib.await(press.ready)

        if v99() then
            return true
        end

        if not (v103 and p61:isPressCurrent(press)) then
            return false
        end

        if press.button == "right" and press.startedWithCursor then
            return true
        end

        if v93 then
            local t13 = {}
            local n2 = 0

            for v104, v105 in press.visited do
                local _ = v104 - 1

                if p61:isValidDistributionTarget(v105) == true then
                    n2 += 1
                    t13[n2] = v105
                end
            end

            local v106, t14, v107

            if press.input.UserInputType ~= Enum.UserInputType.Touch and press.startedWithCursor and #t13 > 1 then
                v106 = p61
                t14 = {
                    operation = "distribute",
                    slots = t13
                }
                v107 = if press.button == "right" then "one_each" else "even"
                t14.mode = v107

                return v106:sendTransaction(t14, press.chestFolder)
            end

            if not press.startedWithCursor and press.ref then
                local ref = press.ref

                if v93.container == ref.container and v93.index == ref.index then
                    return true
                end
            end

            return p61:sendTransaction({
                operation = "place",
                target = v93,
                mode = not (press.button == "right" and press.startedWithCursor) and "all" or "one"
            }, press.chestFolder)
        end

        local v109 = false

        for v110, v111 in p61.inventoryRegions do
            local _ = v110 - 1

            if p61:isGuiAtPosition(v92, v111) then
                v109 = true
                break
            end
        end

        if v109 then
            return false
        end

        local v112 = not press.startedWithCursor and press.ref

        v112 = v112 and (v92 - press.position).Magnitude <= 8

        if v112 then
            return true
        end

        return p61:sendTransaction({
            operation = "drop",
            mode = press.button == "right" and "one" or "all"
        }, press.chestFolder)
    end))
end

function self.placeOne(p63, p64, p65, p66) -- line: 1401
    -- upvalues: RuntimeLib (copy)
    local v113 = not p63:isPressCurrent(p64)

    if not v113 then
        local snapshot = p63.snapshot

        if snapshot ~= nil then
            snapshot = snapshot.player.cursor
        end

        v113 = not snapshot
    end

    if not v113 then
        if p65 then
            if p63:isValidDistributionTarget(p65) then
                return p63:sendTransaction({
                    operation = "place",
                    mode = "one",
                    target = p65
                }, p64.chestFolder)
            end
        else
            local v114

            if p66 then
                local v115 = false

                for v116, v117 in p63.inventoryRegions do
                    local _ = v116 - 1

                    if p63:isGuiAtPosition(p66, v117) then
                        v115 = true
                        break
                    end
                end

                v114 = not v115
            else
                v114 = p66
            end

            if v114 then
                return p63:sendTransaction({
                    operation = "drop",
                    mode = "one"
                }, p64.chestFolder)
            end
        end
    end

    return RuntimeLib.Promise.resolve(false)
end

function self.isQuickClick(_, p68) -- line: 1448
    if p68.input.UserInputType == Enum.UserInputType.Touch then
        return false
    end

    return os.clock() - p68.pressedAt < 0.15
end

function self.isPressCurrent(p69, p70) -- line: 1451
    if p70.version == p69.interactionVersion then
        return p69:isInventoryOpen() and p69:canInteract() and p70.chestFolder == p69:getObservedChestFolder()
    end

    return false
end

function self.cancelInteractions(p71) -- line: 1454
    p71.interactionVersion += 1
    p71.rejectionVersion += 1
    p71:clearRejection()

    local touchSplitIndicator = p71.touchSplitIndicator

    if touchSplitIndicator ~= nil then
        touchSplitIndicator:destroy()
    end

    p71.touchSplitIndicator = nil
    p71.press = nil
    p71.pendingPickup = nil
    p71.touchDragging[2](false)
    p71.gameplayHotbarPress = nil
    p71.lastClick = nil
    p71:updateCursor()
end

function self.beginGameplayHotbarPress(p72, p73) -- line: 1470
    -- upvalues: KnitClient (copy), ClientStore (copy), PlaceUtil (copy)
    if PlaceUtil.isGameServer() and KnitClient.Controllers.SpectateController:isSpectating() then
        return nil
    end

    local v118 = Vector2.new(p73.Position.X, p73.Position.Y)
    local v119 = p72:findSlot(v118)

    if (if v119 == nil then v119 else v119.container) ~= "hotbar" then
        return nil
    end

    local v120 = ClientStore:getState().Inventory.observedInventory.hotbar[v119.index + 1]

    if v120 ~= nil then
        v120 = v120.item
    end

    if not v120 then
        return nil
    end

    p72.gameplayHotbarPress = {
        dragging = false,
        input = p73,
        index = v119.index,
        item = v120,
        version = p72.interactionVersion,
        position = v118
    }
    p72.pointerPosition = v118
    p72:updateCursor()
end

function self.endGameplayHotbarPress(p74, p75) -- line: 1502
    -- upvalues: RuntimeLib (copy), ClientStore (copy)
    local gameplayHotbarPress = p74.gameplayHotbarPress

    p74.gameplayHotbarPress = nil
    p74:updateCursor()

    local v121, v122

    if not gameplayHotbarPress or not p74:canInteract() or p74:isInventoryOpen() then
        return nil
    else
        v121 = Vector2.new(p75.Position.X, p75.Position.Y)
        v122 = not gameplayHotbarPress.dragging and (v121 - gameplayHotbarPress.position).Magnitude <= 8
    end

    if v122 then
        return nil
    end

    local v124 = p74:findSlot(v121)

    if v124 and (v124.container ~= "hotbar" or v124.index == gameplayHotbarPress.index) then
        return nil
    end

    p74:queueTransaction(RuntimeLib.async(function() -- line: 1522
        -- upvalues: p74 (copy), gameplayHotbarPress (copy), v124 (copy), RuntimeLib (copy), ClientStore (copy)
        local v125 = gameplayHotbarPress.version ~= p74.interactionVersion or not p74:canInteract()

        if not v125 then
            local v126 = ClientStore:getState().Inventory.observedInventory.hotbar[gameplayHotbarPress.index + 1]

            if v126 ~= nil then
                v126 = v126.item

                if v126 ~= nil then
                    v126 = v126.tool
                end
            end

            v125 = v126 ~= gameplayHotbarPress.item.tool
        end

        if not v125 then
            local t17 = {
                container = "hotbar",
                index = gameplayHotbarPress.index
            }

            if v124 then
                return p74:sendTransaction({
                    operation = "swap_hotbar",
                    slot = t17,
                    target = v124
                })
            end

            if RuntimeLib.await(p74:sendTransaction({
                operation = "pickup",
                mode = "all",
                slot = t17
            })) then
                if gameplayHotbarPress.version == p74.interactionVersion and p74:canInteract() and not p74:isInventoryOpen() then
                    local v127 = RuntimeLib.await(p74:sendTransaction({
                        operation = "drop",
                        mode = "all"
                    }))

                    if not v127 then
                        RuntimeLib.await(p74:sendTransaction({
                            operation = "return_cursor"
                        }))
                    end

                    return v127
                end

                RuntimeLib.await(p74:sendTransaction({
                    operation = "return_cursor"
                }))
            end
        end

        return false
    end))
end

function self.applySnapshot(p76, p77) -- line: 1573
    local confirmed = p76.confirmed
    local _math = math
    local ackSeq = p77.player.ackSeq

    if ackSeq == nil then
        ackSeq = 0
    end

    local v128 = if confirmed == nil then confirmed else confirmed.player.ackSeq

    if v128 == nil then
        v128 = 0
    end

    local v129 = _math.max(ackSeq, v128)
    local v130 = p77

    if confirmed and p77.player.revision < confirmed.player.revision then
        v130 = {}

        for v131, v132 in p77 do
            v130[v131] = v132
        end

        v130.player = confirmed.player
    end

    local v133 = p76:getObservedChestFolder()
    local chest = v130.chest

    if chest ~= nil then
        chest = chest.chestFolder
    end

    if chest ~= v133 then
        local t18 = {}

        for v134, v135 in v130 do
            t18[v134] = v135
        end

        v130 = t18

        local chest

        if confirmed ~= nil then
            chest = confirmed.chest

            if chest ~= nil then
                chest = chest.chestFolder
            end
        else
            chest = confirmed
        end

        t18.chest = if chest ~= v133 then nil elseif confirmed == nil then confirmed else confirmed.chest
    end

    local v136 = if confirmed == nil then confirmed else confirmed.chest

    if v136 then
        local chest = v130.chest

        if chest ~= nil then
            chest = chest.chestFolder
        end

        v136 = chest == confirmed.chest.chestFolder and v130.chest.revision < confirmed.chest.revision
    end

    local v137 = v130

    if v136 then
        v137 = {}

        for v138, v139 in v130 do
            v137[v138] = v139
        end

        v137.chest = confirmed.chest
    end

    if v137.player.ackSeq ~= v129 then
        local t19 = {}

        for v140, v141 in v137 do
            t19[v140] = v141
        end

        local t20 = {}

        for v142, v143 in v137.player do
            t20[v142] = v143
        end

        v137 = t19
        t20.ackSeq = v129
        t19.player = t20
    end

    local v144 = #p76.pending
    local pending = p76.pending
    local t21 = {}
    local n3 = 0

    for v145, v146 in pending do
        local _ = v145 - 1

        if v129 < v146.seq == true then
            n3 += 1
            t21[n3] = v146
        end
    end

    p76.pending = t21

    local v147 = confirmed and #p76.pending == v144 and confirmed.player.revision == v137.player.revision and confirmed.player.ackSeq == v137.player.ackSeq
    local v148

    if v147 then
        local chest = confirmed.chest

        if chest ~= nil then
            chest = chest.chestFolder
        end

        local chest2 = v137.chest

        if chest2 ~= nil then
            chest2 = chest2.chestFolder
        end

        local v149 = chest == chest2

        if v149 then
            local chest = confirmed.chest

            if chest ~= nil then
                chest = chest.revision
            end

            local chest2 = v137.chest

            if chest2 ~= nil then
                chest2 = chest2.revision
            end

            local v150 = chest == chest2

            if v150 then
                local chest = confirmed.chest

                if chest ~= nil then
                    chest = chest.slotCount
                end

                local chest2 = v137.chest

                if chest2 ~= nil then
                    chest2 = chest2.slotCount
                end

                v148 = chest == chest2
            else
                v148 = v150
            end
        else
            v148 = v149
        end
    else
        v148 = v147
    end

    if v148 then
        return nil
    end

    p76.confirmed = v137
    p76:render(p76:replay(v137))
end

function self.replay(p78, p79) -- line: 1721
    -- upvalues: predictInventorySlotAction (copy)
    for _, v152 in p78.pending do
        p79 = predictInventorySlotAction(p79, v152.request) or p79
    end

    return p79
end

function self.render(p80, p81) -- line: 1727
    -- upvalues: ClientStore (copy)
    local snapshot = p80.snapshot

    if p81 == snapshot then
        return nil
    end

    p80.snapshot = p81
    ClientStore:dispatch({
        type = "InventorySlotSnapshot",
        snapshot = p81
    })

    local press = p80.press

    if snapshot ~= nil then
        snapshot = snapshot.player.cursor
    end

    local v153 = not snapshot
    local v154, v155

    if v153 then
        local cursor = p81.player.cursor

        if cursor then
            v154 = if press ~= nil then press.waitingForHold else press
            v155 = v154 and not press.quickMoveOnRelease and not press.touchPanned and p80:isPressCurrent(press)
        else
            v155 = cursor
        end
    else
        v155 = v153
    end

    if v155 then
        p80:startPress(press)
    end

    p80:updateCursor()
end

function self.updateCursor(p82) -- line: 1761
    -- upvalues: GamepadService (copy), Players (copy), UserInputService (copy), getItemMeta (copy)
    local gameplayHotbarPress = p82.gameplayHotbarPress

    if gameplayHotbarPress ~= nil then
        gameplayHotbarPress = gameplayHotbarPress.dragging
    end

    local v156 = if gameplayHotbarPress then p82.gameplayHotbarPress.item else nil

    if v156 == nil then
        local snapshot

        if p82:isInventoryOpen() then
            snapshot = p82.snapshot

            if snapshot ~= nil then
                snapshot = snapshot.player.cursor
            end
        end

        v156 = snapshot
    end

    if not (v156 and p82:canInteract()) then
        local cursorGui = p82.cursorGui

        if cursorGui ~= nil then
            cursorGui:Destroy()
        end

        p82.cursorGui = nil
        p82.cursorImage = nil
        p82.cursorAmount = nil
        p82.touchInputSinks = {}

        return nil
    end

    if not p82.cursorGui then
        local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if not PlayerGui then
            return nil
        end

        local ScreenGui = Instance.new("ScreenGui")

        ScreenGui.Name = "InventoryCursor"
        ScreenGui.DisplayOrder = 10000
        ScreenGui.IgnoreGuiInset = true
        ScreenGui.ResetOnSpawn = false
        ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 1802
            -- upvalues: p82 (copy)
            return p82:updateTouchInputSinks()
        end)

        local ImageLabel = Instance.new("ImageLabel")

        ImageLabel.Name = "Item"
        ImageLabel.Size = UDim2.fromOffset(48, 48)
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        ImageLabel.BackgroundTransparency = 1
        ImageLabel.ScaleType = Enum.ScaleType.Fit
        ImageLabel.ZIndex = 2
        ImageLabel.Parent = ScreenGui

        local TextLabel = Instance.new("TextLabel")

        TextLabel.Size = UDim2.fromOffset(42, 18)
        TextLabel.Position = UDim2.fromOffset(26, 30)
        TextLabel.BackgroundTransparency = 1
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.TextStrokeTransparency = 0
        TextLabel.TextScaled = true
        TextLabel.Font = Enum.Font.SourceSansBold
        TextLabel.Parent = ImageLabel
        ScreenGui.Parent = PlayerGui
        p82.cursorGui = ScreenGui
        p82.cursorImage = ImageLabel
        p82.cursorAmount = TextLabel
    end

    local image = getItemMeta(v156.itemType).image

    if image == nil then
        image = ""
    end

    p82.cursorImage.Image = image

    local cursorImage = p82.cursorImage

    if p82.cursorRejected then
        cursorImage.ImageColor3 = Color3.fromRGB(255, 71, 71)
    else
        cursorImage.ImageColor3 = Color3.fromRGB(255, 255, 255)
    end

    local cursorAmount = p82.cursorAmount

    if v156.amount > 1 then
        cursorAmount.Text = tostring(v156.amount)
    else
        cursorAmount.Text = ""
    end

    p82:updateTouchInputSinks()

    local v157

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or GamepadService.GamepadCursorEnabled then
        v157 = nil
    else
        v157 = p82:getSelectedSlot()

        if v157 ~= nil then
            v157 = v157.gui
        end
    end

    p82:moveCursor(if v157 then v157.AbsolutePosition + v157.AbsoluteSize / 2 else p82.pointerPosition or p82:getMousePosition())
end

function self.getSelectedSlot(p83) -- line: 1857
    -- upvalues: GuiService (copy)
    local SelectedObject = GuiService.SelectedObject

    for v160, v161 in p83.slots do
        local _ = v160 - 1

        if (SelectedObject ~= nil and (SelectedObject == v161.gui or SelectedObject:IsDescendantOf(v161.gui)) and p83:isGuiAtPosition(v161.gui.AbsolutePosition + v161.gui.AbsoluteSize / 2, v161.gui)) == true then
            return v161
        end
    end

    return nil
end

function self.focusGamepadSlot(p84) -- line: 1881
    -- upvalues: GamepadService (copy), GuiService (copy), UserInputService (copy)
    if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or GamepadService.GamepadCursorEnabled or not p84:isInventoryOpen() or not p84:canInteract() then
        return nil
    end

    local SelectedObject = GuiService.SelectedObject

    if SelectedObject then
        local v162 = p84:getSelectedSlot()

        if not v162 then
            v162 = false

            for v163, v164 in p84.inventoryRegions do
                local _ = v163 - 1

                if SelectedObject == v164 or SelectedObject:IsDescendantOf(v164) then
                    v162 = true
                    break
                end

                v162 = false
            end
        end

        SelectedObject = v162 and p84:isGuiAtPosition(SelectedObject.AbsolutePosition + SelectedObject.AbsoluteSize / 2, SelectedObject)
    end

    if SelectedObject then
        return nil
    end

    local v165

    for v166, v167 in p84.slots do
        local _ = v166 - 1

        if (v167.ref.container == "inventory" and p84:isGuiAtPosition(v167.gui.AbsolutePosition + v167.gui.AbsoluteSize / 2, v167.gui)) == true then
            v165 = v167
            break
        end

        v165 = nil
    end

    if v165 then
        GuiService.SelectedObject = v165.gui
    end
end

function self.updateTouchInputSinks(p85) -- line: 1941
    -- upvalues: DeviceUtil (copy), GuiService (copy)
    local cursorGui = p85.cursorGui

    if not cursorGui then
        return nil
    end

    local v168 = not DeviceUtil.isMobileControls() or not p85:isInventoryOpen()

    if not v168 then
        local snapshot = p85.snapshot

        if snapshot ~= nil then
            snapshot = snapshot.player.cursor
        end

        v168 = not snapshot
    end

    if v168 then
        for _, v169 in p85.touchInputSinks do
            v169.Visible = false
        end

        return nil
    end

    local AbsoluteSize = cursorGui.AbsoluteSize
    local GuiInset = GuiService:GetGuiInset()
    local t22 = {
        {
            x = 0,
            y = 0,
            width = AbsoluteSize.X,
            height = AbsoluteSize.Y
        }
    }

    for _, v170 in p85.inventoryRegions do
        if p85:isGuiAtPosition(v170.AbsolutePosition, v170) then
            local v171 = v170.AbsolutePosition + GuiInset
            local t23 = {}

            for _, v172 in t22 do
                local v173 = math.max(v172.x, v171.X)
                local v174 = math.max(v172.y, v171.Y)
                local v177 = math.min(v172.x + v172.width, v171.X + v170.AbsoluteSize.X)
                local v180 = math.min(v172.y + v172.height, v171.Y + v170.AbsoluteSize.Y)

                if v177 <= v173 or v180 <= v174 then
                    table.insert(t23, v172)
                else
                    if v172.y < v174 then
                        table.insert(t23, {
                            x = v172.x,
                            y = v172.y,
                            width = v172.width,
                            height = v174 - v172.y
                        })
                    end

                    if v180 < v172.y + v172.height then
                        table.insert(t23, {
                            x = v172.x,
                            y = v180,
                            width = v172.width,
                            height = v172.y + v172.height - v180
                        })
                    end

                    if v172.x < v173 then
                        table.insert(t23, {
                            x = v172.x,
                            y = v174,
                            width = v173 - v172.x,
                            height = v180 - v174
                        })
                    end

                    if v177 < v172.x + v172.width then
                        table.insert(t23, {
                            x = v177,
                            y = v174,
                            width = v172.x + v172.width - v177,
                            height = v180 - v174
                        })
                    end
                end
            end

            t22 = t23
        end
    end

    while #p85.touchInputSinks < #t22 do
        local ImageButton = Instance.new("ImageButton")

        ImageButton.Name = "TouchInputSink"
        ImageButton.BackgroundTransparency = 1
        ImageButton.BorderSizePixel = 0
        ImageButton.ImageTransparency = 1
        ImageButton.AutoButtonColor = false
        ImageButton.Selectable = false
        ImageButton.Active = true
        ImageButton.Parent = cursorGui
        table.insert(p85.touchInputSinks, ImageButton)
    end

    local n4 = 0
    local v181 = false

    while true do
        if v181 then
            n4 += 1
        else
            v181 = true
        end

        if not (n4 < #t22) then
            break
        end

        local v182 = t22[n4 + 1]
        local v183 = p85.touchInputSinks[n4 + 1]

        v183.Position = UDim2.fromOffset(v182.x, v182.y)
        v183.Size = UDim2.fromOffset(v182.width, v182.height)

        if v182.width > 0 then
            v183.Visible = v182.height > 0
        else
            v183.Visible = false
        end
    end

    local v184 = #t22
    local v185 = false

    while true do
        if v185 then
            v184 += 1
        else
            v185 = true
        end

        if v184 < #p85.touchInputSinks then
            p85.touchInputSinks[v184 + 1].Visible = false
            continue
        end

        break
    end
end

function self.moveCursor(p86, p87) -- line: 2069
    -- upvalues: GuiService (copy)
    local GuiInset = GuiService:GetGuiInset()

    if p86.cursorImage then
        p86.cursorImage.Position = UDim2.fromOffset(p87.X + GuiInset.X, p87.Y + GuiInset.Y)
    end
end

function self.getMousePosition(_) -- line: 2075
    -- upvalues: GuiService (copy), UserInputService (copy)
    local GuiInset = GuiService:GetGuiInset()

    return UserInputService:GetMouseLocation() - GuiInset
end

function self.getPressPosition(p89, p90) -- line: 2079
    -- upvalues: GamepadService (copy)
    if p90.KeyCode ~= Enum.KeyCode.ButtonA then
        return Vector2.new(p90.Position.X, p90.Position.Y)
    end

    if GamepadService.GamepadCursorEnabled then
        return p89:getMousePosition()
    end

    local v186 = p89:getSelectedSlot()

    if v186 ~= nil then
        v186 = v186.gui
    end

    if v186 ~= nil then
        v186 = v186.AbsolutePosition + v186.AbsoluteSize / 2
    end

    return v186
end

function self.canInteract(_) -- line: 2099
    -- upvalues: KnitClient (copy), Players (copy), ClientStore (copy), PlaceUtil (copy)
    if ClientStore:getState().Inventory.observedPlayer == Players.LocalPlayer then
        return not PlaceUtil.isGameServer() or not KnitClient.Controllers.SpectateController:isSpectating()
    end

    return false
end

function self.findSlot(p92, p93) -- line: 2102
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui then
        for _, v187 in PlayerGui:GetGuiObjectsAtPosition(p93.X, p93.Y) do
            if not p92.cursorGui or not v187:IsDescendantOf(p92.cursorGui) then
                local v191

                for v192, v193 in p92.slots do
                    local _ = v192 - 1

                    if (v187 == v193.gui or v187:IsDescendantOf(v193.gui)) == true then
                        v191 = v193
                        break
                    end

                    v191 = nil
                end

                if v191 and p92:isGuiAtPosition(p93, v191.gui) then
                    return v191.ref
                end

                if v187.Active then
                    return nil
                end
            end
        end
    end

    return nil
end

function self.isInventoryBackground(p94, p95) -- line: 2134
    -- upvalues: Players (copy)
    if not Players.LocalPlayer:FindFirstChildOfClass("PlayerGui") then
        return false
    end

    local v194 = false

    for v195, v196 in p94.inventoryRegions do
        local _ = v195 - 1

        if p94:isGuiAtPosition(p95, v196) then
            v194 = true
            break
        end
    end

    return not v194
end

function self.isGuiAtPosition(p96, p97, p98) -- line: 2154
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui and p98:IsDescendantOf(PlayerGui) and p98.Visible and p96:isInsideGui(p97, p98) then
        local Parent = p98.Parent

        while true do
            if Parent == PlayerGui or Parent == nil then
                return true
            end

            if not Parent:IsA("ScreenGui") or Parent.Enabled then
                if Parent:IsA("GuiObject") and (not Parent.Visible or Parent.ClipsDescendants and not p96:isInsideGui(p97, Parent)) then
                    return false
                end

                Parent = Parent.Parent
                continue
            end

            break
        end

        return false
    end

    return false
end

function self.isInsideGui(_, p100, p101) -- line: 2171
    local AbsolutePosition, AbsoluteSize = p101.AbsolutePosition, p101.AbsoluteSize

    if p100.X >= AbsolutePosition.X and p100.X <= AbsolutePosition.X + AbsoluteSize.X and p100.Y >= AbsolutePosition.Y then
        return p100.Y <= AbsolutePosition.Y + AbsoluteSize.Y
    end

    return false
end

function self.isScrollableSlot(p102, p103, p104) -- line: 2176
    local v197

    for v198, v199 in p102.slots do
        local _ = v198 - 1
        local ref = v199.ref

        if (ref.container == p103.container and ref.index == p103.index and p102:isGuiAtPosition(p104, v199.gui)) == true then
            v197 = v199
            break
        end

        v197 = nil
    end

    if v197 ~= nil then
        v197 = v197.gui
    end

    while v197 do
        if v197:IsA("ScrollingFrame") then
            local AbsoluteCanvasSize, AbsoluteWindowSize = v197.AbsoluteCanvasSize, v197.AbsoluteWindowSize

            return v197.ScrollingEnabled and (if v197.ScrollingDirection == Enum.ScrollingDirection.Y then v197.ScrollingDirection ~= Enum.ScrollingDirection.X and AbsoluteCanvasSize.Y > AbsoluteWindowSize.Y + 1 else AbsoluteCanvasSize.X > AbsoluteWindowSize.X + 1 or v197.ScrollingDirection ~= Enum.ScrollingDirection.X and AbsoluteCanvasSize.Y > AbsoluteWindowSize.Y + 1)
        end

        v197 = v197.Parent
    end

    return false
end

function self.isValidDistributionTarget(p105, p106) -- line: 2206
    local snapshot = p105.snapshot

    if snapshot ~= nil then
        snapshot = snapshot.player.cursor
    end

    if not snapshot then
        return false
    end

    local v200 = p105:getSlot(p106)

    return not v200 or v200.itemType == snapshot.itemType
end

function self.getObservedChestFolder(p107) -- line: 2218
    -- upvalues: Players (copy)
    if p107.openedChest then
        return p107.openedChest
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("ObservedChestFolder")
    end

    if Character ~= nil then
        Character = Character.Value
    end

    return Character
end

function self.hasOpenInventoryApp(_, p109) -- line: 2233
    -- upvalues: BedwarsAppIds (copy)
    local INVENTORY = BedwarsAppIds.INVENTORY
    local v201 = table.find(p109, INVENTORY) ~= nil

    if not v201 then
        local CHEST_INVENTORY = BedwarsAppIds.CHEST_INVENTORY

        v201 = table.find(p109, CHEST_INVENTORY) ~= nil
    end

    return v201
end

function self.isInventoryOpen(p110) -- line: 2244
    -- upvalues: ClientStore (copy)
    return p110:hasOpenInventoryApp(ClientStore:getState().AppInfo.openApps)
end

Reflect.defineMetadata(self, "identifier", "client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    InventoryDraggingController = self
}
