-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, RandomUtil, AudioManager = out.AnimationUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutQuad = v1.Linear, v1.OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "game", "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "golden-goose", "golden-goose-constants")
local GoldenGooseConstants, GooseBossAction, GooseBossState = v2.GoldenGooseConstants, v2.GooseBossAction, v2.GooseBossState
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "golem-boss", "golem-boss-constants")
local GOLEM_SCREEN_SHAKE_THRESHOLD, GOLEM_TURN_DURATION = v3.GOLEM_SCREEN_SHAKE_THRESHOLD, v3.GOLEM_TURN_DURATION
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatefulEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity").StatefulEntity
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local t1 = {
    [0] = AnimationType.CRAB_BOSS_CLAW_ATTACK,
    [0.8726646259971648] = AnimationType.CRAB_BOSS_STAB_50,
    [1.5707963267948966] = AnimationType.CRAB_BOSS_STAB_90,
    [2.2689280275926285] = AnimationType.CRAB_BOSS_STAB_130,
    [4.014257279586958] = AnimationType.CRAB_BOSS_STAB_230,
    [4.71238898038469] = AnimationType.CRAB_BOSS_STAB_270,
    [5.410520681182422] = AnimationType.CRAB_BOSS_STAB_310,
    [6.283185307179586] = AnimationType.CRAB_BOSS_CLAW_ATTACK
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 55
        return "GooseBossClient"
    end,
    __index = StatefulEntity
})

self.__index = self

function self.new(...) -- line: 61
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 65
    -- upvalues: Maid (copy), GooseBossState (copy), StatefulEntity (copy), StatefulEntityTag (copy)
    StatefulEntity.constructor(p1, GooseBossState.SPAWNING, StatefulEntityTag.GOOSE_BOSS, p2, p3)
    p1.isDead = false
    p1.stateMaid = Maid.new()
    p1.activePoisonBlocks = {}
    p1.serverInstance = p4
    p1:createEntityHealthbar()
end

function self.createEntityHealthbar(p5) -- line: 74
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

function self.createGameEntity(p6, p7) -- line: 86
    -- upvalues: default (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), StatefulEntityUtil (copy)
    local clone = ReplicatedStorage.Assets.Misc.GooseBoss:Clone()
    local v7 = clone:WaitForChild("RootPart", 5)

    if not v7 then
        default.Warn("Timed out waiting for " .. clone:GetFullName() .. ".RootPart")

        return nil
    end

    v7.Anchored = true
    StatefulEntityUtil:setEntityIgnoreQuery(clone)
    StatefulEntityUtil:setClientEntityNotCollidable(clone)

    local BoundingBox, BoundingBox2 = clone:GetBoundingBox()
    local v8 = BoundingBox - BoundingBox2 / 2 * Vector3.new(0, 1, 0)

    clone:PivotTo(p7 + Vector3.new(0, (clone.PrimaryPart.CFrame - v8.Position).Y, 0))
    p6.gameEntity = clone
    StatefulEntityUtil:hideStatefulEntity(p6.gameEntity)
    clone.Parent = Workspace
    CollectionService:AddTag(clone, "VisualGooseBoss")
    p6.gooseModel = ReplicatedStorage.Assets.Misc.GoldenGoose:Clone()
    p6.gooseModel.Parent = Workspace

    local Descendants = p6.gooseModel:GetDescendants()

    local function v9(p8) -- line: 119
        if p8:IsA("ParticleEmitter") then
            p8.Enabled = false
        end

        if p8:IsA("Trail") then
            p8.Enabled = false
        end
    end

    for v10, v11 in Descendants do
        local _ = v10 - 1

        if v11:IsA("ParticleEmitter") then
            v11.Enabled = false
        end

        if v11:IsA("Trail") then
            v11.Enabled = false
        end
    end

    GameAnimationUtil:playAnimation(p6.gooseModel, AnimationType.GOLDEN_GOOSE_IDLE, {
        looped = true
    })

    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 134
        -- upvalues: p6 (copy), clone (copy), connection (ref)
        local cage_mesh = clone:FindFirstChild("cage_mesh")

        if cage_mesh ~= nil then
            cage_mesh = cage_mesh:FindFirstChild("GoosePosition")
        end

        if cage_mesh then
            local gooseModel = p6.gooseModel

            if gooseModel ~= nil then
                gooseModel = gooseModel.Parent
            end

            if gooseModel then
                p6.gooseModel:PivotTo(cage_mesh.CFrame)

                return
            end

            connection:Disconnect()
        end

        return nil
    end)
    p6.activePoisonBlocks = {}
    p6:registerClientGameEntity(clone)
end

function self.handleActionRequest(p9, p10, p11) -- line: 156
    -- upvalues: GooseBossAction (copy)
    if not p9.gameEntity or not p9.gameEntity.Parent or p9.isDead then
        return nil
    end

    if p10 == GooseBossAction.FLIP_GROUND then
        p9:handleFlipGroundActionRequest(p11)
    elseif p10 == GooseBossAction.MISSILE_BARRAGE then
        p9:handleBarrage(p11)
    elseif p10 == GooseBossAction.UNBURROW then
        p9:handleUnburrow()
    elseif p10 == GooseBossAction.BASIC_ATTACK then
        p9:handleBasicAttack(p11)
    end
end

function self.handleBasicAttack(p12, p13) -- line: 172
    -- upvalues: AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), StatefulEntityUtil (copy), t1 (copy)
    if not p12.gameEntity then
        return nil
    end

    local Position = p13.target:GetPivot().Position
    local v12 = StatefulEntityUtil:getEntityFloorCFrame(p12.gameEntity)
    local v13 = v12 - v12.Position
    local v14 = Position - v12.Position
    local v15 = v13:Inverse() * v14
    local v16 = 6.283185307179586 - math.atan2(v15.Z, v15.X) % 6.283185307179586
    local t6

    for v17, v18 in t1 do
        if not t6 or math.abs(v17 - v16) < math.abs(t6.angle - v16) then
            t6 = {
                angle = v17,
                animation = v18
            }
        end
    end

    if not t6 then
        return nil
    end

    AudioManager:playAudio(if t6.animation == AnimationType.CRAB_BOSS_CLAW_ATTACK then GameSound.CRAB_BOSS_CLAW_ATTACK else GameSound.CRAB_BOSS_STAB_ATTACK, {
        position = p12.gameEntity:GetPivot().Position
    })
    AnimationUtil:playAnimation(p12.gameEntity, GameAnimationUtil:getAssetId(t6.animation), {
        looped = false
    })
end

function self.handleUnburrow(p14) -- line: 206
    -- upvalues: AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), StatefulEntityUtil (copy)
    local gameEntity = p14.gameEntity

    if gameEntity ~= nil then
        gameEntity = gameEntity.Parent
    end

    if not gameEntity then
        return nil
    end

    if p14.burrowLoopAudioPlayer then
        AudioManager:tweenAudioVolume(p14.burrowLoopAudioPlayer, 0, 1)
        task.delay(1, function() -- line: 217
            -- upvalues: p14 (copy)
            local burrowLoopAudioPlayer = p14.burrowLoopAudioPlayer

            if burrowLoopAudioPlayer ~= nil then
                burrowLoopAudioPlayer:Stop()
            end

            local burrowLoopAudioPlayer2 = p14.burrowLoopAudioPlayer

            if burrowLoopAudioPlayer2 ~= nil then
                burrowLoopAudioPlayer2:Destroy()
            end
        end)
    end

    AnimationUtil:playAnimation(p14.gameEntity, GameAnimationUtil:getAssetId(AnimationType.CRAB_BOSS_DIG_UP), {
        looped = false
    })
    AudioManager:playAudio(GameSound.CRAB_BOSS_BURROW_OUT, {
        position = p14.gameEntity:GetPivot().Position
    })
    StatefulEntityUtil:showStatefulEntity(p14.gameEntity)
    StatefulEntityUtil:showStatefulEntity(p14.gooseModel)
end

function self.handleBarrage(p15, p16) -- line: 237
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy), GoldenGooseConstants (copy)
    AnimationUtil:playAnimation(p15.gameEntity, GameAnimationUtil:getAssetId(AnimationType.CRAB_BOSS_BARRAGE_ATTACK), {
        looped = false
    })

    for _, v23 in p16.targets do
        local v24 = v23[1]

        for _, v25 in v23[2] do
            local v26 = GoldenGooseConstants.ACTION_BARRAGE_LAUNCH_TIMES[v25 + 1]

            task.delay(v26, function() -- line: 246
                -- upvalues: p15 (copy), v24 (copy)
                p15:launchMissile(v24)
            end)
        end
    end
end

function self.launchMissile(p17, p18) -- line: 252
    -- upvalues: RandomUtil (copy), AudioManager (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), BLOCK_SIZE (copy), GoldenGooseConstants (copy), GameSound (copy), StatefulEntityUtil (copy)
    if not p17.gameEntity then
        return nil
    end

    local v27 = StatefulEntityUtil:getGameEntityCFrame(p17.gameEntity)
    local v28 = v27 * Vector3.new(0, -3, 5)

    AudioManager:playAudio(RandomUtil.fromList(GameSound.CRAB_BOSS_LAUNCH_1, GameSound.CRAB_BOSS_LAUNCH_2, GameSound.CRAB_BOSS_LAUNCH_3, GameSound.CRAB_BOSS_LAUNCH_4), {
        position = v28
    })

    local clone = ReplicatedStorage.Assets.Effects.CrabMissile:Clone()

    clone.Position = v28
    clone.Parent = Workspace

    local v29 = (math.random() - 0.5) * 120
    local v30 = default2(GoldenGooseConstants.MISSILE_FLIGHT_TIME_SEC, Linear, function(p19) -- line: 266
        -- upvalues: p18 (copy), v27 (copy), v28 (copy), clone (copy), v29 (copy), BLOCK_SIZE (copy)
        local v31 = p19 - 0.5
        local v32 = math.pow(v31, 2) * math.sign(v31) / 0.5 + 0.5
        local Position = p18:GetPivot().Position
        local v33 = (math.sqrt(v32) - v32) / 0.25

        clone.Position = (v27 - v27.Position) * CFrame.Angles(0, 0, (math.rad(v29))) * Vector3.new(0, v33 * BLOCK_SIZE * 4.5, 0) + v28:Lerp(Position, v32)
    end)

    task.spawn(function() -- line: 280
        -- upvalues: v28 (copy), clone (copy), v30 (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
        v30:Wait()
        AudioManager:playAudio(RandomUtil.fromList(GameSound.CRAB_BOSS_IMPACT_1, GameSound.CRAB_BOSS_IMPACT_2, GameSound.CRAB_BOSS_IMPACT_3, GameSound.CRAB_BOSS_IMPACT_4), {
            position = v28
        })

        local Descendants = clone:GetDescendants()

        local function v38(p20) -- line: 287
            if p20:IsA("ParticleEmitter") then
                p20.Enabled = false
            end
        end

        for v39, v40 in Descendants do
            local _ = v39 - 1

            if v40:IsA("ParticleEmitter") then
                v40.Enabled = false
            end
        end

        clone.Transparency = 1
        task.delay(3, function() -- line: 296
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

function self.handleFlipGroundActionRequest(p21, p22) -- line: 301
    -- upvalues: BlockEngine (copy), AnimationUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BLOCK_SIZE (copy), GOLEM_TURN_DURATION (copy), GameSound (copy), StatefulEntityUtil (copy), EffectUtil (copy)
    if not p21.gameEntity or not p21.gameEntity.Parent or p21.isDead then
        return nil
    end

    StatefulEntityUtil:rotateTo(p21.gameEntity, p22.position, GOLEM_TURN_DURATION):andThen(function() -- line: 306
        -- upvalues: p21 (copy), p22 (copy), BlockEngine (copy), AnimationUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), BLOCK_SIZE (copy), GameSound (copy), EffectUtil (copy)
        if not p21.isDead and p21.gameEntity then
            p21.stateMaid:DoCleaning()
            AudioManager:playAudio(GameSound.CRAB_BOSS_FLIP_BUILDUP, {
                position = p21.gameEntity:GetPivot().Position
            })

            local v41 = AnimationUtil:playAnimation(p21.gameEntity, GameAnimationUtil:getAssetId(AnimationType.CRAB_BOSS_FLIP_GROUND), {
                looped = false
            })

            if v41 then
                v41:GetMarkerReachedSignal("digEnd"):Connect(function() -- line: 321
                    -- upvalues: p21 (copy), p22 (copy), BlockEngine (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), BLOCK_SIZE (copy), GameSound (copy), EffectUtil (copy)
                    if not p21.alive then
                        return nil
                    end

                    AudioManager:playAudio(GameSound.CRAB_BOSS_FLIP, {
                        position = p22.position
                    })

                    for _, v42 in p22.dangerBlockPositions do
                        if p21.activePoisonBlocks[v42] == nil then
                            p21.activePoisonBlocks[v42] = true

                            local clone = ReplicatedStorage.Assets.Effects.CrabPoisonParticle:Clone()

                            clone.Parent = Workspace
                            p21.deathMaid:GiveTask(clone)
                            clone.Position = BlockEngine:getWorldPosition(v42) + Vector3.new(0, BLOCK_SIZE / 2, 0)
                        end
                    end

                    local clone = ReplicatedStorage.Assets.Effects.GolemBossOverheadSlam:Clone()

                    clone.Position = p22.position

                    for v45, child in (clone:GetChildren()) do
                        local _ = v45 - 1

                        if child:IsA("BasePart") then
                            child.Position = p22.position
                        end
                    end

                    clone.Parent = Workspace
                    EffectUtil:playEffects({
                        clone
                    }, nil, {
                        destroyAfterSec = 2.5
                    })
                    p21:playScreenShakeEffect(p22.position, {
                        magnitude = 2
                    })
                end)
            end

            return
        end

        return nil
    end)
end

function self.onStateEnter(p23, p24) -- line: 366
    -- upvalues: GooseBossState (copy)
    if not p23.gameEntity or not p23.gameEntity.Parent or p23.isDead then
        return nil
    elseif p23.stateMaid then
        p23.stateMaid:DoCleaning()
    end

    if p24 == GooseBossState.SPAWNING then
        p23:onEnterSpawningState()
    end

    if p24 == GooseBossState.IDLE then
        p23:onEnterIdleState()
    end

    if p24 == GooseBossState.UNDERGROUND then
        p23:digUnderground()
    end

    if p24 == GooseBossState.ROTATING or p24 == GooseBossState.PATROL then
        p23:onEnterRotatingState()
    end
end

function self.digUnderground(p25) -- line: 387
    -- upvalues: AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GooseBossState (copy), GameSound (copy), StatefulEntityUtil (copy)
    if not (p25.gameEntity and p25.gameEntity.Parent) then
        return nil
    end

    local v47 = AnimationUtil:playAnimation(p25.gameEntity, GameAnimationUtil:getAssetId(AnimationType.CRAB_BOSS_DIG_DOWN), {
        looped = false
    })

    AudioManager:playAudio(GameSound.CRAB_BOSS_BURROW_IN, {
        position = p25.gameEntity:GetPivot().Position
    })
    p25.burrowLoopAudioPlayer = AudioManager:playAudioPlayer(GameSound.CRAB_BOSS_BURROW_LOOP, {
        looped = true,
        position = p25.gameEntity:GetPivot().Position
    })
    p25.deathMaid:GiveTask(function() -- line: 401
        -- upvalues: p25 (copy)
        local burrowLoopAudioPlayer = p25.burrowLoopAudioPlayer

        if burrowLoopAudioPlayer ~= nil then
            burrowLoopAudioPlayer:Stop()
        end
    end)

    if v47 ~= nil then
        v47.Stopped:Once(function() -- line: 409
            -- upvalues: p25 (copy), GooseBossState (copy), StatefulEntityUtil (copy)
            if not p25.gameEntity or p25.activeState ~= GooseBossState.UNDERGROUND then
                return nil
            end

            StatefulEntityUtil:hideStatefulEntity(p25.gameEntity)
            StatefulEntityUtil:hideStatefulEntity(p25.gooseModel)
        end)
    end
end

function self.onEnterSpawningState(p26) -- line: 418
    -- upvalues: AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), StatefulEntityUtil (copy)
    if not (p26.gameEntity and p26.gameEntity.Parent) then
        return nil
    end

    AudioManager:playAudio(GameSound.CRAB_BOSS_SPAWN_LOCAL, {
        position = p26.gameEntity:GetPivot().Position
    })
    AudioManager:playAudio(GameSound.CRAB_BOSS_SPAWN_GLOBAL, {
        rollOffMinDistance = 300,
        rollOffMaxDistance = 1500,
        volumeMultiplier = 0.75,
        position = p26.gameEntity:GetPivot().Position
    })
    AnimationUtil:playAnimation(p26.gameEntity, GameAnimationUtil:getAssetId(AnimationType.CRAB_BOSS_SPAWN), {
        looped = false
    })
    task.delay(0.5, function() -- line: 436
        -- upvalues: p26 (copy), StatefulEntityUtil (copy)
        if not p26.gameEntity or not p26.gameEntity.Parent or p26.isDead then
            return nil
        end

        StatefulEntityUtil:showStatefulEntity(p26.gameEntity)
    end)
end

function self.onEnterIdleState(p27) -- line: 443
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    if not p27.gameEntity or not p27.gameEntity.Parent or p27.isDead then
        return nil
    end

    AnimationUtil:playAnimation(p27.gameEntity, GameAnimationUtil:getAssetId(AnimationType.CRAB_BOSS_IDLE), {
        looped = true
    })
end

function self.onEnterRotatingState(p28) -- line: 451
    -- upvalues: AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), StatefulEntityUtil (copy)
    if p28.gameEntity and p28.gameEntity.Parent and not p28.isDead then
        local v48 = AnimationUtil:playAnimation(p28.gameEntity, GameAnimationUtil:getAssetId(AnimationType.CRAB_BOSS_WALK), {
            looped = true
        })

        p28.stateMaid:GiveTask(function() -- line: 458
            -- upvalues: v48 (copy)
            if v48 ~= nil then
                v48:Stop()
            end

            if v48 ~= nil then
                v48:Destroy()
            end
        end)

        if v48 then
            v48:GetMarkerReachedSignal("footstep"):Connect(function(p29) -- line: 470
                -- upvalues: p28 (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy), StatefulEntityUtil (copy)
                if not p28.gameEntity or p28.isDead then
                    return nil
                end

                local t7 = {
                    50, 90, 130, 230, 270, 310
                }
                local v49 = tonumber(p29)

                if v49 == nil then
                    return nil
                end

                local v51 = math.rad(t7[v49 + 1])
                local v52 = StatefulEntityUtil:getEntityFloorCFrame(p28.gameEntity) * (CFrame.Angles(0, v51, 0) * Vector3.new(0, 0, -8))

                AudioManager:playAudio(RandomUtil.fromList(GameSound.CRAB_BOSS_FOOTSTEP_1, GameSound.CRAB_BOSS_FOOTSTEP_2, GameSound.CRAB_BOSS_FOOTSTEP_3), {
                    position = v52
                })
            end)
        end

        return
    end

    return nil
end

function self.playScreenShakeEffect(p30, p31, p32) -- line: 491
    -- upvalues: KnitClient (copy), Players (copy), GOLEM_SCREEN_SHAKE_THRESHOLD (copy), StatefulEntityUtil (copy)
    if not (p30.gameEntity and p30.gameEntity.Parent) then
        return nil
    end

    local v53 = StatefulEntityUtil:localPlayerDistanceFromEntity(p30.gameEntity)

    if v53 ~= 0 and v53 == v53 then
        v53 = v53 and v53 <= GOLEM_SCREEN_SHAKE_THRESHOLD
    end

    local Character, v54

    if v53 == 0 then
        v54 = true
    elseif v53 == v53 and v53 then
        Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        v54 = false
    else
        v54 = true
    end

    if v54 then
        return
    end

    if not Character then
        return nil
    end

    local Unit = (Character - p31).Unit

    KnitClient.Controllers.ScreenShakeController:shake(Vector3.new(0, 0, 0), Unit, p32)
end

function self.onStateExit(_, _) -- line: 515
end

function self.onEntityDamaged(_, _, _) -- line: 517
end

function self.onEntityDeath(p38) -- line: 519
    -- upvalues: Flamework (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Linear (copy), OutQuad (copy), Workspace (copy), default2 (copy), StatefulEntityHpBarBillboard (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), StatefulEntityUtil (copy)
    p38.isDead = true

    if not (p38.gameEntity and p38.gameEntity.Parent) then
        return nil
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp({
        app = StatefulEntityHpBarBillboard,
        appId = "StatefulEntityHpBarBillboard_" .. tostring(p38.entityUUID)
    })

    local _ = StatefulEntityUtil:getGameEntityCFrame(p38.gameEntity).Position

    task.spawn(function() -- line: 533
        -- upvalues: KnitClient (copy)
        local n1 = 0

        while n1 <= 4 do
            n1 += 1
            KnitClient.Controllers.GolemBossController:hideAllBlockDangerIndicators()
            task.wait(0.5)
        end
    end)
    task.spawn(function() -- line: 544
        -- upvalues: p38 (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Linear (copy), OutQuad (copy), Workspace (copy), default2 (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local serverInstance = p38.serverInstance

        if serverInstance ~= nil then
            serverInstance = serverInstance:GetAttribute("Despawned")
        end

        local v56, v57

        if serverInstance == 0 then
            v57 = false
        elseif serverInstance ~= serverInstance or serverInstance == "" then
            v57 = false
        elseif serverInstance then
            v56 = serverInstance
            v57 = true
        else
            v57 = false
        end

        if not v57 then
            v56 = KnitClient.Controllers.GooseBossController:isGooseDespawned()
        end

        local v58, AudioManager2, CRAB_BOSS_BURROW_IN, t9, gameEntity

        if v56 ~= 0 and v56 == v56 and v56 ~= "" and v56 then
            v58 = AnimationUtil:playAnimation(p38.gameEntity, GameAnimationUtil:getAssetId(AnimationType.CRAB_BOSS_DIG_DOWN), {
                looped = false
            })
            AudioManager2 = AudioManager
            CRAB_BOSS_BURROW_IN = GameSound.CRAB_BOSS_BURROW_IN
            t9 = {}
            gameEntity = p38.gameEntity

            if gameEntity ~= nil then
                gameEntity = gameEntity:GetPivot().Position
            end

            t9.position = gameEntity
            AudioManager2:playAudio(CRAB_BOSS_BURROW_IN, t9)

            if v58 ~= nil then
                v58.Stopped:Once(function() -- line: 569
                    -- upvalues: p38 (copy), Workspace (copy)
                    local gameEntity = p38.gameEntity

                    if gameEntity ~= nil then
                        gameEntity:Destroy()
                    end

                    local GoldenGoose = Workspace:FindFirstChild("GoldenGoose")

                    if GoldenGoose ~= nil then
                        GoldenGoose:Destroy()
                    end
                end)
            end

            task.delay(5, function() -- line: 581
                -- upvalues: p38 (copy), Workspace (copy)
                local gameEntity = p38.gameEntity

                if gameEntity ~= nil then
                    gameEntity:Destroy()
                end

                local GoldenGoose = Workspace:FindFirstChild("GoldenGoose")

                if GoldenGoose ~= nil then
                    GoldenGoose:Destroy()
                end
            end)

            return nil
        end

        local v59 = AnimationUtil:playAnimation(p38.gameEntity, GameAnimationUtil:getAssetId(AnimationType.CRAB_BOSS_DEATH), {
            looped = false
        })
        local CRAB_BOSS_DEATH = GameSound.CRAB_BOSS_DEATH
        local gameEntity2 = p38.gameEntity

        if gameEntity2 ~= nil then
            gameEntity2 = gameEntity2:GetPivot().Position
        end

        AudioManager:playAudio(CRAB_BOSS_DEATH, {
            position = gameEntity2
        })

        if v59 then
            v59:GetMarkerReachedSignal("finish"):Connect(function() -- line: 608
                -- upvalues: v59 (copy), p38 (copy), Linear (copy), OutQuad (copy), default2 (copy)
                v59:AdjustSpeed(0)

                if p38.gameEntity then
                    local t11 = {}

                    for _, descendant in p38.gameEntity:GetDescendants() do
                        if descendant:IsA("BasePart") and descendant.Name ~= "cage_mesh" then
                            t11[descendant] = descendant.Transparency
                        end
                    end

                    default2(4, OutQuad, function(p39) -- line: 619
                        -- upvalues: t11 (copy)
                        for v60, v61 in t11 do
                            v60.Transparency = v61 * (1 - p39) + p39
                        end
                    end)

                    local cage_mesh = p38.gameEntity:FindFirstChild("cage_mesh")

                    if cage_mesh then
                        task.delay(3, function() -- line: 626
                            -- upvalues: cage_mesh (copy), Linear (copy), default2 (copy)
                            local Color = cage_mesh.Color

                            default2(0.5, Linear, function(p40) -- line: 628
                                -- upvalues: Color (copy), cage_mesh (copy)
                                cage_mesh.Transparency = p40
                                cage_mesh.Color = Color:Lerp(Color3.fromRGB(255, 215, 0), p40)
                            end)
                        end)
                    else
                        warn("No cage_mesh found in GooseBoss")
                    end
                end
            end)
        end
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("StatefulEntityHpBarBillboard_" .. tostring(p38.entityUUID))
    task.delay(10, function() -- line: 644
        -- upvalues: p38 (copy)
        local gameEntity = p38.gameEntity

        if gameEntity ~= nil then
            gameEntity:Destroy()
        end
    end)
end

return {
    GooseBossClient = self
}
