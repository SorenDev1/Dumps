-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local setupShipAnim = RuntimeLib.import(script, script.Parent, "modules", "setup-ship-anim").setupShipAnim
local t1 = {
    "bigShip1",
    "bigShip2",
    "bigShip3"
}

return {
    BigShipsShowUp = {
        name = "Big ships show up",
        event = "Heartbeat",
        priority = -20,
        func = function(p1, p2, _) -- func | line: 16
            -- upvalues: AudioManager (copy), Linear (copy), ReplicatedStorage (copy), Workspace (copy), PirateSceneTimestamps (copy), GameSound (copy), setupShipAnim (copy), t1 (copy)
            local ships = p2:get("ships")

            if ships == nil then
                return nil
            end

            if p1.elapsedEventTime > PirateSceneTimestamps.CelebrationEnds then
                local v1 = false

                for v2, v3 in pairs(t1) do
                    local v4 = ships[v3]

                    if v4 then
                        local v7 = Linear(math.clamp(Linear(p1.elapsedEventTime - PirateSceneTimestamps.CelebrationEnds, 0, 1, PirateSceneTimestamps.BigShipsArrive - PirateSceneTimestamps.CelebrationEnds), 0, 1), -1200, 400, 1)

                        v4.cframe = CFrame.new((Vector3.new(-600 + 300 * v2, 500, v7))) * CFrame.Angles(0, 3.141592653589793, 0)
                    else
                        local clone = if v2 == 2 then ReplicatedStorage.Assets.Misc.RoyalPirateShip:Clone() else ReplicatedStorage.Assets.Misc.PirateShip:Clone()

                        clone.Parent = Workspace
                        ships[v3] = {
                            timeOffset = 980,
                            seed = 948074,
                            heightOffset = 0,
                            radiusX = 900,
                            radiusY = 900,
                            instance = clone,
                            cframe = CFrame.new()
                        }
                        v1 = true
                        setupShipAnim(clone)
                    end
                end

                if v1 then
                    AudioManager:playAudio(GameSound.PIRATE_EVENT_MOTHERSHIP, {
                        volumeMultiplier = 3,
                        position = Vector3.new(17, 700, -1200),
                        rollOffMaxDistance = 1E+06,
                        rollOffMinDistance = 1000
                    })
                end
            else
                for _, v9 in t1 do
                    ships[v9] = nil
                end
            end

            p2:set("ships", ships)
        end
    }
}
