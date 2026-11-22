-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local OilBar = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "game", "items", "oil-blob", "ui", "oil-bar").OilBar
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "OilManKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.OIL_MAN)
    p1.Name = "OilManKitController"
    p1.oilBarMaid = Maid.new()
end

function self.onKitLocalActivated(p2, _) -- line: 29
    -- upvalues: Flamework (copy), src (copy), OilBar (copy)
    p2.oilBarMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createFragment({
        OilBar = src.createElement(OilBar)
    })))
end

function self.onKitLocalDeactivated(p4) -- line: 34
    p4.oilBarMaid:DoCleaning()
end

function self.onKitReplicationActivated(_, _) -- line: 37
end

function self.onKitReplicationDeactivated(_) -- line: 39
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 41
end

function self.onAbilityUsed(_, _, _) -- line: 43
end

function self.KnitStart(p14) -- line: 45
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p14)
end

KnitClient.CreateController(self.new())

return nil
