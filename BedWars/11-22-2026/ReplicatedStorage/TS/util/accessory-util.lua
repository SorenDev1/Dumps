-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "AccessoryUtil"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 19
end

function self.addAccessory(p2, p3, p4) -- line: 21
    local Humanoid = p3:FindFirstChild("Humanoid")

    if not Humanoid then
        return nil
    end

    local BodyDepthScale = Humanoid:FindFirstChild("BodyDepthScale")
    local v3 = if if BodyDepthScale == nil then BodyDepthScale else BodyDepthScale:IsA("NumberValue") then BodyDepthScale.Value else 1

    Humanoid:AddAccessory(p4)
    p2:scaleAccessory(p4, v3)
end

function self.updateAccessoryScale(p5, p6, p7, p8) -- line: 35
    local Humanoid = p6:FindFirstChild("Humanoid")

    if not Humanoid then
        return nil
    end

    local Head = p6:FindFirstChild("Head")

    if Head then
        local v4 = false

        for _, descendant in p7:GetDescendants() do
            if v4 then
                break
            end

            if descendant:IsA("Weld") or descendant:IsA("WeldConstraint") then
                for _, v5 in {
                        descendant.Part0,
                        descendant.Part1
                    } do
                    if v5 == Head then
                        v4 = true
                        break
                    end
                end
            end
        end
    end

    local v6

    if p8 ~= nil then
        v6 = p8
    else
        local BodyDepthScale = Humanoid:FindFirstChild("BodyDepthScale")

        v6 = if if BodyDepthScale == nil then BodyDepthScale else BodyDepthScale:IsA("NumberValue") then BodyDepthScale.Value else 1
    end

    p5:scaleAccessory(p7, v6)
end

function self.scaleAccessory(_, p10, p11) -- line: 67
    local SizeScale = p10:GetAttribute("SizeScale")

    if SizeScale == nil then
        SizeScale = 1
    end

    if p11 == SizeScale then
        return nil
    end

    p10:SetAttribute("SizeScale", p11)

    local v7 = p11 / SizeScale
    local Handle = p10:FindFirstChild("Handle")

    if not (if Handle == nil then Handle else Handle:IsA("BasePart")) then
        return nil
    end

    for _, descendant in p10:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Position = Handle.Position:Lerp(descendant.Position, v7)
        end
    end

    for _, descendant in p10:GetDescendants() do
        if descendant:IsA("Attachment") then
            descendant.Position *= v7
        end

        if descendant:IsA("BasePart") then
            descendant.Size *= v7
        end
    end
end

function self.setAccessoryTransparency(_, p13, p14) -- line: 100
    local Descendants = p13:GetDescendants()

    local function v8(p15) -- line: 102
        -- upvalues: p14 (copy)
        if p15:IsA("BasePart") or p15:IsA("MeshPart") or p15:IsA("Decal") or p15:IsA("Texture") or p15:IsA("GuiObject") then
            p15.Transparency = p14
        end

        if p15:IsA("ParticleEmitter") then
            p15.Transparency = NumberSequence.new(p14)
        end
    end

    for v9, v10 in Descendants do
        v8(v10, v9 - 1, Descendants)
    end
end

function self.tweenAccessoryTransparency(_, p17, p18, p19, p20) -- line: 114
    -- upvalues: Linear (copy), Maid (copy), default (copy), EffectUtil (copy)
    local v11 = if p20 == nil then Linear else p20
    local v12 = Maid.new()

    for _, descendant in p17:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("MeshPart") or descendant:IsA("Decal") or descendant:IsA("Texture") or descendant:IsA("GuiObject") then
            local Transparency = descendant.Transparency

            if Transparency ~= p18 then
                local v13 = default(p19, v11, function(p21) -- line: 125
                    -- upvalues: p18 (copy), descendant (copy), Transparency (copy)
                    descendant.Transparency = math.lerp(Transparency, p18, p21)
                end, 0, 1)

                v13:Play()
                v12:GiveTask(function() -- line: 129
                    -- upvalues: v13 (copy)
                    if v13.Running then
                        v13:Cancel()
                    end
                end)
            end
        elseif descendant:IsA("ParticleEmitter") then
            EffectUtil:tweenEffectTransparency({
                descendant
            }, p18, p19, v11)
        end
    end

    return v12
end

return {
    AccessoryUtil = self
}
