-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, AudioManager = out.GameQueryUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "BubblesKillEffect"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 27
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, ...)
end

function self.onKill(_, _, _, p5) -- line: 30
    -- upvalues: RuntimeLib (copy), default (copy), GameQueryUtil (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    local v3 = Maid.new()
    local clone = ReplicatedStorage.Assets.Effects.BubbleParticle:Clone()

    GameQueryUtil:setQueryIgnored(clone, true)
    clone.Transparency = 1
    clone.CFrame = p5
    clone.Parent = Workspace
    v3:GiveTask(clone)

    local v4 = clone:WaitForChild("Attachment", 3)

    if not v4 then
        default.Warn("[BubblesKillEffect] Missing Attachment on BubbleParticle effect")
        v3:DoCleaning()

        return v3
    end

    local v5 = v4:WaitForChild("Bubbles", 3)

    if not v5 then
        default.Warn("[BubblesKillEffect] Missing Bubbles emitter on BubbleParticle effect")
        v3:DoCleaning()

        return v3
    end

    v5.Enabled = false
    v3:GiveTask(v5)
    v3:GiveTask(AudioManager:playAudio(GameSound.BUBBLE_KILL_EFFECT, {
        position = p5.Position
    }))
    RuntimeLib.Promise.defer(function() -- line: 56
        -- upvalues: v5 (copy)
        local n1 = 0
        local v6 = false

        while true do
            if v6 then
                n1 += 1
            else
                v6 = true
            end

            if n1 < 5 then
                v5:Emit(10)
                continue
            end

            break
        end
    end)
    RuntimeLib.Promise.delay(4):andThen(function() -- line: 74
        -- upvalues: clone (copy)
        clone:Destroy()
    end)

    return v3
end

return self
