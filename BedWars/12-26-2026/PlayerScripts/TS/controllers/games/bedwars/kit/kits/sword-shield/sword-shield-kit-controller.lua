-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "SwordShieldKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: BedwarsKit (copy), GameSound (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.SWORD_SHIELD, {
        sounds = {
            GameSound.WOOD_SHIELD_BREAK,
            GameSound.WOOD_SHIELD_REACTIVE,
            GameSound.STONE_SHIELD_BREAK,
            GameSound.STONE_SHIELD_REACTIVE,
            GameSound.IRON_SHIELD_BREAK,
            GameSound.IRON_SHIELD_REACTIVE,
            GameSound.DIAMOND_SHIELD_BREAK,
            GameSound.DIAMOND_SHIELD_REACTIVE,
            GameSound.EMERALD_SHIELD_BREAK,
            GameSound.EMERALD_SHIELD_REACTIVE
        }
    })
    p1.Name = "SwordShieldKitController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 30
end

function self.onKitLocalDeactivated(_) -- line: 32
end

function self.onKitReplicationActivated(_, _) -- line: 34
end

function self.onKitReplicationDeactivated(_) -- line: 36
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 38
end

function self.onAbilityUsed(_, _, _) -- line: 40
end

KnitClient.CreateController(self.new())

return nil
