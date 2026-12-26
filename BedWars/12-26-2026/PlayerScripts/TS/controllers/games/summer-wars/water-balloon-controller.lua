-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local WaterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "water-gun", "water-gun-util").WaterType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "WaterBalloonController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.SUMMER_WARS })
    p1.Name = "WaterBalloonController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(_) -- line: 34
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), WaterType (copy), default (copy), GameSound (copy)
    default.Client:Get("WaterBalloonExplosion"):Connect(function(p4) -- line: 35
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), WaterType (copy), GameSound (copy)
        local WaterBalloonEffect = ReplicatedStorage.Assets.Effects.WaterBalloonEffect

        if p4.waterType == WaterType.SLIME then
            WaterBalloonEffect = ReplicatedStorage.Assets.Effects.SlimeExplosion
        elseif p4.waterType == WaterType.FROSTY then
            WaterBalloonEffect = ReplicatedStorage.Assets.Effects.FrostWaterBalloonEffect
        end

        local clone = WaterBalloonEffect:Clone()

        print(clone.Name)
        clone.Parent = Workspace
        clone.Position = p4.position

        local Descendants = clone:GetDescendants()

        local function v3(p5) -- line: 47
            if p5:IsA("ParticleEmitter") then
                p5:Emit(15)
            end
        end

        for v4, v5 in Descendants do
            local _ = v4 - 1

            if v5:IsA("ParticleEmitter") then
                v5:Emit(15)
            end
        end

        AudioManager:playAudio(GameSound.INFERNAL_SURFER_LAND, {
            rollOffMinDistance = 110,
            rollOffMaxDistance = 220,
            position = p4.position
        })
        task.delay(1, function() -- line: 60
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
