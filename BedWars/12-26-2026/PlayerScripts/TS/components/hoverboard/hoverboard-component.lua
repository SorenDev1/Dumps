-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, AudioCategory, ActionButton, GamepadAction = out.AudioManager, out.AudioCategory, out.ActionButton, out.GamepadAction
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "promise-character").default
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, SoundService, Workspace = services.Players, services.SoundService, services.Workspace
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local draw = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "draw")
local pid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "pid")
local LocalPlayer = Players.LocalPlayer
local t1 = {
    CFrame.new(-2, 0, 0),
    CFrame.new(0, 0, 0),
    CFrame.new(2, 0, 0)
}

local function getClosestAngle(p1, p2) -- line: 31
    return (p2 - p1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793 + p1
end

local function map(p3, p4, p5, p6, p7) -- line: 35
    return p6 + (p7 - p6) * ((p3 - p4) / (p5 - p4))
end

local function easeOutCubic(p8) -- line: 38
    return 1 - math.pow(1 - p8, 3)
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 44
        return "HoverboardComponent"
    end
})

self.__index = self

function self.new(...) -- line: 49
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p9, p10) -- line: 53
    -- upvalues: Flamework (copy), AudioManager (copy), AudioCategory (copy), ActionButton (copy), GamepadAction (copy), default (copy), make (copy), default2 (copy), src (copy), SoundService (copy), Workspace (copy), draw (copy), pid (copy), LocalPlayer (copy), t1 (copy)
    p9.hoverboard = p10
    p9.pitchPid = pid.new(-5, 5, 0.075, 0, 0)
    p9.yawPid = pid.new(-15, 15, 0.04, 0, 0)
    p9.rollPid = pid.new(-10, 10, 0.1, 0, 0)
    p9.counterDriftPid = pid.new(-10000, 10000, 2500, 1, 1)
    p9.levitationPid = pid.new(-3E+05, 3E+05, 16000, 750, 0)
    p9.movePid = pid.new(-4500, 4500, 100, 10, 0)
    p9.lastJumpTimestamp = 0

    local function v4() -- line: 62
        -- upvalues: draw (copy)
        return draw.ray(Ray.new())
    end

    local v6 = table.create(#t1)

    for v7, _ in t1 do
        local _ = v7 - 1

        v6[v7] = draw.ray(Ray.new())
    end

    p9.debugRays = v6
    default.Debug("Got new hoverboard at {@Location}", p10)
    p9.character = default2(LocalPlayer.Character):expect()

    if not p9:isOwn() then
        return nil
    end

    default.Debug("Hoverboard belongs to local player")
    p9.character.Humanoid:ChangeState(Enum.HumanoidStateType.Physics)

    local v8 = make("Attachment", {
        Parent = p10
    })

    p9.angularVelocity = make("AngularVelocity", {
        MaxTorque = 1e999,
        RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
        Attachment0 = v8,
        Parent = p10
    })
    p9.worldSpaceForce = make("VectorForce", {
        Name = "WorldSpaceForce",
        ApplyAtCenterOfMass = true,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        Attachment0 = v8,
        Parent = p10
    })
    p9.localSpaceForce = make("VectorForce", {
        Name = "LocalSpaceForce",
        ApplyAtCenterOfMass = true,
        RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
        Attachment0 = v8,
        Parent = p10
    })
    p9.levitationPid:Debug("LevitationPID", Workspace)
    p9.counterDriftPid:Debug("CounterDriftPID", Workspace)
    p9.pitchPid:Debug("PitchPID", Workspace)
    p9.rollPid:Debug("RollPID", Workspace)
    p9.movePid:Debug("MovePID", Workspace)
    p9.yawPid:Debug("YawPID", Workspace)

    local v9 = RaycastParams.new()

    v9.FilterDescendantsInstances = {
        Workspace:FindFirstChild("Map"),
        Workspace:FindFirstChild("Lobby"),
        Workspace.Terrain
    }
    v9.FilterType = Enum.RaycastFilterType.Whitelist
    p9.raycastParams = v9
    p9.hoverAudioPlayer = AudioManager:createAudioPlayer("rbxassetid://" .. tostring(7910584261), {
        name = "HoverSound",
        looping = true,
        play = true,
        volume = 1,
        category = AudioCategory.UI,
        parent = SoundService
    })
    p9.windAudioPlayer = AudioManager:createAudioPlayer("rbxassetid://" .. tostring(7910583431), {
        name = "WindSound",
        looping = true,
        play = true,
        volume = 0.25,
        category = AudioCategory.AMBIENCE,
        parent = SoundService
    })
    p9.actionButtonMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(ActionButton, {
        actionName = "HoverboardDismount",
        text = "Dismount Hoverboard",
        interactionKey = Enum.KeyCode.X,
        gamepadInteractionKey = GamepadAction.CloseMenu,
        onActivated = function() -- onActivated | line: 140
            -- upvalues: p9 (copy)
            p9:dismountHoverboard()
        end
    }))
end

function self.SteppedUpdate(p11, p12) -- line: 146
    -- upvalues: Workspace (copy), t1 (copy)
    if not p11:isOwn() then
        return nil
    end

    local CFrame = p11.hoverboard.CFrame
    local CFramePosition = CFrame.Position
    local v11 = CFrame:VectorToObjectSpace(p11.hoverboard.AssemblyLinearVelocity)
    local v12, _, v13 = CFrame:ToOrientation()
    local Humanoid = p11.character.Humanoid
    local MoveDirection = Humanoid.MoveDirection
    local v14 = -CFrame:VectorToObjectSpace(MoveDirection).X
    local LookVector = CFrame.LookVector
    local v15 = math.atan2(LookVector.Z, LookVector.X) + 1.5707963267948966
    local v16 = p11.hoverboard.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
    local v17 = -math.sign(CFrame:VectorToObjectSpace(v16).X)
    local v18 = v16.Magnitude * v17
    local v20 = math.sin((os.clock() - 0) / 0.5) * 0.1 + 0 + 5
    local v22 = Vector3.new(0, -v20, 0)
    local t6 = {}
    local n1 = 0

    for v23, v24 in t1 do
        local _ = v23 - 1
        local v25 = Workspace:Raycast((CFrame * v24).Position, v22, p11.raycastParams)
        local Y = if v25 then v25.Position.Y else nil

        if Y ~= nil then
            n1 += 1
            t6[n1] = Y
        end
    end

    local v26, v27

    if #t6 > 0 then
        local function v28(p13, p14) -- line: 202
            if p14 < p13 then
                return p13
            end

            return p14
        end

        if #t6 == 0 then
            error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
        end

        local v29 = t6[1]

        for i = 2, #t6 do
            local v30 = t6[i]
            local _ = i - 1

            if not (v30 < v29) then
                v29 = v30
            end
        end

        v26 = p11.levitationPid:Calculate(p12, v29 + v20, CFramePosition.Y)

        local v32 = 1 - math.pow(1 - (1 - (0 + 1 * ((0.4 + 0.4 * ((CFramePosition.Y - v29 - 0) / (v20 - 0)) + (1 - (0.25 + 0.55 * ((v18 - 0) / 40))) - 0.65) / 0.9500000000000001))), 3)

        v27 = true
        p11.hoverAudioPlayer.PlaybackSpeed = v32
    else
        v27 = false
        v26 = 0
    end

    local Z2 = v11.Z
    local v33 = p11.counterDriftPid:Calculate(p12, 0, Z2)
    local v34 = 15 * v14
    local v35 = p11.pitchPid:Calculate(p12, v34, (math.deg(v13)))
    local v36 = CFrame:VectorToObjectSpace(MoveDirection) * Vector3.new(1, 0, 1)
    local v38 = math.atan2(v36.Z, -v36.X)
    local v39, v40

    if MoveDirection.Magnitude > 0.05 then
        local v42 = math.deg((v15 + v38 - v15 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793 + v15)

        v40 = p11.yawPid:Calculate(p12, v42, (math.deg(v15)))
        v39 = -1 + 2 * ((v38 - -3.141592653589793) / 6.283185307179586)
    else
        v40 = 0
        v39 = 0
    end

    local v43 = 25 * v39
    local v44 = p11.rollPid:Calculate(p12, v43, (math.deg(v12)))
    local v45 = -36 + 76 * ((v14 - -0.9) / 1.9)
    local v46 = p11.movePid:Calculate(p12, v45, v18)
    local v47 = 0 + 0.5 * ((math.abs(v18) - 0) / 40)

    p11.windAudioPlayer.Volume = v47

    local Jump = Humanoid.Jump

    if os.clock() - p11.lastJumpTimestamp >= 0.5 and Jump and v27 then
        p11.hoverboard:ApplyImpulse((Vector3.new(0, 3250, 0)))
        p11.lastJumpTimestamp = os.clock()
    end

    p11.worldSpaceForce.Force = Vector3.new(0, v26, 0)
    p11.localSpaceForce.Force = Vector3.new(-v46, 0, v33)
    p11.angularVelocity.AngularVelocity = Vector3.new(v44, v40, v35)
end

function self.setCharacterMassless(p15, p16) -- line: 282
    for _, descendant in p15.character:GetDescendants() do
        if descendant ~= p15.hoverboard and descendant:IsA("BasePart") then
            descendant.Massless = p16
        end
    end
end

function self.dismountHoverboard(_) -- line: 292
    -- upvalues: default3 (copy)
    default3.Client:Get("DismountHoverboard"):SendToServer()
end

function self.Destroy(p18) -- line: 295
    -- upvalues: default (copy)
    if not p18:isOwn() then
        return nil
    end

    default.Debug("Local hoverboard destroyed")
    p18.character.HumanoidRootPart.Anchored = false

    local character = p18.character

    if character ~= nil then
        local Humanoid = character.Humanoid

        if Humanoid ~= nil then
            Humanoid:ChangeState(Enum.HumanoidStateType.Running)
        end
    end

    p18.hoverAudioPlayer:Destroy()
    p18.windAudioPlayer:Destroy()
    p18.actionButtonMaid:DoCleaning()
end

function self.isOwn(p19) -- line: 313
    return p19.hoverboard.Parent == p19.character
end

self.Tag = "Hoverboard"

return self
