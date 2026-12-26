-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockPlacer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "placement", "block-placer").BlockPlacer
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ClientBlockEngine = RuntimeLib.import(script, script.Parent.Parent.Parent, "lib", "block-engine", "client-block-engine").ClientBlockEngine
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local isTrapperTrap = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "trapper", "trapper-util").isTrapperTrap
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "BlockPlacementController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "BlockPlacementController"
    p1.disabled = false
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: Players (copy), ClientSyncEvents (copy), HandKnitController (copy), BedwarsKit (copy), isTrapperTrap (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.KitUnequip:connect(function(p3) -- line: 36
        -- upvalues: p2 (copy), Players (copy), BedwarsKit (copy), isTrapperTrap (copy)
        if p3.player ~= Players.LocalPlayer or p3.kit ~= BedwarsKit.TRAPPER then
            return nil
        end

        local v3 = p2:getHandItem()

        if v3 and isTrapperTrap(v3.itemType) then
            p2:onEnable(v3)
        end
    end)
end

function self.isRelevantItem(p4, p5) -- line: 46
    return p4:getPlacedItemType(p5.itemType) ~= nil
end

function self.onEnable(p6, p7) -- line: 49
    -- upvalues: BlockPlacer (copy), KnitClient (copy), Players (copy), ClientBlockEngine (copy), AnimationType (copy), BedwarsKit (copy), isTrapperTrap (copy)
    if p6.disabled then
        return nil
    end

    p6:onDisable()

    if isTrapperTrap(p7.itemType) and KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.TRAPPER) then
        return nil
    end

    p6.blockPlacer = BlockPlacer.new(ClientBlockEngine, p6:getPlacedItemType(p7.itemType))
    p6.blockPlacer:enable()
    p6.blockPlacer.onPlace:Connect(function() -- line: 59
        -- upvalues: KnitClient (copy), AnimationType (copy)
        KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)
    end)
end

function self.onDisable(p8) -- line: 87
    if p8.blockPlacer then
        p8.blockPlacer:disable()
        p8.blockPlacer = nil
    end
end

function self.getBlockPlacer(p9) -- line: 93
    return p9.blockPlacer
end

function self.getPlacedItemType(_, p11) -- line: 96
    -- upvalues: getItemMeta (copy)
    local v4 = getItemMeta(p11)

    if v4 then
        if v4.block then
            return p11
        end

        if v4.placesBlock then
            return v4.placesBlock.blockType
        end
    end

    return nil
end

function self.disableBlockPlacer(p12) -- line: 108
    p12.disabled = true
    p12:onDisable()
end

function self.enableBlockPlacer(p13) -- line: 112
    -- upvalues: Players (copy), InventoryUtil (copy)
    p13.disabled = false

    local v5 = InventoryUtil.getHandItem(Players.LocalPlayer)

    if v5 and p13:isRelevantItem(v5) then
        p13:onEnable(v5)
    end
end

return {
    BlockPlacementController = KnitClient.CreateController(self.new())
}
