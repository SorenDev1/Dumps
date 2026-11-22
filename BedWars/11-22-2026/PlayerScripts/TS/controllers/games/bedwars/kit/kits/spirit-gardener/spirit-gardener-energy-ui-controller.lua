-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local SpiritGardenerEnergyUi = RuntimeLib.import(script, script.Parent, "spirit-gardener-energy-ui").SpiritGardenerEnergyUi
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "SpiritGardenerEnergyUiController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SpiritGardenerEnergyUiController"
    p1.spiritEnergyUiKey = "LifeForceUI"
    p1.spiritEnergyUiMaid = Maid.new()
    p1.spiritEnergyUiMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 34
    -- upvalues: Players (copy), ClientSyncEvents (copy), KnitController (copy), BedwarsKit (copy), isUsingKit (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.KitUnequip:connect(function() -- line: 36
        -- upvalues: p2 (copy), Players (copy), BedwarsKit (copy), isUsingKit (copy)
        if not isUsingKit(Players.LocalPlayer, BedwarsKit.SPIRIT_GARDENER) then
            p2.spiritEnergyUiMaid:DoCleaning()
        end
    end)
end

function self.mountSpiritEnergyUi(p3) -- line: 42
    -- upvalues: Flamework (copy), src (copy), SpiritGardenerEnergyUi (copy)
    p3.spiritEnergyUiMaid:DoCleaning()
    p3.spiritEnergyUiMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createFragment({
        [p3.spiritEnergyUiKey] = src.createElement(SpiritGardenerEnergyUi)
    })))
end

function self.unmountSpiritEnergyUi(p4) -- line: 48
    p4.spiritEnergyUiMaid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
