-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CircularProgress, ColorUtil, ExpireList, AudioManager = out.CircularProgress, out.ColorUtil, out.ExpireList, out.AudioManager
local UIUtil, DeviceUtil = out.UIUtil, out.DeviceUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ItemToolTip = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "item-tool-tip").ItemToolTip
local HotbarKeyboardNumbers = RuntimeLib.import(script, script.Parent.Parent.Parent, "hotbar", "lib", "hotbar-keyboard-numbers").HotbarKeyboardNumbers
local ItemDurabilityBar = RuntimeLib.import(script, script.Parent.Parent.Parent, "item-durability", "item-durability-bar").ItemDurabilityBar
local ItemViewport = RuntimeLib.import(script, script.Parent, "item-viewport").ItemViewport
local InventoryTile = src.Component:extend("InventoryTile")

function InventoryTile.init(p1, _) -- line: 24
    -- upvalues: ExpireList (copy), Maid (copy), src (copy)
    p1.maid = Maid.new()
    p1.ref = src.createRef()
    p1.hotbarSwapCooldown = ExpireList.new(0.1)
    p1.rejected = { src.createBinding(false) }
    p1.imageColor = p1.rejected[1]:map(function(p3) -- line: 29
        if p3 then
            return (Color3.fromRGB(255, 71, 71))
        end

        return (Color3.fromRGB(255, 255, 255))
    end)
    p1:setState({
        hovered = false,
        loading = false
    })
end

function InventoryTile.didMount(p4) -- line: 37
    -- upvalues: UIUtil (copy), UserInputService (copy), HotbarKeyboardNumbers (copy)
    p4:registerSlot()
    p4.maid:GiveTask(UserInputService.InputBegan:Connect(function(p5, p6) -- line: 39
        -- upvalues: p4 (copy), HotbarKeyboardNumbers (copy)
        if p4.props.SlotRef or p6 or p4.hotbarSwapCooldown:has("lock") then
            return nil
        end

        local hovered = p4.state.hovered

        if hovered then
            local KeyCode = p5.KeyCode

            hovered = table.find(HotbarKeyboardNumbers, KeyCode) ~= nil
        end

        if hovered then
            p4.hotbarSwapCooldown:add("lock")
            p4.props.SendToHotbarSlot(p5.KeyCode.Value - 49)
        end
    end))

    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and p4.props.AutoSelect then
        UIUtil:selectGui(p4.ref:getValue())
    end
end

function InventoryTile.didUpdate(p7, p8) -- line: 59
    local SlotRef = p8.SlotRef

    if SlotRef ~= nil then
        SlotRef = SlotRef.container
    end

    local SlotRef2 = p7.props.SlotRef

    if SlotRef2 ~= nil then
        SlotRef2 = SlotRef2.container
    end

    local v1 = SlotRef ~= SlotRef2

    if not v1 then
        local SlotRef = p8.SlotRef

        if SlotRef ~= nil then
            SlotRef = SlotRef.index
        end

        local SlotRef2 = p7.props.SlotRef

        if SlotRef2 ~= nil then
            SlotRef2 = SlotRef2.index
        end

        v1 = SlotRef ~= SlotRef2
    end

    if v1 then
        p7:registerSlot()
    end
end

function InventoryTile.registerSlot(p9) -- line: 84
    -- upvalues: Flamework (copy), DeviceUtil (copy)
    local slotRegistration = p9.slotRegistration

    if slotRegistration ~= nil then
        slotRegistration:DoCleaning()
    end

    p9.slotRegistration = nil

    local v2 = p9.ref:getValue()

    if p9.props.SlotRef and v2 and not DeviceUtil.isHoarceKat() then
        p9.slotRegistration = Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):registerSlot(p9.props.SlotRef, v2, p9.rejected[2])
    end
end

function InventoryTile.willUnmount(p10) -- line: 95
    local slotRegistration = p10.slotRegistration

    if slotRegistration ~= nil then
        slotRegistration:DoCleaning()
    end

    p10.maid:DoCleaning()
end

function InventoryTile.render(p11) -- line: 102
    -- upvalues: CircularProgress (copy), ColorUtil (copy), AudioManager (copy), DeviceUtil (copy), src (copy), ClientStore (copy), BedwarsAppIds (copy), GameSound (copy), ItemToolTip (copy), ItemDurabilityBar (copy), ItemViewport (copy)
    local v3 = p11.props.TileColor or ColorUtil.hexColor(4016991)
    local v4 = p11.props.TileBorderColor or ColorUtil.brighten(v3, 0.1)
    local SlotStack = p11.props.SlotStack

    if SlotStack ~= nil then
        SlotStack = SlotStack.itemType
    end

    if SlotStack == nil then
        local InvItem = p11.props.InvItem

        if InvItem ~= nil then
            InvItem = InvItem.itemType
        end

        SlotStack = InvItem
    end

    local SlotStack2 = p11.props.SlotStack

    if SlotStack2 ~= nil then
        SlotStack2 = SlotStack2.amount
    end

    if SlotStack2 == nil then
        local InvItem = p11.props.InvItem

        if InvItem ~= nil then
            InvItem = InvItem.amount
        end

        SlotStack2 = InvItem
    end

    local InvItem = p11.props.InvItem
    local v5 = (if InvItem == nil then InvItem else InvItem.tool:GetAttribute("Durability")) ~= nil
    local t1 = {
        [src.Ref] = p11.ref,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = v3,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        LayoutOrder = p11.props.LayoutOrder,
        Modal = true,
        [src.Event.Activated] = function(_, p13) -- line: 145
            -- upvalues: p11 (copy), AudioManager (copy), DeviceUtil (copy), ClientStore (copy), BedwarsAppIds (copy), GameSound (copy)
            local v6 = not DeviceUtil.isHoarceKat() and (p13.UserInputType == Enum.UserInputType.MouseButton1 or p13.UserInputType == Enum.UserInputType.Touch)

            if v6 then
                local openApps = ClientStore:getState().AppInfo.openApps

                local function v7(p14) -- line: 149
                    -- upvalues: BedwarsAppIds (copy)
                    if p14 == BedwarsAppIds.INVENTORY then
                        return true
                    end

                    return p14 == BedwarsAppIds.CHEST_INVENTORY
                end

                v6 = false

                for v8, v9 in openApps do
                    local _ = v8 - 1

                    if v9 == BedwarsAppIds.INVENTORY or v9 == BedwarsAppIds.CHEST_INVENTORY then
                        v6 = true
                        break
                    end

                    v6 = false
                end
            end

            if v6 or p11.props.SlotRef then
                return nil
            end

            if p11.props.InvItem and p11.props.ItemClickLoadingProgress then
                p11:setState({
                    loading = true
                })
                AudioManager:playAudio(GameSound.UI_CLICK, {
                    volumeMultiplier = 0.1
                })
            end

            p11.props.OnClick():andThen(function(_) -- line: 178
                -- upvalues: p11 (copy)
                p11:setState({
                    loading = false
                })
            end)
        end,
        [src.Event.MouseEnter] = function() -- line: 185
            -- upvalues: p11 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_HOVER)
            p11:setState({
                hovered = true
            })
        end,
        [src.Event.MouseLeave] = function() -- line: 191
            -- upvalues: p11 (copy)
            p11:setState({
                hovered = false
            })
        end
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        }),
        src.createElement("UIStroke", {
            Thickness = 1.5,
            Color = v4
        }),
        src.createElement(ItemToolTip, {
            item = SlotStack
        })
    }
    local v10 = #t2
    local v11 = p11.state.loading and src.createElement(CircularProgress, {
        Duration = 0.2,
        Transparency = 0.3,
        Size = UDim2.fromScale(0.45, 0.45),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    })

    if v11 then
        t2[v10 + 1] = v11
    end

    local v12 = #t2
    local v13 = SlotStack ~= nil

    if v13 then
        local t3 = {
            ItemType = SlotStack
        }

        t3.Amount = if SlotStack2 == nil then 1 else SlotStack2
        t3.ImageColor3 = p11.imageColor
        t3.Size = UDim2.fromScale(0.8, 0.8)
        t3.Position = UDim2.fromScale(0.5, 0.5)
        t3.AnchorPoint = Vector2.new(0.5, 0.5)
        v13 = src.createElement(ItemViewport, t3)
    end

    if v13 then
        t2[v12 + 1] = v13
    end

    local v14 = #t2
    local v15 = v5 and src.createElement(ItemDurabilityBar, {
        ZIndex = 3,
        inventoryItem = InvItem,
        Position = UDim2.fromScale(0.5, 0.9),
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromScale(0.8, 0.07),
        uiStrokeColor = Color3.fromRGB(27, 42, 53)
    })

    if v15 then
        t2[v14 + 1] = v15
    end

    return src.createElement("ImageButton", t1, t2)
end

return {
    InventoryTile = InventoryTile
}
