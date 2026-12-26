-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, RandomUtil, AudioManager = out.AnimationUtil, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, TweenService, Workspace = services.ReplicatedStorage, services.RunService, services.TweenService, services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local getCurrentStatefulEntitySkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-skin-theme-meta").getCurrentStatefulEntitySkinMeta
local StatefulEntityType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "stateful-entity-skin", "stateful-entity-type").StatefulEntityType
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "golem-boss", "golem-boss-constants")
local GolemBossAction, VOID_GOLEM_LASER_DELAY, VOID_GOLEM_LASER_DURATION, VoidGolemBossConstants = v1.GolemBossAction, v1.VOID_GOLEM_LASER_DELAY, v1.VOID_GOLEM_LASER_DURATION, v1.VoidGolemBossConstants
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local GolemBossClient = RuntimeLib.import(script, script.Parent, "golem-boss-client").GolemBossClient
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "VoidGolemBossClient"
    end,
    __index = GolemBossClient
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3, p4) -- line: 42
    -- upvalues: GolemBossClient (copy)
    GolemBossClient.constructor(p1, p2, p3, p4)
end

function self.createGameEntity(p5, p6) -- line: 45
    -- upvalues: default (copy), Workspace (copy), getCurrentStatefulEntitySkinMeta (copy), StatefulEntityType (copy), StatefulEntityUtil (copy)
    local clone = getCurrentStatefulEntitySkinMeta(StatefulEntityType.VOID_GOLEM_BOSS).model:Clone()
    local v4 = clone:WaitForChild("RootPart", 5)

    if not v4 then
        default.Warn("Timed out waiting for " .. clone:GetFullName() .. ".RootPart")

        return nil
    end

    v4.Anchored = true
    StatefulEntityUtil:setEntityIgnoreQuery(clone)
    StatefulEntityUtil:setClientEntityNotCollidable(clone)
    clone:PivotTo(p6)
    p5.gameEntity = clone
    StatefulEntityUtil:hideStatefulEntity(p5.gameEntity)
    clone.Parent = Workspace
    p5:registerClientGameEntity(clone)
end

function self.handleActionRequest(p7, p8, p9) -- line: 65
    -- upvalues: GolemBossAction (copy), GolemBossClient (copy)
    GolemBossClient.handleActionRequest(p7, p8, p9)

    if p8 == GolemBossAction.VOID_PORTAL_ATTACK then
        p7:handleVoidPortalAttack(p9)
    end
end

function self.handleVoidPortalAttack(p10, p11) -- line: 71
    -- upvalues: AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), AnimationType (copy), GameAnimationUtil (copy), VOID_GOLEM_LASER_DURATION (copy), VoidGolemBossConstants (copy), GameSound (copy), StatefulEntityUtil (copy)
    if not p10.gameEntity or not p10.gameEntity.Parent or p10.isDead then
        return nil
    elseif p11.firstPortal then
        AnimationUtil:playAnimation(p10.gameEntity, GameAnimationUtil:getAssetId(AnimationType.VOID_GOLEM_PORTAL_ATTACK), {
            looped = false
        })

        local Position = StatefulEntityUtil:getGameEntityCFrame(p10.gameEntity).Position

        AudioManager:playAudio(GameSound.VOID_TITAN_PORTAL_ATTACK, {
            volumeMultiplier = 2,
            position = Position
        })
        task.wait(VoidGolemBossConstants.VOID_GOLEM_PORTAL_ANIMATION_DELAY)
    end

    local portalPosition = p11.portalPosition

    AudioManager:playAudio(RandomUtil.fromList(unpack(VoidGolemBossConstants.VOID_GOLEM_PORTAL_OPEN_SOUNDS)), {
        position = portalPosition
    })
    p10:createPortal(portalPosition, p11.dangerPosition)

    local v7 = p10:getDangerPositions(p11.dangerPosition)

    KnitClient.Controllers.GolemBossController:showDangerIndicators(v7)
    task.delay(VOID_GOLEM_LASER_DURATION, function() -- line: 94
        -- upvalues: KnitClient (copy)
        KnitClient.Controllers.GolemBossController:hideAllBlockDangerIndicators()
    end)
end

function self.getDangerPositions(_, p13) -- line: 98
    local t4 = {}

    for _, v8 in {
            Vector3.new(0, 0, 0),
            Vector3.new(1, 0, 1),
            Vector3.new(0, 0, 1),
            Vector3.new(1, 0, 0),
            Vector3.new(-1, 0, 0),
            Vector3.new(0, 0, -1),
            Vector3.new(-1, 0, -1),
            Vector3.new(1, 0, -1),
            (Vector3.new(-1, 0, 1))
        } do
        table.insert(t4, p13 + v8)
    end

    return t4
end

function self.createPortal(p14, p15, _) -- line: 107
    -- upvalues: ReplicatedStorage (copy), TweenService (copy), Workspace (copy), VOID_GOLEM_LASER_DELAY (copy), VOID_GOLEM_LASER_DURATION (copy)
    local clone = ReplicatedStorage.Assets.Effects.TitanVoidPortal:Clone()

    clone.Parent = Workspace
    clone:ScaleTo(0.01)

    local v10 = CFrame.fromEulerAnglesXYZ(0, 0, -1.5707963267948966)

    clone:PivotTo(CFrame.new(p15) * v10)
    p14:scalePortal(clone, 1, 0.75)
    task.delay(VOID_GOLEM_LASER_DELAY, function() -- line: 117
        -- upvalues: p14 (copy), clone (copy), TweenService (copy), VOID_GOLEM_LASER_DURATION (copy)
        local BottomAttachment = clone.beam.BottomAttachment
        local WorldCFrame = BottomAttachment.WorldCFrame
        local v12 = TweenService:Create(BottomAttachment, TweenInfo.new(0.25), {
            WorldCFrame = CFrame.new(WorldCFrame.X, WorldCFrame.Y - 22.2, WorldCFrame.Z) * CFrame.Angles(0, 3.141592653589793, -1.5707963267948966)
        })

        v12:Play()
        v12.Completed:Connect(function() -- line: 129
            -- upvalues: BottomAttachment (copy)
            local Descendants = BottomAttachment:GetDescendants()

            local function v13(p17) -- line: 131
                if p17:IsA("ParticleEmitter") then
                    p17.Enabled = true
                end
            end

            for v14, v15 in Descendants do
                local _ = v14 - 1

                if v15:IsA("ParticleEmitter") then
                    v15.Enabled = true
                end
            end
        end)

        local v16 = TweenService:Create(BottomAttachment, TweenInfo.new(0.25), {
            WorldCFrame = WorldCFrame
        })

        task.delay(VOID_GOLEM_LASER_DURATION, function() -- line: 143
            -- upvalues: BottomAttachment (copy), v16 (copy)
            local Descendants = BottomAttachment:GetDescendants()

            local function v17(p18) -- line: 145
                if p18:IsA("ParticleEmitter") then
                    p18.Enabled = false
                end
            end

            for v18, v19 in Descendants do
                local _ = v18 - 1

                if v19:IsA("ParticleEmitter") then
                    v19.Enabled = false
                end
            end

            v16:Play()
        end)
        v16.Completed:Connect(function() -- line: 155
            -- upvalues: p14 (copy), clone (copy)
            p14:scalePortal(clone, 0.01, 0.75)
            task.delay(0.75, function() -- line: 157
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end)
    end)

    return clone
end

function self.scalePortal(_, p20, p21, p22) -- line: 164
    -- upvalues: RunService (copy)
    local Scale = p20:GetScale()
    local n1 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p23) -- line: 169
        -- upvalues: p20 (copy), p21 (copy), p22 (copy), Scale (copy), n1 (ref), connection (ref)
        n1 += p23

        local v21 = math.clamp(n1 / p22, 0, 1)

        p20:ScaleTo(Scale + (p21 - Scale) * v21)

        if v21 >= 1 then
            connection:Disconnect()
        end
    end)
end

return {
    VoidGolemBossClient = self
}
