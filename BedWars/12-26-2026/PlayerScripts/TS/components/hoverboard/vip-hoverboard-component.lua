-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, AudioCategory, AnimationUtil = out.AudioManager, out.AudioCategory, out.AnimationUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, SoundService, Workspace = services.Players, services.RunService, services.SoundService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local draw = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "draw")
local pid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "pid")
local LocalPlayer = Players.LocalPlayer
local t1 = {
    CFrame.new(-2, 0, 0),
    CFrame.new(0, 0, 0),
    CFrame.new(2, 0, 0)
}

local function getClosestAngle(p1, p2) -- line: 36
    return (p2 - p1 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793 + p1
end

local function map(p3, p4, p5, p6, p7) -- line: 40
    return p6 + (p7 - p6) * ((p3 - p4) / (p5 - p4))
end

local function easeOutCubic(p8) -- line: 43
    return 1 - math.pow(1 - p8, 3)
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 49
        return "VipHoverboardComponent"
    end
})

self.__index = self

function self.new(...) -- line: 54
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p9, p10) -- line: 58
    -- upvalues: Flamework (copy), AudioManager (copy), AudioCategory (copy), AnimationUtil (copy), default (copy), Maid (copy), make (copy), Players (copy), SoundService (copy), Workspace (copy), ClientSyncEvents (copy), AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsImageId (copy), draw (copy), pid (copy), LocalPlayer (copy), t1 (copy)
    p9.hoverboard = p10
    p9.pitchPid = pid.new(-5, 5, 0.075, 0, 0)
    p9.yawPid = pid.new(-15, 15, 0.04, 0, 0)
    p9.rollPid = pid.new(-10, 10, 0.1, 0, 0)
    p9.counterDriftPid = pid.new(-10000, 10000, 2500, 1, 1)
    p9.levitationPid = pid.new(-3E+05, 3E+05, 16000, 750, 0)
    p9.movePid = pid.new(-4500, 4500, 100, 10, 0)
    p9.lastJumpTimestamp = 0

    local function v4() -- line: 67
        -- upvalues: draw (copy)
        return draw.ray(Ray.new())
    end

    local v6 = table.create(#t1)

    for v7, _ in t1 do
        local _ = v7 - 1

        v6[v7] = draw.ray(Ray.new())
    end

    p9.debugRays = v6
    p9.maid = Maid.new()
    p9.abilityButtonMaid = Maid.new()
    p9.spinning = false
    p9.largeJumpCooldown = -1
    p9.lastDirection = 0
    p9.effectEnabled = false
    p9.beamEffects = {}
    p9.moving = false
    default.Debug("Got new VIP hoverboard at {@Location}", p10)

    local Character = LocalPlayer.Character

    if not Character then
        return nil
    end

    local v8 = Character:WaitForChild("HumanoidRootPart", 5)
    local v9 = Character:WaitForChild("Humanoid", 5)

    if not v8 or not v9 then
        return nil
    end

    p9.character = Character

    if not p9:isOwn() then
        return nil
    end

    default.Debug("VIP Hoverboard belongs to local player")
    v9:ChangeState(Enum.HumanoidStateType.Physics)

    local v10 = make("Attachment", {
        Parent = p10
    })

    p9.angularVelocity = make("AngularVelocity", {
        MaxTorque = 1e999,
        RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
        Attachment0 = v10,
        Parent = p10
    })
    p9.worldSpaceForce = make("VectorForce", {
        Name = "WorldSpaceForce",
        ApplyAtCenterOfMass = true,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        Attachment0 = v10,
        Parent = p10
    })
    p9.localSpaceForce = make("VectorForce", {
        Name = "LocalSpaceForce",
        ApplyAtCenterOfMass = true,
        RelativeTo = Enum.ActuatorRelativeTo.Attachment0,
        Attachment0 = v10,
        Parent = p10
    })
    p9.levitationPid:Debug("LevitationPID", Workspace)
    p9.counterDriftPid:Debug("CounterDriftPID", Workspace)
    p9.pitchPid:Debug("PitchPID", Workspace)
    p9.rollPid:Debug("RollPID", Workspace)
    p9.movePid:Debug("MovePID", Workspace)
    p9.yawPid:Debug("YawPID", Workspace)

    local v11 = RaycastParams.new()

    v11.FilterDescendantsInstances = {
        Workspace:FindFirstChild("Map"),
        Workspace:FindFirstChild("Lobby"),
        Workspace.Terrain
    }
    v11.FilterType = Enum.RaycastFilterType.Whitelist
    p9.raycastParams = v11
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

    local v12 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HOVER_BOARD_JUMP))

    if v12 then
        task.delay(v12.Length, function() -- line: 158
            -- upvalues: p9 (copy)
            p9:setAnimationManually()
        end)
    end

    p9.abilityButtonMaid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.HOVERBOARD_LONG_JUMP, {
        abilityType = "ItemPrimary",
        abilityButton = {
            icon = BedwarsImageId.VIP_HOVER_BOARD
        }
    }):expect())
    p9.abilityButtonMaid:GiveTask(ClientSyncEvents.AbilityUsed:connect(function(p11) -- line: 169
        -- upvalues: p9 (copy), Players (copy), AbilityId (copy)
        if p11.ability ~= AbilityId.HOVERBOARD_LONG_JUMP or p11.userCharacter ~= Players.LocalPlayer.Character then
            return
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        local v13 = if Character == nil then Character else Character.CFrame.LookVector.Unit * Vector3.new(1, 0, 1)
        local AssemblyMass = Character.AssemblyMass
        local Character2 = Players.LocalPlayer.Character

        if Character2 ~= nil then
            Character2 = Character2.PrimaryPart

            if Character2 ~= nil then
                Character2 = Character2.AssemblyLinearVelocity
            end
        end

        local Character3 = Players.LocalPlayer.Character

        if Character3 ~= nil then
            Character3 = Character3.PrimaryPart

            if Character3 ~= nil then
                Character3 = Character3.AssemblyLinearVelocity.Magnitude
            end
        end

        if v13 then
            if AssemblyMass ~= 0 and AssemblyMass == AssemblyMass and AssemblyMass then
                AssemblyMass = Character3

                if Character3 == 0 then
                elseif Character3 == Character3 then
                    AssemblyMass = Character3 and Character2
                end
            end
        else
            AssemblyMass = v13
        end

        if AssemblyMass ~= 0 and AssemblyMass == AssemblyMass and AssemblyMass then
            if Character3 < 20 or Character2.Y < 5 then
                p9:spinHorizontal()
            elseif math.abs(p9.lastDirection) > 0.2 then
                p9:sideTrick()
            else
                p9:spinVertical()
            end
        end
    end))
    task.spawn(function() -- line: 223
        -- upvalues: p9 (copy)
        local v14 = p9.hoverboard:WaitForChild("Board", 3)

        if v14 ~= nil then
            for v15, descendant in (v14:GetDescendants()) do
                local _ = v15 - 1

                if descendant:IsA("Beam") then
                    table.insert(p9.beamEffects, descendant)
                end
            end
        end
    end)
    p9.maid:GiveTask(Character.Humanoid:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 239
        -- upvalues: p9 (copy), Character (copy), AnimationUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        if p9.spinning then
            return nil
        end

        if not (Character.Humanoid.MoveDirection.Magnitude > 0) or p9.moving then
            if Character.Humanoid.MoveDirection.Magnitude ~= 0 or not p9.moving then
                return
            end

            p9.moving = false

            local movementTrack = p9.movementTrack

            if movementTrack ~= nil then
                movementTrack:Stop()
            end

            local movementTrack2 = p9.movementTrack

            if movementTrack2 ~= nil then
                movementTrack2:Destroy()
            end

            p9.movementTrack = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HOVER_BOARD_IDLE))

            if p9.animationModel then
                local boardMovementTrack = p9.boardMovementTrack

                if boardMovementTrack ~= nil then
                    boardMovementTrack:Stop()
                end

                local boardMovementTrack2 = p9.boardMovementTrack

                if boardMovementTrack2 ~= nil then
                    boardMovementTrack2:Destroy()
                end

                p9.boardMovementTrack = AnimationUtil:playAnimation(p9.animationModel, GameAnimationUtil:getAssetId(AnimationType.HOVERBOARD_IDLE))
            end
        else
            p9.moving = true

            local movementTrack = p9.movementTrack

            if movementTrack ~= nil then
                movementTrack:Stop()
            end

            local movementTrack = p9.movementTrack

            if movementTrack ~= nil then
                movementTrack:Destroy()
            end

            p9.movementTrack = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HOVER_BOARD_MOVE))

            if p9.animationModel then
                local boardMovementTrack = p9.boardMovementTrack

                if boardMovementTrack ~= nil then
                    boardMovementTrack:Stop()
                end

                local boardMovementTrack2 = p9.boardMovementTrack

                if boardMovementTrack2 ~= nil then
                    boardMovementTrack2:Destroy()
                end

                p9.boardMovementTrack = AnimationUtil:playAnimation(p9.animationModel, GameAnimationUtil:getAssetId(AnimationType.HOVERBOARD_MOVEMENT))
            end
        end
    end))
    p9.animationModel = p9.hoverboard:WaitForChild("viphoverboard", 3)
end

function self.spinVertical(p12) -- line: 291
    -- upvalues: AnimationUtil (copy), Players (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy)
    local n1 = 0
    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    p12.spinning = true

    local v17 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HOVER_BOARD_JUMP))

    if v17 then
        task.delay(v17.Length, function() -- line: 300
            -- upvalues: p12 (copy)
            p12:setAnimationManually()
        end)
    end

    task.delay(0.2, function() -- line: 304
        -- upvalues: p12 (copy), n1 (ref), Character (copy), RunService (copy)
        local connection

        connection = RunService.Heartbeat:Connect(function(p13) -- line: 306
            -- upvalues: connection (ref), p12 (copy), n1 (ref), Character (copy)
            if n1 > 0.5 then
                p12.spinning = false
                connection:Disconnect()

                return nil
            end

            n1 += p13
            Character:PivotTo(Character.PrimaryPart.CFrame * CFrame.Angles(0, 0, 12.566370614359172 * p13))
        end)
    end)
end

function self.spinHorizontal(p14) -- line: 320
    -- upvalues: AnimationUtil (copy), Players (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy)
    local n2 = 0
    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    p14.spinning = true

    local v18 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HOVER_BOARD_JUMP))

    if v18 then
        task.delay(v18.Length, function() -- line: 329
            -- upvalues: p14 (copy)
            p14:setAnimationManually()
        end)
    end

    task.delay(0.2, function() -- line: 333
        -- upvalues: p14 (copy), n2 (ref), Character (copy), RunService (copy)
        local connection

        connection = RunService.Heartbeat:Connect(function(p15) -- line: 335
            -- upvalues: connection (ref), p14 (copy), n2 (ref), Character (copy)
            if n2 > 0.5 then
                p14.spinning = false
                connection:Disconnect()

                return nil
            end

            n2 += p15

            local v19 = p14.lastDirection > 0 and -1 or 1

            Character:PivotTo(Character.PrimaryPart.CFrame * CFrame.Angles(0, v19 * 3.141592653589793 * 4 * p15, 0))
        end)
    end)
end

function self.sideTrick(p16) -- line: 350
    -- upvalues: AnimationUtil (copy), Players (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy)
    local n3 = 0
    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    p16.spinning = true

    local v20 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HOVER_BOARD_JUMP))

    if v20 then
        task.delay(v20.Length, function() -- line: 359
            -- upvalues: p16 (copy)
            p16:setAnimationManually()
        end)
    end

    task.delay(0.2, function() -- line: 363
        -- upvalues: p16 (copy), n3 (ref), Character (copy), RunService (copy)
        local connection

        connection = RunService.Heartbeat:Connect(function(p17) -- line: 365
            -- upvalues: connection (ref), p16 (copy), n3 (ref), Character (copy)
            if n3 > 0.5 then
                connection:Disconnect()
                p16.spinning = false

                return nil
            end

            n3 += p17

            local v21 = p16.lastDirection > 0 and -1 or 1

            Character:PivotTo(Character.PrimaryPart.CFrame * CFrame.Angles(v21 * 3.141592653589793 * 4 * p17, 0, 0))
        end)
    end)
end

function self.SteppedUpdate(p18, p19) -- line: 380
    -- upvalues: KnitClient (copy), Players (copy), Workspace (copy), default2 (copy), t1 (copy)
    local character = p18.character

    if not (character and p18:isOwn()) or p18.spinning then
        return nil
    end

    local CFrame = p18.hoverboard.CFrame
    local CFramePosition = CFrame.Position
    local v22 = CFrame:VectorToObjectSpace(p18.hoverboard.AssemblyLinearVelocity)
    local v23, _, v24 = CFrame:ToOrientation()
    local Humanoid = character.Humanoid
    local MoveDirection = Humanoid.MoveDirection
    local v25 = -CFrame:VectorToObjectSpace(MoveDirection).X
    local LookVector = CFrame.LookVector
    local v26 = math.atan2(LookVector.Z, LookVector.X) + 1.5707963267948966
    local v27 = p18.hoverboard.AssemblyLinearVelocity * Vector3.new(1, 0, 1)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.AssemblyLinearVelocity.Magnitude
        end
    end

    local v28 = -math.sign(CFrame:VectorToObjectSpace(v27).X)
    local v29 = v27.Magnitude * v28

    p18.lastDirection = CFrame.LookVector:Dot(MoveDirection)

    local v31 = math.sin((os.clock() - 0) / 0.5) * 0.1 + 0 + 5
    local v33 = Vector3.new(0, -v31, 0)
    local t5 = {}
    local n4 = 0

    for v34, v35 in t1 do
        local _ = v34 - 1
        local v36 = Workspace:Raycast((CFrame * v35).Position, v33, p18.raycastParams)
        local Y = if v36 then v36.Position.Y else nil

        if Y ~= nil then
            n4 += 1
            t5[n4] = Y
        end
    end

    local v37, v38

    if #t5 > 0 then
        local function v39(p20, p21) -- line: 449
            if p21 < p20 then
                return p20
            end

            return p21
        end

        if #t5 == 0 then
            error("Attempted to call `ReadonlyArray.reduce()` on an empty array without an initialValue.")
        end

        local v40 = t5[1]

        for i = 2, #t5 do
            local v41 = t5[i]
            local _ = i - 1

            if not (v41 < v40) then
                v40 = v41
            end
        end

        v37 = p18.levitationPid:Calculate(p19, v40 + v31, CFramePosition.Y)

        local v43 = 1 - math.pow(1 - (1 - (0 + 1 * ((0.4 + 0.4 * ((CFramePosition.Y - v40 - 0) / (v31 - 0)) + (1 - (0.25 + 0.55 * ((v29 - 0) / 50))) - 0.65) / 0.9500000000000001))), 3)

        v38 = true
        p18.hoverAudioPlayer.PlaybackSpeed = v43
    else
        v38 = false
        v37 = 0
    end

    local Z2 = v22.Z
    local v44 = p18.counterDriftPid:Calculate(p19, 0, Z2)
    local v45 = 15 * v25
    local v46 = p18.pitchPid:Calculate(p19, v45, (math.deg(v24)))
    local v47 = CFrame:VectorToObjectSpace(MoveDirection) * Vector3.new(1, 0, 1)
    local v49 = math.atan2(v47.Z, -v47.X)
    local v50, v51

    if MoveDirection.Magnitude > 0.05 then
        local v53 = math.deg((v26 + v49 - v26 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793 + v26)

        v51 = p18.yawPid:Calculate(p19, v53, (math.deg(v26)))
        v50 = -1 + 2 * ((v49 - -3.141592653589793) / 6.283185307179586)
    else
        v51 = 0
        v50 = 0
    end

    local v54 = 25 * v50
    local v55 = p18.rollPid:Calculate(p19, v54, (math.deg(v23)))
    local v56 = -45 + 95 * ((v25 - -0.9) / 1.9)
    local v57 = p18.movePid:Calculate(p19, v56, v29)
    local v58 = 0 + 0.5 * ((math.abs(v29) - 0) / 50)

    p18.windAudioPlayer.Volume = v58

    local Jump = Humanoid.Jump
    local v59 = os.clock() - p18.lastJumpTimestamp >= 0.5 and Jump and v38
    local v60 = KnitClient.Controllers.SprintController:isSprinting()
    local Character2 = Players.LocalPlayer.Character

    if Character2 ~= nil then
        Character2 = Character2.PrimaryPart

        if Character2 ~= nil then
            Character2 = Character2.AssemblyLinearVelocity.Magnitude
        end
    end

    if not v59 or v60 and not (p18.largeJumpCooldown > Workspace:GetServerTimeNow()) then
        if v60 and v59 then
            p18.largeJumpCooldown = Workspace:GetServerTimeNow() + 3

            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            local v61 = if Character == nil then Character else Character.CFrame.LookVector.Unit * Vector3.new(1, 0, 1)
            local AssemblyMass = Character.AssemblyMass
            local v62 = v61 and (if AssemblyMass == 0 then AssemblyMass elseif AssemblyMass == AssemblyMass then AssemblyMass and Character2 else AssemblyMass)

            if v62 ~= 0 and v62 == v62 and v62 then
                local v63 = if v61 ~= nil then v61.Z else v61
                local v65 = Vector3.new(v63, v61.Y, -v61.X) * (25 * AssemblyMass) + Vector3.new(0, 1250, 0)

                default2.Client:Get("VipHoverBoardDash"):SendToServer({
                    direction = v65
                })
                p18.hoverboard:ApplyImpulse(v65)
                p18.lastJumpTimestamp = os.clock() + 1
            end
        end
    else
        p18.hoverboard:ApplyImpulse((Vector3.new(0, 1250, 0)))
        p18.lastJumpTimestamp = os.clock()
    end

    p18.worldSpaceForce.Force = Vector3.new(0, v37, 0)
    p18.localSpaceForce.Force = Vector3.new(-v57, 0, v44)
    p18.angularVelocity.AngularVelocity = Vector3.new(v55, v51, v46)
end

function self.setCharacterMassless(p22, p23) -- line: 577
    local character = p22.character

    if not character then
        return nil
    end

    for _, descendant in character:GetDescendants() do
        if descendant ~= p22.hoverboard and descendant:IsA("BasePart") then
            descendant.Massless = p23
        end
    end
end

function self.dismountHoverboard(_) -- line: 591
    -- upvalues: default2 (copy)
    default2.Client:Get("DismountVipHoverboard"):SendToServer()
end

function self.Destroy(p25) -- line: 594
    -- upvalues: default (copy)
    local character = p25.character

    if not (character and p25:isOwn()) then
        return nil
    end

    default.Debug("Local hoverboard destroyed")
    character.HumanoidRootPart.Anchored = false
    character.Humanoid:ChangeState(Enum.HumanoidStateType.Running)

    local hoverAudioPlayer = p25.hoverAudioPlayer

    if hoverAudioPlayer ~= nil then
        hoverAudioPlayer:Destroy()
    end

    local windAudioPlayer = p25.windAudioPlayer

    if windAudioPlayer ~= nil then
        windAudioPlayer:Destroy()
    end

    local maid = p25.maid

    if maid ~= nil then
        maid:DoCleaning()
    end

    local abilityButtonMaid = p25.abilityButtonMaid

    if abilityButtonMaid ~= nil then
        abilityButtonMaid:DoCleaning()
    end

    local movementTrack = p25.movementTrack

    if movementTrack ~= nil then
        movementTrack:Stop()
    end

    local movementTrack2 = p25.movementTrack

    if movementTrack2 ~= nil then
        movementTrack2:Destroy()
    end
end

function self.isOwn(p26) -- line: 628
    return p26.character ~= nil and p26.hoverboard.Parent == p26.character
end

function self.enableBeams(p27) -- line: 631
    p27.effectEnabled = true

    local beamEffects = p27.beamEffects

    local function v67(p28) -- line: 634
        p28.Enabled = true
    end

    for v68, v69 in beamEffects do
        local _ = v68 - 1

        v69.Enabled = true
    end
end

function self.disableBeams(p29) -- line: 641
    p29.effectEnabled = false

    local beamEffects = p29.beamEffects

    local function v70(p30) -- line: 644
        p30.Enabled = false
    end

    for v71, v72 in beamEffects do
        local _ = v71 - 1

        v72.Enabled = false
    end
end

function self.setAnimationManually(p31) -- line: 651
    -- upvalues: AnimationUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    local character = p31.character

    if not character then
        return nil
    end

    if character.Humanoid.MoveDirection.Magnitude == 0 then
        p31.moving = false

        local movementTrack = p31.movementTrack

        if movementTrack ~= nil then
            movementTrack:Stop()
        end

        local movementTrack2 = p31.movementTrack

        if movementTrack2 ~= nil then
            movementTrack2:Destroy()
        end

        p31.movementTrack = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HOVER_BOARD_IDLE))

        if p31.animationModel then
            local boardMovementTrack = p31.boardMovementTrack

            if boardMovementTrack ~= nil then
                boardMovementTrack:Stop()
            end

            local boardMovementTrack2 = p31.boardMovementTrack

            if boardMovementTrack2 ~= nil then
                boardMovementTrack2:Destroy()
            end

            p31.boardMovementTrack = AnimationUtil:playAnimation(p31.animationModel, GameAnimationUtil:getAssetId(AnimationType.HOVERBOARD_IDLE))
        end
    else
        p31.moving = true

        local movementTrack = p31.movementTrack

        if movementTrack ~= nil then
            movementTrack:Stop()
        end

        local movementTrack2 = p31.movementTrack

        if movementTrack2 ~= nil then
            movementTrack2:Destroy()
        end

        p31.movementTrack = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HOVER_BOARD_MOVE))

        if p31.animationModel then
            local boardMovementTrack = p31.boardMovementTrack

            if boardMovementTrack ~= nil then
                boardMovementTrack:Stop()
            end

            local boardMovementTrack2 = p31.boardMovementTrack

            if boardMovementTrack2 ~= nil then
                boardMovementTrack2:Destroy()
            end

            p31.boardMovementTrack = AnimationUtil:playAnimation(p31.animationModel, GameAnimationUtil:getAssetId(AnimationType.HOVERBOARD_MOVEMENT))
        end
    end
end

self.Tag = "VipHoverboard"

return self
