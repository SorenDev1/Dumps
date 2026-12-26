-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "BedwarsPlayerLocationController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 20
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BedwarsPlayerLocationController"
end

function self.KnitStart(p2) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.getPlayerLocation(_, p4) -- line: 27
    -- upvalues: default (copy)
    return default.Client:WaitFor("RequestPlayerLocation"):andThen(function(p5) -- line: 29
        -- upvalues: p4 (copy)
        return p5:CallServerAsync(p4)
    end)
end

KnitClient.CreateController(self.new())

return nil
