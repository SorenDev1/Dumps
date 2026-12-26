-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

RuntimeLib.import(script, script.Parent, "alchemist-flask-controller")

local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "AlchemistKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: BedwarsKit (copy), BedwarsImageId (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.ALCHEMIST, {
        imageIds = { BedwarsImageId.ALCHEMIST_FLASK }
    })
    p1.Name = "AlchemistKitController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 32
end

function self.onKitLocalDeactivated(_) -- line: 34
end

function self.onKitReplicationActivated(_, _) -- line: 36
end

function self.onKitReplicationDeactivated(_) -- line: 38
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 40
end

function self.onAbilityUsed(_, _, _) -- line: 42
end

KnitClient.CreateController(self.new())

return nil
