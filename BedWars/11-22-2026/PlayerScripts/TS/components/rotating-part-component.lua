-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "attribute-config")
local Attribute = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").Attribute
local RotationSpeed = Attribute.new("RotationSpeed", t.optional(t.number))
local RotationDirection = Attribute.new("RotationDirection", t.optional(t.string))
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "RotatingPartComponent"
    end
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 25
    -- upvalues: v1 (copy), RotationSpeed (copy), RotationDirection (copy)
    p1.instance = p2
    p1.lastHeartbeat = os.clock()

    if not p2:IsA("BasePart") then
        error("RotatingObjects must be of class BasePart")
    end

    p1.config = v1.new(p2, { RotationSpeed, RotationDirection })
end

function self.HeartbeatUpdate(p3) -- line: 33
    local elapsed = os.clock()
    local v4 = elapsed - p3.lastHeartbeat

    p3.lastHeartbeat = elapsed

    local RotationSpeed = p3.config.Values.RotationSpeed

    if RotationSpeed == nil then
        RotationSpeed = 10
    end

    local RotationDirection = p3.config.Values.RotationDirection

    if RotationDirection ~= nil then
        RotationDirection = string.lower(RotationDirection)
    end

    if RotationDirection == "x" then
        p3.instance:PivotTo(p3.instance:GetPivot() * CFrame.Angles(math.rad(RotationSpeed * v4), 0, 0))
    elseif RotationDirection == "y" then
        p3.instance:PivotTo(p3.instance:GetPivot() * CFrame.Angles(0, math.rad(RotationSpeed * v4), 0))
    else
        if RotationDirection == "z" then
        end

        p3.instance:PivotTo(p3.instance:GetPivot() * CFrame.Angles(0, 0, (math.rad(RotationSpeed * v4))))
    end
end

function self.Destroy(_) -- line: 78
end

self.Tag = "RotatingPart"

return self
