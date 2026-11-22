-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, UserInputService = services.Players, services.RunService, services.UserInputService
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local SummerWarsWaterAttr = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "attributes").SummerWarsWaterAttr
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "SummerWarsController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.SUMMER_WARS })
    p1.Name = "SummerWarsController"
    p1.lastWaterSwimUpRequest = 0
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 38
    -- upvalues: WatchCharacter (copy), KnitClient (copy), Players (copy), RunService (copy), UserInputService (copy), SummerWarsWaterAttr (copy)
    UserInputService.JumpRequest:Connect(function() -- line: 39
        -- upvalues: p3 (copy)
        p3.lastWaterSwimUpRequest = os.clock()
    end)
    WatchCharacter(function(p4, p5, p6) -- line: 42
        -- upvalues: p3 (copy), KnitClient (copy), Players (copy), RunService (copy), SummerWarsWaterAttr (copy)
        if p4 ~= Players.LocalPlayer then
            return nil
        end

        local function v3() -- line: 46
            -- upvalues: p5 (copy), p3 (copy), KnitClient (copy), SummerWarsWaterAttr (copy)
            if p5:GetAttribute(SummerWarsWaterAttr.Name) == true then
                if not p3.waterSwimSpeedModifier then
                    p3.waterSwimSpeedModifier = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                        moveSpeedMultiplier = 0.675
                    })
                end

                return nil
            end

            local waterSwimSpeedModifier = p3.waterSwimSpeedModifier

            if waterSwimSpeedModifier ~= nil then
                waterSwimSpeedModifier:Destroy()
            end

            p3.waterSwimSpeedModifier = nil
        end

        p6:GiveTask(p5:GetAttributeChangedSignal(SummerWarsWaterAttr.Name):Connect(v3))
        p6:GiveTask(function() -- line: 63
            -- upvalues: p3 (copy)
            local waterSwimSpeedModifier = p3.waterSwimSpeedModifier

            if waterSwimSpeedModifier ~= nil then
                waterSwimSpeedModifier:Destroy()
            end

            p3.waterSwimSpeedModifier = nil
        end)
        p6:GiveTask(RunService.Heartbeat:Connect(function() -- line: 70
            -- upvalues: p5 (copy), p3 (copy)
            p3:applyWaterSwimUpAssist(p5)
        end))
        v3()
    end)
end

function self.applyWaterSwimUpAssist(p7, p8) -- line: 76
    -- upvalues: SummerWarsWaterAttr (copy)
    if p8:GetAttribute(SummerWarsWaterAttr.Name) ~= true then
        return nil
    end

    local Humanoid = p8:FindFirstChildOfClass("Humanoid")

    if not Humanoid or Humanoid:GetState() ~= Enum.HumanoidStateType.Swimming then
        return nil
    end

    local PrimaryPart = p8.PrimaryPart

    if not PrimaryPart then
        return nil
    end

    local AssemblyLinearVelocity = PrimaryPart.AssemblyLinearVelocity

    if AssemblyLinearVelocity.Y < -4 then
        PrimaryPart.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity.X, -4, AssemblyLinearVelocity.Z)
    end

    local v4 = os.clock() - p7.lastWaterSwimUpRequest <= 0.25

    if not (Humanoid.Jump or v4) then
        return nil
    end

    local AssemblyLinearVelocity2 = PrimaryPart.AssemblyLinearVelocity

    if AssemblyLinearVelocity2.Y >= 14 then
        return nil
    end

    PrimaryPart.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity2.X, 14, AssemblyLinearVelocity2.Z)
end

KnitClient.CreateController(self.new())

return nil
