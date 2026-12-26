-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, RandomUtil, AudioManager = out.AnimationUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "game", "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "golem-boss", "golem-boss-constants")
local GOLEM_CLIENT_SOUND_DELAY, GOLEM_HAMMER_RAISE_DURATION, GOLEM_TURN_DURATION, GolemBossAction = v1.GOLEM_CLIENT_SOUND_DELAY, v1.GOLEM_HAMMER_RAISE_DURATION, v1.GOLEM_TURN_DURATION, v1.GolemBossAction
local GolemBossState, GROUND_Y_OFFSET = v1.GolemBossState, v1.GROUND_Y_OFFSET
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local GolemBossClient = RuntimeLib.import(script, script.Parent, "golem-boss-client").GolemBossClient
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "BhaaBossClient"
    end,
    __index = GolemBossClient
})

self.__index = self

function self.new(...) -- line: 41
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 45
    -- upvalues: GolemBossClient (copy)
    GolemBossClient.constructor(p1, ...)
end

function self.createGameEntity(p2, p3) -- line: 48
    -- upvalues: default (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), StatefulEntityTag (copy), StatefulEntityUtil (copy)
    local clone = ReplicatedStorage.Assets.Misc.Bhaa:Clone()
    local v4 = clone:WaitForChild("RootPart", 5)

    if not v4 then
        default.Warn("Timed out waiting for " .. clone:GetFullName() .. ".RootPart")

        return nil
    end

    v4.Anchored = true
    StatefulEntityUtil:setEntityIgnoreQuery(clone)
    StatefulEntityUtil:setClientEntityNotCollidable(clone)
    clone:PivotTo(p3 + Vector3.new(0, 1, 0))
    p2.gameEntity = clone
    p2.gameEntity:AddTag("GameEntity_" .. StatefulEntityTag.BHAA)
    StatefulEntityUtil:hideStatefulEntity(p2.gameEntity)
    clone.Parent = Workspace
    CollectionService:AddTag(clone, "Bhaa")
    p2:registerClientGameEntity(clone)
end

function self.onStateEnter(p4, p5) -- line: 73
    -- upvalues: GolemBossState (copy), StatefulEntityUtil (copy)
    if not p4.gameEntity or not p4.gameEntity.Parent or p4.isDead then
        return nil
    elseif p5 == GolemBossState.SPAWNING then
        StatefulEntityUtil:showStatefulEntity(p4.gameEntity)
        p4:onEnterSpawningState()
    end

    if p5 == GolemBossState.IDLE then
        p4:onEnterIdleState()
    end

    if p5 == GolemBossState.ROTATING then
        p4:onEnterRotatingState()
    end

    if p5 == GolemBossState.PATROL then
        p4:onEnterIdleState()
    end
end

function self.handleActionRequest(p6, p7, p8) -- line: 92
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy), GOLEM_TURN_DURATION (copy), GolemBossAction (copy), StatefulEntityUtil (copy)
    if not p6.gameEntity or not p6.gameEntity.Parent or p6.isDead then
        return nil
    end

    if p7 == GolemBossAction.FIST_SLAM then
        p6:handleFistSlamActionRequest(p8)
    elseif p7 == GolemBossAction.HAMMER_SLAM then
        p6:handleHammerSlamActionRequest(p8)
    elseif p7 == GolemBossAction.PILLAR_SUMMON then
        p6:handlePillarSummonActionRequest(p8)
    elseif p7 == GolemBossAction.SKORP_SUMMON then
        AnimationUtil:playAnimation(p6.gameEntity, GameAnimationUtil:getAssetId(AnimationType.BHAA_SUMMON))
    elseif p7 == GolemBossAction.PATROL_TURN then
        StatefulEntityUtil:rotateTo(p6.gameEntity, p8.turnPosition, GOLEM_TURN_DURATION)

        local v6 = AnimationUtil:playAnimation(p6.gameEntity, GameAnimationUtil:getAssetId(AnimationType.BHAA_MOVEMENT), {
            looped = true
        })

        task.delay(1.8, function() -- line: 117
            -- upvalues: p6 (copy), v6 (copy)
            if v6 ~= nil then
                v6:Stop()
            end

            p6:onEnterIdleState()
        end)
    end
end

function self.onEnterIdleState(p9) -- line: 126
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    if not p9.gameEntity or not p9.gameEntity.Parent or p9.isDead then
        return nil
    else
        local track = p9.track

        if track ~= nil then
            track:Stop()
        end
    end

    p9.track = AnimationUtil:playAnimation(p9.gameEntity, GameAnimationUtil:getAssetId(AnimationType.BHAA_IDLE), {
        looped = true
    })
end

function self.swing(p10, _) -- line: 138
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    if p10.gameEntity and p10.gameEntity.Parent and not p10.isDead then
        local v8 = AnimationUtil:playAnimation(p10.gameEntity, GameAnimationUtil:getAssetId(AnimationType.ANUBIS_ATTACK))

        if v8 ~= nil then
            v8:AdjustSpeed(0.25)
        end

        return
    end

    return nil
end

function self.handleFistSlamActionRequest(p12, p13) -- line: 148
    -- upvalues: AnimationUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GOLEM_CLIENT_SOUND_DELAY (copy), GOLEM_TURN_DURATION (copy), GameSound (copy), StatefulEntityUtil (copy), EffectUtil (copy)
    if not p12.gameEntity or not p12.gameEntity.Parent or p12.isDead then
        return nil
    end

    StatefulEntityUtil:rotateTo(p12.gameEntity, p13.slamPosition, GOLEM_TURN_DURATION):andThen(function() -- line: 153
        -- upvalues: p12 (copy), p13 (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GOLEM_CLIENT_SOUND_DELAY (copy), GameSound (copy), EffectUtil (copy)
        task.delay(GOLEM_CLIENT_SOUND_DELAY, function() -- line: 155
            -- upvalues: p13 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.BHAA_GRUNT_1, {
                position = p13.slamPosition
            })
        end)

        local v9 = AnimationUtil:playAnimation(p12.gameEntity, GameAnimationUtil:getAssetId(AnimationType.BHAA_ATTACK))

        if v9 ~= nil then
            v9:AdjustSpeed(0.5)
        end

        KnitClient.Controllers.GolemBossController:showDangerIndicators(p12:convertLayersIntoDangerPositions(p13.dangerBlockPositions))

        if v9 then
            task.delay(1, function() -- line: 168
                -- upvalues: v9 (copy), p12 (copy), p13 (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
                if v9 ~= nil then
                    v9:AdjustSpeed(1)
                end

                KnitClient.Controllers.GolemBossController:playShockwaveEffect(p13.dangerBlockPositions, nil, nil, p12.serverInstance)

                local clone = ReplicatedStorage.Assets.Effects.GolemBossOverheadSlam:Clone()

                clone.Position = p13.slamPosition

                for v10, child in (clone:GetChildren()) do
                    local _ = v10 - 1

                    if child:IsA("BasePart") then
                        child.Position = p13.slamPosition
                    end
                end

                clone.Parent = Workspace
                EffectUtil:playEffects({
                    clone
                }, nil, {
                    destroyAfterSec = 2.5
                })
                p12:playScreenShakeEffect(p13.slamPosition, {
                    magnitude = 2
                })
            end)
        end
    end)
end

function self.handleHammerSlamActionRequest(p14, p15) -- line: 200
    -- upvalues: AnimationUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GROUND_Y_OFFSET (copy), GameSound (copy), EffectUtil (copy)
    if not (p14.gameEntity and p14.gameEntity.Parent) then
        return nil
    end

    local v11 = AnimationUtil:playAnimation(p14.gameEntity, GameAnimationUtil:getAssetId(AnimationType.BHAA_ROCKWAVE))

    if v11 ~= nil then
        v11:AdjustSpeed(0.7)
    end

    if not v11 then
        return
    end

    local v12 = p14.gameEntity:GetPivot().Position + GROUND_Y_OFFSET

    AudioManager:playAudio(GameSound.BHAA_GRUNT_2, {
        position = v12
    })
    task.delay(0.5, function() -- line: 220
        -- upvalues: p14 (copy), p15 (copy), KnitClient (copy)
        KnitClient.Controllers.GolemBossController:showDangerIndicators(p14:convertLayersIntoDangerPositions(p15.dangerBlockPositions))
    end)
    task.delay(1.5, function() -- line: 224
        -- upvalues: p14 (copy), p15 (copy), v12 (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
        if p14.gameEntity then
            local clone = ReplicatedStorage.Assets.Effects.GolemBossGroundSlam:Clone()

            clone.Position = v12
            clone.Parent = Workspace
            EffectUtil:playEffects({
                clone
            }, nil, {
                sizeMultiplier = 4,
                destroyAfterSec = 2.5
            })
            p14:playScreenShakeEffect(v12, {
                cycles = 20,
                magnitude = 2
            })
        end

        KnitClient.Controllers.GolemBossController:playShockwaveEffect(p15.dangerBlockPositions, nil, nil, p14.serverInstance)
    end)
end

function self.handlePillarSummonActionRequest(p16, p17) -- line: 244
    -- upvalues: AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GOLEM_HAMMER_RAISE_DURATION (copy), GameSound (copy), StatefulEntityUtil (copy), EffectUtil (copy)
    local v13

    if not p16.gameEntity or not p16.gameEntity.Parent or p16.isDead then
        return nil
    else
        KnitClient.Controllers.GolemBossController:showDangerIndicators(p16:convertLayersIntoDangerPositions(p17.dangerBlockPositions))
        v13 = AnimationUtil:playAnimation(p16.gameEntity, GameAnimationUtil:getAssetId(AnimationType.BHAA_ROCKSPIKE))

        if v13 ~= nil then
            v13:AdjustSpeed(1)
        end
    end

    if not v13 then
        return
    end

    local Position = StatefulEntityUtil:getGameEntityCFrame(p16.gameEntity).Position
    local serverInstance = p16.serverInstance

    if serverInstance ~= nil then
        serverInstance:GetAttribute("BossType")
    end

    AudioManager:playAudio(GameSound.BHAA_SPIKE_WARMUP, {
        position = Position
    })
    task.delay(GOLEM_HAMMER_RAISE_DURATION, function() -- line: 266
        -- upvalues: p16 (copy), p17 (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        if not p16.gameEntity or not p16.gameEntity.Parent or p16.isDead then
            return nil
        end

        KnitClient.Controllers.GolemBossController:playShockwaveEffect(p17.dangerBlockPositions, nil, nil, p16.serverInstance)

        if p17.pillarSummonLocations then
            p16:playScreenShakeEffect(RandomUtil.fromList(unpack(p17.pillarSummonLocations)), {
                magnitude = 1
            })

            local pillarSummonLocations2 = p17.pillarSummonLocations

            local function v16(p18) -- line: 281
                -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                local clone = ReplicatedStorage.Assets.Effects.GolemBossGroundSlam:Clone()

                clone.Position = p18
                clone.Parent = Workspace
                EffectUtil:playEffects({
                    clone
                }, nil, {
                    sizeMultiplier = 1.5,
                    destroyAfterSec = 2.5
                })
                AudioManager:playAudio(GameSound.BHAA_SPIKE, {
                    position = p18
                })
            end

            for v17, v18 in pillarSummonLocations2 do
                v16(v18, v17 - 1, pillarSummonLocations2)
            end
        end

        if p17.pillarSummonLocations then
            p16:handleLegSpike(p17.pillarSummonLocations)
        end
    end)
end

function self.onEnterSpawningState(p19) -- line: 304
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), StatefulEntityUtil (copy)
    if not (p19.gameEntity and p19.gameEntity.Parent) then
        return nil
    end

    local v19 = AnimationUtil:playAnimation(p19.gameEntity, GameAnimationUtil:getAssetId(AnimationType.BHAA_SPAWN), {
        looped = false
    })

    if v19 ~= nil then
        v19:AdjustSpeed(0.4)
    end

    task.delay(0.5, function() -- line: 317
        -- upvalues: p19 (copy), StatefulEntityUtil (copy)
        if not p19.gameEntity or not p19.gameEntity.Parent or p19.isDead then
            return nil
        end

        StatefulEntityUtil:showStatefulEntity(p19.gameEntity)
    end)

    if v19 then
        task.delay(1, function() -- line: 324
            -- upvalues: p19 (copy), AudioManager (copy), Players (copy), GameSound (copy), StatefulEntityUtil (copy)
            local Position, Character

            if not p19.gameEntity or not p19.gameEntity.Parent or p19.isDead then
                return nil
            else
                Position = StatefulEntityUtil:getGameEntityCFrame(p19.gameEntity).Position
                Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character.PrimaryPart

                    if Character ~= nil then
                        Character = Character.Position
                    end
                end
            end

            if Character and (Players.LocalPlayer.Character.PrimaryPart.Position - Position).Magnitude < 350 then
                AudioManager:playAudio(GameSound.BHAA_SPAWN)
            end

            p19:playScreenShakeEffect(Position, {
                magnitude = 4
            })
        end)
    end
end

function self.onEnterRotatingState(p20) -- line: 351
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    if not p20.gameEntity or not p20.gameEntity.Parent or p20.isDead then
        return nil
    else
        local track = p20.track

        if track ~= nil then
            track:Stop()
        end
    end

    p20.track = AnimationUtil:playAnimation(p20.gameEntity, GameAnimationUtil:getAssetId(AnimationType.BHAA_MOVEMENT), {
        looped = true
    })
end

function self.onEntityDeath(p21) -- line: 363
    -- upvalues: Flamework (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), StatefulEntityHpBarBillboard (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), StatefulEntityUtil (copy)
    p21.isDead = true

    if not (p21.gameEntity and p21.gameEntity.Parent) then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp({
        app = StatefulEntityHpBarBillboard,
        appId = "StatefulEntityHpBarBillboard_" .. tostring(p21.entityUUID)
    })

    local Position = StatefulEntityUtil:getGameEntityCFrame(p21.gameEntity).Position

    task.spawn(function() -- line: 377
        -- upvalues: KnitClient (copy)
        local n1 = 0

        while n1 <= 4 do
            n1 += 1
            KnitClient.Controllers.GolemBossController:hideAllBlockDangerIndicators()
            task.wait(0.5)
        end
    end)
    task.delay(0.8, function() -- line: 389
        -- upvalues: p21 (copy), Position (copy), AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local v23 = AnimationUtil:playAnimation(p21.gameEntity, GameAnimationUtil:getAssetId(AnimationType.BHAA_DEATH), {
            looped = false
        })

        if v23 then
            task.delay(2, function() -- line: 395
                -- upvalues: v23 (copy), p21 (copy), Position (copy), AudioManager (copy), GameSound (copy)
                v23:AdjustSpeed(0)

                local serverInstance = p21.serverInstance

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

                p21:playScreenShakeEffect(Position, {
                    magnitude = 4
                })
            end)
        end
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("StatefulEntityHpBarBillboard_" .. tostring(p21.entityUUID))
    task.delay(5, function() -- line: 427
        -- upvalues: p21 (copy)
        local gameEntity = p21.gameEntity

        if gameEntity ~= nil then
            gameEntity = gameEntity:Destroy()
        end

        return gameEntity
    end)
end

function self.handleLegSpike(_, p23) -- line: 435
    -- upvalues: RuntimeLib (copy), RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local function v25(p24) -- line: 436
        -- upvalues: RuntimeLib (copy), RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local Children = ReplicatedStorage.Assets.Effects.BhaaSpike:GetChildren()
        local clone = RandomUtil.fromList(unpack(Children)):Clone()

        clone.Size *= 0.75

        local v26 = Vector3.FromNormalId(Enum.NormalId.Top) * (clone.Size.Y / 2 - 1)
        local v27 = Vector3.FromNormalId(Enum.NormalId.Bottom) * (clone.Size.Y / 2)
        local v28 = CFrame.new(p24)

        clone.Anchored = true
        clone:PivotTo(v28 + v27)
        clone.Parent = Workspace

        local clone2 = ReplicatedStorage.Assets.Effects.DustLandEffect:Clone()

        clone2:PivotTo(v28)
        clone2.Parent = Workspace

        local v29 = EffectUtil:enableInstanceEffect(clone2)

        AudioManager:playAudio(GameSound.FALLING_ROCKS, {
            volumeMultiplier = 2,
            rollOffMaxDistance = 150,
            position = v28.Position
        })
        task.wait(1)
        v29:DoCleaning()
        RuntimeLib.Promise.defer(function() -- line: 467
            -- upvalues: clone (copy), v26 (copy), v27 (copy), v28 (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.SPIKE_ERUPT, {
                volumeMultiplier = 2,
                rollOffMaxDistance = 150,
                position = v28.Position
            })

            local v30 = TweenService:Create(clone, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {
                CFrame = v28 + v26
            })

            v30:Play()
            v30.Completed:Wait()
            task.wait(0.7)

            local v31 = TweenService:Create(clone, TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {
                CFrame = v28 + v27
            })

            v31:Play()
            v31.Completed:Wait()
            clone:Destroy()
        end)
    end

    local function v32(p25) -- line: 488
        -- upvalues: v25 (copy)
        task.spawn(function() -- line: 489
            -- upvalues: p25 (copy), v25 (copy)
            v25(p25)
        end)
    end

    for v33, v34 in p23 do
        local _ = v33 - 1

        task.spawn(function() -- line: 489
            -- upvalues: v25 (copy), v34 (copy)
            v25(v34)
        end)
    end
end

return {
    BhaaBossClient = self
}
