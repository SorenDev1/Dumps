-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    GameSound.ROCK_CRUMBLE_1,
    GameSound.ROCK_CRUMBLE_2,
    GameSound.ROCK_CRUMBLE_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "BlockDecayController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BlockDecayController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: RandomUtil (copy), AudioManager (copy), KnitController (copy), default (copy), t1 (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("RandomNearbyBlockDecaySound"):Connect(function(p3) -- line: 31
        -- upvalues: RandomUtil (copy), AudioManager (copy), t1 (copy)
        AudioManager:playAudio(RandomUtil.fromList(unpack(t1)), {
            volumeMultiplier = 0.5,
            position = p3.position
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
