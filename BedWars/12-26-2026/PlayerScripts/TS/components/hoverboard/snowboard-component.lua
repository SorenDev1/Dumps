-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, ActionButton, AnimationUtil, GamepadAction = out.AudioManager, out.ActionButton, out.AnimationUtil, out.GamepadAction
local MathExtras = out.MathExtras
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "promise-character").default
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, SoundService, Workspace = services.Players, services.ReplicatedStorage, services.SoundService, services.Workspace
local VignetteType = RuntimeLib.import(script, script.Parent.Parent.Parent, "controllers", "global", "effect", "vignette", "vignette-meta").VignetteType
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local draw = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "draw")
local getPlayerKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getPlayerKitSkin
local PartFollowUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "part-follow-util").PartFollowUtil
local pid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "pid")
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local v1 = if PlaceUtil.isLobbyServer() then 60 else 340
local t1 = {
    CFrame.new(-2, 0, 0),
    CFrame.new(0, 0, 0),
    CFrame.new(2, 0, 0)
}

local function getClosestAngle(p1, p2) -- line: 47
    return (p2 - p1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793 + p1
end

local function map(p3, p4, p5, p6, p7) -- line: 51
    return p6 + (p7 - p6) * ((p3 - p4) / (p5 - p4))
end

local function easeOutCubic(p8) -- line: 54
    return 1 - math.pow(1 - p8, 3)
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 60
        return "SnowboardComponent"
    end
})

self.__index = self

function self.new(...) -- line: 65
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p9, p10) -- line: 69
    -- upvalues: Flamework (copy), AudioManager (copy), ActionButton (copy), AnimationUtil (copy), GamepadAction (copy), KnitClient (copy), default (copy), Maid (copy), make (copy), default2 (copy), src (copy), Players (copy), ReplicatedStorage (copy), SoundService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy), draw (copy), getPlayerKitSkin (copy), PartFollowUtil (copy), pid (copy), WeldUtil (copy), t1 (copy)
    p9.hoverboard = p10
    p9.pitchPid = pid.new(-5, 5, 0.075, 0, 0)
    p9.yawPid = pid.new(-15, 15, 0.04, 0, 0)
    p9.rollPid = pid.new(-10, 10, 0.1, 0, 0)
    p9.counterDriftPid = pid.new(-10000, 10000, 2500, 1, 1)
    p9.levitationPid = pid.new(-3E+05, 3E+05, 16000, 750, 0)
    p9.movePid = pid.new(-4500, 4500, 100, 10, 0)
    p9.lastJumpTimestamp = 0

    local function v5() -- line: 78
        -- upvalues: draw (copy)
        return draw.ray(Ray.new())
    end

    local v7 = table.create(#t1)

    for v8, _ in t1 do
        local _ = v8 - 1

        v7[v8] = draw.ray(Ray.new())
    end

    p9.debugRays = v7
    p9.moving = false
    p9.isGoingFast = false
    p9.maid = Maid.new()
    default.Debug("Got new hoverboard at {@Location}", p10)
    p9.player = Players:GetPlayerByUserId(p10:GetAttribute("OwnerUserId"))

    if not p9.player then
        default.Warn("Snowboard has no valid owner, not running snowboard component")

        return nil
    end

    p9.character = if getPlayerKitSkin(p9.player) ~= nil then p9.player.Character else default2(p9.player.Character):expect()

    if p10:IsDescendantOf(Workspace) then
        if p9.character then
            p9.humanoid = p9.character.Humanoid

            if p9.humanoid then
                p9.character.Archivable = true
                p9.characterClone = p9.character:Clone()
                p9.character.Archivable = false
                p9.characterClone:AddTag("SnowboardClone")
                p9.characterClone.HumanoidRootPart.Anchored = true

                local v10 = p9.characterClone:FindFirstChild(p10.Name)

                if v10 then
                    v10:Destroy()
                end

                local _DamageHighlight_ = p9.characterClone:FindFirstChild("_DamageHighlight_")

                if _DamageHighlight_ then
                    _DamageHighlight_:Destroy()
                end

                local v11 = EntityUtil:getEntity(p9.character)

                if v11 and v11 ~= nil then
                    v11:hideNametag()
                end

                p9.maid:GiveTask(function() -- line: 135
                    -- upvalues: v11 (copy)
                    if v11 then
                        v11:showNametag()
                    end
                end)
                p9.characterClone.Parent = Workspace
                p9.maid:GiveTask(PartFollowUtil.startFollowing(p9.characterClone.HumanoidRootPart, p9.character.HumanoidRootPart, Vector3.new(0, -3.3, 0), true, false, (Vector3.new(0, 180, 0))))

                local t5 = {
                    transparency = 1
                }

                KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(p9.character):addModifier(t5)
                p9.maid:GiveTask(function() -- line: 150
                    -- upvalues: p9 (copy), t5 (copy), KnitClient (copy)
                    KnitClient.Controllers.CharacterTransparencyController:getTransparencyModifier(p9.character):removeModifier(t5)
                end)

                local SnowboardName = p10:GetAttribute("SnowboardName")
                local clone = ReplicatedStorage.Assets.Misc.Snowboards:FindFirstChild(SnowboardName):Clone()

                clone.Name = "VisibleSnowboard"

                local Descendants = clone:GetDescendants()

                local function v12(p11) -- line: 161
                    if p11:IsA("BasePart") then
                        p11.CanCollide = false
                    end
                end

                for v13, v14 in Descendants do
                    local _ = v13 - 1

                    if v14:IsA("BasePart") then
                        v14.CanCollide = false
                    end
                end

                clone:PivotTo(p10.CFrame * (CFrame.new(0, -3, 0) * CFrame.Angles(0, 1.5707963267948966, 0)))
                clone.Parent = Workspace
                WeldUtil:weldParts(clone.PrimaryPart, p10)

                local clone2 = ReplicatedStorage.Assets.Effects.SnowboardParticle:Clone()

                clone2:PivotTo(clone:GetPivot() * CFrame.new(0, 0, 3))
                clone2.Parent = Workspace
                WeldUtil:weldParts(clone2, clone.PrimaryPart)
                p9.maid:GiveTask(function() -- line: 186
                    -- upvalues: clone2 (copy)
                    clone2:Destroy()
                end)
                p9.snowParticleEmitter = clone2.Pivot.ParticleEmitter
                p9.movementTrack = AnimationUtil:playAnimation(p9.characterClone, GameAnimationUtil:getAssetId(AnimationType.HOVER_BOARD_IDLE), {
                    looped = true
                })

                if not p9:isOwner() then
                    return nil
                end

                default.Debug("Hoverboard belongs to local player")
                KnitClient.Controllers.CameraController:registerCameraSubject("snowboard-component", 1, p9.characterClone:FindFirstChild("Humanoid"))
                p9.maid:GiveTask(function() -- line: 200
                    -- upvalues: p9 (copy), KnitClient (copy)
                    if p9:isOwner() then
                        KnitClient.Controllers.CameraController:deregisterCameraSubject("snowboard-component")
                    end
                end)
                p9.character.Humanoid:ChangeState(Enum.HumanoidStateType.Physics)

                local v15 = make("Attachment", {
                    Parent = p10
                })

                p9.angularVelocity = make("AngularVelocity", {
                    MaxTorque = 1e999,
                    RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
                    Attachment0 = v15,
                    Parent = p10
                })
                p9.worldSpaceForce = make("VectorForce", {
                    Name = "WorldSpaceForce",
                    ApplyAtCenterOfMass = true,
                    RelativeTo = Enum.ActuatorRelativeTo.World,
                    Attachment0 = v15,
                    Parent = p10
                })
                p9.localSpaceForce = make("VectorForce", {
                    Name = "LocalSpaceForce",
                    ApplyAtCenterOfMass = true,
                    RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
                    Attachment0 = v15,
                    Parent = p10
                })
                p9.levitationPid:Debug("LevitationPID", Workspace)
                p9.counterDriftPid:Debug("CounterDriftPID", Workspace)
                p9.pitchPid:Debug("PitchPID", Workspace)
                p9.rollPid:Debug("RollPID", Workspace)
                p9.movePid:Debug("MovePID", Workspace)
                p9.yawPid:Debug("YawPID", Workspace)

                local v16 = RaycastParams.new()

                v16.FilterDescendantsInstances = {
                    Workspace:FindFirstChild("Map"),
                    Workspace:FindFirstChild("Lobby"),
                    Workspace.Terrain
                }
                v16.FilterType = Enum.RaycastFilterType.Whitelist
                p9.raycastParams = v16
                p9.hoverAudioPlayer = AudioManager:createAudioPlayer(GameSound.SNOWBOARD_LOOP, {
                    name = "SnowboardSound",
                    looping = true,
                    play = true,
                    volume = 0.5,
                    parent = SoundService
                })

                local DisableDismount = p10:GetAttribute("DisableDismount")

                if DisableDismount == nil or not DisableDismount then
                    p9.actionButtonMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(ActionButton, {
                        actionName = "SnowboardDismount",
                        text = "Dismount Snowboard",
                        interactionKey = Enum.KeyCode.X,
                        gamepadInteractionKey = GamepadAction.CloseMenu,
                        onActivated = function() -- onActivated | line: 263
                            -- upvalues: p9 (copy)
                            p9:dismountSnowboard()
                        end
                    }))
                end

                return
            end

            default.Warn("Player {@Player} has no valid Humanoid, not running snowboard component", p9.player)
        else
            default.Warn("Player {@Player} has no valid R15 character, not running snowboard component", p9.player)
        end
    end

    return nil
end

function self.SteppedUpdate(p12, p13) -- line: 307
    -- upvalues: MathExtras (copy), KnitClient (copy), Workspace (copy), VignetteType (copy), t1 (copy), v1 (copy)
    if p12.snowParticleEmitter then
        if p12.hoverboard.AssemblyAngularVelocity.Magnitude < 1 then
            p12.snowParticleEmitter.Rate = 0
        else
            local v19 = math.clamp(MathExtras:rangeMap(p12.hoverboard.AssemblyLinearVelocity.Magnitude, { 0, 50 }, { 50, 200 }), 50, 200)

            p12.snowParticleEmitter.Rate = v19
        end
    end

    if not (p12:isOwner() and p12.humanoid) then
        return nil
    end

    local CFrame = p12.hoverboard.CFrame
    local CFramePosition = CFrame.Position
    local v20 = CFrame:VectorToObjectSpace(p12.hoverboard.AssemblyLinearVelocity)
    local v21, _, v22 = CFrame:ToOrientation()
    local MoveDirection = p12.humanoid.MoveDirection
    local v23 = -CFrame:VectorToObjectSpace(MoveDirection).X
    local LookVector = CFrame.LookVector
    local v24 = math.atan2(LookVector.Z, LookVector.X) + 1.5707963267948966
    local v25 = p12.hoverboard.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
    local v26 = -math.sign(CFrame:VectorToObjectSpace(v25).X)
    local v27 = v25.Magnitude * v26
    local v29 = math.sin((os.clock() - 0) / 0.5) * 0.1 + 0 + 5
    local v31 = Vector3.new(0, -v29, 0)
    local t7 = {}
    local n1 = 0

    for v32, v33 in t1 do
        local _ = v32 - 1
        local v34 = Workspace:Raycast((CFrame * v33).Position, v31, p12.raycastParams)
        local Y = if v34 then v34.Position.Y else nil

        if Y ~= nil then
            n1 += 1
            t7[n1] = Y
        end
    end

    local v35, v36

    if #t7 > 0 then
        local function v37(p14, p15) -- line: 372
            if p15 < p14 then
                return p14
            end

            return p15
        end

        if #t7 == 0 then
            error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
        end

        local v38 = t7[1]

        for i = 2, #t7 do
            local v39 = t7[i]
            local _ = i - 1

            if not (v39 < v38) then
                v38 = v39
            end
        end

        v35 = p12.levitationPid:Calculate(p13, v38 + v29, CFramePosition.Y)

        local v41 = 1 - math.pow(1 - (1 - (0 + 1 * ((0.4 + 0.4 * ((CFramePosition.Y - v38 - 0) / (v29 - 0)) + (1 - (0.25 + 0.55 * ((v27 - 0) / (v1 - 0)))) - 0.65) / 0.9500000000000001))), 3)

        if p12.hoverAudioPlayer then
            p12.hoverAudioPlayer.PlaybackSpeed = v41
        end

        v36 = true
    else
        v36 = false
        v35 = 0
    end

    local Z2 = v20.Z
    local v42 = p12.counterDriftPid:Calculate(p13, 0, Z2)
    local v43 = 15 * v23
    local v44 = p12.pitchPid:Calculate(p13, v43, (math.deg(v22)))
    local v45 = CFrame:VectorToObjectSpace(MoveDirection) * Vector3.new(1, 0, 1)
    local v47 = math.atan2(v45.Z, -v45.X)
    local v48, v49

    if MoveDirection.Magnitude > 0.05 then
        local v51 = math.deg((v24 + v47 - v24 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793 + v24)

        v49 = p12.yawPid:Calculate(p13, v51, (math.deg(v24)))
        v48 = -1 + 2 * ((v47 - -3.141592653589793) / 6.283185307179586)
    else
        v49 = 0
        v48 = 0
    end

    local v52 = 25 * v48

    p12.rollPid:Calculate(p13, v52, (math.deg(v21)))

    local v53 = -v1 * 0.9
    local v54 = v53 + (v1 - v53) * ((v23 - -0.9) / 1.9)
    local v55 = p12.movePid:Calculate(p13, v54, v27)
    local v56 = 0 + 0.5 * ((math.abs(v27) - 0) / (v1 - 0))

    if p12.windAudioPlayer then
        p12.windAudioPlayer.Volume = v56
    end

    local Jump = p12.humanoid.Jump

    if os.clock() - p12.lastJumpTimestamp >= 0.5 and Jump and v36 then
        p12.hoverboard:ApplyImpulse((Vector3.new(0, 3250, 0)))
        p12.lastJumpTimestamp = os.clock()
    end

    p12.worldSpaceForce.Force = Vector3.new(0, v35, 0)
    p12.localSpaceForce.Force = Vector3.new(-v55, 0, v42)
    p12.angularVelocity.AngularVelocity = Vector3.new(0, v49, v44)

    if p12.hoverboard.AssemblyLinearVelocity.Magnitude > 50 and not p12.isGoingFast then
        p12.isGoingFast = true
        KnitClient.Controllers.VignetteController:createVignette(VignetteType.SPEED)
    elseif p12.hoverboard.AssemblyLinearVelocity.Magnitude <= 50 and p12.isGoingFast then
        p12.isGoingFast = false
        KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.SPEED)
    end
end

function self.dismountSnowboard(_) -- line: 464
    -- upvalues: default3 (copy)
    default3.Client:Get("DismountSnowboard"):SendToServer()
end

function self.Destroy(p17) -- line: 467
    -- upvalues: KnitClient (copy), default (copy), VignetteType (copy)
    local maid = p17.maid

    if maid ~= nil then
        maid:DoCleaning()
    end

    if p17.characterClone then
        p17.characterClone:Destroy()
    end

    if p17.hoverAudioPlayer then
        p17.hoverAudioPlayer:Destroy()
    end

    if p17.windAudioPlayer then
        p17.windAudioPlayer:Destroy()
    end

    local actionButtonMaid = p17.actionButtonMaid

    if actionButtonMaid ~= nil then
        actionButtonMaid:DoCleaning()
    end

    if not p17:isOwner() then
        return nil
    end

    KnitClient.Controllers.VignetteController:destroyVignette(VignetteType.SPEED)
    default.Debug("Local hoverboard destroyed")

    local character = p17.character

    if character ~= nil then
        character = character.HumanoidRootPart
    end

    if character then
        p17.character.HumanoidRootPart.Anchored = false
    end

    local humanoid = p17.humanoid

    if humanoid ~= nil then
        humanoid:ChangeState(Enum.HumanoidStateType.Running)
    end
end

function self.isOwner(p18) -- line: 503
    -- upvalues: Players (copy)
    return p18.player == Players.LocalPlayer
end

self.Tag = "Snowboard"

return self
