-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "SurfBoardController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.SUMMER_WARS })
    p1.Name = "SurfBoardController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(_) -- line: 31
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), default (copy), GameSound (copy)
    default.Client:Get("SurfBoardBlock"):Connect(function(p4) -- line: 32
        -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), GameSound (copy)
        local Character = p4.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if not Character then
            return
        end

        KnitClient.Controllers.DamageIndicatorController:spawnDamageIndicator(Character, 1, {
            text = "Blocked!",
            color = Color3.fromRGB(0, 224, 255)
        })

        if p4.player == Players.LocalPlayer then
            AudioManager:playAudio(GameSound.VOID_AXE_HIT)
        else
            AudioManager:playAudio(GameSound.VOID_AXE_HIT, {
                position = Character
            })
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
