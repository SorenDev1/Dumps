-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty, EmptyButton = out.DeviceUtil, out.Empty, out.EmptyButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-slot-types")
local CHEST_SLOT_COUNT, INVENTORY_COLUMNS = v1.CHEST_SLOT_COUNT, v1.INVENTORY_COLUMNS
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local inventorySlotToItem = RuntimeLib.import(script, script.Parent.Parent.Parent, "inventory-slot-to-item").inventorySlotToItem
local InventoryHeader = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "inventory-header").InventoryHeader
local InventoryTile = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "inventory-tile").InventoryTile
local v2 = CHEST_SLOT_COUNT / INVENTORY_COLUMNS

local function v3(p1, p2) -- line: 22
    -- upvalues: RuntimeLib (copy), Flamework (copy), DeviceUtil (copy), Empty (copy), EmptyButton (copy), src (copy), Players (copy), CHEST_SLOT_COUNT (copy), INVENTORY_COLUMNS (copy), default (copy), inventorySlotToItem (copy), InventoryHeader (copy), InventoryTile (copy), v2 (copy)
    local useEffect = p2.useEffect
    local v4 = p2.useValue(src.createRef())

    useEffect(function() -- line: 26
        -- upvalues: v4 (copy), Flamework (copy), DeviceUtil (copy)
        local v5 = v4.value:getValue()

        if not v5 or DeviceUtil.isHoarceKat() then
            return nil
        end

        local v6 = Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):registerInventoryRegion(v5)

        return function() -- line: 32
            -- upvalues: v6 (copy)
            return v6:DoCleaning()
        end
    end, {})

    local t1 = {}
    local SlotSnapshot = p1.SlotSnapshot

    if SlotSnapshot ~= nil then
        SlotSnapshot = SlotSnapshot.slots
    end

    if SlotSnapshot == nil then
        if DeviceUtil.isHoarceKat() then
            SlotSnapshot = nil
        else
            SlotSnapshot = {}
        end
    end

    local _math = math
    local SlotSnapshot2 = p1.SlotSnapshot

    if SlotSnapshot2 ~= nil then
        SlotSnapshot2 = SlotSnapshot2.slotCount
    end

    if SlotSnapshot2 == nil then
        SlotSnapshot2 = 0
    end

    local v7 = SlotSnapshot or {}

    local function v8(p3, p4) -- line: 56
        return (math.max(p3, p4.index + 1))
    end

    local n1 = 0

    for i = 1, #v7 do
        local v11 = v7[i]
        local _ = i - 1

        n1 = math.max(n1, v11.index + 1)
    end

    local v13 = _math.max(CHEST_SLOT_COUNT, SlotSnapshot2, n1)
    local v15 = math.ceil(v13 / INVENTORY_COLUMNS)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("ObservedChestFolder")
    end

    local v16 = if if Character == nil then Character else Character.Value then Character.Value else nil

    if v16 ~= nil then
        v16 = v16:GetAttribute("Smelter")
    end

    local v17 = v16 ~= nil
    local v18 = if v17 then "Smelter" else "Chest"
    local v19 = false
    local n2 = 0

    while true do
        local v20 = n2

        if v19 then
            n2 += 1
            v20 = n2
        else
            v19 = true
        end

        if n2 < v13 then
            local v21, v22

            if SlotSnapshot ~= nil then
                for v23, v24 in SlotSnapshot do
                    local _ = v23 - 1

                    if (v24.container == "chest" and v24.index == v20) == true then
                        v22 = v24
                        break
                    end

                    v22 = nil
                end
            else
                v22 = SlotSnapshot
            end

            local v25

            if SlotSnapshot then
                v25 = inventorySlotToItem(v22)
                v21 = v25
            elseif #p1.ObservedChest.items > v20 then
                v25 = p1.ObservedChest.items[v20 + 1]

                if v25 == "empty" then
                    v25 = nil
                else
                    v21 = v25
                end
            end

            table.insert(t1, (src.createElement(Empty, {
                Size = UDim2.fromScale(1, 1)
            }, {
                src.createElement("UIPadding", {
                    PaddingTop = UDim.new(0.025),
                    PaddingBottom = UDim.new(0.025),
                    PaddingLeft = UDim.new(0.025),
                    PaddingRight = UDim.new(0.025)
                }),
                src.createElement(InventoryTile, {
                    ItemClickLoadingProgress = true,
                    InvItem = v25,
                    SlotRef = if SlotSnapshot then {
                        container = "chest",
                        index = v20
                    } else nil,
                    SlotStack = v22,
                    LayoutOrder = v20,
                    AutoSelect = v20 == 0,
                    OnClick = RuntimeLib.async(function() -- line: 146
                        -- upvalues: v21 (ref), RuntimeLib (copy), Players (copy), default (copy)
                        if not v21 then
                            return
                        end

                        local Character = Players.LocalPlayer.Character

                        if Character ~= nil then
                            Character = Character:FindFirstChild("ObservedChestFolder")
                        end

                        local v27 = RuntimeLib.await(Character)

                        if if v27 == nil then v27 else v27.Value then
                            return (RuntimeLib.await(default.Client:GetNamespace("Inventory"):Get("ChestGetItem"):CallServer(v27.Value, v21.tool)))
                        end
                    end),
                    SendToHotbarSlot = function(_) -- SendToHotbarSlot | line: 163
                    end,
                    TileColor = if v17 then Color3.fromRGB(214, 191, 20) else Color3.fromRGB(110, 69, 28)
                })
            })))
            n2 = v20
            continue
        end

        break
    end

    local t4 = {
        [src.Ref] = v4.value,
        Size = p1.Size or UDim2.fromScale(1, 1)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical"
        }),
        src.createElement(InventoryHeader, {
            Title = tostring(p1.Title or v18),
            Height = p1.HeaderHeight
        }),
        src.createElement(Empty, {
            Size = if p1.HeaderHeight == nil then UDim2.fromScale(0, 0.01) else UDim2.fromOffset(0, 6)
        })
    }
    local v32 = #t7
    local t8 = {
        Size = UDim2.new(1, 0, 1, if p1.HeaderHeight == nil then 0 else -p1.HeaderHeight - 6)
    }
    local t9 = {}
    local v33 = #t9
    local t10 = {
        ScrollingDirection = "Y",
        ScrollBarThickness = 6,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        CanvasSize = UDim2.fromScale(0, v15 / v2),
        ScrollingEnabled = if DeviceUtil.isHoarceKat() then v2 < v15 else Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):getScrollingEnabled(v2 < v15),
        BackgroundColor3 = if v17 then Color3.fromRGB(176, 97, 15) else Color3.fromRGB(81, 50, 22)
    }
    local t11 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local v34 = #t11
    local t12 = {
        Size = UDim2.fromScale(1, v2 / v15)
    }
    local t13 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.02, 0),
            PaddingRight = UDim.new(0.02, 0),
            PaddingTop = UDim.new(0.03, 0),
            PaddingBottom = UDim.new(0.03, 0)
        }),
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            VerticalAlignment = "Top",
            SortOrder = "LayoutOrder",
            CellSize = UDim2.fromScale(1 / INVENTORY_COLUMNS - 0.02, 1 / v2 - 0.02),
            CellPadding = UDim2.fromScale(0.02, 0.02)
        })
    }
    local v35 = #t13

    for v36, v37 in t1 do
        t13[v35 + v36] = v37
    end

    t11[v34 + 1] = src.createElement(Empty, t12, t13)
    t9[v33 + 1] = src.createElement("ScrollingFrame", t10, t11)
    t7[v32 + 1] = src.createElement(EmptyButton, t8, t9)

    return src.createElement(Empty, t4, t7)
end

return {
    InventoryChest = src2.new(src)(v3)
}
