-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps
local setupShipAnim = RuntimeLib.import(script, script.Parent.Parent, "pirate-scene", "modules", "setup-ship-anim").setupShipAnim

return {
    CreateShipsBehavior = {
        name = "Create ships",
        priority = 200,
        event = "Heartbeat",
        func = function(p1, p2, _) -- func | line: 13
            -- upvalues: ReplicatedStorage (copy), RunService (copy), Workspace (copy), PirateSceneTimestamps (copy), setupShipAnim (copy)
            if p2:get("shipsMayShow") == nil or RunService:IsStudio() then
                local v1 = p1.elapsedEventTime / 3600
                local v2 = p1.totalLength / 3600
                local v3 = math.noise(v1 * 0.5) * 0.05

                p2:set("shipsMayShow", v1 % (-3 * (v1 / v2) ^ 2 + 3 + 1 + v3) < 1)
            end

            local v4 = p1.chainInfo ~= nil and p1.chainInfo.stageInChain > 0
            local v5 = v4 == true or p2:get("shipsMayShow") == true
            local ships = p2:get("ships")

            if ships == nil then
                return
            end

            if v5 then
                if ships.ship1 == nil then
                    local clone = ReplicatedStorage.Assets.Misc.PirateShip:Clone()

                    clone.Parent = Workspace
                    ships.ship1 = {
                        timeOffset = 0,
                        seed = -837992,
                        heightOffset = 70,
                        radiusX = 1700,
                        radiusY = 2000,
                        instance = clone,
                        cframe = CFrame.new()
                    }
                    setupShipAnim(clone):andThen(function(p4) -- line: 41
                        -- upvalues: ships (copy)
                        local v6 = ships

                        if ships ~= nil then
                            v6 = ships.ship1
                        end

                        if v6 then
                            v6.animationTrack = p4

                            if ships ~= nil then
                                ships.ship1 = v6
                            end
                        end
                    end)
                end
            else
                ships.ship1 = nil
            end

            if if v4 == true then p1.elapsedEventTime < PirateSceneTimestamps.ShipsDisappear else p1.elapsedEventTime > p1.totalLength * 0.3333333333333333 and v5 then
                if ships.ship2 == nil then
                    local clone = ReplicatedStorage.Assets.Misc.PirateShip:Clone()

                    clone.Parent = Workspace
                    ships.ship2 = {
                        timeOffset = 900,
                        seed = -713427,
                        heightOffset = 40,
                        radiusX = 1300,
                        radiusY = 1500,
                        instance = clone,
                        cframe = CFrame.new()
                    }
                    setupShipAnim(clone):andThen(function(p5) -- line: 74
                        -- upvalues: ships (copy)
                        local v7 = ships

                        if ships ~= nil then
                            v7 = ships.ship2
                        end

                        if v7 then
                            v7.animationTrack = p5

                            if ships ~= nil then
                                ships.ship2 = v7
                            end
                        end
                    end)
                end
            else
                ships.ship2 = nil
            end

            if v4 == true then
                v5 = p1.elapsedEventTime < PirateSceneTimestamps.ShipsDisappear
            elseif not (p1.elapsedEventTime > p1.totalLength * 0.7) then
                v5 = false
            end

            if v5 then
                if ships.ship3 == nil then
                    local clone = ReplicatedStorage.Assets.Misc.PirateShip:Clone()

                    clone.Parent = Workspace
                    ships.ship3 = {
                        timeOffset = 980,
                        seed = 948074,
                        heightOffset = 0,
                        radiusX = 900,
                        radiusY = 900,
                        instance = clone,
                        cframe = CFrame.new()
                    }
                    setupShipAnim(clone):andThen(function(p6) -- line: 107
                        -- upvalues: ships (copy)
                        local v8 = ships

                        if ships ~= nil then
                            v8 = ships.ship3
                        end

                        if v8 then
                            v8.animationTrack = p6

                            if ships ~= nil then
                                ships.ship3 = v8
                            end
                        end
                    end)
                end
            else
                ships.ship3 = nil
            end

            p2:set("ships", ships)
        end
    }
}
