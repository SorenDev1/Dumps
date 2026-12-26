-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, ColorUtil, RandomUtil = out.AudioCategory, out.AnimationUtil, out.ColorUtil, out.RandomUtil
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, Signal = src.KnitClient, src.Signal
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "constants", "winter-event-scene-constants")
local BossAction, BossState, WINTER_BOSS_TAG = v1.BossAction, v1.BossState, v1.WINTER_BOSS_TAG
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local BossDamageHud = RuntimeLib.import(script, script.Parent, "ui", "boss-damage-hud").BossDamageHud
local v2 = ColorSequence.new(ColorUtil.hexColor(7793650), ColorUtil.hexColor(610681))
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 72
        return "WinterBossController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 78
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 82
    -- upvalues: Signal (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "WinterBossController"
    p1.propsDestroyed = false
    p1.damageScores = {}
    p1.damageScoresChanged = Signal.new()
end

function self.KnitStart(p2) -- line: 89
    -- upvalues: KnitClient (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    p2:listenForBossSpawnRequest()
    p2:listenForBossFightStart()
    p2:listenForBossStateUpdates()
    p2:listenForBossActions()
    p2:listenForBossSpinRequest()
    p2:listenForAxeSpin()
    p2:listenForPenguin()
    p2:listenForDamageScores()
    default.Client:OnEvent("MatchEndEvent", function() -- line: 100
        -- upvalues: p2 (copy), KnitClient (copy)
        if p2.bossServerInstance then
            KnitClient.Controllers.BossBarController:unmountBar()
        end

        p2:hideDamageHud()
    end)
end

function self.listenForPenguin(_) -- line: 107
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy), GameSound (copy)
    default.Client:Get("BigPenguinAttack"):Connect(function(p4) -- line: 108
        -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local PrimaryPart = p4.model.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if PrimaryPart then
            AudioManager:playAudio(RandomUtil.fromList(unpack({
                GameSound.PENGUIN_ATTACK_1,
                GameSound.PENGUIN_ATTACK_2,
                GameSound.PENGUIN_ATTACK_3
            })), {
                volumeMultiplier = 0.7,
                rollOffMaxDistance = 110,
                rollOffMinDistance = 50,
                position = PrimaryPart,
                category = AudioCategory.GAMEPLAY
            })
        end

        AnimationUtil:playAnimation(p4.model, GameAnimationUtil:getAssetId(AnimationType.BIG_PENGUIN_ATTACK))
    end)
end

function self.listenForAxeSpin(p5) -- line: 126
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), GameSound (copy)
    default.Client:Get("WinterEventAxeSpin"):Connect(function(p6) -- line: 127
        -- upvalues: p5 (copy), AudioManager (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy)
        local clone = ReplicatedStorage.Assets.Effects.IceHammer:Clone()
        local n1 = 0

        clone.Parent = p6.part
        p5:handleEnterAxeSpinState(p6.targetPosition)
        AudioManager:createAudioPlayer(GameSound.FROST_STORM_LOOP, {
            rollOffMinDistance = 100,
            rollOffMaxDistance = 240,
            volume = 0.7,
            play = true,
            playbackSpeed = 1,
            looping = true,
            parent = p6.part
        })

        local connection

        connection = RunService.Heartbeat:Connect(function(p7) -- line: 142
            -- upvalues: p6 (copy), clone (copy), n1 (ref), connection (ref), p5 (copy), Workspace (copy)
            if p6.part.Parent ~= Workspace then
                p5:showAxe()
                connection:Disconnect()
            end

            n1 += p7
            clone:PivotTo(CFrame.new(p6.part.Position) * CFrame.Angles(1.5707963267948966, 0, n1 * 3 * 3.141592653589793))
        end)
    end)
end

function self.listenForBossSpawnRequest(p8) -- line: 155
    -- upvalues: WatchCollectionTag (copy), default (copy), WINTER_BOSS_TAG (copy)
    default.Client:WaitFor("WinterEventBossSpawned"):expect():Connect(function(p9) -- line: 157
        -- upvalues: p8 (copy)
        p8.bossAssets = p9.bossAssets
        p8:spawnBoss()
    end)
    WatchCollectionTag(WINTER_BOSS_TAG, function(p10) -- line: 162
        -- upvalues: p8 (copy)
        p8.bossServerInstance = p10
    end)
end

function self.listenForDamageScores(p11) -- line: 166
    -- upvalues: default (copy)
    default.Client:OnEvent("WinterEventBossDamageScore", function(p12, p13) -- line: 167
        -- upvalues: p11 (copy)
        local t5 = {}
        local v5 = #t5

        for v6, v7 in p11.damageScores do
            v5 += 1
            t5[v5] = { v6, v7 }
        end

        local t6 = {}

        for _, v8 in t5 do
            t6[v8[1]] = v8[2]
        end

        p11.damageScores = t6
        p11.damageScores[p12] = p13
        p11.damageScoresChanged:Fire(p11.damageScores)
    end)
end

function self.showDamageHud(p14) -- line: 186
    -- upvalues: src2 (copy), Players (copy), BossDamageHud (copy)
    p14:hideDamageHud()

    local v9 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v9 then
        return nil
    end

    p14.damageHudTree = src2.mount(src2.createElement(BossDamageHud), v9)
end

function self.hideDamageHud(p15) -- line: 194
    -- upvalues: src2 (copy)
    if not p15.damageHudTree then
        return nil
    end

    src2.unmount(p15.damageHudTree)
    p15.damageHudTree = nil
end

function self.listenForBossFightStart(p16) -- line: 201
    -- upvalues: default (copy)
    default.Client:WaitFor("WinterEventBossFightStart"):expect():Connect(function() -- line: 202
        -- upvalues: p16 (copy)
        p16:startBossFight()
    end)
end

function self.spawnHealthbar(p17) -- line: 206
    -- upvalues: KnitClient (copy), EntityUtil (copy), v2 (copy)
    task.delay(1.5, function() -- line: 207
        -- upvalues: p17 (copy), KnitClient (copy), EntityUtil (copy), v2 (copy)
        if not p17.bossServerInstance then
            return nil
        end

        local v10 = EntityUtil:getEntity(p17.bossServerInstance)

        if v10 then
            KnitClient.Controllers.BossBarController:mountEntityBossBar(v10, {
                DisplayName = "ADETUNDE",
                Gradient = v2
            })
        end
    end)
end

function self.listenForBossStateUpdates(p18) -- line: 220
    -- upvalues: default (copy)
    default.Client:WaitFor("WinterEventBossStateUpdate"):expect():Connect(function(p19) -- line: 221
        -- upvalues: p18 (copy)
        p18:setState(p19.state)
    end)
end

function self.listenForBossActions(p20) -- line: 225
    -- upvalues: default (copy)
    default.Client:WaitFor("WinterEventBossAction"):expect():Connect(function(p21) -- line: 226
        -- upvalues: p20 (copy)
        p20:routeBossAction(p21.action, p21.actionData)
    end)
end

function self.routeBossAction(p22, p23, p24) -- line: 230
    -- upvalues: BossAction (copy)
    if p23 == BossAction.MOVE then
        p22:handleMoveAction(p24)
    elseif p23 == BossAction.DROP_ICICLES then
        p22:handleDropIciclesAction(p24)
    elseif p23 == BossAction.CREATE_FROST then
        p22:handleCreateFrostAction(p24)
    elseif p23 == BossAction.CREATE_SPIKES then
        p22:handleCreateSpikesAction(p24)
    elseif p23 == BossAction.PULL_TO_CENTER then
        p22:handlePullToCenterAction(p24)
    elseif p23 == BossAction.THROW_AXE then
        p22:handleAxeThrowAction(p24)
    end
end

function self.handleCreateFrostAction(_, _) -- line: 251
end

function self.handleCreateSpikesAction(_, _) -- line: 253
end

function self.handlePullToCenterAction(p29, p30) -- line: 255
    p29:pullToCenter(p30.impulse)
end

function self.handleMoveAction(p31, p32) -- line: 259
    -- upvalues: BossState (copy)
    local bossModel = p31.bossModel

    if bossModel ~= nil then
        bossModel = bossModel.PrimaryPart
    end

    if not bossModel then
        return nil
    end

    if typeof(p32.position) == "Vector3" then
        p31:moveTo(p32.position, p32.moveSpeed)
    else
        local position = p32.position

        task.spawn(function() -- line: 273
            -- upvalues: p31 (copy), p32 (copy), position (copy), BossState (copy)
            for v11, v12 in position do
                local _ = v11 - 1

                if p31.bossState ~= BossState.DEAD then
                    p31:moveTo(v12, p32.moveSpeed):expect()
                end
            end
        end)
    end
end

function self.moveTo(p33, p34, p35) -- line: 287
    -- upvalues: RuntimeLib (copy), TweenService (copy), BossState (copy)
    return RuntimeLib.Promise.new(function(p36, p37) -- line: 288
        -- upvalues: p33 (copy), p34 (copy), p35 (copy), TweenService (copy), BossState (copy)
        task.spawn(function() -- line: 289
            -- upvalues: p36 (copy), p37 (copy), p33 (copy), p34 (copy), p35 (copy), TweenService (copy), BossState (copy)
            local bossModel = p33.bossModel

            if bossModel ~= nil then
                bossModel = bossModel.PrimaryPart
            end

            if not bossModel or p33.bossState == BossState.DEAD then
                p37()

                return nil
            end

            local v13 = CFrame.new((Vector3.new(p34.X, p33.bossModel:GetPivot().Position.Y, p34.Z)))
            local t7 = { CFrame.lookAt(p33.bossModel:GetPivot().Position, v13.Position):ToEulerAnglesYXZ() }
            local v14 = v13 * CFrame.Angles(0, t7[2], 0)
            local v15 = p33.bossModel:GetPrimaryPartCFrame():Lerp(v14, 0.25)
            local v16 = v14 - v14.Position
            local v17 = CFrame.new(v15.Position) * v16
            local v18 = p33:getTravelTweenInfo(v17.Position, p35)

            if v18.Time == 0 then
                p36()

                return nil
            end

            local v19 = TweenService:Create(p33.bossModel.PrimaryPart, v18, {
                CFrame = v17
            })

            p33.activeMovementTween = v19
            v19.Completed:Connect(function() -- line: 332
                -- upvalues: v14 (copy), p36 (copy), p33 (copy), p35 (copy), TweenService (copy)
                local v20 = p33:getTravelTweenInfo(v14.Position, p35)
                local v21 = TweenService:Create(p33.bossModel.PrimaryPart, v20, {
                    CFrame = v14
                })

                p33.activeMovementTween = v21
                v21:Play()
                v21.Completed:Wait()
                p36()
            end)
            v19:Play()
        end)
    end)
end

function self.getTravelTweenInfo(p38, p39, p40) -- line: 347
    local v22 = p38:getTravelDuration(p39, p40)

    return TweenInfo.new(v22, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
end

function self.getTravelDuration(p41, p42, p43) -- line: 351
    if p41.bossModel then
        return (math.abs((p41.bossModel:GetPivot().Position - p42).Magnitude / p43))
    end

    return 0
end

function self.handleDropIciclesAction(p44, p45) -- line: 360
    -- upvalues: BossState (copy)
    task.spawn(function() -- line: 361
        -- upvalues: p44 (copy), p45 (copy), BossState (copy)
        task.delay(0.3, function() -- line: 362
            -- upvalues: p44 (copy), p45 (copy), BossState (copy)
            if p45.positions then
                for v24, v25 in p45.positions do
                    local _ = v24 - 1

                    if p44.bossState ~= BossState.DEAD then
                        p44:createIcicle(v25)
                    end
                end
            end

            if p45.follow then
                task.spawn(function() -- line: 381
                    -- upvalues: p44 (copy), p45 (copy), BossState (copy)
                    if not p45.follow then
                        return nil
                    end

                    task.wait(1)

                    local v27 = math.ceil(p45.follow.duration / p45.follow.interval)

                    while v27 > 0 and p44.bossState ~= BossState.DEAD do
                        v27 -= 1

                        for v28, v29 in (p44:getAlivePlayerEntities()) do
                            local _ = v28 - 1

                            p44:createIcicle(v29:getInstance():GetPivot().Position)
                        end

                        task.wait(p45.follow.interval)
                    end
                end)
            end
        end)
    end)
end

function self.createIcicle(p46, p47) -- line: 410
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Misc.Icicle:Clone()

    clone.Position = Vector3.new(p47.X, 950, p47.Z)
    clone.CollisionGroup = "IcicleGroup"
    clone.Parent = Workspace
    clone.Anchored = false

    local connection

    connection = clone.Touched:Connect(function(p48) -- line: 420
        -- upvalues: p46 (copy), clone (copy), connection (ref)
        connection:Disconnect()
        p46:onIcicleCollision(p48, clone)
        task.delay(0.3, function() -- line: 424
            -- upvalues: clone (copy)
            return clone:Destroy()
        end)
    end)
    p46:createIcicleGroundIndicator(clone)

    return clone
end

function self.createIcicleGroundIndicator(p49, p50) -- line: 432
    -- upvalues: make (copy), TweenService (copy)
    if not p49.bossAssets then
        return nil
    end

    TweenService:Create(make("Part", {
        Name = "GroundIndicator",
        Size = Vector3.new(0.1, 5, 5),
        Transparency = 0.3,
        CastShadow = false,
        Orientation = Vector3.new(0, 0, 90),
        Anchored = true,
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        Position = Vector3.new(p50.Position.X, p49.bossAssets.Platforms.BossFight.PlatformCenter.Position.Y - 0.2, p50.Position.Z),
        Color = Color3.fromRGB(255, 0, 0),
        Shape = Enum.PartType.Cylinder,
        Parent = p50
    }), TweenInfo.new(2.25, Enum.EasingStyle.Sine), {
        Size = Vector3.new(0.1, 12, 12),
        Transparency = 1
    }):Play()
end

function self.onIcicleCollision(p51, p52, p53) -- line: 468
    -- upvalues: Players (copy), default (copy)
    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    if p52.Name == "BossFight" or not p52:IsDescendantOf(Character) then
        p51:playIcicleCollisionEffect(p53.Position)
        p51:checkForIcicleNearHit(p53.Position)
    else
        default.Client:Get("WinterEventBossIcicleHit"):SendToServer({
            nearHit = false
        })
    end
end

function self.checkForIcicleNearHit(_, p55) -- line: 488
    -- upvalues: Players (copy), default (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    if (p55 - Character).Magnitude <= 15.5 then
        default.Client:Get("WinterEventBossIcicleHit"):SendToServer({
            nearHit = true
        })
    end
end

function self.playIcicleCollisionEffect(p56, p57) -- line: 507
    -- upvalues: Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local v33 = p56:getGroundNormalizedPosition(p57)
    local clone = ReplicatedStorage.Assets.Effects.SnowDebris:Clone()

    clone.Position = v33
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 1
    })

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPivot().Position
    end

    if not Character then
        return nil
    end

    if (v33 - Character).Magnitude <= 25 then
        p56:playScreenShake(Vector3.new(0, 0, 0), (Character - v33).Unit)
    end

    p56:playAudio(GameSound.WINTER_BOSS_ICICLE_IMPACT, {
        rollOffMaxDistance = 200,
        volumeMultiplier = 2.5,
        position = v33
    })
end

function self.spawnBoss(p58) -- line: 545
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), BossState (copy)
    p58.bossModel = ReplicatedStorage.Assets.Misc.MinigameMountain.WinterEventBoss:Clone()

    local v35 = p58.bossAssets.Platforms.BossFight.BossSpawn.CFrame + Vector3.new(0, p58.bossModel:GetExtentsSize().Y / 2, 0)

    p58.bossModel:PivotTo(v35)
    p58.bossModel.PrimaryPart.Anchored = true
    p58.bossModel.Parent = Workspace
    p58:setState(BossState.FROZEN)
    p58:spawnBossCube(v35)
end

function self.startBossFight(p59) -- line: 558
    -- upvalues: KnitClient (copy)
    p59:playSpawnAnimation()
    p59:spawnHealthbar()
    p59:startBossTrack()
    p59:showDamageHud()
    KnitClient.Controllers.WinterEventController:tweenWinterEffectStrength(0.5, 3)
end

function self.playSpawnAnimation(p60) -- line: 569
    if not p60.bossAnimation then
        return nil
    end

    p60.bossAnimation:AdjustSpeed(1)

    if not p60.bossCube then
        return nil
    end

    local Children = p60.bossCube:GetChildren()

    task.delay(1.5, function() -- line: 581
        -- upvalues: p60 (copy), Children (copy)
        local bossCube = p60.bossCube

        if bossCube ~= nil then
            bossCube = bossCube:GetPivot().Position
        end

        if bossCube then
            p60:playCubeExplosionEffect(bossCube)
        end

        local function v36(p61) -- line: 592
            local v39 = Vector3.new(math.random(-200, 200), math.random(300, 400), math.random(-200, 200)) * p61.Mass

            p61.Anchored = false
            p61:ApplyImpulse(v39)
        end

        for v40, v41 in Children do
            v36(v41, v40 - 1, Children)
        end
    end)
end

function self.spawnBossCube(p62, p63) -- line: 604
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    p62.bossCube = ReplicatedStorage.Assets.Misc.IceBlock:Clone()
    p62.bossCube:PivotTo(p63)
    p62.bossCube.Parent = Workspace
end

function self.playCubeExplosionEffect(p64, p65) -- line: 609
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.IceBreakEffect:Clone()

    clone.Position = p65
    clone.Transparency = 1
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 0.75
    })
    p64:playScreenShake(Vector3.new(0, 0, 0), Vector3.new(0, -25, 0), {
        magnitude = 2
    })
    p64:playAudio(GameSound.WINTER_BOSS_ICE_BREAK, {
        volumeMultiplier = 12,
        position = p65
    })
end

function self.startBossTrack(p66) -- line: 633
    -- upvalues: GameSound (copy)
    p66.bossTrack = p66:playAudio(GameSound.WINTER_BOSS_TRACK, {
        looped = true
    })
end

function self.stopBossTrack(p67) -- line: 638
    if p67.bossTrack then
        p67.bossTrack:Stop()
    end
end

function self.setState(p68, p69) -- line: 643
    local bossState = p68.bossState

    if bossState ~= 0 and bossState == bossState and bossState then
        p68:onStateExit(p68.bossState)
    end

    p68.bossState = p69
    p68:onStateEnter(p68.bossState)
end

function self.onStateEnter(p70, p71) -- line: 652
    -- upvalues: BossState (copy)
    if p71 == BossState.FROZEN then
        p70:handleEnterFrozenState()
    end

    if p71 == BossState.IDLE then
        p70:handleEnterIdleState()
    end

    if p71 == BossState.SUMMON_ICICLES then
        p70:handleEnterSummonIciclesState()
    end

    if p71 == BossState.MOVING then
        p70:handleEnterMovingState()
    end

    if p71 == BossState.SPIN then
        p70:handleEnterSpinState()
    end

    if p71 == BossState.DASH_ATTACK then
        p70:handleEnterDashAttackState()
    end

    if p71 == BossState.SUMMON_SLAM then
        p70:handleEnterSummonSlamState()
    end

    if p71 == BossState.DEAD then
        p70:handleEnterDeadState()
    end

    if p71 == BossState.CHARGE then
        p70:handleEnterChargeState()
    end

    if p71 == BossState.SUMMON_PENGUIN then
        p70:handleEnterSummonPenguinState()
    end

    if p71 ~= BossState.SPIN then
        p70:clearSpinTarget()
    end
end

function self.onStateExit(p72, p73) -- line: 687
    -- upvalues: BossState (copy)
    if p73 == BossState.SPIN then
        p72:handleExitSpinState()
    end

    if p73 == BossState.DASH_ATTACK then
        p72:handleExitDashAttackState()
    end
end

function self.handleEnterFrozenState(p74) -- line: 695
    -- upvalues: AnimationType (copy)
    if not p74.bossModel then
        return nil
    end

    p74:playBossAnimation(AnimationType.WINTER_BOSS_SPAWN, false)
    p74.bossAnimation:AdjustSpeed(0)
end

function self.handleEnterIdleState(p75) -- line: 703
    -- upvalues: AnimationType (copy)
    if not p75.bossModel then
        return nil
    end

    p75:playBossAnimation(AnimationType.WINTER_BOSS_IDLE, true)
end

function self.handleEnterMovingState(p76) -- line: 709
    -- upvalues: AnimationType (copy)
    if not p76.bossModel then
        return nil
    end

    p76:playBossAnimation(AnimationType.WINTER_BOSS_RUN, true)
end

function self.handleEnterSpinState(p77) -- line: 715
    -- upvalues: AnimationType (copy)
    if not p77.bossModel then
        return nil
    end

    p77:playBossAnimation(AnimationType.WINTER_BOSS_SPIN, true)
    p77:toggleSpinTrailEffect(true)
    p77:toggleSpinAudio(true)
end

function self.handleExitSpinState(p78) -- line: 723
    p78:toggleSpinTrailEffect(false)
    p78:toggleSpinAudio(false)
end

function self.toggleSpinAudio(p79, p80) -- line: 727
    -- upvalues: AudioManager (copy), GameSound (copy)
    if not p79.bossModel then
        return nil
    end

    if p79.bossSpinAudioPlayer then
        if p80 then
            p79.bossSpinAudioPlayer:Play()
        else
            p79.bossSpinAudioPlayer:Stop()
        end
    else
        local v42 = p79.bossModel:WaitForChild("UpperTorso", 5)

        if not v42 then
            return nil
        end

        p79.bossSpinAudioPlayer = AudioManager:createAudioPlayer(GameSound.WINTER_BOSS_SPIN_LOOP, {
            looping = true,
            volume = 1.5,
            rollOffMaxDistance = 150,
            play = p80,
            parent = v42
        })
    end
end

function self.toggleSpinTrailEffect(p81, p82) -- line: 755
    if not p81.bossModel then
        return nil
    end

    local ice_hammer = p81.bossModel:FindFirstChild("ice_hammer")

    if ice_hammer ~= nil then
        ice_hammer = ice_hammer:FindFirstChild("Handle")

        if ice_hammer ~= nil then
            ice_hammer = ice_hammer:FindFirstChild("AxeInnerTrail")
        end
    end

    if not ice_hammer then
        return nil
    end

    local ice_hammer2 = p81.bossModel:FindFirstChild("ice_hammer")

    if ice_hammer2 ~= nil then
        ice_hammer2 = ice_hammer2:FindFirstChild("Handle")

        if ice_hammer2 ~= nil then
            ice_hammer2 = ice_hammer2:FindFirstChild("AxeOuterTrail")
        end
    end

    if not ice_hammer2 then
        return nil
    end

    ice_hammer.Enabled = p82
    ice_hammer2.Enabled = p82
end

function self.handleEnterDashAttackState(p83) -- line: 786
    -- upvalues: AudioCategory (copy), AnimationType (copy), GameSound (copy)
    if not p83.bossModel then
        return nil
    end

    p83:playBossAnimation(AnimationType.WINTER_BOSS_DASH_ATTACK, false)
    p83:toggleDashAttackTrailEffect(true)
    p83:playAudio(GameSound.WINTER_BOSS_DASH_ATTACK, {
        rollOffMaxDistance = 500,
        volumeMultiplier = 15,
        position = p83.bossModel:GetPivot().Position,
        category = AudioCategory.EFFECTS
    })
end

function self.handleExitDashAttackState(p84) -- line: 802
    p84:toggleDashAttackTrailEffect(false)
end

function self.toggleDashAttackTrailEffect(p85, p86) -- line: 805
    if not p85.bossModel then
        return nil
    end

    local UpperTorso = p85.bossModel:FindFirstChild("UpperTorso")

    if UpperTorso ~= nil then
        UpperTorso = UpperTorso:FindFirstChild("InnerTrail")
    end

    if not UpperTorso then
        return nil
    end

    local UpperTorso2 = p85.bossModel:FindFirstChild("UpperTorso")

    if UpperTorso2 ~= nil then
        UpperTorso2 = UpperTorso2:FindFirstChild("OuterTrail")
    end

    if not UpperTorso2 then
        return nil
    end

    UpperTorso.Enabled = p86
    UpperTorso2.Enabled = p86
end

function self.handleEnterSummonSlamState(p87) -- line: 830
    -- upvalues: AnimationType (copy)
    if not p87.bossModel then
        return nil
    end

    task.delay(1, function() -- line: 835
        -- upvalues: p87 (copy), AnimationType (copy)
        p87:playBossAnimation(AnimationType.WINTER_BOSS_SLAM_AXE, false)
        task.delay(0.75, function() -- line: 838
            -- upvalues: p87 (copy)
            p87.bossAnimation:AdjustSpeed(0)
            task.delay(0.3, function() -- line: 840
                -- upvalues: p87 (copy)
                p87.bossAnimation:AdjustSpeed(1)
                task.delay(0.35, function() -- line: 842
                    -- upvalues: p87 (copy)
                    p87.bossAnimation:AdjustSpeed(0)
                    p87:playSlamSummonEffect()
                end)
            end)
        end)
    end)
end

function self.handleEnterSummonPenguinState(p88) -- line: 850
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), AnimationType (copy), GameSound (copy)
    if not p88.bossModel then
        return nil
    end

    p88:playBossAnimation(AnimationType.WINTER_BOSS_RAISE_AXE, false)
    task.delay(0.5, function() -- line: 855
        -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(RandomUtil.fromList(unpack({
            GameSound.PENGUIN_ATTACK_1,
            GameSound.PENGUIN_ATTACK_2,
            GameSound.PENGUIN_ATTACK_3
        })), {
            category = AudioCategory.GAMEPLAY
        })
    end)
end

function self.pullToCenter(_, p90) -- line: 861
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    Character:ApplyImpulse(p90)
end

function self.playSlamSummonEffect(p91) -- line: 873
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    if not p91.bossAssets then
        return nil
    end

    local v43 = p91:getGroundNormalizedPosition(p91.bossAssets.Platforms.BossFight.PlatformCenter.Position)
    local BossSwirl = ReplicatedStorage.Assets.Effects:FindFirstChild("BossSwirl")

    if BossSwirl ~= nil then
        BossSwirl = BossSwirl:Clone()
    end

    if BossSwirl then
        BossSwirl.Position = v43
        BossSwirl.Parent = Workspace
        EffectUtil:playEffects({
            BossSwirl
        }, nil, {
            destroyAfterSec = 4,
            sizeMultiplier = 1.5
        })
    end

    p91:playScreenShake(Vector3.new(0, 0, 0), Vector3.new(0, -50, 0), {
        duration = 0.3,
        cycles = 8,
        magnitude = 4
    })
    p91:playAudio(GameSound.WINTER_BOSS_AXE_SLAM, {
        position = nil,
        volumeMultiplier = 5
    })

    if p91.propsDestroyed then
        return
    end

    task.delay(3, function() -- line: 915
        -- upvalues: p91 (copy), GameSound (copy)
        p91:playAudio(GameSound.WINTER_BOSS_DEBRIS_FALL, {
            position = nil,
            volumeMultiplier = 5
        })
    end)
    p91.propsDestroyed = true
end

function self.handleEnterSummonIciclesState(p92) -- line: 925
    -- upvalues: AnimationType (copy)
    if not p92.bossModel then
        return nil
    end

    p92:playBossAnimation(AnimationType.WINTER_BOSS_RAISE_AXE, false)
end

function self.handleAxeThrowAction(p93, p94) -- line: 931
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameSound (copy)
    p93:createIndicator(p94.position, 1)

    local bossModel = p93.bossModel

    if bossModel ~= nil then
        bossModel = bossModel:GetPivot().Position
    end

    local bossModel2 = bossModel

    if not bossModel then
        return nil
    end

    local v44 = CFrame.new(bossModel, p94.position)
    local bossModel3 = p93.bossModel

    if bossModel3 ~= nil then
        bossModel3:PivotTo(v44)
    end

    p93:playBossAnimation(AnimationType.WINTER_BOSS_THROW, false, 0.5)

    local bossModel4 = p93.bossModel

    if bossModel4 ~= nil then
        bossModel4 = bossModel4:WaitForChild("ice_hammer", 3)

        if bossModel4 ~= nil then
            bossModel4 = bossModel4:WaitForChild("Handle", 3)
        end
    end

    local clone = ReplicatedStorage.Assets.Effects.IceHammer:Clone()
    local bossAnimation
    local bossAnimation2 = p93.bossAnimation

    if bossAnimation2 ~= nil then
        local throw = bossAnimation2:GetMarkerReachedSignal("throw")
        local bossModel = bossModel4

        bossAnimation2 = throw:Connect(function() -- line: 960
            -- upvalues: p93 (copy), p94 (copy), bossModel2 (ref), clone (copy), bossAnimation (ref), bossModel (copy), AudioManager (copy), TweenService (copy), Workspace (copy), GameSound (copy)
            local bossAnimation2 = bossAnimation

            if bossAnimation2 ~= nil then
                bossAnimation2:Disconnect()
            end

            local bossModel3 = p93.bossModel

            if bossModel3 ~= nil then
                bossModel3 = bossModel3:GetPivot().Position
            end

            bossModel2 = bossModel3

            if not (bossModel and clone and bossModel2) then
                return
            end

            bossModel.Archivable = true
            clone.Anchored = true
            clone.Parent = Workspace
            clone:PivotTo(bossModel:GetPivot())
            p93.axeClone = clone
            p93:hideAxe()

            local v46 = TweenService:Create(clone, TweenInfo.new(0.2), {
                CFrame = CFrame.new(p94.position, bossModel2) * CFrame.Angles(3.141592653589793, -1.5707963267948966, 0.7853981633974483)
            })

            v46:Play()
            v46.Completed:Connect(function() -- line: 986
                -- upvalues: p94 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.JUGGERNAUT_GROUND_SMASH, {
                    rollOffMaxDistance = 220,
                    position = p94.position
                })
            end)
        end)
    end

    bossAnimation = bossAnimation2
end

function self.handleEnterChargeState(p95) -- line: 997
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    p95:playBossAnimation(AnimationType.WINTER_BOSS_RUN, true)

    local bossModel = p95.bossModel

    if bossModel ~= nil then
        bossModel = bossModel:FindFirstChild("Humanoid")

        if bossModel ~= nil then
            bossModel = bossModel:FindFirstChild("Animator")
        end
    end

    if bossModel then
        local v47 = AnimationUtil:playAnimation(bossModel, GameAnimationUtil:getAssetId(AnimationType.CHARGE_SHIELD_CHARGE), {
            looped = true
        })

        task.delay(0.5, function() -- line: 1011
            -- upvalues: v47 (copy)
            if v47 ~= nil then
                v47:Stop()
            end

            if v47 ~= nil then
                v47:Destroy()
            end
        end)
    end

    task.delay(0.5, function() -- line: 1022
        -- upvalues: p95 (copy), AnimationType (copy)
        local bossAnimation = p95.bossAnimation

        if bossAnimation ~= nil then
            bossAnimation:Stop()
        end

        p95:playBossAnimation(AnimationType.WINTER_BOSS_IDLE, true)

        local axeClone = p95.axeClone

        if axeClone ~= nil then
            axeClone:Destroy()
        end

        p95.axeClone = nil
        p95:showAxe()
    end)
end

function self.handleEnterAxeSpinState(p96, p97) -- line: 1036
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    local bossModel = p96.bossModel

    if bossModel ~= nil then
        bossModel = bossModel:FindFirstChild("Humanoid")

        if bossModel ~= nil then
            bossModel = bossModel:FindFirstChild("Animator")
        end
    end

    local bossModel2 = p96.bossModel

    if bossModel2 ~= nil then
        bossModel2 = bossModel2.PrimaryPart

        if bossModel2 ~= nil then
            bossModel2 = bossModel2.Position
        end
    end

    if not (bossModel and bossModel2) then
        return nil
    end

    local bossModel3 = p96.bossModel

    if bossModel3 ~= nil then
        bossModel3:PivotTo(CFrame.new(bossModel2, p97))
    end

    local v48 = AnimationUtil:playAnimation(bossModel, GameAnimationUtil:getAssetId(AnimationType.WINTER_BOSS_SPIN_AXE), {
        looped = false
    })

    if v48 then
        v48:GetMarkerReachedSignal("hold"):Connect(function() -- line: 1064
            -- upvalues: v48 (copy)
            v48:AdjustSpeed(0)
        end)
    end

    task.delay(0.5, function() -- line: 1068
        -- upvalues: p96 (copy)
        p96:hideAxe()
    end)
    task.delay(3.5, function() -- line: 1071
        -- upvalues: bossModel (ref), v48 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        if v48 ~= nil then
            v48:Stop()
        end

        if v48 ~= nil then
            v48:Destroy()
        end

        AnimationUtil:playAnimation(bossModel, GameAnimationUtil:getAssetId(AnimationType.HARPOON_RETURN), {
            looped = false
        })
    end)
end

function self.handleEnterDeadState(p98) -- line: 1085
    -- upvalues: AnimationType (copy)
    if not p98.bossModel then
        return nil
    end

    local PrimaryPart = p98.bossModel.PrimaryPart

    if PrimaryPart then
        PrimaryPart.CanCollide = false
    end

    if p98.bossAnimation then
        p98.bossAnimation:Stop()
    end

    if p98.activeMovementTween and p98.activeMovementTween.PlaybackState == Enum.PlaybackState.Playing then
        p98.activeMovementTween:Pause()
        p98.activeMovementTween:Destroy()
    end

    p98:toggleSpinAudio(false)
    p98:stopBossTrack()
    p98:playScreenShake(Vector3.new(0, 0, 0), Vector3.new(0, -30, 0), {
        magnitude = 3.5
    })
    p98:playBossAnimation(AnimationType.WINTER_BOSS_DEATH, false)
    task.delay(2.75, function() -- line: 1114
        -- upvalues: p98 (copy)
        p98:playScreenShake(Vector3.new(0, 0, 0), Vector3.new(0, -30, 0), {
            magnitude = 3.5
        })
        p98.bossAnimation:AdjustSpeed(0)
    end)
end

function self.playBossAnimation(p99, p100, p101, p102) -- line: 1122
    -- upvalues: AnimationUtil (copy), GameAnimationUtil (copy)
    local v49 = p101 ~= nil and p101
    local v50 = if p102 == nil then 1 else p102

    if not p99.bossModel then
        return nil
    end

    local Humanoid = p99.bossModel:FindFirstChild("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChild("Animator")
    end

    if not Humanoid then
        return nil
    end

    if p99.bossAnimation and p99.bossAnimation.IsPlaying then
        p99.bossAnimation:Stop()
    end

    p99.bossAnimation = AnimationUtil:playAnimation(Humanoid, GameAnimationUtil:getAssetId(p100), {
        looped = v49
    })

    local bossAnimation = p99.bossAnimation

    if bossAnimation ~= nil then
        bossAnimation:AdjustSpeed(v50)
    end
end

function self.getAlivePlayerEntities(_) -- line: 1151
    -- upvalues: RuntimeLib (copy), PlayerEntity (copy), EntityUtil (copy)
    local t11 = {}

    for v51, v52 in (EntityUtil:getAliveEntityInstances()) do
        local _ = v51 - 1
        local v53 = EntityUtil:getEntity(v52)

        if RuntimeLib.instanceof(v53, PlayerEntity) then
            table.insert(t11, v53)
        end
    end

    return t11
end

function self.playScreenShake(_, p105, p106, p107) -- line: 1165
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.ScreenShakeController:shake(p105, p106, p107)
end

function self.playAudio(_, p109, p110) -- line: 1168
    -- upvalues: AudioManager (copy)
    local t12 = {}

    for v54, v55 in p110 or {} do
        t12[v54] = v55
    end

    return AudioManager:playAudioPlayer(p109, t12)
end

function self.getGroundNormalizedPosition(_, p112) -- line: 1177
    return (Vector3.new(p112.X, 786, p112.Z))
end

function self.listenForBossSpinRequest(p113) -- line: 1180
    -- upvalues: default (copy)
    default.Client:Get("WinterEventBossSpin"):Connect(function(p114) -- line: 1181
        -- upvalues: p113 (copy)
        p113:markSpinTarget(p114.target)
    end)
end

function self.markSpinTarget(p115, p116) -- line: 1185
    -- upvalues: ColorUtil (copy), make (copy), Players (copy), images (copy)
    if p116 == Players.LocalPlayer then
        return nil
    end

    p115:clearSpinTarget()

    local Character = p116.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    p115.spinTargetMark = make("BillboardGui", {
        ResetOnSpawn = false,
        AlwaysOnTop = true,
        Parent = Character,
        Size = UDim2.fromScale(3, 3),
        Children = {
            make("ImageLabel", {
                ImageTransparency = 0.25,
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(1.5, 0, 1.5, 0),
                Image = images.kits.bounty_hunter.abilities.targeted_strike_ability_icon,
                ImageColor3 = ColorUtil.WHITE
            })
        }
    })
end

function self.clearSpinTarget(p117) -- line: 1214
    local spinTargetMark = p117.spinTargetMark

    if spinTargetMark ~= nil then
        spinTargetMark:Destroy()
    end

    p117.spinTargetMark = nil
end

function self.createIndicator(p118, p119, p120) -- line: 1221
    -- upvalues: make (copy), TweenService (copy), Workspace (copy)
    local v56 = if p120 == nil then 2.25 else p120

    if not p118.bossAssets then
        return nil
    end

    TweenService:Create(make("Part", {
        Name = "GroundIndicator",
        Size = Vector3.new(0.1, 1, 1),
        Transparency = 0.3,
        CastShadow = false,
        Orientation = Vector3.new(0, 0, 90),
        Anchored = true,
        CanCollide = false,
        CanTouch = false,
        CanQuery = false,
        Position = Vector3.new(p119.X, p118.bossAssets.Platforms.BossFight.PlatformCenter.Position.Y - 0.2, p119.Z),
        Color = Color3.fromRGB(255, 0, 0),
        Shape = Enum.PartType.Cylinder,
        Parent = Workspace
    }), TweenInfo.new(v56, Enum.EasingStyle.Sine), {
        Size = Vector3.new(0.1, 30, 30),
        Transparency = 1
    }):Play()
end

function self.hideAxe(p121) -- line: 1260
    local bossModel = p121.bossModel

    if bossModel ~= nil then
        bossModel = bossModel:WaitForChild("ice_hammer", 3)

        if bossModel ~= nil then
            bossModel = bossModel:WaitForChild("Handle", 3)
        end
    end

    if not bossModel then
        return
    end

    bossModel.Transparency = 1

    local Descendants = bossModel:GetDescendants()

    local function v60(p122) -- line: 1272
        if p122:IsA("MeshPart") then
            p122.Transparency = 1
        end
    end

    for v61, v62 in Descendants do
        local _ = v61 - 1

        if v62:IsA("MeshPart") then
            v62.Transparency = 1
        end
    end
end

function self.showAxe(p123) -- line: 1282
    local bossModel = p123.bossModel

    if bossModel ~= nil then
        bossModel = bossModel:WaitForChild("ice_hammer", 3)

        if bossModel ~= nil then
            bossModel = bossModel:WaitForChild("Handle", 3)
        end
    end

    if not bossModel then
        return
    end

    bossModel.Transparency = 0

    local Descendants = bossModel:GetDescendants()

    local function v63(p124) -- line: 1294
        if p124:IsA("MeshPart") then
            p124.Transparency = 0
        end
    end

    for v64, v65 in Descendants do
        local _ = v64 - 1

        if v65:IsA("MeshPart") then
            v65.Transparency = 0
        end
    end
end

KnitClient.CreateController(self.new())

return nil
