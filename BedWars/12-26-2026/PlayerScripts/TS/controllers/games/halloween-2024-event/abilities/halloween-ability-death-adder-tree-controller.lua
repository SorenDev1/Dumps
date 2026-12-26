-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, AnimationUtil, DeviceUtil, GameQueryUtil = out.AbilityState, out.AnimationUtil, out.DeviceUtil, out.GameQueryUtil
local AudioManager = out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "sorcerer-balance")
local SorcererBalance, SorcererTier = v1.SorcererBalance, v1.SorcererTier
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local HalloweenKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-2025-kits").HalloweenKit
local HalloweenUpgradeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "halloween-2025", "halloween-upgrade-util").HalloweenUpgradeUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local SpellChargeComponent = RuntimeLib.import(script, script.Parent.Parent.Parent, "bedwars", "kit", "kits", "sorcerer", "ui", "spell-charge-progress").SpellChargeComponent
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local t1 = {
    ExplosionType.SORCERER_EXPLOSION_1,
    ExplosionType.SORCERER_EXPLOSION_2,
    ExplosionType.SORCERER_EXPLOSION_3
}
local t2 = {
    ExplosionType.SORCERER_EXPLOSION_1_HUGE,
    ExplosionType.SORCERER_EXPLOSION_2_HUGE,
    ExplosionType.SORCERER_EXPLOSION_3_HUGE
}
local t3 = {
    ExplosionType.SORCERER_EXPLOSION_FRAG_1,
    ExplosionType.SORCERER_EXPLOSION_FRAG_2,
    ExplosionType.SORCERER_EXPLOSION_FRAG_3,
    ExplosionType.SORCERER_EXPLOSION_FRAG_1_HUGE,
    ExplosionType.SORCERER_EXPLOSION_FRAG_2_HUGE,
    ExplosionType.SORCERER_EXPLOSION_FRAG_3_HUGE
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "HalloweenAbilityDeathAdderTreeController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 56
    -- upvalues: Maid (copy), GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_2025_EVENT_PVE })
    p1.Name = "HalloweenAbilityDeathAdderTreeController"
    p1.chargeMaid = Maid.new()
    p1.spellEffectMaidMap = {}
    p1.spellAbilityMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 63
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 66
    -- upvalues: Flamework (copy), AbilityState (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), src (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), SorcererBalance (copy), SorcererTier (copy), EntityUtil (copy), ExplosionType (copy), HalloweenKit (copy), HalloweenUpgradeUtil (copy), BedwarsImageId (copy), default (copy), GameSound (copy), EffectUtil (copy), SpellChargeComponent (copy), images (copy), t1 (copy), t2 (copy), t3 (copy)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p4) -- line: 67
        -- upvalues: p3 (copy), Players (copy), EntityUtil (copy), HalloweenKit (copy), HalloweenUpgradeUtil (copy)
        local v4 = EntityUtil:getEntity(p4.entityInstance)

        if v4 ~= nil then
            v4 = v4:getPlayer()
        end

        if v4 and HalloweenUpgradeUtil:isHalloweenKit(v4, HalloweenKit.SORCERER) then
            p3:endSpellCastEffects(v4)

            if v4 == Players.LocalPlayer then
                p3.chargeMaid:DoCleaning()
            end
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p5) -- line: 80
        -- upvalues: p3 (copy), Flamework (copy), AbilityState (copy), AnimationUtil (copy), KnitClient (copy), src (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), SorcererBalance (copy), SorcererTier (copy), BedwarsImageId (copy), default (copy), SpellChargeComponent (copy), images (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p5.userCharacter)

        if not PlayerFromCharacter then
            return nil
        end

        if p5.ability == AbilityId.SORCERER_EXPLOSION_HALLOWEEN then
            p3:playSpellCastEffects(PlayerFromCharacter)

            if p5.userCharacter ~= Players.LocalPlayer.Character then
                return nil
            end

            p3:createAimLine()

            if p3.abilityRef ~= nil then
                p3.abilityRef.Destroy()
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SORCERER_PROJECTILE_FIRE, {
                abilityType = "KitPrimary",
                abilityButton = {
                    icon = BedwarsImageId.SORCERER_FIRE_ABILITY
                },
                getExtraData = function() -- getExtraData | line: 99
                    -- upvalues: p3 (copy)
                    return {
                        direction = p3:getProjectileDirection()
                    }
                end
            }):andThen(function(p6) -- line: 105
                -- upvalues: p3 (copy)
                p3.abilityRef = p6
            end)
            p3.chargeMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SORCERER_PROJECTILE_CANCEL, {
                abilityType = "KitSecondary",
                abilityButton = {
                    icon = images.ui.abilities.ability_cancel_icon
                },
                getExtraData = function() -- getExtraData | line: 114
                end
            }):expect())

            local v5 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.SORCERER_PROJECTILE_FIRE)

            if v5 then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v5, AbilityState.DISABLED)
            end

            local ServerTimeNow = Workspace:GetServerTimeNow()
            local connection = RunService.Heartbeat:Connect(function() -- line: 121
                -- upvalues: ServerTimeNow (copy), Flamework (copy), AbilityState (copy), Workspace (copy), AbilityId (copy), SorcererBalance (copy), SorcererTier (copy)
                if Workspace:GetServerTimeNow() - ServerTimeNow > SorcererBalance.getSorcererTierData(SorcererTier.TIER_1).secCharge then
                    local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.SORCERER_PROJECTILE_FIRE)

                    if v6 then
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v6, AbilityState.READY)
                    end
                end
            end)

            p3.chargeMaid:GiveTask(function() -- line: 130
                -- upvalues: connection (copy), p3 (copy), Flamework (copy), AbilityId (copy), BedwarsImageId (copy)
                if p3.abilityRef ~= nil then
                    p3.abilityRef.Destroy()
                end

                connection:Disconnect()
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SORCERER_EXPLOSION_HALLOWEEN, {
                    abilityType = "KitPrimary",
                    abilityButton = {
                        icon = BedwarsImageId.SORCERER_ABILITY_TIER_3
                    },
                    getExtraData = function() -- getExtraData | line: 140
                        -- upvalues: p3 (copy)
                        return {
                            direction = p3:getProjectileDirection()
                        }
                    end
                }):andThen(function(p7) -- line: 146
                    -- upvalues: p3 (copy)
                    p3.abilityRef = p7
                end)
            end)
            p3.chargeMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(SpellChargeComponent, {
                maxTier = 3
            })))
            default.Client:Get("SorcererSpellChargeStartedHalloween"):SendToServer()
            p3.chargeMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                moveSpeedMultiplier = SorcererBalance.SPELL_CHARGE_MOVE_SPEED_MODIFIER
            }))
            KnitClient.Controllers.SwordController:toggleSwordSwing(true)
            KnitClient.Controllers.BlockPlacementController:disableBlockPlacer()

            local v7 = ClientSyncEvents.BeginProjectileTargeting:connect(function(p8) -- line: 160
                p8:setCancelled(true)

                return nil
            end)

            p3.chargeMaid:GiveTask(function() -- line: 164
                -- upvalues: v7 (copy), KnitClient (copy)
                KnitClient.Controllers.SwordController:toggleSwordSwing(false)
                KnitClient.Controllers.BlockPlacementController:enableBlockPlacer()
                v7:Destroy()
            end)
            p3.targetingAnimationTrack = AnimationUtil:playAnimation(PlayerFromCharacter.Character.Humanoid.Animator, GameAnimationUtil:getAssetId(AnimationType.SORCERER_SPELL_CHARGE), {
                looped = true
            })
            p3.targetingAnimationTrack.Priority = Enum.AnimationPriority.Action4
        end

        if p5.ability ~= AbilityId.SORCERER_PROJECTILE_FIRE and p5.ability ~= AbilityId.SORCERER_PROJECTILE_CANCEL then
            return
        end

        p3:endSpellCastEffects(PlayerFromCharacter)

        if p5.userCharacter ~= Players.LocalPlayer.Character then
            return nil
        end

        p3.chargeMaid:DoCleaning()

        local targetingAnimationTrack = p3.targetingAnimationTrack

        if targetingAnimationTrack ~= nil then
            targetingAnimationTrack:Stop()
        end
    end)
    ClientSyncEvents.ExplosionEffect:connect(function(p9) -- line: 188
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy), t1 (copy)
        local explosionType = p9.explosionType

        if table.find(t1, explosionType) == nil then
            return nil
        end

        AudioManager:playAudio(GameSound.SORCERER_PROJECTILE_HIT, {
            rollOffMaxDistance = 250,
            position = p9.position
        })

        local clone = ReplicatedStorage.Assets.Effects.SorcererExplosion:Clone()

        clone.Parent = Workspace
        clone.CFrame = CFrame.new(p9.position)
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 3
        })
    end)
    ClientSyncEvents.ExplosionEffect:connect(function(p10) -- line: 204
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy), t2 (copy)
        local explosionType = p10.explosionType

        if table.find(t2, explosionType) == nil then
            return nil
        end

        AudioManager:playAudio(GameSound.SORCERER_PROJECTILE_HIT, {
            rollOffMaxDistance = 250,
            position = p10.position
        })

        local clone = ReplicatedStorage.Assets.Effects.SorcererExplosionHuge:Clone()

        clone.Parent = Workspace
        clone.CFrame = CFrame.new(p10.position)
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 3
        })
    end)
    ClientSyncEvents.ExplosionEffect:connect(function(p11) -- line: 220
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), ExplosionType (copy), GameSound (copy), EffectUtil (copy), t3 (copy)
        local explosionType = p11.explosionType

        if table.find(t3, explosionType) == nil then
            return nil
        end

        AudioManager:playAudio(GameSound.SORCERER_PROJECTILE_HIT, {
            rollOffMaxDistance = 250,
            position = p11.position
        })

        local clone = if p11.explosionType == ExplosionType.SORCERER_EXPLOSION_FRAG_1_HUGE or p11.explosionType == ExplosionType.SORCERER_EXPLOSION_FRAG_2_HUGE or p11.explosionType == ExplosionType.SORCERER_EXPLOSION_FRAG_3_HUGE then ReplicatedStorage.Assets.Effects.SorcererExplosionHuge:Clone() else ReplicatedStorage.Assets.Effects.SorcererExplosion:Clone()

        clone.Parent = Workspace
        clone.CFrame = CFrame.new(p11.position)
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 3
        })
    end)
    default.Client:Get("PlaySorcererSpellEffectsHalloween"):Connect(function(p12) -- line: 237
        -- upvalues: p3 (copy)
        p3:playSpellCastEffects(p12.sorcerer)
    end)
    default.Client:Get("EndSorcererSpellEffectsHalloween"):Connect(function(p13) -- line: 240
        -- upvalues: p3 (copy), AnimationUtil (copy), AudioManager (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        p3:endSpellCastEffects(p13.sorcerer)

        if not p13.projectileFired then
            return nil
        end

        local Character = p13.sorcerer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if Character then
            AudioManager:playAudio(GameSound.SORCERER_PROJECTILE_SHOOT, {
                position = Character
            })
        end

        if p13.sorcerer ~= Players.LocalPlayer then
            return nil
        end

        p3.chargeMaid:DoCleaning()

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
            local v8 = CurrentCamera * 10
            local v9 = CFrame.new(CharacterPosition, CharacterPosition2 + v8)
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character:PivotTo(v9)
            end
        end

        AnimationUtil:playAnimation(p13.sorcerer.Character.Humanoid.Animator, GameAnimationUtil:getAssetId(AnimationType.COMET_VOLLEY_COMET_FIRED), {
            looped = false
        })

        local targetingAnimationTrack = p3.targetingAnimationTrack

        if targetingAnimationTrack ~= nil then
            targetingAnimationTrack:Stop()
        end
    end)
end

function self.playSpellCastEffects(p14, p15) -- line: 290
    -- upvalues: AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), SorcererBalance (copy), GameSound (copy)
    local Character = p15.Character

    if not Character then
        return nil
    end

    local Character2 = p15.Character

    if Character2 ~= nil then
        Character2 = Character2:GetPivot().LookVector.Unit
    end

    if not Character2 then
        return nil
    end

    local Character3 = p15.Character

    if Character3 ~= nil then
        Character3 = Character3:GetPivot().Position
    end

    if not Character3 then
        return nil
    end

    local v10 = Character2 * 3
    local v11 = CFrame.new(Character3 + v10, Character3 + Character2)
    local clone = ReplicatedStorage.Assets.Effects.SorcererSpellCast:Clone()

    clone.Parent = Workspace
    clone.CFrame = v11
    make("WeldConstraint", {
        Part0 = Character.PrimaryPart,
        Part1 = clone,
        Parent = clone
    })

    local v12 = p14.spellEffectMaidMap[p15] or Maid.new()

    v12:GiveTask(clone)
    p14.spellEffectMaidMap[p15] = v12

    local SORCERER_SPELL_CHARGING_LOOP = GameSound.SORCERER_SPELL_CHARGING_LOOP
    local Character4 = p15.Character

    if Character4 ~= nil then
        Character4 = Character4.PrimaryPart
    end

    local t7 = {
        parent = Character4,
        position = Character3
    }

    t7.looped = true
    v12:GiveTask(AudioManager:playAudio(SORCERER_SPELL_CHARGING_LOOP, t7))

    local Specs, EnergyPull1, EnergyPull2 = clone.ChargeUpParticles.Specs, clone.ChargeUpParticles.EnergyPull1, clone.ChargeUpParticles.EnergyPull2
    local MagicCircle = clone.MagicCircle1.MagicCircle
    local MagicCircle2 = clone.MagicCircle2.MagicCircle
    local MagicCircle3 = clone.MagicCircle3.MagicCircle

    if p15 == Players.LocalPlayer then
        CollectionService:AddTag(Specs, "FirstPersonHidden")
        CollectionService:AddTag(EnergyPull1, "FirstPersonHidden")
        CollectionService:AddTag(EnergyPull2, "FirstPersonHidden")
        CollectionService:AddTag(MagicCircle, "FirstPersonHidden")
        CollectionService:AddTag(MagicCircle2, "FirstPersonHidden")
        CollectionService:AddTag(MagicCircle3, "FirstPersonHidden")
    end

    local SORCERER_SPELL_UPGRADES = GameSound.SORCERER_SPELL_UPGRADES
    local Character5 = p15.Character

    if Character5 ~= nil then
        Character5 = Character5.PrimaryPart
    end

    local t8 = {
        parent = Character5
    }

    t8.position = Character3

    local v13 = AudioManager:playAudioPlayer(SORCERER_SPELL_UPGRADES, t8)

    v13:Stop()
    v12:GiveTask(v13)

    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v14 = true

    MagicCircle3.Lifetime = NumberRange.new(120)
    MagicCircle3.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1, 0),
        NumberSequenceKeypoint.new(0.0004166666666666667, 0.1, 0),
        NumberSequenceKeypoint.new(1, 0.1, 0)
    })

    local v17 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

    v12:GiveTask((RunService.Heartbeat:Connect(function() -- line: 384
        -- upvalues: Specs (copy), EnergyPull1 (copy), EnergyPull2 (copy), MagicCircle3 (copy), v13 (copy), ServerTimeNow (copy), v14 (ref), v17 (ref), KnitClient (copy), Workspace (copy), SorcererBalance (copy)
        local v18 = Workspace:GetServerTimeNow() - ServerTimeNow

        if SorcererBalance.getSorcererTierData(SorcererBalance.HIGHEST_TIER).secCharge < v18 and v14 then
            v17 = KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective()

            if v17 == 1 then
                MagicCircle3:Emit(1)
            end

            v14 = false
            Specs.Rate += 20
            EnergyPull1.Rate += 5
            EnergyPull2.Rate += 5
        end

        if v18 > 3.5 then
            v13:Stop()
        end
    end)))
end

function self.createAimLine(p16) -- line: 403
    -- upvalues: DeviceUtil (copy), GameQueryUtil (copy), make (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), SorcererBalance (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local v19 = make("Part", {
        Transparency = 1,
        CanCollide = false,
        Anchored = false,
        Parent = Workspace
    })
    local clone = ReplicatedStorage.Assets.Effects.SorcererHitIndicator:Clone()

    clone.Parent = Workspace
    v19:PivotTo(Players.LocalPlayer.Character:GetPivot())

    local v20 = make("WeldConstraint", {
        Part0 = v19,
        Part1 = Players.LocalPlayer.Character.PrimaryPart,
        Parent = Players.LocalPlayer.Character
    })

    p16.chargeMaid:GiveTask(v20)
    GameQueryUtil:setQueryIgnored(v19, true)
    GameQueryUtil:setQueryIgnored(clone, true)

    local v21 = make("Attachment", {
        Parent = v19
    })
    local v22 = make("Attachment", {
        Parent = clone
    })
    local v23 = if DeviceUtil.isMobileControls() then 3 else 1
    local v24 = make("Beam", {
        FaceCamera = true,
        Segments = 300,
        Brightness = 1,
        Attachment0 = v21,
        Attachment1 = v22,
        Color = ColorSequence.new(Color3.fromRGB(255, 115, 250)),
        Transparency = NumberSequence.new(0),
        Width0 = v23 * 0.08,
        Width1 = v23 * 0.08,
        Parent = Workspace
    })

    CollectionService:AddTag(v24, "projectile-preview-beam")
    p16.chargeMaid:GiveTask(v24)

    local n1 = 0
    local connection = RunService.Heartbeat:Connect(function() -- line: 452
        -- upvalues: p16 (copy), v19 (copy), clone (copy), v23 (copy), v24 (copy), n1 (ref), Players (copy), Workspace (copy), SorcererBalance (copy)
        n1 = SorcererBalance.getSorcererTierData(SorcererBalance.HIGHEST_TIER).secCharge * SorcererBalance.getSorcererTierData(SorcererBalance.HIGHEST_TIER).secCharge

        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame
        end

        if not CurrentCamera then
            return nil
        end

        local v25 = v19

        if v19 ~= nil then
            v25 = v19.Position
        end

        if not v25 or not clone then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if not Character then
            return nil
        end

        local v26 = p16:getProjectileDirection()
        local v27 = Workspace:Raycast(Character + v26 * 5, v26 * n1)

        if v27 then
            if clone ~= nil then
                clone:PivotTo(CFrame.new(v27.Position))
            end

            v24.Color = ColorSequence.new(Color3.fromRGB(255, 36, 247))
            v24.Width0 = v23 * 0.1
            v24.Width1 = v23 * 0.1
            v24.Transparency = NumberSequence.new(0)
            clone.Color = Color3.new(1, 0.03, 0.9)
            clone.Transparency = 0
            clone.Attachment.ParticleEmitter.Enabled = true
        else
            local v28 = v19.Position + v26 * n1

            if clone ~= nil then
                clone:PivotTo(CFrame.new(v28))
            end

            v24.Color = ColorSequence.new(Color3.fromRGB(255, 242, 255))
            v24.Transparency = NumberSequence.new(0.3)
            v24.Width0 = v23 * 0.08
            v24.Width1 = v23 * 0.08
            clone.Color = Color3.new(1, 0.95, 1)
            clone.Transparency = 0.8
            clone.Attachment.ParticleEmitter.Enabled = false
        end
    end)

    p16.chargeMaid:GiveTask(connection)
end

function self.getProjectileDirection(_) -- line: 520
    -- upvalues: KnitClient (copy), Workspace (copy)
    local LookVector = Workspace.CurrentCamera.CFrame.LookVector

    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 1 then
        LookVector = Vector3.new(LookVector.X, LookVector.Y + 0.3, LookVector.Z)
    end

    return LookVector
end

function self.endSpellCastEffects(p18, p19) -- line: 527
    local v30 = p18.spellEffectMaidMap[p19]

    if v30 ~= nil then
        v30:DoCleaning()
    end
end

function self.enableHalloweenAbility(p20) -- line: 536
    -- upvalues: Flamework (copy), AbilityId (copy), BedwarsImageId (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SORCERER_EXPLOSION_HALLOWEEN, {
        abilityType = "KitPrimary",
        abilityButton = {
            icon = BedwarsImageId.SORCERER_ABILITY_TIER_3
        },
        getExtraData = function() -- getExtraData | line: 542
        end
    }):andThen(function(p21) -- line: 544
        -- upvalues: p20 (copy)
        p20.abilityRef = p21
        p20.spellAbilityMaid:GiveTask(p21)
    end)
end

KnitClient.CreateController(self.new())

return nil
