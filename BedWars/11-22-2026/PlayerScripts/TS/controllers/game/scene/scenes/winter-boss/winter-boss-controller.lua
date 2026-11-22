-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, ColorUtil, RandomUtil = out.AudioCategory, out.AnimationUtil, out.ColorUtil, out.RandomUtil
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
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
local v2 = ColorSequence.new(ColorUtil.hexColor(7793650), ColorUtil.hexColor(610681))
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 65
        return "WinterBossController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 71
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 75
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "WinterBossController"
    p1.propsDestroyed = false
end

function self.KnitStart(p2) -- line: 80
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
    p2:listenForBossSpawnRequest()
    p2:listenForBossFightStart()
    p2:listenForBossStateUpdates()
    p2:listenForBossActions()
    p2:listenForBossSpinRequest()
    p2:listenForAxeSpin()
    p2:listenForPenguin()
end

function self.listenForPenguin(_) -- line: 90
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy), GameSound (copy)
    default.Client:Get("BigPenguinAttack"):Connect(function(p4) -- line: 91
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

function self.listenForAxeSpin(p5) -- line: 109
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), default (copy), GameSound (copy)
    default.Client:Get("WinterEventAxeSpin"):Connect(function(p6) -- line: 110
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

        connection = RunService.Heartbeat:Connect(function(p7) -- line: 125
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

function self.listenForBossSpawnRequest(p8) -- line: 138
    -- upvalues: WatchCollectionTag (copy), default (copy), WINTER_BOSS_TAG (copy)
    default.Client:WaitFor("WinterEventBossSpawned"):expect():Connect(function(p9) -- line: 140
        -- upvalues: p8 (copy)
        p8.bossAssets = p9.bossAssets
        p8:spawnBoss()
    end)
    WatchCollectionTag(WINTER_BOSS_TAG, function(p10) -- line: 145
        -- upvalues: p8 (copy)
        p8.bossServerInstance = p10
    end)
end

function self.listenForBossFightStart(p11) -- line: 149
    -- upvalues: default (copy)
    default.Client:WaitFor("WinterEventBossFightStart"):expect():Connect(function() -- line: 150
        -- upvalues: p11 (copy)
        p11:startBossFight()
    end)
end

function self.spawnHealthbar(p12) -- line: 154
    -- upvalues: KnitClient (copy), EntityUtil (copy), v2 (copy)
    task.delay(1.5, function() -- line: 155
        -- upvalues: p12 (copy), KnitClient (copy), EntityUtil (copy), v2 (copy)
        if not p12.bossServerInstance then
            return nil
        end

        local v5 = EntityUtil:getEntity(p12.bossServerInstance)

        if v5 then
            KnitClient.Controllers.BossBarController:mountEntityBossBar(v5, {
                DisplayName = "ADETUNDE",
                Gradient = v2
            })
        end
    end)
end

function self.listenForBossStateUpdates(p13) -- line: 168
    -- upvalues: default (copy)
    default.Client:WaitFor("WinterEventBossStateUpdate"):expect():Connect(function(p14) -- line: 169
        -- upvalues: p13 (copy)
        p13:setState(p14.state)
    end)
end

function self.listenForBossActions(p15) -- line: 173
    -- upvalues: default (copy)
    default.Client:WaitFor("WinterEventBossAction"):expect():Connect(function(p16) -- line: 174
        -- upvalues: p15 (copy)
        p15:routeBossAction(p16.action, p16.actionData)
    end)
end

function self.routeBossAction(p17, p18, p19) -- line: 178
    -- upvalues: BossAction (copy)
    if p18 == BossAction.MOVE then
        p17:handleMoveAction(p19)
    elseif p18 == BossAction.DROP_ICICLES then
        p17:handleDropIciclesAction(p19)
    elseif p18 == BossAction.CREATE_FROST then
        p17:handleCreateFrostAction(p19)
    elseif p18 == BossAction.CREATE_SPIKES then
        p17:handleCreateSpikesAction(p19)
    elseif p18 == BossAction.PULL_TO_CENTER then
        p17:handlePullToCenterAction(p19)
    elseif p18 == BossAction.THROW_AXE then
        p17:handleAxeThrowAction(p19)
    end
end

function self.handleCreateFrostAction(_, _) -- line: 199
end

function self.handleCreateSpikesAction(_, _) -- line: 201
end

function self.handlePullToCenterAction(p24, p25) -- line: 203
    p24:pullToCenter(p25.impulse)
end

function self.handleMoveAction(p26, p27) -- line: 207
    -- upvalues: BossState (copy)
    local bossModel = p26.bossModel

    if bossModel ~= nil then
        bossModel = bossModel.PrimaryPart
    end

    if not bossModel then
        return nil
    end

    if typeof(p27.position) == "Vector3" then
        p26:moveTo(p27.position, p27.moveSpeed)
    else
        local position = p27.position

        task.spawn(function() -- line: 221
            -- upvalues: p26 (copy), p27 (copy), position (copy), BossState (copy)
            for v6, v7 in position do
                local _ = v6 - 1

                if p26.bossState ~= BossState.DEAD then
                    p26:moveTo(v7, p27.moveSpeed):expect()
                end
            end
        end)
    end
end

function self.moveTo(p28, p29, p30) -- line: 235
    -- upvalues: RuntimeLib (copy), TweenService (copy), BossState (copy)
    return RuntimeLib.Promise.new(function(p31, p32) -- line: 236
        -- upvalues: p28 (copy), p29 (copy), p30 (copy), TweenService (copy), BossState (copy)
        task.spawn(function() -- line: 237
            -- upvalues: p31 (copy), p32 (copy), p28 (copy), p29 (copy), p30 (copy), TweenService (copy), BossState (copy)
            local bossModel = p28.bossModel

            if bossModel ~= nil then
                bossModel = bossModel.PrimaryPart
            end

            if not bossModel or p28.bossState == BossState.DEAD then
                p32()

                return nil
            end

            local v8 = CFrame.new((Vector3.new(p29.X, p28.bossModel:GetPivot().Position.Y, p29.Z)))
            local t5 = { CFrame.lookAt(p28.bossModel:GetPivot().Position, v8.Position):ToEulerAnglesYXZ() }
            local v9 = v8 * CFrame.Angles(0, t5[2], 0)
            local v10 = p28.bossModel:GetPrimaryPartCFrame():Lerp(v9, 0.25)
            local v11 = v9 - v9.Position
            local v12 = CFrame.new(v10.Position) * v11
            local v13 = p28:getTravelTweenInfo(v12.Position, p30)

            if v13.Time == 0 then
                p31()

                return nil
            end

            local v14 = TweenService:Create(p28.bossModel.PrimaryPart, v13, {
                CFrame = v12
            })

            p28.activeMovementTween = v14
            v14.Completed:Connect(function() -- line: 280
                -- upvalues: v9 (copy), p31 (copy), p28 (copy), p30 (copy), TweenService (copy)
                local v15 = p28:getTravelTweenInfo(v9.Position, p30)
                local v16 = TweenService:Create(p28.bossModel.PrimaryPart, v15, {
                    CFrame = v9
                })

                p28.activeMovementTween = v16
                v16:Play()
                v16.Completed:Wait()
                p31()
            end)
            v14:Play()
        end)
    end)
end

function self.getTravelTweenInfo(p33, p34, p35) -- line: 295
    local v17 = p33:getTravelDuration(p34, p35)

    return TweenInfo.new(v17, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
end

function self.getTravelDuration(p36, p37, p38) -- line: 299
    if p36.bossModel then
        return (math.abs((p36.bossModel:GetPivot().Position - p37).Magnitude / p38))
    end

    return 0
end

function self.handleDropIciclesAction(p39, p40) -- line: 308
    -- upvalues: BossState (copy)
    task.spawn(function() -- line: 309
        -- upvalues: p39 (copy), p40 (copy), BossState (copy)
        task.delay(0.3, function() -- line: 310
            -- upvalues: p39 (copy), p40 (copy), BossState (copy)
            if p40.positions then
                for v19, v20 in p40.positions do
                    local _ = v19 - 1

                    if p39.bossState ~= BossState.DEAD then
                        p39:createIcicle(v20)
                    end
                end
            end

            if p40.follow then
                task.spawn(function() -- line: 329
                    -- upvalues: p39 (copy), p40 (copy), BossState (copy)
                    if not p40.follow then
                        return nil
                    end

                    task.wait(1)

                    local v22 = math.ceil(p40.follow.duration / p40.follow.interval)

                    while v22 > 0 and p39.bossState ~= BossState.DEAD do
                        v22 -= 1

                        for v23, v24 in (p39:getAlivePlayerEntities()) do
                            local _ = v23 - 1

                            p39:createIcicle(v24:getInstance():GetPivot().Position)
                        end

                        task.wait(p40.follow.interval)
                    end
                end)
            end
        end)
    end)
end

function self.createIcicle(p41, p42) -- line: 358
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Misc.Icicle:Clone()

    clone.Position = Vector3.new(p42.X, 950, p42.Z)
    clone.CollisionGroup = "IcicleGroup"
    clone.Parent = Workspace
    clone.Anchored = false

    local connection

    connection = clone.Touched:Connect(function(p43) -- line: 368
        -- upvalues: p41 (copy), clone (copy), connection (ref)
        connection:Disconnect()
        p41:onIcicleCollision(p43, clone)
        task.delay(0.3, function() -- line: 372
            -- upvalues: clone (copy)
            return clone:Destroy()
        end)
    end)
    p41:createIcicleGroundIndicator(clone)

    return clone
end

function self.createIcicleGroundIndicator(p44, p45) -- line: 380
    -- upvalues: make (copy), TweenService (copy)
    if not p44.bossAssets then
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
        Position = Vector3.new(p45.Position.X, p44.bossAssets.Platforms.BossFight.PlatformCenter.Position.Y - 0.2, p45.Position.Z),
        Color = Color3.fromRGB(255, 0, 0),
        Shape = Enum.PartType.Cylinder,
        Parent = p45
    }), TweenInfo.new(2.25, Enum.EasingStyle.Sine), {
        Size = Vector3.new(0.1, 12, 12),
        Transparency = 1
    }):Play()
end

function self.onIcicleCollision(p46, p47, p48) -- line: 416
    -- upvalues: Players (copy), default (copy)
    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    if p47.Name == "BossFight" or not p47:IsDescendantOf(Character) then
        p46:playIcicleCollisionEffect(p48.Position)
        p46:checkForIcicleNearHit(p48.Position)
    else
        default.Client:Get("WinterEventBossIcicleHit"):SendToServer({
            nearHit = false
        })
    end
end

function self.checkForIcicleNearHit(_, p50) -- line: 436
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

    if (p50 - Character).Magnitude <= 15.5 then
        default.Client:Get("WinterEventBossIcicleHit"):SendToServer({
            nearHit = true
        })
    end
end

function self.playIcicleCollisionEffect(p51, p52) -- line: 455
    -- upvalues: Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local v28 = p51:getGroundNormalizedPosition(p52)
    local clone = ReplicatedStorage.Assets.Effects.SnowDebris:Clone()

    clone.Position = v28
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

    if (v28 - Character).Magnitude <= 25 then
        p51:playScreenShake(Vector3.new(0, 0, 0), (Character - v28).Unit)
    end

    p51:playAudio(GameSound.WINTER_BOSS_ICICLE_IMPACT, {
        rollOffMaxDistance = 200,
        volumeMultiplier = 2.5,
        position = v28
    })
end

function self.spawnBoss(p53) -- line: 493
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), BossState (copy)
    p53.bossModel = ReplicatedStorage.Assets.Misc.MinigameMountain.WinterEventBoss:Clone()

    local v30 = p53.bossAssets.Platforms.BossFight.BossSpawn.CFrame + Vector3.new(0, p53.bossModel:GetExtentsSize().Y / 2, 0)

    p53.bossModel:PivotTo(v30)
    p53.bossModel.PrimaryPart.Anchored = true
    p53.bossModel.Parent = Workspace
    p53:setState(BossState.FROZEN)
    p53:spawnBossCube(v30)
end

function self.startBossFight(p54) -- line: 506
    p54:playSpawnAnimation()
    p54:spawnHealthbar()
    p54:startBossTrack()
end

function self.playSpawnAnimation(p55) -- line: 514
    if not p55.bossAnimation then
        return nil
    end

    p55.bossAnimation:AdjustSpeed(1)

    if not p55.bossCube then
        return nil
    end

    local Children = p55.bossCube:GetChildren()

    task.delay(1.5, function() -- line: 526
        -- upvalues: p55 (copy), Children (copy)
        local bossCube = p55.bossCube

        if bossCube ~= nil then
            bossCube = bossCube:GetPivot().Position
        end

        if bossCube then
            p55:playCubeExplosionEffect(bossCube)
        end

        local function v31(p56) -- line: 537
            local v34 = Vector3.new(math.random(-200, 200), math.random(300, 400), math.random(-200, 200)) * p56.Mass

            p56.Anchored = false
            p56:ApplyImpulse(v34)
        end

        for v35, v36 in Children do
            v31(v36, v35 - 1, Children)
        end
    end)
end

function self.spawnBossCube(p57, p58) -- line: 549
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    p57.bossCube = ReplicatedStorage.Assets.Misc.IceBlock:Clone()
    p57.bossCube:PivotTo(p58)
    p57.bossCube.Parent = Workspace
end

function self.playCubeExplosionEffect(p59, p60) -- line: 554
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.IceBreakEffect:Clone()

    clone.Position = p60
    clone.Transparency = 1
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 0.75
    })
    p59:playScreenShake(Vector3.new(0, 0, 0), Vector3.new(0, -25, 0), {
        magnitude = 2
    })
    p59:playAudio(GameSound.WINTER_BOSS_ICE_BREAK, {
        volumeMultiplier = 12,
        position = p60
    })
end

function self.startBossTrack(p61) -- line: 578
    -- upvalues: GameSound (copy)
    p61.bossTrack = p61:playAudio(GameSound.WINTER_BOSS_TRACK, {
        looped = true
    })
end

function self.stopBossTrack(p62) -- line: 583
    if p62.bossTrack then
        p62.bossTrack:Stop()
    end
end

function self.setState(p63, p64) -- line: 588
    local bossState = p63.bossState

    if bossState ~= 0 and bossState == bossState and bossState then
        p63:onStateExit(p63.bossState)
    end

    p63.bossState = p64
    p63:onStateEnter(p63.bossState)
end

function self.onStateEnter(p65, p66) -- line: 597
    -- upvalues: BossState (copy)
    if p66 == BossState.FROZEN then
        p65:handleEnterFrozenState()
    end

    if p66 == BossState.IDLE then
        p65:handleEnterIdleState()
    end

    if p66 == BossState.SUMMON_ICICLES then
        p65:handleEnterSummonIciclesState()
    end

    if p66 == BossState.MOVING then
        p65:handleEnterMovingState()
    end

    if p66 == BossState.SPIN then
        p65:handleEnterSpinState()
    end

    if p66 == BossState.DASH_ATTACK then
        p65:handleEnterDashAttackState()
    end

    if p66 == BossState.SUMMON_SLAM then
        p65:handleEnterSummonSlamState()
    end

    if p66 == BossState.DEAD then
        p65:handleEnterDeadState()
    end

    if p66 == BossState.CHARGE then
        p65:handleEnterChargeState()
    end

    if p66 == BossState.SUMMON_PENGUIN then
        p65:handleEnterSummonPenguinState()
    end

    if p66 ~= BossState.SPIN then
        p65:clearSpinTarget()
    end
end

function self.onStateExit(p67, p68) -- line: 632
    -- upvalues: BossState (copy)
    if p68 == BossState.SPIN then
        p67:handleExitSpinState()
    end

    if p68 == BossState.DASH_ATTACK then
        p67:handleExitDashAttackState()
    end
end

function self.handleEnterFrozenState(p69) -- line: 640
    -- upvalues: AnimationType (copy)
    if not p69.bossModel then
        return nil
    end

    p69:playBossAnimation(AnimationType.WINTER_BOSS_SPAWN, false)
    p69.bossAnimation:AdjustSpeed(0)
end

function self.handleEnterIdleState(p70) -- line: 648
    -- upvalues: AnimationType (copy)
    if not p70.bossModel then
        return nil
    end

    p70:playBossAnimation(AnimationType.WINTER_BOSS_IDLE, true)
end

function self.handleEnterMovingState(p71) -- line: 654
    -- upvalues: AnimationType (copy)
    if not p71.bossModel then
        return nil
    end

    p71:playBossAnimation(AnimationType.WINTER_BOSS_RUN, true)
end

function self.handleEnterSpinState(p72) -- line: 660
    -- upvalues: AnimationType (copy)
    if not p72.bossModel then
        return nil
    end

    p72:playBossAnimation(AnimationType.WINTER_BOSS_SPIN, true)
    p72:toggleSpinTrailEffect(true)
    p72:toggleSpinAudio(true)
end

function self.handleExitSpinState(p73) -- line: 668
    p73:toggleSpinTrailEffect(false)
    p73:toggleSpinAudio(false)
end

function self.toggleSpinAudio(p74, p75) -- line: 672
    -- upvalues: AudioManager (copy), GameSound (copy)
    if not p74.bossModel then
        return nil
    end

    if p74.bossSpinAudioPlayer then
        if p75 then
            p74.bossSpinAudioPlayer:Play()
        else
            p74.bossSpinAudioPlayer:Stop()
        end
    else
        local v37 = p74.bossModel:WaitForChild("UpperTorso", 5)

        if not v37 then
            return nil
        end

        p74.bossSpinAudioPlayer = AudioManager:createAudioPlayer(GameSound.WINTER_BOSS_SPIN_LOOP, {
            looping = true,
            volume = 1.5,
            rollOffMaxDistance = 150,
            play = p75,
            parent = v37
        })
    end
end

function self.toggleSpinTrailEffect(p76, p77) -- line: 700
    if not p76.bossModel then
        return nil
    end

    local ice_hammer = p76.bossModel:FindFirstChild("ice_hammer")

    if ice_hammer ~= nil then
        ice_hammer = ice_hammer:FindFirstChild("Handle")

        if ice_hammer ~= nil then
            ice_hammer = ice_hammer:FindFirstChild("AxeInnerTrail")
        end
    end

    if not ice_hammer then
        return nil
    end

    local ice_hammer2 = p76.bossModel:FindFirstChild("ice_hammer")

    if ice_hammer2 ~= nil then
        ice_hammer2 = ice_hammer2:FindFirstChild("Handle")

        if ice_hammer2 ~= nil then
            ice_hammer2 = ice_hammer2:FindFirstChild("AxeOuterTrail")
        end
    end

    if not ice_hammer2 then
        return nil
    end

    ice_hammer.Enabled = p77
    ice_hammer2.Enabled = p77
end

function self.handleEnterDashAttackState(p78) -- line: 731
    -- upvalues: AudioCategory (copy), AnimationType (copy), GameSound (copy)
    if not p78.bossModel then
        return nil
    end

    p78:playBossAnimation(AnimationType.WINTER_BOSS_DASH_ATTACK, false)
    p78:toggleDashAttackTrailEffect(true)
    p78:playAudio(GameSound.WINTER_BOSS_DASH_ATTACK, {
        rollOffMaxDistance = 500,
        volumeMultiplier = 15,
        position = p78.bossModel:GetPivot().Position,
        category = AudioCategory.EFFECTS
    })
end

function self.handleExitDashAttackState(p79) -- line: 747
    p79:toggleDashAttackTrailEffect(false)
end

function self.toggleDashAttackTrailEffect(p80, p81) -- line: 750
    if not p80.bossModel then
        return nil
    end

    local UpperTorso = p80.bossModel:FindFirstChild("UpperTorso")

    if UpperTorso ~= nil then
        UpperTorso = UpperTorso:FindFirstChild("InnerTrail")
    end

    if not UpperTorso then
        return nil
    end

    local UpperTorso2 = p80.bossModel:FindFirstChild("UpperTorso")

    if UpperTorso2 ~= nil then
        UpperTorso2 = UpperTorso2:FindFirstChild("OuterTrail")
    end

    if not UpperTorso2 then
        return nil
    end

    UpperTorso.Enabled = p81
    UpperTorso2.Enabled = p81
end

function self.handleEnterSummonSlamState(p82) -- line: 775
    -- upvalues: AnimationType (copy)
    if not p82.bossModel then
        return nil
    end

    task.delay(1, function() -- line: 780
        -- upvalues: p82 (copy), AnimationType (copy)
        p82:playBossAnimation(AnimationType.WINTER_BOSS_SLAM_AXE, false)
        task.delay(0.75, function() -- line: 783
            -- upvalues: p82 (copy)
            p82.bossAnimation:AdjustSpeed(0)
            task.delay(0.3, function() -- line: 785
                -- upvalues: p82 (copy)
                p82.bossAnimation:AdjustSpeed(1)
                task.delay(0.35, function() -- line: 787
                    -- upvalues: p82 (copy)
                    p82.bossAnimation:AdjustSpeed(0)
                    p82:playSlamSummonEffect()
                end)
            end)
        end)
    end)
end

function self.handleEnterSummonPenguinState(p83) -- line: 795
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), AnimationType (copy), GameSound (copy)
    if not p83.bossModel then
        return nil
    end

    p83:playBossAnimation(AnimationType.WINTER_BOSS_RAISE_AXE, false)
    task.delay(0.5, function() -- line: 800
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

function self.pullToCenter(_, p85) -- line: 806
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    Character:ApplyImpulse(p85)
end

function self.playSlamSummonEffect(p86) -- line: 818
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    if not p86.bossAssets then
        return nil
    end

    local v38 = p86:getGroundNormalizedPosition(p86.bossAssets.Platforms.BossFight.PlatformCenter.Position)
    local clone = ReplicatedStorage.Assets.Effects.BossSwirl:Clone()

    clone.Position = v38
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 4,
        sizeMultiplier = 1.5
    })
    p86:playScreenShake(Vector3.new(0, 0, 0), Vector3.new(0, -50, 0), {
        duration = 0.3,
        cycles = 8,
        magnitude = 4
    })
    p86:playAudio(GameSound.WINTER_BOSS_AXE_SLAM, {
        position = nil,
        volumeMultiplier = 5
    })

    if p86.propsDestroyed then
        return
    end

    task.delay(3, function() -- line: 854
        -- upvalues: p86 (copy), GameSound (copy)
        p86:playAudio(GameSound.WINTER_BOSS_DEBRIS_FALL, {
            position = nil,
            volumeMultiplier = 5
        })
    end)
    p86.propsDestroyed = true
end

function self.handleEnterSummonIciclesState(p87) -- line: 864
    -- upvalues: AnimationType (copy)
    if not p87.bossModel then
        return nil
    end

    p87:playBossAnimation(AnimationType.WINTER_BOSS_RAISE_AXE, false)
end

function self.handleAxeThrowAction(p88, p89) -- line: 870
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameSound (copy)
    p88:createIndicator(p89.position, 1)

    local bossModel = p88.bossModel

    if bossModel ~= nil then
        bossModel = bossModel:GetPivot().Position
    end

    local bossModel2 = bossModel

    if not bossModel then
        return nil
    end

    local v39 = CFrame.new(bossModel, p89.position)
    local bossModel3 = p88.bossModel

    if bossModel3 ~= nil then
        bossModel3:PivotTo(v39)
    end

    p88:playBossAnimation(AnimationType.WINTER_BOSS_THROW, false, 0.5)

    local bossModel4 = p88.bossModel

    if bossModel4 ~= nil then
        bossModel4 = bossModel4:WaitForChild("ice_hammer", 3)

        if bossModel4 ~= nil then
            bossModel4 = bossModel4:WaitForChild("Handle", 3)
        end
    end

    local clone = ReplicatedStorage.Assets.Effects.IceHammer:Clone()
    local bossAnimation
    local bossAnimation2 = p88.bossAnimation

    if bossAnimation2 ~= nil then
        local throw = bossAnimation2:GetMarkerReachedSignal("throw")
        local bossModel = bossModel4

        bossAnimation2 = throw:Connect(function() -- line: 899
            -- upvalues: p88 (copy), p89 (copy), bossModel2 (ref), clone (copy), bossAnimation (ref), bossModel (copy), AudioManager (copy), TweenService (copy), Workspace (copy), GameSound (copy)
            local bossAnimation2 = bossAnimation

            if bossAnimation2 ~= nil then
                bossAnimation2:Disconnect()
            end

            local bossModel3 = p88.bossModel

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
            p88.axeClone = clone
            p88:hideAxe()

            local v41 = TweenService:Create(clone, TweenInfo.new(0.2), {
                CFrame = CFrame.new(p89.position, bossModel2) * CFrame.Angles(3.141592653589793, -1.5707963267948966, 0.7853981633974483)
            })

            v41:Play()
            v41.Completed:Connect(function() -- line: 925
                -- upvalues: p89 (copy), AudioManager (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.JUGGERNAUT_GROUND_SMASH, {
                    rollOffMaxDistance = 220,
                    position = p89.position
                })
            end)
        end)
    end

    bossAnimation = bossAnimation2
end

function self.handleEnterChargeState(p90) -- line: 936
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    p90:playBossAnimation(AnimationType.WINTER_BOSS_RUN, true)

    local bossModel = p90.bossModel

    if bossModel ~= nil then
        bossModel = bossModel:FindFirstChild("Humanoid")

        if bossModel ~= nil then
            bossModel = bossModel:FindFirstChild("Animator")
        end
    end

    if bossModel then
        local v42 = AnimationUtil:playAnimation(bossModel, GameAnimationUtil:getAssetId(AnimationType.CHARGE_SHIELD_CHARGE), {
            looped = true
        })

        task.delay(0.5, function() -- line: 950
            -- upvalues: v42 (copy)
            if v42 ~= nil then
                v42:Stop()
            end

            if v42 ~= nil then
                v42:Destroy()
            end
        end)
    end

    task.delay(0.5, function() -- line: 961
        -- upvalues: p90 (copy), AnimationType (copy)
        local bossAnimation = p90.bossAnimation

        if bossAnimation ~= nil then
            bossAnimation:Stop()
        end

        p90:playBossAnimation(AnimationType.WINTER_BOSS_IDLE, true)

        local axeClone = p90.axeClone

        if axeClone ~= nil then
            axeClone:Destroy()
        end

        p90.axeClone = nil
        p90:showAxe()
    end)
end

function self.handleEnterAxeSpinState(p91, p92) -- line: 975
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    local bossModel = p91.bossModel

    if bossModel ~= nil then
        bossModel = bossModel:FindFirstChild("Humanoid")

        if bossModel ~= nil then
            bossModel = bossModel:FindFirstChild("Animator")
        end
    end

    local bossModel2 = p91.bossModel

    if bossModel2 ~= nil then
        bossModel2 = bossModel2.PrimaryPart

        if bossModel2 ~= nil then
            bossModel2 = bossModel2.Position
        end
    end

    if not (bossModel and bossModel2) then
        return nil
    end

    local bossModel3 = p91.bossModel

    if bossModel3 ~= nil then
        bossModel3:PivotTo(CFrame.new(bossModel2, p92))
    end

    local v43 = AnimationUtil:playAnimation(bossModel, GameAnimationUtil:getAssetId(AnimationType.WINTER_BOSS_SPIN_AXE), {
        looped = false
    })

    if v43 then
        v43:GetMarkerReachedSignal("hold"):Connect(function() -- line: 1003
            -- upvalues: v43 (copy)
            v43:AdjustSpeed(0)
        end)
    end

    task.delay(0.5, function() -- line: 1007
        -- upvalues: p91 (copy)
        p91:hideAxe()
    end)
    task.delay(3.5, function() -- line: 1010
        -- upvalues: bossModel (ref), v43 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        if v43 ~= nil then
            v43:Stop()
        end

        if v43 ~= nil then
            v43:Destroy()
        end

        AnimationUtil:playAnimation(bossModel, GameAnimationUtil:getAssetId(AnimationType.HARPOON_RETURN), {
            looped = false
        })
    end)
end

function self.handleEnterDeadState(p93) -- line: 1024
    -- upvalues: AnimationType (copy)
    if not p93.bossModel then
        return nil
    end

    local PrimaryPart = p93.bossModel.PrimaryPart

    if PrimaryPart then
        PrimaryPart.CanCollide = false
    end

    if p93.bossAnimation then
        p93.bossAnimation:Stop()
    end

    if p93.activeMovementTween and p93.activeMovementTween.PlaybackState == Enum.PlaybackState.Playing then
        p93.activeMovementTween:Pause()
        p93.activeMovementTween:Destroy()
    end

    p93:toggleSpinAudio(false)
    p93:stopBossTrack()
    p93:playScreenShake(Vector3.new(0, 0, 0), Vector3.new(0, -30, 0), {
        magnitude = 3.5
    })
    p93:playBossAnimation(AnimationType.WINTER_BOSS_DEATH, false)
    task.delay(2.75, function() -- line: 1053
        -- upvalues: p93 (copy)
        p93:playScreenShake(Vector3.new(0, 0, 0), Vector3.new(0, -30, 0), {
            magnitude = 3.5
        })
        p93.bossAnimation:AdjustSpeed(0)
    end)
end

function self.playBossAnimation(p94, p95, p96, p97) -- line: 1061
    -- upvalues: AnimationUtil (copy), GameAnimationUtil (copy)
    local v44 = p96 ~= nil and p96
    local v45 = if p97 == nil then 1 else p97

    if not p94.bossModel then
        return nil
    end

    local Humanoid = p94.bossModel:FindFirstChild("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChild("Animator")
    end

    if not Humanoid then
        return nil
    end

    if p94.bossAnimation and p94.bossAnimation.IsPlaying then
        p94.bossAnimation:Stop()
    end

    p94.bossAnimation = AnimationUtil:playAnimation(Humanoid, GameAnimationUtil:getAssetId(p95), {
        looped = v44
    })

    local bossAnimation = p94.bossAnimation

    if bossAnimation ~= nil then
        bossAnimation:AdjustSpeed(v45)
    end
end

function self.getAlivePlayerEntities(_) -- line: 1090
    -- upvalues: RuntimeLib (copy), PlayerEntity (copy), EntityUtil (copy)
    local t9 = {}

    for v46, v47 in (EntityUtil:getAliveEntityInstances()) do
        local _ = v46 - 1
        local v48 = EntityUtil:getEntity(v47)

        if RuntimeLib.instanceof(v48, PlayerEntity) then
            table.insert(t9, v48)
        end
    end

    return t9
end

function self.playScreenShake(_, p100, p101, p102) -- line: 1104
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.ScreenShakeController:shake(p100, p101, p102)
end

function self.playAudio(_, p104, p105) -- line: 1107
    -- upvalues: AudioManager (copy)
    local t10 = {}

    for v49, v50 in p105 or {} do
        t10[v49] = v50
    end

    return AudioManager:playAudioPlayer(p104, t10)
end

function self.getGroundNormalizedPosition(_, p107) -- line: 1116
    return (Vector3.new(p107.X, 786, p107.Z))
end

function self.listenForBossSpinRequest(p108) -- line: 1119
    -- upvalues: default (copy)
    default.Client:Get("WinterEventBossSpin"):Connect(function(p109) -- line: 1120
        -- upvalues: p108 (copy)
        p108:markSpinTarget(p109.target)
    end)
end

function self.markSpinTarget(p110, p111) -- line: 1124
    -- upvalues: ColorUtil (copy), make (copy), Players (copy), images (copy)
    if p111 == Players.LocalPlayer then
        return nil
    end

    p110:clearSpinTarget()

    local Character = p111.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    p110.spinTargetMark = make("BillboardGui", {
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

function self.clearSpinTarget(p112) -- line: 1153
    local spinTargetMark = p112.spinTargetMark

    if spinTargetMark ~= nil then
        spinTargetMark:Destroy()
    end

    p112.spinTargetMark = nil
end

function self.createIndicator(p113, p114, p115) -- line: 1160
    -- upvalues: make (copy), TweenService (copy), Workspace (copy)
    local v51 = if p115 == nil then 2.25 else p115

    if not p113.bossAssets then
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
        Position = Vector3.new(p114.X, p113.bossAssets.Platforms.BossFight.PlatformCenter.Position.Y - 0.2, p114.Z),
        Color = Color3.fromRGB(255, 0, 0),
        Shape = Enum.PartType.Cylinder,
        Parent = Workspace
    }), TweenInfo.new(v51, Enum.EasingStyle.Sine), {
        Size = Vector3.new(0.1, 30, 30),
        Transparency = 1
    }):Play()
end

function self.hideAxe(p116) -- line: 1199
    local bossModel = p116.bossModel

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

    local function v55(p117) -- line: 1211
        if p117:IsA("MeshPart") then
            p117.Transparency = 1
        end
    end

    for v56, v57 in Descendants do
        local _ = v56 - 1

        if v57:IsA("MeshPart") then
            v57.Transparency = 1
        end
    end
end

function self.showAxe(p118) -- line: 1221
    local bossModel = p118.bossModel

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

    local function v58(p119) -- line: 1233
        if p119:IsA("MeshPart") then
            p119.Transparency = 0
        end
    end

    for v59, v60 in Descendants do
        local _ = v59 - 1

        if v60:IsA("MeshPart") then
            v60.Transparency = 0
        end
    end
end

KnitClient.CreateController(self.new())

return nil
