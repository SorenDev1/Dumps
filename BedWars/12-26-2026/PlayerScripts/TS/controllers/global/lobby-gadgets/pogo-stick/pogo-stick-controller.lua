-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PogoStickBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "pogo-stick-balance").PogoStickBalance
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local POGO_BOUNCE, POGO_STOMP = GameSound.POGO_BOUNCE, GameSound.POGO_STOMP
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 28
        return "PogoStickController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 34
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 38
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "PogoStickController"
    p1.enableMaid = Maid.new()
    p1.pogoMaid = Maid.new()
    p1.blocked = false
end

function self.isRelevantItem(_, p3) -- line: 45
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.POGO_STICK
end

function self.onEnable(p4) -- line: 48
    -- upvalues: Flamework (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), PogoStickBalance (copy), StatusEffectType (copy), StatusEffectUtil (copy), PlaceUtil (copy), POGO_BOUNCE (copy)
    local v3 = true

    for v4, _ in (KnitClient.Controllers.MountController:getActiveMounts()) do
        if v4 == Players.LocalPlayer then
            v3 = false
        end
    end

    if not v3 then
        p4.blocked = true
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
            message = "Pogo Stick blocked while mounted on another object"
        })
    end

    p4.enableMaid:GiveTask(ClientSyncEvents.GenericMountMounted:connect(function(p5) -- line: 67
        -- upvalues: p4 (copy), Flamework (copy), Players (copy)
        if p5.player ~= Players.LocalPlayer then
            return nil
        end

        p4.blocked = true
        p4.pogoMaid:DoCleaning()
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
            message = "Pogo Stick blocked while mounted on another object"
        })
    end))

    local v5

    p4.enableMaid:GiveTask(ClientSyncEvents.GenericMountDismounted:connect(function(p6) -- line: 79
        -- upvalues: p4 (copy), v5 (ref), Players (copy)
        if p6.player ~= Players.LocalPlayer then
            return nil
        end

        p4.blocked = false
        v5()
    end))

    v5 = function() -- line: 86
        -- upvalues: p4 (copy), AudioCategory (copy), AudioManager (copy), Players (copy), ClientSyncEvents (copy), PogoStickBalance (copy), StatusEffectType (copy), StatusEffectUtil (copy), PlaceUtil (copy), POGO_BOUNCE (copy)
        p4.pogoMaid:GiveTask(ClientSyncEvents.GroundTouch:connect(function(p7) -- line: 88
            -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), PogoStickBalance (copy), StatusEffectType (copy), StatusEffectUtil (copy), POGO_BOUNCE (copy)
            local Character = Players.LocalPlayer.Character

            AudioManager:playAudio(POGO_BOUNCE, {
                volumeMultiplier = math.clamp(p7.velocity.Y / 113, 0, 1) * 0.8 + 0.2,
                category = AudioCategory.COSMETICS
            })

            local v8 = math.min(p7.velocity.Y * Character.PrimaryPart.AssemblyMass * -PogoStickBalance.ELASTICITY, PogoStickBalance.MAX_IMPULSE)

            if not (v8 > 0) then
                return
            end

            local v10 = Vector3.new(0, if StatusEffectUtil:isActive(Character, StatusEffectType.GROUNDED) then v8 * 0.1 else v8, 0)

            task.delay(0.1, function() -- line: 100
                -- upvalues: v10 (copy), Players (copy)
                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    local PrimaryPart = Character.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart:ApplyImpulse(v10)
                    end
                end
            end)
        end))

        if PlaceUtil.isLobbyServer() then
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:WaitForChild("Humanoid", 3)
            end

            if Character then
                p4.pogoMaid:GiveTask(Character.StateChanged:Connect(function(p8, p9) -- line: 118
                    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy), PogoStickBalance (copy), POGO_BOUNCE (copy)
                    if p8 ~= Enum.HumanoidStateType.Freefall or p9 ~= Enum.HumanoidStateType.Landed then
                        return
                    end

                    local Character = Players.LocalPlayer.Character

                    AudioManager:playAudio(POGO_BOUNCE, {
                        volumeMultiplier = 0.2,
                        category = AudioCategory.COSMETICS
                    })

                    local v12 = math.min(-30 * Character.PrimaryPart.AssemblyMass * -PogoStickBalance.ELASTICITY, PogoStickBalance.MAX_IMPULSE)

                    if v12 > 0 then
                        local v13 = Vector3.new(0, v12, 0)

                        task.delay(0.1, function() -- line: 128
                            -- upvalues: v13 (copy), Players (copy)
                            local Character = Players.LocalPlayer.Character

                            if Character ~= nil then
                                local PrimaryPart = Character.PrimaryPart

                                if PrimaryPart ~= nil then
                                    PrimaryPart:ApplyImpulse(v13)
                                end
                            end
                        end)
                    end
                end))
            end
        end

        p4:setupPogoAnimation()
        p4:setupMovementRestrictions()
    end

    if not p4.blocked then
        v5()
    end
end

function self.onDisable(p10) -- line: 149
    p10.enableMaid:DoCleaning()
    p10.pogoMaid:DoCleaning()
    p10.blocked = false
end

function self.KnitStart(p11) -- line: 154
    -- upvalues: KnitClient (copy), HandKnitController (copy), ItemType (copy), POGO_BOUNCE (copy), POGO_STOMP (copy)
    HandKnitController.KnitStart(p11)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.POGO_STICK, {
        sounds = { POGO_BOUNCE, POGO_STOMP }
    })
end

function self.setupPogoAnimation(p12) -- line: 161
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy), PogoStickBalance (copy)
    local v14 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.POGO_STICK_MOUNT, {
        looped = true
    })

    if v14 then
        v14.Priority = Enum.AnimationPriority.Action4
    end

    if v14 ~= nil then
        v14:GetMarkerReachedSignal("Pause"):Once(function() -- line: 171
            -- upvalues: v14 (copy)
            v14:AdjustSpeed(0)
        end)
    end

    p12.pogoMaid:GiveTask(function() -- line: 175
        -- upvalues: v14 (copy)
        if v14 ~= nil then
            v14:Stop()
        end

        if v14 ~= nil then
            v14:Destroy()
        end
    end)

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChildWhichIsA("Humanoid")
    end

    if not Character then
        return
    end

    p12.pogoMaid:GiveTask(function() -- line: 193
        -- upvalues: Character (ref), PogoStickBalance (copy)
        Character.HipHeight -= PogoStickBalance.HIP_HEIGHT_INCREASE
    end)
    Character.HipHeight += PogoStickBalance.HIP_HEIGHT_INCREASE
end

function self.setupMovementRestrictions(p13) -- line: 199
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), RunService (copy)
    local t5 = {
        Enum.HumanoidStateType.FallingDown,
        Enum.HumanoidStateType.Freefall,
        Enum.HumanoidStateType.Jumping,
        Enum.HumanoidStateType.Landed,
        Enum.HumanoidStateType.Running
    }
    local v15 = Maid.new()
    local v16 = false

    local function v17() -- line: 203
        -- upvalues: v15 (copy), v16 (ref), KnitClient (copy)
        v15:DoCleaning()
        v16 = false
        v15:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            constantSpeedMultiplier = 1
        }))
    end

    local function v18() -- line: 210
        -- upvalues: v15 (copy), v16 (ref), KnitClient (copy)
        v15:DoCleaning()
        v16 = false
        v15:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
            constantSpeedMultiplier = 0
        }))
    end

    v18()

    local n1 = 0
    local n2 = 0

    p13.pogoMaid:GiveTask(RunService.Heartbeat:Connect(function(p14) -- line: 223
        -- upvalues: t5 (copy), v17 (copy), v18 (copy), n1 (ref), n2 (ref), Players (copy)
        n1 += p14

        if n1 < 0.1 then
            return nil
        end

        n1 = 0

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:FindFirstChildWhichIsA("Humanoid")
        end

        if not Character then
            return
        end

        local State = Character:GetState()

        if table.find(t5, State) == nil then
            v18()

            return
        end

        if State == Enum.HumanoidStateType.Running then
            if math.abs(Character.MoveDirection.Y) <= 0 then
                n2 += p14

                if n2 >= 0.05 then
                    v18()
                end
            else
                n2 = 0
                v17()
            end

            return Enum.ContextActionResult.Pass
        end

        n2 = 0
        v17()
    end))
    p13.pogoMaid:GiveTask(v15)
end

KnitClient.CreateController(self.new())

return nil
