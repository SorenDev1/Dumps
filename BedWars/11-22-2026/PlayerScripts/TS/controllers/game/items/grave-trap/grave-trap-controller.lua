-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "GraveTrapController"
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
    p1.Name = "GraveTrapController"
end

function self.KnitStart(p2) -- line: 24
    -- upvalues: CollectionService (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal("grave-trap"):Connect(function(_) -- line: 26
    end)
    CollectionService:GetInstanceRemovedSignal("grave-trap"):Connect(function(_) -- line: 27
    end)
end

KnitClient.CreateController(self.new())

return nil
