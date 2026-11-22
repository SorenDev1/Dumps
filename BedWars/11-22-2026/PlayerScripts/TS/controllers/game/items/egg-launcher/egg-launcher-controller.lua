-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "EggLauncherController"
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
    p1.Name = "EggLauncherController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("EggExplode"):Connect(function(p3) -- line: 32
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        local clone = ReplicatedStorage.Assets.Effects.EggExplosion:Clone()

        clone.Parent = Workspace
        clone.Position = p3.position
        AudioManager:playAudio(GameSound.GLUE_ENCHANT_01, {
            rollOffMaxDistance = 220,
            volumeMultiplier = 2,
            position = p3.position
        })
        AudioManager:playAudio(GameSound.EGG_EXPLOSION, {
            rollOffMaxDistance = 220,
            position = p3.position
        })

        local Descendants = clone:GetDescendants()

        local function v3(p4) -- line: 46
            if p4:IsA("ParticleEmitter") then
                p4:Emit(30)
            end
        end

        for v4, v5 in Descendants do
            local _ = v4 - 1

            if v5:IsA("ParticleEmitter") then
                v5:Emit(30)
            end
        end

        local v6 = false
        local n1 = 0

        while true do
            if v6 then
                n1 += 1
            else
                v6 = true
            end

            if n1 < math.random() * 2 + 3 then
                task.spawn(function() -- line: 67
                    -- upvalues: p3 (copy), ReplicatedStorage (copy), Workspace (copy)
                    local clone = ReplicatedStorage.Assets.Effects.EasterEggDebris:Clone()

                    clone.Parent = Workspace
                    clone.Position = p3.position

                    local v7 = math.random() * 3.141592653589793 * 2

                    clone:ApplyImpulse(Vector3.new(math.cos(v7) * 20, 50, math.sin(v7) * 20) * clone.Mass)
                    task.wait(1)
                    clone:Destroy()
                end)
                continue
            end

            break
        end

        task.delay(1, function() -- line: 81
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
    ClientSyncEvents.ProjectileRender:connect(function(p5) -- line: 85
        if p5.projectile.Name == "easter_egg" then
            p5.cframe *= CFrame.Angles(0, 0, p5.totalTime * 3.141592653589793)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
