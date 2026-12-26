-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local BaseWeatherParticleController = RuntimeLib.import(script, script.Parent, "base-weather-particle-controller").BaseWeatherParticleController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 10
        return "SnowWeatherParticleController"
    end,
    __index = BaseWeatherParticleController
})

self.__index = self

function self.new(...) -- line: 16
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 20
    -- upvalues: ReplicatedStorage (copy), BaseWeatherParticleController (copy)
    BaseWeatherParticleController.constructor(p1, {
        rateMin = 20,
        rateMax = 400,
        followOffset = Vector3.new(0, 100, 0),
        particleDistance = 150,
        weatherAsset = ReplicatedStorage.Assets.Effects.SnowParticlePart,
        speedMinRange = NumberRange.new(8, 48),
        speedMaxRange = NumberRange.new(18, 55)
    })
    p1.Name = "SnowWeatherParticleController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: BaseWeatherParticleController (copy)
    BaseWeatherParticleController.KnitStart(p2)
end

function self.onEnable(_) -- line: 35
end

KnitClient.CreateController(self.new())

return nil
