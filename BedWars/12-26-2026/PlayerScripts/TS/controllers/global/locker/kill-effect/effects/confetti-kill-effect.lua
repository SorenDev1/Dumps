-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.AudioManager
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local KillEffect = RuntimeLib.import(script, script.Parent.Parent, "kill-effect").KillEffect
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "Anonymous"
    end,
    __index = KillEffect
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 29
    -- upvalues: KillEffect (copy)
    KillEffect.constructor(p1, ...)
end

function self.onKill(_, _, _, p5) -- line: 32
    -- upvalues: RuntimeLib (copy), default (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    local v3 = Maid.new()
    local v4 = make("Part", {
        Size = Vector3.new(1, 1, 1),
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        CFrame = p5,
        Parent = Workspace
    })

    v3:GiveTask(v4)
    GameQueryUtil:setQueryIgnored(v4, true)

    local v5 = ReplicatedStorage:WaitForChild("Assets", 10)

    if not v5 then
        default.Warn("[ConfettiKillEffect] Missing ReplicatedStorage.Assets")
        v3:DoCleaning()

        return v3
    end

    local v6 = v5:WaitForChild("Effects", 3)

    if not v6 then
        default.Warn("[ConfettiKillEffect] Missing ReplicatedStorage.Assets.Effects")
        v3:DoCleaning()

        return v3
    end

    local v7 = v6:WaitForChild("ConfettiParticle", 3)

    if not v7 then
        default.Warn("[ConfettiKillEffect] Missing ConfettiParticle effect")
        v3:DoCleaning()

        return v3
    end

    local clone = v7:Clone()

    clone.Enabled = false
    clone.Parent = v4
    v3:GiveTask(clone)
    v3:GiveTask(AudioManager:playAudio(GameSound.CONFETTI, {
        position = p5.Position,
        category = AudioCategory.COSMETICS
    }))
    RuntimeLib.Promise.defer(function() -- line: 70
        -- upvalues: clone (copy)
        local n1 = 0
        local v8 = false

        while true do
            if v8 then
                n1 += 1
            else
                v8 = true
            end

            if n1 < 5 then
                clone:Emit(20)
                continue
            end

            break
        end
    end)
    RuntimeLib.Promise.delay(4):andThen(function() -- line: 88
        -- upvalues: v4 (copy)
        v4:Destroy()
    end)

    return v3
end

return self
