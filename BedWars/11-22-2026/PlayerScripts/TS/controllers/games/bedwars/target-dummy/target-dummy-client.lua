-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "target-dummy", "target-dummy-constants")
local TARGET_DUMMY_RANGED_DAMAGE_DELAY, TargetDummyAction, TargetDummyState = v1.TARGET_DUMMY_RANGED_DAMAGE_DELAY, v1.TargetDummyAction, v1.TargetDummyState
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatefulEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity").StatefulEntity
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local TARGET_DUMMY_SOLO_ATTACK, TARGET_DUMMY_SPIN_ATTACK = AnimationType.TARGET_DUMMY_SOLO_ATTACK, AnimationType.TARGET_DUMMY_SPIN_ATTACK
local t1 = {
    ReplicatedStorage.Assets.Misc.TargetDummyTier1,
    ReplicatedStorage.Assets.Misc.TargetDummyTier2,
    ReplicatedStorage.Assets.Misc.TargetDummyTier3,
    ReplicatedStorage.Assets.Misc.TargetDummyTier4
}
local TargetDummyRangedAttack = ReplicatedStorage.Assets.Misc.TargetDummyRangedAttack
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "TargetDummyClient"
    end,
    __index = StatefulEntity
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4, p5, p6) -- line: 51
    -- upvalues: AnimationUtil (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), TargetDummyState (copy), StatefulEntity (copy), StatefulEntityTag (copy), StatefulEntityUtil (copy), t1 (copy)
    StatefulEntity.constructor(p1, TargetDummyState.SPAWNING, StatefulEntityTag.TARGET_DUMMY, p2, p3)
    p1.rotationBeingInterpolated = false
    p1.currentTierIndex = -1
    p1.currentTierIndex = p5

    local clone = t1[p1.currentTierIndex + 1]:Clone()

    StatefulEntityUtil:setEntityIgnoreQuery(clone)
    clone:PivotTo(p2)
    p1.serverInstance = p4
    p1.gameEntity = clone

    local Root = p1.gameEntity:FindFirstChild("Root")

    p1.animateRig = if Root ~= nil then Root:FindFirstChild("rig") else Root
    p1.spawnPosition = p2.Position
    clone.Parent = Workspace
    p1.teamId = p6
    AnimationUtil:playAnimation(p1.animateRig, GameAnimationUtil:getAssetId(AnimationType.TARGET_DUMMY_SPAWN), {
        looped = false
    })
    p1:createEntityHealthbar()
end

function self.createEntityHealthbar(p7) -- line: 79
    -- upvalues: Flamework (copy), Players (copy), StatefulEntityHpBarBillboard (copy), GamePlayerUtil (copy), Theme (copy)
    if p7.gameEntity and p7.serverInstance then
        local v4 = GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId()
        local v5 = if p7.teamId == v4 then Theme.mcGreen else Theme.mcRed

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            app = StatefulEntityHpBarBillboard,
            appId = "StatefulEntityHpBarBillboard_" .. tostring(p7.entityUUID)
        }, {
            hpBarOffset = Vector3.new(0, 7, 0),
            gameEntity = p7.gameEntity,
            serverInstance = p7.serverInstance,
            barColor = v5
        }, nil, p7.gameEntity)
    end
end

function self.createGameEntity(p8, _) -- line: 94
    p8:onHeartbeat()
end

function self.onEntityDamaged(p10, _, _) -- line: 97
    -- upvalues: AudioManager (copy), GameSound (copy)
    if not p10.gameEntity then
        return nil
    end

    local Position = p10.gameEntity:GetPivot().Position

    AudioManager:playAudio(GameSound.TARGET_DUMMY_DAMAGED, {
        rollOffMaxDistance = 20,
        position = Position
    })
end

function self.onEntityDeath(p13) -- line: 110
    -- upvalues: Flamework (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    local v7 = AnimationUtil:playAnimation(p13.gameEntity, GameAnimationUtil:getAssetId(AnimationType.TARGET_DUMMY_DEATH), {
        looped = false
    })

    if v7 ~= nil then
        v7.Stopped:Connect(function() -- line: 118
            -- upvalues: p13 (copy)
            local gameEntity = p13.gameEntity

            if gameEntity ~= nil then
                gameEntity = gameEntity:Destroy()
            end

            return gameEntity
        end)
    end

    task.delay(3, function() -- line: 128
        -- upvalues: p13 (copy)
        if p13.gameEntity and p13.gameEntity.Parent then
            p13.gameEntity:Destroy()
        end
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("StatefulEntityHpBarBillboard_" .. tostring(p13.entityUUID))
end

function self.onStateEnter(p14, p15) -- line: 136
    -- upvalues: TargetDummyState (copy)
    if p15 == TargetDummyState.SPAWNING then
        p14:onEnterSpawningState()
    end
end

function self.onStateExit(_, _) -- line: 141
end

function self.handleActionRequest(p18, p19, p20) -- line: 143
    -- upvalues: TargetDummyAction (copy), StatefulEntityUtil (copy)
    local v9 = true

    if p20 == 0 then
    elseif p20 ~= p20 or p20 == "" then
    elseif p20 then
        if p18.animateRig ~= nil and p20.targetPosition ~= nil then
            StatefulEntityUtil:rotateTo(p18.animateRig, p20.targetPosition, 0.5)
        end

        v9 = false
    end

    if v9 then
        return nil
    end

    if p19 == TargetDummyAction.ALERT then
        p18:handleAlertActionRequest(p20.targetPlayer)
    elseif p19 == TargetDummyAction.SPIN_ATTACK then
        p18:handleSpinAttackActionRequest()
    elseif p19 == TargetDummyAction.SOLO_ATTACK then
        p18:handleSoloAttackActionRequest()
    elseif p19 == TargetDummyAction.RANGED_ATTACK then
        p18:handleRangedAttackActionRequest(p20)
    elseif p19 == TargetDummyAction.REMOVE_TARGET then
        p18.currentTarget = nil
    end
end

function self.handleAlertActionRequest(p21, p22) -- line: 165
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GamePlayerUtil (copy), GameSound (copy)
    if not (p21.gameEntity and p21.gameEntity.Parent) then
        return nil
    end

    local Position = p21.gameEntity:GetPivot().Position

    if p21.animateRig == nil then
        return nil
    end

    AnimationUtil:playAnimation(p21.animateRig, GameAnimationUtil:getAssetId(AnimationType.TARGET_DUMMY_ALERT), {
        looped = false
    })

    local v10 = AudioManager:playAudio(GameSound.TARGET_DUMMY_ALERT, {
        rollOffMaxDistance = 120,
        volumeMultiplier = 1.2,
        looped = true,
        position = Position
    })

    task.delay(6, function() -- line: 182
        -- upvalues: v10 (copy)
        v10:Stop()
    end)

    if GamePlayerUtil.getGamePlayer(Players.LocalPlayer):getTeamId() ~= p21.teamId then
        return nil
    end

    if p22 then
        p21:highlightPlayer(p22)
    end
end

function self.highlightPlayer(_, p24) -- line: 193
    -- upvalues: make (copy), Theme (copy)
    local Character = p24.Character
    local v11 = make("Highlight", {
        FillTransparency = 0.7,
        OutlineTransparency = 0.2,
        Parent = nil,
        FillColor = Theme.mcRed,
        OutlineColor = Theme.mcRed,
        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    })

    v11.Parent = Character
    v11.Enabled = true
    task.delay(6, function() -- line: 206
        -- upvalues: v11 (copy)
        v11.Enabled = false
        v11:Destroy()
    end)
end

function self.handleSoloAttackActionRequest(p25) -- line: 211
    -- upvalues: AnimationUtil (copy), AudioManager (copy), GameAnimationUtil (copy), GameSound (copy), TARGET_DUMMY_SOLO_ATTACK (copy)
    if not (p25.gameEntity and p25.gameEntity.Parent) then
        return nil
    end

    local Position = p25.gameEntity:GetPivot().Position

    if p25.animateRig == nil then
        return nil
    end

    AnimationUtil:playAnimation(p25.animateRig, GameAnimationUtil:getAssetId(TARGET_DUMMY_SOLO_ATTACK), {
        looped = false
    })
    AudioManager:playAudio(GameSound.TARGET_DUMMY_SOLO_ATTACK, {
        position = Position
    })
end

function self.handleSpinAttackActionRequest(p26) -- line: 226
    -- upvalues: AnimationUtil (copy), AudioManager (copy), GameAnimationUtil (copy), GameSound (copy), TARGET_DUMMY_SPIN_ATTACK (copy)
    if not (p26.gameEntity and p26.gameEntity.Parent) then
        return nil
    end

    local Position = p26.gameEntity:GetPivot().Position

    if p26.animateRig == nil then
        return nil
    end

    AnimationUtil:playAnimation(p26.animateRig, GameAnimationUtil:getAssetId(TARGET_DUMMY_SPIN_ATTACK), {
        looped = false
    })
    AudioManager:playAudio(GameSound.TARGET_DUMMY_SPIN_ATTACK, {
        position = Position
    })
end

function self.handleRangedAttackActionRequest(p27, p28) -- line: 241
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), TARGET_DUMMY_RANGED_DAMAGE_DELAY (copy), GameSound (copy), TargetDummyRangedAttack (copy)
    if not (p27.gameEntity and p27.gameEntity.Parent) then
        return nil
    end

    AudioManager:playAudio(GameSound.TARGET_DUMMY_SWORD_SPAWN, {
        rollOffMaxDistance = 80,
        position = p27.spawnPosition
    })

    local Character = p28.targetPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    if p27.animateRig ~= nil then
        AnimationUtil:playAnimation(p27.animateRig, GameAnimationUtil:getAssetId(AnimationType.TARGET_DUMMY_RANGED_ATTACK), {
            looped = false
        })
    end

    local v12 = math.random(0, 360)
    local v15 = Vector3.new(math.cos(v12) * 8, 15, math.sin(v12) * 8) + Character.Position

    task.delay(TARGET_DUMMY_RANGED_DAMAGE_DELAY, function() -- line: 272
        -- upvalues: p27 (copy), Character (ref), v15 (copy), Workspace (copy), TargetDummyRangedAttack (copy)
        local clone = TargetDummyRangedAttack:Clone()

        clone.Parent = Workspace
        clone:PivotTo(CFrame.new(v15))
        clone.Anchored = true
        p27:performRangedAttack(clone, v15, Character)
    end)
end

function self.performRangedAttack(_, p30, p31, p32) -- line: 280
    -- upvalues: AudioManager (copy), GameSound (copy)
    local v16 = AudioManager:playAudio(GameSound.TARGET_DUMMY_RANGED_ATTACK_FLY, {
        rollOffMaxDistance = 80,
        looped = true,
        position = p32.Position
    })
    local n1 = 0

    while n1 < 1 do
        n1 += 0.15

        local Position = p32.Position
        local v17 = p31:Lerp(Position, n1)

        p30.CFrame = CFrame.new(v17, Position)
        p30.CFrame *= CFrame.Angles(1.5707963267948966, 0, 0)
        task.wait()
    end

    AudioManager:playAudio(GameSound.TARGET_DUMMY_RANGED_ATTACK_LAND, {
        rollOffMaxDistance = 80,
        position = p32.Position
    })
    task.delay(1, function() -- line: 303
        -- upvalues: p30 (copy), v16 (copy)
        v16:Stop()
        p30:Destroy()
    end)
end

function self.onEnterSpawningState(p33) -- line: 309
    if not (p33.gameEntity and p33.gameEntity.Parent) or p33.animateRig == nil then
        return nil
    end
end

function self.onHeartbeat(p34) -- line: 317
    -- upvalues: AnimationUtil (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), StatefulEntityUtil (copy)
    p34.deathMaid:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 318
        -- upvalues: p34 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy), StatefulEntityUtil (copy)
        if not (p34.gameEntity and p34.gameEntity.Parent) or not p34.currentTarget then
            return nil
        end

        local Position = p34.currentTarget:GetPivot().Position

        StatefulEntityUtil:rotateTo(p34.gameEntity, Position)

        if p34.animateRig == nil then
            return nil
        end

        AnimationUtil:playAnimation(p34.animateRig, GameAnimationUtil:getAssetId(AnimationType.TARGET_DUMMY_DEATH), {
            looped = false
        })
    end))
end

function self.getGameEntity(p36) -- line: 336
    return p36.gameEntity
end

return {
    TargetDummyClient = self
}
