-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "Anonymous"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 26
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, ...)
end

function self.onKill(_, _, _, p5) -- line: 29
    -- upvalues: RuntimeLib (copy), GameQueryUtil (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    local v3 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.HeartParticle:Clone()

    GameQueryUtil:setQueryIgnored(clone, true)
    clone.CFrame = p5
    clone.Parent = Workspace
    v3:GiveTask(clone)
    v3:GiveTask(AudioManager:playAudio(GameSound.HEART, {
        position = p5.Position
    }))

    local v4 = RuntimeLib.Promise.defer(function() -- line: 39
        -- upvalues: clone (copy)
        local n1 = 0
        local v5 = false

        while true do
            if v5 then
                n1 += 1
            else
                v5 = true
            end

            if n1 < 5 then
                clone.Attachment.Heart:Emit(10)
                clone.Attachment.Glow:Emit(10)
                continue
            end

            break
        end
    end)

    v3:GiveTask(function() -- line: 57
        -- upvalues: v4 (copy)
        return v4:cancel()
    end)
    RuntimeLib.Promise.delay(4):andThen(function() -- line: 61
        -- upvalues: v3 (copy)
        v3:DoCleaning()
    end)

    return v3
end

return self
