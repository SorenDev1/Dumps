-- https://lua.expert

local ReplicatedStorage = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local t1 = {}

t1.attachRingAura = function(p1, p2) -- line: 7
    -- upvalues: ReplicatedStorage (copy)
    local clone = ReplicatedStorage.Assets.Effects.RingAura:Clone()

    if if p2 == nil then p2 else p2.disablePulse then
        clone.Center.PulseEmitter.Enabled = false
    end

    local v1 = if p2 == nil then p2 else p2.size

    if v1 ~= 0 and v1 == v1 and v1 then
        clone.Size = Vector3.new(p2.size, 0.001, p2.size)
    end

    if if p2 == nil then p2 else p2.color then
        clone.SurfaceGui.RingAura.ImageColor3 = p2.color
        clone.Center.PulseEmitter.Color = ColorSequence.new(p2.color)
    end

    clone:PivotTo(if if p2 == nil then p2 else p2.positionOverride then CFrame.new(p2.positionOverride) else p1:GetPivot() - Vector3.new(0, p1.Size.Y, 0))
    clone.WeldConstraint.Part1 = p1
    clone.Parent = p1

    return clone
end

return {
    CommonEffectsUtil = t1
}
