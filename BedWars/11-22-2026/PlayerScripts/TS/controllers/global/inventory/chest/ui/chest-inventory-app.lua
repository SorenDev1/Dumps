-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DarkBackground, DeviceUtil, Empty = out.ColorUtil, out.DarkBackground, out.DeviceUtil, out.Empty
local EmptyButton, SlideIn, AudioManager = out.EmptyButton, out.SlideIn, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ChestConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "chest-constants").ChestConstants
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-slot-types")
local BASE_INVENTORY_SLOT_COUNT, INVENTORY_COLUMNS = v1.BASE_INVENTORY_SLOT_COUNT, v1.INVENTORY_COLUMNS
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local inventorySlotToItem = RuntimeLib.import(script, script.Parent.Parent.Parent, "inventory-slot-to-item").inventorySlotToItem
local InventoryHeader = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "inventory-header").InventoryHeader
local InventoryTile = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "inventory-tile").InventoryTile
local InventoryTouchControls = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "inventory-touch-controls").InventoryTouchControls
local InventoryChest = RuntimeLib.import(script, script.Parent, "inventory-chest").InventoryChest
local SmelterHeader = RuntimeLib.import(script, script.Parent, "smelter-header").SmelterHeader
local v2 = BASE_INVENTORY_SLOT_COUNT / INVENTORY_COLUMNS
local ChestInventoryAppBase = src.Component:extend("ChestInventoryAppBase")

function ChestInventoryAppBase.init(p1, _) -- line: 38
    -- upvalues: Maid (copy), src (copy), Workspace (copy)
    p1.regionRefs = {
        src.createRef(),
        src.createRef()
    }
    p1.regionMaid = Maid.new()
    p1.alive = true
    p1:setState({
        isSmelter = false,
        progress = 0,
        viewportSize = Workspace.CurrentCamera.ViewportSize
    })
end

function ChestInventoryAppBase.didMount(p3) -- line: 48
    -- upvalues: RuntimeLib (copy), Flamework (copy), DeviceUtil (copy), AudioManager (copy), Players (copy), Workspace (copy), ChestConstants (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.UI_OPEN)

    local CurrentCamera = Workspace.CurrentCamera

    p3.regionMaid:GiveTask(CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- line: 51
        -- upvalues: p3 (copy), CurrentCamera (copy)
        p3:setState({
            viewportSize = CurrentCamera.ViewportSize
        })
    end))

    if DeviceUtil.isHoarceKat() then
        return nil
    end

    for _, v3 in p3.regionRefs do
        local v4 = v3:getValue()

        if v4 then
            p3.regionMaid:GiveTask(Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):registerInventoryRegion(v4))
        end
    end

    Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):refresh():catch(function(p4) -- line: 65
        return warn("Chest inventory UI refresh failed", p4)
    end)

    local v5 = not DeviceUtil.isHoarceKat()

    if v5 then
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer ~= nil then
            LocalPlayer = LocalPlayer.Character
        end

        v5 = LocalPlayer
    end

    if v5 then
        RuntimeLib.Promise.defer(function() -- line: 78
            -- upvalues: p3 (copy), Flamework (copy), Players (copy), ChestConstants (copy)
            while true do
                local v6 = task.wait(0.2)
                local v7
                local v8 = v6

                if v6 == 0 then
                elseif v6 == v6 and v6 then
                    v7 = p3.alive and p3.props.chestBlock
                    v8 = v7
                end

                local Character, v9

                if v8 == 0 then
                    v9 = true
                elseif v8 == v8 and v8 then
                    Character = Players.LocalPlayer.Character

                    if Character ~= nil then
                        Character = Character:GetPivot().Position
                    end

                    v9 = false
                else
                    v9 = true
                end

                if v9 then
                    break
                end

                if ((if Character == nil then Vector3.new() else Character) - p3.props.chestBlock.Position).Magnitude > ChestConstants.MAX_DISTANCE_FROM_CHEST then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p3.props.AppId)
                end
            end
        end)
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("ObservedChestFolder")
    end

    if not Character then
        return
    end

    local function v10(p5) -- line: 109
        -- upvalues: p3 (copy), Flamework (copy)
        if not p3.alive then
            return nil
        end

        local smelterPointsConnection = p3.smelterPointsConnection

        if smelterPointsConnection ~= nil then
            smelterPointsConnection:Disconnect()
        end

        p3.smelterPointsConnection = nil

        if if p5 == nil then p5 else p5:IsA("Folder") then
            Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):refresh(p5):catch(function(p6) -- line: 130
                return warn("Observed chest inventory refresh failed", p6)
            end)

            local t1 = {
                isSmelter = p5:GetAttribute("Smelter") ~= nil
            }
            local SmeltPoints = p5:GetAttribute("SmeltPoints")

            t1.progress = if SmeltPoints == nil then 0 else SmeltPoints
            p3:setState(t1)
            p3.smelterPointsConnection = p5:GetAttributeChangedSignal("SmeltPoints"):Connect(function() -- line: 144
                -- upvalues: p5 (copy), p3 (copy)
                if not p3.alive then
                    return nil
                end

                local SmeltPoints = p5:GetAttribute("SmeltPoints")

                if SmeltPoints == nil then
                    SmeltPoints = 0
                end

                p3:setState({
                    progress = SmeltPoints
                })
            end)

            return
        end

        Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):returnCursor()
        p3:setState({
            isSmelter = false,
            progress = 0
        })

        return nil
    end

    p3.smelterConnection = Character.Changed:Connect(v10)

    if Character.Value then
        v10(Character.Value)
    end
end

function ChestInventoryAppBase.render(p7) -- line: 165
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), EmptyButton (copy), SlideIn (copy), src (copy), Players (copy), ClientStore (copy), BASE_INVENTORY_SLOT_COUNT (copy), INVENTORY_COLUMNS (copy), default (copy), inventorySlotToItem (copy), InventoryHeader (copy), InventoryTile (copy), InventoryTouchControls (copy), InventoryChest (copy), SmelterHeader (copy), v2 (copy)
    local t3 = {}
    local slotSnapshot

    if p7.props.Inventory.observedPlayer == Players.LocalPlayer then
        slotSnapshot = p7.props.Inventory.slotSnapshot

        if slotSnapshot ~= nil then
            slotSnapshot = slotSnapshot.player.slots
        end
    end

    local t4 = {}
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("ObservedChestFolder")
    end

    local v11 = if if Character == nil then Character else Character.Value then Character.Value else nil
    local v12 = (if v11 == nil then v11 else v11:GetAttribute("Smelter")) ~= nil
    local v13 = if v11 == nil then v11 else v11:GetAttribute("SmeltPoints")

    if v13 == nil then
        v13 = 0
    end

    local v14 = DeviceUtil.isMobileControls() and p7.props.Inventory.observedPlayer == Players.LocalPlayer
    local viewportSize = p7.state.viewportSize
    local v16 = math.max(18, 0.03 * viewportSize.Y)
    local v19 = math.min(viewportSize.X * 0.94 * 0.48 * (v2 / INVENTORY_COLUMNS), viewportSize.Y * 0.6 - 46 - v16 - 6)
    local v20 = v19 * INVENTORY_COLUMNS / v2 / 0.48
    local v21 = v16 + 46 + 6 + v19
    local n1 = 0
    local v22 = false

    while true do
        if v22 then
            n1 += 1
        else
            v22 = true
        end

        if n1 < 32 then
            local v23

            if n1 < #p7.props.Inventory.observedInventory.inventory.items then
                local v24 = p7.props.Inventory.observedInventory.inventory.items[n1 + 1]

                v23 = v24

                local v25

                for v26, v27 in p7.props.Inventory.observedInventory.hotbar do
                    local _ = v26 - 1

                    if v27.item == v24 == true then
                        v25 = v27
                        break
                    end

                    v25 = nil
                end

                if v25 then
                    v23 = nil
                end
            end

            if v23 then
                table.insert(t4, v23)
            end

            continue
        end

        break
    end

    local function v28(p8, p9) -- line: 254
        return p8.addedToBackpackTime < p9.addedToBackpackTime
    end

    table.sort(t4, v28)

    local v29 = false
    local n2 = 0

    while true do
        local v30 = n2

        if v29 then
            n2 += 1
            v30 = n2
        else
            v29 = true
        end

        if n2 < BASE_INVENTORY_SLOT_COUNT then
            local v31, v32

            if slotSnapshot ~= nil then
                for v33, v34 in slotSnapshot do
                    local _ = v33 - 1

                    if (v34.container == "inventory" and v34.index == v30) == true then
                        v32 = v34
                        break
                    end

                    v32 = nil
                end
            else
                v32 = slotSnapshot
            end

            local v35

            if slotSnapshot then
                v35 = inventorySlotToItem(v32)
                v31 = v35
            elseif #t4 > v30 then
                v35 = t4[v30 + 1]
                v31 = v35
            end

            local v36 = (if v35 == nil then v35 else v35.tool:GetAttribute("Smeltable")) == true
            local t5 = {
                Size = UDim2.fromScale(1, 1),
                LayoutOrder = v30
            }
            local t7 = {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.025),
                    PaddingBottom = UDim.new(0.025),
                    PaddingLeft = UDim.new(0.025),
                    PaddingRight = UDim.new(0.025)
                }),
                src.createElement(InventoryTile, {
                    ItemClickLoadingProgress = true,
                    InvItem = v35,
                    SlotRef = if slotSnapshot then {
                        container = "inventory",
                        index = v30
                    } else nil,
                    SlotStack = v32,
                    AutoSelect = v30 == 0,
                    LayoutOrder = v30,
                    OnClick = RuntimeLib.async(function() -- line: 320
                        -- upvalues: v31 (ref), RuntimeLib (copy), Players (copy), default (copy)
                        if not (v31 and v31.tool) then
                            return
                        end

                        local Character = Players.LocalPlayer.Character

                        if Character ~= nil then
                            Character = Character:FindFirstChild("ObservedChestFolder")
                        end

                        local v38 = RuntimeLib.await(Character)

                        if if v38 == nil then v38 else v38.Value then
                            return (RuntimeLib.await(default.Client:GetNamespace("Inventory"):Get("ChestGiveItem"):CallServer(v38.Value, v31.tool)))
                        end
                    end),
                    SendToHotbarSlot = function(p10) -- SendToHotbarSlot | line: 339
                        -- upvalues: v31 (ref), ClientStore (copy)
                        if v31 then
                            ClientStore:dispatch({
                                type = "InventoryAddToHotbar",
                                slot = p10,
                                item = v31
                            })
                        end
                    end,
                    TileBorderColor = ColorUtil.hexColor(5331056)
                })
            }
            local v39 = #t7
            local v40 = v12 and not v36 and src.createFragment({
                Overlay = src.createElement("Frame", {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.5,
                    ZIndex = 50,
                    Visible = true,
                    Size = UDim2.fromScale(1, 1),
                    BackgroundColor3 = ColorUtil.BLACK
                })
            })

            if v40 then
                t7[v39 + 1] = v40
            end

            table.insert(t3, (src.createElement(Empty, t5, t7)))
            n2 = v30
            continue
        end

        break
    end

    local t8 = {
        DisplayOrder = 1
    }
    local t9 = {
        src.createElement(DarkBackground, {
            Transparent = false,
            DisableCloseOnClick = true,
            AppId = p7.props.AppId
        })
    }
    local v42 = #t9
    local t10 = {}
    local v43 = #t10
    local t11 = {
        [src.Ref] = p7.regionRefs[1],
        Size = if v14 then UDim2.fromOffset(v20, v21) else UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.45 or 0.5, DeviceUtil.isSmallScreen() and 0.5 or 0.4),
        Position = UDim2.fromScale(0.5, DeviceUtil.isSmallScreen() and 0.68 or 0.72),
        AnchorPoint = Vector2.new(0.5, 1),
        BorderSizePixel = 0,
        BackgroundTransparency = 1
    }
    local t12 = {}
    local v44 = #t12
    local v45 = not v14 and src.createFragment({
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1.5
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.03, 0)
        })
    })

    if v45 then
        t12[v44 + 1] = v45
    end

    local v46 = #t12
    local v47 = v14 and src.createElement(InventoryTouchControls, {
        Size = if v12 then UDim2.fromOffset(112, 40) else nil,
        Position = if v12 then UDim2.new(1, -112, 0, 0) else nil,
        ShowHint = not v12
    })

    if v47 then
        t12[v46 + 1] = v47
    end

    local v48 = #t12

    v12 = v12 and src.createElement(SmelterHeader, {
        SmeltPoints = v13,
        Size = if v14 then UDim2.new(1, -120, 0, 40) else nil,
        Compact = v14
    })

    if v12 then
        t12[v48 + 1] = v12
    end

    local v49 = #t12
    local t15 = {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 1, v14 and -46 or 0),
        Position = UDim2.fromOffset(0, v14 and 46 or 0)
    }
    local t16 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center"
        })
    }
    local v50 = #t16
    local t17 = {}

    if v14 then
        t17.Size = UDim2.fromScale(0.48, 1)
        t17.HeaderHeight = v16
    else
        t17.Size = nil
        t17.HeaderHeight = nil
    end

    t17.ObservedChest = p7.props.Inventory.observedInventory.observedChest

    if v11 then
        local slotSnapshot = p7.props.Inventory.slotSnapshot

        if slotSnapshot ~= nil then
            slotSnapshot = slotSnapshot.chest

            if slotSnapshot ~= nil then
                slotSnapshot = slotSnapshot.chestFolder
            end
        end

        v11 = slotSnapshot == v11
    end

    local slotSnapshot2

    if v11 then
        slotSnapshot2 = p7.props.Inventory.slotSnapshot

        if slotSnapshot2 ~= nil then
            slotSnapshot2 = slotSnapshot2.chest
        end
    end

    t17.SlotSnapshot = slotSnapshot2
    t16[v50 + 1] = src.createElement(InventoryChest, t17)
    t16[v50 + 2] = src.createElement(Empty, {
        Size = UDim2.fromScale(v14 and 0.04 or 0.08, 0)
    })

    local t19 = {
        [src.Ref] = p7.regionRefs[2],
        Size = UDim2.fromScale(v14 and 0.48 or 1, 1)
    }
    local t22 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical"
        }),
        src.createElement(InventoryHeader, {
            Title = "Inventory",
            Height = if v14 then v16 else nil
        }),
        src.createElement(Empty, {
            Size = if v14 then UDim2.fromOffset(0, 6) else UDim2.fromScale(0, 0.01)
        })
    }
    local v54 = #t22
    local t23 = {
        Size = UDim2.new(1, 0, 1, if v14 then -v16 - 6 else 0)
    }
    local t24 = {}
    local v55 = #t24
    local t25 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.hexColor(1713718)
    }
    local t26 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.02, 0),
            PaddingRight = UDim.new(0.02, 0),
            PaddingTop = UDim.new(0.03, 0),
            PaddingBottom = UDim.new(0.03, 0)
        }),
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            CellSize = UDim2.fromScale(1 / INVENTORY_COLUMNS - 0.02, 1 / v2 - 0.02),
            CellPadding = UDim2.fromScale(0.02, 0.02)
        })
    }
    local v56 = #t26

    for v57, v58 in t3 do
        t26[v56 + v57] = v58
    end

    t24[v55 + 1] = src.createElement("Frame", t25, t26)
    t22[v54 + 1] = src.createElement(EmptyButton, t23, t24)
    t16[v50 + 3] = src.createElement(Empty, t19, t22)
    t12[v49 + 1] = src.createElement(Empty, t15, t16)
    t10[v43 + 1] = src.createElement("Frame", t11, t12)
    t9[v42 + 1] = src.createElement(SlideIn, {}, t10)

    return src.createElement("ScreenGui", t8, t9)
end

function ChestInventoryAppBase.willUnmount(p11) -- line: 531
    -- upvalues: Flamework (copy), DeviceUtil (copy), default (copy)
    p11.regionMaid:DoCleaning()
    p11.alive = false

    local smelterConnection = p11.smelterConnection

    if smelterConnection ~= nil then
        smelterConnection:Disconnect()
    end

    local smelterPointsConnection = p11.smelterPointsConnection

    if smelterPointsConnection ~= nil then
        smelterPointsConnection:Disconnect()
    end

    if DeviceUtil.isHoarceKat() then
        return nil
    end

    Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):returnCursor()
    task.spawn(function() -- line: 546
        -- upvalues: default (copy)
        default.Client:GetNamespace("Inventory"):Get("SetObservedChest"):SendToServer(nil)
    end)
end

return {
    ChestInventoryApp = src2.connect(function(p12, p13) -- line: 551
        local t27 = {
            Inventory = p12.Inventory
        }

        for v59, v60 in p13 do
            t27[v59] = v60
        end

        return t27
    end)(ChestInventoryAppBase)
}
