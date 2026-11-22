-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "ChestAutoDepositController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ChestAutoDepositController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: AudioManager (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("TeamCrateAutoDepositServerToClient"):Connect(function(p3) -- line: 28
        -- upvalues: AudioManager (copy), GameSound (copy)
        local teamCratePosition = p3.teamCrate.Position

        if not teamCratePosition then
            return nil
        end

        local v3 = true

        task.delay(p3.duration, function() -- line: 34
            -- upvalues: v3 (ref)
            v3 = false
        end)

        while v3 do
            AudioManager:playAudio(GameSound.NEW_DIAMOND_PICKUP, {
                position = teamCratePosition
            })
            task.wait(0.2)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
