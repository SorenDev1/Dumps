-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "lightning-beams", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local t1 = {
    default = Color3.fromRGB(62, 214, 255)
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "LightningController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "LightningController"
    p1.random = Random.new()
end

function self.updateColor(_, p3, p4) -- line: 33
    -- upvalues: t1 (copy)
    local v3 = t1[p4]

    if v3 then
        for _, descendant in p3:GetDescendants() do
            local v4 = descendant:IsA("ParticleEmitter") and descendant:GetAttribute("ColorType")

            if v4 ~= 0 and v4 == v4 and v4 ~= "" and v4 then
                descendant.Color = ColorSequence.new(v3)
            end
        end
    end
end

function self.playDefaultExplosion(p5, p6) -- line: 45
    -- upvalues: src (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy), GameWorldUtil (copy)
    local Value = UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
    local colorType, position, sparkCount = p6.colorType, p6.position, p6.sparkCount
    local clone = ReplicatedStorage.Assets.Effects.DefaultLightningImpact:Clone()

    if colorType ~= "" and colorType then
        p5:updateColor(clone, colorType)
    end

    local Attachment = clone:FindFirstChild("Attachment")

    clone.Position = position
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil)

    if Attachment ~= nil and Attachment:IsA("Attachment") and Enum.SavedQualitySetting.QualityLevel2.Value <= Value and (sparkCount == 0 or sparkCount ~= sparkCount or not sparkCount or sparkCount > 0) then
        local v5, v6

        if sparkCount == 0 then
            v6 = false
        elseif sparkCount == sparkCount and sparkCount then
            v5 = sparkCount
            v6 = true
        else
            v6 = false
        end

        if not v6 then
            v5 = p5.random:NextNumber(5, 7)
        end

        local n1 = 0
        local v7 = false

        while true do
            if v7 then
                n1 += 1
            else
                v7 = true
            end

            if n1 < v5 then
                local v8 = Attachment.WorldPosition + GameWorldUtil.randomUnitVector(Vector3.new(0, 1, 0), 1.5707963267948966) * 20
                local v9 = src.new(Attachment, {
                    WorldPosition = v8,
                    WorldAxis = (Attachment.WorldPosition - v8).Unit
                }, 7)

                v9.Thickness = 1
                v9.MinThicknessMultiplier = 1
                v9.MaxThicknessMultiplier = 1
                v9.AnimationSpeed = 1
                v9.FadeLength = 0.1
                v9.PulseSpeed = p5.random:NextNumber(6, 9)
                v9.Color = ColorSequence.new(Color3.fromRGB(179, 232, 255), Color3.fromRGB(62, 214, 255))
                v9.PulseLength = 0.6
                continue
            end

            break
        end
    end

    task.delay(3, function() -- line: 94
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.playSpearExplosion(p7, p8) -- line: 98
    -- upvalues: src (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy), GameWorldUtil (copy)
    local Value = UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
    local colorType, position, sparkCount = p8.colorType, p8.position, p8.sparkCount
    local clone = ReplicatedStorage.Assets.Effects.SpearLightningImpact:Clone()

    if colorType ~= "" and colorType then
        p7:updateColor(clone, colorType)
    end

    local Attachment = clone:FindFirstChild("Attachment")

    clone.Position = position
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil)

    if Attachment ~= nil and Attachment:IsA("Attachment") and Enum.SavedQualitySetting.QualityLevel2.Value <= Value and (sparkCount == 0 or sparkCount ~= sparkCount or not sparkCount or sparkCount > 0) then
        local v10, v11

        if sparkCount == 0 then
            v11 = false
        elseif sparkCount == sparkCount and sparkCount then
            v10 = sparkCount
            v11 = true
        else
            v11 = false
        end

        if not v11 then
            v10 = p7.random:NextNumber(5, 7)
        end

        local n2 = 0
        local v12 = false

        while true do
            if v12 then
                n2 += 1
            else
                v12 = true
            end

            if n2 < v10 then
                local v13 = Attachment.WorldPosition + GameWorldUtil.randomUnitVector(Vector3.new(0, 1, 0), 2.0943951023931953) * p7.random:NextNumber(3, 7)
                local v14 = src.new(Attachment, {
                    WorldPosition = v13,
                    WorldAxis = (Attachment.WorldPosition - v13).Unit
                }, 7)

                v14.Thickness = 0.25
                v14.MinThicknessMultiplier = 1
                v14.MaxThicknessMultiplier = 1
                v14.AnimationSpeed = 3
                v14.FadeLength = 0.1
                v14.PulseSpeed = p7.random:NextNumber(5, 7)
                v14.Color = ColorSequence.new(Color3.fromRGB(179, 232, 255), Color3.fromRGB(62, 214, 255))
                v14.PulseLength = 0.45
                continue
            end

            break
        end
    end

    task.delay(3, function() -- line: 148
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.KnitStart(p9) -- line: 152
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p9)
end

function self.createLightningStike(p10, p11) -- line: 155
    p10:createExplosion(p11.explosionData)
end

function self.createExplosion(p12, p13) -- line: 159
    if p13.explosionType == "spearExplosion" then
        p12:playSpearExplosion(p13)
    else
        p12:playDefaultExplosion(p13)
    end
end

KnitClient.CreateController(self.new())

return nil
