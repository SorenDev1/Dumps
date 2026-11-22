-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local MathExtras, AudioManager = out.MathExtras, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage = services.CollectionService, services.ReplicatedStorage
local ArmorEnchantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type").ArmorEnchantType
local EnchantBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-util").EnchantBalance
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local ArmorAugmentController = RuntimeLib.import(script, script.Parent, "armor-augment-controller").ArmorAugmentController
local AUGMENT_UPGRADE_EFFECT_DURATION = RuntimeLib.import(script, script.Parent, "armor-augment-manager-controller").AUGMENT_UPGRADE_EFFECT_DURATION
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "AbsorbingAugmentController"
    end,
    __index = ArmorAugmentController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: ArmorEnchantType (copy), StatusEffectType (copy), ArmorAugmentController (copy)
    ArmorAugmentController.constructor(p1, ArmorEnchantType.ABSORPTION, StatusEffectType.ARMOR_ENCHANT_ABSORPTION)
    p1.Name = "AbsorbingAugmentController"
    p1.damageStoredConnectionMap = {}
    p1.bubbleEffectMap = {}
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: ArmorAugmentController (copy)
    ArmorAugmentController.KnitStart(p2)
end

function self.onArmorAugmentUpgraded(p3, p4) -- line: 44
    -- upvalues: MathExtras (copy), KnitClient (copy), EnchantBalance (copy), AUGMENT_UPGRADE_EFFECT_DURATION (copy)
    KnitClient.Controllers.ArmorAugmentManagerController:playVoidifyEffect(p4)
    task.delay(AUGMENT_UPGRADE_EFFECT_DURATION, function() -- line: 46
        -- upvalues: p3 (copy), p4 (copy), MathExtras (copy), EnchantBalance (copy)
        p3:setUpBubbleEffect(p4)

        local connection = p4:GetAttributeChangedSignal("DamageStored"):Connect(function() -- line: 48
            -- upvalues: p3 (copy), p4 (copy), MathExtras (copy), EnchantBalance (copy)
            local v3 = p3.bubbleEffectMap[p4]

            if v3 ~= nil then
                v3 = v3.Bubble
            end

            if not v3 then
                return nil
            end

            v3.Transparency = MathExtras:rangeMap(p4:GetAttribute("DamageStored"), {
                0,
                EnchantBalance.ABSORBING_AMOUNT_MAX
            }, { 0.6, 0.2 })

            local v4 = MathExtras:rangeMap(p4:GetAttribute("DamageStored"), {
                0,
                EnchantBalance.ABSORBING_AMOUNT_MAX
            }, { 3, 6 })

            v3.Size = Vector3.new(v4, v4, v4)
        end)

        p3.damageStoredConnectionMap[p4] = connection
    end)
end

function self.onArmorAugmentProced(p5, p6, _) -- line: 69
    -- upvalues: AudioManager (copy), GameSound (copy)
    if not p6.Character then
        return nil
    end

    AudioManager:playAudio(GameSound.ABSORPTION_BUBBLE_POP, {
        volumeMultiplier = 1.8,
        position = p6.Character:GetPivot().Position
    })
    p5:playEffect(p6)
end

function self.onArmorEnchantRemoved(p8, p9) -- line: 79
    local v5 = p8.damageStoredConnectionMap[p9]

    if v5 ~= nil then
        v5:Disconnect()
    end

    local v6 = p8.bubbleEffectMap[p9]

    if v6 ~= nil then
        v6:Destroy()
    end
end

function self.playEffect(_, p11) -- line: 95
    if p11.Character then
        return
    end

    return nil
end

function self.setUpBubbleEffect(p12, p13) -- line: 100
    -- upvalues: make (copy), CollectionService (copy), ReplicatedStorage (copy)
    local Character = p13.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.AbsorptionEnchantBubble:Clone()

    clone.Parent = p13.Character
    clone:PivotTo(p13.Character.PrimaryPart.CFrame)
    p12.bubbleEffectMap[p13] = clone

    local Descendants = clone:GetDescendants()

    local function v7(p14) -- line: 115
        -- upvalues: CollectionService (copy)
        CollectionService:AddTag(p14, "FirstPersonHidden")
    end

    for v8, v9 in Descendants do
        local _ = v8 - 1

        CollectionService:AddTag(v9, "FirstPersonHidden")
    end

    make("WeldConstraint", {
        Part0 = clone,
        Part1 = p13.Character.PrimaryPart,
        Parent = p13.Character
    })
end

KnitClient.CreateController(self.new())

return nil
