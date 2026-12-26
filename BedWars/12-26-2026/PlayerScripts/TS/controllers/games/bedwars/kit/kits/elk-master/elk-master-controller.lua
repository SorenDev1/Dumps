-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AbilityState, AudioManager = out.AudioCategory, out.AbilityState, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-constants", "elk-constants")
local ElkChargeEndReason, ElkConstants = v1.ElkChargeEndReason, v1.ElkConstants
local MountType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-type").MountType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 37
        return "ElkMasterController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 43
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 47
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.ELK_MASTER)
    p1.Name = "ElkMasterController"
    p1.chargeSpeed = 0
    p1.chargeMaidMap = {}
    p1.isMounted = false
end

function self.KnitStart(p2) -- line: 54
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 57
    -- upvalues: Flamework (copy), AbilityState (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), AbilityId (copy), EntityUtil (copy), BedwarsKit (copy), MatchState (copy), default (copy)
    p4:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p5) -- line: 58
        -- upvalues: Flamework (copy), AbilityState (copy), AbilityId (copy), MatchState (copy)
        if p5.matchState == MatchState.RUNNING then
            local v4 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.ELK_SUMMON)

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v4, AbilityState.READY)
        end
    end))
    p4:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p6) -- line: 66
        -- upvalues: p3 (copy), KnitClient (copy), Players (copy), AbilityId (copy), EntityUtil (copy), BedwarsKit (copy)
        if p6.userCharacter ~= Players.LocalPlayer.Character or not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.ELK_MASTER) then
            return nil
        end

        local v5 = EntityUtil:getEntity(Players.LocalPlayer)

        if not v5 then
            return nil
        end

        if p6.ability ~= AbilityId.ELK_SUMMON then
            return
        end

        if not (if v5 == nil then v5 else v5:isAlive()) then
            p6:setCancelled(true)

            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChildWhichIsA("Humanoid")
        end

        if not Character or p3.isMounted == true then
            p6:setCancelled(true)

            return nil
        end
    end))
    p4:GiveTask(default.Client:Get("ElkBelowChargeThreshold"):Connect(function() -- line: 101
        -- upvalues: Flamework (copy), AbilityState (copy), AbilityId (copy)
        local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.ELK_ANTLER_UPPERCUT)

        if not v6 then
            return nil
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v6, AbilityState.DISABLED)
    end))
    p4:GiveTask(default.Client:Get("ElkAboveChargeThreshold"):Connect(function() -- line: 108
        -- upvalues: Flamework (copy), AbilityState (copy), AbilityId (copy)
        local v7 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.ELK_ANTLER_UPPERCUT)

        if not v7 then
            return nil
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v7, AbilityState.READY)
    end))
end

function self.onKitLocalDeactivated(p7) -- line: 116
    -- upvalues: Players (copy)
    local playerModifierMaid = p7.playerModifierMaid

    if playerModifierMaid ~= nil then
        playerModifierMaid:DoCleaning()
    end

    local v8 = p7.chargeMaidMap[Players.LocalPlayer]

    if v8 ~= nil then
        v8:DoCleaning()
    end

    local uppercutAnimationMaid = p7.uppercutAnimationMaid

    if uppercutAnimationMaid ~= nil then
        uppercutAnimationMaid:DoCleaning()
    end

    local summonAbilityMaid = p7.summonAbilityMaid

    if summonAbilityMaid ~= nil then
        summonAbilityMaid:DoCleaning()
    end

    p7.isMounted = false
end

function self.onKitReplicationActivated(p8, p9) -- line: 137
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioCategory (copy), AbilityState (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), PlayerEntity (copy), EntityUtil (copy), BedwarsKit (copy), ElkChargeEndReason (copy), ElkConstants (copy), MountType (copy), default (copy), GameSound (copy), StatusEffectType (copy)
    p9:GiveTask(ClientSyncEvents.GenericMountMounted:connect(function(p10) -- line: 138
        -- upvalues: p8 (copy), RuntimeLib (copy), Flamework (copy), AbilityState (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), PlayerEntity (copy), EntityUtil (copy), MountType (copy), GameSound (copy)
        if p10.mountType ~= MountType.ELK or p10.player ~= Players.LocalPlayer then
            return
        end

        p8.summonAbilityMaid = Maid.new()

        local v9 = EntityUtil:getEntity(p10.player)

        if not (v9 and RuntimeLib.instanceof(v9, PlayerEntity)) then
            return nil
        end

        local v10 = AudioManager:playAudio(GameSound.ELK_SUMMON, {
            rollOffMaxDistance = 100,
            position = if p10.player == Players.LocalPlayer then nil else v9:getInstance():GetPrimaryPartCFrame().Position
        })
        local v11 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.ELK_SUMMON)

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v11, AbilityState.DISABLED)
        p8.isMounted = true

        local v12 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.ELK_DISMISS, AbilityMeta[AbilityId.ELK_DISMISS].triggerConfig):expect()
        local v13 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local ELK_ANTLER_UPPERCUT = AbilityId.ELK_ANTLER_UPPERCUT
        local t5 = {}

        for v14, v15 in AbilityMeta[AbilityId.ELK_ANTLER_UPPERCUT].triggerConfig do
            t5[v14] = v15
        end

        t5.getExtraData = function() -- line: 161
            -- upvalues: Workspace (copy)
            return {
                direction = Workspace.CurrentCamera.CFrame.LookVector
            }
        end

        local v16 = v13:enableAbility(ELK_ANTLER_UPPERCUT, t5):expect()

        KnitClient.Controllers.SwordController:toggleSwordSwing(true)
        KnitClient.Controllers.BlockPlacementController:disableBlockPlacer()

        local v17 = ClientSyncEvents.BeginProjectileTargeting:connect(function(p11) -- line: 169
            p11:setCancelled(true)

            return nil
        end)

        p8.summonAbilityMaid:GiveTask(function() -- line: 173
            -- upvalues: v17 (copy), KnitClient (copy)
            KnitClient.Controllers.SwordController:toggleSwordSwing(false)
            KnitClient.Controllers.BlockPlacementController:enableBlockPlacer()
            v17:Destroy()
        end)
        p8.summonAbilityMaid:GiveTask(function() -- line: 179
            -- upvalues: v10 (copy), v11 (copy), v12 (copy), v16 (copy), Flamework (copy), AbilityState (copy), AbilityId (copy)
            v12.Destroy()

            if v11 and Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.ELK_SUMMON) == v11 then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v11, AbilityState.READY)
            end

            v16.Destroy()
            v10:Destroy()
        end)
    end))
    p9:GiveTask(ClientSyncEvents.GenericMountDismounted:connect(function(p12) -- line: 189
        -- upvalues: p8 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), Players (copy), PlayerEntity (copy), EntityUtil (copy), MountType (copy), default (copy), GameSound (copy)
        if p12.player == Players.LocalPlayer and p12.mountType == MountType.ELK then
            local v18 = EntityUtil:getEntity(p12.player)

            if not (v18 and RuntimeLib.instanceof(v18, PlayerEntity)) then
                return nil
            end

            AudioManager:playAudio(GameSound.ELK_DISMISS, {
                rollOffMaxDistance = 100,
                position = if p12.player == Players.LocalPlayer then nil else v18:getInstance():GetPrimaryPartCFrame().Position,
                category = AudioCategory.EFFECTS
            })

            local playerModifierMaid = p8.playerModifierMaid

            if playerModifierMaid ~= nil then
                playerModifierMaid:DoCleaning()
            end

            local summonAbilityMaid = p8.summonAbilityMaid

            if summonAbilityMaid ~= nil then
                summonAbilityMaid:DoCleaning()
            end

            local uppercutAnimationMaid = p8.uppercutAnimationMaid

            if uppercutAnimationMaid ~= nil then
                uppercutAnimationMaid:DoCleaning()
            end

            local v19 = p8.chargeMaidMap[p12.player]

            if v19 ~= nil then
                v19:DoCleaning()
            end

            p8.isMounted = false
            default.Client:Get("Dismount"):SendToServer({
                mountType = MountType.ELK
            })
        end
    end))
    p9:GiveTask(ClientSyncEvents.StatusEffectAdded:connect(function(p13) -- line: 225
        -- upvalues: p8 (copy), KnitClient (copy), Players (copy), BedwarsKit (copy), default (copy), StatusEffectType (copy)
        if p13.statusEffect ~= StatusEffectType.GROUNDED and p13.statusEffect ~= StatusEffectType.FROSTED then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p13.entityInstance)

        if not PlayerFromCharacter or not KnitClient.Controllers.KitController:isUsingKit(PlayerFromCharacter, BedwarsKit.ELK_MASTER) then
            return nil
        end

        local v20 = p8.chargeMaidMap[PlayerFromCharacter]

        if v20 ~= nil then
            v20:DoCleaning()
        end

        if PlayerFromCharacter ~= Players.LocalPlayer then
            return nil
        end

        if p8.isMounted then
            default.Client:Get("Dismount"):SendToServer()
        end
    end))
    p9:GiveTask(ClientSyncEvents.StatusEffectReapplied:connect(function(p14) -- line: 247
        -- upvalues: p8 (copy), KnitClient (copy), Players (copy), BedwarsKit (copy), default (copy), StatusEffectType (copy)
        if p14.statusEffect ~= StatusEffectType.GROUNDED and p14.statusEffect ~= StatusEffectType.FROSTED then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p14.entityInstance)

        if not PlayerFromCharacter or not KnitClient.Controllers.KitController:isUsingKit(PlayerFromCharacter, BedwarsKit.ELK_MASTER) then
            return nil
        end

        local v21 = p8.chargeMaidMap[PlayerFromCharacter]

        if v21 ~= nil then
            v21:DoCleaning()
        end

        if PlayerFromCharacter ~= Players.LocalPlayer then
            return nil
        end

        if p8.isMounted then
            default.Client:Get("Dismount"):SendToServer()
        end
    end))
    p9:GiveTask(default.Client:Get("SigridBeginCharge"):Connect(function(p15) -- line: 269
        -- upvalues: p8 (copy), KnitClient (copy), Maid (copy), make (copy), Players (copy), RunService (copy), ElkConstants (copy)
        p8:enableChargingEffects(p15.player)

        local Character = p15.player.Character

        if not (if Character == nil then Character else Character.PrimaryPart) then
            return nil
        end

        local v22 = p8.chargeMaidMap[p15.player] or Maid.new()

        p8.chargeMaidMap[p15.player] = v22

        if p15.player == Players.LocalPlayer then
            local v23 = make("Attachment", {
                Parent = Character.PrimaryPart
            })
            local v24 = make("AngularVelocity", {
                MaxTorque = 1e999,
                RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
                Attachment0 = v23,
                Parent = Character.PrimaryPart
            })

            v22:GiveTask(function() -- line: 301
                -- upvalues: v23 (copy), v24 (copy)
                v24:Destroy()
                v23:Destroy()
            end)
            v22:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = true,
                moveSpeedMultiplier = 0.01
            }))
            p8.chargeSpeed = 0
            v22:GiveTask(function() -- line: 311
                -- upvalues: p8 (copy)
                p8.chargeSpeed = 0
            end)
        end

        local n1 = 0

        v22:GiveTask((RunService.Heartbeat:Connect(function(p16) -- line: 316
            -- upvalues: p15 (copy), Character (copy), n1 (ref), p8 (copy), KnitClient (copy), Players (copy), ElkConstants (copy)
            local v25 = Character

            if Character ~= nil then
                v25 = Character.PrimaryPart
            end

            if not v25 then
                return nil
            end

            n1 += p16

            if n1 > ElkConstants.CHARGE_DURATION or KnitClient.Controllers.OwlAbilityController:isLifting() then
                local v27 = p8.chargeMaidMap[p15.player]

                if v27 ~= nil then
                    v27:DoCleaning()
                end
            end

            p8.chargeSpeed = math.pow(n1 * 8, 0.5) * 4.8 + 26

            if Players.LocalPlayer ~= p15.player or KnitClient.Controllers.OwlAbilityController:isLifting() then
                return
            end

            local _CFrame = Character.PrimaryPart.CFrame
            local v29 = CFrame.new(0, 0, -p8.chargeSpeed * p16)

            Character.PrimaryPart.CFrame = _CFrame * v29
        end)))
    end))
    p9:GiveTask(default.Client:Get("SigridEndCharge"):Connect(function(p17) -- line: 344
        -- upvalues: p8 (copy), ElkChargeEndReason (copy)
        local v30 = p8.chargeMaidMap[p17.player]

        if v30 ~= nil then
            v30:DoCleaning()
        end

        if p17.chargeEndReason == ElkChargeEndReason.ENTITY_HIT or p17.chargeEndReason == ElkChargeEndReason.BLOCK_HIT then
            p8:playUppercutAttackEffects(p17.player)
        end
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 357
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 359
end

function self.onAbilityUsed(p22, p23, p24) -- line: 361
    -- upvalues: Players (copy), AbilityId (copy), default (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p23)

    if not PlayerFromCharacter or p24.userCharacter:FindFirstChildOfClass("Humanoid") == nil then
        return nil
    end

    if p24.ability == AbilityId.ELK_SUMMON and PlayerFromCharacter == Players.LocalPlayer then
        p22:giveSummonModifiers()
    end

    if p24.ability == AbilityId.ELK_DISMISS and PlayerFromCharacter == Players.LocalPlayer then
        default.Client:Get("Dismount"):SendToServer()
    end

    if p24.ability == AbilityId.ELK_ANTLER_UPPERCUT then
        if PlayerFromCharacter ~= Players.LocalPlayer then
            return nil
        end

        default.Client:Get("SigridBeginChargeRequest"):CallServer()
    end
end

function self.giveSummonModifiers(p25) -- line: 387
    -- upvalues: KnitClient2 (copy), Maid (copy), ElkConstants (copy), default (copy)
    p25.playerModifierMaid = Maid.new()

    local v31 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        blockSprint = false,
        moveSpeedMultiplier = ElkConstants.ELK_SUMMON_SPEED_MULTIPLIER
    })
    local v32 = KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
        jumpHeightMultiplier = ElkConstants.ELK_SUMMON_JUMP_MULTIPLIER
    })

    p25.playerModifierMaid:GiveTask(v31)
    p25.playerModifierMaid:GiveTask(v32)
    default.Client:Get("ElkKitMounted"):SendToServer()
end

function self.enableChargingEffects(p26, p27) -- line: 402
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), AnimationType (copy), GameSound (copy)
    if not p27.Character then
        return nil
    end

    local v33 = KnitClient2.Controllers.MountController:getActiveMounts()[p27]

    if v33 ~= nil then
        v33 = v33.model
    end

    local v34, Trail, Trail2, v35

    if v33 then
        v34 = KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v33, AnimationType.ELK_CHARGING)

        local RightTrailPart = v33:FindFirstChild("body_mesh"):FindFirstChild("RightTrailPart")
        local LeftTrailPart = v33:FindFirstChild("body_mesh"):FindFirstChild("LeftTrailPart")

        Trail = RightTrailPart:FindFirstChild("Trail")
        Trail2 = LeftTrailPart:FindFirstChild("Trail")

        if v34 then
            v34.Priority = Enum.AnimationPriority.Action

            if Trail and Trail2 then
                if Trail.Enabled == false then
                    Trail.Enabled = true
                end

                if Trail2.Enabled == false then
                    Trail2.Enabled = true
                end
            end

            v35 = false
        else
            v35 = true
        end
    else
        v35 = true
    end

    if v35 then
        return
    end

    local v36 = AudioManager:playAudio(GameSound.ELK_CHARGING_LOOP, {
        rollOffMaxDistance = 100,
        looped = true,
        parent = p27.Character.PrimaryPart,
        category = AudioCategory.EFFECTS
    })
    local v37 = p26.chargeMaidMap[p27] or Maid.new()

    p26.chargeMaidMap[p27] = v37
    v37:GiveTask(function() -- line: 447
        -- upvalues: v34 (ref), Trail (ref), Trail2 (ref), v36 (copy)
        v34:Stop()
        v34:Destroy()

        if Trail and Trail2 then
            if Trail.Enabled == true then
                Trail.Enabled = false
            end

            if Trail2.Enabled == true then
                Trail2.Enabled = false
            end
        end

        v36:Destroy()
    end)
end

function self.playUppercutAttackEffects(p28, p29) -- line: 463
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), AnimationType (copy), GameSound (copy)
    local Character = p29.Character

    if not (if Character == nil then Character else Character.PrimaryPart) then
        return
    end

    p28.uppercutAnimationMaid = Maid.new()
    AudioManager:playAudio(GameSound.ELK_UPPERCUT, {
        rollOffMaxDistance = 100,
        position = Character.PrimaryPart.Position,
        category = AudioCategory.EFFECTS
    })

    local v38 = KnitClient2.Controllers.MountController:getActiveMounts()[p29]

    if v38 ~= nil then
        v38 = v38.model
    end

    if v38 then
        local v39 = KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v38, AnimationType.ELK_UPPERCUT)

        if v39 then
            v39.Priority = Enum.AnimationPriority.Action
            p28.uppercutAnimationMaid:GiveTask(function() -- line: 489
                -- upvalues: v39 (copy)
                v39:Stop()
                v39:Destroy()
            end)
            v39:GetMarkerReachedSignal("impact"):Connect(function() -- line: 493
                -- upvalues: p28 (copy)
                task.delay(0.7, function() -- line: 494
                    -- upvalues: p28 (copy)
                    local uppercutAnimationMaid = p28.uppercutAnimationMaid

                    if uppercutAnimationMaid ~= nil then
                        uppercutAnimationMaid:DoCleaning()
                    end
                end)
            end)
        end
    end
end

KnitClient.CreateController(self.new())

return nil
