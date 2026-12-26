-- https://lua.expert

local ReplicatedStorage = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local t1 = {}

t1.attachRingAura = function(p1, p2) -- line: 7
    -- upvalues: ReplicatedStorage (copy)
    local customRingEffect

    if p2 ~= nil then
        customRingEffect = p2.customRingEffect

        if customRingEffect ~= nil then
            customRingEffect = customRingEffect:Clone()
        end
    else
        customRingEffect = p2
    end

    if customRingEffect == nil then
        customRingEffect = ReplicatedStorage.Assets.Effects.RingAura:Clone()
    end

    if if p2 == nil then p2 else p2.disablePulse then
        customRingEffect.Center.PulseEmitter.Enabled = false
    end

    local v1 = if p2 == nil then p2 else p2.size

    if v1 ~= 0 and v1 == v1 and v1 then
        customRingEffect.Size = Vector3.new(p2.size, 0.001, p2.size)
    end

    if if p2 == nil then p2 else p2.color then
        customRingEffect.SurfaceGui.RingAura.ImageColor3 = p2.color
        customRingEffect.Center.PulseEmitter.Color = ColorSequence.new(p2.color)
    end

    customRingEffect:PivotTo(if if p2 == nil then p2 else p2.positionOverride then CFrame.new(p2.positionOverride) else p1:GetPivot() - Vector3.new(0, p1.Size.Y, 0))
    customRingEffect.WeldConstraint.Part1 = p1
    customRingEffect.Parent = p1

    return customRingEffect
end

return {
    CommonEffectsUtil = t1
}
