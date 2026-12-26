-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent, "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "ScarabController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ScarabController"
    p1.count = 0
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: WatchCollectionTag (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("Scarab", function(p3) -- line: 29
        -- upvalues: p2 (copy)
        p2:createEntityHealthbar(p3)
    end)
end

function self.createEntityHealthbar(p4, p5, p6) -- line: 33
    -- upvalues: Flamework (copy), StatefulEntityHpBarBillboard (copy)
    local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
    local t4 = {
        app = StatefulEntityHpBarBillboard
    }
    local count = p4.count

    p4.count += 1
    t4.appId = "StatefulEntityHpBarBillboard_Scarab" .. tostring(count)
    v3:openApp(t4, {
        hpBarOffset = Vector3.new(0, 2, 0),
        gameEntity = p5,
        serverInstance = p5,
        barColor = p6
    }, nil, p5)
end

KnitClient.CreateController(self.new())

return nil
