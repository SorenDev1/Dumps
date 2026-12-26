-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local SantaChimneyBar = RuntimeLib.import(script, script.Parent, "santa-chimney-bar-ui").SantaChimneyBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "SantaChimneyBarUiController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SantaChimneyBarUiController"
    p1.chimneyBarUiKey = "SantaChimneyBarUi"
    p1.barMaid = Maid.new()
    p1.barMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.mountChimneyBarUi(p3) -- line: 33
    -- upvalues: Flamework (copy), src (copy), SantaChimneyBar (copy)
    p3.barMaid:DoCleaning()
    p3.barMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createFragment({
        [p3.chimneyBarUiKey] = src.createElement(SantaChimneyBar)
    })))
end

function self.unmountChimneyBarUi(p4) -- line: 39
    p4.barMaid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
