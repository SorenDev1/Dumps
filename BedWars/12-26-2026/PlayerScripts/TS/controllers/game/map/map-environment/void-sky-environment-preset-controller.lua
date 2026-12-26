-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local EnvironmentPreset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "environments", "map-environment-types").EnvironmentPreset
local SkyboxId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "skybox", "skybox-util").SkyboxId
local BaseEnvironmentPresetController = RuntimeLib.import(script, script.Parent, "base-environment-preset-controller").BaseEnvironmentPresetController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "VoidSkyEnvironmentPresetController"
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
    -- upvalues: EnvironmentPreset (copy), SkyboxId (copy), BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.constructor(p1, EnvironmentPreset.VoidSky, nil, nil, SkyboxId.Void)
    p1.Name = "VoidSkyEnvironmentPresetController"
end

function self.KnitStart(p2) -- line: 25
    -- upvalues: BaseEnvironmentPresetController (copy)
    BaseEnvironmentPresetController.KnitStart(p2)
end

function self.onEnable(_) -- line: 28
end

function self.onIntensityChanged(_, _) -- line: 30
end

function self.onDynamicEventStarted(_) -- line: 32
end

function self.onDynamicEventEnded(_) -- line: 34
end

KnitClient.CreateController(self.new())

return nil
