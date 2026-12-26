-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local WaterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "water-gun", "water-gun-util").WaterType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "water-guns", "water-gun-util")
local WATER_ATTRIBUTE, WATER_GUN_COST = v1.WATER_ATTRIBUTE, v1.WATER_GUN_COST
local WaterBar = RuntimeLib.import(script, script.Parent, "ui", "water-bar").WaterBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "AquaGunController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: Maid (copy), HandKnitController (copy), WaterType (copy)
    HandKnitController.constructor(p1)
    p1.maid = Maid.new()
    p1.Name = "AquaGunController"
    p1.waterType = WaterType.DEFAULT
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: Players (copy), ClientSyncEvents (copy), HandKnitController (copy), WaterType (copy), ItemType (copy), WATER_ATTRIBUTE (copy), WATER_GUN_COST (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.BeginProjectileTargeting:connect(function(p3) -- line: 38
        -- upvalues: Players (copy), ItemType (copy), WATER_ATTRIBUTE (copy), WATER_GUN_COST (copy)
        if p3.handItem.itemType ~= ItemType.AQUA_GUN then
            return nil
        end

        local Attribute = Players.LocalPlayer:GetAttribute(WATER_ATTRIBUTE)

        if Attribute == nil then
            Attribute = 0
        end

        if Attribute < WATER_GUN_COST then
            p3:setCancelled(true)
        end
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("WaterType"):Connect(function() -- line: 50
        -- upvalues: p2 (copy), Players (copy), WaterType (copy)
        local WaterType2 = Players.LocalPlayer:GetAttribute("WaterType")

        p2.waterType = if WaterType2 == nil then WaterType.DEFAULT else WaterType2
    end)
    ClientSyncEvents.StartLaunchProjectile:connect(function(p4) -- line: 58
        -- upvalues: p2 (copy)
        if p4.projectileType == "single_water_bullet" then
            p4.projectileType = p2:getBulletType()
        end
    end)
end

function self.isRelevantItem(_, p6) -- line: 64
    -- upvalues: ItemType (copy)
    return p6.itemType == ItemType.AQUA_GUN
end

function self.onEnable(p7, _, _) -- line: 67
    -- upvalues: Flamework (copy), src (copy), WaterBar (copy)
    p7.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createFragment({
        WaterBar = src.createElement(WaterBar)
    })))
end

function self.onDisable(p10) -- line: 72
    p10.maid:DoCleaning()
end

function self.getBulletType(p11) -- line: 75
    -- upvalues: WaterType (copy)
    if p11.waterType == WaterType.FROSTY then
        return "frost_single_water_bullet"
    end

    if p11.waterType == WaterType.SLIME then
        return "slime_single_water_bullet"
    end

    return "single_water_bullet"
end

KnitClient.CreateController(self.new())

return nil
