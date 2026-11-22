-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "MazeEnemyController"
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
    p1.Name = "MazeEnemyController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), KnitClient2 (copy), CollectionService (copy), KnitController (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p3) -- line: 32
        -- upvalues: AudioManager (copy), CollectionService (copy), GameSound (copy)
        if not CollectionService:HasTag(p3.entityInstance, "MazeEnemy") then
            return nil
        end

        AudioManager:playAudio(GameSound.SKELETON_DEATH, {
            position = p3.cframe.Position
        })

        local Descendants = p3.entityInstance:GetDescendants()

        local function v3(p4) -- line: 40
            if p4:IsA("ParticleEmitter") then
                p4.Enabled = false
            end
        end

        for v4, v5 in Descendants do
            local _ = v4 - 1

            if v5:IsA("ParticleEmitter") then
                v5.Enabled = false
            end
        end
    end)
    WatchCollectionTag("MazeEnemy", function(p5) -- line: 50
        -- upvalues: KnitClient2 (copy), GameSound (copy)
        if not p5:IsA("Model") then
            return nil
        end

        KnitClient2.Controllers.FootstepsController:hookCharacter(nil, p5, {
            walk = {
                GameSound.SKELETON_FOOTSTEP_1,
                GameSound.SKELETON_FOOTSTEP_2,
                GameSound.SKELETON_FOOTSTEP_3,
                GameSound.SKELETON_FOOTSTEP_4
            },
            run = {
                GameSound.SKELETON_FOOTSTEP_1,
                GameSound.SKELETON_FOOTSTEP_2,
                GameSound.SKELETON_FOOTSTEP_3,
                GameSound.SKELETON_FOOTSTEP_4
            }
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
