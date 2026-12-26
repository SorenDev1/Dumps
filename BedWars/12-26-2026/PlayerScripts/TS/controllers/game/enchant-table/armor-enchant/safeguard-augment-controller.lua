-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ArmorEnchantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-type").ArmorEnchantType
local EnchantBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "enchant-util").EnchantBalance
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local ArmorAugmentController = RuntimeLib.import(script, script.Parent, "armor-augment-controller").ArmorAugmentController
local AUGMENT_UPGRADE_EFFECT_DURATION = RuntimeLib.import(script, script.Parent, "armor-augment-manager-controller").AUGMENT_UPGRADE_EFFECT_DURATION
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "SafeguardAugmentController"
    end,
    __index = ArmorAugmentController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: ArmorEnchantType (copy), StatusEffectType (copy), ArmorAugmentController (copy)
    ArmorAugmentController.constructor(p1, ArmorEnchantType.SAFEGUARD, StatusEffectType.ARMOR_ENCHANT_SAFEGUARD)
    p1.Name = "SafeguardAugmentController"
    p1.musicEffectMap = {}
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: ArmorAugmentController (copy)
    ArmorAugmentController.KnitStart(p2)
end

function self.onArmorAugmentUpgraded(p3, p4) -- line: 42
    -- upvalues: KnitClient (copy), AUGMENT_UPGRADE_EFFECT_DURATION (copy)
    KnitClient.Controllers.ArmorAugmentManagerController:playVoidifyEffect(p4)
    task.delay(AUGMENT_UPGRADE_EFFECT_DURATION, function() -- line: 44
        -- upvalues: p3 (copy), p4 (copy)
        p3:setUpMusicEffect(p4)
    end)
end

function self.onArmorAugmentProced(p5, p6, _) -- line: 48
    -- upvalues: AudioManager (copy), GameSound (copy)
    if not p6.Character then
        return nil
    end

    p5:playProcEffect(p6)
    AudioManager:playAudio(GameSound.SOUND_BARRIER_PULSE, {
        position = p6.Character:GetPivot().Position
    })
end

function self.onArmorEnchantRemoved(p8, p9) -- line: 57
    local v3 = p8.musicEffectMap[p9]

    if v3 ~= nil then
        v3:Destroy()
    end

    p8.musicEffectMap[p9] = nil
end

function self.playProcEffect(p10, p11) -- line: 69
    -- upvalues: EffectUtil (copy)
    if not p11.Character then
        return nil
    end

    local v4 = p10.musicEffectMap[p11]

    if not v4 then
        p10:setUpMusicEffect(p11)
    end

    if v4 ~= nil then
        local Descendants = v4.Explosion:GetDescendants()

        local function v5(p12) -- line: 82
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

    p10:putMusicEffectOnCooldown(p11)
end

function self.setUpMusicEffect(p13, p14) -- line: 103
    -- upvalues: make (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy)
    local Character = p14.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local clone = ReplicatedStorage.Assets.Effects.SoundBarrierEnchantMusic:Clone()
    local Notes = clone.Notes

    Notes.Anchored = true
    clone.Parent = p14.Character
    clone:PivotTo(p14.Character.PrimaryPart.CFrame)
    p13.musicEffectMap[p14] = clone

    if p14 == Players.LocalPlayer then
        CollectionService:AddTag(Notes.MusicNotes, "FirstPersonHidden")
    end

    make("WeldConstraint", {
        Part0 = clone,
        Part1 = p14.Character.PrimaryPart,
        Parent = p14.Character
    })

    local n2 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p15) -- line: 131
        -- upvalues: p13 (copy), p14 (copy), clone (copy), Notes (copy), n2 (ref), connection (ref), Workspace (copy)
        n2 += p15

        if p13.musicEffectMap[p14] ~= clone then
            connection:Disconnect()

            return nil
        end

        if clone:IsDescendantOf(Workspace) then
            local Position = clone.Position
            local v12 = Position + Vector3.new(math.sin(n2 * 1.3) * 4, 0, math.cos(n2 * 1.3) * 4)
            local v17 = Position + Vector3.new(math.sin((n2 + 0.1) * 1.3) * 4, 0, math.cos((n2 + 0.1) * 1.3) * 4)

            Notes:PivotTo(CFrame.new(v12, v17))

            return
        end

        connection:Disconnect()
        p13:onArmorEnchantRemoved(p14)

        return nil
    end)
end

function self.putMusicEffectOnCooldown(p16, p17) -- line: 152
    -- upvalues: AudioManager (copy), EnchantBalance (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local v18 = p16.musicEffectMap[p17]

    if not v18 then
        return nil
    end

    local Descendants = v18:GetDescendants()

    local function v19(p18) -- line: 160
        if p18:IsA("ParticleEmitter") then
            p18.Enabled = false
        end
    end

    for v20, v21 in Descendants do
        local _ = v20 - 1

        if v21:IsA("ParticleEmitter") then
            v21.Enabled = false
        end
    end

    task.delay(EnchantBalance.SAFEGUARD_COOLDOWN, function() -- line: 168
        -- upvalues: p16 (copy), p17 (copy), AudioManager (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if not p17.Character then
            return nil
        end

        if StatusEffectUtil:getActive(p17.Character, StatusEffectType.ARMOR_ENCHANT_SAFEGUARD) then
            p16:takeMusicEffectOffCooldown(p17)
            AudioManager:playAudio(GameSound.SOUND_BARRIER_CD_OFF, {
                position = p17.Character:GetPivot().Position
            })
        end
    end)
end

function self.takeMusicEffectOffCooldown(p19, p20) -- line: 181
    local v22 = p19.musicEffectMap[p20]

    if not v22 then
        p19:setUpMusicEffect(p20)

        return nil
    end

    local Descendants = v22.Notes:GetDescendants()

    local function v23(p21) -- line: 190
        if p21:IsA("ParticleEmitter") then
            p21.Enabled = true
        end
    end

    for v24, v25 in Descendants do
        local _ = v24 - 1

        if v25:IsA("ParticleEmitter") then
            v25.Enabled = true
        end
    end
end

KnitClient.CreateController(self.new())

return nil
