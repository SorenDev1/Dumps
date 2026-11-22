-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local SetUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").SetUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, WatchCharacter = out.GameQueryUtil, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, UserInputService, Workspace = services.Players, services.RunService, services.UserInputService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CatBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "cat-balance").CatBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local InfectedTeamId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "infected", "infected-team-id").InfectedTeamId
local InfectedVariantType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "infected", "infected-variant-type").InfectedVariantType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local StatefulEntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-util").StatefulEntityUtil
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local RegionUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "region-util").RegionUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 42
        return "InfectedProwlerController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 48
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 52
    -- upvalues: src (copy), Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "InfectedProwlerController"
    p1.setupMaid = Maid.new()
    p1.wallClimbMaid = Maid.new()
    p1.wallMounted = false
    p1.targetVerticalVelocity = src.SingleMotor.new(0)
end

function self.KnitStart(p2) -- line: 60
    -- upvalues: WatchCharacter (copy), KnitClient (copy), default (copy), KnitController (copy), AnimationType (copy), QueueType (copy), InfectedTeamId (copy), InfectedVariantType (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.MatchController:getQueueTypeAsync():andThen(function(p3) -- line: 62
        -- upvalues: p2 (copy), WatchCharacter (copy), KnitClient (copy), AnimationType (copy), QueueType (copy), InfectedTeamId (copy), InfectedVariantType (copy)
        if p3 == QueueType.INFECTED then
            KnitClient.Controllers.PreloadController:runPreload({
                animations = { AnimationType.CLIMB_ROPE }
            })
            WatchCharacter(function(p4) -- line: 67
                -- upvalues: p2 (copy), InfectedTeamId (copy), InfectedVariantType (copy)
                local Team = p4:GetAttribute("Team")
                local InfectedVariantType2 = p4:GetAttribute("InfectedVariantType")

                if Team ~= InfectedTeamId.INFECTED or InfectedVariantType2 ~= InfectedVariantType.PROWLER then
                    p2.setupMaid:DoCleaning()
                else
                    p2:setupWallClimbing()
                end
            end)
        end
    end, function() -- line: 77
        -- upvalues: default (copy)
        return default.Warn("[InfectedProwler] Could not retrieve queue type.")
    end)
end

function self.setupWallClimbing(p5) -- line: 81
    -- upvalues: KnitClient (copy), Players (copy), RunService (copy), UserInputService (copy), ClientSyncEvents (copy), EntityDamageEventZap (copy), BedwarsKit (copy)
    p5.setupMaid:DoCleaning()

    local v3 = KnitClient.Controllers.KitController:isUsingKit(Players.LocalPlayer, BedwarsKit.INFECTED_PROWLER)

    if not v3 then
        return nil
    end

    p5.setupMaid:GiveTask(UserInputService.JumpRequest:Connect(function() -- line: 88
        -- upvalues: p5 (copy), v3 (copy), Players (copy)
        if not (p5.wallMounted and v3) then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character == nil or not Character.PrimaryPart then
            return nil
        end

        p5:dismountWall(Character, Character.PrimaryPart.CFrame.LookVector, false)
    end))
    p5.setupMaid:GiveTask(ClientSyncEvents.SwordSwing:connect(function(p6) -- line: 99
        -- upvalues: p5 (copy), v3 (copy)
        if not p6:isCancelled() and v3 and p5.wallMounted then
            p6:setCancelled(true)
        end
    end))
    p5.setupMaid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 105
        -- upvalues: p5 (copy)
        p5:stepWallClimbCheck()
    end))

    local v4 = EntityDamageEventZap.On(function(p7, _, _, _, _, p12, _, _, _, _, _, _, _, _) -- line: 109
        -- upvalues: p5 (copy), Players (copy)
        if p7 ~= Players.LocalPlayer.Character or (if p12 == nil then p12 else p12.disabled) or not p5.wallMounted then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if Character == nil or not Character.PrimaryPart then
            return nil
        end

        p5:dismountWall(Character, Character.PrimaryPart.CFrame.LookVector, true)
    end)

    p5.setupMaid:GiveTask(function() -- line: 130
        -- upvalues: v4 (copy)
        v4()
    end)
end

function self.stepWallClimbCheck(p21) -- line: 134
    -- upvalues: BlockEngine (copy), SetUtil (copy), GameQueryUtil (copy), src (copy), Players (copy), CatBalance (copy), EntityUtil (copy), StatefulEntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy), RegionUtil (copy)
    local Character = Players.LocalPlayer.Character

    if if Character == nil then Character else Character.PrimaryPart then
        local Humanoid = Character:FindFirstChild("Humanoid")

        if Humanoid then
            local PrimaryPartPosition = Character.PrimaryPart.Position
            local LookVector = Character.PrimaryPart.CFrame.LookVector
            local v5 = EntityUtil:getEntity(Players.LocalPlayer)

            if v5 ~= nil then
                v5 = v5:getInstance()
            end

            if v5 and (StatusEffectUtil:isActive(v5, StatusEffectType.GROUNDED) or StatusEffectUtil:isActive(v5, StatusEffectType.FROSTED)) then
                if p21.wallMounted then
                    p21:dismountWall(Character, LookVector, false)
                end

                return nil
            end

            local v6 = PrimaryPartPosition + Vector3.new(0, 1, 0)
            local v7 = LookVector * CatBalance.WALL_RANGE
            local v8 = v6 + v7
            local v9 = RegionUtil:createRegion3(BlockEngine:getBlockPosition(v6), BlockEngine:getBlockPosition(v8))
            local v10 = SetUtil.values(BlockEngine:getStore():getBlocksInRegion3(v9))
            local v11

            if #v10 > 0 then
                local v12 = RaycastParams.new()

                v12.FilterDescendantsInstances = v10
                v12.FilterType = Enum.RaycastFilterType.Include
                v11 = GameQueryUtil:raycast(v6, v7, v12, {
                    ignorePart = function(p22) -- ignorePart | line: 175
                        return not (not p22:IsA("BasePart") or p22.CanCollide)
                    end
                })
            end

            if v11 then
                local _CFrame = v11.Instance.CFrame
                local v13 = false

                for _, v14 in (StatefulEntityUtil:getBlocksInRegion(_CFrame, Vector3.new(6, 6, 6), false, false)) do
                    local Unit = ((Character.PrimaryPart.Position - v14.Position) * Vector3.new(1, 0, 1)).Unit
                    local v19 = Vector3.new(math.sign(Unit.X), 0, (math.sign(Unit.Z))) * (if math.abs(Humanoid.MoveDirection.X) > math.abs(Humanoid.MoveDirection.Z) then Vector3.new(0, 0, 1) else Vector3.new(1, 0, 0))
                    local v22 = math.deg((math.acos((Humanoid.MoveDirection:Dot(v19)))))

                    if v22 > 45 and v22 < 135 then
                        v13 = true
                    end
                end

                if v11.Distance > CatBalance.MAX_DISTANCE_FROM_WALL then
                    if p21.wallMounted then
                        p21:dismountWall(Character, LookVector, true)
                    end

                    p21.beginAttemptMountWallTime = nil

                    return nil
                end

                local v23 = Humanoid.MoveDirection.Magnitude ~= 0

                if not v13 or not v23 then
                    p21.beginAttemptMountWallTime = nil
                else
                    local beginAttemptMountWallTime = p21.beginAttemptMountWallTime

                    if beginAttemptMountWallTime == 0 or beginAttemptMountWallTime ~= beginAttemptMountWallTime or not beginAttemptMountWallTime then
                        p21.beginAttemptMountWallTime = time()
                    end
                end

                if p21.wallMounted then
                    local PrimaryPart = Character.PrimaryPart
                    local CFramePosition, CFramePosition2 = PrimaryPart.CFrame.Position, PrimaryPart.CFrame.Position
                    local v24 = v11.Normal * -1

                    PrimaryPart:PivotTo(CFrame.new(CFramePosition, CFramePosition2 + v24))

                    local v27 = math.deg((math.acos((Humanoid.MoveDirection:Dot(v11.Normal)))))
                    local v28 = v27 > 120
                    local v29 = v27 < 60

                    if v28 then
                        local animationTrack = p21.animationTrack

                        if animationTrack ~= nil then
                            animationTrack = animationTrack.IsPlaying
                        end

                        if animationTrack then
                            local animationTrack = p21.animationTrack

                            if animationTrack ~= nil then
                                animationTrack:AdjustSpeed(2)
                            end
                        end

                        p21.targetVerticalVelocity:setGoal(src.Spring.new(CatBalance.WALL_CLIMB_SPEED))
                    elseif v29 then
                        local animationTrack = p21.animationTrack

                        if animationTrack ~= nil then
                            animationTrack = animationTrack.IsPlaying
                        end

                        if animationTrack then
                            local animationTrack = p21.animationTrack

                            if animationTrack ~= nil then
                                animationTrack:AdjustSpeed(-2)
                            end
                        end

                        p21.targetVerticalVelocity:setGoal(src.Spring.new(-CatBalance.WALL_CLIMB_SPEED))
                    else
                        if Humanoid.MoveDirection.Magnitude == 0 then
                            local animationTrack = p21.animationTrack

                            if animationTrack ~= nil then
                                animationTrack = animationTrack.IsPlaying
                            end

                            if animationTrack and p21.animationTrack.Speed ~= 0 then
                                if math.abs(p21.animationTrack.Speed) < 0.1 then
                                    p21.animationTrack:AdjustSpeed(0)
                                else
                                    p21.animationTrack:AdjustSpeed(p21.animationTrack.Speed * 0.95)
                                end
                            end
                        else
                            local animationTrack = p21.animationTrack

                            if animationTrack ~= nil then
                                animationTrack = animationTrack.IsPlaying
                            end

                            if animationTrack then
                                local animationTrack = p21.animationTrack

                                if animationTrack ~= nil then
                                    animationTrack:AdjustSpeed(-2)
                                end
                            end
                        end

                        p21.targetVerticalVelocity:setGoal(src.Spring.new(0, {
                            frequency = 1
                        }))
                    end

                    if v11.Normal.X == 0 then
                        local AssemblyLinearVelocity = Character.PrimaryPart.AssemblyLinearVelocity
                        local v31 = Vector3.new(0, p21.targetVerticalVelocity:getValue(), 0)

                        Character.PrimaryPart.AssemblyLinearVelocity = AssemblyLinearVelocity * Vector3.new(1, 0, 0) + v31
                        Humanoid:Move((Vector3.new(Humanoid.MoveDirection.X, 0, 0)))
                    else
                        local AssemblyLinearVelocity = Character.PrimaryPart.AssemblyLinearVelocity
                        local v33 = Vector3.new(0, p21.targetVerticalVelocity:getValue(), 0)

                        Character.PrimaryPart.AssemblyLinearVelocity = AssemblyLinearVelocity * Vector3.new(0, 0, 1) + v33
                        Humanoid:Move((Vector3.new(0, 0, Humanoid.MoveDirection.Z)))
                    end
                end

                local beginAttemptMountWallTime = p21.beginAttemptMountWallTime

                if beginAttemptMountWallTime ~= 0 and beginAttemptMountWallTime == beginAttemptMountWallTime then
                    beginAttemptMountWallTime = beginAttemptMountWallTime and time() - p21.beginAttemptMountWallTime > CatBalance.SECONDS_HOLD_TO_WALL_MOUNT
                end

                if beginAttemptMountWallTime ~= 0 and beginAttemptMountWallTime == beginAttemptMountWallTime and beginAttemptMountWallTime then
                    if p21.wallMounted then
                        return nil
                    end

                    p21:mountWall(Character)
                end

                return
            end

            if p21.wallMounted then
                p21:dismountWall(Character, LookVector, true)
            end

            p21.beginAttemptMountWallTime = nil
        end
    end

    return nil
end

function self.mountWall(p23, p24) -- line: 329
    -- upvalues: make (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy)
    task.spawn(function() -- line: 330
        -- upvalues: default2 (copy)
        default2.Client:Get("CatWallClimbMount"):SendToServer()
    end)
    p23.wallClimbMaid:DoCleaning()

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    local AssemblyMass = Character.AssemblyMass

    if not p23.liftBodyForce then
        p23.liftBodyForce = make("BodyForce", {
            Name = "WallClimbAntiGrav",
            Force = Vector3.new(0, Workspace.Gravity * AssemblyMass, 0),
            Parent = Character
        })
    end

    p23.wallClimbMaid:GiveTask(p23.liftBodyForce)
    p24.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
    p23.wallMounted = true

    local v35 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.CLIMB_ROPE, {
        looped = true
    })

    p23.animationTrack = v35

    if p23.animationTrack then
        p23.animationTrack.Priority = Enum.AnimationPriority.Movement
        p23.animationTrack:AdjustSpeed(2)
    end

    p23.wallClimbMaid:GiveTask(function() -- line: 360
        -- upvalues: p23 (copy), p24 (copy), v35 (copy)
        p23.wallMounted = false
        p23.beginAttemptMountWallTime = 0

        if v35 then
            v35:Stop()
            v35:Destroy()
        end

        p24.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
    end)
end

function self.dismountWall(p25, p26, p27, p28) -- line: 370
    -- upvalues: default2 (copy)
    task.spawn(function() -- line: 371
        -- upvalues: p27 (copy), default2 (copy)
        default2.Client:Get("CatWallClimbDismount"):SendToServer({
            direction = p27
        })
    end)

    if p25.wallMounted and p28 then
        local HumanoidRootPart, PrimaryPart = p26.HumanoidRootPart, p26.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.AssemblyMass
        end

        if PrimaryPart == nil then
            PrimaryPart = 1
        end

        HumanoidRootPart:ApplyImpulse(Vector3.new(0, 1, 0) * PrimaryPart * 25)
    end

    p25.wallClimbMaid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
