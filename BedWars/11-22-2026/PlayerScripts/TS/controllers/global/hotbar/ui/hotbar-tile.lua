-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, CooldownBar, DeviceUtil, Empty = out.ColorUtil, out.CooldownBar, out.DeviceUtil, out.Empty
local AudioManager = out.AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, TweenService = services.Players, services.TweenService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ItemToolTip = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "item-tool-tip").ItemToolTip
local ItemViewport = RuntimeLib.import(script, script.Parent.Parent.Parent, "inventory", "ui", "item-viewport").ItemViewport
local ItemDurabilityBar = RuntimeLib.import(script, script.Parent.Parent.Parent, "item-durability", "item-durability-bar").ItemDurabilityBar
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local HotbarTile = src.Component:extend("HotbarTile")

function HotbarTile.init(p1) -- line: 29
    -- upvalues: Maid (copy), src (copy)
    p1.frameRef = src.createRef()
    p1.arrowRef = src.createRef()
    p1.positionMaid = Maid.new()
    p1.maid = Maid.new()
    p1.cooldownMaid = Maid.new()
    p1.mounted = false
    p1.rejected = { src.createBinding(false) }
    p1.imageColor = p1.rejected[1]:map(function(p2) -- line: 37
        if p2 then
            return (Color3.fromRGB(255, 71, 71))
        end

        return (Color3.fromRGB(255, 255, 255))
    end)
end

function HotbarTile.didMount(p3) -- line: 41
    -- upvalues: Flamework (copy), DeviceUtil (copy)
    p3.mounted = true
    p3:tweenPosition()
    p3:tweenArrowPosition()

    local v2 = p3.frameRef:getValue()

    if v2 and not DeviceUtil.isHoarceKat() then
        p3.slotRegistration = Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):registerSlot({
            container = "hotbar",
            index = p3.props.SlotNumber
        }, v2, p3.rejected[2])
        p3.maid:GiveTask(p3.slotRegistration)
    end
end

function HotbarTile.willUnmount(p4) -- line: 54
    p4.mounted = false
    p4.positionMaid:DoCleaning()
    p4.cooldownMaid:DoCleaning()
    p4.maid:DoCleaning()
end

function HotbarTile.didUpdate(p5, p6) -- line: 60
    -- upvalues: Flamework (copy), v1 (copy), ClientSyncEvents (copy), CooldownId (copy), getItemMeta (copy)
    if p6.HighlightedSlot ~= p5.props.HighlightedSlot then
        p5:tweenArrowPosition()
    end

    if p6.Selected ~= p5.props.Selected then
        p5:tweenPosition()
    end

    local item = p6.HotbarSlot.item

    if item ~= nil then
        item = item.itemType
    end

    local item2 = p5.props.HotbarSlot.item

    if item2 ~= nil then
        item2 = item2.itemType
    end

    if item == item2 then
        return
    end

    p5.cooldownMaid:DoCleaning()

    local item3 = p5.props.HotbarSlot.item

    if item3 ~= nil then
        item3 = item3.itemType
    end

    local v3 = if item3 == nil then nil else getItemMeta(item3).cooldownId or item3

    if not v3 or table.find(v1.values(CooldownId), v3) == nil then
        return
    elseif Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getCooldownData(v3) then
        p5:setState({
            onCooldown = true
        })
    end

    p5.cooldownMaid:GiveTask(ClientSyncEvents.CooldownStarted:connect(function(p7) -- line: 93
        -- upvalues: p5 (copy), item3 (ref), v3 (copy), Flamework (copy)
        if p7.cooldownId ~= v3 then
            return nil
        end

        p5:setState({
            onCooldown = true
        })
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):registerBufferedCallback(p7.cooldownId, "hotbar-tile_" .. tostring(p5.props.SlotNumber) .. "_" .. p7.cooldownId, function() -- line: 100
            -- upvalues: p5 (copy), item3 (ref)
            local v6 = not p5.mounted

            if not v6 then
                local item = p5.props.HotbarSlot.item

                if item ~= nil then
                    item = item.itemType
                end

                v6 = item ~= item3
            end

            if v6 then
                return nil
            end

            p5:setState({
                onCooldown = false
            })
        end)
    end))
    p5.cooldownMaid:GiveTask(function() -- line: 117
        -- upvalues: p5 (copy)
        if not p5.mounted then
            return nil
        end

        p5:setState({
            onCooldown = false
        })
    end)
end

function HotbarTile.tweenPosition(p8) -- line: 128
    -- upvalues: TweenService (copy)
    p8.positionMaid:DoCleaning()

    local v7 = p8.frameRef:getValue()

    if not v7 then
        return nil
    end

    local v8 = if p8.props.Selected then TweenService:Create(v7, TweenInfo.new(0.12), {
        Position = UDim2.fromScale(0, -0.075)
    }) else TweenService:Create(v7, TweenInfo.new(0.12), {
        Position = UDim2.fromScale(0, 0)
    })

    v8:Play()
    p8.positionMaid:GiveTask(function() -- line: 145
        -- upvalues: v8 (copy)
        v8:Cancel()
    end)
end

function HotbarTile.tweenArrowPosition(p9) -- line: 149
    -- upvalues: TweenService (copy)
    if p9.props.HighlightedSlot then
        local v9 = TweenService:Create(p9.arrowRef:getValue(), TweenInfo.new(0.5), {
            Position = UDim2.fromScale(0.5, -0.8)
        })
        local v10 = TweenService:Create(p9.arrowRef:getValue(), TweenInfo.new(0.5), {
            Position = UDim2.fromScale(0.5, -0.45)
        })

        v9:Play()
        p9.positionMaid:GiveTask(v9.Completed:Connect(function() -- line: 160
            -- upvalues: v10 (copy)
            v10:Play()
        end))
        p9.positionMaid:GiveTask(v10.Completed:Connect(function() -- line: 163
            -- upvalues: v9 (copy)
            v9:Play()
        end))
    end
end

function HotbarTile.render(p10) -- line: 168
    -- upvalues: ColorUtil (copy), CooldownBar (copy), DeviceUtil (copy), Empty (copy), AudioManager (copy), src (copy), Players (copy), ClientStore (copy), BedwarsAppIds (copy), getItemMeta (copy), GameSound (copy), ItemToolTip (copy), ItemViewport (copy), ItemDurabilityBar (copy), images (copy)
    local slotSnapshot = if p10.props.store.Inventory.observedPlayer == Players.LocalPlayer then p10.props.store.Inventory.slotSnapshot else nil
    local v11

    if slotSnapshot ~= nil then
        for v12, v13 in slotSnapshot.player.slots do
            local _ = v12 - 1

            if (v13.container == "hotbar" and v13.index == p10.props.SlotNumber) == true then
                v11 = v13
                break
            end

            v11 = nil
        end
    else
        v11 = slotSnapshot
    end

    local Character

    if not DeviceUtil.isHoarceKat() then
        Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChild("ObservedChestFolder")
        end
    end

    local v14 = if if Character == nil then Character else Character.Value then Character.Value else nil

    if v14 ~= nil then
        v14 = v14:GetAttribute("Smelter")
    end

    local v15 = v14 ~= nil
    local item = p10.props.HotbarSlot.item

    if item ~= nil then
        item = item.tool:GetAttribute("Smeltable")
    end

    local v16 = item == true
    local item2 = p10.props.HotbarSlot.item

    if item2 ~= nil then
        item2 = item2.tool:GetAttribute("Durability")
    end

    local v17 = item2 ~= nil
    local v18, v19

    if slotSnapshot then
        v18 = if v11 ~= nil then v11.itemType else v11
        v19 = if v11 ~= nil then v11.amount else v11
    else
        v18 = p10.props.HotbarSlot.item

        if v18 ~= nil then
            v18 = v18.itemType
        end

        v19 = p10.props.HotbarSlot.item

        if v19 ~= nil then
            v19 = v19.amount
        end
    end

    local openApps = p10.props.store.AppInfo.openApps

    local function v20(p11) -- line: 253
        -- upvalues: BedwarsAppIds (copy)
        if p11 == BedwarsAppIds.INVENTORY then
            return true
        end

        return p11 == BedwarsAppIds.CHEST_INVENTORY
    end

    local v21 = false

    for v22, v23 in openApps do
        local _ = v22 - 1

        if v23 == BedwarsAppIds.INVENTORY or v23 == BedwarsAppIds.CHEST_INVENTORY then
            v21 = true
            break
        end
    end

    local v24 = if v18 == nil then nil else getItemMeta(v18).cooldownId or v18
    local t1 = {
        SizeConstraint = "RelativeYY",
        Size = UDim2.fromScale(1, 1),
        LayoutOrder = p10.props.LayoutOrder
    }
    local t2 = {}
    local v25 = #t2
    local v26 = p10.props.HighlightedSlot and src.createFragment({
        HighlightedSlotArrow = src.createElement("ImageLabel", {
            [src.Ref] = p10.arrowRef,
            Size = UDim2.fromScale(0.9, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, -0.7),
            Image = images.ui.common.ui_arrow,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 2,
            ImageColor3 = Color3.fromRGB(255, 255, 255)
        })
    })

    if v26 then
        t2[v25 + 1] = v26
    end

    local v27 = #t2
    local t3 = {
        [src.Ref] = p10.frameRef,
        Size = UDim2.fromScale(1, 1),
        SizeConstraint = "RelativeYY",
        BackgroundColor3 = ColorUtil.hexColor(1909806),
        BackgroundTransparency = p10.props.Selected and 0.2 or 0.4,
        BorderMode = "Inset",
        BorderSizePixel = p10.props.Selected and 1 or 1,
        BorderColor3 = if p10.props.Selected then Color3.fromRGB(255, 255, 255) else ColorUtil.hexColor(7503788),
        Image = nil,
        Selectable = v21,
        [src.Event.Activated] = function(_, p13) -- line: 302
            -- upvalues: p10 (copy), slotSnapshot (copy), ClientStore (copy), BedwarsAppIds (copy)
            local openApps = ClientStore:getState().AppInfo.openApps

            local function v28(p14) -- line: 304
                -- upvalues: BedwarsAppIds (copy)
                if p14 == BedwarsAppIds.INVENTORY then
                    return true
                end

                return p14 == BedwarsAppIds.CHEST_INVENTORY
            end

            local v29 = false

            for v30, v31 in openApps do
                local _ = v30 - 1

                if v31 == BedwarsAppIds.INVENTORY or v31 == BedwarsAppIds.CHEST_INVENTORY then
                    v29 = true
                    break
                end
            end

            if v29 and (p13.UserInputType == Enum.UserInputType.MouseButton1 or p13.UserInputType == Enum.UserInputType.Touch or p13.KeyCode == Enum.KeyCode.ButtonA) or slotSnapshot and v29 then
                return nil
            end

            p10.props.OnClick()
        end,
        [src.Event.MouseEnter] = function(_) -- line: 325
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_HOVER)
        end
    }
    local t4 = {}
    local v32 = #t4
    local onCooldown = p10.state.onCooldown and v24 ~= nil and src.createElement(CooldownBar, {
        ZIndex = 3,
        cooldownId = v24,
        Position = UDim2.fromScale(0.5, 0.9),
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromScale(0.8, 0.1)
    })

    if onCooldown then
        t4[v32 + 1] = onCooldown
    end

    local v33 = #t4
    local v34 = v17 and src.createElement(ItemDurabilityBar, {
        ZIndex = 3,
        uiStrokeTransparency = 0.5,
        inventoryItem = p10.props.HotbarSlot.item,
        Position = UDim2.fromScale(0.5, 0.9),
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromScale(0.8, 0.1),
        uiStrokeColor = Color3.fromRGB(29, 36, 46)
    })

    if v34 then
        t4[v33 + 1] = v34
    end

    local v35 = #t4

    t4[v35 + 1] = src.createElement("TextLabel", {
        BorderSizePixel = 0,
        TextScaled = true,
        ZIndex = 10,
        Text = p10.props.Keybind,
        Size = UDim2.fromScale(0.23, 0.23),
        Position = UDim2.fromScale(0, 0),
        BackgroundColor3 = if p10.props.Selected then Color3.fromRGB(255, 255, 255) else ColorUtil.hexColor(7503788),
        TextColor3 = if p10.props.Selected then Color3.fromRGB(0, 0, 0) else Color3.fromRGB(255, 255, 255),
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.15, 0),
            PaddingBottom = UDim.new(0.15, 0)
        })
    })
    t4[v35 + 2] = src.createElement(ItemToolTip, {
        item = v18
    })

    local v37 = v18 ~= nil

    if v37 then
        local t6 = {
            ItemType = v18
        }

        t6.Amount = if v19 == nil then 1 else v19
        t6.ImageColor3 = p10.imageColor
        t6.Size = UDim2.fromScale(0.8, 0.8)
        t6.Position = UDim2.fromScale(0.5, 0.15)
        t6.AnchorPoint = Vector2.new(0.5, 0)
        v37 = src.createElement(ItemViewport, t6)
    end

    if v37 then
        t4[v35 + 3] = v37
    end

    t2[v27 + 1] = src.createElement("ImageButton", t3, t4)

    local createFragment, t7, createElement2, t8, v38, v39

    if v15 then
        local v40 = not v16

        if v40 then
            createFragment = src.createFragment
            t7 = {}
            createElement2 = src.createElement
            t8 = {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.5,
                ZIndex = 50,
                Visible = true,
                Size = UDim2.fromScale(1, 1)
            }
            v38 = if p10.props.Selected then UDim2.fromScale(0, -0.075) else UDim2.fromScale(0, 0)
            t8.Position = v38
            t8.BackgroundColor3 = ColorUtil.BLACK
            t7.Overlay = createElement2("Frame", t8)
            v39 = createFragment(t7)
        else
            v39 = v40
        end
    else
        v39 = v15
    end

    if v39 then
        t2[v27 + 2] = v39
    end

    return src.createElement(Empty, t1, t2)
end

return {
    HotbarTile = HotbarTile
}
