-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, RandomUtil, AudioManager = out.AnimationUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "game", "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local getCurrentStatefulEntitySkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-skin-theme-meta").getCurrentStatefulEntitySkinMeta
local StatefulEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-type").StatefulEntityType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "golem-boss", "golem-boss-constants")
local GOLEM_CLIENT_SOUND_DELAY, GOLEM_FOOTSTEP_SOUNDS, GOLEM_SCREEN_SHAKE_THRESHOLD, GOLEM_TURN_DURATION = v1.GOLEM_CLIENT_SOUND_DELAY, v1.GOLEM_FOOTSTEP_SOUNDS, v1.GOLEM_SCREEN_SHAKE_THRESHOLD, v1.GOLEM_TURN_DURATION
local GolemBossAction, GolemBossState, GROUND_Y_OFFSET, SpiritGolemBossConstants = v1.GolemBossAction, v1.GolemBossState, v1.GROUND_Y_OFFSET, v1.SpiritGolemBossConstants
local VoidGolemBossConstants = v1.VoidGolemBossConstants
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatefulEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity").StatefulEntity
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 40
        return "GolemBossClient"
    end,
    __index = StatefulEntity
})

self.__index = self

function self.new(...) -- line: 46
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 50
    -- upvalues: GolemBossState (copy), StatefulEntity (copy), StatefulEntityTag (copy)
    StatefulEntity.constructor(p1, GolemBossState.SPAWNING, StatefulEntityTag.GOLEM_BOSS, p2, p3)
    p1.isDead = false
    p1.serverInstance = p4
    p1:createEntityHealthbar()
end

function self.createEntityHealthbar(p5) -- line: 57
    -- upvalues: Flamework (copy), StatefulEntityHpBarBillboard (copy)
    if not (p5.gameEntity and p5.serverInstance) then
        return
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        app = StatefulEntityHpBarBillboard,
        appId = "StatefulEntityHpBarBillboard_" .. tostring(p5.entityUUID)
    }, {
        hpBarOffset = Vector3.new(0, 6.5, 0),
        gameEntity = p5.gameEntity,
        serverInstance = p5.serverInstance
    }, nil, p5.gameEntity)
end

function self.createGameEntity(p6, p7) -- line: 69
    -- upvalues: default (copy), Workspace (copy), getCurrentStatefulEntitySkinMeta (copy), StatefulEntityType (copy), StatefulEntityTag (copy), StatefulEntityUtil (copy)
    local clone = getCurrentStatefulEntitySkinMeta(StatefulEntityType.GOLEM_BOSS).model:Clone()
    local v5 = clone:WaitForChild("RootPart", 5)

    if not v5 then
        default.Warn("Timed out waiting for " .. clone:GetFullName() .. ".RootPart")

        return nil
    end

    v5.Anchored = true
    StatefulEntityUtil:setEntityIgnoreQuery(clone)
    StatefulEntityUtil:setClientEntityNotCollidable(clone)
    clone:PivotTo(p7)
    p6.gameEntity = clone
    p6.gameEntity:AddTag("GameEntity_" .. StatefulEntityTag.GOLEM_BOSS)
    StatefulEntityUtil:hideStatefulEntity(p6.gameEntity)
    clone.Parent = Workspace
    p6:registerClientGameEntity(clone)
end

function self.handleActionRequest(p8, p9, p10) -- line: 90
    -- upvalues: GolemBossAction (copy)
    if not p8.gameEntity or not p8.gameEntity.Parent or p8.isDead then
        return nil
    end

    if p9 == GolemBossAction.FIST_SLAM then
        p8:handleFistSlamActionRequest(p10)
    elseif p9 == GolemBossAction.HAMMER_SLAM then
        p8:handleHammerSlamActionRequest(p10)
    elseif p9 == GolemBossAction.PILLAR_SUMMON then
        p8:handlePillarSummonActionRequest(p10)
    elseif p9 == GolemBossAction.PATROL_TURN then
        p8:handlePatrolTurnActionRequest(p10)
    end
end

function self.handlePatrolTurnActionRequest(p11, p12) -- line: 109
    -- upvalues: GOLEM_TURN_DURATION (copy), StatefulEntityUtil (copy)
    if not p11.gameEntity or not p11.gameEntity.Parent or p11.isDead then
        return nil
    end

    StatefulEntityUtil:rotateTo(p11.gameEntity, p12.turnPosition, GOLEM_TURN_DURATION)
end

function self.handleFistSlamActionRequest(p13, p14) -- line: 116
    -- upvalues: AnimationUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GOLEM_CLIENT_SOUND_DELAY (copy), GOLEM_TURN_DURATION (copy), GameSound (copy), StatefulEntityUtil (copy), EffectUtil (copy)
    if not p13.gameEntity or not p13.gameEntity.Parent or p13.isDead then
        return nil
    end

    StatefulEntityUtil:rotateTo(p13.gameEntity, p14.slamPosition, GOLEM_TURN_DURATION):andThen(function() -- line: 121
        -- upvalues: p13 (copy), p14 (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GOLEM_CLIENT_SOUND_DELAY (copy), GameSound (copy), EffectUtil (copy)
        task.delay(GOLEM_CLIENT_SOUND_DELAY, function() -- line: 123
            -- upvalues: p14 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.TITAN_HAMMER_SLAM, {
                position = p14.slamPosition
            })
        end)

        local v6 = AnimationUtil:playAnimation(p13.gameEntity, GameAnimationUtil:getAssetId(AnimationType.GOLEM_BOSS_FIST_SLAM), {
            looped = false
        })

        KnitClient.Controllers.GolemBossController:showDangerIndicators(p13:convertLayersIntoDangerPositions(p14.dangerBlockPositions))

        if v6 then
            v6:GetMarkerReachedSignal("fistImpact"):Connect(function() -- line: 134
                -- upvalues: p13 (copy), p14 (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
                KnitClient.Controllers.GolemBossController:playShockwaveEffect(p14.dangerBlockPositions, nil, nil, p13.serverInstance)

                local clone = ReplicatedStorage.Assets.Effects.GolemBossOverheadSlam:Clone()

                clone.Position = p14.slamPosition

                for v7, child in (clone:GetChildren()) do
                    local _ = v7 - 1

                    if child:IsA("BasePart") then
                        child.Position = p14.slamPosition
                    end
                end

                clone.Parent = Workspace
                EffectUtil:playEffects({
                    clone
                }, nil, {
                    destroyAfterSec = 2.5
                })
                p13:playScreenShakeEffect(p14.slamPosition, {
                    magnitude = 2
                })
            end)
        end
    end)
end

function self.handleHammerSlamActionRequest(p15, p16) -- line: 162
    -- upvalues: AnimationUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GOLEM_CLIENT_SOUND_DELAY (copy), GROUND_Y_OFFSET (copy), GameSound (copy), EffectUtil (copy)
    if not (p15.gameEntity and p15.gameEntity.Parent) then
        return nil
    end

    local v8 = AnimationUtil:playAnimation(p15.gameEntity, GameAnimationUtil:getAssetId(AnimationType.GOLEM_BOSS_HAMMER_SLAM), {
        looped = false
    })

    if not v8 then
        return
    end

    local v9 = p15.gameEntity:GetPivot().Position + GROUND_Y_OFFSET

    task.delay(GOLEM_CLIENT_SOUND_DELAY, function() -- line: 172
        -- upvalues: p15 (copy), v9 (copy), AudioManager (copy), GameSound (copy)
        local serverInstance = p15.serverInstance

        if serverInstance ~= nil then
            serverInstance = serverInstance:GetAttribute("BossType")
        end

        if serverInstance == "SpiritGolem" then
            AudioManager:playAudio(GameSound.SPIRIT_TITAN_HAMMER_SLAM, {
                position = v9
            })
        elseif serverInstance == "VoidGolem" then
            AudioManager:playAudio(GameSound.VOID_TITAN_HAMMER_SLAM, {
                position = v9
            })
        else
            AudioManager:playAudio(GameSound.TITAN_HAMMER_SLAM, {
                position = v9
            })
        end
    end)
    v8:GetMarkerReachedSignal("slamImpact"):Connect(function() -- line: 192
        -- upvalues: p15 (copy), p16 (copy), v8 (copy), v9 (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
        if p15.gameEntity then
            local clone = ReplicatedStorage.Assets.Effects.GolemBossGroundSlam:Clone()

            clone.Position = v9
            clone.Parent = Workspace
            EffectUtil:playEffects({
                clone
            }, nil, {
                sizeMultiplier = 4,
                destroyAfterSec = 2.5
            })
            p15:playScreenShakeEffect(v9, {
                cycles = 20,
                magnitude = 2
            })
        end

        v8:AdjustSpeed(0)
        KnitClient.Controllers.GolemBossController:showDangerIndicators(p15:convertLayersIntoDangerPositions(p16.dangerBlockPositions))
        KnitClient.Controllers.GolemBossController:playShockwaveEffect(p16.dangerBlockPositions, nil, nil, p15.serverInstance)
    end)
end

function self.handlePillarSummonActionRequest(p17, p18) -- line: 216
    -- upvalues: AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), StatefulEntityUtil (copy), EffectUtil (copy)
    if p17.gameEntity and p17.gameEntity.Parent and not p17.isDead then
        KnitClient.Controllers.GolemBossController:showDangerIndicators(p17:convertLayersIntoDangerPositions(p18.dangerBlockPositions))

        if AnimationUtil:playAnimation(p17.gameEntity, GameAnimationUtil:getAssetId(AnimationType.GOLEM_BOSS_HAMMER_RAISE), {
            looped = false
        }) then
            local Position = StatefulEntityUtil:getGameEntityCFrame(p17.gameEntity).Position
            local serverInstance = p17.serverInstance

            if serverInstance ~= nil then
                serverInstance = serverInstance:GetAttribute("BossType")
            end

            if serverInstance == "SpiritGolem" then
                AudioManager:playAudio(GameSound.SPIRIT_TITAN_SUMMON_PILLARS, {
                    position = Position
                })
            elseif serverInstance == "VoidGolem" then
                AudioManager:playAudio(GameSound.VOID_TITAN_SUMMON_PILLARS, {
                    position = Position
                })
            else
                AudioManager:playAudio(GameSound.TITAN_SUMMON_PILLARS, {
                    position = Position
                })
            end

            task.delay(0.5, function() -- line: 246
                -- upvalues: p17 (copy), p18 (copy), RandomUtil (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
                if p18.pillarSummonLocations then
                    p17:playScreenShakeEffect(RandomUtil.fromList(unpack(p18.pillarSummonLocations)), {
                        magnitude = 1
                    })

                    local pillarSummonLocations2 = p18.pillarSummonLocations

                    local function v11(p19) -- line: 254
                        -- upvalues: ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
                        local clone = ReplicatedStorage.Assets.Effects.GolemBossGroundSlam:Clone()

                        clone.Position = p19
                        clone.Parent = Workspace
                        EffectUtil:playEffects({
                            clone
                        }, nil, {
                            sizeMultiplier = 1.5,
                            destroyAfterSec = 2.5
                        })
                    end

                    for v12, v13 in pillarSummonLocations2 do
                        v11(v13, v12 - 1, pillarSummonLocations2)
                    end
                end

                KnitClient.Controllers.GolemBossController:playShockwaveEffect(p18.dangerBlockPositions, nil, true, p17.serverInstance)
            end)
        end

        return
    end

    return nil
end

function self.onStateEnter(p20, p21) -- line: 272
    -- upvalues: GolemBossState (copy)
    if not p20.gameEntity or not p20.gameEntity.Parent or p20.isDead then
        return nil
    elseif p21 == GolemBossState.SPAWNING then
        p20:onEnterSpawningState()
    end

    if p21 == GolemBossState.IDLE then
        p20:onEnterIdleState()
    end

    if p21 == GolemBossState.ROTATING then
        p20:onEnterRotatingState()
    end

    if p21 == GolemBossState.PATROL then
        p20:onEnterPatrolState()
    end
end

function self.onEnterPatrolState(p22) -- line: 290
    -- upvalues: AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GOLEM_FOOTSTEP_SOUNDS (copy), GROUND_Y_OFFSET (copy), SpiritGolemBossConstants (copy), VoidGolemBossConstants (copy)
    if p22.gameEntity and p22.gameEntity.Parent and not p22.isDead then
        local v15 = AnimationUtil:playAnimation(p22.gameEntity, GameAnimationUtil:getAssetId(AnimationType.GOLEM_BOSS_MOVE), {
            looped = true
        })

        if v15 then
            local v16 = p22.gameEntity:GetPivot().Position + GROUND_Y_OFFSET
            local serverInstance = p22.serverInstance

            if serverInstance ~= nil then
                serverInstance = serverInstance:GetAttribute("BossType")
            end

            local v17 = if serverInstance == "SpiritGolem" then SpiritGolemBossConstants.SPIRIT_GOLEM_FOOTSTEP_SOUNDS elseif serverInstance == "VoidGolem" then VoidGolemBossConstants.VOID_GOLEM_FOOTSTEP_SOUNDS else GOLEM_FOOTSTEP_SOUNDS

            v15:GetMarkerReachedSignal("leftFootImpact"):Connect(function() -- line: 314
                -- upvalues: p22 (copy), v16 (copy), v17 (copy), RandomUtil (copy), AudioManager (copy)
                AudioManager:playAudio(RandomUtil.fromList(unpack(v17)), {
                    position = v16
                })
                p22:playScreenShakeEffect(v16, {
                    magnitude = 0.5
                })
            end)
            v15:GetMarkerReachedSignal("rightFootImpact"):Connect(function() -- line: 324
                -- upvalues: p22 (copy), v16 (copy), v17 (copy), RandomUtil (copy), AudioManager (copy)
                AudioManager:playAudio(RandomUtil.fromList(unpack(v17)), {
                    position = v16
                })
                p22:playScreenShakeEffect(v16, {
                    magnitude = 0.5
                })
            end)
        end

        return
    end

    return nil
end

function self.onEnterSpawningState(p23) -- line: 336
    -- upvalues: AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), StatefulEntityUtil (copy)
    if not (p23.gameEntity and p23.gameEntity.Parent) then
        return nil
    end

    local v20 = AnimationUtil:playAnimation(p23.gameEntity, GameAnimationUtil:getAssetId(AnimationType.GOLEM_BOSS_SPAWN), {
        looped = false
    })

    task.delay(0.5, function() -- line: 345
        -- upvalues: p23 (copy), StatefulEntityUtil (copy)
        if not p23.gameEntity or not p23.gameEntity.Parent or p23.isDead then
            return nil
        end

        StatefulEntityUtil:showStatefulEntity(p23.gameEntity)
    end)

    if v20 then
        v20:GetMarkerReachedSignal("spawnComplete"):Connect(function() -- line: 352
            -- upvalues: p23 (copy), AudioManager (copy), GameSound (copy), StatefulEntityUtil (copy)
            if not p23.gameEntity or not p23.gameEntity.Parent or p23.isDead then
                return nil
            end

            local Position = StatefulEntityUtil:getGameEntityCFrame(p23.gameEntity).Position

            AudioManager:playAudio(GameSound.TITAN_IDLE_SPAWN, {
                position = Position
            })
            p23:playScreenShakeEffect(Position, {
                magnitude = 4
            })
        end)
    end
end

function self.onEnterIdleState(p24) -- line: 367
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    if not p24.gameEntity or not p24.gameEntity.Parent or p24.isDead then
        return nil
    end

    AnimationUtil:playAnimation(p24.gameEntity, GameAnimationUtil:getAssetId(AnimationType.GOLEM_BOSS_IDLE), {
        looped = true
    })
end

function self.onEnterRotatingState(p25) -- line: 375
    -- upvalues: AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GOLEM_FOOTSTEP_SOUNDS (copy), GROUND_Y_OFFSET (copy)
    if p25.gameEntity and p25.gameEntity.Parent and not p25.isDead then
        local v21 = AnimationUtil:playAnimation(p25.gameEntity, GameAnimationUtil:getAssetId(AnimationType.GOLEM_BOSS_MOVE), {
            looped = true
        })

        if v21 then
            local v22 = p25.gameEntity:GetPivot().Position + GROUND_Y_OFFSET

            v21:GetMarkerReachedSignal("leftFootImpact"):Connect(function() -- line: 385
                -- upvalues: p25 (copy), v22 (copy), RandomUtil (copy), AudioManager (copy), GOLEM_FOOTSTEP_SOUNDS (copy)
                AudioManager:playAudio(RandomUtil.fromList(unpack(GOLEM_FOOTSTEP_SOUNDS)), {
                    position = v22
                })
                p25:playScreenShakeEffect(v22, {
                    magnitude = 0.5
                })
            end)
            v21:GetMarkerReachedSignal("rightFootImpact"):Connect(function() -- line: 395
                -- upvalues: p25 (copy), v22 (copy), RandomUtil (copy), AudioManager (copy), GOLEM_FOOTSTEP_SOUNDS (copy)
                AudioManager:playAudio(RandomUtil.fromList(unpack(GOLEM_FOOTSTEP_SOUNDS)), {
                    position = v22
                })
                p25:playScreenShakeEffect(v22, {
                    magnitude = 0.5
                })
            end)
        end

        return
    end

    return nil
end

function self.playScreenShakeEffect(p26, p27, p28) -- line: 407
    -- upvalues: KnitClient (copy), Players (copy), GOLEM_SCREEN_SHAKE_THRESHOLD (copy), StatefulEntityUtil (copy)
    if not (p26.gameEntity and p26.gameEntity.Parent) then
        return nil
    end

    local v25 = StatefulEntityUtil:localPlayerDistanceFromEntity(p26.gameEntity)

    if v25 ~= 0 and v25 == v25 then
        v25 = v25 and v25 <= GOLEM_SCREEN_SHAKE_THRESHOLD
    end

    local Character, v26

    if v25 == 0 then
        v26 = true
    elseif v25 == v25 and v25 then
        Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        v26 = false
    else
        v26 = true
    end

    if v26 then
        return
    end

    if not Character then
        return nil
    end

    local Unit = (Character - p27).Unit

    KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), Unit, p28)
end

function self.onStateExit(_, _) -- line: 431
end

function self.onEntityDamaged(_, _, _) -- line: 433
end

function self.onEntityDeath(p34) -- line: 435
    -- upvalues: Flamework (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), StatefulEntityHpBarBillboard (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), StatefulEntityUtil (copy)
    p34.isDead = true

    if not (p34.gameEntity and p34.gameEntity.Parent) then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp({
        app = StatefulEntityHpBarBillboard,
        appId = "StatefulEntityHpBarBillboard_" .. tostring(p34.entityUUID)
    })

    local Position = StatefulEntityUtil:getGameEntityCFrame(p34.gameEntity).Position

    task.spawn(function() -- line: 449
        -- upvalues: KnitClient (copy)
        local n1 = 0

        while n1 <= 4 do
            n1 += 1
            KnitClient.Controllers.GolemBossController:hideAllBlockDangerIndicators()
            task.wait(0.5)
        end
    end)
    task.delay(0.8, function() -- line: 461
        -- upvalues: p34 (copy), Position (copy), AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local v28 = AnimationUtil:playAnimation(p34.gameEntity, GameAnimationUtil:getAssetId(AnimationType.GOLEM_BOSS_DEATH), {
            looped = false
        })

        if v28 then
            v28:GetMarkerReachedSignal("bodyImpact"):Connect(function() -- line: 467
                -- upvalues: v28 (copy), p34 (copy), Position (copy), AudioManager (copy), GameSound (copy)
                v28:AdjustSpeed(0)

                local serverInstance = p34.serverInstance

                if serverInstance ~= nil then
                    serverInstance = serverInstance:GetAttribute("BossType")
                end

                if serverInstance == "SpiritGolem" then
                    AudioManager:playAudio(GameSound.SPIRIT_TITAN_DEATH_2, {
                        position = Position
                    })
                elseif serverInstance == "VoidGolem" then
                    AudioManager:playAudio(GameSound.VOID_TITAN_DEATH_2, {
                        position = Position
                    })
                else
                    AudioManager:playAudio(GameSound.TITAN_DEATH_2, {
                        position = Position
                    })
                end

                p34:playScreenShakeEffect(Position, {
                    magnitude = 4
                })
            end)
        end
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("StatefulEntityHpBarBillboard_" .. tostring(p34.entityUUID))
    task.delay(5, function() -- line: 499
        -- upvalues: p34 (copy)
        local gameEntity = p34.gameEntity

        if gameEntity ~= nil then
            gameEntity = gameEntity:Destroy()
        end

        return gameEntity
    end)
end

function self.convertLayersIntoDangerPositions(_, p36) -- line: 507
    local t6 = {}

    for _, v30 in p36 do
        for _, v31 in v30 do
            table.insert(t6, v31)
        end
    end

    return t6
end

function self.getGolemModel(p37) -- line: 516
    return p37.gameEntity
end

return {
    GolemBossClient = self
}
