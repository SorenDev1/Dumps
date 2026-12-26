-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local YetiBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "yeti", "yeti-balance").YetiBalance
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local preloadGlacialRoarEffects = RuntimeLib.import(script, script.Parent, "glacial-roar-effects").preloadGlacialRoarEffects
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "YetiController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: BedwarsKit (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.YETI, {
        sounds = {
            GameSound.BREAK_FROZEN_BLOCK,
            GameSound.FROST_SHIELD_SUMMON,
            GameSound.SNOW_FOOTSTEP_1,
            GameSound.FROST_ARMOR_CD_OFF,
            GameSound.SNOWBALL_HIT
        }
    })
    p1.Name = "YetiController"
end

function self.onKitLocalActivated(p2, p3) -- line: 41
    -- upvalues: AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ClientSyncEvents (copy), EntityUtil (copy), YetiBalance (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    local v3 = Maid.new()

    local function v4() -- line: 43
        -- upvalues: v3 (copy), KnitClient (copy), Players (copy), EntityUtil (copy), YetiBalance (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        v3:DoCleaning()

        local v5 = EntityUtil:getEntity(Players.LocalPlayer)

        if v5 ~= nil then
            v5 = v5:getInstance()
        end

        if not (v5 and StatusEffectUtil:isActive(v5, StatusEffectType.YETI_ENRAGE)) then
            return nil
        end

        v3:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = YetiBalance.ENRAGE_MOVE_SPEED_MULTIPLIER
        }))
    end

    p3:GiveTask(v3)
    p3:GiveTask(ClientSyncEvents.StatusEffectAdded:connect(function(p4) -- line: 58
        -- upvalues: v4 (copy), Players (copy), StatusEffectType (copy)
        if p4.statusEffect == StatusEffectType.YETI_ENRAGE and p4.entityInstance == Players.LocalPlayer.Character then
            v4()
        end
    end))
    p3:GiveTask(ClientSyncEvents.StatusEffectRemoved:connect(function(p5) -- line: 63
        -- upvalues: v3 (copy), Players (copy), StatusEffectType (copy)
        if p5.statusEffect == StatusEffectType.YETI_ENRAGE and p5.entityInstance == Players.LocalPlayer.Character then
            v3:DoCleaning()
        end
    end))
    p3:GiveTask(Players.LocalPlayer.CharacterRemoving:Connect(function() -- line: 68
        -- upvalues: v3 (copy)
        return v3:DoCleaning()
    end))
    v4()
    p3:GiveTask(ClientSyncEvents.StatusEffectChanged:connect(function(p6) -- line: 72
        -- upvalues: AudioManager (copy), Players (copy), YetiBalance (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if p6.statusEffect == StatusEffectType.YETI_PRIMAL_STRENGTH and p6.entityInstance == Players.LocalPlayer.Character and StatusEffectUtil:getStacks(p6.entityInstance, p6.statusEffect) == YetiBalance.PRIMAL_STRENGTH_STACKS then
            AudioManager:playAudio(GameSound.FROST_ARMOR_CD_OFF, {
                volumeMultiplier = 0.7
            })
        end
    end))
    p3:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal(YetiBalance.DEN_CAN_DISMISS_ATTRIBUTE):Connect(function() -- line: 79
        -- upvalues: p2 (copy)
        p2:updateDenButton()
    end))
end

function self.onKitLocalDeactivated(_) -- line: 83
end

function self.onKitReplicationActivated(p8, p9) -- line: 85
    -- upvalues: Maid (copy), ClientSyncEvents (copy), StatusEffectType (copy), StatusEffectUtil (copy), preloadGlacialRoarEffects (copy)
    preloadGlacialRoarEffects()

    local t4 = {}

    local function v6(p10) -- line: 89
        -- upvalues: p8 (copy), t4 (copy), Maid (copy)
        if t4[p10] ~= nil then
            return nil
        end

        local v7 = Maid.new()

        t4[p10] = v7
        v7:GiveTask(function() -- line: 97
            -- upvalues: p10 (copy), t4 (copy)
            local v8 = t4[p10] ~= nil

            t4[p10] = nil

            return v8
        end)
        v7:GiveTask(p10.Destroying:Once(function() -- line: 105
            -- upvalues: v7 (copy)
            return v7:DoCleaning()
        end))
        v7:GiveTask(p10.ChildAdded:Connect(function(p11) -- line: 108
            -- upvalues: v7 (copy), p8 (copy)
            if p11.Name == "UpperTorso" then
                p8:attachFrost(p11, v7)
            end
        end))

        local UpperTorso = p10:FindFirstChild("UpperTorso")

        if UpperTorso then
            p8:attachFrost(UpperTorso, v7)
        end
    end

    p9:GiveTask(ClientSyncEvents.StatusEffectAdded:connect(function(p12) -- line: 118
        -- upvalues: v6 (copy), StatusEffectType (copy)
        if p12.statusEffect == StatusEffectType.YETI_ENRAGE then
            v6(p12.entityInstance)
        end
    end))
    p9:GiveTask(ClientSyncEvents.StatusEffectRemoved:connect(function(p13) -- line: 123
        -- upvalues: t4 (copy), StatusEffectType (copy)
        if p13.statusEffect ~= StatusEffectType.YETI_ENRAGE then
            return
        end

        local v9 = t4[p13.entityInstance]

        if v9 ~= nil then
            v9:DoCleaning()
        end
    end))
    p9:GiveTask(function() -- line: 132
        -- upvalues: t4 (copy)
        for _, v10 in t4 do
            v10:DoCleaning()
        end
    end)

    for _, v11 in StatusEffectUtil:getEntityInstances(StatusEffectType.YETI_ENRAGE) do
        v6(v11)
    end
end

function self.onKitReplicationDeactivated(_) -- line: 141
end

function self.onInnateAbilityEnabled(p15, p16, _) -- line: 143
    -- upvalues: AbilityId (copy)
    if p16.abilityId == AbilityId.YETI_SNOW_DEN then
        p15:updateDenButton()
    end
end

function self.onAbilityUsed(_, _, _) -- line: 148
end

function self.attachFrost(_, p22, p23) -- line: 150
    -- upvalues: Players (copy), ReplicatedStorage (copy), EffectUtil (copy)
    local Snow = ReplicatedStorage.Assets.Effects.SnowDebris:FindFirstChild("Snow")
    local v12 = not p22:IsA("BasePart")

    if not v12 then
        v12 = not (if Snow == nil then Snow else Snow:IsA("ParticleEmitter"))
    end

    if v12 then
        return nil
    end

    for _, v13 in { -1, 1 } do
        local Attachment = Instance.new("Attachment")

        Attachment.Name = "YetiEnrageFrost"
        Attachment.Position = Vector3.new(v13 * p22.Size.X / 2, p22.Size.Y / 3, 0)
        Attachment.Parent = p22
        p23:GiveTask(Attachment)

        local clone = Snow:Clone()

        EffectUtil:scaleEffect({
            clone
        }, 0.35)

        if p22.Parent == Players.LocalPlayer.Character then
            clone:SetAttribute("FirstPersonVisible", false)
        end

        if v13 < 0 then
            clone.EmissionDirection = Enum.NormalId.Left
        else
            clone.EmissionDirection = Enum.NormalId.Right
        end

        clone.Rate = 8
        clone.Speed = NumberRange.new(2, 4)
        clone.Lifetime = NumberRange.new(0.25, 0.45)
        clone.Enabled = true
        clone.Parent = Attachment
    end
end

function self.updateDenButton(_) -- line: 182
    -- upvalues: Flamework (copy), Players (copy), AbilityId (copy), YetiBalance (copy)
    local v16 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local v17, v18

    if Players.LocalPlayer:GetAttribute(YetiBalance.DEN_CAN_DISMISS_ATTRIBUTE) == true then
        v18 = AbilityId.YETI_DISMISS_DEN
        v17 = AbilityId.YETI_SNOW_DEN
    else
        v18 = AbilityId.YETI_SNOW_DEN
        v17 = AbilityId.YETI_DISMISS_DEN
    end

    if not v16:getEnabledAbility(v17) then
        return nil
    end

    v16:disableAbility(v17)
    v16:enableAbility(v18, nil)
end

KnitClient.CreateController(self.new())

return nil
