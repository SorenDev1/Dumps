-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, TweenService = services.CollectionService, services.ReplicatedStorage, services.TweenService
local ArmorEnchantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type").ArmorEnchantType
local EnchantBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-util").EnchantBalance
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local ArmorAugmentController = RuntimeLib.import(script, script.Parent, "armor-augment-controller").ArmorAugmentController
local AUGMENT_UPGRADE_EFFECT_DURATION = RuntimeLib.import(script, script.Parent, "armor-augment-manager-controller").AUGMENT_UPGRADE_EFFECT_DURATION
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "FrostAugmentController"
    end,
    __index = ArmorAugmentController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: ArmorEnchantType (copy), StatusEffectType (copy), ArmorAugmentController (copy)
    ArmorAugmentController.constructor(p1, ArmorEnchantType.FROST, StatusEffectType.ARMOR_ENCHANT_FROST)
    p1.Name = "FrostAugmentController"
    p1.iceEffectMap = {}
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: ArmorAugmentController (copy)
    ArmorAugmentController.KnitStart(p2)
end

function self.onArmorAugmentUpgraded(p3, p4) -- line: 40
    -- upvalues: KnitClient (copy), AUGMENT_UPGRADE_EFFECT_DURATION (copy)
    KnitClient.Controllers.ArmorAugmentManagerController:playVoidifyEffect(p4)
    task.delay(AUGMENT_UPGRADE_EFFECT_DURATION, function() -- line: 42
        -- upvalues: p3 (copy), p4 (copy)
        p3:setUpIceEffect(p4)
    end)
end

function self.onArmorAugmentProced(p5, p6, _) -- line: 46
    -- upvalues: AudioManager (copy), GameSound (copy)
    if not p6.Character then
        return nil
    end

    p5:playProcEffect(p6)
    AudioManager:playAudio(GameSound.FROST_ARMOR_ICY_BLAST, {
        position = p6.Character:GetPivot().Position
    })
end

function self.onArmorEnchantRemoved(p8, p9) -- line: 55
    local v3 = p8.iceEffectMap[p9]

    if v3 ~= nil then
        v3:Destroy()
    end
end

function self.playProcEffect(p10, p11) -- line: 64
    -- upvalues: EffectUtil (copy)
    if not p11.Character then
        return nil
    end

    local v4 = p10.iceEffectMap[p11]

    if not v4 then
        p10:setUpIceEffect(p11)
    end

    if v4 ~= nil then
        local Descendants = v4:GetDescendants()

        local function v5(p12) -- line: 77
            return p12:IsA("ParticleEmitter")
        end

        v4 = {}

        local n1 = 0

        for v6, v7 in Descendants do
            local _ = v6 - 1

            if v7:IsA("ParticleEmitter") == true then
                n1 += 1
                v4[n1] = v7
            end
        end
    end

    if v4 then
        EffectUtil:playEffects(v4, p11.Character)
    end

    p10:putIceEffectOnCooldown(p11)
end

function self.setUpIceEffect(p13, p14) -- line: 98
    -- upvalues: make (copy), CollectionService (copy), ReplicatedStorage (copy)
    local Character = p14.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.FrostEnchantIce:Clone()

    clone.Parent = p14.Character
    clone:PivotTo(p14.Character.PrimaryPart.CFrame)
    p13.iceEffectMap[p14] = clone

    local Descendants = clone:GetDescendants()

    local function v8(p15) -- line: 113
        -- upvalues: CollectionService (copy)
        if not p15:IsA("ParticleEmitter") then
            CollectionService:AddTag(p15, "FirstPersonHidden")
        end
    end

    for v9, v10 in Descendants do
        local _ = v9 - 1

        if not v10:IsA("ParticleEmitter") then
            CollectionService:AddTag(v10, "FirstPersonHidden")
        end
    end

    make("WeldConstraint", {
        Part0 = clone,
        Part1 = p14.Character.PrimaryPart,
        Parent = p14.Character
    })
    p13:tweenTransparencyUp(clone)
end

function self.tweenTransparencyUp(_, p17) -- line: 128
    -- upvalues: TweenService (copy)
    local Descendants = p17:GetDescendants()

    local function v11(p18) -- line: 130
        -- upvalues: TweenService (copy)
        if p18:IsA("MeshPart") then
            TweenService:Create(p18, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {
                Transparency = 0
            }):Play()
        elseif p18:IsA("Decal") then
            TweenService:Create(p18, TweenInfo.new(1.2, Enum.EasingStyle.Sine), {
                Transparency = 0
            }):Play()
        end
    end

    for v12, v13 in Descendants do
        v11(v13, v12 - 1, Descendants)
    end
end

function self.putIceEffectOnCooldown(p19, p20) -- line: 145
    -- upvalues: AudioManager (copy), EnchantBalance (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local v14 = p19.iceEffectMap[p20]

    if not v14 then
        return nil
    end

    local Descendants = v14:GetDescendants()

    local function v15(p21) -- line: 153
        if p21:IsA("MeshPart") or p21:IsA("Decal") then
            p21.Transparency = 1
        end
    end

    for v16, v17 in Descendants do
        local _ = v16 - 1

        if v17:IsA("MeshPart") or v17:IsA("Decal") then
            v17.Transparency = 1
        end
    end

    task.delay(EnchantBalance.FROST_COOLDOWN, function() -- line: 161
        -- upvalues: p19 (copy), p20 (copy), AudioManager (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if not p20.Character then
            return nil
        end

        if StatusEffectUtil:getActive(p20.Character, StatusEffectType.ARMOR_ENCHANT_FROST) then
            p19:takeIceEffectOffCooldown(p20)
            AudioManager:playAudio(GameSound.FROST_ARMOR_CD_OFF, {
                position = p20.Character:GetPivot().Position
            })
        end
    end)
end

function self.takeIceEffectOffCooldown(p22, p23) -- line: 174
    local v18 = p22.iceEffectMap[p23]

    if not v18 then
        p22:setUpIceEffect(p23)

        return nil
    end

    p22:tweenTransparencyUp(v18)
end

KnitClient.CreateController(self.new())

return nil
