-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local SetUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").SetUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, RandomUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.RandomUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, StarterPlayer, UserInputService = services.Players, services.RunService, services.StarterPlayer, services.UserInputService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CatStaminaAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").CatStaminaAttr
local CatBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "cat-balance").CatBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local RegionUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "region-util").RegionUtil
local GetAttribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").GetAttribute
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local CatStaminaBar = RuntimeLib.import(script, script.Parent, "ui", "cat-stamina-bar").CatStaminaBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 51
        return "CatController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 57
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 61
    -- upvalues: src2 (copy), Maid (copy), BedwarsKit (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.CAT, {
        sounds = {
            GameSound.CAT_POUNCE_1,
            GameSound.CAT_POUNCE_2,
            GameSound.CAT_POUNCE_3,
            GameSound.CAT_LAND,
            GameSound.CAT_SCRATCH_1,
            GameSound.CAT_SCRATCH_2,
            GameSound.CAT_SCRATCH_3
        }
    })
    p1.Name = "CatController"
    p1.jumpMaid = Maid.new()
    p1.wallClimbMaid = Maid.new()
    p1.midLeap = false
    p1.wallMounted = false
    p1.targetVerticalVelocity = src2.SingleMotor.new(0)
end

function self.KnitStart(p2) -- line: 72
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 75
    -- upvalues: Flamework (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), src3 (copy), Players (copy), RunService (copy), UserInputService (copy), Workspace (copy), ClientSyncEvents (copy), EntityDamageEventZap (copy), AbilityId (copy), AbilityMeta (copy), AnimationType (copy), GameAnimationUtil (copy), CatStaminaAttr (copy), CatBalance (copy), EntityUtil (copy), BedwarsKit (copy), GameSound (copy), GetAttribute (copy), CatStaminaBar (copy)
    UserInputService.JumpRequest:Connect(function() -- line: 77
        -- upvalues: p3 (copy), KnitClient (copy), Players (copy), BedwarsKit (copy)
        if not p3.wallMounted or not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.CAT) then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character == nil or not Character.PrimaryPart then
            return nil
        end

        p3:dismountWall(Character, Character.PrimaryPart.CFrame.LookVector, false)
    end)
    p4:GiveTask(ClientSyncEvents.CanUseLocalAbility:connect(function(p5) -- line: 91
        -- upvalues: KnitClient (copy), Players (copy), AbilityId (copy), CatStaminaAttr (copy), CatBalance (copy), EntityUtil (copy), BedwarsKit (copy), GetAttribute (copy)
        if p5.ability ~= AbilityId.CAT_POUNCE or not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.CAT) then
            return nil
        end

        local v3 = EntityUtil:getEntity(p5.userCharacter)
        local v4 = GetAttribute(Players.LocalPlayer, CatStaminaAttr)

        if v4 == nil then
            v4 = 0
        end

        if v3 ~= nil then
            v3 = v3:isAlive()
        end

        if not v3 or not (CatBalance.POUNCE_STAMINA_COST <= v4) then
            p5:setCancelled(true)
        end
    end))

    local v5 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local CAT_POUNCE = AbilityId.CAT_POUNCE
    local t4 = {}

    for v6, v7 in AbilityMeta[AbilityId.CAT_POUNCE].triggerConfig do
        t4[v6] = v7
    end

    t4.getExtraData = function() -- line: 122
        -- upvalues: Workspace (copy)
        return {
            direction = Workspace.CurrentCamera.CFrame.LookVector
        }
    end

    v5:enableAbility(CAT_POUNCE, t4):andThen(function(p6) -- line: 128
        -- upvalues: p4 (copy)
        p4:GiveTask(p6)
    end)
    p4:GiveTask(RunService.Heartbeat:Connect(function() -- line: 133
        -- upvalues: p3 (copy)
        debug.profilebegin("cat-climb")
        p3:stepWallClimbCheck()
        debug.profileend()
    end))
    p4:GiveTask((EntityDamageEventZap.On(function(p7, _, _, _, _, p12, _, _, _, _, _, _, _, _) -- line: 139
        -- upvalues: p3 (copy), Players (copy)
        if p7 ~= Players.LocalPlayer.Character or (if p12 == nil then p12 else p12.disabled) or not p3.wallMounted then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character == nil or not Character.PrimaryPart then
            return nil
        end

        p3:dismountWall(Character, Character.PrimaryPart.CFrame.LookVector, true)
    end)))
    p4:GiveTask(ClientSyncEvents.SwordSwing:connect(function(p21) -- line: 161
        -- upvalues: p3 (copy), KnitClient (copy), Players (copy), BedwarsKit (copy)
        if p21:isCancelled() or not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.CAT) then
            return nil
        end

        if p3.wallMounted or p3.midLeap then
            p21:setCancelled(true)
        end
    end))
    p4:GiveTask(ClientSyncEvents.GroundTouch:connect(function(_) -- line: 173
        -- upvalues: p3 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), BedwarsKit (copy), GameSound (copy)
        if not p3.midLeap then
            return nil
        end

        p3.jumpMaid:DoCleaning()

        local LocalPlayer = Players.LocalPlayer

        if not KnitClient.Controllers.KitController:isUsingKit(LocalPlayer, BedwarsKit.CAT) then
            return nil
        end

        local v8 = EntityUtil:getEntity(LocalPlayer)

        if not v8 then
            return nil
        end

        local PrimaryPart = v8:getInstance().PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if not PrimaryPart or p3.wallMounted then
            return nil
        end

        local v9 = RandomUtil.fromList(unpack({
            GameSound.CAT_SCRATCH_1,
            GameSound.CAT_SCRATCH_2,
            GameSound.CAT_SCRATCH_3
        }))
        local PrimaryPart2 = v8:getInstance().PrimaryPart

        if PrimaryPart2 ~= nil then
            PrimaryPart2 = PrimaryPart2.Position
        end

        local t6 = {
            position = PrimaryPart2
        }

        t6.category = AudioCategory.EFFECTS
        AudioManager:playAudio(v9, t6)
        GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.BEAR_CLAWS_SWIPE)
    end))
    p4:GiveTask(KnitClient.Controllers.CombatController:onEntityDeath(function(p23) -- line: 211
        -- upvalues: p3 (copy), Players (copy)
        if p23.entityInstance ~= Players.LocalPlayer.Character then
            return nil
        end

        p3.jumpMaid:DoCleaning()
    end))
    p4:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src3.createFragment({
        CatStaminaBar = src3.createElement(CatStaminaBar)
    })))
end

function self.onKitLocalDeactivated(_) -- line: 221
end

function self.onKitReplicationActivated(_, _) -- line: 223
end

function self.onKitReplicationDeactivated(_) -- line: 225
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 227
end

function self.onAbilityUsed(p31, _, p33) -- line: 229
    -- upvalues: KnitClient (copy), Players (copy), AbilityId (copy), BedwarsKit (copy)
    if p33.userCharacter ~= Players.LocalPlayer.Character or p33:isCancelled() or p33.ability ~= AbilityId.CAT_POUNCE or not KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.CAT) then
        return nil
    end

    local extra = p33.extra

    if extra ~= nil then
        extra = extra.direction
    end

    p31:pounce(extra)
end

function self.stepWallClimbCheck(p34) -- line: 249
    -- upvalues: BlockEngine (copy), SetUtil (copy), GameQueryUtil (copy), src2 (copy), Players (copy), CatStaminaAttr (copy), CatBalance (copy), EntityUtil (copy), StatefulEntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy), RegionUtil (copy), GetAttribute (copy)
    local Character = Players.LocalPlayer.Character

    if if Character == nil then Character else Character.PrimaryPart then
        local Humanoid = Character:FindFirstChild("Humanoid")

        if Humanoid then
            local PrimaryPartPosition = Character.PrimaryPart.Position
            local LookVector = Character.PrimaryPart.CFrame.LookVector
            local v10 = EntityUtil:getEntity(Players.LocalPlayer)

            if v10 ~= nil then
                v10 = v10:getInstance()
            end

            local v11 = GetAttribute(Players.LocalPlayer, CatStaminaAttr)

            if v11 == nil then
                v11 = 0
            end

            if v10 and (StatusEffectUtil:isActive(v10, StatusEffectType.GROUNDED) or StatusEffectUtil:isActive(v10, StatusEffectType.FROSTED)) then
                if p34.wallMounted then
                    p34:dismountWall(Character, LookVector, false)
                end

                return nil
            end

            if v11 <= 0 then
                if p34.wallMounted then
                    p34:dismountWall(Character, LookVector, false)
                end
            else
                local v12 = PrimaryPartPosition + Vector3.new(0, 1, 0)
                local v13 = LookVector * CatBalance.WALL_RANGE
                local v14 = v12 + v13
                local v15 = RegionUtil:createRegion3(BlockEngine:getBlockPosition(v12), BlockEngine:getBlockPosition(v14))
                local v16 = SetUtil.values(BlockEngine:getStore():getBlocksInRegion3(v15))
                local v17

                if #v16 > 0 then
                    local v18 = RaycastParams.new()

                    v18.FilterDescendantsInstances = v16
                    v18.FilterType = Enum.RaycastFilterType.Include
                    v17 = GameQueryUtil:raycast(v12, v13, v18, {
                        ignorePart = function(p35) -- ignorePart | line: 295
                            return not (not p35:IsA("BasePart") or p35.CanCollide)
                        end
                    })
                end

                if v17 then
                    local _CFrame = v17.Instance.CFrame
                    local v19 = false

                    for _, v20 in (StatefulEntityUtil:getBlocksInRegion(_CFrame, Vector3.new(6, 6, 6), false, false)) do
                        local Unit = ((Character.PrimaryPart.Position - v20.Position) * Vector3.new(1, 0, 1)).Unit
                        local v25 = Vector3.new(math.sign(Unit.X), 0, (math.sign(Unit.Z))) * (if math.abs(Humanoid.MoveDirection.X) > math.abs(Humanoid.MoveDirection.Z) then Vector3.new(0, 0, 1) else Vector3.new(1, 0, 0))
                        local v28 = math.deg((math.acos((Humanoid.MoveDirection:Dot(v25)))))

                        if v28 > 45 and v28 < 135 then
                            v19 = true
                        end
                    end

                    if v17.Distance > CatBalance.MAX_DISTANCE_FROM_WALL then
                        if p34.wallMounted then
                            p34:dismountWall(Character, LookVector, true)
                        end

                        p34.beginAttemptMountWallTime = nil

                        return nil
                    end

                    local v29 = Humanoid.MoveDirection.Magnitude ~= 0

                    if not v19 or not v29 then
                        p34.beginAttemptMountWallTime = nil
                    else
                        local beginAttemptMountWallTime = p34.beginAttemptMountWallTime

                        if beginAttemptMountWallTime == 0 or beginAttemptMountWallTime ~= beginAttemptMountWallTime or not beginAttemptMountWallTime then
                            p34.beginAttemptMountWallTime = time()
                        end
                    end

                    if p34.wallMounted then
                        local PrimaryPart = Character.PrimaryPart
                        local CFramePosition, CFramePosition2 = PrimaryPart.CFrame.Position, PrimaryPart.CFrame.Position
                        local v30 = v17.Normal * -1

                        PrimaryPart:PivotTo(CFrame.new(CFramePosition, CFramePosition2 + v30))

                        local v33 = math.deg((math.acos((Humanoid.MoveDirection:Dot(v17.Normal)))))
                        local v34 = v33 > 120
                        local v35 = v33 < 60

                        if v34 then
                            local animationTrack = p34.animationTrack

                            if animationTrack ~= nil then
                                animationTrack = animationTrack.IsPlaying
                            end

                            if animationTrack then
                                local animationTrack = p34.animationTrack

                                if animationTrack ~= nil then
                                    animationTrack:AdjustSpeed(2)
                                end
                            end

                            p34.targetVerticalVelocity:setGoal(src2.Spring.new(CatBalance.WALL_CLIMB_SPEED))
                        elseif v35 then
                            local animationTrack = p34.animationTrack

                            if animationTrack ~= nil then
                                animationTrack = animationTrack.IsPlaying
                            end

                            if animationTrack then
                                local animationTrack = p34.animationTrack

                                if animationTrack ~= nil then
                                    animationTrack:AdjustSpeed(-2)
                                end
                            end

                            p34.targetVerticalVelocity:setGoal(src2.Spring.new(-CatBalance.WALL_CLIMB_SPEED))
                        else
                            if Humanoid.MoveDirection.Magnitude == 0 then
                                local animationTrack = p34.animationTrack

                                if animationTrack ~= nil then
                                    animationTrack = animationTrack.IsPlaying
                                end

                                if animationTrack and p34.animationTrack.Speed ~= 0 then
                                    if math.abs(p34.animationTrack.Speed) < 0.1 then
                                        p34.animationTrack:AdjustSpeed(0)
                                    else
                                        p34.animationTrack:AdjustSpeed(p34.animationTrack.Speed * 0.95)
                                    end
                                end
                            else
                                local animationTrack = p34.animationTrack

                                if animationTrack ~= nil then
                                    animationTrack = animationTrack.IsPlaying
                                end

                                if animationTrack then
                                    local animationTrack = p34.animationTrack

                                    if animationTrack ~= nil then
                                        animationTrack:AdjustSpeed(-2)
                                    end
                                end
                            end

                            p34.targetVerticalVelocity:setGoal(src2.Spring.new(0, {
                                frequency = 1
                            }))
                        end

                        if v17.Normal.X == 0 then
                            local AssemblyLinearVelocity = Character.PrimaryPart.AssemblyLinearVelocity
                            local v37 = Vector3.new(0, p34.targetVerticalVelocity:getValue(), 0)

                            Character.PrimaryPart.AssemblyLinearVelocity = AssemblyLinearVelocity * Vector3.new(1, 0, 0) + v37
                            Humanoid:Move((Vector3.new(Humanoid.MoveDirection.X, 0, 0)))
                        else
                            local AssemblyLinearVelocity = Character.PrimaryPart.AssemblyLinearVelocity
                            local v39 = Vector3.new(0, p34.targetVerticalVelocity:getValue(), 0)

                            Character.PrimaryPart.AssemblyLinearVelocity = AssemblyLinearVelocity * Vector3.new(0, 0, 1) + v39
                            Humanoid:Move((Vector3.new(0, 0, Humanoid.MoveDirection.Z)))
                        end
                    end

                    local beginAttemptMountWallTime = p34.beginAttemptMountWallTime
                    local v40
                    local v41 = beginAttemptMountWallTime

                    if beginAttemptMountWallTime == 0 then
                    elseif beginAttemptMountWallTime == beginAttemptMountWallTime and beginAttemptMountWallTime then
                        v40 = p34.midLeap or time() - p34.beginAttemptMountWallTime > CatBalance.SECONDS_HOLD_TO_WALL_MOUNT
                        v41 = v40
                    end

                    if v41 ~= 0 and v41 == v41 and v41 then
                        if p34.wallMounted then
                            return nil
                        end

                        p34:mountWall(Character)
                    end

                    return
                end

                if p34.wallMounted then
                    p34:dismountWall(Character, LookVector, true)
                end

                p34.beginAttemptMountWallTime = nil
            end
        end
    end

    return nil
end

function self.mountWall(p36, p37) -- line: 449
    -- upvalues: make (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
    task.spawn(function() -- line: 450
        -- upvalues: default (copy)
        default.Client:Get("CatWallClimbMount"):SendToServer()
    end)
    p36.wallClimbMaid:DoCleaning()

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    local AssemblyMass = Character.AssemblyMass

    if not p36.liftBodyForce then
        p36.liftBodyForce = make("BodyForce", {
            Name = "WallClimbAntiGrav",
            Force = Vector3.new(0, Workspace.Gravity * AssemblyMass, 0),
            Parent = Character
        })
    end

    p36.wallClimbMaid:GiveTask(p36.liftBodyForce)
    p37.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
    p36.wallMounted = true
    p36.midLeap = false

    local v43 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.CLIMB_ROPE, {
        looped = true
    })

    p36.animationTrack = v43

    if p36.animationTrack then
        p36.animationTrack.Priority = Enum.AnimationPriority.Movement
        p36.animationTrack:AdjustSpeed(2)
    end

    p36.wallClimbMaid:GiveTask(function() -- line: 483
        -- upvalues: p36 (copy), p37 (copy), v43 (copy)
        p36.wallMounted = false
        p36.beginAttemptMountWallTime = 0

        if v43 then
            v43:Stop()
            v43:Destroy()
        end

        p37.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
    end)
end

function self.dismountWall(p38, p39, p40, p41) -- line: 493
    -- upvalues: CatBalance (copy), default (copy)
    task.spawn(function() -- line: 494
        -- upvalues: p40 (copy), default (copy)
        default.Client:Get("CatWallClimbDismount"):SendToServer({
            direction = p40
        })
    end)

    if p38.wallMounted and p41 then
        local HumanoidRootPart, PrimaryPart = p39.HumanoidRootPart, p39.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.AssemblyMass
        end

        if PrimaryPart == nil then
            PrimaryPart = 1
        end

        local WALL_DISMOUNT_SPEED = CatBalance.WALL_DISMOUNT_SPEED

        HumanoidRootPart:ApplyImpulse(Vector3.new(0, 1, 0) * PrimaryPart * WALL_DISMOUNT_SPEED)
    end

    p38.wallClimbMaid:DoCleaning()
end

function self.leap(p42, p43, p44) -- line: 516
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), StarterPlayer (copy), AnimationType (copy), CatBalance (copy), GameSound (copy)
    p42.midLeap = true
    p42.jumpMaid:GiveTask(function() -- line: 521
        -- upvalues: p42 (copy)
        p42.midLeap = false
    end)

    local _CFrame = CFrame
    local HumanoidRootPartPosition, HumanoidRootPartPosition2 = p43.HumanoidRootPart.Position, p43.HumanoidRootPart.Position

    p43.HumanoidRootPart.CFrame = _CFrame.lookAt(HumanoidRootPartPosition, HumanoidRootPartPosition2 + p44 * Vector3.new(1, 0, 1))
    p43.Humanoid.JumpHeight = 0.5
    p43.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)

    local HumanoidRootPart = p43.HumanoidRootPart
    local Unit = p44.Unit
    local PrimaryPart = p43.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.AssemblyMass
    end

    if PrimaryPart == nil then
        PrimaryPart = 1
    end

    local POUNCE_SPEED = CatBalance.POUNCE_SPEED

    HumanoidRootPart:ApplyImpulse(Unit * Vector3.new(1, 0, 1) * PrimaryPart * POUNCE_SPEED)
    KnitClient2.Controllers.JumpHeightController:setJumpHeight(StarterPlayer.CharacterJumpHeight)
    AudioManager:playAudio(RandomUtil.fromList(unpack({
        GameSound.CAT_POUNCE_1,
        GameSound.CAT_POUNCE_2,
        GameSound.CAT_POUNCE_3
    })), {
        position = p43.HumanoidRootPart.Position,
        category = AudioCategory.EFFECTS
    })
    KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.DAGGER_CHARGE)
end

function self.pounce(p45, p46) -- line: 552
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy)
    local v44 = if p46 == nil then Workspace.CurrentCamera.CFrame.LookVector else p46
    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    p45:leap(Character, v44)
    KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.FP_USE_ITEM)
end

KnitClient.CreateController(self.new())

return nil
