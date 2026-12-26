-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, DeviceUtil, RandomUtil = out.AudioCategory, out.AnimationUtil, out.DeviceUtil, out.RandomUtil
local AudioManager = out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local inspect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "inspect", "inspect")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "movement", "event", "move-mount-event")
local InputActionType, MoveMountDirection = v1.InputActionType, v1.MoveMountDirection
local MoveMountUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "movement", "move-mount-ui").MoveMountUI
local MountFlightControls = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "mount", "mount-flight-controls").MountFlightControls
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local SeasonXEnvironment = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "season-x-environment").SeasonXEnvironment
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local AngelWingsColors = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "items", "angel-wings", "angel-wings-types").AngelWingsColors
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local LoggerProvider = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "log", "logger-provider").LoggerProvider
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WinEffect = RuntimeLib.import(script, script.Parent.Parent, "win-effect").WinEffect
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Hover = 0
t1[0] = "Hover"
self.Fly = 1
t1[1] = "Fly"
self.Dive = 2
t1[2] = "Dive"
self.DiveTransition = 3
t1[3] = "DiveTransition"
self.GroundSmash = 4
t1[4] = "GroundSmash"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 61
        return "AngelWingsWinEffectController"
    end,
    __index = WinEffect
})

self2.__index = self2

function self2.new(...) -- line: 67
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p1) -- line: 71
    -- upvalues: src2 (copy), Maid (copy), signal (copy), WinEffectType (copy), LoggerProvider (copy), WinEffect (copy), self (copy)
    WinEffect.constructor(p1, WinEffectType.ANGEL_WINGS)
    p1.Name = "AngelWingsWinEffectController"
    p1.targetVerticalVelocity = src2.SingleMotor.new(0)
    p1.flyState = self.Hover
    p1.flyStateUpdate = signal.new()
    p1.angelWingsPlayers = {}
    p1.upHeld = false
    p1.downHeld = false
    p1.maid = Maid.new()
    p1.stateMaid = Maid.new()
    p1.logger = LoggerProvider.getLogger("AngelWingsWinEffectController")
    p1.playerWingsAnimator = {}
end

function self2.KnitStart(p2) -- line: 85
    -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), inspect (copy), Players (copy), Workspace (copy), AnimationType (copy), SeasonXEnvironment (copy), ItemType (copy), default2 (copy), GameSound (copy), WinEffect (copy)
    WinEffect.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.ANGEL_WINGS, {
        animations = {
            AnimationType.ANGEL_WINGS_FLYING,
            AnimationType.ANGEL_WINGS_DIVING_IDLE,
            AnimationType.ANGEL_WINGS_DIVE,
            AnimationType.ANGEL_WINGS_PLAYER_FLYING,
            AnimationType.ANGEL_WINGS_PLAYER_DIVING_IDLE,
            AnimationType.ANGEL_WINGS_PLAYER_DIVE,
            AnimationType.ANGEL_WINGS_PLAYER_FLY,
            AnimationType.ANGEL_WINGS_PLAYER_IDLE,
            AnimationType.ANGEL_WINGS_WINGS_IDLE,
            AnimationType.ANGEL_WINGS_GROUND_SMASH,
            AnimationType.ANGEL_WINGS_PLAYER_GROUND_SMASH
        },
        sounds = {
            GameSound.XUROT_FLAP_WING_1,
            GameSound.XUROT_FLAP_WING_2,
            GameSound.WIND_TUNNEL_FLYING,
            GameSound.JUGGERNAUT_GROUND_SMASH
        }
    })
    default2.Client:OnEvent("AngelWingsWinEffectSetupComplete", function(p3) -- line: 91
        -- upvalues: p2 (copy), RuntimeLib (copy), default (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), inspect (copy), Players (copy), Workspace (copy), SeasonXEnvironment (copy)
        table.insert(p2.angelWingsPlayers, p3.winningPlayer.UserId)

        if Players.LocalPlayer == p3.winningPlayer then
            RuntimeLib.Promise.new(function(p4) -- line: 96
                -- upvalues: p3 (copy), p2 (copy), default (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), SeasonXEnvironment (copy)
                local music = p3.music

                if music ~= "" and music then
                    AudioManager:playAudio(p3.music, {
                        looped = true,
                        fadeInTime = 1,
                        fadeOutTime = 1,
                        category = AudioCategory.COSMETICS
                    })
                end

                if p3.useSeasonXSkybox then
                    KnitClient.Controllers.EnvironmentController:setupEnvironment(SeasonXEnvironment)
                end

                local Character = Players.LocalPlayer.Character

                if Character then
                    local v5 = Character:WaitForChild("Humanoid", 5)

                    if v5 then
                        p2:mountUi(Players.LocalPlayer)
                        p2:bindControls(v5)
                        p2:orientCamera()
                    elseif Players.LocalPlayer.Character == Character and Character:IsDescendantOf(Workspace) then
                        default.Warn("[AngelWingsWinEffectController] Timed out waiting for local Humanoid")
                    end
                end

                return p4()
            end):timeout(5):catch(function(p5) -- line: 125
                -- upvalues: p2 (copy), inspect (copy)
                p2.logger:Error("Failed to setup angel wings win effect on local player with reason: {err}", inspect(p5))
            end)
        end
    end)
end

function self2.onWin(p6, p7) -- line: 131
    -- upvalues: RuntimeLib (copy), default (copy), src2 (copy), inspect (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy), ItemType (copy), default2 (copy), self (copy)
    default2.Client:Get("RequestAngelWingsEffect"):SendToServer(true)

    local v6 = default2.Client:Get("RequestAngelWingsEffectType"):CallServer(p7)

    if v6 ~= nil then
        p6:updateWingType(p7, v6)
    end

    RuntimeLib.Promise.new(function(p8, p9) -- line: 138
        -- upvalues: p6 (copy), p7 (copy), ItemType (copy)
        while true do
            local angelWingsPlayers = p6.angelWingsPlayers
            local UserId = p7.UserId

            if table.find(angelWingsPlayers, UserId) == nil then
                wait(0.3)
                continue
            end

            break
        end

        if not p7.Character then
            return p9("Winning player has no character model")
        end

        local v7 = p7.Character:WaitForChild(ItemType.ANGEL_WINGS, 5)

        if not v7 then
            return p9("Could not find angel wings on player")
        end

        p6.playerWingsAnimator[p7.UserId] = v7.Handle.rig.AnimationController.Animator

        return p8()
    end):andThen(function() -- line: 160
        -- upvalues: p6 (copy), p7 (copy), default (copy), src2 (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy), self (copy)
        p6.flyStateUpdate:Connect(function(p10, p11) -- line: 161
            -- upvalues: p6 (copy)
            return p6:handleEventTransitions(p10, p11)
        end)

        if p7 ~= Players.LocalPlayer then
            return
        end

        local Character = Players.LocalPlayer.Character

        if not Character then
            return nil
        end

        local v8 = Character:WaitForChild("Humanoid", 5)

        if not v8 then
            if Players.LocalPlayer.Character == Character and Character:IsDescendantOf(Workspace) then
                default.Warn("[AngelWingsWinEffectController] Timed out waiting for local Humanoid")
            end

            return nil
        end

        local n1 = 0

        p6.maid:GiveTask(RunService.Heartbeat:Connect(function(p12) -- line: 178
            -- upvalues: v8 (copy), n1 (ref), p6 (copy), p7 (copy), src2 (copy), Players (copy), self (copy)
            if p6.flyState == self.Hover and v8.MoveDirection.Magnitude > 3 then
                p6.flyStateUpdate:Fire(p7, self.Fly)
            end

            if not p6.upHeld or p6.downHeld then
                if p6.upHeld or not p6.downHeld then
                    n1 = -0.3
                    p6.targetVerticalVelocity:setGoal(src2.Spring.new(0, {
                        frequency = 1,
                        dampingRatio = 0.45
                    }))
                else
                    n1 += p12

                    local targetVerticalVelocity = p6.targetVerticalVelocity
                    local new = src2.Instant.new
                    local v10 = n1

                    targetVerticalVelocity:setGoal(new(-math.clamp(v10 * n1 * 10, 0, 50)))
                end
            else
                n1 = -0.3
                p6.targetVerticalVelocity:setGoal(src2.Spring.new(25, {
                    frequency = 1,
                    dampingRatio = 0.45
                }))
            end

            local Character = Players.LocalPlayer.Character

            if not (if Character == nil then Character else Character.PrimaryPart) then
                return nil
            end

            local AssemblyLinearVelocity = Character.PrimaryPart.AssemblyLinearVelocity
            local v12 = Vector3.new(0, p6.targetVerticalVelocity:getValue(), 0)

            Character.PrimaryPart.AssemblyLinearVelocity = AssemblyLinearVelocity * Vector3.new(1, 0, 1) + v12
        end))
        p6.maid:GiveTask(v8.StateChanged:Connect(function(_, p14) -- line: 214
            -- upvalues: p6 (copy), p7 (copy), self (copy)
            if p14 ~= Enum.HumanoidStateType.Freefall and p6.flyState == self.Dive then
                p6.flyStateUpdate:Fire(p7, self.GroundSmash)
            end
        end))
        p6.maid:GiveTask(ClientSyncEvents.MoveMountButtonChange:connect(function(p15) -- line: 219
            -- upvalues: v8 (copy), p6 (copy), InputActionType (copy), MoveMountDirection (copy)
            local direction = p15.direction

            if direction == MoveMountDirection.UP then
                p6:moveUp(p15.inputActionType == InputActionType.PRESS)
            elseif direction == MoveMountDirection.DOWN then
                p6:moveDown(p15.inputActionType == InputActionType.PRESS, v8)
            end
        end))
    end):timeout(8):catch(function(p16) -- line: 233
        -- upvalues: p6 (copy), p7 (copy), inspect (copy), Players (copy)
        p6.logger:Error("Failed to setup angel wings win effect with reason: {reason}", inspect(p16))

        if p7 == Players.LocalPlayer then
            p6.maid:DoCleaning()
        end
    end)
end

function self2.mountUi(p17, p18) -- line: 240
    -- upvalues: default (copy), DeviceUtil (copy), KnitClient2 (copy), src3 (copy), MoveMountUI (copy)
    if DeviceUtil.isMobileControls() then
        KnitClient2.Controllers.MobileUiController:toggleMountMovementControls(true)
        p17.maid:GiveTask(function() -- line: 243
            -- upvalues: KnitClient2 (copy)
            KnitClient2.Controllers.MobileUiController:toggleMountMovementControls(false)
        end)
    else
        local v14 = p18:WaitForChild("PlayerGui", 5)

        if not v14 then
            default.Warn("[AngelWingsWinEffectController] Timed out waiting for PlayerGui for " .. p18.Name)

            return nil
        end

        local v15 = src3.mount(src3.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, { src3.createElement(MoveMountUI) }), v14)

        p17.maid:GiveTask(function() -- line: 257
            -- upvalues: v15 (copy), src3 (copy)
            src3.unmount(v15)
        end)
    end
end

function self2.orientCamera(_) -- line: 262
    -- upvalues: Players (copy), Workspace (copy)
    if Workspace.CurrentCamera then
        Players.LocalPlayer.CameraMaxZoomDistance = 40
        Players.LocalPlayer.CameraMinZoomDistance = 20
    end
end

function self2.bindControls(p20, p21) -- line: 268
    -- upvalues: MountFlightControls (copy)
    local v16 = MountFlightControls.bindUpDownControls()

    p20.maid:GiveTask(v16.bindActionMaid)
    p20.maid:GiveTask(v16.shouldFlyUpRef.Changed:Connect(function(p22) -- line: 271
        -- upvalues: p20 (copy)
        return p20:moveUp(p22)
    end))
    p20.maid:GiveTask(v16.shouldFlyDownRef.Changed:Connect(function(p23) -- line: 274
        -- upvalues: p20 (copy), p21 (copy)
        return p20:moveDown(p23, p21)
    end))
end

function self2.handleEventTransitions(p24, p25, p26) -- line: 278
    -- upvalues: RuntimeLib (copy), AudioCategory (copy), AnimationUtil (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), self (copy)
    local v17 = p24.playerWingsAnimator[p25.UserId]

    assert(v17 ~= nil, "Sent angel wings state update without wings animator")
    p24.flyState = p26
    p24.stateMaid:DoCleaning()

    if p26 == self.Hover then
        local v19 = GameAnimationUtil:playAnimation(v17, AnimationType.ANGEL_WINGS_WINGS_IDLE, {
            looped = true
        })
        local v20 = AnimationUtil:playAnimation(p25, GameAnimationUtil:getAssetId(AnimationType.ANGEL_WINGS_PLAYER_IDLE), {
            looped = true
        })
        local v21 = if v19 == nil then v19 else v19:GetMarkerReachedSignal("flap"):Connect(function() -- line: 296
            -- upvalues: p25 (copy), v17 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
            local v22 = RandomUtil.fromList(GameSound.XUROT_FLAP_WING_1, GameSound.XUROT_FLAP_WING_2)
            local Character = p25.Character

            if Character ~= nil then
                Character = Character:GetPivot().Position
            end

            local t7 = {
                position = Character,
                volumeMultiplier = 0.1,
                rollOffMaxDistance = 10,
                parent = v17.Parent
            }

            t7.category = AudioCategory.COSMETICS
            AudioManager:playAudio(v22, t7)
        end)

        p24.stateMaid:GiveTask(function() -- line: 314
            -- upvalues: v19 (copy), v20 (copy), v21 (copy)
            if v19 ~= nil then
                v19:Destroy()
            end

            if v20 ~= nil then
                v20:Destroy()
            end

            if v21 ~= nil then
                v21:Disconnect()
            end
        end)
    elseif p26 == self.Fly then
        local v23 = GameAnimationUtil:playAnimation(v17, AnimationType.ANGEL_WINGS_FLYING, {
            looped = true
        })
        local v24 = AnimationUtil:playAnimation(p25, GameAnimationUtil:getAssetId(AnimationType.ANGEL_WINGS_PLAYER_FLYING), {
            looped = true
        })
        local v25 = if v23 == nil then v23 else v23:GetMarkerReachedSignal("Flap"):Connect(function() -- line: 339
            -- upvalues: p25 (copy), v17 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
            local v26 = RandomUtil.fromList(GameSound.XUROT_FLAP_WING_1, GameSound.XUROT_FLAP_WING_2)
            local Character = p25.Character

            if Character ~= nil then
                Character = Character:GetPivot().Position
            end

            local t8 = {
                position = Character,
                volumeMultiplier = 0.2,
                rollOffMaxDistance = 10,
                parent = v17.Parent
            }

            t8.category = AudioCategory.COSMETICS
            AudioManager:playAudio(v26, t8)
        end)

        p24.stateMaid:GiveTask(function() -- line: 357
            -- upvalues: v23 (copy), v24 (copy), v25 (copy)
            if v23 ~= nil then
                v23:Destroy()
            end

            if v24 ~= nil then
                v24:Destroy()
            end

            if v25 ~= nil then
                v25:Disconnect()
            end
        end)
    elseif p26 == self.DiveTransition then
        local v27 = GameAnimationUtil:playAnimation(v17, AnimationType.ANGEL_WINGS_DIVE, {
            looped = false
        })
        local v28 = AnimationUtil:playAnimation(p25, GameAnimationUtil:getAssetId(AnimationType.ANGEL_WINGS_PLAYER_DIVE))

        if v27 then
            p24.stateMaid:GiveTask(v27)

            local v29 = RuntimeLib.Promise.delay(v27.Length):andThen(function() -- line: 380
                -- upvalues: p24 (copy), p25 (copy), self (copy)
                p24.flyStateUpdate:Fire(p25, self.Dive)
            end)

            p24.stateMaid:GiveTask(function() -- line: 383
                -- upvalues: v29 (copy)
                return v29:cancel()
            end)
        end

        if v28 then
            p24.stateMaid:GiveTask(v28)
        end
    elseif p26 == self.Dive then
        local v30 = GameAnimationUtil:playAnimation(v17, AnimationType.ANGEL_WINGS_DIVING_IDLE, {
            looped = true
        })
        local v31 = AnimationUtil:playAnimation(p25, GameAnimationUtil:getAssetId(AnimationType.ANGEL_WINGS_PLAYER_DIVING_IDLE), {
            looped = true
        })
        local WIND_TUNNEL_FLYING = GameSound.WIND_TUNNEL_FLYING
        local Character = p25.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        local v32 = AudioManager:playAudio(WIND_TUNNEL_FLYING, {
            position = Character,
            volumeMultiplier = 0.5,
            rollOffMaxDistance = 10,
            parent = v17.Parent
        })

        p24.stateMaid:GiveTask(function() -- line: 412
            -- upvalues: v30 (copy), v31 (copy), v32 (copy)
            if v30 ~= nil then
                v30:Destroy()
            end

            if v31 ~= nil then
                v31:Destroy()
            end

            v32:Destroy()
        end)
    elseif p26 == self.GroundSmash then
        local v33 = GameAnimationUtil:playAnimation(v17, AnimationType.ANGEL_WINGS_GROUND_SMASH, {
            looped = false,
            speed = 2.5
        })
        local v34 = AnimationUtil:playAnimation(p25, GameAnimationUtil:getAssetId(AnimationType.ANGEL_WINGS_PLAYER_GROUND_SMASH), {
            looped = false,
            speed = 2.5
        })
        local v35 = if v34 == nil then v34 else v34:GetMarkerReachedSignal("HitGround"):Connect(function() -- line: 436
            -- upvalues: p25 (copy), v17 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy)
            local Character = p25.Character

            if Character ~= nil then
                Character = Character:GetPivot().Position
            end

            if not Character then
                return nil
            end

            AudioManager:playAudio(GameSound.JUGGERNAUT_GROUND_SMASH, {
                volumeMultiplier = 0.4,
                position = Character,
                parent = v17.Parent,
                category = AudioCategory.COSMETICS
            })

            local n2 = 0
            local v36 = false

            while true do
                if v36 then
                    n2 += 1
                else
                    v36 = true
                end

                if n2 < 9 then
                    KnitClient.Controllers.BlockDebrisController:createDebris(Character, Color3.fromRGB(25, 25, 25), (Vector3.new(0.1, 0.3, 0.1)))
                    continue
                end

                break
            end

            if p25 == Players.LocalPlayer then
                KnitClient.Controllers.ScreenShakeController:shake(Character, p25.Character:GetPivot().LookVector, {
                    magnitude = 5,
                    cycles = 5,
                    duration = 0.4
                })
            end
        end)
        local Promise = RuntimeLib.Promise
        local v37 = if v33 == nil then v33 else v33.Length

        if v37 == nil then
            v37 = 0.3
        end

        local v38 = Promise.delay(v37):andThen(function() -- line: 485
            -- upvalues: p24 (copy), p25 (copy), self (copy)
            p24.flyStateUpdate:Fire(p25, self.Hover)
        end)

        p24.stateMaid:GiveTask(function() -- line: 488
            -- upvalues: v33 (copy), v34 (copy), v35 (copy), v38 (copy)
            v38:cancel()

            if v33 ~= nil then
                v33:Destroy()
            end

            if v34 ~= nil then
                v34:Destroy()
            end

            if v35 ~= nil then
                v35:Disconnect()
            end
        end)
    end
end

function self2.moveDown(p27, p28, p29) -- line: 507
    -- upvalues: RuntimeLib (copy), Players (copy), self (copy)
    p27.downHeld = p28

    if p27.flyState == self.Hover and p28 then
        local diveTransitionPromise = p27.diveTransitionPromise

        if diveTransitionPromise ~= nil then
            diveTransitionPromise:cancel()
        end

        p27.diveTransitionPromise = RuntimeLib.Promise.delay(0.3):andThen(function() -- line: 514
            -- upvalues: p27 (copy), p29 (copy), Players (copy), self (copy)
            if p29:GetState() == Enum.HumanoidStateType.Freefall or p29:GetState() == Enum.HumanoidStateType.FallingDown then
                p27.flyStateUpdate:Fire(Players.LocalPlayer, self.DiveTransition)
            end
        end)
    elseif (p27.flyState == self.Dive or p27.flyState == self.DiveTransition) and not p28 then
        local diveTransitionPromise = p27.diveTransitionPromise

        if diveTransitionPromise ~= nil then
            diveTransitionPromise:cancel()
        end

        p27.flyStateUpdate:Fire(Players.LocalPlayer, self.Hover)
    end
end

function self2.moveUp(p30, p31) -- line: 527
    -- upvalues: Players (copy), self (copy)
    local diveTransitionPromise = p30.diveTransitionPromise

    if diveTransitionPromise ~= nil then
        diveTransitionPromise:cancel()
    end

    if p30.flyState ~= self.Fly or p31 then
        if p30.flyState ~= self.Fly and p31 then
            p30.flyStateUpdate:Fire(Players.LocalPlayer, self.Fly)
        end
    else
        p30.flyStateUpdate:Fire(Players.LocalPlayer, self.Hover)
    end

    p30.upHeld = p31
end

function self2.updateWingType(p32, p33, p34) -- line: 539
    -- upvalues: RuntimeLib (copy), KnitClient2 (copy), inspect (copy), make (copy), ItemType (copy), AngelWingsColors (copy)
    RuntimeLib.Promise.new(function(p35, p36) -- line: 540
        -- upvalues: p32 (copy), p33 (copy), p34 (copy), KnitClient2 (copy), make (copy), ItemType (copy), AngelWingsColors (copy)
        local Character = p33.Character

        if Character ~= nil then
            Character = Character:WaitForChild("Humanoid", 5)
        end

        local Character2 = p33.Character

        if Character2 ~= nil then
            Character2 = Character2.PrimaryPart
        end

        if not (Character2 and Character) then
            return p36("No player humanoid found")
        end

        local Character3 = p33.Character

        if Character3 ~= nil then
            Character3 = Character3:WaitForChild(ItemType.ANGEL_WINGS, 5)
        end

        if not Character3 then
            return p36("Could not find angel wings accessory")
        end

        local v40 = AngelWingsColors[p34]

        for v41, descendant in (Character3:GetDescendants()) do
            local _ = v41 - 1

            if descendant:IsA("BasePart") then
                descendant.Color = v40.neonColor
            elseif descendant:IsA("Decal") then
                descendant.Color3 = v40.wingsDecalColor
            end
        end

        KnitClient2.Controllers.FancyExplosionController:createExplosion({
            radius = 20,
            randomSizeOffset = 0,
            randomPositionOffset = 0,
            inDuration = 0.5,
            outDuration = 1,
            position = Character2.Position,
            model = v40.ExplosionEffect
        })

        local clone = v40.EffectModel:Clone()

        clone:PivotTo(Character2.CFrame)
        clone.Parent = Character2
        make("WeldConstraint", {
            Enabled = true,
            Part0 = clone.EffectPart,
            Part1 = Character2,
            Parent = clone
        })
        p32.maid:GiveTask(clone)

        return p35()
    end):catch(function(p37) -- line: 594
        -- upvalues: p32 (copy), inspect (copy)
        p32.logger:Warn("Failed to update wing type for player with error reason: {err}", inspect(p37))
    end)
end

KnitClient.CreateController(self2.new())

return nil
