-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "OwlKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 20
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.OWL)
    p1.Name = "OwlKitController"
end

function self.KnitStart(p2) -- line: 24
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, p4) -- line: 27
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.OwlProjectileController:displayDamageInfo(p4)
end

function self.onKitLocalDeactivated(_) -- line: 30
end

function self.onKitReplicationActivated(_, _) -- line: 32
end

function self.onKitReplicationDeactivated(_) -- line: 34
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 36
end

function self.onAbilityUsed(_, _, _) -- line: 38
end

KnitClient.CreateController(self.new())

return nil
