-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "InventoryViewmodelController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "InventoryViewmodelController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: RuntimeLib (copy), ClientStore (copy)
    ClientStore.changed:connect(function(p3, p4) -- line: 28
        -- upvalues: p2 (copy), RuntimeLib (copy), ClientStore (copy)
        local hand = p3.Inventory.observedInventory.inventory.hand
        local hand2 = p4.Inventory.observedInventory.inventory.hand
        local v3 = (if hand == nil then hand else hand.tool) ~= (if hand2 == nil then hand2 else hand2.tool)
        local v4

        if v3 then
            v4 = v3
        else
            local v5 = (if hand == nil then hand else hand.itemType) ~= (if hand2 == nil then hand2 else hand2.itemType)

            if v5 then
                v4 = v5
            else
                local v6 = if hand == nil then hand else hand.itemSkin

                if hand2 ~= nil then
                    hand2 = hand2.itemSkin
                end

                v4 = v6 ~= hand2
            end
        end

        if v4 then
            RuntimeLib.Promise.defer(function() -- line: 63
                -- upvalues: p2 (copy), ClientStore (copy)
                p2:handleStore(ClientStore:getState())
            end)
        end
    end)
    p2:handleStore(ClientStore:getState())
end

function self.handleStore(_, p6) -- line: 70
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), ItemUtil (copy)
    local hand = p6.Inventory.observedInventory.inventory.hand

    if hand ~= nil then
        hand = hand.itemType
    end

    if hand then
        local hand2 = p6.Inventory.observedInventory.inventory.hand

        if hand2 ~= nil then
            hand2 = hand2.itemSkin
        end

        local v7 = ItemUtil.createItemInstance(hand, 1, hand2)

        KnitClient.Controllers.ViewmodelController:setHeldItem(v7)
    else
        KnitClient.Controllers.ViewmodelController:setHeldItem(nil)
    end

    ClientSyncEvents.FirstPersonItemRendered:fire(hand)
end

return {
    InventoryViewmodelController = KnitClient.CreateController(self.new())
}
