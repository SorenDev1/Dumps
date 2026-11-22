-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local RunService, Workspace = services.RunService, services.Workspace
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "BallDropUtil"
    end
})

self.__index = self

function self.new(...) -- line: 15
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 19
end

function self.getTimeToNextBallDropSec(_) -- line: 21
    -- upvalues: RunService (copy), Workspace (copy), PlaceUtil (copy)
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v3 = if PlaceUtil.isStaging() or RunService:IsStudio() then 60 else 3600
    local v4 = if PlaceUtil.isStaging() or RunService:IsStudio() then 1766005190 else 1767142790

    while v4 <= ServerTimeNow do
        v4 += v3
    end

    return v4 - ServerTimeNow
end

self.isEnabled = false

return {
    BallDropUtil = self
}
