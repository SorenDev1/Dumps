-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local ArmorEnchantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type").ArmorEnchantType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local ArmorAugmentController = RuntimeLib.import(script, script.Parent, "armor-augment-controller").ArmorAugmentController
local AUGMENT_UPGRADE_EFFECT_DURATION = RuntimeLib.import(script, script.Parent, "armor-augment-manager-controller").AUGMENT_UPGRADE_EFFECT_DURATION
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "BlockingAugmentController"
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
    ArmorAugmentController.constructor(p1, ArmorEnchantType.BLOCKING, StatusEffectType.ARMOR_ENCHANT_BLOCKING)
    p1.Name = "BlockingAugmentController"
    p1.shieldEffectMap = {}
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: AudioManager (copy), default (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy), ArmorAugmentController (copy)
    ArmorAugmentController.KnitStart(p2)
    default.Client:Get("BlockingEnchantOffCooldown"):Connect(function(p3) -- line: 42
        -- upvalues: p2 (copy), AudioManager (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if not p3.player.Character then
            return nil
        end

        if StatusEffectUtil:getActive(p3.player.Character, StatusEffectType.ARMOR_ENCHANT_BLOCKING) then
            p2:takeShieldEffectOffCooldown(p3.player)
            AudioManager:playAudio(GameSound.ARMOR_BLOCK_CD_OFF, {
                position = p3.player.Character:GetPivot().Position
            })
        end
    end)
end

function self.onArmorAugmentUpgraded(p4, p5) -- line: 55
    -- upvalues: KnitClient (copy), AUGMENT_UPGRADE_EFFECT_DURATION (copy)
    KnitClient.Controllers.ArmorAugmentManagerController:playVoidifyEffect(p5)
    task.delay(AUGMENT_UPGRADE_EFFECT_DURATION, function() -- line: 57
        -- upvalues: p4 (copy), p5 (copy)
        p4:setUpShieldEffect(p5)
    end)
end

function self.onArmorAugmentProced(p6, p7, p8) -- line: 61
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy)
    if not p7.Character then
        return nil
    end

    AudioManager:playAudio(GameSound.VOID_SHIELD_BREAK, {
        position = p7.Character:GetPivot().Position
    })
    p6:playProcEffect(p7)

    if p8 ~= Players.LocalPlayer then
        return
    end

    local Character = p7.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if Character then
        KnitClient.Controllers.DamageIndicatorController:spawnDamageIndicator(Character, 1, {
            text = "Blocked",
            color = Color3.fromRGB(255, 107, 245)
        })
    end
end

function self.onArmorEnchantRemoved(p9, p10) -- line: 86
    local v3 = p9.shieldEffectMap[p10]

    if v3 ~= nil then
        v3:Destroy()
    end
end

function self.playProcEffect(p11, p12) -- line: 95
    -- upvalues: scaleModel (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
    if not p12.Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.VoidShieldBreak:Clone()

    clone:PivotTo(p12.Character:GetPivot())
    clone.Parent = Workspace

    local v4 = clone:WaitForChild("Shield", 3)

    if v4 then
        v4.Transparency = 0.4

        local v5 = tick() + 1
        local n1 = 1

        RunService.Heartbeat:Connect(function(p13) -- line: 110
            -- upvalues: p12 (copy), clone (copy), v4 (copy), v5 (copy), n1 (ref), scaleModel (copy)
            if tick() + p13 > v5 then
                v4:Destroy()

                return nil
            end

            if not p12.Character then
                return nil
            end

            clone:PivotTo(p12.Character:GetPivot())
            v4.Transparency += p13 * 2.5
            scaleModel(clone, n1)
            n1 += p13
        end)
        p11:putShieldEffectOnCooldown(p12)

        return
    end

    clone:Destroy()

    return nil
end

function self.setUpShieldEffect(p14, p15) -- line: 125
    -- upvalues: make (copy), CollectionService (copy), ReplicatedStorage (copy)
    local Character = p15.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.BlockingEnchantShields:Clone()

    clone.Parent = p15.Character
    clone:PivotTo(p15.Character.PrimaryPart.CFrame)
    p14.shieldEffectMap[p15] = clone

    local Descendants = clone:GetDescendants()

    local function v6(p16) -- line: 140
        -- upvalues: CollectionService (copy)
        CollectionService:AddTag(p16, "FirstPersonHidden")
    end

    for v7, v8 in Descendants do
        local _ = v7 - 1

        CollectionService:AddTag(v8, "FirstPersonHidden")
    end

    make("WeldConstraint", {
        Part0 = clone,
        Part1 = p15.Character.PrimaryPart,
        Parent = p15.Character
    })
    p14:tweenShieldSizeUp(clone.Shields)
end

function self.tweenShieldSizeUp(_, p18) -- line: 153
    -- upvalues: TweenService (copy)
    TweenService:Create(p18, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
        Size = Vector3.new(6, 2.4, 6)
    }):Play()
end

function self.putShieldEffectOnCooldown(p19, p20) -- line: 158
    -- upvalues: TweenService (copy)
    local v9 = p19.shieldEffectMap[p20]

    if not v9 then
        return nil
    end

    TweenService:Create(v9.Shields, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
        Transparency = 1
    }):Play()
    task.delay(0.4, function() -- line: 169
        -- upvalues: v9 (copy)
        v9.Shields.Size = Vector3.new(2, 1.3, 2)
    end)
end

function self.takeShieldEffectOffCooldown(p21, p22) -- line: 173
    -- upvalues: TweenService (copy)
    local v10 = p21.shieldEffectMap[p22]

    if not v10 then
        p21:setUpShieldEffect(p22)

        return nil
    end

    TweenService:Create(v10.Shields, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
        Transparency = 0.3
    }):Play()
    p21:tweenShieldSizeUp(v10.Shields)
end

KnitClient.CreateController(self.new())

return nil
