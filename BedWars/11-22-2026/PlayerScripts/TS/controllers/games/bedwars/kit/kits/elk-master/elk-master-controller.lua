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

function self.onKitLocalDeactivated(_) -- line: 116
end

function self.onKitReplicationActivated(p8, p9) -- line: 118
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioCategory (copy), AbilityState (copy), AudioManager (copy), KnitClient (copy), Maid (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), PlayerEntity (copy), EntityUtil (copy), BedwarsKit (copy), ElkChargeEndReason (copy), ElkConstants (copy), MountType (copy), default (copy), GameSound (copy), StatusEffectType (copy)
    p9:GiveTask(ClientSyncEvents.GenericMountMounted:connect(function(p10) -- line: 119
        -- upvalues: p8 (copy), RuntimeLib (copy), Flamework (copy), AbilityState (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AbilityMeta (copy), PlayerEntity (copy), EntityUtil (copy), MountType (copy), GameSound (copy)
        if p10.mountType ~= MountType.ELK or p10.player ~= Players.LocalPlayer then
            return
        end

        p8.summonAbilityMaid = Maid.new()

        local v8 = EntityUtil:getEntity(p10.player)

        if not (v8 and RuntimeLib.instanceof(v8, PlayerEntity)) then
            return nil
        end

        local v9 = AudioManager:playAudio(GameSound.ELK_SUMMON, {
            rollOffMaxDistance = 100,
            position = if p10.player == Players.LocalPlayer then nil else v8:getInstance():GetPrimaryPartCFrame().Position
        })
        local v10 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.ELK_SUMMON)

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v10, AbilityState.DISABLED)
        p8.isMounted = true

        local v11 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.ELK_DISMISS, AbilityMeta[AbilityId.ELK_DISMISS].triggerConfig):expect()
        local v12 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
        local ELK_ANTLER_UPPERCUT = AbilityId.ELK_ANTLER_UPPERCUT
        local t5 = {}

        for v13, v14 in AbilityMeta[AbilityId.ELK_ANTLER_UPPERCUT].triggerConfig do
            t5[v13] = v14
        end

        t5.getExtraData = function() -- line: 142
            -- upvalues: Workspace (copy)
            return {
                direction = Workspace.CurrentCamera.CFrame.LookVector
            }
        end

        local v15 = v12:enableAbility(ELK_ANTLER_UPPERCUT, t5):expect()

        KnitClient.Controllers.SwordController:toggleSwordSwing(true)
        KnitClient.Controllers.BlockPlacementController:disableBlockPlacer()

        local v16 = ClientSyncEvents.BeginProjectileTargeting:connect(function(p11) -- line: 150
            p11:setCancelled(true)

            return nil
        end)

        p8.summonAbilityMaid:GiveTask(function() -- line: 154
            -- upvalues: v16 (copy), KnitClient (copy)
            KnitClient.Controllers.SwordController:toggleSwordSwing(false)
            KnitClient.Controllers.BlockPlacementController:enableBlockPlacer()
            v16:Destroy()
        end)
        p8.summonAbilityMaid:GiveTask(function() -- line: 160
            -- upvalues: v9 (copy), v10 (copy), v11 (copy), v15 (copy), Flamework (copy), AbilityState (copy)
            v11.Destroy()
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v10, AbilityState.READY)
            v15.Destroy()
            v9:Destroy()
        end)
    end))
    p9:GiveTask(ClientSyncEvents.GenericMountDismounted:connect(function(p12) -- line: 168
        -- upvalues: p8 (copy), RuntimeLib (copy), AudioCategory (copy), AudioManager (copy), Players (copy), PlayerEntity (copy), EntityUtil (copy), MountType (copy), default (copy), GameSound (copy)
        if p12.player == Players.LocalPlayer and p12.mountType == MountType.ELK then
            local v17 = EntityUtil:getEntity(p12.player)

            if not (v17 and RuntimeLib.instanceof(v17, PlayerEntity)) then
                return nil
            end

            AudioManager:playAudio(GameSound.ELK_DISMISS, {
                rollOffMaxDistance = 100,
                position = if p12.player == Players.LocalPlayer then nil else v17:getInstance():GetPrimaryPartCFrame().Position,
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

            local v18 = p8.chargeMaidMap[p12.player]

            if v18 ~= nil then
                v18:DoCleaning()
            end

            p8.isMounted = false
            default.Client:Get("Dismount"):SendToServer({
                mountType = MountType.ELK
            })
        end
    end))
    p9:GiveTask(ClientSyncEvents.StatusEffectAdded:connect(function(p13) -- line: 204
        -- upvalues: p8 (copy), KnitClient (copy), Players (copy), BedwarsKit (copy), default (copy), StatusEffectType (copy)
        if p13.statusEffect ~= StatusEffectType.GROUNDED and p13.statusEffect ~= StatusEffectType.FROSTED then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p13.entityInstance)

        if not PlayerFromCharacter or not KnitClient.Controllers.KitController:isUsingKit(PlayerFromCharacter, BedwarsKit.ELK_MASTER) then
            return nil
        end

        local v19 = p8.chargeMaidMap[PlayerFromCharacter]

        if v19 ~= nil then
            v19:DoCleaning()
        end

        if PlayerFromCharacter ~= Players.LocalPlayer then
            return nil
        end

        if p8.isMounted then
            default.Client:Get("Dismount"):SendToServer()
        end
    end))
    p9:GiveTask(ClientSyncEvents.StatusEffectReapplied:connect(function(p14) -- line: 226
        -- upvalues: p8 (copy), KnitClient (copy), Players (copy), BedwarsKit (copy), default (copy), StatusEffectType (copy)
        if p14.statusEffect ~= StatusEffectType.GROUNDED and p14.statusEffect ~= StatusEffectType.FROSTED then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p14.entityInstance)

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
    p9:GiveTask(default.Client:Get("SigridBeginCharge"):Connect(function(p15) -- line: 248
        -- upvalues: p8 (copy), KnitClient (copy), Maid (copy), make (copy), Players (copy), RunService (copy), ElkConstants (copy)
        p8:enableChargingEffects(p15.player)

        local Character = p15.player.Character

        if not (if Character == nil then Character else Character.PrimaryPart) then
            return nil
        end

        local v21 = p8.chargeMaidMap[p15.player] or Maid.new()

        p8.chargeMaidMap[p15.player] = v21

        if p15.player == Players.LocalPlayer then
            local v22 = make("Attachment", {
                Parent = Character.PrimaryPart
            })
            local v23 = make("AngularVelocity", {
                MaxTorque = 1e999,
                RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
                Attachment0 = v22,
                Parent = Character.PrimaryPart
            })

            v21:GiveTask(function() -- line: 280
                -- upvalues: v22 (copy), v23 (copy)
                v23:Destroy()
                v22:Destroy()
            end)
            v21:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = true,
                moveSpeedMultiplier = 0.01
            }))
            p8.chargeSpeed = 0
            v21:GiveTask(function() -- line: 290
                -- upvalues: p8 (copy)
                p8.chargeSpeed = 0
            end)
        end

        local n1 = 0

        v21:GiveTask((RunService.Heartbeat:Connect(function(p16) -- line: 295
            -- upvalues: p15 (copy), Character (copy), n1 (ref), p8 (copy), KnitClient (copy), Players (copy), ElkConstants (copy)
            local v24 = Character

            if Character ~= nil then
                v24 = Character.PrimaryPart
            end

            if not v24 then
                return nil
            end

            n1 += p16

            if n1 > ElkConstants.CHARGE_DURATION or KnitClient.Controllers.OwlAbilityController:isLifting() then
                local v26 = p8.chargeMaidMap[p15.player]

                if v26 ~= nil then
                    v26:DoCleaning()
                end
            end

            p8.chargeSpeed = math.pow(n1 * 8, 0.5) * 4.8 + 26

            if Players.LocalPlayer ~= p15.player or KnitClient.Controllers.OwlAbilityController:isLifting() then
                return
            end

            local _CFrame = Character.PrimaryPart.CFrame
            local v28 = CFrame.new(0, 0, -p8.chargeSpeed * p16)

            Character.PrimaryPart.CFrame = _CFrame * v28
        end)))
    end))
    p9:GiveTask(default.Client:Get("SigridEndCharge"):Connect(function(p17) -- line: 323
        -- upvalues: p8 (copy), ElkChargeEndReason (copy)
        local v29 = p8.chargeMaidMap[p17.player]

        if v29 ~= nil then
            v29:DoCleaning()
        end

        if p17.chargeEndReason == ElkChargeEndReason.ENTITY_HIT or p17.chargeEndReason == ElkChargeEndReason.BLOCK_HIT then
            p8:playUppercutAttackEffects(p17.player)
        end
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 336
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 338
end

function self.onAbilityUsed(p22, p23, p24) -- line: 340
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

function self.giveSummonModifiers(p25) -- line: 366
    -- upvalues: KnitClient2 (copy), Maid (copy), ElkConstants (copy), default (copy)
    p25.playerModifierMaid = Maid.new()

    local v30 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
        blockSprint = false,
        moveSpeedMultiplier = ElkConstants.ELK_SUMMON_SPEED_MULTIPLIER
    })
    local v31 = KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
        jumpHeightMultiplier = ElkConstants.ELK_SUMMON_JUMP_MULTIPLIER
    })

    p25.playerModifierMaid:GiveTask(v30)
    p25.playerModifierMaid:GiveTask(v31)
    default.Client:Get("ElkKitMounted"):SendToServer()
end

function self.enableChargingEffects(p26, p27) -- line: 381
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), AnimationType (copy), GameSound (copy)
    if not p27.Character then
        return nil
    end

    local v32 = KnitClient2.Controllers.MountController:getActiveMounts()[p27]

    if v32 ~= nil then
        v32 = v32.model
    end

    local v33, Trail, Trail2, v34

    if v32 then
        v33 = KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v32, AnimationType.ELK_CHARGING)

        local RightTrailPart = v32:FindFirstChild("body_mesh"):FindFirstChild("RightTrailPart")
        local LeftTrailPart = v32:FindFirstChild("body_mesh"):FindFirstChild("LeftTrailPart")

        Trail = RightTrailPart:FindFirstChild("Trail")
        Trail2 = LeftTrailPart:FindFirstChild("Trail")

        if v33 then
            v33.Priority = Enum.AnimationPriority.Action

            if Trail and Trail2 then
                if Trail.Enabled == false then
                    Trail.Enabled = true
                end

                if Trail2.Enabled == false then
                    Trail2.Enabled = true
                end
            end

            v34 = false
        else
            v34 = true
        end
    else
        v34 = true
    end

    if v34 then
        return
    end

    local v35 = AudioManager:playAudio(GameSound.ELK_CHARGING_LOOP, {
        rollOffMaxDistance = 100,
        looped = true,
        parent = p27.Character.PrimaryPart,
        category = AudioCategory.EFFECTS
    })
    local v36 = p26.chargeMaidMap[p27] or Maid.new()

    p26.chargeMaidMap[p27] = v36
    v36:GiveTask(function() -- line: 426
        -- upvalues: v33 (ref), Trail (ref), Trail2 (ref), v35 (copy)
        v33:Stop()
        v33:Destroy()

        if Trail and Trail2 then
            if Trail.Enabled == true then
                Trail.Enabled = false
            end

            if Trail2.Enabled == true then
                Trail2.Enabled = false
            end
        end

        v35:Destroy()
    end)
end

function self.playUppercutAttackEffects(p28, p29) -- line: 442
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

    local v37 = KnitClient2.Controllers.MountController:getActiveMounts()[p29]

    if v37 ~= nil then
        v37 = v37.model
    end

    if v37 then
        local v38 = KnitClient2.Controllers.MountAnimationController:playAnimationInMount(v37, AnimationType.ELK_UPPERCUT)

        if v38 then
            v38.Priority = Enum.AnimationPriority.Action
            p28.uppercutAnimationMaid:GiveTask(function() -- line: 468
                -- upvalues: v38 (copy)
                v38:Stop()
                v38:Destroy()
            end)
            v38:GetMarkerReachedSignal("impact"):Connect(function() -- line: 472
                -- upvalues: p28 (copy)
                task.delay(0.7, function() -- line: 473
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
