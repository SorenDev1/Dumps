-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, AudioManager = out.AudioCategory, out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "movement", "event", "move-mount-event")
local InputActionType, MoveMountDirection = v1.InputActionType, v1.MoveMountDirection
local MoveMountUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "movement", "move-mount-ui").MoveMountUI
local MountFlightControls = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "mount", "mount-flight-controls").MountFlightControls
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local CFrameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cframe", "cframe-util").CFrameUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local SnowballWinEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "snowball-win-effect-util").SnowballWinEffectUtil
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WinEffect = RuntimeLib.import(script, script.Parent.Parent, "win-effect").WinEffect
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "SnowballWinEffectController"
    end,
    __index = WinEffect
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 56
    -- upvalues: Maid (copy), WinEffectType (copy), WinEffect (copy)
    WinEffect.constructor(p1, WinEffectType.SNOW_BALL_RIDER)
    p1.Name = "SnowballWinEffectController"
    p1.upHeld = false
    p1.downHeld = false
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 63
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), src2 (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy), AbilityId (copy), CFrameUtil (copy), EntityUtil (copy), SnowballWinEffectUtil (copy), default2 (copy), GameSound (copy), WinEffect (copy)
    WinEffect.KnitStart(p2)
    p2.maid:GiveTask(ClientSyncEvents.MoveMountButtonChange:connect(function(p3) -- line: 65
        -- upvalues: p2 (copy), InputActionType (copy), MoveMountDirection (copy)
        local direction = p3.direction

        if direction == MoveMountDirection.UP then
            p2.upHeld = p3.inputActionType == InputActionType.PRESS
        elseif direction == MoveMountDirection.DOWN then
            p2.downHeld = p3.inputActionType == InputActionType.PRESS
        end
    end))
    default2.Client:OnEvent("SnowballRiderWinEffectSetupComplete", function(p4) -- line: 78
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), KnitClient (copy), src2 (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), CFrameUtil (copy), EntityUtil (copy), SnowballWinEffectUtil (copy), GameSound (copy)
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

        if not v6 or not Character.PrimaryPart then
            return nil
        end

        local v7 = p2:createSnowball(winningPlayer)

        if not v7 then
            return nil
        end

        p2:rideSnowball(Character, v7)
        v6:getInstance():SetAttribute("Transparency", 1)
        v6:hideNametag()
        p2.maid:GiveTask(function() -- line: 111
            -- upvalues: v6 (copy)
            v6:getInstance():SetAttribute("Transparency", 0)
            v6:showNametag()
        end)
        KnitClient.Controllers.FootstepsController:muteFootsteps(winningPlayer)

        if Players.LocalPlayer == winningPlayer then
            p2:mountVehicleUI(winningPlayer)
            p2:bindControls()
            p2:orientCamera(Character.PrimaryPart)
            KnitClient.Controllers.SnowWeatherParticleController:enable(2)
            p2:enableAbility()
        end

        p2:playEffect(winningPlayer)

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
        p2.maid:GiveTask(AudioManager:playAudio(GameSound.SNOWBOARD_AVALANCHE_LOOP, {
            looped = true,
            playbackSpeedMultiplier = 0.4,
            volumeMultiplier = 2,
            parent = v7,
            category = AudioCategory.COSMETICS
        }))

        local Scale = v7:GetScale()
        local connection

        connection = winningPlayer.AttributeChanged:Connect(function(p5) -- line: 156
            -- upvalues: winningPlayer (copy), v7 (copy), Scale (copy), connection (ref), SnowballWinEffectUtil (copy)
            if p5 ~= SnowballWinEffectUtil.BLOCK_COUNT_ATTRIBUTE then
                return nil
            end

            local Attribute = winningPlayer:GetAttribute(SnowballWinEffectUtil.BLOCK_COUNT_ATTRIBUTE)
            local v11 = math.clamp(Attribute / SnowballWinEffectUtil.BLOCKS_TO_REACH_MAX_SCALE, 0, 1)

            v7:ScaleTo((SnowballWinEffectUtil.getScale(Scale, Attribute)))

            if v11 >= 1 then
                connection:Disconnect()
            end
        end)
        RunService.Heartbeat:Connect(function(p6) -- line: 168
            -- upvalues: winningPlayer (copy), v5 (copy), Character (copy), Humanoid (copy), v7 (copy), p2 (copy), src2 (copy), Players (copy), CFrameUtil (copy), SnowballWinEffectUtil (copy)
            local v13 = Character

            if Character ~= nil then
                v13 = Character.PrimaryPart
            end

            if not v13 then
                return nil
            end

            if Players.LocalPlayer == winningPlayer then
                local _CFrame = Character.PrimaryPart.CFrame
                local v14 = CFrame.new(0, 0, -SnowballWinEffectUtil.SPEED * p6)

                Character.PrimaryPart.CFrame = _CFrame * v14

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
            end

            CFrameUtil.setPosition(v7, Character.PrimaryPart.Position)
            CFrameUtil.rotateLocalDegrees(v7, (Vector3.new(60 * p6, 40 * p6, 10 * p6)))
        end)
        ClientSyncEvents.AbilityUsed:connect(function(p7) -- line: 198
            -- upvalues: AudioCategory (copy), AudioManager (copy), AbilityId (copy), GameSound (copy)
            if p7.ability ~= AbilityId.SNOWBAL_RIDER_WIN_EFFECT then
                return nil
            end

            AudioManager:playAudio(GameSound.SNOWBALL_LAUNCHER_POWER_SHOT, {
                volumeMultiplier = 1.2,
                rollOffMinDistance = 150,
                rollOffMaxDistance = 450,
                position = p7.userCharacter:GetPivot().Position,
                category = AudioCategory.COSMETICS
            })
        end)
        ClientSyncEvents.ProjectileHit:connect(function(p8) -- line: 210
            -- upvalues: KnitClient (copy), Workspace (copy), SnowballWinEffectUtil (copy)
            if p8.projectileType ~= SnowballWinEffectUtil.ABILITY_PROJECTILE_TYPE then
                return nil
            end

            KnitClient.Controllers.ScreenShakeController:shake(p8.hitData.hitCFrame.Position, Workspace.CurrentCamera.CFrame.Position - p8.hitData.hitCFrame.Position, {
                magnitude = 1.8,
                duration = 0.4
            })
        end)
    end)
end

function self.onWin(_, _) -- line: 225
end

function self.mountVehicleUI(p11, p12) -- line: 227
    -- upvalues: default (copy), DeviceUtil (copy), KnitClient2 (copy), src3 (copy), MoveMountUI (copy)
    if DeviceUtil.isMobileControls() then
        KnitClient2.Controllers.MobileUiController:toggleMountMovementControls(true)
        p11.maid:GiveTask(function() -- line: 230
            -- upvalues: KnitClient2 (copy)
            KnitClient2.Controllers.MobileUiController:toggleMountMovementControls(false)
        end)
    else
        local v19 = p12:WaitForChild("PlayerGui", 5)

        if not v19 then
            default.Warn("[SnowballWinEffectController] Timed out waiting for PlayerGui for " .. p12.Name)

            return nil
        end

        local v20 = src3.mount(src3.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, { src3.createElement(MoveMountUI) }), v19)

        p11.maid:GiveTask(function() -- line: 244
            -- upvalues: v20 (copy), src3 (copy)
            src3.unmount(v20)
        end)
    end
end

function self.orientCamera(_, p14) -- line: 249
    -- upvalues: Players (copy), Workspace (copy)
    if Workspace.CurrentCamera then
        Workspace.CurrentCamera.CameraSubject = p14
        Players.LocalPlayer.CameraMaxZoomDistance = 100
        Players.LocalPlayer.CameraMinZoomDistance = 60
    end
end

function self.bindControls(p15) -- line: 256
    -- upvalues: MountFlightControls (copy)
    local v21 = MountFlightControls.bindUpDownControls()

    p15.maid:GiveTask(v21.bindActionMaid)
    p15.maid:GiveTask(v21.shouldFlyUpRef.Changed:Connect(function(p16) -- line: 259
        -- upvalues: p15 (copy)
        p15.upHeld = p16

        return p15.upHeld
    end))
    p15.maid:GiveTask(v21.shouldFlyDownRef.Changed:Connect(function(p17) -- line: 263
        -- upvalues: p15 (copy)
        p15.downHeld = p17

        return p15.downHeld
    end))
end

function self.createSnowball(_, p19) -- line: 268
    -- upvalues: scaleModel (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), BLOCK_SIZE (copy), ItemUtil (copy)
    local snowball_rider = ReplicatedStorage.Assets.Effects.snowball_rider
    local v22 = ItemUtil.cloneItemIntoModel(snowball_rider)
    local BasePart = v22:FindFirstChildWhichIsA("BasePart")
    local Character = p19.Character
    local v23 = if Character == nil then Character else Character:FindFirstChildWhichIsA("Humanoid")
    local v24 = if Character == nil then Character else Character.PrimaryPart

    if BasePart and Character and v23 and v24 then
        v22.Parent = Workspace
        v22.Name = "DisguisedPlayerBlock_" .. tostring(p19.UserId)

        local Descendants = v22:GetDescendants()

        local function v25(p20) -- line: 290
            if not p20:IsA("BasePart") then
                return
            end

            p20.CanCollide = false
            p20.CanQuery = false
            p20.CanQuery = false
            p20.Anchored = true
        end

        for v26, v27 in Descendants do
            local _ = v26 - 1

            if v27:IsA("BasePart") then
                v27.CanCollide = false
                v27.CanQuery = false
                v27.CanQuery = false
                v27.Anchored = true
            end
        end

        CollectionService:AddTag(v22, "DontBlockSwordRaycast")
        scaleModel(v22, BLOCK_SIZE / 2.8 * 2)

        local v28 = v24.Size.Y / 2 + v23.HipHeight - BLOCK_SIZE / 2

        v22:PivotTo(v24.CFrame - Vector3.new(0, v28, 0))

        return v22
    end

    v22:Destroy()

    return nil
end

function self.rideSnowball(p21, p22, p23) -- line: 310
    -- upvalues: default (copy), make (copy), AnimationType (copy), GameAnimationUtil (copy)
    p22.Archivable = true

    local clone = p22:Clone()

    clone.Parent = p23
    clone.Name = "Conductor"

    local Descendants = clone:GetDescendants()

    local function v29(p24) -- line: 317
        if not p24:IsA("Part") then
            return
        end

        p24.CanCollide = false
        p24.CanQuery = false
        p24.CanTouch = false
    end

    for v30, v31 in Descendants do
        local _ = v30 - 1

        if v31:IsA("Part") then
            v31.CanCollide = false
            v31.CanQuery = false
            v31.CanTouch = false
        end
    end

    p21.maid:GiveTask(clone)
    clone:PivotTo(p23.Handle.Seat:GetPivot() + Vector3.new(0, 2.5, 0))

    local PrimaryPart = clone.PrimaryPart
    local v32 = make("WeldConstraint", {
        Parent = p23.Handle.Seat,
        Part0 = p23.Handle.Seat,
        Part1 = PrimaryPart
    })

    p21.maid:GiveTask(v32)

    local v33 = clone:WaitForChild("Humanoid", 5)

    if v33 ~= nil then
        v33 = v33:WaitForChild("Animator", 5)
    end

    if not v33 then
        default.Warn("[SnowballWinEffectController] Timed out waiting for cloned character Animator")

        return nil
    end

    local track = v33:LoadAnimation((make("Animation", {
        AnimationId = GameAnimationUtil:getAssetId(AnimationType.R15_SIT)
    })))

    track:Play()
    p21.maid:GiveTask(function() -- line: 356
        -- upvalues: track (copy)
        track:Stop()
        track:Destroy()
    end)
end

function self.playEffect(_, p26) -- line: 361
    -- upvalues: AudioCategory (copy), AudioManager (copy), GameSound (copy)
    local Character = p26.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    AudioManager:playAudio(GameSound.MIMIC_HIDE, {
        volumeMultiplier = 0.25,
        position = Character,
        category = AudioCategory.COSMETICS
    })
end

function self.enableAbility(_) -- line: 380
    -- upvalues: Flamework (copy), AbilityId (copy), images (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.SNOWBAL_RIDER_WIN_EFFECT, {
        abilityType = "MiscPrimary",
        clickToTrigger = true,
        abilityButton = {
            icon = images.items.snowball.snowball_ability_icon
        }
    }):expect()
end

KnitClient.CreateController(self.new())

return nil
