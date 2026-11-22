-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, Workspace = services.Players, services.Workspace
local draw = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "draw")
local pid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "pid")
local LocalPlayer = Players.LocalPlayer
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "LevitatorComponent"
    end
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 23
    -- upvalues: make (copy), Workspace (copy), draw (copy), pid (copy), LocalPlayer (copy)
    p1.levitator = p2
    p1.debugRay = draw.ray(Ray.new())
    p1.levitationPid = pid.new(0, 1000, 100, 7, 0)

    local Parent = p2.Parent

    if Parent ~= nil then
        Parent = Parent.Parent
    end

    if Parent ~= LocalPlayer.Character then
        return nil
    end

    local v3 = RaycastParams.new()

    v3.FilterDescendantsInstances = { Workspace:FindFirstChild("Map") }
    v3.FilterType = Enum.RaycastFilterType.Whitelist
    p1.raycastParams = v3
    p1.vectorForce = make("VectorForce", {
        Parent = p2,
        Attachment0 = make("Attachment", {
            Parent = p2
        })
    })
    p1.levitationPid:Debug("LevitationPid", Workspace)
end

function self.SteppedUpdate(p3, p4) -- line: 48
    -- upvalues: Workspace (copy), draw (copy)
    local v5 = p3.levitator.Position + Vector3.new(0, 0.1, 0)
    local v6 = Ray.new(v5, (Vector3.new(0, -4, 0)))

    draw.updateRay(p3.debugRay, v6)

    local v7 = Workspace:Raycast(v5, Vector3.new(0, -4, 0), p3.raycastParams)
    local v8 = 0

    if v7 then
        local Position = v7.Position

        v8 = p3.levitationPid:Calculate(p4, Position.Y + 4, v5.Y)
    end

    p3.vectorForce.Force = Vector3.new(0, v8, 0)
end

function self.Destroy(_) -- line: 69
end

return self
