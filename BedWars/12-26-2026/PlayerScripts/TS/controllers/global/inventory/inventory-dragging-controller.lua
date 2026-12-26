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
local applyInventorySlotDelta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-slot-delta").applyInventorySlotDelta
local getInventorySlotPreconditions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-slot-preconditions").getInventorySlotPreconditions
local predictInventorySlotAction = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-slot-prediction").predictInventorySlotAction
local InventorySlotError = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-slot-types").InventorySlotError
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local InventoryTouchSplitIndicator = RuntimeLib.import(script, script.Parent, "ui", "inventory-touch-split-indicator").InventoryTouchSplitIndicator

local function sameSlot(p1, p2) -- line: 39
    if p1.container == p2.container then
        return p1.index == p2.index
    end

    return false
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 45
        return "InventoryDraggingController"
    end
})

self.__index = self

function self.new(...) -- line: 50
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3) -- line: 54
    -- upvalues: RuntimeLib (copy), src (copy), LoggerProvider (copy)
    p3.slots = {}
    p3.inventoryRegions = {}
    p3.interactionVersion = 0
    p3.transactionQueue = RuntimeLib.Promise.resolve()
    p3.latestRevision = 0
    p3.catchingUp = false
    p3.pending = {}
    p3.nextSeq = 0
    p3.touchInputSinks = {}
    p3.touchDragging = { src.createBinding(false) }
    p3.cursorRejected = false
    p3.rejectionVersion = 0
    p3.logger = LoggerProvider.getLogger("InventoryDraggingController")
end

function self.onStart(p4) -- line: 69
    -- upvalues: inspect (copy), ContextActionService (copy), GamepadService (copy), GuiService (copy), Players (copy), UserInputService (copy), ClientStore (copy), BedwarsAppIds (copy), default (copy)
    default.Client:GetNamespace("Inventory"):Get("SlotStateChanged"):Connect(function(p5) -- line: 71
        -- upvalues: p4 (copy)
        return p4:applyUpdate(p5)
    end)
    UserInputService.InputBegan:Connect(function(p6) -- line: 74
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
    UserInputService.InputChanged:Connect(function(p7) -- line: 92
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
    UserInputService.InputEnded:Connect(function(p8) -- line: 130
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
    UserInputService.WindowFocusReleased:Connect(function() -- line: 168
        -- upvalues: p4 (copy)
        p4:cancelInteractions()
        p4:returnCursor()
    end)
    Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 172
        -- upvalues: p4 (copy)
        p4:cancelInteractions()
        p4:returnCursor()
    end)
    GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function() -- line: 176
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
    UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- line: 198
        -- upvalues: p4 (copy)
        p4:focusGamepadSlot()
        p4:updateCursor()
    end)
    ContextActionService:BindActionAtPriority("inventory-gamepad-quick-move", function(_, p10) -- line: 202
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
    ClientStore.changed:connect(function(p11, p12) -- line: 228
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
            task.defer(function() -- line: 240
                -- upvalues: p4 (copy)
                return p4:focusGamepadSlot()
            end)
        end
    end)
    p4:refresh():catch(function(p13) -- line: 246
        -- upvalues: p4 (copy), inspect (copy)
        p4.logger:Error("Inventory refresh failed: {error}", inspect(p13))
    end)
end

function self.registerSlot(p14, p15, p16, p17) -- line: 250
    -- upvalues: Maid (copy), GuiService (copy)
    local v10 = Maid.new()
    local t4 = {
        ref = p15,
        gui = p16,
        setRejected = p17
    }

    table.insert(p14.slots, t4)
    v10:GiveTask(p16:GetPropertyChangedSignal("AbsolutePosition"):Connect(function() -- line: 258
        -- upvalues: p14 (copy), p16 (copy), GuiService (copy)
        if GuiService.SelectedObject == p16 then
            p14:updateCursor()
        end
    end))

    if p14:isInventoryOpen() then
        task.defer(function() -- line: 264
            -- upvalues: p14 (copy)
            return p14:focusGamepadSlot()
        end)
    end

    v10:GiveTask(function() -- line: 268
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

function self.registerInventoryRegion(p18, p19) -- line: 279
    -- upvalues: Maid (copy)
    local v12 = Maid.new()

    table.insert(p18.inventoryRegions, p19)

    for _, v13 in { "AbsolutePosition", "AbsoluteSize", "Visible" } do
        v12:GiveTask(p19:GetPropertyChangedSignal(v13):Connect(function() -- line: 285
            -- upvalues: p18 (copy)
            return p18:updateTouchInputSinks()
        end))
    end

    p18:updateTouchInputSinks()
    v12:GiveTask(function() -- line: 290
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

function self.getSlot(p20, p21) -- line: 301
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

function self.getScrollingEnabled(p22, p23) -- line: 339
    return p22.touchDragging[1]:map(function(p24) -- line: 340
        -- upvalues: p23 (copy)
        return p23 and not p24
    end)
end

self.refresh = RuntimeLib.async(function(p25, p26) -- line: 344
    -- upvalues: RuntimeLib (copy), default (copy)
    p26 = p26 or p25:getObservedChestFolder()

    local v20 = RuntimeLib.await(default.Client:GetNamespace("Inventory"):Get("GetSlotState"):CallServer(p26))

    if not v20 or p26 and p25:getObservedChestFolder() ~= p26 then
        return nil
    end

    p25:applySnapshot(v20)
end)

function self.setOpenedChest(p27, p28) -- line: 355
    -- upvalues: inspect (copy)
    p27.openedChest = p28
    p27:refresh(p28):catch(function(p29) -- line: 357
        -- upvalues: p27 (copy), inspect (copy)
        p27.logger:Error("Inventory refresh failed: {error}", inspect(p29))
    end)
end

function self.returnCursor(p30) -- line: 361
    p30:transact({
        operation = "return_cursor"
    })
end

function self.swapHoveredToHotbar(p31, p32) -- line: 366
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

function self.transact(p33, p34) -- line: 384
    -- upvalues: RuntimeLib (copy)
    p33.lastClick = nil

    if p34.operation == "select_hotbar" then
        p33.latestHotbarSelection = p34
    end

    local v22 = p33:getObservedChestFolder()
    local interactionVersion = p33.interactionVersion

    return p33:queueTransaction(function() -- line: 391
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

function self.queueTransaction(p35, p36) -- line: 412
    -- upvalues: inspect (copy)
    local v24 = p35.transactionQueue:andThen(p36):catch(function(p37) -- line: 415
        -- upvalues: p35 (copy), inspect (copy)
        p35.logger:Error("Inventory transaction failed: {error}", inspect(p37))

        return false
    end)

    p35.transactionQueue = v24:andThen(function() -- line: 419
        return nil
    end)

    return v24
end

self.sendTransaction = RuntimeLib.async(function(p38, p39, p40, p41) -- line: 425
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
                local function v29(p42) -- line: 444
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

    local v37 = TransactSlots:CallServerAsync(t6):catch(function(p43) -- line: 517
        -- upvalues: p38 (copy), inspect (copy)
        p38.logger:Error("Inventory transaction failed: {error}", inspect(p43))

        return nil
    end):andThen(function(p44) -- line: 521
        -- upvalues: v25 (ref), p38 (copy), p39 (copy), p40 (copy), interactionVersion (copy), snapshot (copy), nextSeq (copy), RuntimeLib (copy), inspect (copy), InventorySlotError (copy)
        if p44 then
            if p44.state then
                p38:applySnapshot(p44.state)
            elseif p38.confirmed then
                local t7 = {}

                for v38, v39 in p38.confirmed do
                    t7[v38] = v39
                end

                local t8 = {}

                for v40, v41 in p38.confirmed.player do
                    t8[v40] = v41
                end

                t8.ackSeq = p44.ackSeq
                t7.player = t8
                p38:applySnapshot(t7)
            end

            if p44.ok then
                return true
            end

            if p39.operation == "return_cursor" and (p44.error == InventorySlotError.InventoryBusy or p44.error == InventorySlotError.ChestBusy) and v25 < 3 then
                return RuntimeLib.Promise.delay(0.1 * 2 ^ v25):andThen(function() -- line: 568
                    -- upvalues: v25 (ref), p38 (copy), p39 (copy), p40 (copy)
                    return p38:sendTransaction(p39, p40, v25 + 1)
                end)
            end

            local v42 = interactionVersion == p38.interactionVersion
            local v43

            if v42 then
                local t9 = {
                    InventorySlotError.MoveDenied,
                    InventorySlotError.TransferDenied,
                    InventorySlotError.SwapDenied,
                    InventorySlotError.DepositDenied,
                    InventorySlotError.DistributeDenied,
                    InventorySlotError.NoFreeSlot
                }
                local error = p44.error
                local v44 = table.find(t9, error) ~= nil

                v43 = v44 and p40 == p38:getObservedChestFolder() and p38:isInventoryOpen() and p38:canInteract()
            else
                v43 = v42
            end

            if v43 then
                p38:showRejectedChestDeposit(p39, snapshot, p40)
            end

            local v45 = p39.operation ~= "return_cursor" and not p38:isInventoryOpen()

            if v45 then
                local confirmed = p38.confirmed

                if confirmed ~= nil then
                    confirmed = confirmed.player.cursor
                end

                v45 = confirmed and #p38.pending == 0
            end

            if v45 then
                p38:returnCursor()
            end
        else
            local pending = p38.pending
            local t10 = {}
            local n1 = 0

            for v46, v47 in pending do
                local _ = v46 - 1

                if v47.seq ~= nextSeq == true then
                    n1 += 1
                    t10[n1] = v47
                end
            end

            p38.pending = t10

            if p38.confirmed then
                p38:render(p38:replay(p38.confirmed))
            end

            p38:refresh():catch(function(p45) -- line: 541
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

function self.showRejectedChestDeposit(p46, p47, p48, p49) -- line: 611
    -- upvalues: AudioManager (copy), GameSound (copy)
    if not p49 then
        return nil
    end

    local cursor = p48.player.cursor
    local v48 = p48.player.cursorOrigin == "chest"
    local operation = p47.operation
    local v50
    local v49

    if operation == "place" then
        local v51 = not v48

        if v51 then
            local target = p47.target

            if target ~= nil then
                target = target.container
            end

            v51 = target == "chest"
        end

        if v51 then
            v50 = true
        else
            if v48 and p47.target.container ~= "chest" then
                local v52

                for v53, v54 in p48.player.slots do
                    local _ = v53 - 1
                    local target = p47.target

                    if (v54.container == target.container and v54.index == target.index) == true then
                        v52 = v54
                        break
                    end

                    v52 = nil
                end

                v52 = v52 and v52.itemType ~= (if cursor == nil then cursor else cursor.itemType)

                if v52 then
                    v49 = p47.target
                end
            end

            v50 = false
        end
    elseif operation == "distribute" then
        v50 = not v48

        if v50 then
            local slots = p47.slots

            local function v55(p50) -- line: 666
                return p50.container == "chest"
            end

            v50 = false

            for v56, v57 in slots do
                local _ = v56 - 1

                if v57.container == "chest" then
                    v50 = true
                    break
                end

                v50 = false
            end
        end
    elseif operation == "quick_move" then
        local container = p47.slot.container

        if table.find({ "inventory", "hotbar" }, container) ~= nil then
            v49 = p47.slot
        end

        v50 = false
    elseif operation == "collect" then
        local slot = p47.slot

        if (if slot == nil then slot else slot.container) == "chest" then
            local itemType = p47.itemType

            if itemType == nil then
                itemType = p48.chest

                if itemType ~= nil then
                    local slots = itemType.slots

                    itemType = nil

                    for v58, v59 in slots do
                        local _ = v58 - 1

                        if (v59.container == slot.container and v59.index == slot.index) == true then
                            itemType = v59
                            break
                        end

                        itemType = nil
                    end

                    if itemType ~= nil then
                        itemType = itemType.itemType
                    end
                end
            end

            v50 = not v48

            if v50 then
                v50 = cursor ~= nil and cursor.itemType == itemType
            end

            if not v50 then
                local target

                for v60, v61 in p48.player.slots do
                    local _ = v60 - 1

                    if (v61.itemType == itemType and (v61.container == "inventory" or v61.container == "hotbar")) == true then
                        target = v61
                        break
                    end

                    target = nil
                end

                v49 = target
            end
        else
            v50 = false
        end
    else
        if operation == "swap_hotbar" and p47.slot.container == "chest" then
            local chest = p48.chest

            if chest ~= nil then
                local slots = chest.slots

                chest = nil

                for v62, v63 in slots do
                    local _ = v62 - 1
                    local slot = p47.slot

                    if (v63.container == slot.container and v63.index == slot.index) == true then
                        chest = v63
                        break
                    end

                    chest = nil
                end
            end

            local v64

            for v65, v66 in p48.player.slots do
                local _ = v65 - 1
                local target = p47.target

                if (v66.container == target.container and v66.index == target.index) == true then
                    v64 = v66
                    break
                end

                v64 = nil
            end

            v64 = v64 and (v64.itemType ~= (if chest == nil then chest else chest.itemType) or v64.amount > chest.amount)

            if v64 then
                v49 = p47.target
            end
        end

        v50 = false
    end

    if not v50 then
        cursor = nil

        for v67, v68 in p48.player.slots do
            local _ = v67 - 1
            local v69 = v49

            if v49 then
                v69 = v68.container == v49.container and v68.index == v49.index
            end

            if v69 == true then
                cursor = v68
                break
            end

            cursor = nil
        end
    end

    if not cursor then
        return nil
    end

    p46:clearRejection()

    if v50 then
        p46.cursorRejected = true
        p46:updateCursor()
    elseif v49 then
        local v70

        for v71, v72 in p46.slots do
            local _ = v71 - 1
            local ref = v72.ref

            if (ref.container == v49.container and ref.index == v49.index) == true then
                v70 = v72
                break
            end

            v70 = nil
        end

        p46.rejectedSlot = v70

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

    task.delay(0.35, function() -- line: 849
        -- upvalues: p46 (copy), rejectionVersion (copy)
        if rejectionVersion == p46.rejectionVersion then
            p46:clearRejection()
        end
    end)
    AudioManager:playAudio(GameSound.UI_ERROR)
end

function self.clearRejection(p51) -- line: 856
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

function self.beginPress(p52, p53) -- line: 870
    -- upvalues: GamepadService (copy), InventoryTouchSplitIndicator (copy)
    local v73 = p52:getPressPosition(p53)

    if not v73 then
        return nil
    end

    p52.pointerPosition = v73

    local v74 = p52:findSlot(v73)

    if p53.KeyCode == Enum.KeyCode.ButtonA and not GamepadService.GamepadCursorEnabled and not v74 then
        return nil
    end

    local v75 = p53.UserInputType == Enum.UserInputType.Touch
    local v76 = if p53.UserInputType == Enum.UserInputType.MouseButton2 then "right" else "left"
    local v77 = p52.pendingPickup and p52:isPressCurrent(p52.pendingPickup)
    local v78 = v74 ~= nil and v76 == "left"
    local v79

    if v75 then
        local snapshot = p52.snapshot

        if snapshot ~= nil then
            snapshot = snapshot.player.cursor
        end

        local v80 = not snapshot

        if v80 then
            v79 = not v77 and v74 ~= nil and p52:isScrollableSlot(v74, v73)
        else
            v79 = v80
        end
    else
        v79 = v75
    end

    local t11 = {
        startedWithCursor = false,
        ref = v74,
        input = p53,
        position = v73,
        pressedAt = os.clock(),
        button = v76,
        visited = if v74 then { v74 } else {},
        version = p52.interactionVersion,
        chestFolder = p52:getObservedChestFolder(),
        waitingForHold = v78 or v79,
        quickMoveOnRelease = v78,
        scrollGesture = v79
    }
    local v82

    if v75 then
        local snapshot = p52.snapshot

        if snapshot ~= nil then
            snapshot = snapshot.player.cursor
        end

        v82 = snapshot or v77
    else
        v82 = v75
    end

    if v82 then
        p52.touchDragging[2](true)
    end

    local touchSplitIndicator = p52.touchSplitIndicator

    if touchSplitIndicator ~= nil then
        touchSplitIndicator:destroy()
    end

    p52.touchSplitIndicator = nil

    local lastClick = p52.lastClick

    p52.lastClick = nil

    if lastClick and v76 == "left" and v74 then
        local ref = lastClick.ref

        if ref.container == v74.container and ref.index == v74.index and os.clock() - lastClick.time < 0.3 and p52:isPressCurrent(lastClick.press) then
            t11.collectItemType = lastClick.itemType
        end
    end

    local v83 = v75 and v74
    local v84

    if v83 then
        local v85 = p52:getSlot(v74)

        if v85 ~= nil then
            v85 = v85.amount
        end

        if v85 == nil then
            v85 = 0
        end

        local v86 = v85 > 1

        if v86 then
            local snapshot = p52.snapshot

            if snapshot ~= nil then
                snapshot = snapshot.player.cursor
            end

            v84 = not snapshot and not v77
        else
            v84 = v86
        end
    else
        v84 = v83
    end

    if v84 then
        local v87 = InventoryTouchSplitIndicator.new()

        t11.splitIndicator = v87
        p52.touchSplitIndicator = v87
        task.delay(0.1, function() -- line: 961
            -- upvalues: p52 (copy), v73 (copy), t11 (copy), v87 (copy)
            if p52.press ~= t11 or not t11.waitingForHold or t11.touchPanned or not p52:isPressCurrent(t11) then
                return nil
            end

            v87:start(v73, 0.35)
        end)
    end

    p52.press = t11

    if t11.waitingForHold then
        if v79 then
            task.delay(0.2, function() -- line: 971
                -- upvalues: p52 (copy), t11 (copy)
                if p52.press ~= t11 or not t11.waitingForHold or t11.touchPanned or not p52:isPressCurrent(t11) then
                    return nil
                end

                t11.scrollGesture = false
                p52.touchDragging[2](true)
            end)
        end

        task.delay(v75 and 0.45 or 0.2, function() -- line: 979
            -- upvalues: p52 (copy), t11 (copy), v75 (copy)
            local v88 = true

            if p52.press ~= t11 or not t11.waitingForHold or t11.touchPanned then
            elseif p52:isPressCurrent(t11) then
                if v75 then
                    t11.button = "right"
                end

                v88 = false
            end

            if v88 then
                local splitIndicator = t11.splitIndicator

                if splitIndicator ~= nil then
                    splitIndicator:destroy()
                end

                return nil
            end

            p52:startPress(t11)
        end)
    else
        p52:startPress(t11)
    end

    p52:moveCursor(v73)
end

function self.movePress(p54, p55) -- line: 997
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

    local v89 = p54:findSlot(p55)
    local v90

    if v89 then
        local v91 = false

        for v92, v93 in press.visited do
            local _ = v92 - 1

            if v93.container == v89.container and v93.index == v89.index then
                v91 = true
                break
            end
        end

        v90 = not v91
    else
        v90 = v89
    end

    if not v90 then
        return
    end

    table.insert(press.visited, v89)

    if press.button == "right" then
        p54:queueTransaction(RuntimeLib.async(function() -- line: 1056
            -- upvalues: p54 (copy), press (copy), v89 (copy), RuntimeLib (copy)
            if RuntimeLib.await(press.ready) and press.startedWithCursor then
                return p54:placeOne(press, v89)
            end

            return false
        end))
    end
end

function self.startPress(p56, p57) -- line: 1065
    p56.lastClick = nil
    p57.waitingForHold = false

    if p57.input.UserInputType == Enum.UserInputType.Touch then
        p56.touchDragging[2](true)
    end

    p57.ready = p56:preparePress(p57)
end

function self.preparePress(p58, p59) -- line: 1073
    -- upvalues: RuntimeLib (copy)
    local ref, button = p59.ref, p59.button
    local snapshot = p58.snapshot

    if snapshot ~= nil then
        snapshot = snapshot.player.cursor
    end

    if not snapshot and ref and p58:getSlot(ref) then
        p58.pendingPickup = p59
    end

    return p58:queueTransaction(RuntimeLib.async(function() -- line: 1088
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

        local v94 = p58:getSlot(ref)

        if v94 ~= nil then
            v94 = v94.amount
        end

        if v94 == nil then
            v94 = 0
        end

        local v95 = RuntimeLib.await(p58:sendTransaction({
            operation = "pickup",
            slot = ref,
            mode = button == "right" and "half" or "all"
        }, p59.chestFolder))

        if v95 and button == "right" and v94 > 1 and p58:isPressCurrent(p59) then
            local splitIndicator = p59.splitIndicator

            if splitIndicator ~= nil then
                splitIndicator:complete()
            end

            return v95
        end

        local splitIndicator = p59.splitIndicator

        if splitIndicator ~= nil then
            splitIndicator:destroy()
        end

        return v95
    end)):andThen(function(p60) -- line: 1146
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

function self.endPress(p61, p62) -- line: 1160
    -- upvalues: RuntimeLib (copy), Flamework (copy), ClientStore (copy), BedwarsAppIds (copy)
    local press = p61.press

    p61.press = nil
    p61.touchDragging[2](false)

    if not press then
        return nil
    end

    local v96 = p61:getPressPosition(p62)

    if not v96 then
        return nil
    end

    local v97 = p61:findSlot(v96)

    if press.waitingForHold then
        local splitIndicator = press.splitIndicator

        if splitIndicator ~= nil then
            splitIndicator:destroy()
        end

        local v98 = (v96 - press.position).Magnitude > 8

        if press.touchPanned or v98 and press.input.UserInputType == Enum.UserInputType.Touch then
            p61.lastClick = nil

            return nil
        end

        if press.quickMoveOnRelease and press.ref and (not v98 or p61:isQuickClick(press)) then
            local ref = press.ref

            if not v98 and (not v97 or not (ref.container == v97.container and ref.index == v97.index)) then
                return nil
            end

            if press.collectItemType then
                p61:queueTransaction(RuntimeLib.async(function() -- line: 1189
                    -- upvalues: p61 (copy), press (copy), ref (copy)
                    if not p61:isPressCurrent(press) then
                        return false
                    end

                    local v99 = p61:getSlot(ref)

                    if v99 == nil then
                        local snapshot = p61.snapshot

                        if snapshot ~= nil then
                            snapshot = snapshot.player.cursor
                        end

                        v99 = snapshot
                    end

                    if not v99 or v99.itemType == press.collectItemType then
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

                local v100 = snapshot2 ~= nil or p61.pendingPickup ~= nil
                local v101 = snapshot

                if snapshot then
                    local container = ref.container

                    v101 = table.find({ "inventory", "hotbar", "chest" }, container) ~= nil
                end

                local t14 = if v101 then {
                    ref = ref,
                    press = press,
                    time = os.clock(),
                    itemType = snapshot.itemType
                } else nil

                p61.lastClick = t14
                p61:queueTransaction(RuntimeLib.async(function() -- line: 1252
                    -- upvalues: p61 (copy), press (copy), ref (copy), v100 (copy), t14 (copy), RuntimeLib (copy)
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

                        if v100 == (snapshot ~= nil) then
                            local snapshot = p61.snapshot

                            if snapshot ~= nil then
                                snapshot = snapshot.player.cursor
                            end

                            if snapshot == nil then
                                snapshot = p61:getSlot(ref)
                            end

                            if not (t14 and (if snapshot == nil then snapshot else snapshot.itemType) ~= t14.itemType) then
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

    local v102 = (press.input.UserInputType == Enum.UserInputType.MouseButton1 or press.input.UserInputType == Enum.UserInputType.Touch) and not press.ref and (v96 - press.position).Magnitude <= 8 and not v97 and p61:isInventoryBackground(press.position) and p61:isInventoryBackground(v96)

    local function v103() -- line: 1321
        -- upvalues: p61 (copy), press (copy), v102 (copy), Flamework (copy), ClientStore (copy), BedwarsAppIds (copy)
        local v104 = v102

        if v102 then
            v104 = press.version == p61.interactionVersion and p61:isInventoryOpen() and press.chestFolder == p61:getObservedChestFolder()
        end

        if v104 then
            local v105 = not p61:canInteract()

            if not v105 then
                local snapshot = p61.snapshot

                if snapshot ~= nil then
                    snapshot = snapshot.player.cursor
                end

                v105 = not snapshot and not p61.pendingPickup
            end

            v104 = v105
        end

        if not v104 then
            return false
        end

        for _, v106 in ClientStore:getState().AppInfo.openApps do
            if v106 == BedwarsAppIds.INVENTORY or v106 == BedwarsAppIds.CHEST_INVENTORY then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(v106)
            end
        end

        return true
    end

    if v103() then
        return nil
    end

    p61:queueTransaction(RuntimeLib.async(function() -- line: 1351
        -- upvalues: p61 (copy), press (copy), v96 (copy), v97 (copy), v103 (copy), RuntimeLib (copy)
        local v107 = RuntimeLib.await(press.ready)

        if v103() then
            return true
        end

        if not (v107 and p61:isPressCurrent(press)) then
            return false
        end

        if press.button == "right" and press.startedWithCursor then
            return true
        end

        if v97 then
            local t15 = {}
            local n2 = 0

            for v108, v109 in press.visited do
                local _ = v108 - 1

                if p61:isValidDistributionTarget(v109) == true then
                    n2 += 1
                    t15[n2] = v109
                end
            end

            local v110, t16, v111

            if press.input.UserInputType ~= Enum.UserInputType.Touch and press.startedWithCursor and #t15 > 1 then
                v110 = p61
                t16 = {
                    operation = "distribute",
                    slots = t15
                }
                v111 = if press.button == "right" then "one_each" else "even"
                t16.mode = v111

                return v110:sendTransaction(t16, press.chestFolder)
            end

            if not press.startedWithCursor and press.ref then
                local ref = press.ref

                if v97.container == ref.container and v97.index == ref.index then
                    return true
                end
            end

            return p61:sendTransaction({
                operation = "place",
                target = v97,
                mode = not (press.button == "right" and press.startedWithCursor) and "all" or "one"
            }, press.chestFolder)
        end

        local v113 = false

        for v114, v115 in p61.inventoryRegions do
            local _ = v114 - 1

            if p61:isGuiAtPosition(v96, v115) then
                v113 = true
                break
            end
        end

        if v113 then
            return false
        end

        local v116 = not press.startedWithCursor and press.ref

        v116 = v116 and (v96 - press.position).Magnitude <= 8

        if v116 then
            return true
        end

        return p61:sendTransaction({
            operation = "drop",
            mode = press.button == "right" and "one" or "all"
        }, press.chestFolder)
    end))
end

function self.placeOne(p63, p64, p65, p66) -- line: 1424
    -- upvalues: RuntimeLib (copy)
    local v117 = not p63:isPressCurrent(p64)

    if not v117 then
        local snapshot = p63.snapshot

        if snapshot ~= nil then
            snapshot = snapshot.player.cursor
        end

        v117 = not snapshot
    end

    if not v117 then
        if p65 then
            if p63:isValidDistributionTarget(p65) then
                return p63:sendTransaction({
                    operation = "place",
                    mode = "one",
                    target = p65
                }, p64.chestFolder)
            end
        else
            local v118

            if p66 then
                local v119 = false

                for v120, v121 in p63.inventoryRegions do
                    local _ = v120 - 1

                    if p63:isGuiAtPosition(p66, v121) then
                        v119 = true
                        break
                    end
                end

                v118 = not v119
            else
                v118 = p66
            end

            if v118 then
                return p63:sendTransaction({
                    operation = "drop",
                    mode = "one"
                }, p64.chestFolder)
            end
        end
    end

    return RuntimeLib.Promise.resolve(false)
end

function self.isQuickClick(_, p68) -- line: 1471
    if p68.input.UserInputType == Enum.UserInputType.Touch then
        return false
    end

    return os.clock() - p68.pressedAt < 0.15
end

function self.isPressCurrent(p69, p70) -- line: 1474
    if p70.version == p69.interactionVersion then
        return p69:isInventoryOpen() and p69:canInteract() and p70.chestFolder == p69:getObservedChestFolder()
    end

    return false
end

function self.cancelInteractions(p71) -- line: 1477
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

function self.beginGameplayHotbarPress(p72, p73) -- line: 1493
    -- upvalues: KnitClient (copy), ClientStore (copy), PlaceUtil (copy)
    if PlaceUtil.isGameServer() and KnitClient.Controllers.SpectateController:isSpectating() then
        return nil
    end

    local v122 = Vector2.new(p73.Position.X, p73.Position.Y)
    local v123 = p72:findSlot(v122)

    if (if v123 == nil then v123 else v123.container) ~= "hotbar" then
        return nil
    end

    local v124 = ClientStore:getState().Inventory.observedInventory.hotbar[v123.index + 1]

    if v124 ~= nil then
        v124 = v124.item
    end

    if not v124 then
        return nil
    end

    p72.gameplayHotbarPress = {
        dragging = false,
        input = p73,
        index = v123.index,
        item = v124,
        version = p72.interactionVersion,
        position = v122
    }
    p72.pointerPosition = v122
    p72:updateCursor()
end

function self.endGameplayHotbarPress(p74, p75) -- line: 1525
    -- upvalues: RuntimeLib (copy), ClientStore (copy)
    local gameplayHotbarPress = p74.gameplayHotbarPress

    p74.gameplayHotbarPress = nil
    p74:updateCursor()

    local v125, v126

    if not gameplayHotbarPress or not p74:canInteract() or p74:isInventoryOpen() then
        return nil
    else
        v125 = Vector2.new(p75.Position.X, p75.Position.Y)
        v126 = not gameplayHotbarPress.dragging and (v125 - gameplayHotbarPress.position).Magnitude <= 8
    end

    if v126 then
        return nil
    end

    local v128 = p74:findSlot(v125)

    if v128 and (v128.container ~= "hotbar" or v128.index == gameplayHotbarPress.index) then
        return nil
    end

    p74:queueTransaction(RuntimeLib.async(function() -- line: 1545
        -- upvalues: p74 (copy), gameplayHotbarPress (copy), v128 (copy), RuntimeLib (copy), ClientStore (copy)
        local v129 = gameplayHotbarPress.version ~= p74.interactionVersion or not p74:canInteract()

        if not v129 then
            local v130 = ClientStore:getState().Inventory.observedInventory.hotbar[gameplayHotbarPress.index + 1]

            if v130 ~= nil then
                v130 = v130.item

                if v130 ~= nil then
                    v130 = v130.tool
                end
            end

            v129 = v130 ~= gameplayHotbarPress.item.tool
        end

        if not v129 then
            local t19 = {
                container = "hotbar",
                index = gameplayHotbarPress.index
            }

            if v128 then
                return p74:sendTransaction({
                    operation = "swap_hotbar",
                    slot = t19,
                    target = v128
                })
            end

            if RuntimeLib.await(p74:sendTransaction({
                operation = "pickup",
                mode = "all",
                slot = t19
            })) then
                if gameplayHotbarPress.version == p74.interactionVersion and p74:canInteract() and not p74:isInventoryOpen() then
                    local v131 = RuntimeLib.await(p74:sendTransaction({
                        operation = "drop",
                        mode = "all"
                    }))

                    if not v131 then
                        RuntimeLib.await(p74:sendTransaction({
                            operation = "return_cursor"
                        }))
                    end

                    return v131
                end

                RuntimeLib.await(p74:sendTransaction({
                    operation = "return_cursor"
                }))
            end
        end

        return false
    end))
end

function self.applyUpdate(p76, p77) -- line: 1596
    -- upvalues: applyInventorySlotDelta (copy)
    p76.latestRevision = math.max(p76.latestRevision, p77.player.revision)
    p76.latestChest = p77.chest

    local confirmed = p76.confirmed
    local v132

    if p77.player.slots ~= nil then
        v132 = p77.player
    else
        local v134 = applyInventorySlotDelta(if confirmed == nil then confirmed else confirmed.player, p77.player)

        v132 = if v134 ~= nil then v134 elseif confirmed ~= nil then confirmed.player else confirmed
    end

    local chest = if p77.chest and p77.chest.slots ~= nil then p77.chest elseif confirmed ~= nil then confirmed.chest else confirmed

    if v132 then
        p76:applySnapshot({
            player = v132,
            chest = chest
        })
    end

    if p76:isBehind() then
        p76:catchUp()
    end
end

function self.isBehind(p78) -- line: 1640
    local confirmed = p78.confirmed
    local latestChest, v135

    if not confirmed or confirmed.player.revision < p78.latestRevision then
        return true
    else
        latestChest = p78.latestChest
        v135 = latestChest ~= nil and latestChest.chestFolder == p78:getObservedChestFolder()
    end

    if not v135 then
        return v135
    end

    local chest = confirmed.chest

    if chest ~= nil then
        chest = chest.chestFolder
    end

    return chest ~= latestChest.chestFolder or confirmed.chest.revision < latestChest.revision
end

self.catchUp = RuntimeLib.async(function(p79) -- line: 1660
    -- upvalues: RuntimeLib (copy), inspect (copy)
    if p79.catchingUp then
        return nil
    end

    p79.catchingUp = true

    local n3 = 0
    local v137 = false

    while true do
        if v137 then
            n3 += 1
        else
            v137 = true
        end

        if n3 < 5 and p79:isBehind() then
            RuntimeLib.await(p79:refresh():catch(function(p80) -- line: 1677
                -- upvalues: p79 (copy), inspect (copy)
                p79.logger:Error("Inventory refresh failed: {error}", inspect(p80))
            end))
            continue
        end

        break
    end

    p79.catchingUp = false
end)

function self.applySnapshot(p81, p82) -- line: 1684
    local confirmed = p81.confirmed
    local _math = math
    local ackSeq = p82.player.ackSeq

    if ackSeq == nil then
        ackSeq = 0
    end

    local v138 = if confirmed == nil then confirmed else confirmed.player.ackSeq

    if v138 == nil then
        v138 = 0
    end

    local v139 = _math.max(ackSeq, v138)
    local v140 = p82

    if confirmed and p82.player.revision < confirmed.player.revision then
        v140 = {}

        for v141, v142 in p82 do
            v140[v141] = v142
        end

        v140.player = confirmed.player
    end

    local v143 = p81:getObservedChestFolder()
    local chest = v140.chest

    if chest ~= nil then
        chest = chest.chestFolder
    end

    if chest ~= v143 then
        local t20 = {}

        for v144, v145 in v140 do
            t20[v144] = v145
        end

        v140 = t20

        local chest

        if confirmed ~= nil then
            chest = confirmed.chest

            if chest ~= nil then
                chest = chest.chestFolder
            end
        else
            chest = confirmed
        end

        t20.chest = if chest ~= v143 then nil elseif confirmed == nil then confirmed else confirmed.chest
    end

    local v146 = if confirmed == nil then confirmed else confirmed.chest

    if v146 then
        local chest = v140.chest

        if chest ~= nil then
            chest = chest.chestFolder
        end

        v146 = chest == confirmed.chest.chestFolder and v140.chest.revision < confirmed.chest.revision
    end

    local v147 = v140

    if v146 then
        v147 = {}

        for v148, v149 in v140 do
            v147[v148] = v149
        end

        v147.chest = confirmed.chest
    end

    if v147.player.ackSeq ~= v139 then
        local t21 = {}

        for v150, v151 in v147 do
            t21[v150] = v151
        end

        local t22 = {}

        for v152, v153 in v147.player do
            t22[v152] = v153
        end

        v147 = t21
        t22.ackSeq = v139
        t21.player = t22
    end

    local v154 = #p81.pending
    local pending = p81.pending
    local t23 = {}
    local n4 = 0

    for v155, v156 in pending do
        local _ = v155 - 1

        if v139 < v156.seq == true then
            n4 += 1
            t23[n4] = v156
        end
    end

    p81.pending = t23

    local v157 = confirmed and #p81.pending == v154 and confirmed.player.revision == v147.player.revision and confirmed.player.ackSeq == v147.player.ackSeq
    local v158

    if v157 then
        local chest = confirmed.chest

        if chest ~= nil then
            chest = chest.chestFolder
        end

        local chest2 = v147.chest

        if chest2 ~= nil then
            chest2 = chest2.chestFolder
        end

        local v159 = chest == chest2

        if v159 then
            local chest = confirmed.chest

            if chest ~= nil then
                chest = chest.revision
            end

            local chest2 = v147.chest

            if chest2 ~= nil then
                chest2 = chest2.revision
            end

            local v160 = chest == chest2

            if v160 then
                local chest = confirmed.chest

                if chest ~= nil then
                    chest = chest.slotCount
                end

                local chest2 = v147.chest

                if chest2 ~= nil then
                    chest2 = chest2.slotCount
                end

                v158 = chest == chest2
            else
                v158 = v160
            end
        else
            v158 = v159
        end
    else
        v158 = v157
    end

    if v158 then
        return nil
    end

    p81.confirmed = v147
    p81:render(p81:replay(v147))
end

function self.replay(p83, p84) -- line: 1832
    -- upvalues: predictInventorySlotAction (copy)
    for _, v162 in p83.pending do
        p84 = predictInventorySlotAction(p84, v162.request) or p84
    end

    return p84
end

function self.render(p85, p86) -- line: 1838
    -- upvalues: ClientStore (copy)
    local snapshot = p85.snapshot

    if p86 == snapshot then
        return nil
    end

    p85.snapshot = p86
    ClientStore:dispatch({
        type = "InventorySlotSnapshot",
        snapshot = p86
    })

    local press = p85.press

    if snapshot ~= nil then
        snapshot = snapshot.player.cursor
    end

    local v163 = not snapshot
    local v164, v165

    if v163 then
        local cursor = p86.player.cursor

        if cursor then
            v164 = if press ~= nil then press.waitingForHold else press
            v165 = v164 and not press.quickMoveOnRelease and not press.touchPanned and p85:isPressCurrent(press)
        else
            v165 = cursor
        end
    else
        v165 = v163
    end

    if v165 then
        p85:startPress(press)
    end

    p85:updateCursor()
end

function self.updateCursor(p87) -- line: 1872
    -- upvalues: GamepadService (copy), Players (copy), UserInputService (copy), getItemMeta (copy)
    local gameplayHotbarPress = p87.gameplayHotbarPress

    if gameplayHotbarPress ~= nil then
        gameplayHotbarPress = gameplayHotbarPress.dragging
    end

    local v166 = if gameplayHotbarPress then p87.gameplayHotbarPress.item else nil

    if v166 == nil then
        local snapshot

        if p87:isInventoryOpen() then
            snapshot = p87.snapshot

            if snapshot ~= nil then
                snapshot = snapshot.player.cursor
            end
        end

        v166 = snapshot
    end

    if not (v166 and p87:canInteract()) then
        local cursorGui = p87.cursorGui

        if cursorGui ~= nil then
            cursorGui:Destroy()
        end

        p87.cursorGui = nil
        p87.cursorImage = nil
        p87.cursorAmount = nil
        p87.touchInputSinks = {}

        return nil
    end

    if not p87.cursorGui then
        local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

        if not PlayerGui then
            return nil
        end

        local ScreenGui = Instance.new("ScreenGui")

        ScreenGui.Name = "InventoryCursor"
        ScreenGui.DisplayOrder = 10000
        ScreenGui.IgnoreGuiInset = true
        ScreenGui.ResetOnSpawn = false
        ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 1913
            -- upvalues: p87 (copy)
            return p87:updateTouchInputSinks()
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
        p87.cursorGui = ScreenGui
        p87.cursorImage = ImageLabel
        p87.cursorAmount = TextLabel
    end

    local image = getItemMeta(v166.itemType).image

    if image == nil then
        image = ""
    end

    p87.cursorImage.Image = image

    local cursorImage = p87.cursorImage

    if p87.cursorRejected then
        cursorImage.ImageColor3 = Color3.fromRGB(255, 71, 71)
    else
        cursorImage.ImageColor3 = Color3.fromRGB(255, 255, 255)
    end

    local cursorAmount = p87.cursorAmount

    if v166.amount > 1 then
        cursorAmount.Text = tostring(v166.amount)
    else
        cursorAmount.Text = ""
    end

    p87:updateTouchInputSinks()

    local v167

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or GamepadService.GamepadCursorEnabled then
        v167 = nil
    else
        v167 = p87:getSelectedSlot()

        if v167 ~= nil then
            v167 = v167.gui
        end
    end

    p87:moveCursor(if v167 then v167.AbsolutePosition + v167.AbsoluteSize / 2 else p87.pointerPosition or p87:getMousePosition())
end

function self.getSelectedSlot(p88) -- line: 1968
    -- upvalues: GuiService (copy)
    local SelectedObject = GuiService.SelectedObject

    for v170, v171 in p88.slots do
        local _ = v170 - 1

        if (SelectedObject ~= nil and (SelectedObject == v171.gui or SelectedObject:IsDescendantOf(v171.gui)) and p88:isGuiAtPosition(v171.gui.AbsolutePosition + v171.gui.AbsoluteSize / 2, v171.gui)) == true then
            return v171
        end
    end

    return nil
end

function self.focusGamepadSlot(p89) -- line: 1992
    -- upvalues: GamepadService (copy), GuiService (copy), UserInputService (copy)
    if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or GamepadService.GamepadCursorEnabled or not p89:isInventoryOpen() or not p89:canInteract() then
        return nil
    end

    local SelectedObject = GuiService.SelectedObject

    if SelectedObject then
        local v172 = p89:getSelectedSlot()

        if not v172 then
            v172 = false

            for v173, v174 in p89.inventoryRegions do
                local _ = v173 - 1

                if SelectedObject == v174 or SelectedObject:IsDescendantOf(v174) then
                    v172 = true
                    break
                end

                v172 = false
            end
        end

        SelectedObject = v172 and p89:isGuiAtPosition(SelectedObject.AbsolutePosition + SelectedObject.AbsoluteSize / 2, SelectedObject)
    end

    if SelectedObject then
        return nil
    end

    local v175

    for v176, v177 in p89.slots do
        local _ = v176 - 1

        if (v177.ref.container == "inventory" and p89:isGuiAtPosition(v177.gui.AbsolutePosition + v177.gui.AbsoluteSize / 2, v177.gui)) == true then
            v175 = v177
            break
        end

        v175 = nil
    end

    if v175 then
        GuiService.SelectedObject = v175.gui
    end
end

function self.updateTouchInputSinks(p90) -- line: 2052
    -- upvalues: DeviceUtil (copy), GuiService (copy)
    local cursorGui = p90.cursorGui

    if not cursorGui then
        return nil
    end

    local v178 = not DeviceUtil.isMobileControls() or not p90:isInventoryOpen()

    if not v178 then
        local snapshot = p90.snapshot

        if snapshot ~= nil then
            snapshot = snapshot.player.cursor
        end

        v178 = not snapshot
    end

    if v178 then
        for _, v179 in p90.touchInputSinks do
            v179.Visible = false
        end

        return nil
    end

    local AbsoluteSize = cursorGui.AbsoluteSize
    local GuiInset = GuiService:GetGuiInset()
    local t24 = {
        {
            x = 0,
            y = 0,
            width = AbsoluteSize.X,
            height = AbsoluteSize.Y
        }
    }

    for _, v180 in p90.inventoryRegions do
        if p90:isGuiAtPosition(v180.AbsolutePosition, v180) then
            local v181 = v180.AbsolutePosition + GuiInset
            local t25 = {}

            for _, v182 in t24 do
                local v183 = math.max(v182.x, v181.X)
                local v184 = math.max(v182.y, v181.Y)
                local v187 = math.min(v182.x + v182.width, v181.X + v180.AbsoluteSize.X)
                local v190 = math.min(v182.y + v182.height, v181.Y + v180.AbsoluteSize.Y)

                if v187 <= v183 or v190 <= v184 then
                    table.insert(t25, v182)
                else
                    if v182.y < v184 then
                        table.insert(t25, {
                            x = v182.x,
                            y = v182.y,
                            width = v182.width,
                            height = v184 - v182.y
                        })
                    end

                    if v190 < v182.y + v182.height then
                        table.insert(t25, {
                            x = v182.x,
                            y = v190,
                            width = v182.width,
                            height = v182.y + v182.height - v190
                        })
                    end

                    if v182.x < v183 then
                        table.insert(t25, {
                            x = v182.x,
                            y = v184,
                            width = v183 - v182.x,
                            height = v190 - v184
                        })
                    end

                    if v187 < v182.x + v182.width then
                        table.insert(t25, {
                            x = v187,
                            y = v184,
                            width = v182.x + v182.width - v187,
                            height = v190 - v184
                        })
                    end
                end
            end

            t24 = t25
        end
    end

    while #p90.touchInputSinks < #t24 do
        local ImageButton = Instance.new("ImageButton")

        ImageButton.Name = "TouchInputSink"
        ImageButton.BackgroundTransparency = 1
        ImageButton.BorderSizePixel = 0
        ImageButton.ImageTransparency = 1
        ImageButton.AutoButtonColor = false
        ImageButton.Selectable = false
        ImageButton.Active = true
        ImageButton.Parent = cursorGui
        table.insert(p90.touchInputSinks, ImageButton)
    end

    local n5 = 0
    local v191 = false

    while true do
        if v191 then
            n5 += 1
        else
            v191 = true
        end

        if not (n5 < #t24) then
            break
        end

        local v192 = t24[n5 + 1]
        local v193 = p90.touchInputSinks[n5 + 1]

        v193.Position = UDim2.fromOffset(v192.x, v192.y)
        v193.Size = UDim2.fromOffset(v192.width, v192.height)

        if v192.width > 0 then
            v193.Visible = v192.height > 0
        else
            v193.Visible = false
        end
    end

    local v194 = #t24
    local v195 = false

    while true do
        if v195 then
            v194 += 1
        else
            v195 = true
        end

        if v194 < #p90.touchInputSinks then
            p90.touchInputSinks[v194 + 1].Visible = false
            continue
        end

        break
    end
end

function self.moveCursor(p91, p92) -- line: 2180
    -- upvalues: GuiService (copy)
    local GuiInset = GuiService:GetGuiInset()

    if p91.cursorImage then
        p91.cursorImage.Position = UDim2.fromOffset(p92.X + GuiInset.X, p92.Y + GuiInset.Y)
    end
end

function self.getMousePosition(_) -- line: 2186
    -- upvalues: GuiService (copy), UserInputService (copy)
    local GuiInset = GuiService:GetGuiInset()

    return UserInputService:GetMouseLocation() - GuiInset
end

function self.getPressPosition(p94, p95) -- line: 2190
    -- upvalues: GamepadService (copy)
    if p95.KeyCode ~= Enum.KeyCode.ButtonA then
        return Vector2.new(p95.Position.X, p95.Position.Y)
    end

    if GamepadService.GamepadCursorEnabled then
        return p94:getMousePosition()
    end

    local v196 = p94:getSelectedSlot()

    if v196 ~= nil then
        v196 = v196.gui
    end

    if v196 ~= nil then
        v196 = v196.AbsolutePosition + v196.AbsoluteSize / 2
    end

    return v196
end

function self.canInteract(_) -- line: 2210
    -- upvalues: KnitClient (copy), Players (copy), ClientStore (copy), PlaceUtil (copy)
    if ClientStore:getState().Inventory.observedPlayer == Players.LocalPlayer then
        return not PlaceUtil.isGameServer() or not KnitClient.Controllers.SpectateController:isSpectating()
    end

    return false
end

function self.findSlot(p97, p98) -- line: 2213
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui then
        for _, v197 in PlayerGui:GetGuiObjectsAtPosition(p98.X, p98.Y) do
            if not p97.cursorGui or not v197:IsDescendantOf(p97.cursorGui) then
                local v201

                for v202, v203 in p97.slots do
                    local _ = v202 - 1

                    if (v197 == v203.gui or v197:IsDescendantOf(v203.gui)) == true then
                        v201 = v203
                        break
                    end

                    v201 = nil
                end

                if v201 and p97:isGuiAtPosition(p98, v201.gui) then
                    return v201.ref
                end

                if v197.Active then
                    return nil
                end
            end
        end
    end

    return nil
end

function self.isInventoryBackground(p99, p100) -- line: 2245
    -- upvalues: Players (copy)
    if not Players.LocalPlayer:FindFirstChildOfClass("PlayerGui") then
        return false
    end

    local v204 = false

    for v205, v206 in p99.inventoryRegions do
        local _ = v205 - 1

        if p99:isGuiAtPosition(p100, v206) then
            v204 = true
            break
        end
    end

    return not v204
end

function self.isGuiAtPosition(p101, p102, p103) -- line: 2265
    -- upvalues: Players (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui and p103:IsDescendantOf(PlayerGui) and p103.Visible and p101:isInsideGui(p102, p103) then
        local Parent = p103.Parent

        while true do
            if Parent == PlayerGui or Parent == nil then
                return true
            end

            if not Parent:IsA("ScreenGui") or Parent.Enabled then
                if Parent:IsA("GuiObject") and (not Parent.Visible or Parent.ClipsDescendants and not p101:isInsideGui(p102, Parent)) then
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

function self.isInsideGui(_, p105, p106) -- line: 2282
    local AbsolutePosition, AbsoluteSize = p106.AbsolutePosition, p106.AbsoluteSize

    if p105.X >= AbsolutePosition.X and p105.X <= AbsolutePosition.X + AbsoluteSize.X and p105.Y >= AbsolutePosition.Y then
        return p105.Y <= AbsolutePosition.Y + AbsoluteSize.Y
    end

    return false
end

function self.isScrollableSlot(p107, p108, p109) -- line: 2287
    local v207

    for v208, v209 in p107.slots do
        local _ = v208 - 1
        local ref = v209.ref

        if (ref.container == p108.container and ref.index == p108.index and p107:isGuiAtPosition(p109, v209.gui)) == true then
            v207 = v209
            break
        end

        v207 = nil
    end

    if v207 ~= nil then
        v207 = v207.gui
    end

    while v207 do
        if v207:IsA("ScrollingFrame") then
            local AbsoluteCanvasSize, AbsoluteWindowSize = v207.AbsoluteCanvasSize, v207.AbsoluteWindowSize

            return v207.ScrollingEnabled and (if v207.ScrollingDirection == Enum.ScrollingDirection.Y then v207.ScrollingDirection ~= Enum.ScrollingDirection.X and AbsoluteCanvasSize.Y > AbsoluteWindowSize.Y + 1 else AbsoluteCanvasSize.X > AbsoluteWindowSize.X + 1 or v207.ScrollingDirection ~= Enum.ScrollingDirection.X and AbsoluteCanvasSize.Y > AbsoluteWindowSize.Y + 1)
        end

        v207 = v207.Parent
    end

    return false
end

function self.isValidDistributionTarget(p110, p111) -- line: 2317
    local snapshot = p110.snapshot

    if snapshot ~= nil then
        snapshot = snapshot.player.cursor
    end

    if not snapshot then
        return false
    end

    local v210 = p110:getSlot(p111)

    return not v210 or v210.itemType == snapshot.itemType
end

function self.getObservedChestFolder(p112) -- line: 2329
    -- upvalues: Players (copy)
    if p112.openedChest then
        return p112.openedChest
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

function self.hasOpenInventoryApp(_, p114) -- line: 2344
    -- upvalues: BedwarsAppIds (copy)
    local INVENTORY = BedwarsAppIds.INVENTORY
    local v211 = table.find(p114, INVENTORY) ~= nil

    if not v211 then
        local CHEST_INVENTORY = BedwarsAppIds.CHEST_INVENTORY

        v211 = table.find(p114, CHEST_INVENTORY) ~= nil
    end

    return v211
end

function self.isInventoryOpen(p115) -- line: 2355
    -- upvalues: ClientStore (copy)
    return p115:hasOpenInventoryApp(ClientStore:getState().AppInfo.openApps)
end

Reflect.defineMetadata(self, "identifier", "client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    InventoryDraggingController = self
}
