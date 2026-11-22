-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, WatchCharacter = out.AbilityState, out.WatchCharacter
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, TweenService = services.Players, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local GlacialSkaterBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "glacial-skater", "glacial-skater-balance").GlacialSkaterBalance
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local AccessoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "accessory-util").AccessoryUtil
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local momentumChanged = RuntimeLib.import(script, script.Parent, "momentum-bar-ui").momentumChanged
local t1 = {
    blockSprint = true
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 45
        return "GlacialSkaterController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 51
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 55
    -- upvalues: Maid (copy), AnimationType (copy), BedwarsKit (copy), GlacialSkaterBalance (copy), BedwarsImageId (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.GLACIAL_SKATER, {
        sounds = {
            GameSound.ICE_SKATING_FOOTSTEP_1,
            GameSound.ICE_SKATING_FOOTSTEP_2,
            GameSound.ICE_SKATING_FOOTSTEP_3,
            GameSound.ICE_SKATING_FOOTSTEP_4,
            GameSound.ICE_SKATING_FOOTSTEP_5,
            GameSound.ICE_SKATING_FOOTSTEP_6,
            GameSound.ICE_SKATING_DODGE
        },
        imageIds = {
            BedwarsImageId.SKATING_ON_ICE,
            BedwarsImageId.SKATING_MAX_SPEED,
            BedwarsImageId.SKATING_JUMP
        },
        animations = {
            AnimationType.SKATING_BUNNY_HOP,
            AnimationType.SKATING_WALK,
            AnimationType.SKATING_SLOW,
            AnimationType.SKATING_MEDIUIM,
            AnimationType.SKATING_FAST,
            AnimationType.SKATING_SPIN_JUMP
        }
    })
    p1.Name = "GlacialSkaterController"
    p1.momentum = 0
    p1.momentumDrop = GlacialSkaterBalance.INITIAL_MOMENTUM_DROP
    p1.lastMomentumReport = 0
    p1.isLanded = false
    p1.momentumTickElapsedTime = 0
    p1.momentumIncreasingElapsedTime = 0
    p1.serverMomentumUpdateElapsedTime = 0
    p1.lastDodgeTime = 0
    p1.momentumMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 72
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(p3, p4) -- line: 75
    -- upvalues: RuntimeLib (copy), KnitClient (copy), inspect (copy), default (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), EntityUtil (copy), BedwarsKit (copy), GlacialSkaterBalance (copy), MatchState (copy), default2 (copy), StatusEffectType (copy), StatusEffectUtil (copy), isUsingKit (copy), t1 (copy)
    p3:updateMomentum(0, "newValue")
    RuntimeLib.Promise.new(function(p5, p6) -- line: 79
        -- upvalues: default (copy), Players (copy), Workspace (copy)
        local Character = Players.LocalPlayer.Character

        if Character then
            local v3 = Character:WaitForChild("Humanoid", 5)

            if v3 then
                return p5(v3)
            end

            if Players.LocalPlayer.Character ~= Character or not Character:IsDescendantOf(Workspace) then
                return p6("Stale character")
            end

            default.Warn("Timed out waiting for " .. Character:GetFullName() .. ".Humanoid")

            return p6("Could not get local player humanoid")
        end

        default.Warn("Could not wait for " .. Players.LocalPlayer:GetFullName() .. ".Character.Humanoid: character is missing")

        return p6("Could not get local player character")
    end):timeout(10):andThen(function(p7) -- line: 95
        -- upvalues: p3 (copy)
        p3.isLanded = true
        p3:setupHumanoidStateChanges(p7)
    end):catch(function(p8) -- line: 99
        -- upvalues: p3 (copy), inspect (copy)
        if p8 == "Stale character" then
            return nil
        end

        p3.logger:Error("Failed to setup local Krystal player on match start with reason: " .. inspect(p8))
    end)
    p4:GiveTask(default2.Client:Get("ServerMomentumUpdate"):Connect(function(p9) -- line: 105
        -- upvalues: p3 (copy)
        if p9.momentumIncrement < 0 then
            p3.momentumIncreasingElapsedTime = 0
        end

        p3:updateMomentum(p9.momentumIncrement, "increment")
    end))
    p4:GiveTask(Players.LocalPlayer.CharacterAdded:Connect(function(p10) -- line: 112
        -- upvalues: p3 (copy), p4 (copy), RuntimeLib (copy), KnitClient (copy), inspect (copy), default (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), BedwarsKit (copy), MatchState (copy), isUsingKit (copy), t1 (copy)
        if not isUsingKit(Players.LocalPlayer, BedwarsKit.GLACIAL_SKATER) then
            return nil
        end

        p3:updateMomentum(0, "newValue")
        p3.isLanded = true
        p3.momentumIncreasingElapsedTime = 0
        RuntimeLib.Promise.new(function(p11, p12) -- line: 119
            -- upvalues: p10 (copy), default (copy), Players (copy), Workspace (copy)
            local v4 = p10:WaitForChild("Humanoid", 5)

            if not v4 then
                if Players.LocalPlayer.Character ~= p10 or not p10:IsDescendantOf(Workspace) then
                    return p12("Stale character")
                end

                default.Warn("Timed out waiting for " .. p10:GetFullName() .. ".Humanoid")

                return p12("Could not get local player humanoid")
            end

            p11(v4)
        end):timeout(10):andThen(function(p13) -- line: 131
            -- upvalues: p3 (copy), p4 (copy), KnitClient (copy), ClientSyncEvents (copy), MatchState (copy), t1 (copy)
            if KnitClient.Controllers.MatchController:getMatchState() == MatchState.RUNNING then
                p3:setupHumanoidStateChanges(p13)
            else
                p4:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p14) -- line: 135
                    -- upvalues: p13 (copy), p3 (copy), MatchState (copy)
                    if p14.matchState == MatchState.RUNNING then
                        p3:setupHumanoidStateChanges(p13)
                    end
                end))
            end

            KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier(t1)
            p4:GiveTask(function() -- line: 143
                -- upvalues: KnitClient (copy), t1 (copy)
                return KnitClient.Controllers.SprintController:getMovementStatusModifier():removeModifier(t1)
            end)
        end):catch(function(p15) -- line: 147
            -- upvalues: p3 (copy), inspect (copy)
            if p15 == "Stale character" then
                return nil
            end

            p3.logger:Error("Failed to setup local Krystal player momentum with reason: " .. inspect(p15))
        end)
    end))
    p4:GiveTask(Players.LocalPlayer.CharacterAdded:Connect(function(p16) -- line: 154
        -- upvalues: p3 (copy), p4 (copy), RuntimeLib (copy), KnitClient (copy), inspect (copy), default (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), MatchState (copy), t1 (copy)
        p3:updateMomentum(0, "newValue")
        p3.isLanded = true
        p3.momentumIncreasingElapsedTime = 0
        RuntimeLib.Promise.new(function(p17, p18) -- line: 158
            -- upvalues: p16 (copy), default (copy), Players (copy), Workspace (copy)
            local v5 = p16:WaitForChild("Humanoid", 5)

            if not v5 then
                if Players.LocalPlayer.Character ~= p16 or not p16:IsDescendantOf(Workspace) then
                    return p18("Stale character")
                end

                default.Warn("Timed out waiting for " .. p16:GetFullName() .. ".Humanoid")

                return p18("Could not get local player humanoid")
            end

            p17(v5)
        end):timeout(10):andThen(function(p19) -- line: 170
            -- upvalues: p3 (copy), p4 (copy), KnitClient (copy), ClientSyncEvents (copy), MatchState (copy), t1 (copy)
            if KnitClient.Controllers.MatchController:getMatchState() == MatchState.RUNNING then
                p3:setupHumanoidStateChanges(p19)
            else
                p4:GiveTask(ClientSyncEvents.MatchStateChange:connect(function(p20) -- line: 174
                    -- upvalues: p19 (copy), p3 (copy), MatchState (copy)
                    if p20.matchState == MatchState.RUNNING then
                        p3:setupHumanoidStateChanges(p19)
                    end
                end))
            end

            KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier(t1)
            p4:GiveTask(function() -- line: 182
                -- upvalues: KnitClient (copy), t1 (copy)
                return KnitClient.Controllers.SprintController:getMovementStatusModifier():removeModifier(t1)
            end)
        end):catch(function(p21) -- line: 186
            -- upvalues: p3 (copy), inspect (copy)
            if p21 == "Stale character" then
                return nil
            end

            p3.logger:Error("Failed to setup local Krystal player momentum with reason: " .. inspect(p21))
        end)
    end))
    p4:GiveTask(ClientSyncEvents.BeforeSwordSwing:connect(function(p22) -- line: 193
        -- upvalues: p3 (copy), GlacialSkaterBalance (copy)
        if p3.lastDodgeTime + GlacialSkaterBalance.DODGE_BUFFER_TIME > os.clock() then
            p22:setCancelled(true)
        end
    end))

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPivot().Position
    end

    if Character == nil then
        Character = Vector3.new(0, 0, 0)
    end

    local Character2 = Character

    p4:GiveTask(RunService.Heartbeat:Connect(function(p23) -- line: 207
        -- upvalues: p3 (copy), Character2 (ref), Players (copy), ClientSyncEvents (copy), EntityUtil (copy), GlacialSkaterBalance (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        p3.momentumTickElapsedTime += p23
        p3.serverMomentumUpdateElapsedTime += p23

        if not (ClientSyncEvents.KitProgressModifierCheck:fire(GlacialSkaterBalance.MOMENTUM_TICK_RATE_SECONDS).amount <= p3.momentumTickElapsedTime and p3.isLanded) then
            return
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = (Character:GetPivot().Position - Character2).Magnitude
        end

        if Character == nil then
            Character = 0
        end

        local v6 = Character * (1 / p3.momentumTickElapsedTime)
        local Character3 = Players.LocalPlayer.Character

        if Character3 ~= nil then
            Character3 = Character3:GetPivot().Position
        end

        if Character3 == nil then
            Character3 = Vector3.new(0, 0, 0)
        end

        Character2 = Character3
        p3.momentumTickElapsedTime = 0

        if v6 > 100 then
            return nil
        end

        if GlacialSkaterBalance.MOVEMENT_SPEED_MIN <= v6 then
            p3.momentumIncreasingElapsedTime += p23
            p3.momentumDrop = GlacialSkaterBalance.INITIAL_MOMENTUM_DROP

            local v7 = GlacialSkaterBalance.getMomentumDeltaForElapsedTime(p3.momentumIncreasingElapsedTime)
            local v8 = EntityUtil:getLocalPlayerEntity()

            if v8 ~= nil then
                v8 = v8:getInstance()
            end

            if v8 and StatusEffectUtil:isActive(v8, StatusEffectType.ON_ICE) then
                v7 *= GlacialSkaterBalance.ON_ICE_MOMENTUM_MULTIPLIER
            end

            p3:updateMomentum(v7, "increment")
        else
            p3.momentumIncreasingElapsedTime = 0

            if p3.momentum > 0 then
                p3.momentumDrop *= GlacialSkaterBalance.MOMENTUM_DROP_MULTIPLIER_ON_TICK
                p3:updateMomentum(p3.momentumDrop, "increment")
            end
        end
    end))
    KnitClient.Controllers.MomentumBarUiController:mountMomentumBarUi()
    p4:GiveTask(p3.momentumMaid)
end

function self.onKitLocalDeactivated(_) -- line: 262
    -- upvalues: KnitClient (copy)
    KnitClient.Controllers.MomentumBarUiController:unmountMomentumBarUi()
end

function self.onKitReplicationActivated(p25, p26) -- line: 265
    -- upvalues: WatchCharacter (copy), KnitClient2 (copy), default (copy), ReplicatedStorage (copy), Workspace (copy), AccessoryUtil (copy), WeldUtil (copy)
    p26:GiveTask((WatchCharacter(function(p27, p28, _) -- line: 266
        -- upvalues: p25 (copy), KnitClient2 (copy), default (copy), ReplicatedStorage (copy), Workspace (copy), AccessoryUtil (copy), WeldUtil (copy)
        task.spawn(function() -- line: 268
            -- upvalues: p27 (copy), p28 (copy), p25 (copy), KnitClient2 (copy), default (copy), ReplicatedStorage (copy), Workspace (copy), AccessoryUtil (copy), WeldUtil (copy)
            if KnitClient2.Controllers.KitController:getPrimaryActiveKit(p27) ~= p25.kit or KnitClient2.Controllers.KitController:isUsingKitModel(p27) then
                return
            end

            if not p28:WaitForChild("Humanoid", 5) then
                if p27.Character == p28 and p28:IsDescendantOf(Workspace) then
                    default.Warn("Timed out waiting for " .. p28:GetFullName() .. ".Humanoid")
                end

                return nil
            end

            for v9, child in (ReplicatedStorage.Assets.Misc.IceSkates:GetChildren()) do
                local _ = v9 - 1

                if child:IsA("Accessory") then
                    AccessoryUtil:addAccessory(p28, (child:Clone()))
                end
            end

            WeldUtil:weldCharacterAccessories(p28)
        end)
    end)))
end

function self.onKitReplicationDeactivated(_) -- line: 297
end

function self.onInnateAbilityEnabled(_, p32, _) -- line: 299
    -- upvalues: Flamework (copy), AbilityState (copy), AbilityId (copy)
    if p32.abilityId == AbilityId.SKATING_JUMP then
        local v10 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.SKATING_JUMP)

        if v10 then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v10, AbilityState.DISABLED)
        end
    end
end

function self.onAbilityUsed(p34, p35, p36) -- line: 307
    -- upvalues: KnitClient (copy), AbilityId (copy)
    if p36.ability == AbilityId.SKATING_JUMP and not p36:isCancelled() then
        p34.lastDodgeTime = os.clock()

        local Humanoid = p35:FindFirstChildWhichIsA("Humanoid")

        if Humanoid ~= nil then
            Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end

        KnitClient.Controllers.GlacialSkaterAnimationController:playJumpAnimation(p35)
    end
end

function self.updateMomentum(p37, p38, p39) -- line: 318
    -- upvalues: Flamework (copy), AbilityState (copy), KnitClient (copy), AbilityId (copy), EntityUtil (copy), GlacialSkaterBalance (copy), default2 (copy), StatusEffectType (copy), StatusEffectUtil (copy), momentumChanged (copy)
    if p39 == "increment" then
        p37.momentum = math.clamp(p37.momentum + p38, 0, GlacialSkaterBalance.MAX_MOMENTUM)
    else
        p37.momentum = math.clamp(p38, 0, GlacialSkaterBalance.MAX_MOMENTUM)
    end

    momentumChanged:Fire(p37.momentum)

    local v12 = EntityUtil:getLocalPlayerEntity()

    if v12 ~= nil then
        v12 = v12:getInstance()
    end

    if not v12 then
        return nil
    end

    local v13 = false
    local v14 = false
    local v15 = false
    local v16 = false

    if StatusEffectUtil:isActive(v12, StatusEffectType.HIGH_SPEED_SKATING) then
        v13 = true
    else
        v14 = true
    end

    if v13 then
        if p37.momentum < GlacialSkaterBalance.HIGH_SPEED_THRESHOLD then
            v16 = false
        else
            v14 = true
        end
    end

    v13 = false

    if v14 then
        if StatusEffectUtil:isActive(v12, StatusEffectType.HIGH_SPEED_SKATING) then
            v15 = true
        else
            v13 = true
        end
    end

    v14 = false

    if v13 then
        if p37.momentum >= GlacialSkaterBalance.HIGH_SPEED_THRESHOLD then
            v16 = false
        else
            v15 = true
        end
    end

    v13 = false

    if v15 then
        if p37.momentum >= GlacialSkaterBalance.DODGE_THRESHOLD then
            v13 = true
        else
            v14 = true
        end
    end

    v15 = false

    if v13 then
        if p37.lastMomentumReport < GlacialSkaterBalance.DODGE_THRESHOLD then
            v16 = false
        else
            v14 = true
        end
    end

    v13 = false

    if v14 then
        if p37.momentum < GlacialSkaterBalance.DODGE_THRESHOLD then
            v13 = true
        else
            v15 = true
        end
    end

    if v13 then
        if p37.lastMomentumReport >= GlacialSkaterBalance.DODGE_THRESHOLD then
            v16 = false
        else
            v15 = true
        end
    end

    v13 = false

    if v15 then
        if math.abs(p37.lastMomentumReport - p37.momentum) >= GlacialSkaterBalance.MOMENTUM_REPORT_DELTA then
            v16 = false
        else
            v13 = true
        end
    end

    if v13 then
        v16 = not (p37.serverMomentumUpdateElapsedTime >= 1.5)
    end

    if not v16 then
        p37.serverMomentumUpdateElapsedTime = 0
        p37.lastMomentumReport = p37.momentum
        default2.Client:Get("MomentumUpdate"):SendToServer({
            momentumValue = p37.momentum
        })
    end

    local v18 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.SKATING_JUMP)

    if v18 then
        if p37.momentum >= GlacialSkaterBalance.DODGE_THRESHOLD then
            if v18.abilityState ~= AbilityState.READY and v18.abilityState ~= AbilityState.ON_COOLDOWN then
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v18, AbilityState.READY)
            end
        elseif v18.abilityState ~= AbilityState.DISABLED then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v18, AbilityState.DISABLED)
        end
    end

    p37:handleFovBreakpoints()
    KnitClient.Controllers.SprintController:setSpeed(GlacialSkaterBalance.getMomentumSpeed(p37.momentum))
end

function self.handleFovBreakpoints(p40) -- line: 359
    -- upvalues: KnitClient (copy), TweenService (copy), Workspace (copy), GlacialSkaterBalance (copy)
    local v19 = GlacialSkaterBalance.getFovMultiplier(p40.momentum)
    local v20 = KnitClient.Controllers.FovController:getBaseFOV() * v19

    if p40.targetFov == v20 then
        return
    end

    local fovTween = p40.fovTween

    if fovTween ~= nil then
        fovTween:Cancel()
    end

    p40.targetFov = v20
    p40.fovTween = TweenService:Create(Workspace.CurrentCamera, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
        FieldOfView = v20
    })
    p40.fovTween:Play()
end

function self.setupHumanoidStateChanges(p41, p42) -- line: 374
    -- upvalues: GlacialSkaterBalance (copy), default2 (copy)
    p41.momentumMaid:DoCleaning()
    p41.momentumMaid:GiveTask(p42.StateChanged:Connect(function(_, p44) -- line: 376
        -- upvalues: p41 (copy), GlacialSkaterBalance (copy), default2 (copy)
        p41.isLanded = p44 == Enum.HumanoidStateType.Landed or p44 == Enum.HumanoidStateType.Running

        if p44 ~= Enum.HumanoidStateType.Jumping then
            return
        end

        if p41.momentum >= GlacialSkaterBalance.DODGE_THRESHOLD then
            default2.Client:Get("MomentumUpdate"):SendToServer({
                momentumValue = p41.momentum
            })
        end

        p41:updateMomentum(-GlacialSkaterBalance.JUMPING_MOMENTUM_COST, "increment")
        p41.momentumIncreasingElapsedTime = 0
    end))
end

KnitClient.CreateController(self.new())

return nil
