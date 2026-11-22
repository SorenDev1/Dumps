-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local ArmorEnchantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type").ArmorEnchantType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local ArmorAugmentController = RuntimeLib.import(script, script.Parent, "armor-augment-controller").ArmorAugmentController
local AUGMENT_UPGRADE_EFFECT_DURATION = RuntimeLib.import(script, script.Parent, "armor-augment-manager-controller").AUGMENT_UPGRADE_EFFECT_DURATION
local t1 = {
    GameSound.ENDURANCE_ROCK_HIT_1,
    GameSound.ENDURANCE_ROCK_HIT_2,
    GameSound.ENDURANCE_ROCK_HIT_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "EnduranceAugmentController"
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
    ArmorAugmentController.constructor(p1, ArmorEnchantType.ENDURANCE, StatusEffectType.ARMOR_ENCHANT_ENDURANCE)
    p1.Name = "EnduranceAugmentController"
    p1.rockEffectMap = {}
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
        p3:setUpRockEffect(p4)
    end)
end

function self.onArmorAugmentProced(_, p6, p7) -- line: 46
    -- upvalues: AudioManager (copy), Players (copy), t1 (copy)
    if p6 ~= Players.LocalPlayer or p6 ~= p7 then
        return nil
    end

    AudioManager:playAudio(t1[math.random(0, #t1 - 1) + 1], {
        volumeMultiplier = 0.5
    })
end

function self.onArmorEnchantRemoved(p8, p9) -- line: 58
    local v4 = p8.rockEffectMap[p9]

    if v4 ~= nil then
        v4:Destroy()
    end
end

function self.setUpRockEffect(p10, p11) -- line: 67
    -- upvalues: make (copy), CollectionService (copy), ReplicatedStorage (copy), EffectUtil (copy)
    local Character = p11.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.EnduranceEnchantRocks:Clone()

    clone.Parent = p11.Character
    clone:PivotTo(p11.Character.PrimaryPart.CFrame)
    p10.rockEffectMap[p11] = clone

    local t5 = {}

    for v5, descendant in (clone:GetDescendants()) do
        local _ = v5 - 1

        if descendant:IsA("ParticleEmitter") then
            table.insert(t5, descendant)
        elseif descendant:IsA("Part") then
            CollectionService:AddTag(descendant, "FirstPersonHidden")
        end
    end

    EffectUtil:playEffects(t5, p11.Character)
    make("WeldConstraint", {
        Part0 = clone,
        Part1 = p11.Character.PrimaryPart,
        Parent = p11.Character
    })
    p10:tweenTransparencyUp(clone)
end

function self.tweenTransparencyUp(_, p13) -- line: 103
    -- upvalues: TweenService (copy)
    local Descendants = p13:GetDescendants()

    local function v6(p14) -- line: 105
        -- upvalues: TweenService (copy)
        if p14:IsA("MeshPart") then
            TweenService:Create(p14, TweenInfo.new(1.2, Enum.EasingStyle.Sine), {
                Transparency = 0
            }):Play()
        end
    end

    for v7, v8 in Descendants do
        v6(v8, v7 - 1, Descendants)
    end
end

KnitClient.CreateController(self.new())

return nil
