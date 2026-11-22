-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "StarCollectorKitController"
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
    BaseKitController.constructor(p1, BedwarsKit.STAR_COLLECTOR)
    p1.Name = "StarCollectorKitController"
end

function self.KnitStart(p2) -- line: 24
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 27
end

function self.onKitLocalDeactivated(_) -- line: 29
end

function self.onKitReplicationActivated(_, _) -- line: 31
end

function self.onKitReplicationDeactivated(_) -- line: 33
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 35
end

function self.onAbilityUsed(_, _, _) -- line: 37
end

KnitClient.CreateController(self.new())

return nil
