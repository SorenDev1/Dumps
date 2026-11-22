-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, ConstantManager, GameQueryUtil = out.ColorUtil, out.ConstantManager, out.GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutQuad = v1.Linear, v1.OutQuad
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, Players, ReplicatedStorage, TweenService = services.Debris, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local network = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network")
local EntityDamageEventZap, EntityHealEventZap = network.EntityDamageEventZap, network.EntityHealEventZap
local CustomDamageIndicators = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "custom-damage-indicators").CustomDamageIndicators
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local HEALTHBAR_SHIELD_COLOR = RuntimeLib.import(script, script.Parent.Parent, "hotbar", "ui", "healthbar", "shield").HEALTHBAR_SHIELD_COLOR
local v2 = ConstantManager.registerConstants(script, {
    velX = 5,
    velY = 9,
    velZ = 5,
    gravityDamage = 0.9,
    gravityHeal = 0.98,
    textSize = 28,
    blowUpCompleteDuration = 0.05,
    blowUpDuration = 0.125,
    blowUpSize = 76,
    anchoredDuration = 0.4,
    strokeThickness = 1.5,
    baseColor = Color3.fromRGB(255, 81, 68)
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 50
        return "DamageIndicatorController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 56
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 60
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DamageIndicatorController"
end

function self.KnitStart(p2) -- line: 64
    -- upvalues: default (copy), GameQueryUtil (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), EntityDamageEventZap (copy), EntityHealEventZap (copy), CustomDamageIndicators (copy), DamageType (copy), BedwarsImageId (copy), EffectUtil (copy)
    task.spawn(function() -- line: 65
        -- upvalues: p2 (copy), default (copy), GameQueryUtil (copy), ReplicatedStorage (copy), Workspace (copy)
        local v5 = ReplicatedStorage:WaitForChild("Assets", 10)

        if v5 ~= nil then
            v5 = v5:WaitForChild("Effects", 3)

            if v5 ~= nil then
                v5 = v5:WaitForChild("HitEffect", 3)
            end
        end

        if not v5 then
            default.Warn("[DamageIndicatorController] HitEffect was not available after waiting for it.")

            return nil
        end

        p2.hitEffectPart = ReplicatedStorage.Assets.Effects.HitEffect:Clone()
        p2.hitEffectPart.Anchored = true
        p2.hitEffectPart.Parent = Workspace
        GameQueryUtil:setQueryIgnored(p2.hitEffectPart, true)
    end)
    EntityDamageEventZap.On(function(p3, p4, p5, _, p7, _, _, p10, p11, _, _, p14, _, p16) -- line: 83
        -- upvalues: p2 (copy), Players (copy), Workspace (copy), CustomDamageIndicators (copy), DamageType (copy), BedwarsImageId (copy), EffectUtil (copy)
        if p3.PrimaryPart then
            local CurrentCamera = Workspace.CurrentCamera and (Workspace.CurrentCamera.CFrame.Position - p3:GetPrimaryPartCFrame().Position).Magnitude >= 60 and p3 ~= Players.LocalPlayer.Character and p7 ~= Players.LocalPlayer.Character

            if CurrentCamera then
                return nil
            end

            if not p14 then
                local v6 = p3:GetPivot().Position + Vector3.new(0, 2.5, 0)
                local v7 = p7 == Players.LocalPlayer.Character
                local v8 = {}

                if p16 ~= 0 and p16 == p16 and p16 then
                    v8 = CustomDamageIndicators[p16]
                end

                if (if p10 == nil then p10 else p10.headshot) and p16 == nil then
                    v8 = {
                        gradientRotation = 45,
                        image = BedwarsImageId.HEADSHOT_ICON,
                        color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 199, 48)),
                            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 140, 84))
                        }),
                        imageColor = Color3.fromRGB(255, 199, 48)
                    }
                end

                local damage = v8.damage

                if damage == nil then
                    damage = p4
                end

                local t4 = {}

                for v9, v10 in v8 do
                    t4[v9] = v10
                end

                t4.damageType = p5
                t4.shieldHit = p11
                t4.infiniteRange = v7
                t4.swingTimeRatio = if p10 == nil then p10 else p10.swingTimeRatio
                p2:spawnDamageIndicator(v6, damage, t4)
            end

            if (p5 == DamageType.SWORD or p5 == DamageType.PROJECTILE) and p2.hitEffectPart then
                p2.hitEffectPart.CFrame = p3.PrimaryPart.CFrame
                EffectUtil:playEffects({
                    p2.hitEffectPart
                }, p3)
            end
        end
    end)
    EntityHealEventZap.On(function(p17, p18, _, p20) -- line: 151
        -- upvalues: p2 (copy)
        if p20 then
            return nil
        end

        if p17.PrimaryPart then
            p2:spawnDamageIndicator(p17:GetPivot().Position + Vector3.new(0, 2.5, 0), p18, {
                heal = true
            })
        end
    end)
end

function self.spawnDamageIndicator(_, p22, p23, p24) -- line: 165
    -- upvalues: RuntimeLib (copy), ColorUtil (copy), Linear (copy), OutQuad (copy), make (copy), Debris (copy), TweenService (copy), Workspace (copy), default2 (copy), DamageType (copy), Theme (copy), HEALTHBAR_SHIELD_COLOR (copy), v2 (copy)
    local v11 = (Workspace.CurrentCamera.CFrame.Position - p22).Magnitude > 200

    v11 = v11 and not (if p24 == nil then p24 else p24.infiniteRange)

    if v11 then
        return nil
    end

    local v12 = math.ceil(p23)
    local v13 = if p24 == nil then p24 else p24.heal

    if v13 == nil then
        v13 = false
    end

    local Part = Instance.new("Part")

    Part.Name = "DamageIndicatorPart"
    Part.Size = Vector3.new(1, 1, 1)
    Part.Transparency = 1
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CFrame = CFrame.new(p22)
    Part.Anchored = true
    task.delay(v2.anchoredDuration, function() -- line: 198
        -- upvalues: Part (copy)
        Part.Anchored = false
    end)

    local BodyForce = Instance.new("BodyForce")
    local v14 = if v12 < 0 then v2.gravityHeal else v2.gravityDamage

    BodyForce.Force = Vector3.new(0, Part:GetMass() * Workspace.Gravity * v14, 0)
    BodyForce.Parent = Part
    Part.Velocity = Vector3.new(math.random(-50, 50) / 100 * v2.velX, 0, math.random(-50, 50) / 100 * v2.velZ)

    local BillboardGui = Instance.new("BillboardGui")
    local v18 = math.min(v12, 100) / 100 * 0.7 + 2.1

    BillboardGui.Size = UDim2.new(v18 * 2.1, 0, v18, 0)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.MaxDistance = (if p24 == nil then p24 else p24.infiniteRange) and 1e999 or 100

    if if p24 == nil then p24 else p24.offset then
        BillboardGui.StudsOffset = p24.offset
    else
        BillboardGui.StudsOffset = BillboardGui.StudsOffset
    end

    local v19 = make("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Parent = BillboardGui
    })
    local v20, v21

    v21 = if p24 ~= nil then p24.image else p24

    local t5, v22

    if v21 ~= "" and v21 then
        t5 = {
            BackgroundTransparency = 1
        }
        v22 = if p24 ~= nil then p24.image else p24
        t5.Image = v22
        t5.ImageColor3 = p24.imageColor
        t5.Position = UDim2.fromScale(0.25, 0.5)
        t5.AnchorPoint = Vector2.new(0, 0.5)
        t5.Size = UDim2.fromScale(0.25, 1)
        t5.Parent = v19

        local v23 = make("ImageLabel", t5)

        v20 = v23
        make("UIAspectRatioConstraint", {
            AspectRatio = 1,
            DominantAxis = Enum.DominantAxis.Width,
            Parent = v23
        })
    end

    local TextLabel = Instance.new("TextLabel")
    local v24 = if p24 == nil then p24 else p24.text

    if v24 == nil then
        v24 = v12
    end

    TextLabel.Text = tostring(v24)
    TextLabel.Size = UDim2.new(0.5, 0, 1, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.BorderSizePixel = 0
    TextLabel.Font = Enum.Font.GothamBlack
    TextLabel.Position = UDim2.fromScale(0.5, 0.5)
    TextLabel.AnchorPoint = Vector2.new(0, 0.5)
    TextLabel.TextSize = 25
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left

    local v25 = if p24 == nil then p24 else p24.color
    local v26 = if not v25 then nil elseif typeof(p24.color) == "Color3" then p24.color else ColorUtil.WHITE
    local v27 = (if p24 == nil then p24 else p24.swingTimeRatioInterpolateColor) and (if p24 == nil then p24 else p24.swingTimeRatio)
    local minColor, maxColor, v28
    local v29 = v26

    if v27 == 0 then
    elseif v27 == v27 and v27 then
        local swingTimeRatioInterpolateColor = p24.swingTimeRatioInterpolateColor

        minColor = swingTimeRatioInterpolateColor.minColor
        maxColor = swingTimeRatioInterpolateColor.maxColor
        v28 = if p24 ~= nil then p24.swingTimeRatio else p24
        v29 = Color3.fromRGB(math.floor(minColor.R * 255 * (1 - v28) + maxColor.R * 255 * v28), math.floor(minColor.G * 255 * (1 - v28) + maxColor.G * 255 * v28), (math.floor(minColor.B * 255 * (1 - v28) + maxColor.B * 255 * v28)))
    end

    TextLabel.TextColor3 = v29 or v2.baseColor

    local v35 = if p24 == nil then p24 else p24.color

    v35 = v35 and typeof(p24.color) == "ColorSequence"

    if v35 then
        make("UIGradient", {
            Color = p24.color,
            Rotation = p24.gradientRotation,
            Parent = TextLabel
        })
    end

    local v36 = make("UIStroke", {
        Parent = TextLabel,
        Thickness = v2.strokeThickness,
        Color = Color3.fromRGB(0, 0, 0)
    })

    Color3.fromRGB(255, 255, 255)

    if v13 then
        TextLabel.Text = "+" .. tostring(v12)
        TextLabel.TextColor3 = Theme.mcGreen
    elseif if p24 == nil then p24 else p24.shieldHit then
        TextLabel.TextColor3 = HEALTHBAR_SHIELD_COLOR
    end

    if (if p24 == nil then p24 else p24.damageType) == DamageType.POISON then
        ColorUtil.hexColor(0)
        TextLabel.TextColor3 = ColorUtil.hexColor(5025629)
    end

    if (if p24 == nil then p24 else p24.damageType) == DamageType.INFECTED_POISON then
        ColorUtil.hexColor(0)
        TextLabel.TextColor3 = ColorUtil.hexColor(5025629)
    end

    TextLabel.Parent = v19
    BillboardGui.Parent = Part
    Part.Parent = Workspace
    task.spawn(function() -- line: 369
        -- upvalues: v19 (copy), TextLabel (copy), Linear (copy), default2 (copy), v2 (copy)
        local TextSize = TextLabel.TextSize
        local TextSize2 = TextSize
        local Size = v19.Size

        local function v37(p25, p26) -- line: 372
            return UDim2.new(p25.X.Scale * p26, p25.X.Offset * p26, p25.Y.Scale * p26, p25.Y.Offset * p26)
        end

        local v38 = v2.blowUpSize / TextSize
        local v39 = default2(v2.blowUpDuration, Linear, function(p27) -- line: 376
            -- upvalues: TextSize2 (ref), Size (ref), v38 (copy), v19 (copy), TextLabel (copy), v2 (copy)
            TextLabel.TextSize = TextSize2 * (1 - p27) + p27 * v2.blowUpSize

            local Size2 = Size
            local v40 = 1 - p27
            local v41 = UDim2.new(Size2.X.Scale * v40, Size2.X.Offset * v40, Size2.Y.Scale * v40, Size2.Y.Offset * v40)
            local v42 = p27 * v38

            v19.Size = v41 + UDim2.new(Size2.X.Scale * v42, Size2.X.Offset * v42, Size2.Y.Scale * v42, Size2.Y.Offset * v42)
        end, 0, 1)

        v39:Play()
        v39:Wait()
        TextSize2 = TextLabel.TextSize
        Size = v19.Size

        local v44 = v2.textSize / TextSize2

        default2(v2.blowUpCompleteDuration, Linear, function(p28) -- line: 387
            -- upvalues: TextSize2 (ref), Size (ref), v44 (copy), v19 (copy), TextLabel (copy), v2 (copy)
            TextLabel.TextSize = TextSize2 * (1 - p28) + p28 * v2.textSize

            local Size2 = Size
            local v45 = 1 - p28
            local v46 = UDim2.new(Size2.X.Scale * v45, Size2.X.Offset * v45, Size2.Y.Scale * v45, Size2.Y.Offset * v45)
            local v47 = p28 * v44

            v19.Size = v46 + UDim2.new(Size2.X.Scale * v47, Size2.X.Offset * v47, Size2.Y.Scale * v47, Size2.Y.Offset * v47)
        end, 0, 1):Play()
    end)

    local v50 = TweenService:Create(v36, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 1
    })

    RuntimeLib.Promise.delay(v2.anchoredDuration + 0.3):andThen(function() -- line: 400
        -- upvalues: v20 (ref), TextLabel (copy), v50 (copy), OutQuad (copy), default2 (copy)
        default2(0.2, OutQuad, function(p29) -- line: 401
            -- upvalues: v20 (ref), TextLabel (copy)
            TextLabel.TextTransparency = p29

            if v20 then
                v20.ImageTransparency = p29
            end
        end, 0, 1)
        v50:Play()
    end)
    Debris:AddItem(Part, 1.5)
end

return {
    DamageIndicatorController = KnitClient.CreateController(self.new())
}
