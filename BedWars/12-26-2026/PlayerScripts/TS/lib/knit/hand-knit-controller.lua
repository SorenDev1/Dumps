-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent, "ui", "store").ClientStore
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent, "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "HandKnitController"
    end,
    __index = KnitController
})

self.__index = self

function self.constructor(p1) -- line: 20
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "Controller"
    p1.enabled = false
    p1.enableSession = math.random()
    p1.sessionMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: Players (copy), ClientSyncEvents (copy), ClientStore (copy)
    local function v2(p3, p4) -- line: 28
        -- upvalues: p2 (copy)
        if p3.Inventory.observedInventory.inventory.hand and p2:isRelevantItem(p3.Inventory.observedInventory.inventory.hand) then
            local t3 = {}

            for v3, v4 in p3.Inventory.observedInventory.inventory.hand do
                t3[v3] = v4
            end

            if p2.enabled then
                p2.sessionMaid:DoCleaning()
                p2.enabled = false
                p2.handItem = nil
                p2.enableSession = -1
                p2:onDisable()
            end

            local elapsed = os.clock()

            p2.enableSession = elapsed
            p2.handItem = t3
            p2.enabled = true
            p2:onEnable(t3, function() -- line: 47
                -- upvalues: elapsed (copy), p2 (copy)
                return p2.enableSession == elapsed
            end)

            return nil
        end

        if not (p2.enabled and p4 and p2:isRelevantItem(p4)) then
            return
        end

        p2.sessionMaid:DoCleaning()
        p2.enabled = false
        p2.handItem = nil
        p2.enableSession = -1
        p2:onDisable()
    end

    ClientStore.changed:connect(function(p5, p6) -- line: 61
        -- upvalues: p2 (copy), v2 (copy)
        local hand = p5.Inventory.observedInventory.inventory.hand
        local hand2 = p6.Inventory.observedInventory.inventory.hand
        local handItem = if p2.enabled then p2.handItem else nil

        if handItem and (if hand == nil then hand else hand.tool) ~= handItem.tool then
            v2(p5, handItem)

            return nil
        end

        if hand == hand2 then
            return nil
        end

        local v5 = (if hand == nil then hand else hand.tool) == (if hand2 == nil then hand2 else hand2.tool)
        local v6

        if v5 then
            local v7 = (if hand == nil then hand else hand.itemType) == (if hand2 == nil then hand2 else hand2.itemType)

            v6 = v7 and (if hand == nil then hand else hand.itemSkin) == (if hand2 == nil then hand2 else hand2.itemSkin)
        else
            v6 = v5
        end

        if v6 then
            if p2.enabled and hand then
                local t4 = {}

                for v8, v9 in hand do
                    t4[v8] = v9
                end

                p2.handItem = t4
            end

            return nil
        end

        v2(p5, hand2)
    end)
    ClientSyncEvents.KitEquip:connect(function(p7) -- line: 125
        -- upvalues: p2 (copy), v2 (copy), Players (copy), ClientStore (copy)
        if p7.player == Players.LocalPlayer then
            p2:onDisable()
            v2(ClientStore:getState(), nil)
        end
    end)
    v2(ClientStore:getState(), nil)
end

function self.isInputAttackEquivalent(_, p9) -- line: 133
    -- upvalues: KnitClient (copy)
    local v10 = KnitClient.Controllers.KeybindLoadController:getKeybinds()
    local keyboard

    if v10 ~= nil then
        keyboard = v10.keyboard

        if keyboard ~= nil then
            keyboard = keyboard.controlActions.Attack
        end
    else
        keyboard = v10
    end

    local v11 = keyboard or Enum.UserInputType.MouseButton1

    if v10 ~= nil then
        v10 = v10.gamepad

        if v10 ~= nil then
            v10 = v10.controlActions.Attack
        end
    end

    local v12 = v10 or Enum.KeyCode.ButtonR2

    return p9.UserInputType == v11 or p9.KeyCode == v11 or p9.UserInputType == Enum.UserInputType.Touch or p9.KeyCode == v12
end

function self.setupYield(p10, p11) -- line: 177
    local enableSession = p10.enableSession

    task.spawn(function() -- line: 179
        -- upvalues: p10 (copy), p11 (copy), enableSession (copy)
        local v13 = p11()

        if p10.enableSession == enableSession then
            p10.sessionMaid:GiveTask(function() -- line: 182
                -- upvalues: v13 (copy)
                task.spawn(function() -- line: 183
                    -- upvalues: v13 (copy)
                    v13()
                end)
            end)
        else
            v13()
        end
    end)
end

function self.setupDestroyableYield(p12, p13) -- line: 192
    -- upvalues: Maid (copy)
    local enableSession = p12.enableSession

    local function safelyCleanup(p14) -- line: 194
        -- upvalues: Maid (copy)
        task.spawn(function() -- line: 195
            -- upvalues: p14 (copy), Maid (copy)
            local v14 = Maid.new()

            v14:GiveTask(p14)
            v14:DoCleaning()
        end)
    end

    task.spawn(function() -- line: 201
        -- upvalues: p12 (copy), p13 (copy), enableSession (copy), Maid (copy)
        local v15 = p13()

        if p12.enableSession == enableSession then
            p12.sessionMaid:GiveTask(function() -- line: 204
                -- upvalues: v15 (copy), Maid (copy)
                task.spawn(function() -- line: 195
                    -- upvalues: v15 (copy), Maid (copy)
                    local v16 = Maid.new()

                    v16:GiveTask(v15)
                    v16:DoCleaning()
                end)
            end)
        else
            task.spawn(function() -- line: 195
                -- upvalues: v15 (copy), Maid (copy)
                local v17 = Maid.new()

                v17:GiveTask(v15)
                v17:DoCleaning()
            end)
        end
    end)
end

function self.onHandItemModel(p15, p16, p17) -- line: 212
    -- upvalues: Players (copy), SharedSyncEvents (copy)
    p15.sessionMaid:GiveTask(SharedSyncEvents.HandItemRendered:connect(function(p18) -- line: 213
        -- upvalues: p16 (copy), p17 (copy), Players (copy)
        if p18.entity ~= Players.LocalPlayer.Character or p18.itemType ~= p16.itemType then
            return nil
        end

        p17(p18.tool)
    end))

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild(p16.itemType)
    end

    if (if Character == nil then Character else Character:IsA("Accessory")) and Character:GetAttribute("InvItem") == true then
        p17(Character)
    end
end

function self.isEnabled(p19) -- line: 237
    return p19.enabled
end

function self.getHandItem(p20) -- line: 240
    return p20.handItem
end

return {
    HandKnitController = self
}
