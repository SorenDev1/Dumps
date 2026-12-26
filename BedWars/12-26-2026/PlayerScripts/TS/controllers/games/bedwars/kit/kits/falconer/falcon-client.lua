-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, RandomUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "game", "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "falconer", "falcon-constants")
local AGGRO_SPEED, ATTACK_RANGE, FALCON_STATE_ATTRIBUTE, FalconState = v1.AGGRO_SPEED, v1.ATTACK_RANGE, v1.FALCON_STATE_ATTRIBUTE, v1.FalconState
local MIN_DISTANCE_TO_TELEPORT, MIN_MOVE_DISTANCE_TO_TARGET, MIN_Y, RECALL_SPEED = v1.MIN_DISTANCE_TO_TELEPORT, v1.MIN_MOVE_DISTANCE_TO_TARGET, v1.MIN_Y, v1.RECALL_SPEED
local SCOUTING_HEIGHT, SCOUTING_RADIUS, SCOUTING_SPEED = v1.SCOUTING_HEIGHT, v1.SCOUTING_RADIUS, v1.SCOUTING_SPEED
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatefulEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity").StatefulEntity
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local MathUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil
local t1 = {
    GameSound.FALCON_SCREECH,
    GameSound.FALCON_SCREECH_2,
    GameSound.FALCON_SCREECH_3
}
local t2 = {
    GameSound.FALCON_CRY,
    GameSound.FALCON_CRY_2,
    GameSound.FALCON_CRY_3
}
local t3 = {
    GameSound.FALCON_WING_FLAP_1,
    GameSound.FALCON_WING_FLAP_2,
    GameSound.FALCON_WING_FLAP_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 48
        return "FalconClient"
    end,
    __index = StatefulEntity
})

self.__index = self

function self.new(...) -- line: 54
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5, p6) -- line: 58
    -- upvalues: KnitClient (copy), Players (copy), FALCON_STATE_ATTRIBUTE (copy), FalconState (copy), StatefulEntity (copy), StatefulEntityTag (copy)
    p1.lastOwnerPositionPolledTime = 0
    p1.elapsedTime = 0
    p1.visible = false
    p1.entityHealthbarOn = false
    p1.lastAttackAnimationTime = 0

    local v4 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p5)

    if v4 ~= nil then
        v4 = v4.falconer
    end

    StatefulEntity.constructor(p1, FalconState.SPAWNING, StatefulEntityTag.FALCON, p2, p3, v4)
    p1.serverInstance = p4
    p1.owner = p5
    p1.kitSkinConfig = v4

    local Team = p5:GetAttribute("Team")
    local gameEntity = p1.gameEntity

    if gameEntity ~= nil then
        gameEntity:SetAttribute("Team", Team)
    end

    if p1.owner == Players.LocalPlayer then
        KnitClient.Controllers.FalconerController:setFalconReference(p1.serverInstance)
    end

    p1:setUpAnimationTrack()

    local Attribute = p4:GetAttribute(FALCON_STATE_ATTRIBUTE)

    if type(Attribute) ~= "number" or not (FalconState.SPAWNING <= Attribute) or not (Attribute <= FalconState.AGGRO) then
        Attribute = p6
    end

    if p1.activeState == FalconState.SPAWNING and Attribute ~= FalconState.SPAWNING then
        p1:setEntityState(Attribute)
    end
end

function self.setStrikeZoneEpicenter(p7, p8) -- line: 89
    p7.strikeZoneEpicenter = p8
end

function self.setTarget(p9, p10) -- line: 92
    p9.currentTarget = p10
end

function self.setPosition(p11, p12) -- line: 95
    local gameEntity = p11.gameEntity

    if gameEntity ~= nil then
        gameEntity:PivotTo(p12)
    end
end

function self.destroy(p13) -- line: 101
    -- upvalues: Flamework (copy), KnitClient (copy), Players (copy)
    if not (p13.gameEntity or p13.serverInstance) then
        return nil
    end

    local serverInstance = p13.serverInstance

    p13.alive = false
    p13.deathMaid:DoCleaning()
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("StatefulEntityHpBarBillboard_" .. tostring(p13.entityUUID))
    p13.entityHealthbarOn = false

    if p13.owner == Players.LocalPlayer and serverInstance then
        KnitClient.Controllers.FalconerController:clearFalconReference(serverInstance)
    end

    local gameEntity = p13.gameEntity

    if gameEntity ~= nil then
        gameEntity:Destroy()
    end

    p13.gameEntity = nil
    p13.serverInstance = nil
end

function self.createEntityHealthbar(p14) -- line: 120
    -- upvalues: Flamework (copy), StatefulEntityHpBarBillboard (copy)
    if p14.entityHealthbarOn then
        return nil
    end

    if p14.gameEntity and p14.serverInstance then
        local v6 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController")
        local t7 = {
            app = StatefulEntityHpBarBillboard,
            appId = "StatefulEntityHpBarBillboard_" .. tostring(p14.entityUUID)
        }
        local t8 = {
            gameEntity = p14.gameEntity,
            serverInstance = p14.serverInstance
        }
        local kitSkinConfig = p14.kitSkinConfig

        if kitSkinConfig ~= nil then
            kitSkinConfig = kitSkinConfig.healthBarOffset
        end

        t8.hpBarOffset = if kitSkinConfig == nil then Vector3.new(0, 2, 0) else kitSkinConfig
        t8.maxDistance = 150
        p14.entityHealthbarOn = v6:openApp(t7, t8, nil, p14.gameEntity)
    end
end

function self.createGameEntity(p15, p16, p17) -- line: 148
    -- upvalues: make (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), StatefulEntityUtil (copy)
    local v7 = if p17 == nil then p17 else p17.falconModel

    if v7 == nil then
        v7 = ReplicatedStorage.Assets.Misc.Eagle
    end

    local clone = v7:Clone()

    CollectionService:AddTag(clone, "FirstPersonHidden")
    make("BodyForce", {
        Name = "FalconForce",
        Force = Vector3.new(0, Workspace.Gravity * clone.PrimaryPart.AssemblyMass, 0),
        Parent = clone.PrimaryPart
    })
    StatefulEntityUtil:setEntityIgnoreQuery(clone)
    StatefulEntityUtil:setClientEntityNotCollidable(clone)
    clone:PivotTo(p16)
    p15.gameEntity = clone
    p15:setFalconVisible(false, false, p17)
    clone.Parent = Workspace
    p15:onHeartbeat()
    p15:registerClientGameEntity(clone)
end

function self.onEntityDamaged(p18, _, _) -- line: 177
    -- upvalues: AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), FalconState (copy), t1 (copy)
    if not p18.gameEntity or p18.activeState == FalconState.SPAWNING or p18.activeState == FalconState.RECALLED then
        return nil
    end

    local kitSkinConfig = p18.kitSkinConfig

    if kitSkinConfig ~= nil then
        kitSkinConfig = kitSkinConfig.sounds

        if kitSkinConfig ~= nil then
            kitSkinConfig = kitSkinConfig.screechSounds
        end
    end

    if kitSkinConfig == nil then
        kitSkinConfig = t1
    end

    if #kitSkinConfig ~= 0 then
        AudioManager:playAudio(RandomUtil.fromList(unpack(kitSkinConfig)), {
            rollOffMaxDistance = 50,
            position = p18.gameEntity:GetPivot().Position,
            category = AudioCategory.EFFECTS
        })
    end

    local v9 = AnimationUtil:playAnimation(p18.gameEntity, GameAnimationUtil:getAssetId(AnimationType.FALCON_RECOIL), {
        looped = false
    })

    if v9 then
        v9:AdjustSpeed(1.5)
        v9.Priority = Enum.AnimationPriority.Action3
    end
end

function self.onEntityDeath(p21) -- line: 212
    -- upvalues: KnitClient (copy), Players (copy)
    if p21.owner == Players.LocalPlayer then
        KnitClient.Controllers.FalconerController:unmountFalconHealthbarGui()
    end
end

function self.onStateEnter(p22, p23) -- line: 217
    -- upvalues: FalconState (copy)
    if p23 == FalconState.RECALLED then
        p22:enterRecalledState()
    end

    if p23 == FalconState.SCOUTING then
        p22:enterScoutingState()
    end

    if p23 == FalconState.AGGRO then
        p22:enterAggroState()
    end
end

function self.onStateExit(_, _) -- line: 228
end

function self.handleActionRequest(_, _, _) -- line: 230
end

function self.onHeartbeat(p29) -- line: 232
    -- upvalues: AnimationUtil (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ATTACK_RANGE (copy), FalconState (copy)
    local lastOwnerPositionPolledTime = p29.lastOwnerPositionPolledTime

    if lastOwnerPositionPolledTime == 0 or lastOwnerPositionPolledTime ~= lastOwnerPositionPolledTime or not lastOwnerPositionPolledTime then
        p29.lastOwnerPositionPolledTime = 0
    end

    local connection = RunService.Heartbeat:Connect(function(p30) -- line: 237
        -- upvalues: p29 (copy), AnimationUtil (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ATTACK_RANGE (copy), FalconState (copy)
        if p29.lastOwnerPositionPolledTime + 1 < Workspace:GetServerTimeNow() then
            local owner = p29.owner

            if owner ~= nil then
                owner = owner.Character

                if owner ~= nil then
                    owner = owner.PrimaryPart

                    if owner ~= nil then
                        owner = owner.Position
                    end
                end
            end

            p29.lastOwnerPosition = owner
            p29.lastOwnerPositionPolledTime = Workspace:GetServerTimeNow()
        end

        if not (p29.gameEntity and p29.gameEntity.Parent) then
            return nil
        end

        if p29.activeState == FalconState.RECALLED then
            p29:followOwner(p30)
        end

        if p29.activeState == FalconState.SCOUTING then
            p29:scoutStrikeZone(p30)
        end

        if p29.activeState ~= FalconState.AGGRO then
            return
        end

        if not p29.currentTarget then
            return nil
        end

        local currentTarget = p29.currentTarget

        if currentTarget ~= nil then
            currentTarget = currentTarget.PrimaryPart

            if currentTarget ~= nil then
                currentTarget = currentTarget.Position
            end
        end

        local Position = p29.gameEntity:GetPivot().Position

        if not (p29.currentTarget and currentTarget and Position) then
            return nil
        end

        p29:moveTowardsCurrentTarget(p30)

        local Magnitude = (currentTarget - Position).Magnitude

        if Magnitude == 0 or Magnitude ~= Magnitude then
            Magnitude = false
        end

        if not ((not Magnitude or (currentTarget - Position).Magnitude < ATTACK_RANGE + 5) and p29.lastAttackAnimationTime + 2 < Workspace:GetServerTimeNow()) then
            return
        end

        p29.lastAttackAnimationTime = Workspace:GetServerTimeNow()

        local v10 = AnimationUtil:playAnimation(p29.gameEntity, GameAnimationUtil:getAssetId(AnimationType.FALCON_ATTACK), {
            looped = false
        })

        if v10 then
            v10:AdjustSpeed(1.5)
            v10.Priority = Enum.AnimationPriority.Action
        end
    end)

    p29.deathMaid:GiveTask(connection)
end

function self.moveTowardsCurrentTarget(p31, p32) -- line: 299
    -- upvalues: AGGRO_SPEED (copy)
    if not (p31.currentTarget and p31.gameEntity) then
        return nil
    end

    local currentTarget = p31.currentTarget

    if currentTarget ~= nil then
        currentTarget = currentTarget.PrimaryPart

        if currentTarget ~= nil then
            currentTarget = currentTarget.Position
        end
    end

    if not currentTarget then
        return nil
    end

    p31:moveToTargetPosition(currentTarget, AGGRO_SPEED, currentTarget, p32)
end

function self.followOwner(p33, p34) -- line: 316
    -- upvalues: AudioCategory (copy), AudioManager (copy), MIN_DISTANCE_TO_TELEPORT (copy), MIN_Y (copy), RECALL_SPEED (copy), GameSound (copy)
    if not (p33.owner and p33.owner.Character and p33.gameEntity) then
        return nil
    end

    local Character = p33.owner.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local Character2 = p33.owner.Character

    if Character2 ~= nil then
        Character2 = Character2:FindFirstChild("LeftUpperArm")

        if Character2 ~= nil then
            Character2 = Character2:FindFirstChild("LeftShoulderAttachment")
        end
    end

    if Character2 ~= nil then
        Character2 = Character2.WorldPosition
    end

    if Character2 == nil then
        Character2 = Character
    end

    local v11 = Character2 + Vector3.new(0, 10, 0)
    local v13 = Vector3.new(v11.X, math.max(v11.Y, MIN_Y), v11.Z)
    local v14 = not p33.lastOwnerPosition

    if not v14 then
        local lastOwnerPosition = p33.lastOwnerPosition

        if lastOwnerPosition then
            lastOwnerPosition = (p33.lastOwnerPosition - Character).Magnitude

            if lastOwnerPosition ~= 0 and lastOwnerPosition == lastOwnerPosition then
                lastOwnerPosition = lastOwnerPosition and (p33.lastOwnerPosition - Character).Magnitude > MIN_DISTANCE_TO_TELEPORT
            end
        end

        v14 = lastOwnerPosition
    end

    if v14 ~= 0 and v14 == v14 and v14 then
        p33.gameEntity:PivotTo(CFrame.new(v13))

        return nil
    end

    p33:moveToTargetPosition(v13, RECALL_SPEED, v13, p34)

    local Magnitude = (p33.gameEntity:GetPivot().Position - v13).Magnitude

    if not (p33.visible and Magnitude < 10) then
        return
    end

    p33:playDesummonEffects(p33.gameEntity:GetPivot())

    local Position = p33.gameEntity:GetPivot().Position
    local kitSkinConfig = p33.kitSkinConfig

    if kitSkinConfig ~= nil then
        kitSkinConfig = kitSkinConfig.sounds

        if kitSkinConfig ~= nil then
            kitSkinConfig = kitSkinConfig.desummonSound
        end
    end

    if kitSkinConfig == nil then
        kitSkinConfig = GameSound.FALCON_DESUMMON
    end

    AudioManager:playAudio(kitSkinConfig, {
        rollOffMaxDistance = 60,
        position = Position,
        category = AudioCategory.EFFECTS
    })
end

function self.moveToTargetPosition(p35, p36, p37, p38, p39) -- line: 393
    -- upvalues: MIN_MOVE_DISTANCE_TO_TARGET (copy), MathUtil (copy)
    if not p35.gameEntity then
        return nil
    end

    local Position = p35.gameEntity:GetPivot().Position
    local v15 = p36 - Position
    local v16 = MathUtil.getUnitVector3(v15, MIN_MOVE_DISTANCE_TO_TARGET)

    if not v16 then
        return nil
    end

    local v18 = Position + v16 * math.min(p37 * p39, v15.Magnitude)
    local v19 = MathUtil.getUnitVector3(p38 - v18) or v16

    p35.gameEntity:PivotTo(CFrame.new(v18, v18 + v19))
end

function self.enterRecalledState(p40) -- line: 409
    -- upvalues: Flamework (copy), KnitClient (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("StatefulEntityHpBarBillboard_" .. tostring(p40.entityUUID))
    p40.entityHealthbarOn = false

    if not p40.owner then
        return nil
    end

    KnitClient.Controllers.FalconerController:disableRecallFalcon(p40.owner)

    if p40.divingTrack then
        p40.divingTrack:Stop()
    end

    if p40.soaringTrack then
        p40.soaringTrack:Play()
    end
end

function self.enterScoutingState(p41) -- line: 423
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), GameSound (copy), t3 (copy)
    p41.elapsedTime = 0

    if not p41.visible then
        task.defer(function() -- line: 426
            -- upvalues: p41 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy), t3 (copy)
            local gameEntity = p41.gameEntity

            if gameEntity ~= nil then
                gameEntity = gameEntity:GetPivot()
            end

            if gameEntity then
                p41:playSummonEffects(gameEntity)
            end

            if p41.gameEntity then
                local Position = p41.gameEntity:GetPivot().Position
                local kitSkinConfig = p41.kitSkinConfig

                if kitSkinConfig ~= nil then
                    kitSkinConfig = kitSkinConfig.sounds

                    if kitSkinConfig ~= nil then
                        kitSkinConfig = kitSkinConfig.summonSound
                    end
                end

                if kitSkinConfig == nil then
                    kitSkinConfig = GameSound.FALCON_SUMMON
                end

                AudioManager:playAudio(kitSkinConfig, {
                    rollOffMaxDistance = 60,
                    position = Position,
                    category = AudioCategory.EFFECTS
                })

                local kitSkinConfig2 = p41.kitSkinConfig

                if kitSkinConfig2 ~= nil then
                    kitSkinConfig2 = kitSkinConfig2.sounds

                    if kitSkinConfig2 ~= nil then
                        kitSkinConfig2 = kitSkinConfig2.wingFlapSounds
                    end
                end

                if kitSkinConfig2 == nil then
                    kitSkinConfig2 = t3
                end

                if #kitSkinConfig2 ~= 0 then
                    AudioManager:playAudio(RandomUtil.fromList(unpack(kitSkinConfig2)), {
                        rollOffMaxDistance = 50,
                        position = Position,
                        category = AudioCategory.EFFECTS
                    })
                end

                local kitSkinConfig3 = p41.kitSkinConfig

                if kitSkinConfig3 ~= nil then
                    kitSkinConfig3 = kitSkinConfig3.sounds

                    if kitSkinConfig3 ~= nil then
                        kitSkinConfig3 = kitSkinConfig3.chirpSounds
                    end
                end

                if kitSkinConfig3 and #kitSkinConfig3 ~= 0 then
                    AudioManager:playAudio(RandomUtil.fromList(unpack(kitSkinConfig3)), {
                        rollOffMaxDistance = 50,
                        position = Position,
                        category = AudioCategory.EFFECTS
                    })
                end
            end
        end)
    end

    if p41.divingTrack then
        p41.divingTrack:Stop()
    end

    if p41.soaringTrack then
        p41.soaringTrack:Play()
    end

    p41:createEntityHealthbar()

    if not p41.owner then
        return nil
    end

    KnitClient.Controllers.FalconerController:enableRecallFalcon(p41.owner)
end

function self.enterAggroState(p42) -- line: 503
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), t2 (copy)
    if not p42.gameEntity then
        return nil
    end

    if not p42.visible then
        p42:setFalconVisible(true, false)
    end

    local kitSkinConfig = p42.kitSkinConfig

    if kitSkinConfig ~= nil then
        kitSkinConfig = kitSkinConfig.sounds

        if kitSkinConfig ~= nil then
            kitSkinConfig = kitSkinConfig.crySounds
        end
    end

    if kitSkinConfig == nil then
        kitSkinConfig = t2
    end

    if #kitSkinConfig ~= 0 then
        AudioManager:playAudio(RandomUtil.fromList(unpack(kitSkinConfig)), {
            rollOffMaxDistance = 200,
            position = p42.gameEntity:GetPivot().Position,
            category = AudioCategory.EFFECTS
        })
    end

    if p42.soaringTrack then
        p42.soaringTrack:Stop()
    end

    if p42.divingTrack then
        p42.divingTrack:Play()
    end

    p42:createEntityHealthbar()
end

function self.scoutStrikeZone(p43, p44) -- line: 537
    -- upvalues: SCOUTING_HEIGHT (copy), SCOUTING_RADIUS (copy), SCOUTING_SPEED (copy)
    if not p43.strikeZoneEpicenter or not p43.gameEntity then
        return nil
    end

    p43.elapsedTime += p44

    local v23 = p43.strikeZoneEpicenter + Vector3.new(math.sin(p43.elapsedTime) * SCOUTING_RADIUS, SCOUTING_HEIGHT, math.cos(p43.elapsedTime) * SCOUTING_RADIUS)

    p43:moveToTargetPosition(v23, SCOUTING_SPEED, v23, p44)
end

function self.playSummonEffects(p45, p46) -- line: 550
    -- upvalues: CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy)
    p45:setFalconVisible(true, true)

    local kitSkinConfig = p45.kitSkinConfig

    if kitSkinConfig ~= nil then
        kitSkinConfig = kitSkinConfig.summonEffect
    end

    if kitSkinConfig == nil then
        kitSkinConfig = ReplicatedStorage.Assets.Effects.EagleSummon
    end

    local clone = kitSkinConfig:Clone()

    clone.Parent = Workspace

    local currentTarget = p45.currentTarget

    if currentTarget ~= nil then
        currentTarget = currentTarget.PrimaryPart

        if currentTarget ~= nil then
            currentTarget = currentTarget.Position
        end
    end

    clone.CFrame = if currentTarget then CFrame.new(p46.Position, p45.currentTarget.PrimaryPart.Position) else p46

    local Specs, Wind = clone.RootAttachment.Specs, clone.RootAttachment.Wind
    local SummonCircle = clone.SummonCircle.SummonCircle

    SummonCircle:Emit(1)

    local Smoke = clone.Smoke

    Smoke:Emit(25)

    local FeatherParticle = clone.Feathers.FeatherParticle

    FeatherParticle:Emit(10)

    if p45.owner == Players.LocalPlayer then
        CollectionService:AddTag(Specs, "FirstPersonHidden")
        CollectionService:AddTag(Wind, "FirstPersonHidden")
        CollectionService:AddTag(SummonCircle, "FirstPersonHidden")
        CollectionService:AddTag(Smoke, "FirstPersonHidden")
        CollectionService:AddTag(FeatherParticle, "FirstPersonHidden")
    end

    task.delay(0.75, function() -- line: 591
        -- upvalues: Specs (copy), Wind (copy)
        Specs.Enabled = false
        Wind.Enabled = false
    end)
    task.delay(2.5, function() -- line: 595
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.playDesummonEffects(p47, p48) -- line: 599
    -- upvalues: CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy)
    p47:setFalconVisible(false, true)

    local kitSkinConfig = p47.kitSkinConfig

    if kitSkinConfig ~= nil then
        kitSkinConfig = kitSkinConfig.desummonEffect
    end

    local v25

    if kitSkinConfig ~= nil then
        v25 = kitSkinConfig
    else
        local kitSkinConfig = p47.kitSkinConfig

        if kitSkinConfig ~= nil then
            kitSkinConfig = kitSkinConfig.summonEffect
        end

        v25 = if kitSkinConfig ~= nil then kitSkinConfig else ReplicatedStorage.Assets.Effects.EagleSummon
    end

    local clone = v25:Clone()

    clone.Parent = Workspace

    local currentTarget = p47.currentTarget

    if currentTarget ~= nil then
        currentTarget = currentTarget.PrimaryPart

        if currentTarget ~= nil then
            currentTarget = currentTarget.Position
        end
    end

    if currentTarget then
        CFrame.new(p48.Position, p47.currentTarget.PrimaryPart.Position)
    end

    clone.CFrame = p48

    local Specs, Wind = clone.RootAttachment.Specs, clone.RootAttachment.Wind
    local SummonCircle = clone.SummonCircle.SummonCircle

    SummonCircle:Emit(1)

    local Smoke = clone.Smoke

    Smoke:Emit(20)

    if p47.owner == Players.LocalPlayer then
        CollectionService:AddTag(Specs, "FirstPersonHidden")
        CollectionService:AddTag(Wind, "FirstPersonHidden")
        CollectionService:AddTag(SummonCircle, "FirstPersonHidden")
        CollectionService:AddTag(Smoke, "FirstPersonHidden")
    end

    task.delay(0.5, function() -- line: 643
        -- upvalues: Specs (copy), Wind (copy)
        Specs.Enabled = false
        Wind.Enabled = false
    end)
    task.delay(2, function() -- line: 647
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.setFalconVisible(p49, p50, p51, p52) -- line: 651
    -- upvalues: TweenService (copy)
    local v26 = if p52 == nil then p49.kitSkinConfig else p52
    local v27 = if p50 then 0 else 1

    for _, v28 in p49:getFalconMeshes(v26) do
        if p51 then
            TweenService:Create(v28, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                Transparency = v27
            }):Play()
        else
            v28.Transparency = v27
        end
    end

    local gameEntity = p49.gameEntity

    if gameEntity ~= nil then
        gameEntity = gameEntity:GetDescendants()
    end

    if gameEntity == nil then
        gameEntity = {}
    end

    for _, v29 in gameEntity do
        if v29:IsA("Trail") then
            if p50 then
                v29.Transparency = NumberSequence.new(0.7, 0.925)
            else
                v29.Transparency = NumberSequence.new(1)
            end
        end
    end

    p49.visible = p50
end

function self.getFalconMeshes(p53, p54) -- line: 680
    local v30 = if p54 == nil then p53.kitSkinConfig else p54
    local gameEntity = p53.gameEntity

    if gameEntity ~= nil then
        local Descendants = gameEntity:GetDescendants()

        local function v31(p55) -- line: 687
            return p55:IsA("MeshPart")
        end

        gameEntity = {}

        local n1 = 0

        for v32, v33 in Descendants do
            local _ = v32 - 1

            if v33:IsA("MeshPart") == true then
                n1 += 1
                gameEntity[n1] = v33
            end
        end
    end

    if gameEntity and #gameEntity ~= 0 then
        return gameEntity
    end

    local gameEntity2 = p53.gameEntity

    if gameEntity2 ~= nil then
        local v34 = if v30 == nil then v30 else v30.falconMeshName

        if v34 == nil then
            v34 = "falcon"
        end

        gameEntity2 = gameEntity2:FindFirstChild(v34, true)
    end

    if if gameEntity2 == nil then gameEntity2 else gameEntity2:IsA("BasePart") then
        return { gameEntity2 }
    end

    return {}
end

function self.setUpAnimationTrack(p56) -- line: 725
    -- upvalues: default (copy), AnimationType (copy), GameAnimationUtil (copy)
    if not p56.gameEntity then
        return nil
    end

    local v35 = p56.gameEntity:WaitForChild("AnimationController", 5)

    if not v35 then
        default.Warn("Timed out waiting for " .. p56.gameEntity:GetFullName() .. ".AnimationController")

        return nil
    end

    local v36 = v35:WaitForChild("Animator", 5)

    if v36 then
        p56.soaringTrack = v36:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.FALCON_WING_FLAP))

        if p56.soaringTrack then
            p56.soaringTrack.Priority = Enum.AnimationPriority.Idle
        end

        p56.soaringTrack.Looped = true
        p56.divingTrack = v36:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.FALCON_DIVE))

        if p56.soaringTrack then
            p56.soaringTrack.Priority = Enum.AnimationPriority.Movement
        end

        p56.divingTrack.Looped = true

        return
    end

    default.Warn("Timed out waiting for " .. v35:GetFullName() .. ".Animator")

    return nil
end

return {
    FalconClient = self
}
