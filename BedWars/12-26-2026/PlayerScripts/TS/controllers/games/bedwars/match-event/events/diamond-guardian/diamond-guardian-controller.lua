-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local DiamondGuardianClient = RuntimeLib.import(script, script.Parent, "diamond-guardian-client").DiamondGuardianClient
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "DiamondGuardianController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DiamondGuardianController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: WatchCollectionTag (copy), KnitController (copy), StatefulEntityTag (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag(StatefulEntityTag.DIAMOND_GUARDIAN, function(p3) -- line: 31
        -- upvalues: p2 (copy)
        p2:spawnGuardian(p3)
    end)
end

function self.spawnGuardian(_, p5) -- line: 35
    -- upvalues: StatefulEntityUtil (copy), DiamondGuardianClient (copy)
    local v3 = StatefulEntityUtil:getGameEntityCFrame(p5)
    local EntityUUID = p5:GetAttribute("EntityUUID")

    DiamondGuardianClient.new(v3, EntityUUID, p5)
end

KnitClient.CreateController(self.new())

return nil
