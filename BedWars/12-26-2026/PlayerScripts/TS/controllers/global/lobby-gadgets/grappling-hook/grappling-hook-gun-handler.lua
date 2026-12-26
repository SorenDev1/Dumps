-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ConstantManager, GameQueryUtil = out.ConstantManager, out.GameQueryUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "grappling-hook", "grappling-hook-util")
local GrapplingHookConst, GrapplingHookFunctions = v1.GrapplingHookConst, v1.GrapplingHookFunctions
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local v2 = ConstantManager.registerConstants(script, {
    FORCE_SCALAR = 400,
    RUNTIME_MULT = 0.12
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "GrapplingHookGunHandler"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: Maid (copy), HandKnitController (copy), GrapplingHookFunctions (copy)
    HandKnitController.constructor(p1)
    p1.Name = "GrapplingHookGunHandler"
    p1.grapplingHook = {
        state = GrapplingHookFunctions.UNEQUIPPED
    }
    p1.maid = Maid.new()
    p1.transitMaid = Maid.new()
    p1.shotId = ""
end

function self.KnitStart(p2) -- line: 52
    -- upvalues: Players (copy), ClientSyncEvents (copy), HandKnitController (copy), default2 (copy), SharedSyncEvents (copy)
    HandKnitController.KnitStart(p2)
    default2.Client:Get("CutGrappleLine"):Connect(function(_) -- line: 54
        -- upvalues: p2 (copy)
        p2.transitMaid:DoCleaning()
    end)
    SharedSyncEvents.HookFunctionSwapEvent:connect(function(p4) -- line: 57
        -- upvalues: p2 (copy), Players (copy)
        if p4.player ~= Players.LocalPlayer then
            return nil
        end

        p2.grapplingHook.state = p4.hookFunction
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p5) -- line: 63
        -- upvalues: p2 (copy), Players (copy)
        if p5.shooter ~= Players.LocalPlayer.Character then
            return nil
        end

        local launchData = p5.launchData

        if launchData ~= nil then
            launchData = launchData.shotId
        end

        p2.shotId = if launchData == nil then "" else launchData
    end)
end

function self.getHookState(p6) -- line: 78
    return p6.grapplingHook.state
end

function self.setHookState(p7, p8) -- line: 81
    p7.grapplingHook.state = p8
end

function self.isRelevantItem(_, p10) -- line: 84
    -- upvalues: ItemType (copy)
    return p10.itemType == ItemType.GRAPPLING_HOOK
end

function self.onEnable(p11, _, _) -- line: 87
    -- upvalues: Flamework (copy), Maid (copy), Players (copy), CooldownId (copy), GrapplingHookFunctions (copy), SharedSyncEvents (copy)
    p11.grapplingHook.state = GrapplingHookFunctions.HOOK_CHAMBERED
    SharedSyncEvents.HookFunctionSwapEvent:fire(Players.LocalPlayer, GrapplingHookFunctions.HOOK_CHAMBERED)
    p11.maid:GiveTask(function() -- line: 90
        -- upvalues: p11 (copy), Players (copy), GrapplingHookFunctions (copy), SharedSyncEvents (copy)
        p11.grapplingHook.state = GrapplingHookFunctions.UNEQUIPPED
        SharedSyncEvents.HookFunctionSwapEvent:fire(Players.LocalPlayer, GrapplingHookFunctions.UNEQUIPPED)
    end)
    p11:setupYield(function() -- line: 94
        -- upvalues: Flamework (copy), Maid (copy), CooldownId (copy)
        local v5 = Maid.new()

        v5:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.GRAPPLING_HOOK))

        return function() -- line: 97
            -- upvalues: v5 (copy)
            v5:DoCleaning()
        end
    end)

    return nil
end

function self.onDisable(p14) -- line: 103
    p14.maid:DoCleaning()

    return nil
end

function self.transit(p15, p16, p17, _) -- line: 107
    -- upvalues: default (copy), GameQueryUtil (copy), KnitClient (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), GrapplingHookConst (copy), v2 (copy)
    local v6 = p17
    local v7 = p17 + Vector3.new(0, 6, 0)

    v6 = v7

    if p16 ~= Players.LocalPlayer then
        return nil
    end

    local Character, Character2 = p16.Character, p16.Character

    if Character2 ~= nil then
        Character2 = Character2:FindFirstChild("Humanoid")
    end

    if not (Character and Character2) then
        return nil
    end

    local PrimaryPart = Character.PrimaryPart

    if PrimaryPart == nil then
        return nil
    end

    local v8 = PrimaryPart.AssemblyMass

    Character.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, 20, 0)

    if not GameQueryUtil:raycast(PrimaryPart.Position + Vector3.new(0, -5, 0), (Vector3.new(0, -100, 0))) and Character2:GetState() == Enum.HumanoidStateType.Freefall then
        Character.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, Workspace.Gravity / 3, 0)
    end

    local _ = (v7 - Character.PrimaryPart.Position).Magnitude
    local RootPart = Character2.RootPart
    local v10 = if RootPart == nil then RootPart else RootPart:WaitForChild("RootRigAttachment", 3)
    local v11 = not RootPart

    if not v11 then
        v11 = not (if v10 == nil then v10 else v10:IsA("Attachment"))
    end

    if v11 then
        default.Warn("[GrapplingHookGunHandler] RootRigAttachment was unavailable for " .. p16.Name .. ".")

        return nil
    end

    local v12 = make("VectorForce", {
        Name = "LiftForce",
        Force = Vector3.new(0, 0, 0),
        ApplyAtCenterOfMass = true,
        Parent = RootPart,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        Attachment0 = v10
    })
    local v13 = make("VectorForce", {
        Name = "SwivelForce",
        Force = Vector3.new(0, 0, 0),
        ApplyAtCenterOfMass = true,
        Parent = RootPart,
        RelativeTo = Enum.ActuatorRelativeTo.World,
        Attachment0 = v10
    })
    local v14 = make("BodyForce", {
        Name = "AntiGravity",
        Force = Vector3.new(0, 0, 0),
        Parent = PrimaryPart
    })
    local v15 = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
        constantSpeedMultiplier = GrapplingHookConst.SPEED
    })

    Character2:ChangeState(Enum.HumanoidStateType.Freefall)
    Character2.PlatformStand = true
    task.delay(0.1, function() -- line: 185
        -- upvalues: Character2 (ref)
        Character2.PlatformStand = false
    end)

    local n1 = 0.5
    local n2 = 0

    RunService:BindToRenderStep("GrappleHook", Enum.RenderPriority.Last.Value, function(p19) -- line: 190
        -- upvalues: v6 (ref), p16 (copy), Character (copy), Character2 (ref), v8 (ref), v12 (copy), v13 (copy), v14 (copy), n1 (ref), n2 (ref), GrapplingHookConst (copy), v2 (copy)
        n2 += p19

        local v17 = n1

        n1 = math.clamp(v17 - p19 / 0.5, 0, 0.5)

        local Character3 = p16.Character

        if Character3 ~= nil then
            Character3 = Character3.PrimaryPart

            if Character3 ~= nil then
                Character3 = Character3.Position
            end
        end

        if Character3 == nil then
            return nil
        end

        local Unit = (v6 - Character3).Unit
        local Character4 = p16.Character

        if Character4 ~= nil then
            Character4 = Character4.PrimaryPart

            if Character4 ~= nil then
                Character4 = Character4.AssemblyMass
            end
        end

        if Character4 == nil then
            Character4 = v8
        end

        v8 = Character4
        v12.Force = Unit * v2.FORCE_SCALAR * v8

        local MoveDirection = Character2.MoveDirection
        local v20 = (MoveDirection - Unit * MoveDirection:Dot(Unit)) * v2.FORCE_SCALAR
        local v21 = n1
        local v22 = v8

        v13.Force = v20 * v21 * v22 * 1.2
        v14.Force = GrapplingHookConst.FORCE_ADDITIVE * v8

        local PrimaryPart = Character.PrimaryPart
        local AssemblyLinearVelocity = Character.PrimaryPart.AssemblyLinearVelocity
        local v24 = Unit * 20
        local v26 = n2

        PrimaryPart.AssemblyLinearVelocity = AssemblyLinearVelocity:Lerp(v24, (math.clamp(v26 * v2.RUNTIME_MULT, 0, 1)))
    end)
    p15.transitMaid:GiveTask(function() -- line: 241
        -- upvalues: Character2 (ref), v12 (copy), v13 (copy), v14 (copy), v15 (copy), RunService (copy)
        RunService:UnbindFromRenderStep("GrappleHook")
        v12:Destroy()
        v13:Destroy()
        v14:Destroy()
        v15.Destroy()
        Character2:ChangeState(Enum.HumanoidStateType.Landed)
    end)
end

KnitClient.CreateController(self.new())

return {
    GrapplingHookGunHandler = self
}
