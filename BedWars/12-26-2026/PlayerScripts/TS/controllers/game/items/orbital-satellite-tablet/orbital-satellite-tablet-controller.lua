-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "OrbitalSatelliteTabletController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "OrbitalSatelliteTabletController"
    p1.tabletMaid = Maid.new()
    p1.inTablet = false
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: ClientSyncEvents (copy), HandKnitController (copy), ItemType (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.ItemConsumed:connect(function(p3) -- line: 30
        -- upvalues: ItemType (copy)
        if p3.itemType == ItemType.ORBITAL_SATELLITE_TABLET then
            return
        end

        return nil
    end)
end

function self.isRelevantItem(_, p5) -- line: 37
    -- upvalues: ItemType (copy)
    return p5.itemType == ItemType.ORBITAL_SATELLITE_TABLET
end

function self.onEnable(_, _, _) -- line: 40
end

function self.onDisable(p9) -- line: 42
    p9.tabletMaid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
