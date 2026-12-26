-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService = services.Players, services.RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ConfigType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType
local getConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-util").getConfig
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "CharacterPhysicsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 24
    -- upvalues: KnitController (copy), ConfigType (copy), getConfig (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "CharacterPhysicsController"
    p1.maxFallSpeed = getConfig(ConfigType.TerminalFallSpeed)
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: Players (copy), RunService (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    RunService.Heartbeat:Connect(function() -- line: 31
        -- upvalues: p2 (copy), Players (copy)
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if not Character then
            return nil
        end

        local AssemblyLinearVelocity = Character.AssemblyLinearVelocity
        local v3 = -p2.maxFallSpeed

        if v3 <= AssemblyLinearVelocity.Y then
            return nil
        end

        Character.AssemblyLinearVelocity = Vector3.new(AssemblyLinearVelocity.X, v3, AssemblyLinearVelocity.Z)
    end)
end

KnitClient.CreateController(self.new())

return nil
