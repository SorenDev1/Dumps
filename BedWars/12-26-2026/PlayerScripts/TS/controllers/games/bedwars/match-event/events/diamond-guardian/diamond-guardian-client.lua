-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, RandomUtil, AudioManager = out.AnimationUtil, out.RandomUtil, out.AudioManager
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "game", "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local getCurrentStatefulEntitySkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-skin-theme-meta").getCurrentStatefulEntitySkinMeta
local StatefulEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-type").StatefulEntityType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "diamond-guardian", "diamond-guardian-constants")
local DiamondGuardianAction, DiamondGuardianState, GUARDIAN_TURN_DURATION, GUARDIAN_TURN_RATE = v1.DiamondGuardianAction, v1.DiamondGuardianState, v1.GUARDIAN_TURN_DURATION, v1.GUARDIAN_TURN_RATE
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatefulEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity").StatefulEntity
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local t1 = {
    AnimationType.DIAMOND_GUARDIAN_ATTACK_1
}
local t2 = {
    GameSound.GUARDIAN_HIT_1,
    GameSound.GUARDIAN_HIT_2,
    GameSound.GUARDIAN_HIT_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 35
        return "DiamondGuardianClient"
    end,
    __index = StatefulEntity
})

self.__index = self

function self.new(...) -- line: 41
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 45
    -- upvalues: DiamondGuardianState (copy), StatefulEntity (copy), StatefulEntityTag (copy)
    StatefulEntity.constructor(p1, DiamondGuardianState.SPAWNING, StatefulEntityTag.DIAMOND_GUARDIAN, p2, p3)
    p1.rotationBeingInterpolated = false
    p1.isFlashing = false
    p1.serverInstance = p4
    p1:createEntityHealthbar()
end

function self.createEntityHealthbar(p5) -- line: 53
    -- upvalues: Flamework (copy), StatefulEntityHpBarBillboard (copy)
    if not (p5.gameEntity and p5.serverInstance) then
        return
    end

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        app = StatefulEntityHpBarBillboard,
        appId = "StatefulEntityHpBarBillboard_" .. tostring(p5.entityUUID)
    }, {
        hpBarOffset = Vector3.new(0, 3.5, 0),
        gameEntity = p5.gameEntity,
        serverInstance = p5.serverInstance
    }, nil, p5.gameEntity)
end

function self.createGameEntity(p6, p7) -- line: 65
    -- upvalues: Workspace (copy), getCurrentStatefulEntitySkinMeta (copy), StatefulEntityType (copy), StatefulEntityTag (copy), StatefulEntityUtil (copy)
    local clone = getCurrentStatefulEntitySkinMeta(StatefulEntityType.DIAMOND_GUARDIAN).model:Clone()

    StatefulEntityUtil:setEntityIgnoreQuery(clone)
    StatefulEntityUtil:setClientEntityNotCollidable(clone)
    clone:PivotTo(p7)
    p6.gameEntity = clone
    p6.gameEntity:AddTag("GameEntity_" .. StatefulEntityTag.DIAMOND_GUARDIAN)
    clone.Parent = Workspace
    p6:onHeartbeat()
    p6:registerClientGameEntity(clone)
end

function self.onEntityDamaged(p8, _, _) -- line: 79
    -- upvalues: RandomUtil (copy), AudioManager (copy), t2 (copy)
    if not p8.gameEntity then
        return nil
    end

    AudioManager:playAudio(RandomUtil.fromList(unpack(t2)), {
        rollOffMaxDistance = 20,
        position = p8.gameEntity:GetPivot().Position
    })
    p8:playEntityFlashEffect()
end

function self.onEntityDeath(p11) -- line: 93
    -- upvalues: Flamework (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    local v6 = AnimationUtil:playAnimation(p11.gameEntity, GameAnimationUtil:getAssetId(AnimationType.DIAMOND_GUARDIAN_DEATH), {
        looped = false
    })

    if v6 ~= nil then
        v6.Stopped:Connect(function() -- line: 101
            -- upvalues: p11 (copy)
            local gameEntity = p11.gameEntity

            if gameEntity ~= nil then
                gameEntity = gameEntity:Destroy()
            end

            return gameEntity
        end)
    end

    task.delay(3, function() -- line: 111
        -- upvalues: p11 (copy)
        if p11.gameEntity and p11.gameEntity.Parent then
            p11.gameEntity:Destroy()
        end
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("StatefulEntityHpBarBillboard_" .. tostring(p11.entityUUID))
end

function self.onStateEnter(p12, p13) -- line: 119
    -- upvalues: DiamondGuardianState (copy)
    if p13 == DiamondGuardianState.IDLE then
        p12:onEnterIdleState()
    end
end

function self.onStateExit(_, _) -- line: 124
end

function self.handleActionRequest(p16, p17, p18) -- line: 126
    -- upvalues: DiamondGuardianAction (copy)
    if p17 == DiamondGuardianAction.MOVE then
        p16:handleMoveActionRequest(p18)
    elseif p17 == DiamondGuardianAction.FOLLOW_ATTACK then
        p16:handleFollowAttackActionRequest(p18)
    elseif p17 == DiamondGuardianAction.ATTACK then
        p16:handleAttackActionRequest()
    elseif p17 == DiamondGuardianAction.REMOVE_TARGET then
        p16.currentTarget = nil
    end
end

function self.handleMoveActionRequest(p19, p20) -- line: 139
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy), GUARDIAN_TURN_RATE (copy), StatefulEntityUtil (copy)
    if not (p19.gameEntity and p19.gameEntity.Parent) then
        return nil
    end

    AnimationUtil:playAnimation(p19.gameEntity, GameAnimationUtil:getAssetId(AnimationType.DIAMOND_GUARDIAN_MOVE), {
        looped = true
    })
    StatefulEntityUtil:clientMoveTo(p19.gameEntity, p20.targetPosition, p20.moveSpeed, GUARDIAN_TURN_RATE, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
end

function self.handleFollowAttackActionRequest(p21, p22) -- line: 148
    -- upvalues: AnimationUtil (copy), AudioManager (copy), AnimationType (copy), GameAnimationUtil (copy), GUARDIAN_TURN_DURATION (copy), GUARDIAN_TURN_RATE (copy), GameSound (copy), StatefulEntityUtil (copy)
    if not (p21.gameEntity and p21.gameEntity.Parent) then
        return nil
    end

    p21.currentTarget = p22.targetEntityInstance
    StatefulEntityUtil:clientMoveTo(p21.gameEntity, p22.targetPosition, p22.moveSpeed, GUARDIAN_TURN_RATE, Enum.EasingStyle.Sine, Enum.EasingDirection.Out):andThen(function() -- line: 154
        -- upvalues: p21 (copy), GUARDIAN_TURN_DURATION (copy), StatefulEntityUtil (copy)
        if not (p21.gameEntity and p21.gameEntity.Parent) then
            return nil
        end

        local currentTarget = p21.currentTarget

        if currentTarget ~= nil then
            currentTarget = currentTarget:GetPivot().Position
        end

        if not currentTarget then
            return nil
        end

        p21.rotationBeingInterpolated = true
        StatefulEntityUtil:rotateTo(p21.gameEntity, currentTarget, GUARDIAN_TURN_DURATION):andThen(function() -- line: 168
            -- upvalues: p21 (copy)
            p21.rotationBeingInterpolated = false

            return p21.rotationBeingInterpolated
        end)
    end)
    AnimationUtil:playAnimation(p21.gameEntity, GameAnimationUtil:getAssetId(AnimationType.DIAMOND_GUARDIAN_MOVE), {
        looped = true
    })
    task.delay(0.2, function() -- line: 180
        -- upvalues: p21 (copy), AnimationUtil (copy), AudioManager (copy), GameSound (copy)
        if not (p21.gameEntity and p21.gameEntity.Parent) then
            return nil
        end

        local Position = p21.gameEntity:GetPivot().Position

        AnimationUtil:playAnimation(p21.gameEntity, p21:getRandomAttackAnimation(), {
            looped = false
        })
        AudioManager:playAudio(GameSound.GUARDIAN_ATTACK, {
            position = Position
        })
    end)
end

function self.handleAttackActionRequest(p23) -- line: 193
    -- upvalues: AnimationUtil (copy), AudioManager (copy), GameSound (copy)
    if not (p23.gameEntity and p23.gameEntity.Parent) then
        return nil
    end

    local Position = p23.gameEntity:GetPivot().Position

    AnimationUtil:playAnimation(p23.gameEntity, p23:getRandomAttackAnimation(), {
        looped = false
    })
    AudioManager:playAudio(GameSound.GUARDIAN_ATTACK, {
        position = Position
    })
end

function self.onEnterIdleState(p24) -- line: 205
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    if not (p24.gameEntity and p24.gameEntity.Parent) then
        return nil
    end

    AnimationUtil:playAnimation(p24.gameEntity, GameAnimationUtil:getAssetId(AnimationType.DIAMOND_GUARDIAN_IDLE), {
        looped = true
    })
end

function self.onHeartbeat(p25) -- line: 213
    -- upvalues: RunService (copy), StatefulEntityUtil (copy)
    p25.deathMaid:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 214
        -- upvalues: p25 (copy), StatefulEntityUtil (copy)
        if not (p25.gameEntity and p25.gameEntity.Parent) or not p25.currentTarget or p25.rotationBeingInterpolated then
            return nil
        end

        local Position = p25.currentTarget:GetPivot().Position

        StatefulEntityUtil:rotateTo(p25.gameEntity, Position)
    end))
end

function self.playEntityFlashEffect(p27) -- line: 230
    if p27.isFlashing then
        return nil
    end

    p27.isFlashing = true
    task.spawn(function() -- line: 235
        -- upvalues: p27 (copy)
        if not (p27.gameEntity and p27.gameEntity.Parent) then
            return nil
        end

        local v8 = p27.gameEntity:WaitForChild("GuardianMesh", 5)

        if not v8 then
            return nil
        end

        local v9 = p27.gameEntity:WaitForChild("NeonMesh", 3)

        if not v9 then
            return nil
        end

        local TextureID, Material = v8.TextureID, v8.Material
        local Color, Transparency = v9.Color, v9.Transparency

        v8.TextureID = ""
        v8.Material = Enum.Material.Neon
        v8.Color = Color3.fromRGB(255, 255, 255)
        v9.Color = Color3.fromRGB(255, 255, 255)
        v9.Transparency = 0.65
        task.delay(0.1, function() -- line: 260
            -- upvalues: v8 (copy), v9 (copy), TextureID (copy), Material (copy), Color (copy), Transparency (copy), p27 (copy)
            v8.TextureID = TextureID
            v8.Material = Material
            v9.Color = Color
            v9.Transparency = Transparency
            p27.isFlashing = false
        end)
    end)
end

function self.getRandomAttackAnimation(_) -- line: 271
    -- upvalues: RandomUtil (copy), GameAnimationUtil (copy), t1 (copy)
    return GameAnimationUtil:getAssetId((RandomUtil.fromList(unpack(t1))))
end

return {
    DiamondGuardianClient = self
}
