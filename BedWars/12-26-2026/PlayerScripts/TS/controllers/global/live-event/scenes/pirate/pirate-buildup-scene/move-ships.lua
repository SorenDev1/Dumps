-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil

return {
    MoveShipsBehavior = {
        name = "Move ships",
        event = "Heartbeat",
        func = function(p1, p2, _) -- func | line: 9
            -- upvalues: DeviceUtil (copy), KnitClient (copy), PlaceUtil (copy)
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

            local v2 = Vector3.new(center.X, if PlaceUtil.isGameServer() then 150 else 500, center.Z)
            local ships = p2:get("ships")

            if ships == nil then
                return nil
            end

            local v3 = if p1.chainInfo == nil then 0 else p1.chainInfo.stageInChain

            for _, v4 in ships do
                local v5

                if v3 > 0 then
                    local chainInfo = p1.chainInfo

                    if chainInfo ~= nil then
                        chainInfo = chainInfo.length1
                    end

                    if chainInfo == nil then
                        chainInfo = 0
                    end

                    v5 = chainInfo + p1.elapsedEventTime
                else
                    v5 = p1.elapsedEventTime
                end

                local v6 = v5 + v4.timeOffset
                local seed = v4.seed
                local v7 = CFrame.new(math.noise(v6 / 15, 0, seed) * 3, math.noise(v6 / 15, 0, -seed) * 10, 0)
                local v8 = v4.radiusX + math.noise(v6 / 40, seed) * 8
                local v9 = v4.radiusY + math.noise(v6 / 40, -seed + -seed) * 8
                local v14 = v2 + Vector3.new(math.cos(v6 / 60) * v8, v4.heightOffset, math.sin(v6 / 60) * v9)
                local v19 = v2 + Vector3.new(math.cos((v6 + 1) / 60) * v8, v4.heightOffset, math.sin((v6 + 1) / 60) * v9)
                local v20 = math.noise(v6 / 15, 0, seed) * 1
                local v23 = math.noise(v6 / 15, 0, -seed) * 0.1 + math.sin(v6 / 1.8) * 0.05
                local v24 = math.noise(v6 / 15, 0, seed) * 0.4

                v4.cframe = CFrame.lookAt(v14, CFrame.new(v19).Position) * v7 * CFrame.Angles(v23, v20, v24)
            end

            p2:set("ships", ships)
        end
    }
}
