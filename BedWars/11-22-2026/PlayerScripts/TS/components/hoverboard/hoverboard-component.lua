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

    local v5 = table.create(#t1)

    for v6, _ in t1 do
        local _ = v6 - 1

        v5[v6] = draw.ray(Ray.new())
    end

    p9.debugRays = v5
    default.Debug("Got new hoverboard at {@Location}", p10)
    p9.character = default2(LocalPlayer.Character):expect()

    if not p9:isOwn() then
        return nil
    end

    default.Debug("Hoverboard belongs to local player")
    p9.character.Humanoid:ChangeState(Enum.HumanoidStateType.Physics)

    local v7 = make("Attachment", {
        Parent = p10
    })

    p9.angularVelocity = make("AngularVelocity", {
        MaxTorque = 1e999,
        RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
        Attachment0 = v7,
        Parent = p10
    })
    p9.worldSpaceForce = make("VectorForce", {
        Name = "WorldSpaceForce",
        ApplyAtCenterOfMass = true,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        Attachment0 = v7,
        Parent = p10
    })
    p9.localSpaceForce = make("VectorForce", {
        Name = "LocalSpaceForce",
        ApplyAtCenterOfMass = true,
        RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
        Attachment0 = v7,
        Parent = p10
    })
    p9.levitationPid:Debug("LevitationPID", Workspace)
    p9.counterDriftPid:Debug("CounterDriftPID", Workspace)
    p9.pitchPid:Debug("PitchPID", Workspace)
    p9.rollPid:Debug("RollPID", Workspace)
    p9.movePid:Debug("MovePID", Workspace)
    p9.yawPid:Debug("YawPID", Workspace)

    local v8 = RaycastParams.new()

    v8.FilterDescendantsInstances = {
        Workspace:FindFirstChild("Map"),
        Workspace:FindFirstChild("Lobby"),
        Workspace.Terrain
    }
    v8.FilterType = Enum.RaycastFilterType.Whitelist
    p9.raycastParams = v8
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
    local v10 = CFrame:VectorToObjectSpace(p11.hoverboard.AssemblyLinearVelocity)
    local v11, _, v12 = CFrame:ToOrientation()
    local Humanoid = p11.character.Humanoid
    local MoveDirection = Humanoid.MoveDirection
    local v13 = -CFrame:VectorToObjectSpace(MoveDirection).X
    local LookVector = CFrame.LookVector
    local v14 = math.atan2(LookVector.Z, LookVector.X) + 1.5707963267948966
    local v15 = p11.hoverboard.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
    local v16 = -math.sign(CFrame:VectorToObjectSpace(v15).X)
    local v17 = v15.Magnitude * v16
    local v19 = math.sin((os.clock() - 0) / 0.5) * 0.1 + 0 + 5
    local v21 = Vector3.new(0, -v19, 0)
    local t6 = {}
    local n1 = 0

    for v22, v23 in t1 do
        local _ = v22 - 1
        local v24 = Workspace:Raycast((CFrame * v23).Position, v21, p11.raycastParams)
        local Y = if v24 then v24.Position.Y else nil

        if Y ~= nil then
            n1 += 1
            t6[n1] = Y
        end
    end

    local v25, v26

    if #t6 > 0 then
        local function v27(p13, p14) -- line: 202
            if p14 < p13 then
                return p13
            end

            return p14
        end

        if #t6 == 0 then
            error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
        end

        local v28 = t6[1]

        for i = 2, #t6 do
            local v29 = t6[i]
            local _ = i - 1

            if not (v29 < v28) then
                v28 = v29
            end
        end

        v25 = p11.levitationPid:Calculate(p12, v28 + v19, CFramePosition.Y)

        local v31 = 1 - math.pow(1 - (1 - (0 + 1 * ((0.4 + 0.4 * ((CFramePosition.Y - v28 - 0) / (v19 - 0)) + (1 - (0.25 + 0.55 * ((v17 - 0) / 40))) - 0.65) / 0.9500000000000001))), 3)

        v26 = true
        p11.hoverAudioPlayer.PlaybackSpeed = v31
    else
        v26 = false
        v25 = 0
    end

    local Z2 = v10.Z
    local v32 = p11.counterDriftPid:Calculate(p12, 0, Z2)
    local v33 = 15 * v13
    local v34 = p11.pitchPid:Calculate(p12, v33, (math.deg(v12)))
    local v35 = CFrame:VectorToObjectSpace(MoveDirection) * Vector3.new(1, 0, 1)
    local v37 = math.atan2(v35.Z, -v35.X)
    local v38, v39

    if MoveDirection.Magnitude > 0.05 then
        local v41 = math.deg((v14 + v37 - v14 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793 + v14)

        v39 = p11.yawPid:Calculate(p12, v41, (math.deg(v14)))
        v38 = -1 + 2 * ((v37 - -3.141592653589793) / 6.283185307179586)
    else
        v39 = 0
        v38 = 0
    end

    local v42 = 25 * v38
    local v43 = p11.rollPid:Calculate(p12, v42, (math.deg(v11)))
    local v44 = -36 + 76 * ((v13 - -0.9) / 1.9)
    local v45 = p11.movePid:Calculate(p12, v44, v17)
    local v46 = 0 + 0.5 * ((math.abs(v17) - 0) / 40)

    p11.windAudioPlayer.Volume = v46

    local Jump = Humanoid.Jump

    if os.clock() - p11.lastJumpTimestamp >= 0.5 and Jump and v26 then
        p11.hoverboard:ApplyImpulse((Vector3.new(0, 3250, 0)))
        p11.lastJumpTimestamp = os.clock()
    end

    p11.worldSpaceForce.Force = Vector3.new(0, v25, 0)
    p11.localSpaceForce.Force = Vector3.new(-v45, 0, v32)
    p11.angularVelocity.AngularVelocity = Vector3.new(v43, v39, v34)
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
