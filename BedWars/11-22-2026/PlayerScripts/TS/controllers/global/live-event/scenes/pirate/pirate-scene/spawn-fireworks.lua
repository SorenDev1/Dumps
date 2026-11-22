-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").RandomUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps
local v1 = Random.new()

return {
    SpawnFireworks = {
        name = "Spawn fireworks",
        event = "Heartbeat",
        func = function(p1, p2, _) -- func | line: 11
            -- upvalues: RandomUtil (copy), KnitClient (copy), FireworkType (copy), PirateSceneTimestamps (copy), v1 (copy)
            if p1.elapsedEventTime > PirateSceneTimestamps.CelebrationStarts and p1.elapsedEventTime < PirateSceneTimestamps.CelebrationEnds then
                local nextFireworkLaunch = p2:get("nextFireworkLaunch")

                if nextFireworkLaunch == nil then
                    p2:set("nextFireworkLaunch", os.clock() + 0.1)

                    return nil
                end

                if not (nextFireworkLaunch < os.clock()) then
                    return
                end

                p2:set("nextFireworkLaunch", os.clock() + 0.15)

                local v4 = Vector3.new(38, 293.05, 302) + Vector3.new(v1:NextNumber(-200, 200), 30 + v1:NextNumber(-10, 10), v1:NextNumber(-200, 200))
                local v5 = RandomUtil.fromList(FireworkType.HEART, FireworkType.NORMAL, FireworkType.SPARKS)

                KnitClient.Controllers.FireworkController:playFireworkEffect(v4, v5)
            end
        end
    }
}
