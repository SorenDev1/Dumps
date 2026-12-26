-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local CollectionTagAdded = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").CollectionTagAdded
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "DuckController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DuckController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: CollectionTagAdded (copy), KnitClient2 (copy), KnitController (copy), MonsterType (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    CollectionTagAdded("Monster", function(p3) -- line: 30
        -- upvalues: KnitClient2 (copy), MonsterType (copy), GameSound (copy)
        if p3:GetAttribute("MonsterType") == MonsterType.DUCK then
            task.spawn(function() -- line: 32
                -- upvalues: p3 (copy), KnitClient2 (copy), GameSound (copy)
                KnitClient2.Controllers.FootstepsController:hookCharacter(nil, p3, {
                    walk = {
                        GameSound.DUCK_FOOTSTEP_1,
                        GameSound.DUCK_FOOTSTEP_2,
                        GameSound.DUCK_FOOTSTEP_3
                    },
                    run = {
                        GameSound.DUCK_FOOTSTEP_1,
                        GameSound.DUCK_FOOTSTEP_2,
                        GameSound.DUCK_FOOTSTEP_3
                    }
                })
            end)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
