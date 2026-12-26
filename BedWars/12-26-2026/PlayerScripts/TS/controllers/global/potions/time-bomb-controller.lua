-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "TimeBombController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TimeBombController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: AudioManager (copy), KnitClient (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:WaitFor("ActivateTimeBomb"):andThen(function(p3) -- line: 29
        -- upvalues: AudioManager (copy), KnitClient (copy), GameSound (copy)
        p3:Connect(function(p4) -- line: 30
            -- upvalues: AudioManager (copy), KnitClient (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
                rollOffMaxDistance = 220,
                position = p4.position
            })
            KnitClient.Controllers.ExplosionController:playExplodeEffect(p4.position, 1, {})
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
