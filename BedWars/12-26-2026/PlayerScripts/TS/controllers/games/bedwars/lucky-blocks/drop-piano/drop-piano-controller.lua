-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local DropPianoConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "drop-piano", "drop-piano-constants").DropPianoConstants
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "DropPianoController"
    end
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: Maid (copy)
    p1.maid = Maid.new()
end

function self.onStart(p2) -- line: 30
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), DropPianoConstants (copy), default (copy), GameSound (copy)
    default.Client:OnEvent("DropPiano", function(p3) -- line: 31
        -- upvalues: p2 (copy), AudioManager (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), DropPianoConstants (copy), GameSound (copy)
        local DROP_DURATION = DropPianoConstants.DROP_DURATION
        local target = p3.target

        if not (target and target.Character and target.Character.PrimaryPart) then
            return nil
        end

        local PrimaryPartPosition = target.Character.PrimaryPart.Position
        local clone = ReplicatedStorage.Assets.Misc.Piano:Clone()

        clone.Parent = Workspace

        local v3 = CFrame.new(PrimaryPartPosition + Vector3.new(0, 100, 0))

        clone:PivotTo(v3)

        local v4 = AudioManager:playAudio(GameSound.SLIDE_WHISTLE_FALLING, {
            fadeInTime = 0.2
        })

        if v4 then
            AudioManager:tweenAudioVolume(v4, 3, DropPianoConstants.DROP_DURATION)
        end

        p2.maid:GiveTask(function() -- line: 51
            -- upvalues: v4 (copy)
            if v4 then
                v4:Destroy()
            end
        end)

        local n1 = 0

        p2.maid:GiveTask(RunService.Heartbeat:Connect(function(p4) -- line: 57
            -- upvalues: DROP_DURATION (copy), target (copy), clone (copy), v3 (copy), n1 (ref), p2 (copy)
            n1 += p4

            if not clone.Parent then
                p2.maid:DoCleaning()

                return nil
            end

            if not (target and target.Character and target.Character.PrimaryPart) then
                return nil
            end

            local v7 = v3:Lerp(target.Character.PrimaryPart.CFrame, (math.clamp(n1 / DROP_DURATION, 0, 1)))

            clone:PivotTo(v7)

            if n1 >= DROP_DURATION then
                p2:crashPiano(clone, v7.Position)

                return nil
            end
        end))
    end)
end

function self.crashPiano(p5, p6, p7) -- line: 77
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    p5.maid:DoCleaning()

    for _, descendant in p6:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = false
            descendant:ApplyImpulse(Vector3.new(2, 6, 2) * descendant.Mass)
            descendant.CanCollide = true
            descendant.CollisionGroup = "Players"
        end
    end

    task.delay(1, function() -- line: 90
        -- upvalues: p6 (copy)
        p6:Destroy()
    end)

    local clone = ReplicatedStorage.Assets.Effects.LandmineExplosion:Clone()

    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        sizeMultiplier = 3
    })
    AudioManager:playAudio(GameSound.PIANO_CRASH, {
        rollOffMaxDistance = 300,
        position = p7
    })
    clone.CFrame = CFrame.new(p7)
    task.delay(0.7, function() -- line: 104
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

Reflect.defineMetadata(self, "identifier", "client/controllers/games/bedwars/lucky-blocks/drop-piano/drop-piano-controller@DropPianoController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    default = self
}
