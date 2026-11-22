-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local TweenService, UserInputService = services.TweenService, services.UserInputService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GargoyleItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "gargoyle", "gargoyle-item-util").GargoyleItemUtil
local ItemViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "global", "inventory", "ui", "item-viewport").ItemViewport
local v1 = RuntimeLib.import(script, script.Parent, "gargoyle-inventory-ui")
local DISPLAYED_ITEM_TYPES, GARGOYLE_INVENTORY_ATTRIBUTE, readInventory = v1.DISPLAYED_ITEM_TYPES, v1.GARGOYLE_INVENTORY_ATTRIBUTE, v1.readInventory
local t1 = {
    tile = Color3.fromRGB(104, 104, 110),
    tileSelected = Color3.fromRGB(138, 138, 145),
    border = Color3.fromRGB(62, 62, 68),
    borderSelected = Color3.fromRGB(228, 228, 232),
    keybind = Color3.fromRGB(70, 70, 76),
    keybindSelected = Color3.fromRGB(228, 228, 232),
    healthBackground = Color3.fromRGB(58, 58, 63),
    healthFill = Color3.fromRGB(203, 54, 36)
}

local function readStoredItems(p1) -- line: 32
    -- upvalues: DISPLAYED_ITEM_TYPES (copy), readInventory (copy)
    local v2 = readInventory(p1)
    local t2 = {}

    for _, v3 in DISPLAYED_ITEM_TYPES do
        local v4 = v2[v3]

        if v4 == nil then
            v4 = 0
        end

        if v4 > 0 then
            table.insert(t2, {
                itemType = v3,
                amount = v4
            })
        end
    end

    local t4 = {}

    for v5, v6 in v2 do
        if v6 > 0 and table.find(DISPLAYED_ITEM_TYPES, v5) == nil then
            table.insert(t4, {
                itemType = v5,
                amount = v6
            })
        end
    end

    local function v7(p2, p3) -- line: 67
        return p2.itemType < p3.itemType
    end

    table.sort(t4, v7)

    for _, v8 in t4 do
        table.insert(t2, v8)
    end

    return t2
end

local function isPointerInput(p4) -- line: 76
    if p4.UserInputType == Enum.UserInputType.MouseButton1 then
        return true
    end

    return p4.UserInputType == Enum.UserInputType.Touch
end

local function getUsableHotbarSlots(p5) -- line: 80
    -- upvalues: ClientStore (copy), GargoyleItemUtil (copy)
    local t6 = {}

    for v9, v10 in ClientStore:getState().Inventory.observedInventory.hotbar do
        local v11 = v9 - 1

        if v10.item and GargoyleItemUtil.canUseItem(p5, v10.item.itemType) then
            table.insert(t6, v11)
        end
    end

    return t6
end

local function readHealth(p6) -- line: 94
    local Health = p6:GetAttribute("Health")

    if Health == nil then
        Health = 0
    end

    local MaxHealth = p6:GetAttribute("MaxHealth")

    if MaxHealth == nil then
        MaxHealth = 0
    end

    return {
        health = math.max(0, Health),
        maxHealth = math.max(0, MaxHealth)
    }
end

local function GargoyleHotbarTile(p7) -- line: 111
    -- upvalues: Empty (copy), src (copy), ItemViewport (copy), t1 (copy)
    local t7 = {
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(1, 1),
        LayoutOrder = p7.layoutOrder
    }
    local t8 = {}
    local v12 = #t8
    local t9 = {
        Size = UDim2.fromScale(1, 1),
        Position = if p7.selected then UDim2.fromScale(0, -0.075) else UDim2.fromScale(0, 0),
        BackgroundColor3 = if p7.selected then t1.tileSelected else t1.tile,
        BackgroundTransparency = p7.selected and 0.05 or 0.2,
        AutoButtonColor = false,
        Image = nil,
        [src.Event.MouseButton1Click] = function() -- line: 126
            -- upvalues: p7 (copy)
            local onClick = p7.onClick

            if onClick ~= nil then
                onClick = onClick()
            end

            return onClick
        end,
        [src.Event.InputBegan] = function(_, p9) -- line: 133
            -- upvalues: p7 (copy)
            if p9.UserInputType == Enum.UserInputType.MouseButton1 or p9.UserInputType == Enum.UserInputType.Touch then
                local onPress = p7.onPress

                if onPress ~= nil then
                    onPress(p9)
                end
            end
        end
    }
    local t11 = {
        src.createElement("UIStroke", {
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            Color = if p7.selected then t1.borderSelected else t1.border,
            Thickness = p7.selected and 2 or 1.5
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.08, 0)
        })
    }
    local v13 = #t11
    local t12 = {
        Visible = p7.keybind ~= nil
    }
    local keybind = p7.keybind

    t12.Text = if keybind == nil then "" else keybind
    t12.Size = UDim2.fromScale(0.23, 0.23)
    t12.BackgroundColor3 = if p7.selected then t1.keybindSelected else t1.keybind
    t12.BorderSizePixel = 0
    t12.TextColor3 = if p7.selected then Color3.fromRGB(0, 0, 0) else Color3.fromRGB(255, 255, 255)
    t12.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t12.TextScaled = true
    t12.ZIndex = 10
    t11[v13 + 1] = src.createElement("TextLabel", t12, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.15, 0),
            PaddingBottom = UDim.new(0.15, 0)
        })
    })
    t11[v13 + 2] = src.createElement(ItemViewport, {
        ItemType = p7.itemType,
        Amount = p7.amount,
        Size = UDim2.fromScale(0.8, 0.8),
        Position = UDim2.fromScale(0.5, 0.15),
        AnchorPoint = Vector2.new(0.5, 0)
    })
    t8[v12 + 1] = src.createElement("ImageButton", t9, t11)

    return src.createElement(Empty, t7, t8)
end

local function v14(p10, p11) -- line: 194
    -- upvalues: DeviceUtil (copy), src (copy), TweenService (copy), UserInputService (copy), ClientStore (copy), GargoyleItemUtil (copy), ItemViewport (copy), GARGOYLE_INVENTORY_ATTRIBUTE (copy), t1 (copy), readStoredItems (copy), readHealth (copy), GargoyleHotbarTile (copy)
    local useState, useEffect, useMemo, useBinding = p11.useState, p11.useEffect, p11.useMemo, p11.useBinding
    local useValue = p11.useValue
    local v15, v16 = useState(ClientStore:getState().Inventory.observedInventory)
    local v17, v18 = useState((readHealth(p10.gargoyle)))
    local v19, v20 = useState((readStoredItems(p10.gargoyle)))
    local v21, v22 = useState(nil)
    local v23, v24 = useBinding(UDim2.fromOffset(0, 0))
    local v25 = useValue(nil)
    local v26 = src.createRef()
    local v27 = useMemo(function() -- line: 208
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v28 = useMemo(function() -- line: 211
        -- upvalues: src (copy)
        return src.createRef()
    end, {})

    useEffect(function() -- line: 214
        -- upvalues: p10 (copy), v16 (copy), v18 (copy), v20 (copy), v25 (copy), ClientStore (copy), GARGOYLE_INVENTORY_ATTRIBUTE (copy), readStoredItems (copy), readHealth (copy)
        local v29 = ClientStore.changed:connect(function(p12, p13) -- line: 215
            -- upvalues: v16 (copy)
            if p12.Inventory.observedInventory ~= p13.Inventory.observedInventory then
                v16(p12.Inventory.observedInventory)
            end
        end)

        local function v30() -- line: 220
            -- upvalues: p10 (copy), v18 (copy), readHealth (copy)
            return v18((readHealth(p10.gargoyle)))
        end

        local connection = p10.gargoyle:GetAttributeChangedSignal("Health"):Connect(v30)
        local connection2 = p10.gargoyle:GetAttributeChangedSignal("MaxHealth"):Connect(v30)

        v20((readStoredItems(p10.gargoyle)))

        local connection3 = p10.gargoyle:GetAttributeChangedSignal(GARGOYLE_INVENTORY_ATTRIBUTE):Connect(function() -- line: 226
            -- upvalues: p10 (copy), v20 (copy), readStoredItems (copy)
            return v20((readStoredItems(p10.gargoyle)))
        end)

        return function() -- line: 229
            -- upvalues: v29 (copy), connection (copy), connection2 (copy), connection3 (copy), v25 (copy)
            v29:disconnect()
            connection:Disconnect()
            connection2:Disconnect()
            connection3:Disconnect()

            local value = v25.value

            if value ~= nil then
                value()
            end
        end
    end, { p10.gargoyle })

    local function v31(p14, p15, p16) -- line: 241
        -- upvalues: p10 (copy), v22 (copy), v24 (copy), v25 (copy), v27 (copy), v28 (copy), UserInputService (copy)
        local value = v25.value

        if value ~= nil then
            value()
        end

        local v32 = Vector2.new(p16.Position.X, p16.Position.Y)
        local v33 = false
        local connection = UserInputService.InputChanged:Connect(function(p17) -- line: 255
            -- upvalues: p14 (copy), p15 (copy), v32 (copy), v33 (ref), v22 (copy), v24 (copy), v27 (copy)
            if p17.UserInputType ~= Enum.UserInputType.MouseMovement and p17.UserInputType ~= Enum.UserInputType.Touch then
                return nil
            end

            local v34 = Vector2.new(p17.Position.X, p17.Position.Y)

            if not v33 then
                if (v34 - v32).Magnitude < 6 then
                    return nil
                end

                v33 = true
                v22({
                    itemType = p14,
                    amount = p15
                })
            end

            local v35 = v27:getValue()

            if v35 then
                v24(UDim2.fromOffset(v34.X - v35.AbsolutePosition.X, v34.Y - v35.AbsolutePosition.Y))
            end
        end)
        local v36
        local connection2 = UserInputService.InputEnded:Connect(function(p18) -- line: 274
            -- upvalues: p14 (copy), p16 (copy), v33 (ref), v36 (ref), p10 (copy), v28 (copy)
            if p18.UserInputType ~= p16.UserInputType then
                return nil
            end

            v36()

            if not v33 then
                return nil
            end

            local v37 = v28:getValue()

            if v37 then
                local v38 = Vector2.new(p18.Position.X, p18.Position.Y) - v37.AbsolutePosition

                if v38.X >= 0 and v38.Y >= 0 and v38.X <= v37.AbsoluteSize.X and v38.Y <= v37.AbsoluteSize.Y then
                    return nil
                end
            end

            p10.onDropStoredItem(p14)
        end)

        v36 = function() -- line: 295
            -- upvalues: connection (copy), v36 (ref), connection2 (copy), v22 (copy), v25 (copy)
            connection:Disconnect()
            connection2:Disconnect()

            if v25.value == v36 then
                v25.value = nil
            end

            v22(nil)
        end

        v25.value = v36
    end

    local v39 = if v17.maxHealth > 0 then math.clamp(v17.health / v17.maxHealth, 0, 1) else 0

    useEffect(function() -- line: 306
        -- upvalues: v26 (copy), v39 (copy), TweenService (copy)
        local v41 = v26:getValue()

        if v41 then
            TweenService:Create(v41, TweenInfo.new(0.3), {
                Size = UDim2.fromScale(v39, 1)
            }):Play()
        end
    end, { v39 })

    local t13 = {}

    for v42, v43 in v15.hotbar do
        local v44 = v42 - 1

        if v43.item and GargoyleItemUtil.canUseItem(p10.gargoyleType, v43.item.itemType) then
            table.insert(t13, {
                slot = v43,
                index = v44
            })
        end
    end

    local t15 = {
        [src.Ref] = v27,
        Size = UDim2.fromScale(0.6, DeviceUtil.isSmallScreen() and 0.13 or 0.08),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, DeviceUtil.isSmallScreen() and 0.95 or 0.99)
    }
    local t18 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 9
        }),
        src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.85, 0.2),
            Position = UDim2.fromScale(0.5, -0.2),
            AnchorPoint = Vector2.new(0.5, 1),
            BackgroundColor3 = t1.healthBackground
        }, {
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = t1.border
            }),
            src.createElement("Frame", {
                [src.Ref] = v26,
                Size = UDim2.fromScale(v39, 1),
                BackgroundColor3 = t1.healthFill,
                BorderSizePixel = 0
            }),
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                TextScaled = true,
                Font = "LuckiestGuy",
                ZIndex = 11,
                Text = tostring((math.ceil(v17.health))) .. "/" .. tostring((math.ceil(v17.maxHealth))),
                Size = UDim2.fromScale(0.3, 1.4),
                Position = UDim2.fromScale(0.5, 0),
                AnchorPoint = Vector2.new(0.5, 0.35),
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    }
    local v51 = #t18

    local function v52(p19, p20) -- line: 371
        -- upvalues: p10 (copy), v15 (copy), src (copy), GargoyleHotbarTile (copy)
        local slot, index = p19.slot, p19.index

        return src.createElement(GargoyleHotbarTile, {
            itemType = slot.item.itemType,
            amount = slot.item.amount,
            keybind = tostring(p20 + 1),
            selected = index == v15.hotbarSlot,
            layoutOrder = p20,
            onClick = function() -- onClick | line: 380
                -- upvalues: index (copy), p10 (copy)
                return p10.onSelectSlot(index)
            end
        })
    end

    local v54 = table.create(#t13)

    for v55, v56 in t13 do
        v54[v55] = v52(v56, v55 - 1, t13)
    end

    local t20 = {
        [src.Ref] = v28,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 1),
        AnchorPoint = Vector2.new(0.5, 1),
        BorderSizePixel = 0,
        BackgroundTransparency = 1
    }
    local t21 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0.005, 0)
        })
    }
    local v57 = #t21

    for v58, v59 in v54 do
        t21[v57 + v58] = v59
    end

    local v60 = #t21

    local function v61(p21, p22) -- line: 412
        -- upvalues: v31 (copy), t13 (copy), src (copy), GargoyleHotbarTile (copy)
        local itemType, amount = p21.itemType, p21.amount

        return src.createElement(GargoyleHotbarTile, {
            selected = false,
            itemType = itemType,
            amount = amount,
            layoutOrder = #t13 + p22,
            onPress = function(p23) -- onPress | line: 420
                -- upvalues: itemType (copy), amount (copy), v31 (copy)
                return v31(itemType, amount, p23)
            end
        })
    end

    local v62 = table.create(#v19)

    for v63, v64 in v19 do
        v62[v63] = v61(v64, v63 - 1, v19)
    end

    for v65, v66 in v62 do
        t21[v60 + v65] = v66
    end

    t18[v51 + 1] = src.createElement("Frame", t20, t21)

    local t23 = {
        SizeConstraint = "RelativeYY",
        BackgroundTransparency = 1,
        ZIndex = 20,
        Visible = v21 ~= nil,
        Size = UDim2.fromScale(1, 1),
        Position = v23,
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t24 = {}
    local v67 = #t24
    local v68 = if v21 == nil then nil else src.createElement(ItemViewport, {
        ItemType = v21.itemType,
        Amount = v21.amount,
        Size = UDim2.fromScale(0.8, 0.8),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    })

    if v68 then
        t24[v67 + 1] = v68
    end

    t18[v51 + 2] = src.createElement("Frame", t23, t24)

    return src.createElement("Frame", t15, t18)
end

return {
    getUsableHotbarSlots = getUsableHotbarSlots,
    GargoyleHotbarApp = src2.new(src)(v14)
}
