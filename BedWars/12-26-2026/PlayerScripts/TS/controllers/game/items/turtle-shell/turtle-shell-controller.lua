-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "TurtleShellController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "TurtleShellController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.adjustStats(p3, p4, p5) -- line: 31
    -- upvalues: KnitClient2 (copy)
    local v3 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = p4
    })
    local v4 = KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
        jumpHeightMultiplier = p5
    })

    p3.maid:GiveTask(v3)
    p3.maid:GiveTask(v4)
end

function self.isRelevantItem(_, p7) -- line: 41
    -- upvalues: ItemType (copy)
    return p7.itemType == ItemType.TURTLE_SHELL
end

function self.onEnable(p8) -- line: 44
    p8:adjustStats(0.8, 0.8)
end

function self.onDisable(p9) -- line: 47
    p9.maid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
