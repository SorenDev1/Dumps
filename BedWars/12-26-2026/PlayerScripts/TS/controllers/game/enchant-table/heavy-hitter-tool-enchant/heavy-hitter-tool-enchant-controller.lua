-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "HeavyHitterToolEnchantController"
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
    p1.Name = "HeavyHitterToolEnchantController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: BlockEngine (copy), RandomUtil (copy), AudioManager (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("HeavyHitterHit"):Connect(function(p3) -- line: 31
        -- upvalues: BlockEngine (copy), RandomUtil (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(RandomUtil.fromList(GameSound.HEAVY_HITTER_HIT_1, GameSound.HEAVY_HITTER_HIT_2, GameSound.HEAVY_HITTER_HIT_3), {
            volumeMultiplier = 0.8,
            position = BlockEngine:getWorldPosition(p3.blockPosition)
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
