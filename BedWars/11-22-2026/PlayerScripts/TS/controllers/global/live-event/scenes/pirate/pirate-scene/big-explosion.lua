-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuad, OutQuart = v1.InQuad, v1.OutQuart
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "plasma", "src")
local useEffect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "plasma", "src", "Runtime").useEffect
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, ReplicatedStorage, Workspace = services.Lighting, services.ReplicatedStorage, services.Workspace
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local createCannonball = RuntimeLib.import(script, script.Parent, "modules", "create-cannonball").createCannonball

return {
    BigExplosion = {
        name = "Big explosion",
        event = "Heartbeat",
        func = function(p1, _, _) -- func | line: 21
            -- upvalues: AudioManager (copy), InQuad (copy), OutQuart (copy), make (copy), src (copy), useEffect (copy), Lighting (copy), ReplicatedStorage (copy), Workspace (copy), PirateSceneTimestamps (copy), GameSound (copy), EffectUtil (copy), createCannonball (copy)
            if p1.elapsedEventTime > PirateSceneTimestamps.BigExplosionShoot then
                useEffect(function() -- line: 23
                    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), PirateSceneTimestamps (copy), GameSound (copy), EffectUtil (copy), createCannonball (copy)
                    local v2 = PirateSceneTimestamps.BigExplosionHit - PirateSceneTimestamps.BigExplosionShoot
                    local t3 = {
                        origin = Vector3.new(17, 700, -1200),
                        goal = Vector3.new(38, 293.05, 302)
                    }

                    t3.bezierControlPoint = (Vector3.new(17, 700, -1200)):Lerp(Vector3.new(38, 293.05, 302), 0.5) + Vector3.new(0, 600, 0)
                    t3.duration = PirateSceneTimestamps.BigExplosionHit - PirateSceneTimestamps.BigExplosionShoot
                    t3.size = 30
                    t3.shakeMagnitude = 8
                    t3.shakeDuration = 0.6
                    t3.shakeInTravel = true
                    t3.playHitEffect = false

                    local v3 = createCannonball(t3)

                    AudioManager:playAudio(GameSound.PIRATE_EVENT_MOTHERSHIP_FIRE, {
                        position = Vector3.new(17, 700, -1200),
                        rollOffMaxDistance = 1E+06,
                        rollOffMinDistance = 1000,
                        volumeMultiplier = 2,
                        parent = v3
                    })
                    task.delay(v2, function() -- line: 49
                        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
                        local clone = ReplicatedStorage.Assets.Effects.BigCannonballLand:Clone()

                        clone.Anchored = true
                        clone.Position = Vector3.new(38, 293.05, 302)
                        clone.Parent = Workspace
                        EffectUtil:playEffects(clone:GetDescendants(), nil)
                        AudioManager:playAudio(GameSound.PIRATE_EVENT_MOTHERSHIP_IMPACT, {
                            position = Vector3.new(38, 293.05, 302),
                            rollOffMaxDistance = 600,
                            volumeMultiplier = 2
                        })
                        task.delay(3, function() -- line: 60
                            -- upvalues: clone (copy)
                            clone:Destroy()
                        end)
                    end)
                end)

                local t2

                if p1.elapsedEventTime > PirateSceneTimestamps.BigExplosionHit then
                    local v4 = p1.elapsedEventTime < PirateSceneTimestamps.BigExplosionHit + 1

                    t2 = {}

                    if v4 then
                        t2[1] = OutQuart(math.min(p1.elapsedEventTime - PirateSceneTimestamps.BigExplosionHit, 1), 0, 1, 1)
                    elseif p1.elapsedEventTime > PirateSceneTimestamps.BigExplosionHit + 3 then
                        t2[1] = InQuad(math.min(p1.elapsedEventTime - (PirateSceneTimestamps.BigExplosionHit + 3), 1), 1, -1, 1)
                    else
                        t2[1] = 1
                    end

                    src.portal(Lighting, ((function(p4)
                        return function() -- line: 75
                            -- upvalues: p4 (copy), make (copy), src (copy)
                            src.useInstance(function(p5) -- line: 76
                                -- upvalues: make (copy)
                                local v7 = make("ColorCorrectionEffect", {
                                    TintColor = Color3.fromRGB()
                                })

                                p5.colorCorrectionEffect = v7

                                return v7
                            end).colorCorrectionEffect.TintColor = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(0, 0, 0), p4[1])
                        end
                    end)(t2)))
                    src.portal(Lighting, ((function(p6)
                        return function() -- line: 85
                            -- upvalues: p6 (copy), make (copy), src (copy)
                            src.useInstance(function(p7) -- line: 86
                                -- upvalues: make (copy)
                                local v8 = make("BlurEffect", {})

                                p7.blurEffect = v8

                                return v8
                            end).blurEffect.Size = p6[1] * 24
                        end
                    end)(t2)))
                end
            end
        end
    }
}
