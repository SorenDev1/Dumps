-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps
local createCannonball = RuntimeLib.import(script, script.Parent, "modules", "create-cannonball").createCannonball
local v1 = Random.new()

return {
    ShipsShootAtIsland = {
        name = "Ships shoot at island",
        event = "Heartbeat",
        func = function(p1, p2, _) -- func | line: 9
            -- upvalues: PirateSceneTimestamps (copy), createCannonball (copy), v1 (copy)
            if p1.elapsedEventTime < PirateSceneTimestamps.PreparationEnds or p1.elapsedEventTime > PirateSceneTimestamps.ShipGetShotDown then
                return nil
            end

            local ships = p2:get("ships")

            if ships ~= nil then
                ships = ships.ship1
            end

            if ships == nil then
                return nil
            end

            if p2:get("nextFireShot") == nil then
                p2:set("nextFireShot", os.clock() + 5)

                return nil
            end

            if p2:get("nextFireShot") > os.clock() then
                return nil
            end

            p2:set("nextFireShot", os.clock() + v1:NextNumber(0, 3))

            local v3 = Vector3.new(38, 293.05, 302) + Vector3.new(v1:NextNumber(-200, 200), 0, v1:NextNumber(-200, 200))

            createCannonball({
                origin = ships.cframe.Position,
                goal = v3
            })
        end
    }
}
