-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ArmorEnchantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type").ArmorEnchantType
local EnchantBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-util").EnchantBalance
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local ArmorAugmentController = RuntimeLib.import(script, script.Parent, "armor-augment-controller").ArmorAugmentController
local AUGMENT_UPGRADE_EFFECT_DURATION = RuntimeLib.import(script, script.Parent, "armor-augment-manager-controller").AUGMENT_UPGRADE_EFFECT_DURATION
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "SwiftAugmentController"
    end,
    __index = ArmorAugmentController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: Maid (copy), ArmorEnchantType (copy), StatusEffectType (copy), ArmorAugmentController (copy)
    ArmorAugmentController.constructor(p1, ArmorEnchantType.SWIFT, StatusEffectType.ARMOR_ENCHANT_SWIFT)
    p1.Name = "SwiftAugmentController"
    p1.swiftMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: default2 (copy), ArmorAugmentController (copy)
    ArmorAugmentController.KnitStart(p2)
    p2.pulseEffect = p2:initPulseEffect()
    p2.trailEffectLeft = p2:initTrailEffect()
    p2.trailEffectRight = p2:initTrailEffect()
    default2.Client:Get("OutOfCombatTaskTriggered"):Connect(function(p3) -- line: 43
        -- upvalues: p2 (copy)
        if p3.taskName ~= "SwiftEnchantSpeedBuff" then
            return nil
        end

        p2:applySpeedBuff(p3.taskPlayer)
    end)
end

function self.onArmorAugmentUpgraded(p4, p5) -- line: 50
    -- upvalues: KnitClient (copy), AUGMENT_UPGRADE_EFFECT_DURATION (copy)
    KnitClient.Controllers.ArmorAugmentManagerController:playVoidifyEffect(p5)
    task.delay(AUGMENT_UPGRADE_EFFECT_DURATION, function() -- line: 52
        -- upvalues: p4 (copy), p5 (copy)
        p4:applySpeedBuff(p5)
    end)
end

function self.onArmorAugmentProced(p6, p7, _) -- line: 56
    p6:removeSpeedBuff(p7)
end

function self.onArmorEnchantRemoved(p9, p10) -- line: 59
    p9:removeSpeedBuff(p10)
end

function self.applySpeedBuff(p11, p12) -- line: 62
    -- upvalues: KnitClient2 (copy), Players (copy), EnchantBalance (copy)
    if p12 ~= Players.LocalPlayer then
        return nil
    end

    local v3 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        moveSpeedMultiplier = 1 + EnchantBalance.SWIFT_SPEED_PERCENT / 100
    })

    p11.swiftMaid:GiveTask(task.spawn(function() -- line: 69
        -- upvalues: p11 (copy)
        p11:addTrailEffects()
        p11:playPulseEffect()
    end))
    p11.swiftMaid:GiveTask(v3)
end

function self.removeSpeedBuff(p13, p14) -- line: 75
    -- upvalues: Players (copy)
    if p14 ~= Players.LocalPlayer then
        return nil
    end

    p13.swiftMaid:DoCleaning()
end

function self.playPulseEffect(p15) -- line: 81
    -- upvalues: AudioManager (copy), Players (copy), GameSound (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:WaitForChild("HumanoidRootPart", 3)
    end

    if not (p15.pulseEffect and Character) then
        return
    end

    p15.pulseEffect.Parent = Character
    p15.pulseEffect.Enabled = true
    p15.pulseEffect:Emit(1)
    AudioManager:playAudio(GameSound.SWIFT_ENCHANT_PULSE_ACTIVATE, {
        volumeMultiplier = 0.6
    })
    task.delay(1, function() -- line: 94
        -- upvalues: p15 (copy)
        if p15.pulseEffect then
            p15.pulseEffect.Enabled = false
            p15.pulseEffect.Parent = nil
        end
    end)
end

function self.addTrailEffects(p16) -- line: 102
    -- upvalues: default (copy), Players (copy)
    local Character = Players.LocalPlayer.Character

    if p16.trailEffectLeft and p16.trailEffectRight and Character then
        local v4 = Character:WaitForChild("RightLowerLeg", 3)
        local v5 = Character:WaitForChild("LeftLowerLeg", 3)

        if not v4 or not v5 then
            return nil
        end

        local v6 = v4:WaitForChild("RightAnkleRigAttachment", 1)

        if not v6 then
            default.Warn("SwiftAugmentController: \"RightAnkleRigAttachment\" did not appear under " .. v4:GetFullName())

            return nil
        end

        local v7 = v4:WaitForChild("RightKneeRigAttachment", 1)

        if not v7 then
            default.Warn("SwiftAugmentController: \"RightKneeRigAttachment\" did not appear under " .. v4:GetFullName())

            return nil
        end

        local v8 = v5:WaitForChild("LeftAnkleRigAttachment", 1)

        if not v8 then
            default.Warn("SwiftAugmentController: \"LeftAnkleRigAttachment\" did not appear under " .. v5:GetFullName())

            return nil
        end

        local v9 = v5:WaitForChild("LeftKneeRigAttachment", 1)

        if not v9 then
            default.Warn("SwiftAugmentController: \"LeftKneeRigAttachment\" did not appear under " .. v5:GetFullName())

            return nil
        end

        for v10, v11 in {
                p16.trailEffectLeft,
                p16.trailEffectRight
            } do
            local v12 = v10 - 1

            if v12 == 0 then
                v11.Attachment0 = v8
            else
                v11.Attachment0 = v6
            end

            if v12 == 0 then
                v11.Attachment1 = v9
            else
                v11.Attachment1 = v7
            end

            if v12 == 0 then
                v11.Parent = v5
            else
                v11.Parent = v4
            end

            v11.Enabled = true
        end

        p16.swiftMaid:GiveTask(function() -- line: 140
            -- upvalues: p16 (copy)
            if not (p16.trailEffectLeft and p16.trailEffectRight) then
                return
            end

            p16.trailEffectLeft.Enabled = false
            p16.trailEffectLeft.Parent = nil
            p16.trailEffectRight.Enabled = false
            p16.trailEffectRight.Parent = nil
        end)
    end
end

function self.initPulseEffect(_) -- line: 150
    -- upvalues: make (copy), images (copy)
    local v13 = make("ParticleEmitter", {
        LightEmission = 1,
        Acceleration = Vector3.new(0, 4, 0),
        Drag = 3.5,
        Rate = 1,
        TimeScale = 1,
        ZOffset = 0.11,
        Color = ColorSequence.new(Color3.fromRGB(188, 231, 249)),
        Orientation = Enum.ParticleOrientation.FacingCamera,
        Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0, 0),
            NumberSequenceKeypoint.new(0.265, 6.5, 0.383),
            NumberSequenceKeypoint.new(1, 9, 0)
        }),
        Transparency = NumberSequence.new(0.412, 1),
        EmissionDirection = Enum.NormalId.Top,
        Lifetime = NumberRange.new(0.35, 0.55),
        Texture = images.effects.particles.spark_particle_texture
    })

    v13:SetAttribute("FirstPersonVisible", false)

    return v13
end

function self.initTrailEffect(_) -- line: 169
    -- upvalues: make (copy), images (copy)
    return make("Trail", {
        LightEmission = 0.25,
        Lifetime = 0.5,
        MaxLength = 75,
        Transparency = NumberSequence.new(0, 0.35),
        Color = ColorSequence.new(Color3.fromRGB(61, 166, 232)),
        Texture = images.effects.beams.swift_augment_beam_texture
    })
end

KnitClient.CreateController(self.new())

return nil
