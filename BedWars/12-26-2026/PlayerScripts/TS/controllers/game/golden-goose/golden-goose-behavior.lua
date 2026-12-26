-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, RandomUtil, AudioManager = out.GameQueryUtil, out.RandomUtil, out.AudioManager
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, RunService, Workspace = services.CollectionService, services.ReplicatedStorage, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.GROUND = 0
t1[0] = "GROUND"
self.FLYING = 1
t1[1] = "FLYING"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 34
        return "GoldenGooseBehavior"
    end
})

self2.__index = self2

function self2.new(...) -- line: 39
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1, p2) -- line: 43
    -- upvalues: AudioManager (copy), Maid (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), EffectUtil (copy), self (copy)
    p1.maid = Maid.new()
    p1.gooseModel = ReplicatedStorage.Assets.Misc.GoldenGoose:Clone()
    p1.gooseModel:PivotTo(p2)
    p1.gooseModel.Parent = Workspace
    p1.maid:GiveTask(p1.gooseModel)
    AudioManager:playAudio(GameSound.GOLDEN_GOOSE_AMBIENT, {
        fadeInTime = 3,
        looped = true,
        parent = p1.gooseModel.PrimaryPart
    })
    CollectionService:AddTag(p1.gooseModel, "ActiveGoose")

    local clone = ReplicatedStorage.Assets.Effects.GooseTeleport:Clone()

    clone.Position = p2.Position
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 5
    })

    local BoundingBox, BoundingBox2 = p1.gooseModel:GetBoundingBox()
    local v4 = BoundingBox.Position - BoundingBox2 / 2

    p1.groundOffset = (p1.gooseModel.PrimaryPart.Position - v4).Y
    GameAnimationUtil:playAnimation(p1.gooseModel, AnimationType.GOLDEN_GOOSE_IDLE, {
        looped = true
    })

    local v5 = GameAnimationUtil:playAnimation(p1.gooseModel, AnimationType.GOLDEN_GOOSE_FLY, {
        looped = true
    })

    p1.currentGooseState = {
        state = self.FLYING,
        track = v5,
        startedAt = os.clock() - 4
    }

    if v5 then
        p1:hookFlightParticles(v5)
    end

    p1:initializeBubbleMovement()
end

function self2.initializeBubbleMovement(p3) -- line: 82
    -- upvalues: GameQueryUtil (copy), RunService (copy), BLOCK_SIZE (copy)
    local v6

    p3.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 84
        -- upvalues: p3 (copy), v6 (ref), GameQueryUtil (copy), BLOCK_SIZE (copy)
        if not p3.owner then
            return nil
        end

        local Character = p3.owner.Character

        if Character ~= nil then
            Character = Character:GetPivot()
        end

        if not Character then
            return nil
        end

        local Pivot = p3.gooseModel:GetPivot()

        v6 = v6 or p3:snapPositionToBubble(Pivot.Position, Character.Position, 1 * BLOCK_SIZE)
        v6 = p3:snapPositionToBubble(v6, Character.Position, 3 * BLOCK_SIZE)

        if p3.currentObjective then
            return
        end

        local Position = p3.gooseModel:GetPivot().Position

        if p3:snapPositionToBubble(Position, v6, 3 * BLOCK_SIZE) == Position then
            return nil
        end

        local v7 = v6

        RaycastParams.new().CollisionGroup = "Players"

        local v10 = GameQueryUtil:raycast(v6, (Vector3.new(0, -3 * BLOCK_SIZE, 0)))
        local v11

        if v10 then
            v11 = v10.Position
        else
            local Character = p3.owner.Character

            if Character ~= nil then
                Character = Character:FindFirstChildWhichIsA("Humanoid")

                if Character ~= nil then
                    Character = Character.HipHeight
                end
            end

            if Character == nil then
                Character = 2
            end

            local Character2 = p3.owner.Character

            if Character2 ~= nil then
                Character2 = Character2.PrimaryPart

                if Character2 ~= nil then
                    Character2 = Character2.Size.Y
                end
            end

            if Character2 == nil then
                Character2 = 2
            end

            v11 = v7 - Vector3.new(0, Character + Character2 / 2, 0)
        end

        p3:updateObjective(CFrame.new(v11))
    end))
end

function self2.updateObjective(p4, p5) -- line: 151
    -- upvalues: GameQueryUtil (copy), Linear (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), BLOCK_SIZE (copy), self (copy)
    local v13 = p5
    local Pivot = p4.gooseModel:GetPivot()
    local Magnitude = (p5.Position - Pivot.Position).Magnitude

    if BLOCK_SIZE * 15 < Magnitude then
        p4.gooseModel:PivotTo(p5)

        return nil
    end

    local v14 = false
    local v15 = false
    local n1 = 5
    local v16 = false

    while true do
        if v16 then
            n1 -= 1
        else
            v16 = true
        end

        if not (n1 >= 0) then
            break
        end

        local v17 = Pivot.Position:Lerp(p5.Position, n1 / 5)

        RaycastParams.new().CollisionGroup = "Players"

        local v18 = -3 * BLOCK_SIZE
        local v19
        local v20 = v15

        if GameQueryUtil:raycast(v17, (Vector3.new(0, v18, 0))) then
            v19 = v14

            if n1 == 5 then
                v20 = true
            end
        else
            v19 = true
        end

        v15 = v20
        v14 = v19
    end

    local v21 = p4.currentGooseState.state == self.FLYING

    if os.clock() - p4.currentGooseState.startedAt > 5 + math.random() * 5 then
        v21 = not v21
    end

    if v14 then
        v21 = true
    end

    local v22 = v21 == (p4.currentGooseState.state == self.GROUND)
    local v23 = v21 or p4.currentGooseState.state == self.FLYING
    local v24
    local track = p4.currentGooseState.track

    if track ~= nil then
        track = track.IsPlaying
    end

    local v25

    if not track or v22 then
        v25 = GameAnimationUtil:playAnimation(p4.gooseModel, if v23 then AnimationType.GOLDEN_GOOSE_FLY else AnimationType.GOLDEN_GOOSE_WALKING, {
            looped = true
        })
        v24 = v25

        if v25 then
            if v23 then
                p4:hookFlightParticles(v25)
            else
                p4:hookFootstepSounds(v25)
            end
        end
    end

    if v22 then
        local track = p4.currentGooseState.track

        if track ~= nil then
            track:Stop()
        end

        local track2 = p4.currentGooseState.track

        if track2 ~= nil then
            track2:Destroy()
        end

        p4.currentGooseState = {
            state = if v21 then self.FLYING else self.GROUND,
            track = v25,
            startedAt = os.clock()
        }
    end

    if v21 then
        v21 = not v15 or v14 == false
    elseif v25 ~= nil then
        v25:AdjustSpeed(3)
    end

    local v28 = p5

    if v21 then
        v28 = p5 + Vector3.new(0, 4, 0)
        v13 = v28
    end

    p4.currentObjective = v28

    local v29 = Magnitude / (6 * BLOCK_SIZE)
    local v30 = v28.Position - Pivot.Position
    local v31 = CFrame.lookAt(Vector3.new(0, 0, 0), v30 * Vector3.new(1, 0, 1))
    local v32 = default(v29, Linear, function(p6) -- line: 260
        -- upvalues: v13 (ref), p4 (copy), Pivot (copy), v31 (copy)
        local v33 = Pivot:Lerp(v13 * v31, p6)
        local Y = (v13.Position - Pivot.Position).Y

        if math.abs(Y) > 2 then
            local v36 = math.pow(p6, (math.pow(2, -math.sign(Y))))
            local Y2 = Pivot.Position:Lerp(v13.Position, v36).Y
            local Position = v33.Position
            local v37 = Vector3.new(0, Y2, 0)

            v33 = CFrame.new(Position * Vector3.new(1, 0, 1) + v37) * (v33 - v33.Position)
        end

        p4.gooseModel:PivotTo(v33)
    end)

    task.spawn(function() -- line: 281
        -- upvalues: p4 (copy), v24 (ref), v21 (ref), v32 (copy), AnimationType (copy), GameAnimationUtil (copy)
        v32:Wait()

        if not v21 then
            local v38 = v24

            if v38 ~= nil then
                v38:Stop()
            end

            if v38 ~= nil then
                v38:Destroy()
            end

            local AnimationController = p4.gooseModel:FindFirstChildWhichIsA("AnimationController")

            if AnimationController ~= nil then
                AnimationController = AnimationController:FindFirstChildWhichIsA("Animator")
            end

            if AnimationController then
                local v39 = false

                for v40, v41 in (AnimationController:GetPlayingAnimationTracks()) do
                    local _ = v40 - 1
                    local Animation = v41.Animation

                    if Animation ~= nil then
                        Animation = Animation.AnimationId
                    end

                    if Animation == GameAnimationUtil:getAssetId(AnimationType.GOLDEN_GOOSE_IDLE) then
                        if not v41.IsPlaying or v41.WeightTarget == 0 then
                            v41:Stop()
                            v41:Destroy()
                        else
                            v39 = true
                        end
                    end
                end

                if not v39 then
                    GameAnimationUtil:playAnimation(p4.gooseModel, AnimationType.GOLDEN_GOOSE_IDLE, {
                        looped = true
                    })
                end
            end
        end

        p4.currentObjective = nil
    end)
end

function self2.snapPositionToBubble(_, p8, p9, p10) -- line: 329
    local v42 = p8 - p9

    if v42.Magnitude <= p10 then
        return p8
    end

    return p9 + v42.Unit * p10
end

function self2.updateOwner(p11, p12) -- line: 341
    p11.owner = p12
end

function self2.Destroy(p13) -- line: 344
    -- upvalues: ReplicatedStorage (copy), EffectUtil (copy)
    local Position = p13.gooseModel:GetPivot().Position
    local clone = ReplicatedStorage.Assets.Effects.GooseTeleport:Clone()

    clone.Position = Position
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 5
    })
    p13.maid:DoCleaning()
end

function self2.hookFootstepSounds(p14, p15) -- line: 353
    -- upvalues: RandomUtil (copy), AudioManager (copy), GameSound (copy)
    p15:GetMarkerReachedSignal("footstep"):Connect(function() -- line: 354
        -- upvalues: p14 (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(RandomUtil.fromList(GameSound.GOLDEN_GOOSE_FOOTSTEP_1, GameSound.GOLDEN_GOOSE_FOOTSTEP_2, GameSound.GOLDEN_GOOSE_FOOTSTEP_3, GameSound.GOLDEN_GOOSE_FOOTSTEP_4), {
            position = p14.gooseModel:GetPivot().Position
        })
    end)
end

function self2.hookFlightParticles(p16, p17) -- line: 360
    -- upvalues: AudioManager (copy), GameSound (copy)
    local n2 = 0

    p17:GetMarkerReachedSignal("flap"):Connect(function() -- line: 362
        -- upvalues: p16 (copy), n2 (ref), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(({
            GameSound.GOLDEN_GOOSE_FLAP_1,
            GameSound.GOLDEN_GOOSE_FLAP_2
        })[n2 + 1], {
            position = p16.gooseModel:GetPivot().Position
        })
        n2 = (n2 + 1) % 2

        local PrimaryPart = p16.gooseModel.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart:GetChildren()
        end

        if PrimaryPart == nil then
            PrimaryPart = {}
        end

        for _, v43 in PrimaryPart do
            local GoldAttachment = v43:FindFirstChild("GoldAttachment")

            if GoldAttachment ~= nil then
                GoldAttachment = GoldAttachment:FindFirstChild("Gold")
            end

            if GoldAttachment then
                GoldAttachment:Emit(10)
            end
        end
    end)
end

return {
    GoldenGooseBehavior = self2
}
