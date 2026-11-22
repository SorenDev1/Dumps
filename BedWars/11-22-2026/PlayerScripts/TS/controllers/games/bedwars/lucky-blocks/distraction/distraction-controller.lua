-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local DistractionWrapper = RuntimeLib.import(script, script.Parent, "distraction").DistractionWrapper
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "DistractionController"
    end
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 23
end

function self.onStart(_) -- line: 25
    -- upvalues: AudioManager (copy), src (copy), Players (copy), default (copy), GameSound (copy), DistractionWrapper (copy)
    default.Client:Get("Distraction"):Connect(function(p3) -- line: 26
        -- upvalues: AudioManager (copy), src (copy), Players (copy), GameSound (copy), DistractionWrapper (copy)
        AudioManager:playAudio(GameSound.TV_STATIC)
        AudioManager:playAudio(GameSound.TURRET_ON)

        local v3 = src.mount(src.createElement(DistractionWrapper), Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"))

        task.delay(p3.length, function() -- line: 30
            -- upvalues: v3 (copy), AudioManager (copy), src (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.TV_STATIC)
            AudioManager:playAudio(GameSound.TURRET_OFF)
            src.unmount(v3)
        end)
    end)
end

Reflect.defineMetadata(self, "identifier", "client/controllers/games/bedwars/lucky-blocks/distraction/distraction-controller@DistractionController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    default = self
}
