-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Signal = src.KnitClient, src.Signal
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "Thanksgiving2026WinFoodController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 30
    -- upvalues: Signal (copy), KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "Thanksgiving2026WinFoodController"
    p1.winFood = 0
    p1.winFoodChanged = Signal.new()
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("Thanksgiving2026WinFoodProcessed", function(p3) -- line: 39
        -- upvalues: p2 (copy)
        p2.winFood = p3.amount
        p2.winFoodChanged:Fire(p3.amount)
    end)
end

function self.getWinFood(p4) -- line: 44
    return p4.winFood
end

KnitClient.CreateController(self.new())

return nil
