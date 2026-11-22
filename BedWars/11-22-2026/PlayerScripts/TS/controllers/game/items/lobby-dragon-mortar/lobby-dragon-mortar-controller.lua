-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "LobbyDragonMortarController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 20
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "LobbyDragonMortarController"
end

function self.KnitStart(p2) -- line: 24
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 27
    -- upvalues: ItemType (copy)
    return p4.itemType == ItemType.LOBBY_DRAGON_MORTAR
end

function self.onEnable(_, _) -- line: 30
end

function self.onDisable(_) -- line: 32
end

KnitClient.CreateController(self.new())

return nil
