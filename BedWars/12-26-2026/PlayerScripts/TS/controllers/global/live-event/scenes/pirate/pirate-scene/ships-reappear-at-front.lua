-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InQuart, Linear = v1.InQuart, v1.Linear
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "plasma", "src")
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local bezier = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "bezier")

return {
    ShipsReappearAtFrontBehavior = {
        name = "Ships reappear at front",
        event = "Heartbeat",
        func = function(p1, p2, _) -- func | line: 16
            -- upvalues: AudioManager (copy), KnitClient (copy), InQuart (copy), Linear (copy), src (copy), CollectionService (copy), PirateSceneTimestamps (copy), GameSound (copy), bezier (copy)
            local ships = p2:get("ships")

            if ships == nil or p1.elapsedEventTime < PirateSceneTimestamps.ShipReappears then
                return nil
            end

            if not p2:get("bezierCurve") then
                local Tagged = CollectionService:GetTagged("pirate-ship-waypoint")

                local function v2(p4, p5) -- line: 26
                    local v3 = tonumber(p4.Name)

                    if v3 == nil then
                        v3 = 0
                    end

                    local v4 = tonumber(p5.Name)

                    if v4 == nil then
                        v4 = 0
                    end

                    return v3 < v4
                end

                table.sort(Tagged, v2)

                local function v5(p6) -- line: 38
                    return not not p6:IsA("BasePart")
                end

                local t2 = {}
                local n1 = 0

                for v6, v7 in Tagged do
                    local _ = v6 - 1

                    if not not v7:IsA("BasePart") == true then
                        n1 += 1
                        t2[n1] = v7
                    end
                end

                if #t2 < 2 then
                    return nil
                end

                p2:set("bezierCurve", bezier.new(unpack(t2)))
            end

            local ship1 = ships.ship1

            if ship1 == nil then
                return nil
            end

            local v8 = Linear(math.min(p1.elapsedEventTime, PirateSceneTimestamps.ShipGetShotDown), 0, 1, PirateSceneTimestamps.ShipGetShotDown + 10)

            if p1.elapsedEventTime < PirateSceneTimestamps.HouseExplodes then
                if not p2:get("bossBarMounted") then
                    AudioManager:playAudio(GameSound.PIRATE_EVENT_FIRST_ENTRY, {
                        position = Vector3.new(17, 315.703, -300),
                        rollOffMinDistance = 500,
                        rollOffMaxDistance = 1E+05
                    })
                    p2:set("bossBarMounted", true)
                    KnitClient.Controllers.BossBarController:mountBossBar(1000, 1000)
                end
            else
                KnitClient.Controllers.BossBarController:unmountBar()
            end

            if p1.elapsedEventTime > PirateSceneTimestamps.ShipGetShotDown then
                local v9, v10 = src.useState(nil)

                src.useEffect(function() -- line: 82
                    -- upvalues: v9 (copy), AudioManager (copy), GameSound (copy)
                    local PIRATE_EVENT_SHIP_CREAK = GameSound.PIRATE_EVENT_SHIP_CREAK
                    local v11 = v9

                    if v9 ~= nil then
                        v11 = v9.Position
                    end

                    local t3 = {
                        position = v11,
                        rollOffMaxDistance = 500
                    }

                    t3.rollOffMinDistance = 300
                    AudioManager:playAudio(PIRATE_EVENT_SHIP_CREAK, t3)
                end)

                if v9 == nil then
                    v10(ship1.cframe)

                    return nil
                end

                local v13 = math.clamp(InQuart(p1.elapsedEventTime - PirateSceneTimestamps.ShipGetShotDown, 0, 1, PirateSceneTimestamps.HouseExplodes + 1.2 - PirateSceneTimestamps.ShipGetShotDown), 0, 1)
                local LookVector = v9.LookVector
                local Unit = (Vector3.new(183.959, 315.427, 323.018) - v9.Position).Unit
                local v14 = if v13 < 0.88 then Vector3.new(math.noise(-p1.elapsedEventTime * 50), math.noise(0, 0, p1.elapsedEventTime * 50), math.noise(0, 0, p1.elapsedEventTime * 50 + p1.elapsedEventTime * 50)) else Vector3.new()
                local v18 = LookVector:Lerp(Unit, v13 * 0.7)
                local v19 = v9.Position:Lerp(Vector3.new(183.959, 320.427, 323.018) + v14 * 0.6, v13)

                ship1.cframe = CFrame.lookAt(v19, v19 + v18)
            else
                local v20 = math.clamp(v8, 0, 1)
                local v21 = p2:get("bezierCurve"):CalculatePositionAt(v20)
                local v22 = p2:get("bezierCurve"):CalculateDerivativeAt(v20)

                ship1.cframe = CFrame.lookAt(v21, v21 + v22)
            end

            p2:set("ships", ships)
        end
    }
}
