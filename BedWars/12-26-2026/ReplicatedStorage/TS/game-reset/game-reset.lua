-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ResetTime = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ResetTime
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local t1 = {}

t1.isDSTActiveInPST = function() -- line: 14
    local v1 = os.date("!*t")
    local year = v1.year

    local function getNthSunday(p1, p2, p3) -- line: 19
        local v2 = os.time({
            day = 1,
            hour = 2,
            year = p1,
            month = p2
        })
        local v3 = (8 - os.date("*t", v2).wday) % 7

        return v2 + ((p3 - 1) * 7 + v3) * 86400
    end

    local v4 = getNthSunday(year, 3, 2)
    local v5 = getNthSunday(year, 11, 1)
    local v6 = os.time(v1)

    if v4 <= v6 then
        return v6 < v5
    end

    return false
end

local v7 = ResetTime.new(if RunService:IsStudio() then os.time() + 60 else (if t1.isDSTActiveInPST() then 0 else 3600) + 1683324000)

t1.resetTime = v7

t1.getResetTimeManager = function() -- line: 46
    -- upvalues: v7 (copy)
    return v7
end

return {
    GameReset = t1
}
