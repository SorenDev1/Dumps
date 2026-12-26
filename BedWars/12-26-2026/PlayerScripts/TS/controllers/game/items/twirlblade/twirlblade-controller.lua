-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "TwirlbladeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TwirlbladeController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Players (copy), KnitController (copy), AnimationType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("TwirlbladeSpin", function(p3) -- line: 32
        -- upvalues: AudioManager (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameSound (copy)
        if p3.executingPlayer == Players.LocalPlayer then
            AudioManager:playAudio(GameSound.TWIRLBLADE_SPIN)
            KnitClient2.Controllers.ViewmodelController:playAnimation(AnimationType.FP_TWIRLBLADE_ATTACK_SPIN)
        else
            AudioManager:playAudio(GameSound.TWIRLBLADE_SPIN, {
                position = p3.position
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
