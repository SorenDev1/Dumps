-- https://lua.expert

local MathUtil = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "util", "math-util").MathUtil

return {
    MapWindTunnel = {
        MAPS = { "to4_Honey-Falls", "to30_Honey-Falls", "to4_Blossom", "to4_Winter-Blossom", "to30_Silent-Shrine" },
        ATTRIBUTE = "MapWindTunnel",
        SPEED = 50,
        PROMPT_DISTANCE = 10,
        ENTRY_DISTANCE = 15,
        ROUTE_RADIUS = 12,
        ARRIVAL_DISTANCE = 3,
        COOLDOWN_SECONDS = 2,
        JUMP_BUFFER_SECONDS = 0.5,
        TIMEOUT_BUFFER_SECONDS = 2,
        isWithinRoute = function(p1, p2, p3) -- isWithinRoute | line: 28
            -- upvalues: MathUtil (copy)
            if not (MathUtil.isFiniteVector3(p1) and MathUtil.isFiniteVector3(p2) and MathUtil.isFiniteVector3(p3)) then
                return false
            end

            local v1 = p3 - p2
            local v2 = v1:Dot(v1)

            if MathUtil.isFiniteNumber(v2) and not (v2 <= 0) then
                local _math = math
                local v4 = (p1 - p2):Dot(v1) / v2
                local v3 = (p1 - (p2 + v1 * _math.clamp(v4, 0, 1))).Magnitude <= 12

                return v3
            end

            return false
        end
    }
}
