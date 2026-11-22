-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "SummonVoidMobsController"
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
    p1.Name = "SummonVoidMobsController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), default (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    default.Client:GetNamespace("WarlockBoss"):Get("WarlockSummonVoidMobs"):Connect(function(p3) -- line: 32
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
        local fromPosition, summons = p3.fromPosition, p3.summons

        AudioManager:playAudio(GameSound.HALLOWEEN_BOSS_CAST, {
            rollOffMaxDistance = 200,
            rollOffMinDistance = 10,
            position = fromPosition,
            playbackSpeedMultiplier = math.random() * 0.1 + 0.95
        })

        local function v3(p4) -- line: 41
            -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
            local clone = ReplicatedStorage.Assets.Effects.Warlock.VoidSummonPortal:Clone()
            local Descendants = clone:GetDescendants()

            local function v4(p5) -- line: 45
                if p5:IsA("BasePart") then
                    p5.CanCollide = false
                    p5.CanQuery = false
                end
            end

            for v5, v6 in Descendants do
                local _ = v5 - 1

                if v6:IsA("BasePart") then
                    v6.CanCollide = false
                    v6.CanQuery = false
                end
            end

            local position = p4.position

            clone:PivotTo(CFrame.new(position + Vector3.new(0, 5, 0)) * CFrame.Angles(0, 0, 1.5707963267948966))
            clone.Parent = Workspace
            AudioManager:playAudio(GameSound.CURSE_SUMMON_MOB_PORTAL_SPAWN, {
                rollOffMaxDistance = 150,
                position = clone:GetPivot().Position
            })

            local v7 = AudioManager:playAudio(GameSound.CURSE_SUMMON_MOB_PORTAL_LOOP, {
                rollOffMaxDistance = 100,
                looped = true,
                position = clone:GetPivot().Position
            })
            local v8 = p4.summonAtTime - Workspace:GetServerTimeNow()

            task.delay(v8, function() -- line: 72
                -- upvalues: p4 (copy), clone (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                local clone2 = ReplicatedStorage.Assets.Effects.WormholeTeleport:Clone()
                local position = p4.position

                clone2.CFrame = CFrame.new(position + Vector3.new(0, 5, 0))
                clone2.Parent = Workspace
                EffectUtil:playEffects({
                    clone2
                }, nil, {
                    destroyAfterSec = 1
                })
                AudioManager:playAudio(GameSound.VOID_PORTAL_TELEPORT, {
                    rollOffMaxDistance = 100,
                    position = clone:GetPivot().Position
                })
                AudioManager:playAudio(GameSound.CURSE_SUMMON_MOB_PORTAL_CLOSE, {
                    rollOffMaxDistance = 100,
                    position = clone:GetPivot().Position
                })
            end)
            task.delay(v8 + 0.25, function() -- line: 91
                -- upvalues: clone (copy), v7 (copy)
                clone:Destroy()

                if v7 ~= nil then
                    v7:Destroy()
                end
            end)
        end

        for v9, v10 in summons do
            v3(v10, v9 - 1, summons)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
