-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AbilityState, AnimationUtil, DeviceUtil = v1.AudioCategory, v1.AbilityState, v1.AnimationUtil, v1.DeviceUtil
local GameQueryUtil, AudioManager, WatchCollectionTag = v1.GameQueryUtil, v1.AudioManager, v1.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "sorcerer-balance")
local SorcererBalance, SorcererTier = ExplosionType.SorcererBalance, ExplosionType.SorcererTier

ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType

local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local SpellChargeComponent = RuntimeLib.import(script, script.Parent, "ui", "spell-charge-progress").SpellChargeComponent
local SorcererKit = RuntimeLib.import(script, script.Parent, "ui", "spell-tracker").SorcererKit
local t1 = {
    ExplosionType.SORCERER_EXPLOSION_1,
    ExplosionType.SORCERER_EXPLOSION_2,
    ExplosionType.SORCERER_EXPLOSION_3
}
local v3 = Color3.fromRGB(89, 149, 182)
local t2 = {
    UPGRADE_1 = GameSound.SORCERER_SPELL_UPGRADES,
    UPGRADE_2 = GameSound.SORCERER_SPELL_UPGRADES,
    UPGRADE_3 = GameSound.SORCERER_SPELL_UPGRADES,
    SHOT = GameSound.SORCERER_PROJECTILE_SHOOT,
    HIT = GameSound.SORCERER_PROJECTILE_HIT,
    CHARGE_LOOP = GameSound.SORCERER_SPELL_CHARGING_LOOP
}
local t3 = {
    UPGRADE_1 = GameSound.SORCERER_ICE_CHARGE_UPGRADE_1,
    UPGRADE_2 = GameSound.SORCERER_ICE_CHARGE_UPGRADE_2,
    UPGRADE_3 = GameSound.SORCERER_ICE_CHARGE_UPGRADE_3,
    SHOT = GameSound.SORCERER_ICE_PROJECTILE_SHOT,
    HIT = GameSound.SORCERER_ICE_PROJECTILE_HIT,
    CHARGE_LOOP = GameSound.SORCERER_ICE_CHARGE_LOOP
}
local v4 = v2.values(SorcererBalance.getSorcererMeta())

v1 = function(p1, p2) -- line: 63
    p1[p2.abilityId] = true

    return p1
end

local t4 = {}
local v6

for i = 1, #v4 do
    v6 = v4[i]

    local _ = i - 1

    t4[v6.abilityId] = true
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 81
        return "SorcererController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 87
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3) -- line: 91
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p3, BedwarsKit.SORCERER)
    p3.Name = "SorcererController"
    p3.spellEffectMaidMap = {}
    p3.kitMaid = Maid.new()
    p3.chargeMaid = Maid.new()
    p3.currentSpellLevel = 1
    p3.progressTierBarMaid = Maid.new()
    p3.spellAbilityMaid = Maid.new()
end

function self.KnitStart(p4) -- line: 101
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p4)
end

function self.onKitLocalActivated(p5, p6) -- line: 104
    -- upvalues: Flamework (copy), AudioCategory (copy), AbilityState (copy), AnimationUtil (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), src2 (copy), default (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), AnimationType (copy), GameAnimationUtil (copy), SorcererBalance (copy), BedwarsKit (copy), default2 (copy), EffectUtil (copy), isUsingKit (copy), SorcererKit (copy), t1 (copy), t2 (copy), t3 (copy)
    local v9 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v9 then
        default.Warn("Timed out waiting for " .. Players.LocalPlayer:GetFullName() .. ".PlayerGui")

        return nil
    end

    local v10 = src2.mount(src2.createElement(SorcererKit), v9)

    p6:GiveTask(function() -- line: 112
        -- upvalues: v10 (copy), src2 (copy)
        src2.unmount(v10)
    end)

    local v11 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local SORCERER_EXPLOSION_TIER_1 = AbilityId.SORCERER_EXPLOSION_TIER_1
    local t7 = {}

    for v12, v13 in AbilityMeta[AbilityId.SORCERER_EXPLOSION_TIER_1].triggerConfig do
        t7[v12] = v13
    end

    t7.getExtraData = function() -- line: 121
    end

    v11:enableAbility(SORCERER_EXPLOSION_TIER_1, t7):andThen(function(p7) -- line: 123
        -- upvalues: p5 (copy), p6 (copy)
        p5.abilityRef = p7
        p5.spellAbilityMaid:GiveTask(p7)
        p6:GiveTask(p5.abilityRef)
    end)
    p5.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.SORCERER_EXPLOSION_TIER_1)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p5.enabledAbility, AbilityState.DISABLED)
    p6:GiveTask(WatchCollectionTag("alchemy_crystal", function(p8) -- line: 131
        -- upvalues: p5 (copy)
        p5:recolorCrystal(p8)
    end))

    for v14, v15 in (CollectionService:GetTagged("alchemy_crystal")) do
        local _ = v14 - 1

        p5:recolorCrystal(v15)
    end

    p6:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("SpellCharges"):Connect(function() -- line: 141
        -- upvalues: p5 (copy), Flamework (copy), AbilityId (copy)
        p5:syncAbilityEnabled()
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.SORCERER_PROJECTILE_CANCEL)
    end))
    p6:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("CrystalsCollected"):Connect(function() -- line: 145
        -- upvalues: p5 (copy), Players (copy), SorcererBalance (copy)
        local CrystalsCollected = Players.LocalPlayer:GetAttribute("CrystalsCollected")

        if CrystalsCollected ~= 0 and CrystalsCollected == CrystalsCollected and CrystalsCollected then
            local v16 = SorcererBalance.getSorcererTier(Players.LocalPlayer)
            local v17 = SorcererBalance.getSorcererTierData(v16)

            if p5.currentSpellLevel ~= v16 then
                p5.currentSpellLevel = v16
                p5.progressTierBarMaid:DoCleaning()

                local enabledAbility = p5.enabledAbility

                if enabledAbility ~= nil then
                    enabledAbility = enabledAbility.abilityId
                end

                if enabledAbility ~= v17.abilityId then
                    p5:syncExplosiveAbility()
                end
            end

            return
        end

        return nil
    end))
    p6:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p9) -- line: 165
        -- upvalues: p5 (copy), Players (copy), BedwarsKit (copy), isUsingKit (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p9.entityInstance)

        if not PlayerFromCharacter or not isUsingKit(PlayerFromCharacter, BedwarsKit.SORCERER) then
            return nil
        end

        p5:endSpellCastEffects(PlayerFromCharacter)

        if PlayerFromCharacter == Players.LocalPlayer then
            p5.chargeMaid:DoCleaning()
        end
    end))
    p6:GiveTask(ClientSyncEvents.ExplosionEffect:connect(function(p10) -- line: 178
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy), t1 (copy), t2 (copy), t3 (copy)
        local explosionType = p10.explosionType

        if table.find(t1, explosionType) == nil then
            return nil
        end

        local v18 = p10.extraData == "sorcererIceExplosion"

        AudioManager:playAudio(if v18 then t3.HIT else t2.HIT, {
            rollOffMaxDistance = 250,
            position = p10.position
        })

        local clone = if v18 then ReplicatedStorage.Assets.Effects.IceSorcererExplosion:Clone() else ReplicatedStorage.Assets.Effects.SorcererExplosion:Clone()

        clone.Parent = Workspace
        clone.CFrame = CFrame.new(p10.position)
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 3
        })
    end))
    p6:GiveTask(default2.Client:Get("PlaySorcererSpellEffects"):Connect(function(p11) -- line: 196
        -- upvalues: p5 (copy)
        p5:playSpellCastEffects(p11.sorcerer)
    end))
    p6:GiveTask(default2.Client:Get("EndSorcererSpellEffects"):Connect(function(p12) -- line: 199
        -- upvalues: p5 (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
        p5:endSpellCastEffects(p12.sorcerer)

        if not p12.projectileFired then
            return nil
        end

        local Character = p12.sorcerer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if Character then
            AudioManager:playAudio(p5:getSounds(p12.sorcerer).SHOT, {
                position = Character,
                category = AudioCategory.EFFECTS
            })
        end

        if p12.sorcerer ~= Players.LocalPlayer then
            return nil
        end

        p5.chargeMaid:DoCleaning()

        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame.LookVector
        end

        local Character2 = Players.LocalPlayer.Character

        if Character2 ~= nil then
            Character2 = Character2:GetPivot()
        end

        if CurrentCamera and Character2 then
            local CharacterPosition, CharacterPosition2 = Character2.Position, Character2.Position
            local v19 = CurrentCamera * 10
            local v20 = CFrame.new(CharacterPosition, CharacterPosition2 + v19)
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character:PivotTo(v20)
            end
        end

        AnimationUtil:playAnimation(p12.sorcerer.Character.Humanoid.Animator, GameAnimationUtil:getAssetId(AnimationType.COMET_VOLLEY_COMET_FIRED), {
            looped = false
        })

        local targetingAnimationTrack = p5.targetingAnimationTrack

        if targetingAnimationTrack ~= nil then
            targetingAnimationTrack:Stop()
        end
    end))
end

function self.onKitLocalDeactivated(_) -- line: 250
end

function self.onKitReplicationActivated(_, _) -- line: 252
end

function self.onKitReplicationDeactivated(_) -- line: 254
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 256
end

function self.onAbilityUsed(p20, _, p22) -- line: 258
    -- upvalues: Flamework (copy), AbilityState (copy), AnimationUtil (copy), KnitClient (copy), src2 (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), AnimationType (copy), GameAnimationUtil (copy), SorcererBalance (copy), SorcererTier (copy), BedwarsKit (copy), default2 (copy), isUsingKit (copy), SpellChargeComponent (copy), t4 (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p22.userCharacter)

    if not PlayerFromCharacter or not isUsingKit(PlayerFromCharacter, BedwarsKit.SORCERER) then
        return nil
    end

    if t4[p22.ability] ~= nil then
        p20:playSpellCastEffects(PlayerFromCharacter)

        if p22.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        p20:createAimLine()

        if p20.abilityRef ~= nil then
            p20.abilityRef.Destroy()
        end

        local v21 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local SORCERER_PROJECTILE_FIRE = AbilityId.SORCERER_PROJECTILE_FIRE
        local t8 = {}

        for v22, v23 in AbilityMeta[AbilityId.SORCERER_PROJECTILE_FIRE].triggerConfig do
            t8[v22] = v23
        end

        t8.getExtraData = function() -- line: 282
            -- upvalues: p20 (copy)
            return {
                direction = p20:getProjectileDirection()
            }
        end

        v21:enableAbility(SORCERER_PROJECTILE_FIRE, t8):andThen(function(p23) -- line: 288
            -- upvalues: p20 (copy)
            p20.abilityRef = p23
            p20.chargeMaid:GiveTask(p23)
        end)

        local chargeMaid = p20.chargeMaid
        local v24 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local SORCERER_PROJECTILE_CANCEL = AbilityId.SORCERER_PROJECTILE_CANCEL
        local t9 = {}

        for v25, v26 in AbilityMeta[AbilityId.SORCERER_PROJECTILE_CANCEL].triggerConfig do
            t9[v25] = v26
        end

        t9.getExtraData = function() -- line: 300
        end

        chargeMaid:GiveTask(v24:enableAbility(SORCERER_PROJECTILE_CANCEL, t9):expect())

        local v27 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.SORCERER_PROJECTILE_FIRE)

        if v27 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v27, AbilityState.DISABLED)
        end

        local ServerTimeNow = Workspace:GetServerTimeNow()
        local secCharge = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).secCharge
        local castTime = ClientSyncEvents.CastTimeModifierCheck:fire(secCharge).castTime
        local connection = RunService.Heartbeat:Connect(function() -- line: 309
            -- upvalues: ServerTimeNow (copy), castTime (copy), Flamework (copy), AbilityState (copy), Workspace (copy), AbilityId (copy)
            if Workspace:GetServerTimeNow() - ServerTimeNow > castTime then
                local v28 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.SORCERER_PROJECTILE_FIRE)

                if v28 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v28, AbilityState.READY)
                end
            end
        end)

        p20.chargeMaid:GiveTask(function() -- line: 318
            -- upvalues: p20 (copy), connection (copy)
            if p20.abilityRef ~= nil then
                p20.abilityRef.Destroy()
            end

            connection:Disconnect()
            p20:syncExplosiveAbility()
        end)
        p20.chargeMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(SpellChargeComponent, {
            maxTier = SorcererBalance.getSorcererTier(Players.LocalPlayer)
        })))
        default2.Client:Get("SorcererSpellChargeStarted"):SendToServer()
        p20.chargeMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = SorcererBalance.SPELL_CHARGE_MOVE_SPEED_MODIFIER
        }))
        KnitClient.Controllers.SwordController:toggleSwordSwing(true)
        KnitClient.Controllers.BlockPlacementController:disableBlockPlacer()

        local v29 = ClientSyncEvents.BeginProjectileTargeting:connect(function(p24) -- line: 334
            p24:setCancelled(true)

            return nil
        end)

        p20.chargeMaid:GiveTask(function() -- line: 338
            -- upvalues: v29 (copy), KnitClient (copy)
            KnitClient.Controllers.SwordController:toggleSwordSwing(false)
            KnitClient.Controllers.BlockPlacementController:enableBlockPlacer()
            v29:Destroy()
        end)
        p20.targetingAnimationTrack = AnimationUtil:playAnimation(PlayerFromCharacter.Character.Humanoid.Animator, GameAnimationUtil:getAssetId(AnimationType.SORCERER_SPELL_CHARGE), {
            looped = true
        })
        p20.targetingAnimationTrack.Priority = Enum.AnimationPriority.Action4
    elseif p22.ability == AbilityId.SORCERER_PROJECTILE_FIRE or p22.ability == AbilityId.SORCERER_PROJECTILE_CANCEL then
        p20:endSpellCastEffects(PlayerFromCharacter)

        if p22.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        p20.chargeMaid:DoCleaning()

        local targetingAnimationTrack = p20.targetingAnimationTrack

        if targetingAnimationTrack ~= nil then
            targetingAnimationTrack:Stop()
        end
    end
end

function self.playSpellCastEffects(p25, p26) -- line: 361
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), Maid (copy), make (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), SorcererBalance (copy), SorcererTier (copy), BedwarsKitSkin (copy)
    local Character = p26.Character

    if not Character then
        return nil
    end

    local Character2 = p26.Character

    if Character2 ~= nil then
        Character2 = Character2:GetPivot().LookVector.Unit
    end

    if not Character2 then
        return nil
    end

    local Character3 = p26.Character

    if Character3 ~= nil then
        Character3 = Character3:GetPivot().Position
    end

    if not Character3 then
        return nil
    end

    local v30 = Character2 * 3
    local v31 = CFrame.new(Character3 + v30, Character3 + Character2)
    local clone = if KnitClient2.Controllers.KitController:getKitSkin(Character) == BedwarsKitSkin.SORCERER_ICE_QUEEN then ReplicatedStorage.Assets.Effects.IceSorcererSpellCast:Clone() else ReplicatedStorage.Assets.Effects.SorcererSpellCast:Clone()

    clone.Parent = Workspace
    clone.CFrame = v31
    make("WeldConstraint", {
        Part0 = Character.PrimaryPart,
        Part1 = clone,
        Parent = clone
    })

    local v32 = p25.spellEffectMaidMap[p26] or Maid.new()

    v32:GiveTask(clone)
    p25.spellEffectMaidMap[p26] = v32

    local CHARGE_LOOP = p25:getSounds(p26).CHARGE_LOOP
    local Character4 = p26.Character

    if Character4 ~= nil then
        Character4 = Character4.PrimaryPart
    end

    v32:GiveTask(AudioManager:playAudio(CHARGE_LOOP, {
        parent = Character4,
        position = Character3,
        looped = true,
        category = AudioCategory.EFFECTS
    }))

    local Specs, EnergyPull1, EnergyPull2 = clone.ChargeUpParticles.Specs, clone.ChargeUpParticles.EnergyPull1, clone.ChargeUpParticles.EnergyPull2
    local MagicCircle = clone.MagicCircle1.MagicCircle
    local MagicCircle2 = clone.MagicCircle2.MagicCircle
    local MagicCircle3 = clone.MagicCircle3.MagicCircle

    if p26 == Players.LocalPlayer then
        CollectionService:AddTag(Specs, "FirstPersonHidden")
        CollectionService:AddTag(EnergyPull1, "FirstPersonHidden")
        CollectionService:AddTag(EnergyPull2, "FirstPersonHidden")
        CollectionService:AddTag(MagicCircle, "FirstPersonHidden")
        CollectionService:AddTag(MagicCircle2, "FirstPersonHidden")
        CollectionService:AddTag(MagicCircle3, "FirstPersonHidden")
    end

    local UPGRADE_1 = p25:getSounds(p26).UPGRADE_1
    local Character5 = p26.Character

    if Character5 ~= nil then
        Character5 = Character5.PrimaryPart
    end

    local t11 = {
        parent = Character5,
        position = Character3
    }

    t11.category = AudioCategory.EFFECTS

    local v33 = AudioManager:playAudioPlayer(UPGRADE_1, t11)

    v33:Stop()
    v32:GiveTask(v33)

    local ServerTimeNow = Workspace:GetServerTimeNow()
    local CrystalsCollected = p26:GetAttribute("CrystalsCollected")

    if CrystalsCollected == 0 or CrystalsCollected ~= CrystalsCollected or not CrystalsCollected then
    end

    local v34 = true
    local v35 = false
    local v36 = false
    local n1 = 3.5
    local v37 = SorcererBalance.getSorcererTier(Players.LocalPlayer)
    local v38 = SorcererBalance.getSorcererTierData(v37)
    local castTime = ClientSyncEvents.CastTimeModifierCheck:fire(v38.secCharge).castTime

    if v37 == SorcererTier.TIER_5 then
        v36 = true
        v35 = true
        MagicCircle3.Lifetime = NumberRange.new(120)
        MagicCircle3.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1, 0),
            NumberSequenceKeypoint.new(0.0004166666666666667, 0.1, 0),
            NumberSequenceKeypoint.new(1, 0.1, 0)
        })
    elseif v37 == SorcererTier.TIER_4 or v37 == SorcererTier.TIER_3 then
        v35 = true
        MagicCircle2.Lifetime = NumberRange.new(120)
        MagicCircle2.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1, 0),
            NumberSequenceKeypoint.new(0.0004166666666666667, 0.1, 0),
            NumberSequenceKeypoint.new(1, 0.1, 0)
        })
        n1 = 2.5
    else
        MagicCircle.Lifetime = NumberRange.new(120)
        MagicCircle.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1, 0),
            NumberSequenceKeypoint.new(0.0004166666666666667, 0.1, 0),
            NumberSequenceKeypoint.new(1, 0.1, 0)
        })
        n1 = 1.5
    end

    local v39 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

    v32:GiveTask((RunService.Heartbeat:Connect(function() -- line: 477
        -- upvalues: Specs (copy), EnergyPull1 (copy), EnergyPull2 (copy), MagicCircle (copy), MagicCircle2 (copy), MagicCircle3 (copy), v33 (copy), ServerTimeNow (copy), v34 (ref), v35 (ref), v36 (ref), n1 (ref), castTime (copy), v39 (ref), KnitClient (copy), Workspace (copy)
        local v40 = Workspace:GetServerTimeNow() - ServerTimeNow

        if castTime < v40 and v34 then
            v39 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

            if v39 == 1 then
                MagicCircle:Emit(1)
            end

            v34 = false
            Specs.Rate += 10
            EnergyPull1.Rate += 5
            EnergyPull2.Rate += 5
            v33:Play()
        end

        if castTime < v40 and v35 then
            v39 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

            if v39 == 1 then
                MagicCircle2:Emit(1)
            end

            v35 = false
            Specs.Rate += 20
            EnergyPull1.Rate += 5
            EnergyPull2.Rate += 5
        end

        if castTime < v40 and v36 then
            v39 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

            if v39 == 1 then
                MagicCircle3:Emit(1)
            end

            v36 = false
            Specs.Rate += 20
            EnergyPull1.Rate += 5
            EnergyPull2.Rate += 5
        end

        if n1 < v40 then
            v33:Stop()
        end
    end)))
end

function self.endSpellCastEffects(p27, p28) -- line: 518
    local v41 = p27.spellEffectMaidMap[p28]

    if v41 ~= nil then
        v41:DoCleaning()
    end
end

function self.syncAbilityEnabled(p29) -- line: 527
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy)
    local SpellCharges = Players.LocalPlayer:GetAttribute("SpellCharges")
    local v42, v43

    if SpellCharges == 0 then
        v43 = false
    elseif SpellCharges == SpellCharges and SpellCharges then
        v42 = SpellCharges
        v43 = true
    else
        v43 = false
    end

    if not v43 then
        v42 = 0
    end

    if not p29.enabledAbility then
        return nil
    end

    if v42 == 0 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p29.enabledAbility, AbilityState.DISABLED)
    else
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p29.enabledAbility, AbilityState.READY)
    end
end

function self.syncExplosiveAbility(p30) -- line: 542
    -- upvalues: Flamework (copy), Players (copy), SorcererBalance (copy)
    local v44 = SorcererBalance.getSorcererTier(Players.LocalPlayer)
    local v45 = SorcererBalance.getSorcererTierData(v44)

    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(v45.abilityId) then
        return false
    end

    p30.spellAbilityMaid:DoCleaning()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(v45.abilityId, {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = v45.abilityIcon
        },
        getExtraData = function() -- getExtraData | line: 555
            -- upvalues: p30 (copy)
            return {
                direction = p30:getProjectileDirection()
            }
        end
    }):andThen(function(p31) -- line: 561
        -- upvalues: p30 (copy)
        p30.kitMaid:GiveTask(p31)
        p30.abilityRef = p31
        p30.spellAbilityMaid:GiveTask(p31)
    end)
    p30.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(v45.abilityId)
    p30:syncAbilityEnabled()

    return true
end

function self.getProjectileDirection(_) -- line: 571
    -- upvalues: KnitClient (copy), Workspace (copy)
    local LookVector = Workspace.CurrentCamera.CFrame.LookVector

    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 1 then
        LookVector = Vector3.new(LookVector.X, LookVector.Y + 0.3, LookVector.Z)
    end

    return LookVector
end

function self.createAimLine(p33) -- line: 579
    -- upvalues: DeviceUtil (copy), GameQueryUtil (copy), make (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), SorcererBalance (copy), SorcererTier (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    p33.aimLineOrigin = make("Part", {
        Transparency = 1,
        CanCollide = false,
        Anchored = false,
        Parent = Workspace
    })

    local clone = ReplicatedStorage.Assets.Effects.SorcererHitIndicator:Clone()

    clone.Parent = Workspace
    p33.aimLineEnd = clone
    p33.aimLineOrigin:PivotTo(Players.LocalPlayer.Character:GetPivot())

    local v48 = make("WeldConstraint", {
        Part0 = p33.aimLineOrigin,
        Part1 = Players.LocalPlayer.Character.PrimaryPart,
        Parent = Players.LocalPlayer.Character
    })

    p33.chargeMaid:GiveTask(v48)
    GameQueryUtil:setQueryIgnored(p33.aimLineOrigin, true)
    GameQueryUtil:setQueryIgnored(p33.aimLineEnd, true)

    local v49 = make("Attachment", {
        Parent = p33.aimLineOrigin
    })
    local v50 = make("Attachment", {
        Parent = p33.aimLineEnd
    })
    local v51 = if DeviceUtil.isMobileControls() then 3 else 1
    local v52 = make("Beam", {
        FaceCamera = true,
        Segments = 300,
        Brightness = 1,
        Attachment0 = v49,
        Attachment1 = v50,
        Color = ColorSequence.new(Color3.fromRGB(255, 115, 250)),
        Transparency = NumberSequence.new(0),
        Width0 = v51 * 0.08,
        Width1 = v51 * 0.08,
        Parent = Workspace
    })

    CollectionService:AddTag(v52, "projectile-preview-beam")
    p33.chargeMaid:GiveTask(v52)

    local n2 = 0
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local connection = RunService.Heartbeat:Connect(function() -- line: 629
        -- upvalues: p33 (copy), clone (copy), v51 (copy), v52 (copy), n2 (ref), ServerTimeNow (copy), CollectionService (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), SorcererBalance (copy), SorcererTier (copy)
        local v53 = Workspace:GetServerTimeNow() - ServerTimeNow
        local v54 = SorcererBalance.getSorcererTier(Players.LocalPlayer)
        local v55 = SorcererBalance.getSorcererTierData(v54)

        n2 = v55.projectileVelocity * v55.projectileLifetime

        if v53 < ClientSyncEvents.CastTimeModifierCheck:fire(SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).secCharge).castTime then
            local v56 = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1)

            n2 = v56.projectileVelocity * v56.projectileLifetime
        elseif v53 < ClientSyncEvents.CastTimeModifierCheck:fire(SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).secCharge).castTime and p33.currentSpellLevel > 1 then
            local v57 = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2)

            n2 = v57.projectileVelocity * v57.projectileLifetime
        elseif v53 < ClientSyncEvents.CastTimeModifierCheck:fire(SorcererBalance.getSorcererTierData(SorcererTier.TIER_4).secCharge).castTime and p33.currentSpellLevel > 2 then
            local v58 = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3)

            n2 = v58.projectileVelocity * v58.projectileLifetime
        elseif not (v53 < ClientSyncEvents.CastTimeModifierCheck:fire(SorcererBalance.getSorcererTierData(SorcererTier.TIER_5).secCharge).castTime and p33.currentSpellLevel > 3) then
            if p33.currentSpellLevel > 4 then
                local v59 = SorcererBalance.getSorcererTierData(SorcererTier.TIER_5)

                n2 = v59.projectileVelocity * v59.projectileLifetime
            end
        else
            local v60 = SorcererBalance.getSorcererTierData(SorcererTier.TIER_4)

            n2 = v60.projectileVelocity * v60.projectileLifetime
        end

        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame
        end

        if not CurrentCamera then
            return nil
        end

        local aimLineOrigin = p33.aimLineOrigin

        if aimLineOrigin ~= nil then
            aimLineOrigin = aimLineOrigin.Position
        end

        if not aimLineOrigin or not p33.aimLineEnd then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if not Character then
            return nil
        end

        local v61 = p33:getProjectileDirection()
        local v62 = RaycastParams.new()
        local t15 = {}
        local v63 = #t15
        local DontBlockAbilityRaycast = CollectionService:GetTagged("DontBlockAbilityRaycast")

        table.move(DontBlockAbilityRaycast, 1, #DontBlockAbilityRaycast, v63 + 1, t15)
        v62.FilterDescendantsInstances = t15
        v62.FilterType = Enum.RaycastFilterType.Exclude

        local v64 = Workspace:Raycast(Character + v61 * 5, v61 * n2, v62)

        if v64 then
            local aimLineEnd = p33.aimLineEnd

            if aimLineEnd ~= nil then
                aimLineEnd:PivotTo(CFrame.new(v64.Position))
            end

            v52.Color = ColorSequence.new(Color3.fromRGB(255, 36, 247))
            v52.Width0 = v51 * 0.1
            v52.Width1 = v51 * 0.1
            v52.Transparency = NumberSequence.new(0)
            p33.aimLineEnd.Color = Color3.new(1, 0.03, 0.9)
            p33.aimLineEnd.Transparency = 0
            clone.Attachment.ParticleEmitter.Enabled = true
        else
            local v65 = p33.aimLineOrigin.Position + v61 * n2
            local aimLineEnd = p33.aimLineEnd

            if aimLineEnd ~= nil then
                aimLineEnd:PivotTo(CFrame.new(v65))
            end

            v52.Color = ColorSequence.new(Color3.fromRGB(255, 242, 255))
            v52.Transparency = NumberSequence.new(0.3)
            v52.Width0 = v51 * 0.08
            v52.Width1 = v51 * 0.08
            p33.aimLineEnd.Color = Color3.new(1, 0.95, 1)
            p33.aimLineEnd.Transparency = 0.8
            clone.Attachment.ParticleEmitter.Enabled = false
        end
    end)

    p33.chargeMaid:GiveTask(connection)
end

function self.getSounds(_, p35) -- line: 723
    -- upvalues: KnitClient (copy), BedwarsKitSkin (copy), t2 (copy), t3 (copy)
    if p35.Character and KnitClient.Controllers.KitController:getKitSkin(p35.Character) == BedwarsKitSkin.SORCERER_ICE_QUEEN then
        return t3
    end

    return t2
end

function self.recolorCrystal(_, p37) -- line: 733
    -- upvalues: KnitClient2 (copy), Players (copy), BedwarsKitSkin (copy), BedwarsKit (copy), isUsingKit (copy), v3 (copy)
    if not Players.LocalPlayer.Character or not isUsingKit(Players.LocalPlayer, BedwarsKit.SORCERER) then
        return nil
    end

    if KnitClient2.Controllers.KitController:getKitSkin(Players.LocalPlayer.Character) ~= BedwarsKitSkin.SORCERER_ICE_QUEEN then
        return
    end

    local Descendants = p37:GetDescendants()

    local function v66(p38) -- line: 743
        -- upvalues: v3 (copy)
        if p38:IsA("MeshPart") or p38:IsA("PointLight") then
            p38.Color = v3
        end
    end

    for v67, v68 in Descendants do
        local _ = v67 - 1

        if v68:IsA("MeshPart") or v68:IsA("PointLight") then
            v68.Color = v3
        end
    end
end

KnitClient.CreateController(self.new())

return nil
