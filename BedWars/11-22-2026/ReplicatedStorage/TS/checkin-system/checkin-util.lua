-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ResetTime = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ResetTime
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local GameReset = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game-reset", "game-reset").GameReset
local getCheckInSystemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "checkin-system", "checkin-system-meta").getCheckInSystemMeta
local t1 = {}

t1.hasCheckedIn = function(p1, p2, p3) -- line: 11
    -- upvalues: ResetTime (copy), GameReset (copy), getCheckInSystemMeta (copy), t1 (copy)
    if #p1.checkIns == 0 then
        return false
    end

    if p3 ~= 0 and p3 == p3 and p3 then
        return p1.checkIns[p3 + 1] ~= nil
    end

    local v2 = getCheckInSystemMeta(p2)
    local v3 = t1.getSystemDates(p2)
    local v4 = false

    if v3 then
        local v6 = math.ceil((os.time() - v3.startTime) / 86400)
        local v7 = #p1.checkIns

        if v7 == nil then
            v7 = 0
        end

        v4 = v6 <= v7
    end

    local v8 = p1.checkIns[#p1.checkIns - 1 + 1]
    local v9

    if v3 then
        local v10 = if v3 == nil then v3 else v3.startTime

        v9 = ResetTime.new(v10)
    else
        v9 = GameReset.resetTime
    end

    if v9:getDailyResetId() == v9:getResetId(v2.interval, v8.time) then
        v4 = true
    end

    return v4
end

t1.getSystemDates = function(p4) -- line: 55
    -- upvalues: EventMeta (copy), getCheckInSystemMeta (copy)
    local v11 = getCheckInSystemMeta(p4)

    if v11.timePeriod then
        return v11.timePeriod
    end

    if not v11.event then
        return nil
    end

    local v12 = EventMeta[v11.event]

    return {
        startTime = v12.startDate,
        endTime = v12.endDate
    }
end

return {
    CheckInUtil = t1
}
