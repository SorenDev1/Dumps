-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local PirateSceneTimestamps = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "live-event", "scene-config", "pirate-scene-timestamps").PirateSceneTimestamps

return {
    ShipsFlyAwayBehavior = {
        name = "Ships fly away",
        priority = 100,
        event = "Heartbeat",
        func = function(p1, p2, _) -- func | line: 10
            -- upvalues: DeviceUtil (copy), KnitClient (copy), PirateSceneTimestamps (copy)
            local center

            if DeviceUtil.isHoarceKat() then
                center = Vector3.new()
            else
                center = KnitClient.Controllers.MapController:getCFrameWithoutYield("center")

                if center ~= nil then
                    center = center.Position
                end

                if center == nil then
                    center = Vector3.new()
                end
            end

            local v1 = Vector3.new(center.X, 150, center.Z)
            local ships = p2:get("ships")

            if ships == nil or p1.elapsedEventTime > PirateSceneTimestamps.ShipsDisappear then
                return nil
            end

            local v2 = if p1.chainInfo == nil then 0 else p1.chainInfo.stageInChain

            for _, v3 in ships do
                local v4

                if v2 > 0 then
                    local chainInfo = p1.chainInfo

                    if chainInfo ~= nil then
                        chainInfo = chainInfo.length1
                    end

                    if chainInfo == nil then
                        chainInfo = 0
                    end

                    v4 = chainInfo + p1.elapsedEventTime
                else
                    v4 = p1.elapsedEventTime
                end

                local v5 = v4 + v3.timeOffset
                local seed = v3.seed
                local v6 = CFrame.new(math.noise(v5 / 15, 0, seed) * 3, math.noise(v5 / 15, 0, -seed) * 10, 0)
                local v7 = v3.radiusX + math.noise(v5 / 40, seed) * 8
                local v8 = v3.radiusY + math.noise(v5 / 40, -seed + -seed) * 8
                local Unit = (v3.cframe.Position - v1).Unit
                local v13 = Vector3.new(math.cos(v5 / 60) * v7, v3.heightOffset, math.sin(v5 / 60) * v8)
                local v14 = Unit * (p1.elapsedEventTime * 100)
                local v15 = v1 + v13 + v14
                local v20 = Vector3.new(math.cos((v5 + 1) / 60) * v7, v3.heightOffset, math.sin((v5 + 1) / 60) * v8)
                local v21 = Unit * (p1.elapsedEventTime * 100)
                local v22 = Unit * (p1.elapsedEventTime * 10)
                local v23 = v1 + v20 + v21 + v22
                local v24 = math.noise(v5 / 15, 0, seed) * 1
                local v27 = math.noise(v5 / 15, 0, -seed) * 0.1 + math.sin(v5 / 1.8) * 0.05
                local v28 = math.noise(v5 / 15, 0, seed) * 0.4

                v3.cframe = CFrame.lookAt(v15, CFrame.new(v23).Position) * v6 * CFrame.Angles(v27, v24, v28)
            end

            p2:set("ships", ships)
        end
    }
}
