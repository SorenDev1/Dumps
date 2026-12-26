-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "SpearImpactController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "SpearImpactController"
    p1.random = Random.new()
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("SpearImpactEffect", function(p3) -- line: 32
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), Maid (copy), GameSound (copy)
        Maid.new()
        AudioManager:playAudio(GameSound.SPEAR_HIT, {
            rollOffMaxDistance = 100,
            position = p3.position,
            category = AudioCategory.COSMETICS
        })
        KnitClient.Controllers.LightningController:createExplosion({
            explosionType = "spearExplosion",
            position = p3.position
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
