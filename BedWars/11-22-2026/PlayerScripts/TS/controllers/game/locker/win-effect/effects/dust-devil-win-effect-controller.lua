-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, DeviceUtil, AudioManager = out.AnimationUtil, out.DeviceUtil, out.AudioManager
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
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WinEffect = RuntimeLib.import(script, script.Parent.Parent, "win-effect").WinEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 38
        return "DustDevilWinEffectController"
    end,
    __index = WinEffect
})

self.__index = self

function self.new(...) -- line: 44
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 48
    -- upvalues: Maid (copy), WinEffectType (copy), WinEffect (copy)
    WinEffect.constructor(p1, WinEffectType.DUST_DEVIL)
    p1.Name = "DustDevilWinEffectController"
    p1.upHeld = false
    p1.downHeld = false
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 55
    -- upvalues: AnimationUtil (copy), KnitClient2 (copy), src2 (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), default2 (copy), GameSound (copy), WinEffect (copy)
    WinEffect.KnitStart(p2)
    p2.maid:GiveTask(ClientSyncEvents.MoveMountButtonChange:connect(function(p3) -- line: 57
        -- upvalues: p2 (copy), InputActionType (copy), MoveMountDirection (copy)
        local direction = p3.direction

        if direction == MoveMountDirection.UP then
            p2.upHeld = p3.inputActionType == InputActionType.PRESS
        elseif direction == MoveMountDirection.DOWN then
            p2.downHeld = p3.inputActionType == InputActionType.PRESS
        end
    end))
    default2.Client:OnEvent("DustDevilWinEffectSetupComplete", function(p4) -- line: 70
        -- upvalues: p2 (copy), AnimationUtil (copy), KnitClient2 (copy), src2 (copy), make (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
        KnitClient2.Controllers.PreloadController:runPreload({
            sounds = {
                GameSound.DUST_DEVIL_LOOP,
                GameSound.DUST_DEVIL_PICKUP_LOOP
            },
            animations = {
                AnimationType.DUST_DEVIL_PLAYER,
                AnimationType.DUST_DEVIL_SPIN
            }
        })

        local winningPlayer = p4.winningPlayer
        local v5 = src2.SingleMotor.new(0)
        local Character = winningPlayer.Character

        if not (if Character == nil then Character else Character.PrimaryPart) then
            return nil
        end

        local Humanoid = Character:FindFirstChild("Humanoid")

        if not Humanoid then
            return nil
        end

        local v6 = EntityUtil:getEntity(winningPlayer)

        if not v6 then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Misc.DustDevil:Clone()

        if not clone.PrimaryPart then
            return nil
        end

        p2:setUpDustDevil(clone, Character.HumanoidRootPart.CFrame, winningPlayer)

        if Players.LocalPlayer == winningPlayer then
            p2:mountUi(winningPlayer)
            p2:bindControls()
            p2:orientCamera(clone.PrimaryPart)
        end

        Character.Archivable = true

        local clone2 = Character:Clone()

        if clone2 then
            clone2.Parent = Workspace
            clone2.Name = "DustDevilEye"

            local Head = clone2:FindFirstChild("Head")

            if Head ~= nil then
                Head = Head:FindFirstChild("Nametag")
            end

            if Head then
                Head:Destroy()
            end

            local Head2 = clone2:FindFirstChild("Head")

            if Head2 ~= nil then
                Head2 = Head2:FindFirstChild("StatusEffectTagGui")
            end

            if Head2 then
                Head2:Destroy()
            end

            AnimationUtil:playAnimation(clone2, GameAnimationUtil:getAssetId(AnimationType.DUST_DEVIL_PLAYER), {
                looped = true
            })
        end

        v6:getInstance():SetAttribute("Transparency", 1)
        v6:hideNametag()

        local PrimaryPart = Character.PrimaryPart
        local AssemblyMass = PrimaryPart.AssemblyMass

        make("BodyForce", {
            Name = "AntiGrav",
            Force = Vector3.new(0, Workspace.Gravity * AssemblyMass, 0),
            Parent = PrimaryPart
        })

        local v8 = make("Attachment", {
            Parent = Character.PrimaryPart
        })

        make("AngularVelocity", {
            MaxTorque = 5000,
            RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
            Attachment0 = v8,
            Parent = Character.PrimaryPart
        })

        local v9 = Workspace:GetServerTimeNow()
        local _CFrame = Character.PrimaryPart.CFrame
        local _CFrame2 = clone.PrimaryPart.CFrame

        RunService.Heartbeat:Connect(function(p5) -- line: 157
            -- upvalues: winningPlayer (copy), v5 (copy), Character (copy), Humanoid (copy), clone (copy), clone2 (copy), v9 (ref), _CFrame (ref), _CFrame2 (ref), p2 (copy), src2 (copy), Players (copy), Workspace (copy)
            local v10 = Character

            if Character ~= nil then
                v10 = Character.PrimaryPart
            end

            if not v10 then
                return nil
            end

            local ServerTimeNow = Workspace:GetServerTimeNow()

            clone:PivotTo(Character.PrimaryPart.CFrame)

            if v9 + 0.6 <= ServerTimeNow then
                v9 = ServerTimeNow
                _CFrame = Character.PrimaryPart.CFrame

                if not clone.PrimaryPart then
                    return nil
                end

                _CFrame2 = clone.PrimaryPart.CFrame
            end

            local v11 = clone2

            if clone2 ~= nil then
                v11 = clone2.PrimaryPart
            end

            if v11 then
                clone2:PivotTo(clone:GetPivot() + Vector3.new(0, 10, 0))

                local Orientation = clone2.PrimaryPart.Orientation

                clone2.PrimaryPart.Orientation = Orientation + Vector3.new(0, 15, 0)
            end

            if Players.LocalPlayer ~= winningPlayer then
                return
            end

            local _CFrame3 = Character.PrimaryPart.CFrame
            local v12 = CFrame.new(0, 0, -35 * p5)

            Character.PrimaryPart.CFrame = _CFrame3 * v12

            if not p2.upHeld or p2.downHeld then
                if not p2.downHeld or p2.upHeld then
                    v5:setGoal(src2.Spring.new(0, {
                        frequency = 1
                    }))
                else
                    v5:setGoal(src2.Spring.new(-10))
                end
            else
                v5:setGoal(src2.Spring.new(10))
            end

            Character.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, v5:getValue(), 0)
            Humanoid:Move((Vector3.new(0, 0, 0)))
        end)
    end)
end

function self.onWin(_, _) -- line: 208
end

function self.setUpDustDevil(_, p9, p10, p11) -- line: 210
    -- upvalues: AnimationUtil (copy), AudioManager (copy), make (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), default2 (copy), GameSound (copy)
    if not p9.PrimaryPart then
        return nil
    end

    p9.Parent = Workspace
    p9:PivotTo(p10)

    local Descendants = p9:GetDescendants()

    local function v14(p12) -- line: 217
        if p12:IsA("BasePart") then
            p12.CanCollide = false
            p12.CanTouch = false
        end
    end

    for v15, v16 in Descendants do
        local _ = v15 - 1

        if v16:IsA("BasePart") then
            v16.CanCollide = false
            v16.CanTouch = false
        end
    end

    make("VectorForce", {
        Name = "DevilAntiGrav",
        Force = Vector3.new(0, 10 * p9.PrimaryPart.AssemblyMass, 0),
        Parent = p9
    })
    AudioManager:playAudio(GameSound.DUST_DEVIL_LOOP, {
        volumeMultiplier = 0.5,
        rollOffMaxDistance = 240,
        rollOffMinDistance = 50,
        looped = true,
        parent = p9.PrimaryPart
    })

    local v18 = AudioManager:playAudioPlayer(GameSound.DUST_DEVIL_PICKUP_LOOP, {
        volumeMultiplier = 0.8,
        rollOffMaxDistance = 240,
        rollOffMinDistance = 50,
        looped = true,
        parent = p9.PrimaryPart
    })

    v18.Volume = 0
    RunService.Heartbeat:Connect(function(p13) -- line: 249
        -- upvalues: v18 (copy)
        v18.Volume = math.max(0, v18.Volume - p13 * 2)
    end)
    default2.Client:OnEvent("WhirlwindEffect", function(p14) -- line: 252
        -- upvalues: p11 (copy), v18 (copy)
        if p14.id ~= "DustDevilWinEffect_" .. tostring(p11.UserId) then
            return nil
        end

        v18.Volume = 2
    end)

    local AnimationController = p9:FindFirstChild("AnimationController")

    if AnimationController ~= nil then
        AnimationController = AnimationController:FindFirstChild("Animator")
    end

    if AnimationController then
        AnimationUtil:playAnimation(AnimationController, GameAnimationUtil:getAssetId(AnimationType.DUST_DEVIL_SPIN), {
            looped = true
        })
    end
end

function self.mountUi(p15, p16) -- line: 269
    -- upvalues: default (copy), DeviceUtil (copy), KnitClient2 (copy), src3 (copy), MoveMountUI (copy)
    if DeviceUtil.isMobileControls() then
        KnitClient2.Controllers.MobileUiController:toggleMountMovementControls(true)
        p15.maid:GiveTask(function() -- line: 272
            -- upvalues: KnitClient2 (copy)
            KnitClient2.Controllers.MobileUiController:toggleMountMovementControls(false)
        end)
    else
        local v20 = p16:WaitForChild("PlayerGui", 5)

        if not v20 then
            default.Warn("[DustDevilWinEffectController] Timed out waiting for PlayerGui for " .. p16.Name)

            return nil
        end

        local v21 = src3.mount(src3.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, { src3.createElement(MoveMountUI) }), v20)

        p15.maid:GiveTask(function() -- line: 286
            -- upvalues: v21 (copy), src3 (copy)
            src3.unmount(v21)
        end)
    end
end

function self.orientCamera(_, p18) -- line: 291
    -- upvalues: Players (copy), Workspace (copy)
    if Workspace.CurrentCamera then
        Workspace.CurrentCamera.CameraSubject = p18
        Players.LocalPlayer.CameraMaxZoomDistance = 100
        Players.LocalPlayer.CameraMinZoomDistance = 60
    end
end

function self.bindControls(p19) -- line: 298
    -- upvalues: MountFlightControls (copy)
    local v22 = MountFlightControls.bindUpDownControls()

    p19.maid:GiveTask(v22.bindActionMaid)
    p19.maid:GiveTask(v22.shouldFlyUpRef.Changed:Connect(function(p20) -- line: 301
        -- upvalues: p19 (copy)
        p19.upHeld = p20

        return p19.upHeld
    end))
    p19.maid:GiveTask(v22.shouldFlyDownRef.Changed:Connect(function(p21) -- line: 305
        -- upvalues: p19 (copy)
        p19.downHeld = p21

        return p19.downHeld
    end))
end

KnitClient.CreateController(self.new())

return nil
