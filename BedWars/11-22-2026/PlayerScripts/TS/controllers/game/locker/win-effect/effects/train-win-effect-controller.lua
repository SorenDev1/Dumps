-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, AnimationUtil, DeviceUtil = out.AudioManager, out.AnimationUtil, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "movement", "event", "move-mount-event")
local InputActionType, MoveMountDirection = v1.InputActionType, v1.MoveMountDirection
local MoveMountUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "movement", "move-mount-ui").MoveMountUI
local MountFlightControls = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "mount", "mount-flight-controls").MountFlightControls
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local WinEffect = RuntimeLib.import(script, script.Parent.Parent, "win-effect").WinEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 43
        return "TrainWinEffectController"
    end,
    __index = WinEffect
})

self.__index = self

function self.new(...) -- line: 49
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 53
    -- upvalues: Maid (copy), WinEffectType (copy), WinEffect (copy)
    WinEffect.constructor(p1, WinEffectType.TRAIN)
    p1.Name = "TrainWinEffectController"
    p1.upHeld = false
    p1.downHeld = false
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 60
    -- upvalues: AudioManager (copy), src2 (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy), AbilityId (copy), AnimationType (copy), EntityUtil (copy), default2 (copy), GameSound (copy), WinEffect (copy)
    WinEffect.KnitStart(p2)
    ClientSyncEvents.AbilityUsed:connect(function(p3) -- line: 62
        -- upvalues: AudioManager (copy), AbilityId (copy), GameSound (copy)
        if p3:isCancelled() or p3.ability ~= AbilityId.TRAIN_WHISTLE then
            return nil
        end

        local v4 = AudioManager:createAudioPlayer(GameSound.TRAIN_WHISTLE, {
            name = "WhistleSound",
            volume = 1,
            rollOffMaxDistance = 150,
            rollOffMinDistance = 25,
            play = true,
            parent = p3.userCharacter.PrimaryPart
        })

        v4.Ended:Connect(function() -- line: 77
            -- upvalues: v4 (copy)
            return v4:Destroy()
        end)
    end)
    p2.maid:GiveTask(ClientSyncEvents.MoveMountButtonChange:connect(function(p4) -- line: 81
        -- upvalues: p2 (copy), InputActionType (copy), MoveMountDirection (copy)
        local direction = p4.direction

        if direction == MoveMountDirection.UP then
            p2.upHeld = p4.inputActionType == InputActionType.PRESS
        elseif direction == MoveMountDirection.DOWN then
            p2.downHeld = p4.inputActionType == InputActionType.PRESS
        end
    end))
    default2.Client:OnEvent("TrainWinEffectSetupComplete", function(p5) -- line: 94
        -- upvalues: p2 (copy), AudioManager (copy), src2 (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AnimationType (copy), EntityUtil (copy), GameSound (copy)
        local winningPlayer = p5.winningPlayer

        if winningPlayer == Players.LocalPlayer then
            ClientSyncEvents.CanUseLocalAbility:connect(function(p6) -- line: 97
                -- upvalues: AbilityId (copy)
                if not p6:isCancelled() then
                    if p6.ability == AbilityId.TRAIN_WHISTLE then
                        return
                    end

                    p6:setCancelled(true)
                end

                return nil
            end)
        end

        local v6 = src2.SingleMotor.new(0)
        local Character = winningPlayer.Character

        if not (if Character == nil then Character else Character.PrimaryPart) then
            return nil
        end

        local Humanoid = Character:FindFirstChild("Humanoid")

        if not Humanoid then
            return nil
        end

        local v7 = EntityUtil:getEntity(winningPlayer)

        if not v7 then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Misc.TrainEngine:Clone()

        if not clone.PrimaryPart then
            return nil
        end

        p2:setUpTrainCabin(clone, Character.HumanoidRootPart.CFrame, {
            type = AnimationType.TRAIN_ENGINE_LOOP,
            animator = clone.AnimationController.Animator
        })

        local clone2 = ReplicatedStorage.Assets.Misc.TrainCoalCabin:Clone()

        if not clone2.PrimaryPart then
            return nil
        end

        p2:setUpTrainCabin(clone2, Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 20), {
            type = AnimationType.TRAIN_COAL_CABIN_LOOP,
            animator = clone2.AnimationController.Animator
        })

        local clone3 = ReplicatedStorage.Assets.Misc.TrainPassengerCabin:Clone()

        if not clone3.PrimaryPart then
            return nil
        end

        p2:setUpTrainCabin(clone3, Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 40), {
            type = AnimationType.TRAIN_PASSANGER_CABIN_LOOP,
            animator = clone3.AnimationController.Animator
        })

        local clone4 = ReplicatedStorage.Assets.Misc.TrainPassengerCabin:Clone()

        if not clone4.PrimaryPart then
            return nil
        end

        p2:setUpTrainCabin(clone4, Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 60), {
            type = AnimationType.TRAIN_PASSANGER_CABIN_LOOP,
            animator = clone4.AnimationController.Animator
        })
        AudioManager:createAudioPlayer(GameSound.TRAIN_MOVEMENT_LOOP, {
            name = "ChuggaSound",
            looping = true,
            volume = 0.2,
            rollOffMaxDistance = 150,
            rollOffMinDistance = 25,
            play = true,
            parent = Character.PrimaryPart
        })

        if Players.LocalPlayer == winningPlayer then
            p2:mountTrainUi(winningPlayer)
            p2:bindTrainControls()
            p2:orientCamera(clone.PrimaryPart)
            p2:setUpWhistleAbility()
        end

        local clone5 = Character:Clone()

        if clone5 then
            clone5.Parent = Workspace
            clone5.Name = "Conductor"
        end

        v7:getInstance():SetAttribute("Transparency", 1)
        v7:hideNametag()

        local PrimaryPart = Character.PrimaryPart
        local AssemblyMass = PrimaryPart.AssemblyMass

        make("BodyForce", {
            Name = "AntiGrav",
            Force = Vector3.new(0, Workspace.Gravity * AssemblyMass, 0),
            Parent = PrimaryPart
        })

        local v9 = make("Attachment", {
            Parent = Character.PrimaryPart
        })

        make("AngularVelocity", {
            MaxTorque = 5000,
            RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
            Attachment0 = v9,
            Parent = Character.PrimaryPart
        })

        local v10 = Workspace:GetServerTimeNow()
        local _CFrame = Character.PrimaryPart.CFrame
        local _CFrame2 = clone.PrimaryPart.CFrame
        local _CFrame3 = clone2.PrimaryPart.CFrame
        local _CFrame4 = clone3.PrimaryPart.CFrame
        local _CFrame5 = clone4.PrimaryPart.CFrame

        RunService.Heartbeat:Connect(function(p7) -- line: 251
            -- upvalues: winningPlayer (copy), v6 (copy), Character (copy), Humanoid (copy), clone (copy), clone2 (copy), clone3 (copy), clone4 (copy), clone5 (copy), v10 (ref), _CFrame (ref), _CFrame2 (ref), _CFrame3 (ref), _CFrame4 (ref), _CFrame5 (ref), p2 (copy), src2 (copy), Players (copy), Workspace (copy)
            local v11 = Character

            if Character ~= nil then
                v11 = Character.PrimaryPart
            end

            if not v11 then
                return nil
            end

            local ServerTimeNow = Workspace:GetServerTimeNow()
            local v12 = (ServerTimeNow - v10) / 0.6

            clone:PivotTo(Character.PrimaryPart.CFrame)

            if _CFrame2 and _CFrame3 then
                clone2:PivotTo(_CFrame3:Lerp(_CFrame2 + Vector3.new(0, -0.5, 0), v12))
            end

            if _CFrame3 and _CFrame4 then
                clone3:PivotTo(_CFrame4:Lerp(_CFrame3 + Vector3.new(0, -1, 0), v12))
            end

            if _CFrame4 and _CFrame5 then
                clone4:PivotTo(_CFrame5:Lerp(_CFrame4, v12))
            end

            if v10 + 0.6 <= ServerTimeNow then
                v10 = ServerTimeNow
                _CFrame = Character.PrimaryPart.CFrame

                if not clone.PrimaryPart or not clone2.PrimaryPart or not clone3.PrimaryPart or not clone4.PrimaryPart then
                    return nil
                end

                _CFrame2 = clone.PrimaryPart.CFrame
                _CFrame3 = clone2.PrimaryPart.CFrame
                _CFrame4 = clone3.PrimaryPart.CFrame
                _CFrame5 = clone4.PrimaryPart.CFrame
            end

            local v13 = clone5

            if clone5 ~= nil then
                v13 = clone5.PrimaryPart
            end

            if v13 then
                local CharacterPosition = clone:FindFirstChild("CharacterPosition")
                local v14 = clone5:GetExtentsSize().Y / 2
                local CFrame = CharacterPosition.CFrame
                local v16 = Vector3.new(0, v14 - 0.3, 0)

                clone5.PrimaryPart.CFrame = CFrame + v16
            end

            if Players.LocalPlayer ~= winningPlayer then
                return
            end

            local _CFrame6 = Character.PrimaryPart.CFrame
            local v17 = CFrame.new(0, 0, -35 * p7)

            Character.PrimaryPart.CFrame = _CFrame6 * v17

            if not p2.upHeld or p2.downHeld then
                if not p2.downHeld or p2.upHeld then
                    v6:setGoal(src2.Spring.new(0, {
                        frequency = 1
                    }))
                else
                    v6:setGoal(src2.Spring.new(-10))
                end
            else
                v6:setGoal(src2.Spring.new(10))
            end

            Character.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, v6:getValue(), 0)
            Humanoid:Move((Vector3.new(0, 0, 0)))
        end)
    end)
end

function self.onWin(_, _) -- line: 336
end

function self.seatPassenger(_, p11, p12, p13) -- line: 338
    -- upvalues: Workspace (copy), WeldUtil (copy)
    p11.Parent = Workspace

    if not p12 then
        return
    end

    p11:PivotTo(p12.CFrame + p13)

    local Descendants = p11:GetDescendants()

    local function v19(p14) -- line: 346
        return p14:IsA("BasePart")
    end

    local t5 = {}
    local n1 = 0

    for v20, v21 in Descendants do
        local _ = v20 - 1

        if v21:IsA("BasePart") == true then
            n1 += 1
            t5[n1] = v21
        end
    end

    for _, v22 in t5 do
        v22.CanCollide = false
        v22.CanTouch = false
        WeldUtil:weldParts(p12, v22)
    end
end

function self.setUpWhistleAbility(_) -- line: 367
    -- upvalues: Flamework (copy), AbilityId (copy), BedwarsImageId (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.TRAIN_WHISTLE, {
        abilityType = "MiscPrimary",
        abilityButton = {
            icon = BedwarsImageId.TRAIN_WHISTLE
        }
    })
end

function self.setUpTrainCabin(_, p17, p18, p19) -- line: 375
    -- upvalues: AnimationUtil (copy), make (copy), Workspace (copy), GameAnimationUtil (copy)
    if not p17.PrimaryPart then
        return nil
    end

    p17.Parent = Workspace
    p17.PrimaryPart.CFrame = p18

    local Descendants = p17:GetDescendants()

    local function v23(p20) -- line: 382
        if p20:IsA("BasePart") then
            p20.CanCollide = false
            p20.CanTouch = false
        end
    end

    for v24, v25 in Descendants do
        local _ = v24 - 1

        if v25:IsA("BasePart") then
            v25.CanCollide = false
            v25.CanTouch = false
        end
    end

    make("VectorForce", {
        Name = "CabinAntiGrav",
        Force = Vector3.new(0, 10 * p17.PrimaryPart.AssemblyMass, 0),
        Parent = p17
    })

    if p19 then
        AnimationUtil:playAnimation(p19.animator, GameAnimationUtil:getAssetId(p19.type), {
            looped = true
        })
    end
end

function self.mountTrainUi(p21, p22) -- line: 403
    -- upvalues: default (copy), DeviceUtil (copy), KnitClient2 (copy), src3 (copy), MoveMountUI (copy)
    if DeviceUtil.isMobileControls() then
        KnitClient2.Controllers.MobileUiController:toggleMountMovementControls(true)
        p21.maid:GiveTask(function() -- line: 406
            -- upvalues: KnitClient2 (copy)
            KnitClient2.Controllers.MobileUiController:toggleMountMovementControls(false)
        end)
    else
        local v27 = p22:WaitForChild("PlayerGui", 5)

        if not v27 then
            default.Warn("[TrainWinEffectController] Timed out waiting for PlayerGui for " .. p22.Name)

            return nil
        end

        local v28 = src3.mount(src3.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, { src3.createElement(MoveMountUI) }), v27)

        p21.maid:GiveTask(function() -- line: 420
            -- upvalues: v28 (copy), src3 (copy)
            src3.unmount(v28)
        end)
    end
end

function self.orientCamera(_, p24) -- line: 425
    -- upvalues: Players (copy), Workspace (copy)
    if Workspace.CurrentCamera then
        Workspace.CurrentCamera.CameraSubject = p24
        Players.LocalPlayer.CameraMaxZoomDistance = 100
        Players.LocalPlayer.CameraMinZoomDistance = 60
    end
end

function self.bindTrainControls(p25) -- line: 432
    -- upvalues: MountFlightControls (copy)
    local v29 = MountFlightControls.bindUpDownControls()

    p25.maid:GiveTask(v29.bindActionMaid)
    p25.maid:GiveTask(v29.shouldFlyUpRef.Changed:Connect(function(p26) -- line: 435
        -- upvalues: p25 (copy)
        p25.upHeld = p26

        return p25.upHeld
    end))
    p25.maid:GiveTask(v29.shouldFlyDownRef.Changed:Connect(function(p27) -- line: 439
        -- upvalues: p25 (copy)
        p25.downHeld = p27

        return p25.downHeld
    end))
end

KnitClient.CreateController(self.new())

return nil
