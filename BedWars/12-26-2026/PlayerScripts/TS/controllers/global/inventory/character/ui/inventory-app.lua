-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AutoSizedText, ColorUtil, DarkBackground = out.AudioCategory, out.AutoSizedText, out.ColorUtil, out.DarkBackground
local DeviceUtil, Empty, EmptyButton, RandomUtil = out.DeviceUtil, out.Empty, out.EmptyButton, out.RandomUtil
local SlideIn, AudioManager, TooltipContainer = out.SlideIn, out.AudioManager, out.TooltipContainer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-slot-types")
local ARMOR_SLOT_COUNT, BASE_INVENTORY_SLOT_COUNT, INVENTORY_COLUMNS = v1.ARMOR_SLOT_COUNT, v1.BASE_INVENTORY_SLOT_COUNT, v1.INVENTORY_COLUMNS
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local inventorySlotToItem = RuntimeLib.import(script, script.Parent.Parent.Parent, "inventory-slot-to-item").inventorySlotToItem
local InventoryHeader = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "inventory-header").InventoryHeader
local InventoryTile = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "inventory-tile").InventoryTile
local InventoryTouchControls = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "inventory-touch-controls").InventoryTouchControls
local InventoryAppBase = src.Component:extend("InventoryAppBase")

function InventoryAppBase.init(p1, _) -- line: 41
    -- upvalues: Flamework (copy), DeviceUtil (copy), Maid (copy), src (copy), Workspace (copy)
    p1.regionRefs = {
        src.createRef(),
        src.createRef(),
        src.createRef()
    }
    p1.regionMaid = Maid.new()

    p1.registerCreativeButton = function(p3) -- line: 44
        -- upvalues: p1 (copy), Flamework (copy), DeviceUtil (copy)
        local creativeButtonRegion = p1.creativeButtonRegion

        if creativeButtonRegion ~= nil then
            creativeButtonRegion:DoCleaning()
        end

        p1.creativeButtonRegion = nil

        if p3 and not DeviceUtil.isHoarceKat() then
            p1.creativeButtonRegion = Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):registerInventoryRegion(p3)
        end
    end

    p1:setState({
        viewportSize = Workspace.CurrentCamera.ViewportSize
    })
end

function InventoryAppBase.didMount(p4) -- line: 58
    -- upvalues: Flamework (copy), DeviceUtil (copy), Workspace (copy)
    local CurrentCamera = Workspace.CurrentCamera

    p4.regionMaid:GiveTask(CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- line: 60
        -- upvalues: p4 (copy), CurrentCamera (copy)
        p4:setState({
            viewportSize = CurrentCamera.ViewportSize
        })
    end))

    if DeviceUtil.isHoarceKat() then
        return nil
    end

    for _, v2 in p4.regionRefs do
        local v3 = v2:getValue()

        if v3 then
            p4.regionMaid:GiveTask(Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):registerInventoryRegion(v3))
        end
    end

    Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):refresh():catch(function(p5) -- line: 74
        return warn("Inventory UI refresh failed", p5)
    end)
end

function InventoryAppBase.willUnmount(p6) -- line: 78
    -- upvalues: Flamework (copy), DeviceUtil (copy)
    local creativeButtonRegion = p6.creativeButtonRegion

    if creativeButtonRegion ~= nil then
        creativeButtonRegion:DoCleaning()
    end

    p6.regionMaid:DoCleaning()

    if DeviceUtil.isHoarceKat() then
        return nil
    end

    Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):returnCursor()
end

function InventoryAppBase.render(p7) -- line: 89
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioCategory (copy), AutoSizedText (copy), ColorUtil (copy), DarkBackground (copy), DeviceUtil (copy), Empty (copy), EmptyButton (copy), RandomUtil (copy), SlideIn (copy), AudioManager (copy), TooltipContainer (copy), KnitClient (copy), src (copy), Players (copy), ClientStore (copy), BedwarsAppIds (copy), BedwarsImageId (copy), ARMOR_SLOT_COUNT (copy), BASE_INVENTORY_SLOT_COUNT (copy), INVENTORY_COLUMNS (copy), getItemMeta (copy), GameSound (copy), PlaceUtil (copy), inventorySlotToItem (copy), InventoryHeader (copy), InventoryTile (copy), InventoryTouchControls (copy)
    local t1 = {}
    local v4 = BASE_INVENTORY_SLOT_COUNT / INVENTORY_COLUMNS
    local v5 = DeviceUtil.isMobileControls() and p7.props.Inventory.observedPlayer == Players.LocalPlayer
    local viewportSize = p7.state.viewportSize
    local v7 = math.max(18, 0.03 * viewportSize.Y)
    local v9 = math.min(viewportSize.X * 0.9 * 0.72 * (v4 / INVENTORY_COLUMNS), viewportSize.Y * 0.6 - 46 - v7 - 6)
    local v6 = v9 * INVENTORY_COLUMNS / v4 / 0.72
    local v8 = v7 + 46 + 6 + v9
    local slotSnapshot

    if p7.props.Inventory.observedPlayer == Players.LocalPlayer then
        slotSnapshot = p7.props.Inventory.slotSnapshot

        if slotSnapshot ~= nil then
            slotSnapshot = slotSnapshot.player.slots
        end
    end

    local function v10(p8, p9) -- line: 110
        -- upvalues: slotSnapshot (ref)
        local v11 = slotSnapshot

        if slotSnapshot ~= nil then
            local v12

            for v13, v14 in slotSnapshot do
                local _ = v13 - 1

                if (v14.container == p8 and v14.index == p9) == true then
                    v12 = v14
                    break
                end

                v12 = nil
            end

            v11 = v12
        end

        return v11
    end

    local t2 = {}
    local n1 = 0
    local v15 = false
    local v16, v17

    while true do
        if v15 then
            n1 += 1
        else
            v15 = true
        end

        if n1 < 32 then
            local v18

            if n1 < #p7.props.Inventory.observedInventory.inventory.items then
                local v19 = p7.props.Inventory.observedInventory.inventory.items[n1 + 1]

                v18 = v19
                v16 = nil

                for v20, v21 in p7.props.Inventory.observedInventory.hotbar do
                    v17 = v20 - 1

                    if v21.item == v19 == true then
                        v16 = v21
                        break
                    end

                    v16 = nil
                end

                if v16 then
                    v18 = nil
                end
            end

            if v18 then
                table.insert(t2, v18)
            end

            continue
        end

        break
    end

    v15 = function(p10, p11) -- line: 171
        return p10.addedToBackpackTime < p11.addedToBackpackTime
    end

    n1 = false
    table.sort(t2, v15)
    v15 = 0

    local v22, createElement, v23, v24, v25, v26

    while true do
        if n1 then
            v15 += 1
        else
            n1 = true
        end

        if not (v15 < BASE_INVENTORY_SLOT_COUNT) then
            break
        end

        local v27 = nil

        v22 = v10("inventory", v15)

        if slotSnapshot then
            v24 = inventorySlotToItem(v22)
            v27 = v24
        elseif v15 < #t2 then
            v24 = t2[v15 + 1]
            v27 = v24
        else
            v24 = nil
        end

        v23 = src.createElement

        local t3 = {
            Size = UDim2.fromScale(1, 1),
            LayoutOrder = v15
        }

        v25 = src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.025),
            PaddingBottom = UDim.new(0.025),
            PaddingLeft = UDim.new(0.025),
            PaddingRight = UDim.new(0.025)
        })
        createElement = src.createElement
        v26 = {
            InvItem = v24
        }

        if slotSnapshot then
            v26.SlotRef = {
                container = "inventory",
                index = v15
            }
        else
            v26.SlotRef = nil
        end

        v26.SlotStack = v22
        v26.AutoSelect = v15 == 0
        v26.LayoutOrder = v15
        v26.OnClick = RuntimeLib.async(function() -- line: 214
            -- upvalues: v27 (ref), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ClientStore (copy), getItemMeta (copy), GameSound (copy)
            if not v27 then
                return
            end

            local v28 = getItemMeta(v27.itemType)

            if v28.armor and ClientStore:getState().Inventory.observedInventory.inventory.armor[v28.armor.slot + 1] == "empty" then
                ClientStore:dispatch({
                    type = "InventorySetArmorItem",
                    item = v27,
                    armorSlot = v28.armor.slot
                })
                AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_EQUIP), {
                    category = AudioCategory.UI
                })
            end

            if v28.backpack and ClientStore:getState().Inventory.observedInventory.inventory.backpack == nil then
                ClientStore:dispatch({
                    type = "InventorySetBackpack",
                    item = v27
                })
                AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_EQUIP), {
                    category = AudioCategory.UI
                })
            end

            local hotbar = ClientStore:getState().Inventory.observedInventory.hotbar

            local function v29(p12) -- line: 241
                return p12.item == nil
            end

            local n2 = -1

            for v30, v31 in hotbar do
                local _ = v30 - 1

                if v31.item == nil == true then
                    n2 = v30 - 1
                    break
                end
            end

            if n2 > -1 and not v28.backpack and not v28.armor then
                ClientStore:dispatch({
                    type = "InventoryAddToHotbar",
                    slot = n2,
                    item = v27
                })
            end

            return true
        end)

        function v26.SendToHotbarSlot(p13) -- line: 265
            -- upvalues: v27 (ref), ClientStore (copy)
            if v27 then
                ClientStore:dispatch({
                    type = "InventoryAddToHotbar",
                    slot = p13,
                    item = v27
                })
            end
        end

        v23 = v23(Empty, t3, {
            v25,
            createElement(InventoryTile, v26)
        })
        table.insert(t1, v23)
    end

    local v32 = {}
    local n3 = 0

    v22 = false

    local v33, v34, v35

    while true do
        local v36 = n3

        if v22 then
            n3 += 1
            v36 = n3
        else
            v22 = true
        end

        if not (n3 < ARMOR_SLOT_COUNT) then
            break
        end

        local v37 = nil

        v34 = v10("armor", n3)

        if slotSnapshot then
            v35 = inventorySlotToItem(v34)
            v37 = v35
        elseif n3 < #p7.props.Inventory.observedInventory.inventory.armor then
            v35 = p7.props.Inventory.observedInventory.inventory.armor[n3 + 1]

            if v35 == "empty" then
                v35 = nil
            else
                v37 = v35
            end
        else
            v35 = nil
        end

        local createElement2 = src.createElement

        createElement = {
            Size = UDim2.fromScale(1, 1)
        }
        v26 = src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.025),
            PaddingBottom = UDim.new(0.025),
            PaddingLeft = UDim.new(0.025),
            PaddingRight = UDim.new(0.025)
        })
        v17 = src.createElement
        v33 = {
            InvItem = v35
        }

        if slotSnapshot then
            v33.SlotRef = {
                container = "armor",
                index = n3
            }
        else
            v33.SlotRef = nil
        end

        v33.SlotStack = v34
        v33.LayoutOrder = n3
        v33.OnClick = RuntimeLib.async(function() -- line: 320
            -- upvalues: v36 (ref), v37 (ref), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ClientStore (copy), GameSound (copy)
            if not v37 then
                return
            end

            ClientStore:dispatch({
                type = "InventorySetArmorItem",
                item = nil,
                armorSlot = v36
            })
            AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_UNEQUIP), {
                category = AudioCategory.UI
            })

            return true
        end)

        function v33.SendToHotbarSlot() -- line: 333
            -- upvalues: v36 (ref), v37 (ref), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ClientStore (copy), GameSound (copy)
            if v37 then
                ClientStore:dispatch({
                    type = "InventorySetArmorItem",
                    item = nil,
                    armorSlot = v36
                })
                AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_UNEQUIP), {
                    category = AudioCategory.UI
                })
            end
        end

        createElement2 = createElement2(Empty, createElement, {
            v26,
            v17(InventoryTile, v33)
        })
        table.insert(v32, createElement2)
        n3 = v36
    end

    n3 = v10("backpack", 0)
    v10 = if slotSnapshot then inventorySlotToItem(n3) else p7.props.Inventory.observedInventory.inventory.backpack

    local v38

    if v10 then
        v38 = v10
    else
        v10 = nil
    end

    v24 = src.createElement
    v34 = {
        Size = UDim2.fromScale(1, 1)
    }
    v25 = src.createElement("UIPadding", {
        PaddingTop = UDim.new(0.025),
        PaddingBottom = UDim.new(0.025),
        PaddingLeft = UDim.new(0.025),
        PaddingRight = UDim.new(0.025)
    })
    createElement = src.createElement
    v26 = {
        LayoutOrder = 0,
        InvItem = v10
    }

    if slotSnapshot then
        v26.SlotRef = {
            container = "backpack",
            index = 0
        }
    else
        v26.SlotRef = nil
    end

    v26.SlotStack = n3
    v26.OnClick = RuntimeLib.async(function() -- line: 374
        -- upvalues: v38 (ref), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ClientStore (copy), GameSound (copy)
        if not v38 then
            return
        end

        ClientStore:dispatch({
            type = "InventorySetBackpack",
            item = nil
        })
        AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_UNEQUIP), {
            category = AudioCategory.UI
        })

        return true
    end)

    function v26.SendToHotbarSlot() -- line: 386
        -- upvalues: v38 (ref), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ClientStore (copy), GameSound (copy)
        if v38 then
            ClientStore:dispatch({
                type = "InventorySetBackpack",
                item = nil
            })
            AudioManager:playAudio(RandomUtil.fromList(GameSound.ARMOR_UNEQUIP), {
                category = AudioCategory.UI
            })
        end
    end

    v23 = v24(Empty, v34, {
        v25,
        createElement(InventoryTile, v26)
    })
    n3 = {
        DisplayOrder = 1
    }
    v24 = {
        src.createElement(DarkBackground, {
            Transparent = false,
            DisableCloseOnClick = true,
            AppId = p7.props.AppId
        })
    }
    v16 = #v24

    local t4 = {}

    v35 = #t4
    v25 = {}
    v25[src.Ref] = p7.regionRefs[1]

    if v5 then
        v25.Size = UDim2.fromOffset(v6, v8)
    else
        v25.Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.45 or 0.5, DeviceUtil.isSmallScreen() and 0.5 or 0.38)
    end

    v25.Position = UDim2.fromScale(0.5, DeviceUtil.isSmallScreen() and 0.68 or 0.72)
    v25.AnchorPoint = Vector2.new(0.5, 1)
    v25.BorderSizePixel = 0
    v25.BackgroundTransparency = 1

    local t5 = {}

    v6 = #t5

    local fromScale = not v5 and src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 1.5
    })

    if fromScale then
        t5[v6 + 1] = fromScale
    end

    v6 = #t5
    fromScale = v5 and src.createElement(InventoryTouchControls)

    if fromScale then
        t5[v6 + 1] = fromScale
    end

    v6 = #t5
    fromScale = {}
    fromScale.Size = UDim2.new(1, 0, 1, v5 and -46 or 0)
    fromScale.Position = UDim2.fromOffset(0, v5 and 46 or 0)

    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Center"
        })
    }

    v26 = #t6
    v17 = {}
    v17[src.Ref] = p7.regionRefs[2]
    v17.Size = UDim2.fromScale(v5 and 0.24 or 0.3333333333333333, 0.75)
    v33 = src.createElement("UIListLayout", {
        FillDirection = "Vertical"
    })

    local v39 = src.createElement
    local v40 = {
        Title = "Armor"
    }

    if v5 then
        v40.Height = v7
    else
        v40.Height = nil
    end

    v39 = v39(InventoryHeader, v40)

    local v41 = src.createElement
    local t7 = {}

    if v5 then
        t7.Size = UDim2.fromOffset(0, 6)
    else
        t7.Size = UDim2.fromScale(0, 0.01)
    end

    local t8 = {
        v33,
        v39,
        v41(Empty, t7)
    }

    v33 = #t8
    v39 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0.25
    }
    v39.Size = UDim2.new(1, 0, 1, if v5 then -v7 - 6 else 0)
    v39.AnchorPoint = Vector2.new(1, 0)
    v39.BackgroundColor3 = ColorUtil.hexColor(1713718)
    v41 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center"
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.025, 0)
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.5, 1)
        }, {
            src.createElement("UIGridLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Center",
                CellSize = UDim2.fromScale(0.96, 0.32),
                CellPadding = UDim2.fromScale(0, 0)
            }),
            v23
        })
    }
    v10 = #v41
    v40 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.5, 1)
    }
    t7 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            CellSize = UDim2.fromScale(0.96, 0.32),
            CellPadding = UDim2.fromScale(0, 0)
        })
    }

    local v43 = #t7

    for v44, v45 in v32 do
        t7[v43 + v44] = v45
    end

    v41[v10 + 1] = src.createElement("Frame", v40, t7)
    t8[v33 + 1] = src.createElement(EmptyButton, v39, v41)
    t6[v26 + 1] = src.createElement(Empty, v17, t8)
    t6[v26 + 2] = src.createElement(Empty, {
        Size = UDim2.fromScale(v5 and 0.04 or 0.08, 0)
    })
    v43 = {}
    v43[src.Ref] = p7.regionRefs[3]
    v43.Size = UDim2.fromScale(v5 and 0.72 or 1, 1)
    t7 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Right",
            Padding = UDim.new(0, 6)
        })
    }
    v40 = #t7
    v41 = {}
    v41.Size = UDim2.new(1, 0, 0, if v5 then v7 else 0.03 * viewportSize.Y)
    v39 = {
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("TextLabel", {
                Text = "Inventory",
                TextScaled = true,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextXAlignment = "Left",
                Size = UDim2.fromScale(1, 1),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    }
    v33 = #v39
    t8 = {
        Size = UDim2.fromScale(1, 1)
    }
    v17 = {
        src.createElement("UIListLayout", {
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Right
        })
    }
    v32 = #v17

    local v42 = PlaceUtil.isGameServer()
    local createFragment, v46, v47

    if v42 then
        v42 = KnitClient.Controllers.GamemodeController:isLocalPlayerInCreativeMode()

        if v42 then
            createFragment = src.createFragment

            local t10 = {}
            local createElement = src.createElement

            v46 = {}
            v46[src.Ref] = p7.registerCreativeButton

            if v5 then
                v46.Size = UDim2.fromScale(1, 1)
            else
                v46.Size = UDim2.fromScale(1.5, 1.5)
            end

            v46.Image = BedwarsImageId.ELLIPSIS
            v46.ScaleType = "Fit"
            v46.BackgroundColor3 = Color3.fromHex("6b6fbf")
            v46.BorderSizePixel = 0
            v46.Active = true

            v46[src.Event.Activated] = function() -- line: 571
                -- upvalues: Flamework (copy), KnitClient (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(BedwarsAppIds.INVENTORY)
                KnitClient.Controllers.GamemodeController:toggleCreativeInventory()
            end

            t10.OpenCreativeInventoryBtn = createElement("ImageButton", v46, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0.1, 0)
                }),
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }),
                src.createElement(TooltipContainer, {}, {
                    src.createElement(AutoSizedText, {
                        Text = "Open Creative Inventory",
                        TextSize = 16,
                        Font = Enum.Font.SourceSansBold,
                        Limits = Vector2.new(300, 60)
                    }),
                    src.createElement(AutoSizedText, {
                        Text = "[C] Hotkey",
                        TextSize = 14,
                        Font = Enum.Font.SourceSansSemibold,
                        Limits = Vector2.new(300, 500)
                    })
                })
            })
            v47 = createFragment(t10)
        else
            v47 = v42
        end
    else
        v47 = v42
    end

    if v47 then
        v17[v32 + 1] = v47
    end

    v39[v33 + 1] = src.createElement(Empty, t8, v17)
    t7[v40 + 1] = src.createElement(Empty, v41, v39)
    v41 = not v5 and src.createElement(Empty, {
        Size = UDim2.fromScale(0, 0.01)
    })

    if v41 then
        t7[v40 + 2] = v41
    end

    v40 = #t7
    v41 = {}
    createFragment = UDim2.new
    v46 = if v5 then -v7 - 6 else 0
    v41.Size = createFragment(1, 0, 1, v46)
    v39 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal"
        })
    }
    v33 = #v39
    t8 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.hexColor(1713718)
    }
    v17 = {
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            CellSize = UDim2.fromScale(1 / INVENTORY_COLUMNS, 1 / v4),
            CellPadding = UDim2.fromScale(0, 0)
        })
    }
    v32 = #v17

    for v48, v49 in t1 do
        v17[v32 + v48] = v49
    end

    v39[v33 + 1] = src.createElement("Frame", t8, v17)
    t7[v40 + 1] = src.createElement(EmptyButton, v41, v39)
    t6[v26 + 3] = src.createElement(Empty, v43, t7)
    t5[v6 + 1] = src.createElement(Empty, fromScale, t6)
    t4[v35 + 1] = src.createElement("Frame", v25, t5)
    v24[v16 + 1] = src.createElement(SlideIn, {}, t4)

    return src.createElement("ScreenGui", n3, v24)
end

return {
    InventoryApp = src2.connect(function(p14, p15) -- line: 646
        local t11 = {
            Inventory = p14.Inventory
        }

        for v50, v51 in p15 do
            t11[v50] = v51
        end

        return t11
    end)(InventoryAppBase)
}
