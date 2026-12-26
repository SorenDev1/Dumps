-- https://lua.expert

local Maid = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local t1 = {}

function t1.constructor(p1) -- line: 7
    -- upvalues: Maid (copy)
    p1.maid = Maid.new()
end

function t1.apply(p2, p3, p4) -- line: 10
    p2:onApply(p3, p4)
end

function t1.remove(p5, p6, p7) -- line: 13
    p5.maid:DoCleaning()
    p5:onRemove(p6, p7)
end

return {
    ClientStatusEffectHandler = t1
}
