-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local t = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "t", "lib", "ts").t
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "attribute-config")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "typesafe-attributes").Attribute.new("RotationSpeed", t.number)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "RotatingObjectComponent"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2) -- line: 19
    -- upvalues: v1 (copy), v2 (copy)
    p1.instance = p2
    p1.lastHeartbeat = os.clock()

    if not p2:IsA("Model") then
        error("RotatingObjects must be of class Model")
    end

    p1.config = v1.new(p2, { v2 })
end

function self.HeartbeatUpdate(p3) -- line: 27
    if p3.instance.PrimaryPart == nil then
        return
    end

    local elapsed = os.clock()
    local v5 = elapsed - p3.lastHeartbeat

    p3.lastHeartbeat = elapsed
    p3.instance:PivotTo(p3.instance:GetPrimaryPartCFrame() * CFrame.Angles(0, math.rad(p3.config.Values.RotationSpeed * v5), 0))
end

function self.Destroy(_) -- line: 39
end

self.Tag = "RotatingObject"

return self
