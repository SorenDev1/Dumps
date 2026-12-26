-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local EntityDeathEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network").EntityDeathEventZap
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "HotbarSaveController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy), LoggerProvider (copy)
    KnitController.constructor(p1)
    p1.Name = "HotbarInventoryController"
    p1.logger = LoggerProvider.getLogger("HotbarSaveController")
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: Flamework (copy), KnitClient2 (copy), inspect (copy), Players (copy), KnitController (copy), ClientStore (copy), GameType (copy), getQueueMeta (copy), default (copy), EntityDeathEventZap (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("SaveHotBarInventory"):Connect(function() -- line: 44
        -- upvalues: p2 (copy), ClientStore (copy)
        p2.savedHotbar = ClientStore:getState().Inventory.observedInventory.hotbar
    end)
    EntityDeathEventZap.On(function(p3) -- line: 47
        -- upvalues: p2 (copy), KnitClient2 (copy), Players (copy), ClientStore (copy), GameType (copy), getQueueMeta (copy)
        if p3.entityInstance ~= Players.LocalPlayer.Character then
            return
        end

        local MatchController = KnitClient2.Controllers.MatchController

        if MatchController ~= nil then
            MatchController = MatchController:getQueueType()
        end

        if MatchController and getQueueMeta(MatchController).game == GameType.PVP_ARENA then
            return nil
        end

        p2.savedHotbar = ClientStore:getState().Inventory.observedInventory.hotbar
    end)
    default.Client:Get("RestoreHotBarInventory"):Connect(function() -- line: 66
        -- upvalues: p2 (copy), Flamework (copy), inspect (copy), ClientStore (copy)
        if not p2.savedHotbar then
            return nil
        end

        if ClientStore:getState().Inventory.slotSnapshot then
            Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController"):refresh():catch(function(p4) -- line: 71
                -- upvalues: p2 (copy), inspect (copy)
                p2.logger:Error("Failed to refresh restored hotbar: {reason}", inspect(p4))
            end)
        else
            ClientStore:dispatch({
                type = "RestoreHotBar",
                savedHotbar = p2.savedHotbar
            })
        end

        ClientStore:dispatch({
            type = "InventorySelectHotbarSlot",
            slot = 0
        })
    end)
    default.Client:Get("ForceSwapHotbar"):Connect(function(p5) -- line: 86
        -- upvalues: p2 (copy), inspect (copy), ClientStore (copy)
        if not p2.savedHotbar then
            return nil
        end

        if ClientStore:getState().Inventory.slotSnapshot then
            p2:forceSwapHotbarItem(p5.fromSlotItem):catch(function(p6) -- line: 92
                -- upvalues: p2 (copy), inspect (copy)
                p2.logger:Error("Failed to force swap hotbar item: {reason}", inspect(p6))
            end)

            return nil
        end

        local n1 = 0
        local v3 = false

        repeat
            if v3 then
                n1 += 1
            else
                v3 = true
            end
        until not (n1 < #p2.savedHotbar) or not p2.savedHotbar[n1 + 1].item

        local v4 = p2:getItemFromInventory(p5.fromSlotItem, ClientStore:getState().Inventory.observedInventory.inventory.items)

        if not v4 then
            return nil
        end

        ClientStore:dispatch({
            type = "InventoryAddToHotbar",
            item = v4,
            slot = n1
        })
    end)
end

self.forceSwapHotbarItem = RuntimeLib.async(function(p7, p8) -- line: 126
    -- upvalues: RuntimeLib (copy), Flamework (copy), ClientStore (copy)
    local v6 = Flamework.resolveDependency("client/controllers/global/inventory/inventory-dragging-controller@InventoryDraggingController")

    RuntimeLib.await(v6:refresh())

    local slotSnapshot = ClientStore:getState().Inventory.slotSnapshot

    if slotSnapshot ~= nil then
        local slots = slotSnapshot.player.slots

        slotSnapshot = nil

        for v7, v8 in slots do
            local _ = v7 - 1

            if v8.itemType == p8 == true then
                slotSnapshot = v8
                break
            end

            slotSnapshot = nil
        end
    end

    local savedHotbar = p7.savedHotbar

    if savedHotbar ~= nil then
        local function v9(p9) -- line: 150
            return p9.item == nil
        end

        local n2 = -1

        for v10, v11 in savedHotbar do
            local _ = v10 - 1

            if v11.item == nil == true then
                n2 = v10 - 1
                break
            end
        end

        savedHotbar = n2
    end

    if savedHotbar == nil then
        savedHotbar = -1
    end

    if not slotSnapshot or savedHotbar < 0 or slotSnapshot.container == "hotbar" and slotSnapshot.index == savedHotbar then
        return nil
    end

    RuntimeLib.await(v6:transact({
        operation = "swap_hotbar",
        slot = {
            container = slotSnapshot.container,
            index = slotSnapshot.index
        },
        target = {
            container = "hotbar",
            index = savedHotbar
        }
    }))
end)

function self.getItemSlot(_, p11, p12) -- line: 184
    local n3 = 0
    local v12 = false

    while true do
        if v12 then
            n3 += 1
        else
            v12 = true
        end

        if n3 < #p12 then
            local item = p12[n3 + 1].item

            if item ~= nil then
                item = item.itemType
            end

            if item == p11 then
                break
            end

            continue
        end

        return
    end

    return n3
end

function self.getItemFromInventory(_, p14, p15) -- line: 207
    local n4 = 0
    local v13 = false

    while true do
        if v13 then
            n4 += 1
        else
            v13 = true
        end

        if n4 < #p15 then
            if p15[n4 + 1].itemType == p14 then
                break
            end

            continue
        end

        return
    end

    return p15[n4 + 1]
end

KnitClient.CreateController(self.new())

return nil
