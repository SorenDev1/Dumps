-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientStatusEffectHandler = RuntimeLib.import(script, script.Parent, "client-status-effect-handler").ClientStatusEffectHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "StickyBootsClientStatusEffectHandler"
    end,
    __index = ClientStatusEffectHandler
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 21
    -- upvalues: Maid (copy), ClientStatusEffectHandler (copy)
    ClientStatusEffectHandler.constructor(p1, ...)
    p1.movementModifier = {
        blockSprint = true
    }
    p1.jumpHeightModifier = {
        jumpHeightMultiplier = 0,
        airJumps = 0
    }
    p1.jumpMaid = Maid.new()
end

function self.onApply(p2, p3, _) -- line: 32
    -- upvalues: KnitClient (copy), Players (copy)
    if not Players.LocalPlayer.Character or p3 ~= Players.LocalPlayer.Character then
        return nil
    end

    p2.jumpMaid:GiveTask(KnitClient.Controllers.JumpHeightController:getJumpModifier():addModifier(p2.jumpHeightModifier))
    p2.jumpMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier(p2.movementModifier))
end

function self.onRemove(p5, p6, _) -- line: 39
    -- upvalues: KnitClient (copy), Players (copy)
    if not Players.LocalPlayer.Character or p6 ~= Players.LocalPlayer.Character then
        return nil
    end

    KnitClient.Controllers.SprintController:getMovementStatusModifier():removeModifier(p5.movementModifier)
    KnitClient.Controllers.JumpHeightController:getJumpModifier():removeModifier(p5.jumpHeightModifier)
    p5.jumpMaid:DoCleaning()
end

return {
    StickyBootsClientStatusEffectHandler = self
}
