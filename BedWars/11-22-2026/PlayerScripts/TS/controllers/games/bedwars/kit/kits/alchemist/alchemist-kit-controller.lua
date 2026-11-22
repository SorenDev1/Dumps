-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit

RuntimeLib.import(script, script.Parent, "alchemist-flask-controller")

local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "AlchemistKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.ALCHEMIST)
    p1.Name = "AlchemistKitController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 29
end

function self.onKitLocalDeactivated(_) -- line: 31
end

function self.onKitReplicationActivated(_, _) -- line: 33
end

function self.onKitReplicationDeactivated(_) -- line: 35
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 37
end

function self.onAbilityUsed(_, _, _) -- line: 39
end

KnitClient.CreateController(self.new())

return nil
