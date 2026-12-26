-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local EnvironmentPreset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "map-environment-types").EnvironmentPreset
local WinterEnvironment = RuntimeLib.import(script, script.Parent.Parent, "lighting-environments", "winter-environment").WinterEnvironment
local BaseEnvironmentPresetController = RuntimeLib.import(script, script.Parent, "base-environment-preset-controller").BaseEnvironmentPresetController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "WinterSkyEnvironmentPresetController"
    end,
    __index = BaseEnvironmentPresetController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: EnvironmentPreset (copy), WinterEnvironment (copy), BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.constructor(p1, EnvironmentPreset.WinterSky, {
        Sky = WinterEnvironment.Sky
    })
    p1.Name = "WinterSkyEnvironmentPresetController"
end

function self.onEnable(_) -- line: 27
end

function self.onIntensityChanged(_, _) -- line: 29
end

function self.onDynamicEventStarted(_) -- line: 31
end

function self.onDynamicEventEnded(_) -- line: 33
end

KnitClient.CreateController(self.new())

return nil
