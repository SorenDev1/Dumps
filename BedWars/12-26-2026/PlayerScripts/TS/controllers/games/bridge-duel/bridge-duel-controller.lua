-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "BridgeDuelController"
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
    GameKnitController.constructor(p1, { GameType.BRIDGE_DUEL })
    p1.Name = "BridgeDuelController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: AudioManager (copy), KnitClient (copy), GameKnitController (copy), FireworkType (copy), default (copy), GameSound (copy)
    GameKnitController.KnitStart(p2)
    default.Client:Get("BigHammerHitPlayer"):Connect(function(p3) -- line: 30
        local player = p3.player

        if player ~= nil then
            player = player.Character

            if player ~= nil then
                player = player.PrimaryPart
            end
        end

        if not player then
            return nil
        end

        player:ApplyImpulse(p3.impulse)
    end)
    default.Client:Get("BridgeDuelTouchdownEffects"):Connect(function(p4) -- line: 45
        -- upvalues: AudioManager (copy), KnitClient (copy), FireworkType (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.BRIDGE_DUEL_CHEER)

        local n1 = 0
        local v3 = false

        while true do
            if v3 then
                n1 += 1
            else
                v3 = true
            end

            if n1 < 5 then
                local v4 = (math.random() - 0.5) * 100
                local v5 = math.random() * 75 + 50
                local v6 = (math.random() - 0.5) * 100
                local v10 = Vector3.new(p4.position.X + v4, p4.position.Y + v5, p4.position.Z + v6)
                local v11 = math.random(1, 4)

                KnitClient.Controllers.FireworkController:playFireworkEffect(v10, FireworkType.NORMAL, {
                    volumeMultiplier = 0.6,
                    popSoundPlaybackSpeedMultiplier = 1,
                    sizeMultiplier = v11,
                    color = p4.color
                })
                task.wait(1)
                continue
            end

            break
        end
    end)
end

function self.onGameInit(_) -- line: 78
end

KnitClient.CreateController(self.new())

return nil
