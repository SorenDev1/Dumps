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

    local function v16() -- line: 145
        -- upvalues: p5 (copy), Players (copy), SorcererBalance (copy)
        local CrystalsCollected = Players.LocalPlayer:GetAttribute("CrystalsCollected")

        if CrystalsCollected ~= 0 and CrystalsCollected == CrystalsCollected and CrystalsCollected then
            local v17 = SorcererBalance.getSorcererTier(Players.LocalPlayer)
            local v18 = SorcererBalance.getSorcererTierData(v17)

            if p5.currentSpellLevel ~= v17 then
                p5.currentSpellLevel = v17
                p5.progressTierBarMaid:DoCleaning()

                local enabledAbility = p5.enabledAbility

                if enabledAbility ~= nil then
                    enabledAbility = enabledAbility.abilityId
                end

                if enabledAbility ~= v18.abilityId then
                    p5:syncExplosiveAbility()
                end
            end

            return
        end

        return nil
    end

    p6:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("CrystalsCollected"):Connect(v16))
    v16()
    p6:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p9) -- line: 167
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
    p6:GiveTask(ClientSyncEvents.ExplosionEffect:connect(function(p10) -- line: 180
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy), t1 (copy), t2 (copy), t3 (copy)
        local explosionType = p10.explosionType

        if table.find(t1, explosionType) == nil then
            return nil
        end

        local v19 = p10.extraData == "sorcererIceExplosion"

        AudioManager:playAudio(if v19 then t3.HIT else t2.HIT, {
            rollOffMaxDistance = 250,
            position = p10.position
        })

        local clone = if v19 then ReplicatedStorage.Assets.Effects.IceSorcererExplosion:Clone() else ReplicatedStorage.Assets.Effects.SorcererExplosion:Clone()

        clone.Parent = Workspace
        clone.CFrame = CFrame.new(p10.position)
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 3
        })
    end))
    p6:GiveTask(default2.Client:Get("PlaySorcererSpellEffects"):Connect(function(p11) -- line: 198
        -- upvalues: p5 (copy)
        p5:playSpellCastEffects(p11.sorcerer)
    end))
    p6:GiveTask(default2.Client:Get("EndSorcererSpellEffects"):Connect(function(p12) -- line: 201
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
            local v20 = CurrentCamera * 10
            local v21 = CFrame.new(CharacterPosition, CharacterPosition2 + v20)
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character:PivotTo(v21)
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

function self.onKitLocalDeactivated(_) -- line: 252
end

function self.onKitReplicationActivated(_, _) -- line: 254
end

function self.onKitReplicationDeactivated(_) -- line: 256
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 258
end

function self.onAbilityUsed(p20, _, p22) -- line: 260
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

        local v22 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local SORCERER_PROJECTILE_FIRE = AbilityId.SORCERER_PROJECTILE_FIRE
        local t8 = {}

        for v23, v24 in AbilityMeta[AbilityId.SORCERER_PROJECTILE_FIRE].triggerConfig do
            t8[v23] = v24
        end

        t8.getExtraData = function() -- line: 284
            -- upvalues: p20 (copy)
            return {
                direction = p20:getProjectileDirection()
            }
        end

        v22:enableAbility(SORCERER_PROJECTILE_FIRE, t8):andThen(function(p23) -- line: 290
            -- upvalues: p20 (copy)
            p20.abilityRef = p23
            p20.chargeMaid:GiveTask(p23)
        end)

        local chargeMaid = p20.chargeMaid
        local v25 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local SORCERER_PROJECTILE_CANCEL = AbilityId.SORCERER_PROJECTILE_CANCEL
        local t9 = {}

        for v26, v27 in AbilityMeta[AbilityId.SORCERER_PROJECTILE_CANCEL].triggerConfig do
            t9[v26] = v27
        end

        t9.getExtraData = function() -- line: 302
        end

        chargeMaid:GiveTask(v25:enableAbility(SORCERER_PROJECTILE_CANCEL, t9):expect())

        local v28 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.SORCERER_PROJECTILE_FIRE)

        if v28 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v28, AbilityState.DISABLED)
        end

        local ServerTimeNow = Workspace:GetServerTimeNow()
        local secCharge = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).secCharge
        local castTime = ClientSyncEvents.CastTimeModifierCheck:fire(secCharge).castTime
        local connection = RunService.Heartbeat:Connect(function() -- line: 311
            -- upvalues: ServerTimeNow (copy), castTime (copy), Flamework (copy), AbilityState (copy), Workspace (copy), AbilityId (copy)
            if Workspace:GetServerTimeNow() - ServerTimeNow > castTime then
                local v29 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.SORCERER_PROJECTILE_FIRE)

                if v29 then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v29, AbilityState.READY)
                end
            end
        end)

        p20.chargeMaid:GiveTask(function() -- line: 320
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

        local v30 = ClientSyncEvents.BeginProjectileTargeting:connect(function(p24) -- line: 336
            p24:setCancelled(true)

            return nil
        end)

        p20.chargeMaid:GiveTask(function() -- line: 340
            -- upvalues: v30 (copy), KnitClient (copy)
            KnitClient.Controllers.SwordController:toggleSwordSwing(false)
            KnitClient.Controllers.BlockPlacementController:enableBlockPlacer()
            v30:Destroy()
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

function self.playSpellCastEffects(p25, p26) -- line: 363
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

    local v31 = Character2 * 3
    local v32 = CFrame.new(Character3 + v31, Character3 + Character2)
    local clone = if KnitClient2.Controllers.KitController:getKitSkin(Character) == BedwarsKitSkin.SORCERER_ICE_QUEEN then ReplicatedStorage.Assets.Effects.IceSorcererSpellCast:Clone() else ReplicatedStorage.Assets.Effects.SorcererSpellCast:Clone()

    clone.Parent = Workspace
    clone.CFrame = v32
    make("WeldConstraint", {
        Part0 = Character.PrimaryPart,
        Part1 = clone,
        Parent = clone
    })

    local v33 = p25.spellEffectMaidMap[p26] or Maid.new()

    v33:GiveTask(clone)
    p25.spellEffectMaidMap[p26] = v33

    local CHARGE_LOOP = p25:getSounds(p26).CHARGE_LOOP
    local Character4 = p26.Character

    if Character4 ~= nil then
        Character4 = Character4.PrimaryPart
    end

    v33:GiveTask(AudioManager:playAudio(CHARGE_LOOP, {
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

    local v34 = AudioManager:playAudioPlayer(UPGRADE_1, t11)

    v34:Stop()
    v33:GiveTask(v34)

    local ServerTimeNow = Workspace:GetServerTimeNow()
    local CrystalsCollected = p26:GetAttribute("CrystalsCollected")

    if CrystalsCollected == 0 or CrystalsCollected ~= CrystalsCollected or not CrystalsCollected then
    end

    local v35 = true
    local v36 = false
    local v37 = false
    local n1 = 3.5
    local v38 = SorcererBalance.getSorcererTier(Players.LocalPlayer)
    local v39 = SorcererBalance.getSorcererTierData(v38)
    local castTime = ClientSyncEvents.CastTimeModifierCheck:fire(v39.secCharge).castTime

    if v38 == SorcererTier.TIER_5 then
        v37 = true
        v36 = true
        MagicCircle3.Lifetime = NumberRange.new(120)
        MagicCircle3.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1, 0),
            NumberSequenceKeypoint.new(0.0004166666666666667, 0.1, 0),
            NumberSequenceKeypoint.new(1, 0.1, 0)
        })
    elseif v38 == SorcererTier.TIER_4 or v38 == SorcererTier.TIER_3 then
        v36 = true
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

    local v40 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

    v33:GiveTask((RunService.Heartbeat:Connect(function() -- line: 479
        -- upvalues: Specs (copy), EnergyPull1 (copy), EnergyPull2 (copy), MagicCircle (copy), MagicCircle2 (copy), MagicCircle3 (copy), v34 (copy), ServerTimeNow (copy), v35 (ref), v36 (ref), v37 (ref), n1 (ref), castTime (copy), v40 (ref), KnitClient (copy), Workspace (copy)
        local v41 = Workspace:GetServerTimeNow() - ServerTimeNow

        if castTime < v41 and v35 then
            v40 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

            if v40 == 1 then
                MagicCircle:Emit(1)
            end

            v35 = false
            Specs.Rate += 10
            EnergyPull1.Rate += 5
            EnergyPull2.Rate += 5
            v34:Play()
        end

        if castTime < v41 and v36 then
            v40 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

            if v40 == 1 then
                MagicCircle2:Emit(1)
            end

            v36 = false
            Specs.Rate += 20
            EnergyPull1.Rate += 5
            EnergyPull2.Rate += 5
        end

        if castTime < v41 and v37 then
            v40 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

            if v40 == 1 then
                MagicCircle3:Emit(1)
            end

            v37 = false
            Specs.Rate += 20
            EnergyPull1.Rate += 5
            EnergyPull2.Rate += 5
        end

        if n1 < v41 then
            v34:Stop()
        end
    end)))
end

function self.endSpellCastEffects(p27, p28) -- line: 520
    local v42 = p27.spellEffectMaidMap[p28]

    if v42 ~= nil then
        v42:DoCleaning()
    end
end

function self.syncAbilityEnabled(p29) -- line: 529
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy)
    local SpellCharges = Players.LocalPlayer:GetAttribute("SpellCharges")
    local v43, v44

    if SpellCharges == 0 then
        v44 = false
    elseif SpellCharges == SpellCharges and SpellCharges then
        v43 = SpellCharges
        v44 = true
    else
        v44 = false
    end

    if not v44 then
        v43 = 0
    end

    if not p29.enabledAbility then
        return nil
    end

    if v43 == 0 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p29.enabledAbility, AbilityState.DISABLED)
    else
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(p29.enabledAbility, AbilityState.READY)
    end
end

function self.syncExplosiveAbility(p30) -- line: 544
    -- upvalues: Flamework (copy), Players (copy), SorcererBalance (copy)
    local v45 = SorcererBalance.getSorcererTier(Players.LocalPlayer)
    local v46 = SorcererBalance.getSorcererTierData(v45)

    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(v46.abilityId) then
        return false
    end

    p30.spellAbilityMaid:DoCleaning()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(v46.abilityId, {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = v46.abilityIcon
        },
        getExtraData = function() -- getExtraData | line: 557
            -- upvalues: p30 (copy)
            return {
                direction = p30:getProjectileDirection()
            }
        end
    }):andThen(function(p31) -- line: 563
        -- upvalues: p30 (copy)
        p30.kitMaid:GiveTask(p31)
        p30.abilityRef = p31
        p30.spellAbilityMaid:GiveTask(p31)
    end)
    p30.enabledAbility = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(v46.abilityId)
    p30:syncAbilityEnabled()

    return true
end

function self.getProjectileDirection(_) -- line: 573
    -- upvalues: KnitClient (copy), Workspace (copy)
    local LookVector = Workspace.CurrentCamera.CFrame.LookVector

    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 1 then
        LookVector = Vector3.new(LookVector.X, LookVector.Y + 0.3, LookVector.Z)
    end

    return LookVector
end

function self.createAimLine(p33) -- line: 581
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

    local v49 = make("WeldConstraint", {
        Part0 = p33.aimLineOrigin,
        Part1 = Players.LocalPlayer.Character.PrimaryPart,
        Parent = Players.LocalPlayer.Character
    })

    p33.chargeMaid:GiveTask(v49)
    GameQueryUtil:setQueryIgnored(p33.aimLineOrigin, true)
    GameQueryUtil:setQueryIgnored(p33.aimLineEnd, true)

    local v50 = make("Attachment", {
        Parent = p33.aimLineOrigin
    })
    local v51 = make("Attachment", {
        Parent = p33.aimLineEnd
    })
    local v52 = if DeviceUtil.isMobileControls() then 3 else 1
    local v53 = make("Beam", {
        FaceCamera = true,
        Segments = 300,
        Brightness = 1,
        Attachment0 = v50,
        Attachment1 = v51,
        Color = ColorSequence.new(Color3.fromRGB(255, 115, 250)),
        Transparency = NumberSequence.new(0),
        Width0 = v52 * 0.08,
        Width1 = v52 * 0.08,
        Parent = Workspace
    })

    CollectionService:AddTag(v53, "projectile-preview-beam")
    p33.chargeMaid:GiveTask(v53)

    local n2 = 0
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local connection = RunService.Heartbeat:Connect(function() -- line: 631
        -- upvalues: p33 (copy), clone (copy), v52 (copy), v53 (copy), n2 (ref), ServerTimeNow (copy), CollectionService (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), SorcererBalance (copy), SorcererTier (copy)
        local v54 = Workspace:GetServerTimeNow() - ServerTimeNow
        local v55 = SorcererBalance.getSorcererTier(Players.LocalPlayer)
        local v56 = SorcererBalance.getSorcererTierData(v55)

        n2 = v56.projectileVelocity * v56.projectileLifetime

        if v54 < ClientSyncEvents.CastTimeModifierCheck:fire(SorcererBalance.getSorcererTierData(SorcererTier.TIER_2).secCharge).castTime then
            local v57 = SorcererBalance.getSorcererTierData(SorcererTier.TIER_1)

            n2 = v57.projectileVelocity * v57.projectileLifetime
        elseif v54 < ClientSyncEvents.CastTimeModifierCheck:fire(SorcererBalance.getSorcererTierData(SorcererTier.TIER_3).secCharge).castTime and p33.currentSpellLevel > 1 then
            local v58 = SorcererBalance.getSorcererTierData(SorcererTier.TIER_2)

            n2 = v58.projectileVelocity * v58.projectileLifetime
        elseif v54 < ClientSyncEvents.CastTimeModifierCheck:fire(SorcererBalance.getSorcererTierData(SorcererTier.TIER_4).secCharge).castTime and p33.currentSpellLevel > 2 then
            local v59 = SorcererBalance.getSorcererTierData(SorcererTier.TIER_3)

            n2 = v59.projectileVelocity * v59.projectileLifetime
        elseif not (v54 < ClientSyncEvents.CastTimeModifierCheck:fire(SorcererBalance.getSorcererTierData(SorcererTier.TIER_5).secCharge).castTime and p33.currentSpellLevel > 3) then
            if p33.currentSpellLevel > 4 then
                local v60 = SorcererBalance.getSorcererTierData(SorcererTier.TIER_5)

                n2 = v60.projectileVelocity * v60.projectileLifetime
            end
        else
            local v61 = SorcererBalance.getSorcererTierData(SorcererTier.TIER_4)

            n2 = v61.projectileVelocity * v61.projectileLifetime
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

        local v62 = p33:getProjectileDirection()
        local v63 = RaycastParams.new()
        local t15 = {}
        local v64 = #t15
        local DontBlockAbilityRaycast = CollectionService:GetTagged("DontBlockAbilityRaycast")

        table.move(DontBlockAbilityRaycast, 1, #DontBlockAbilityRaycast, v64 + 1, t15)
        v63.FilterDescendantsInstances = t15
        v63.FilterType = Enum.RaycastFilterType.Exclude

        local v65 = Workspace:Raycast(Character + v62 * 5, v62 * n2, v63)

        if v65 then
            local aimLineEnd = p33.aimLineEnd

            if aimLineEnd ~= nil then
                aimLineEnd:PivotTo(CFrame.new(v65.Position))
            end

            v53.Color = ColorSequence.new(Color3.fromRGB(255, 36, 247))
            v53.Width0 = v52 * 0.1
            v53.Width1 = v52 * 0.1
            v53.Transparency = NumberSequence.new(0)
            p33.aimLineEnd.Color = Color3.new(1, 0.03, 0.9)
            p33.aimLineEnd.Transparency = 0
            clone.Attachment.ParticleEmitter.Enabled = true
        else
            local v66 = p33.aimLineOrigin.Position + v62 * n2
            local aimLineEnd = p33.aimLineEnd

            if aimLineEnd ~= nil then
                aimLineEnd:PivotTo(CFrame.new(v66))
            end

            v53.Color = ColorSequence.new(Color3.fromRGB(255, 242, 255))
            v53.Transparency = NumberSequence.new(0.3)
            v53.Width0 = v52 * 0.08
            v53.Width1 = v52 * 0.08
            p33.aimLineEnd.Color = Color3.new(1, 0.95, 1)
            p33.aimLineEnd.Transparency = 0.8
            clone.Attachment.ParticleEmitter.Enabled = false
        end
    end)

    p33.chargeMaid:GiveTask(connection)
end

function self.getSounds(_, p35) -- line: 725
    -- upvalues: KnitClient (copy), BedwarsKitSkin (copy), t2 (copy), t3 (copy)
    if p35.Character and KnitClient.Controllers.KitController:getKitSkin(p35.Character) == BedwarsKitSkin.SORCERER_ICE_QUEEN then
        return t3
    end

    return t2
end

function self.recolorCrystal(_, p37) -- line: 735
    -- upvalues: KnitClient2 (copy), Players (copy), BedwarsKitSkin (copy), BedwarsKit (copy), isUsingKit (copy), v3 (copy)
    if not Players.LocalPlayer.Character or not isUsingKit(Players.LocalPlayer, BedwarsKit.SORCERER) then
        return nil
    end

    if KnitClient2.Controllers.KitController:getKitSkin(Players.LocalPlayer.Character) ~= BedwarsKitSkin.SORCERER_ICE_QUEEN then
        return
    end

    local Descendants = p37:GetDescendants()

    local function v67(p38) -- line: 745
        -- upvalues: v3 (copy)
        if p38:IsA("MeshPart") or p38:IsA("PointLight") then
            p38.Color = v3
        end
    end

    for v68, v69 in Descendants do
        local _ = v68 - 1

        if v69:IsA("MeshPart") or v69:IsA("PointLight") then
            v69.Color = v3
        end
    end
end

KnitClient.CreateController(self.new())

return nil
