-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceUtil, MathExtras, AudioManager = out.AudioCategory, out.DeviceUtil, out.MathExtras, out.AudioManager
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
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local getClosestBlockToWorldPosition = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-util").getClosestBlockToWorldPosition
local CFrameUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cframe", "cframe-util").CFrameUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local MiloWinEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "milo-win-effect-util").MiloWinEffectUtil
local WinEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "win-effect", "win-effect-type").WinEffectType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WinEffect = RuntimeLib.import(script, script.Parent.Parent, "win-effect").WinEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "MiloWinEffectController"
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
    WinEffect.constructor(p1, WinEffectType.DUST_DEVIL)
    p1.Name = "MiloWinEffectController"
    p1.upHeld = false
    p1.downHeld = false
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 63
    -- upvalues: AudioCategory (copy), MathExtras (copy), AudioManager (copy), KnitClient2 (copy), src2 (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), InputActionType (copy), MoveMountDirection (copy), AnimationType (copy), getClosestBlockToWorldPosition (copy), CFrameUtil (copy), EntityUtil (copy), ItemType (copy), MiloWinEffectUtil (copy), default2 (copy), GameSound (copy), WinEffect (copy)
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
    default2.Client:OnEvent("MiloWinEffectSetupComplete", function(p4) -- line: 78
        -- upvalues: p2 (copy), AudioCategory (copy), MathExtras (copy), AudioManager (copy), KnitClient2 (copy), src2 (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), AnimationType (copy), getClosestBlockToWorldPosition (copy), CFrameUtil (copy), EntityUtil (copy), ItemType (copy), MiloWinEffectUtil (copy), GameSound (copy)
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

        if not v6 or not Character.PrimaryPart then
            return nil
        end

        local v7 = getClosestBlockToWorldPosition(Character.PrimaryPart.Position)
        local v9 = p2:createBlock(winningPlayer, if v7 == nil then ItemType.GRASS else v7.Name)

        if not v9 then
            return nil
        end

        if Players.LocalPlayer == winningPlayer then
            p2:mountUi(winningPlayer)
            p2:bindControls()
            p2:orientCamera(Character.PrimaryPart)
        end

        v6:getInstance():SetAttribute("Transparency", 1)
        v6:hideNametag()
        p2:playEffect(winningPlayer)

        local PrimaryPart = Character.PrimaryPart
        local AssemblyMass = PrimaryPart.AssemblyMass

        make("BodyForce", {
            Name = "AntiGrav",
            Force = Vector3.new(0, Workspace.Gravity * AssemblyMass, 0),
            Parent = PrimaryPart
        })

        local v11 = make("Attachment", {
            Parent = Character.PrimaryPart
        })

        make("AngularVelocity", {
            MaxTorque = 5000,
            RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
            Attachment0 = v11,
            Parent = Character.PrimaryPart
        })
        p2.maid:GiveTask(AudioManager:playAudio(GameSound.UFO_ENGINE_LOOP, {
            looped = true,
            playbackSpeedMultiplier = 0.4,
            volumeMultiplier = 1.5,
            parent = v9,
            category = AudioCategory.COSMETICS
        }))

        local Scale = v9:GetScale()
        local connection

        connection = winningPlayer.AttributeChanged:Connect(function(p5) -- line: 159
            -- upvalues: winningPlayer (copy), v9 (copy), Scale (copy), connection (ref), MathExtras (copy), MiloWinEffectUtil (copy)
            if p5 ~= "MiloWinEffect_BlockCount" then
                return nil
            end

            local v13 = math.clamp(winningPlayer:GetAttribute("MiloWinEffect_BlockCount") / MiloWinEffectUtil.BLOCKS_TO_REACH_MAX_SCALE, 0, 1)

            v9:ScaleTo((MathExtras:lerp(Scale, MiloWinEffectUtil.MAX_SCALE, v13)))

            if v13 >= 1 then
                connection:Disconnect()
            end
        end)
        RunService.Heartbeat:Connect(function(p6) -- line: 172
            -- upvalues: winningPlayer (copy), v5 (copy), Character (copy), Humanoid (copy), v9 (copy), p2 (copy), src2 (copy), Players (copy), CFrameUtil (copy), MiloWinEffectUtil (copy)
            local v15 = Character

            if Character ~= nil then
                v15 = Character.PrimaryPart
            end

            if not v15 then
                return nil
            end

            if Players.LocalPlayer == winningPlayer then
                local _CFrame = Character.PrimaryPart.CFrame
                local v16 = CFrame.new(0, 0, -MiloWinEffectUtil.SPEED * p6)

                Character.PrimaryPart.CFrame = _CFrame * v16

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

            CFrameUtil.setPosition(v9, Character.PrimaryPart.Position)
            CFrameUtil.rotateLocalDegrees(v9, (Vector3.new(60 * p6, 40 * p6, 10 * p6)))
        end)
    end)
end

function self.onWin(_, _) -- line: 209
end

function self.mountUi(p9, p10) -- line: 211
    -- upvalues: default (copy), DeviceUtil (copy), KnitClient2 (copy), src3 (copy), MoveMountUI (copy)
    if DeviceUtil.isMobileControls() then
        KnitClient2.Controllers.MobileUiController:toggleMountMovementControls(true)
        p9.maid:GiveTask(function() -- line: 214
            -- upvalues: KnitClient2 (copy)
            KnitClient2.Controllers.MobileUiController:toggleMountMovementControls(false)
        end)
    else
        local v21 = p10:WaitForChild("PlayerGui", 5)

        if not v21 then
            default.Warn("[MiloWinEffectController] Timed out waiting for PlayerGui for " .. p10.Name)

            return nil
        end

        local v22 = src3.mount(src3.createElement("ScreenGui", {
            ResetOnSpawn = false
        }, { src3.createElement(MoveMountUI) }), v21)

        p9.maid:GiveTask(function() -- line: 228
            -- upvalues: v22 (copy), src3 (copy)
            src3.unmount(v22)
        end)
    end
end

function self.orientCamera(_, p12) -- line: 233
    -- upvalues: Players (copy), Workspace (copy)
    if Workspace.CurrentCamera then
        Workspace.CurrentCamera.CameraSubject = p12
        Players.LocalPlayer.CameraMaxZoomDistance = 100
        Players.LocalPlayer.CameraMinZoomDistance = 60
    end
end

function self.bindControls(p13) -- line: 240
    -- upvalues: MountFlightControls (copy)
    local v23 = MountFlightControls.bindUpDownControls()

    p13.maid:GiveTask(v23.bindActionMaid)
    p13.maid:GiveTask(v23.shouldFlyUpRef.Changed:Connect(function(p14) -- line: 243
        -- upvalues: p13 (copy)
        p13.upHeld = p14

        return p13.upHeld
    end))
    p13.maid:GiveTask(v23.shouldFlyDownRef.Changed:Connect(function(p15) -- line: 247
        -- upvalues: p13 (copy)
        p13.downHeld = p15

        return p13.downHeld
    end))
end

function self.createBlock(_, p17, p18) -- line: 252
    -- upvalues: default (copy), scaleModel (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), BLOCK_SIZE (copy), ItemUtil (copy)
    local v24 = ReplicatedStorage:WaitForChild("Items", 10)

    if v24 ~= nil then
        v24 = v24:WaitForChild(p18, 10)
    end

    if not v24 then
        default.Warn("[MiloWinEffectController] Timed out waiting for item \"" .. p18 .. "\"")

        return nil
    end

    local v25 = ItemUtil.cloneItemIntoModel(v24)
    local BasePart = v25:FindFirstChildWhichIsA("BasePart")
    local Character = p17.Character
    local v26 = if Character == nil then Character else Character:FindFirstChildWhichIsA("Humanoid")
    local v27 = if Character == nil then Character else Character.PrimaryPart

    if BasePart and Character and v26 and v27 then
        v25.Parent = Workspace
        v25.Name = "DisguisedPlayerBlock_" .. tostring(p17.UserId)

        local Descendants = v25:GetDescendants()

        local function v28(p19) -- line: 283
            if not p19:IsA("BasePart") then
                return
            end

            p19.CanCollide = false
            p19.CanQuery = false
            p19.CanQuery = false
            p19.Anchored = true
        end

        for v29, v30 in Descendants do
            local _ = v29 - 1

            if v30:IsA("BasePart") then
                v30.CanCollide = false
                v30.CanQuery = false
                v30.CanQuery = false
                v30.Anchored = true
            end
        end

        CollectionService:AddTag(v25, "DontBlockSwordRaycast")
        scaleModel(v25, BLOCK_SIZE / 2.8 * 2)

        local v31 = v27.Size.Y / 2 + v26.HipHeight - BLOCK_SIZE / 2

        v25:PivotTo(v27.CFrame - Vector3.new(0, v31, 0))

        return v25
    end

    v25:Destroy()

    return nil
end

function self.playEffect(_, p21) -- line: 308
    -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), EntityUtil (copy), GameSound (copy), EffectUtil (copy)
    local Character = p21.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if not Character then
        return nil
    end

    local v32 = EntityUtil:getEntity(p21)
    local MIMIC_HIDE = GameSound.MIMIC_HIDE

    if v32 then
        local clone = ReplicatedStorage.Assets.Effects.MimicBlockEffect:Clone()

        clone.Parent = Workspace
        clone.Position = Character
        EffectUtil:playEffects({
            clone
        }, nil, {
            destroyAfterSec = 1
        })
    end

    AudioManager:playAudio(MIMIC_HIDE, {
        volumeMultiplier = 0.25,
        position = Character,
        category = AudioCategory.COSMETICS
    })
end

KnitClient.CreateController(self.new())

return nil
