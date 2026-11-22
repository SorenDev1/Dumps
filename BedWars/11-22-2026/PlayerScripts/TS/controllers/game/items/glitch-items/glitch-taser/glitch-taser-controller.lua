-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "GlitchTaserController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GlitchTaserController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("Tase", function(p3) -- line: 27
        -- upvalues: p2 (copy)
        p2:taseSelf(p3.duration)
    end)
end

function self.taseSelf(_, p5) -- line: 31
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character

    if not Character then
        return
    end

    Character.Humanoid:ChangeState(Enum.HumanoidStateType.Physics)
    Character.HumanoidRootPart:ApplyAngularImpulse(Vector3.new(math.random(-30, 30), math.random(-30, 30), math.random(-30, 30)) * Character.HumanoidRootPart.AssemblyMass)
    task.delay(p5, function() -- line: 39
        -- upvalues: Character (copy)
        Character.Humanoid:ChangeState(Enum.HumanoidStateType.Running)
    end)
end

KnitClient.CreateController(self.new())

return nil
