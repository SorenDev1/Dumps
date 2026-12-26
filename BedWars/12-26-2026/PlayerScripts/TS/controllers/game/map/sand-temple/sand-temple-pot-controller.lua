-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "SandTemplePotController"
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
    p1.Name = "SandTemplePotController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: AudioManager (copy), KnitClient (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("PotBreak"):Connect(function(p3) -- line: 28
        -- upvalues: AudioManager (copy), KnitClient (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.POT_BREAK, {
            rollOffMinDistance = 30,
            rollOffMaxDistance = 120,
            position = p3.potPosition,
            playbackSpeedMultiplier = 0.95 + math.random() * 0.1
        })

        local n1 = 0
        local v3 = false

        while true do
            if v3 then
                n1 += 1
            else
                v3 = true
            end

            if n1 < 4 then
                KnitClient.Controllers.BlockDebrisController:createDebris(p3.potPosition, p3.potColor, (Vector3.new(0, 0, 0)))
                continue
            end

            break
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
