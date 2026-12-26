-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local SoundTestApp = RuntimeLib.import(script, script.Parent, "sound-test-app").SoundTestApp
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "SoundTestController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SoundTestController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: Flamework (copy), v1 (copy), KnitController (copy), default (copy), GameSound (copy), SoundTestApp (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("OpenSoundTest"):Connect(function() -- line: 30
        -- upvalues: Flamework (copy), v1 (copy), GameSound (copy), SoundTestApp (copy)
        local v4 = v1.keys(GameSound)
        local v5 = v1.values(GameSound)
        local v7 = table.create(#v4)

        for v8, v9 in v4 do
            local v10 = v8 - 1

            v7[v8] = {
                Key = tostring(v9),
                AssetId = v5[v10 + 1]
            }
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
            appId = "SoundTestApp",
            app = SoundTestApp
        }, {
            SoundMap = v7
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
