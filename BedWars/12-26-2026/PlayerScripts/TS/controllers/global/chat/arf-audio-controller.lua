-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "ArfController"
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
    p1.Name = "ArfController"
end

function self.KnitStart(p2) -- line: 26
    -- upvalues: AudioManager (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)

    local elapsed = os.clock()

    default.Client:Get("ArfChatMessage"):Connect(function(p3) -- line: 29
        -- upvalues: elapsed (ref), AudioManager (copy), GameSound (copy)
        local Character = p3.Character

        if Character ~= nil then
            Character = Character:GetPivot().Position
        end

        if not Character or os.clock() - elapsed < 0.5 then
            return nil
        end

        elapsed = os.clock()
        task.delay(0.3, function() -- line: 42
            -- upvalues: Character (ref), AudioManager (copy), GameSound (copy)
            print(32)
            AudioManager:playAudio(GameSound.VOICE_ARF, {
                position = Character
            })
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
