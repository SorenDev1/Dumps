-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager, ConstantManager, GamepadAction = out.AudioCategory, out.AudioManager, out.ConstantManager, out.GamepadAction
local RandomUtil, WatchCollectionTag = out.RandomUtil, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "flipper", "src")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, RunService, TweenService = services.CollectionService, services.Players, services.RunService, services.TweenService
local UserInputService, Workspace = services.UserInputService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BallistaCrosshairWrapper = RuntimeLib.import(script, script.Parent, "ballista-crosshair").BallistaCrosshairWrapper
local BallistaUI = RuntimeLib.import(script, script.Parent, "ballista-ui").BallistaUI
local v1 = ConstantManager.registerConstants(script, {
    Sensitivity = 0.004,
    ControllerDeltaMultiplier = 5,
    AngleLowerLimitY = 0.8,
    AngleUpperLimitY = 0.8,
    DampingRatio = 0.75,
    Frequency = 4,
    AimSendRate = 0.2
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 48
        return "BallistaController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 54
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 58
    -- upvalues: src2 (copy), Maid (copy), KnitController (copy), default2 (copy)
    KnitController.constructor(p1)
    p1.Name = "BallistaController"
    p1.aimingMaid = Maid.new()
    p1.ballistaPromptMap = {}
    p1.ballistaDriverMap = {}
    p1.angleX = 0
    p1.angleY = 0
    p1.ballistaMaidMap = {}
    p1.angleMotor = src2.GroupMotor.new({
        x = 0,
        y = 0
    })
    p1.mouseDown = false
    p1.fireBallista = default2.Client:Get("FireBallista")
    p1.nextAllowedShot = -1
    p1.lastBallistaHeadUpdate = 0
end

function self.KnitStart(p2) -- line: 76
    -- upvalues: RuntimeLib (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), RandomUtil (copy), WatchCollectionTag (copy), KnitClient (copy), KnitClient2 (copy), src2 (copy), Maid (copy), CollectionService (copy), Players (copy), RunService (copy), TweenService (copy), UserInputService (copy), Workspace (copy), KnitController (copy), ClientStore (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy), default2 (copy), GameSound (copy), v1 (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag("Ballista", function(p3) -- line: 78
        -- upvalues: p2 (copy), KnitClient2 (copy), Maid (copy), Players (copy), ClientStore (copy), default2 (copy)
        local v4 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "AimPrompt",
            HoldDuration = 0.2,
            RequiresLineOfSight = false,
            MaxActivationDistance = 8,
            ActionText = "Aim Ballista",
            ClickablePrompt = false,
            Parent = p3
        })

        p2.ballistaPromptMap[p3] = v4
        v4.Triggered:Connect(function(p4) -- line: 91
            -- upvalues: p3 (copy), v4 (copy), p2 (copy), Players (copy), ClientStore (copy), default2 (copy)
            if p2.ballistaDriverMap[p4] then
                return false
            end

            p2.ballistaDriverMap[p4] = p3
            v4.Enabled = false

            if p4 ~= Players.LocalPlayer then
                return
            end

            ClientStore:dispatch({
                type = "UnequipItemInHand",
                equip = false
            })
            default2.Client:Get("AimBallista"):SendToServer({
                ballista = p3
            })
            p2:watchPlayerDistance(p4, p3)
            p2:startAiming(p3)
        end)

        local v5 = p2.ballistaMaidMap[p3] or Maid.new()

        p2.ballistaMaidMap[p3] = v5
        v5:GiveTask(v4)
        p2:updateAngleOfTurret(p3)
        v5:GiveTask(p3:GetAttributeChangedSignal("AngleX"):Connect(function() -- line: 127
            -- upvalues: p3 (copy), p2 (copy)
            p2:updateAngleOfTurret(p3)
        end))
        v5:GiveTask(p3:GetAttributeChangedSignal("AngleY"):Connect(function() -- line: 130
            -- upvalues: p3 (copy), p2 (copy)
            p2:updateAngleOfTurret(p3)
        end))
    end)
    CollectionService:GetInstanceRemovedSignal("Ballista"):Connect(function(p5) -- line: 134
        -- upvalues: p2 (copy), Players (copy)
        local v6 = p2.ballistaMaidMap[p5]

        if v6 ~= nil then
            v6:DoCleaning()
        end

        if p5 == p2.ballista then
            p2.ballista = nil
            p2:exitBallista(Players.LocalPlayer, p5)
            p2.aimingMaid:DoCleaning()
        end

        local v7 = p2.ballistaPromptMap[p5]

        if v7 ~= nil then
            v7:Destroy()
        end
    end)

    local MouseBehavior

    RunService.RenderStepped:Connect(function() -- line: 157
        -- upvalues: p2 (copy), MouseBehavior (ref), src2 (copy), UserInputService (copy), Workspace (copy), v1 (copy)
        if p2.ballista == nil then
            if MouseBehavior then
                UserInputService.MouseBehavior = MouseBehavior
                MouseBehavior = nil
            end

            return nil
        end

        if not UserInputService.TouchEnabled then
            if UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
                MouseBehavior = UserInputService.MouseBehavior
            end

            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        end

        local v8 = if p2.thumbstickPosition then Vector2.new(p2.thumbstickPosition.X, -p2.thumbstickPosition.Y) * v1.ControllerDeltaMultiplier else UserInputService:GetMouseDelta()

        p2.angleX -= v8.X * v1.Sensitivity
        p2.angleY = math.clamp(p2.angleY - v8.Y * v1.Sensitivity, -v1.AngleLowerLimitY, v1.AngleUpperLimitY)
        p2.angleMotor:setGoal({
            x = src2.Spring.new(p2.angleX, {
                dampingRatio = v1.DampingRatio,
                frequency = v1.Frequency
            }),
            y = src2.Spring.new(p2.angleY, {
                dampingRatio = v1.DampingRatio,
                frequency = v1.Frequency
            })
        })
        Workspace.CurrentCamera.CFrame = p2.ballista.Head.CameraOrigin.WorldCFrame
    end)
    RunService.Heartbeat:Connect(function() -- line: 195
        -- upvalues: p2 (copy), Players (copy), Workspace (copy)
        if Workspace:GetServerTimeNow() - p2.lastBallistaHeadUpdate > 0.2 then
            p2.lastBallistaHeadUpdate = Workspace:GetServerTimeNow()

            for v11, v12 in p2.ballistaDriverMap do
                if v11 ~= Players.LocalPlayer then
                    p2:updateAngleOfTurret(v12)
                end
            end
        end

        if p2.ballista == nil then
            return nil
        end

        if p2.mouseDown == true then
            p2:fire()
        end
    end)
    p2.angleMotor:onStep(function(p6) -- line: 217
        -- upvalues: p2 (copy)
        if not p2.ballista then
            return nil
        end

        local v13 = CFrame.new(p2.ballista.Rotate.Position)
        local v14 = CFrame.Angles(0, p6.x, 0)
        local v15 = CFrame.Angles(p6.y, 0, 0)

        p2.ballista.Rotate.CFrame = v13 * v14 * v15
    end)
    default2.Client:Get("BallistaFired"):Connect(function(p7) -- line: 226
        -- upvalues: p2 (copy), Flamework (copy), AudioCategory (copy), AudioManager (copy), RandomUtil (copy), Players (copy), TweenService (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy), GameSound (copy)
        local block = getItemMeta(ItemType.BALLISTA).block

        if block ~= nil then
            block = block.projectileSource
        end

        if not block then
            return nil
        end

        if block.launchSound then
            AudioManager:playAudio(RandomUtil.fromList(unpack(block.launchSound)), {
                position = p7.ballista.Position,
                category = AudioCategory.GAMEPLAY
            })
        end

        if p7.player == Players.LocalPlayer then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.BALLISTA, block.fireDelaySec - 0.05, {
                cooldownBar = {
                    color = Color3.new(0.92, 0.22, 0.18)
                }
            })
        end

        local ballista = p7.ballista

        p2:hideArrow(ballista)

        local Size, RopePosition = ballista.Rope.Size, ballista.Rope.Position

        TweenService:Create(ballista.Rope, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), {
            Size = ballista.Rope.Size * Vector3.new(1, 1, 0),
            Position = ballista.Rope.Position + Vector3.new(0, 0, -(Size.Z / 2))
        }):Play()

        local v18 = task.delay(1, function() -- line: 267
            -- upvalues: p7 (copy), ballista (copy), Size (copy), RopePosition (copy), p2 (copy), AudioManager (copy), TweenService (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.BALLISTA_RELOAD, {
                position = ballista.Position
            })
            TweenService:Create(ballista.Rope, TweenInfo.new(0.5), {
                Size = Size,
                Position = RopePosition
            }):Play()

            local v19 = task.delay(0.5, function() -- line: 276
                -- upvalues: p7 (copy), ballista (copy), p2 (copy)
                if not ballista or not p7.player then
                    return nil
                end

                if p7.hasAmmo then
                    p2:showArrow(ballista)
                end
            end)

            ballista.Destroying:Once(function() -- line: 288
                -- upvalues: v19 (copy)
                task.cancel(v19)
            end)
        end)

        ballista.Destroying:Once(function() -- line: 292
            -- upvalues: v18 (copy)
            task.cancel(v18)
        end)
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p8) -- line: 296
        -- upvalues: p2 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p8.entityInstance)

        if not PlayerFromCharacter then
            return nil
        end

        local v20 = p2.ballistaDriverMap[PlayerFromCharacter]
        local v21 = if v20 then p2.ballistaPromptMap[v20] else nil

        p2.ballistaDriverMap[PlayerFromCharacter] = nil

        if v21 then
            v21.Enabled = true
        end

        if PlayerFromCharacter == Players.LocalPlayer then
            p2.aimingMaid:DoCleaning()
        end
    end)
    default2.Client:Get("BallistaEntered"):Connect(function(p9) -- line: 311
        -- upvalues: p2 (copy)
        local v22 = p2.ballistaPromptMap[p9.ballista]

        if v22 then
            v22.Enabled = false
        end

        p2.ballistaDriverMap[p9.player] = p9.ballista

        if p9.hasAmmo then
            p2:showArrow(p9.ballista)
        end
    end)
    default2.Client:Get("BallistaExited"):Connect(function(p10) -- line: 326
        -- upvalues: p2 (copy), RuntimeLib (copy), Players (copy)
        local v23 = p2.ballistaPromptMap[p10.ballista]

        if v23 then
            v23.Enabled = true
        end

        p2.ballistaDriverMap[p10.player] = nil

        if p10.player == Players.LocalPlayer then
            p2.aimingMaid:DoCleaning()
        end

        RuntimeLib.try(function() -- line: 339
            -- upvalues: p10 (copy), p2 (copy)
            p2:hideArrow(p10.ballista)
        end, function(_) -- line: 341
        end)
    end)
end

function self.exitBallista(_, _, p14) -- line: 344
    -- upvalues: default2 (copy)
    default2.Client:Get("RequestExitBallista"):CallServer({
        ballista = p14
    })
end

function self.mountBallistaUI(p15, p16) -- line: 349
    -- upvalues: Flamework (copy), GamepadAction (copy), default (copy), src3 (copy), Players (copy), BallistaCrosshairWrapper (copy), BallistaUI (copy)
    local v24 = Players.LocalPlayer:WaitForChild("PlayerGui", 5)

    if not v24 then
        default.Warn("BallistaController: \"PlayerGui\" did not appear under " .. Players.LocalPlayer:GetFullName())

        return nil
    end

    local v25 = src3.mount(src3.createElement(BallistaCrosshairWrapper), v24)

    p15.aimingMaid:GiveTask(function() -- line: 356
        -- upvalues: v25 (copy), src3 (copy)
        src3.unmount(v25)
    end)

    local v26 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src3.createElement(BallistaUI, {
        Ballista = p16,
        inputTypes = {
            Enum.KeyCode.X,
            GamepadAction.Interact
        }
    }))

    p15.aimingMaid:GiveTask(v26)
end

function self.watchPlayerDistance(p17, p18, p19) -- line: 365
    -- upvalues: RunService (copy)
    local n1 = (-1e999)

    p17.aimingMaid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 375
        -- upvalues: p17 (copy), p18 (copy), p19 (copy), n1 (ref)
        local Character = p18.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        local Position = p19:GetPivot().Position

        if not (if Character == nil then Character else Character.Parent) then
            if not (os.clock() - n1 < 0.5) then
                n1 = os.clock()
                p17:exitBallista(p18, p19)
            end

            return nil
        end

        if Position and not ((Character.Position - Position).Magnitude > 10) or os.clock() - n1 < 0.5 then
            return
        end

        n1 = os.clock()
        p17:exitBallista(p18, p19)
    end))
end

function self.startAiming(p20, p21) -- line: 395
    -- upvalues: UserInputService (copy)
    p20.aimingMaid:DoCleaning()
    p20:mountBallistaUI(p21)

    local MouseIconEnabled = UserInputService.MouseIconEnabled

    UserInputService.MouseIconEnabled = false
    p20.ballista = p21
    p20.aimingMaid:GiveTask(function() -- line: 401
        -- upvalues: p20 (copy), MouseIconEnabled (copy), UserInputService (copy)
        p20.ballista = nil
        UserInputService.MouseIconEnabled = MouseIconEnabled
    end)

    local AngleX = p21:GetAttribute("AngleX")
    local AngleY = p21:GetAttribute("AngleY")

    p20.angleX = if AngleX == nil then 0 else math.rad(AngleX)
    p20.angleY = if AngleY == nil then 0 else math.rad(AngleY)
    p20.aimingMaid:GiveTask(UserInputService.InputBegan:Connect(function(p22, p23) -- line: 409
        -- upvalues: p20 (copy)
        if not p23 and p20:isAcceptableInput(p22) and p22.UserInputState == Enum.UserInputState.Begin then
            p20.mouseDown = true
        end
    end))
    p20.aimingMaid:GiveTask(UserInputService.InputEnded:Connect(function(p24, p25) -- line: 414
        -- upvalues: p20 (copy)
        if not p25 and p20:isAcceptableInput(p24) and p24.UserInputState == Enum.UserInputState.End then
            p20.mouseDown = false
        end
    end))
end

function self.isAcceptableInput(_, p27) -- line: 420
    -- upvalues: KnitClient2 (copy)
    local v29 = KnitClient2.Controllers.KeybindLoadController:getKeybinds()
    local keyboard

    if v29 ~= nil then
        keyboard = v29.keyboard

        if keyboard ~= nil then
            keyboard = keyboard.controlActions.Attack
        end
    else
        keyboard = v29
    end

    local v30 = keyboard or Enum.UserInputType.MouseButton1

    if v29 ~= nil then
        v29 = v29.gamepad

        if v29 ~= nil then
            v29 = v29.controlActions.Attack
        end
    end

    local v31 = v29 or Enum.KeyCode.ButtonR2

    return p27.UserInputType == v30 or p27.KeyCode == v30 or p27.KeyCode == v31
end

function self.fire(p28) -- line: 459
    -- upvalues: getItemMeta (copy), ItemType (copy)
    if not p28.ballista then
        return nil
    end

    local block = getItemMeta(ItemType.BALLISTA).block

    if block ~= nil then
        block = block.projectileSource
    end

    if not block or time() < p28.nextAllowedShot then
        return nil
    end

    p28.nextAllowedShot = time() + block.fireDelaySec

    local LookVector = p28.ballista.Head.BulletOrigin.WorldCFrame.LookVector

    p28.fireBallista:SendToServer({
        ballistaBlock = p28.ballista,
        lookVector = LookVector,
        angleX = math.deg(p28.angleX % 6.283185307179586),
        angleY = math.deg(p28.angleY)
    })
end

function self.updateAngleOfTurret(_, p30) -- line: 484
    -- upvalues: TweenService (copy)
    local AngleX = p30:GetAttribute("AngleX")
    local AngleY = p30:GetAttribute("AngleY")

    if AngleX == nil or AngleY == nil then
        return nil
    end

    local Rotate = p30.Rotate
    local v33 = TweenInfo.new(0.2, Enum.EasingStyle.Linear)
    local v34 = CFrame.new(p30.Rotate.Position)
    local v35 = CFrame.Angles(0, math.rad(AngleX), 0)
    local v36 = CFrame.Angles(math.rad(AngleY), 0, 0)
    local v37 = TweenService:Create(Rotate, v33, {
        CFrame = v34 * v35 * v36
    })

    v37:Play()

    local connection

    connection = v37.Completed:Connect(function() -- line: 502
        -- upvalues: connection (ref)
        connection:Disconnect()
    end)
end

function self.showArrow(_, p32) -- line: 506
    p32.ExplosiveArrow.Transparency = 0
    p32.ExplosiveArrow.Attachment.BigFire.Enabled = true
    p32.ExplosiveArrow.Attachment.SmallFire.Enabled = true
    p32.ExplosiveArrow.Attachment.Specs.Enabled = true
end

function self.hideArrow(_, p34) -- line: 512
    p34.ExplosiveArrow.Transparency = 1
    p34.ExplosiveArrow.Attachment.BigFire.Enabled = false
    p34.ExplosiveArrow.Attachment.SmallFire.Enabled = false
    p34.ExplosiveArrow.Attachment.Specs.Enabled = false
end

KnitClient.CreateController(self.new())

return nil
