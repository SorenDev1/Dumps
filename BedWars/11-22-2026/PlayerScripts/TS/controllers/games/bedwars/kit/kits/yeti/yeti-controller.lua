-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "YetiController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: AnimationType (copy), BedwarsKit (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.YETI, {
        sounds = {
            GameSound.BREAK_FROZEN_BLOCK,
            GameSound.YETI_ROAR
        },
        animations = { AnimationType.YETI_ROAR }
    })
    p1.Name = "YetiController"
end

function self.onKitLocalActivated(_, _) -- line: 31
end

function self.onKitLocalDeactivated(_) -- line: 33
end

function self.onKitReplicationActivated(_, _) -- line: 35
end

function self.onKitReplicationDeactivated(_) -- line: 37
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 39
end

function self.onAbilityUsed(_, p12, p13) -- line: 41
    -- upvalues: AbilityId (copy), AnimationType (copy), GameAnimationUtil (copy)
    if p13.ability ~= AbilityId.YETI_GLACIAL_ROAR then
        return nil
    end

    GameAnimationUtil:playAnimation(p12, AnimationType.YETI_ROAR)
end

KnitClient.CreateController(self.new())

return nil
