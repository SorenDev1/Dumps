-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "HeldItemAnimationController"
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
    p1.Name = "HeldItemAnimationController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: HandKnitController (copy)
    HandKnitController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 31
    -- upvalues: getItemMeta (copy)
    local thirdPerson = getItemMeta(p4.itemType).thirdPerson

    if thirdPerson ~= nil then
        thirdPerson = thirdPerson.holdAnimation
    end

    return thirdPerson ~= nil
end

function self.onEnable(p5, p6, _) -- line: 38
    -- upvalues: Players (copy), GameAnimationUtil (copy), getItemMeta (copy)
    local holdAnimation = getItemMeta(p6.itemType).thirdPerson.holdAnimation

    p5:setupYield(function() -- line: 40
        -- upvalues: p5 (copy), holdAnimation (copy), Players (copy), GameAnimationUtil (copy)
        local v3 = GameAnimationUtil:playAnimation(Players.LocalPlayer, holdAnimation)

        p5.maid:GiveTask(function() -- line: 42
            -- upvalues: v3 (copy)
            if v3 ~= nil then
                v3:Stop()
            end
        end)

        return function() -- line: 48
            -- upvalues: v3 (copy)
            if v3 ~= nil then
                v3:Stop()
            end
        end
    end)
end

function self.onDisable(p8) -- line: 56
    p8.maid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
