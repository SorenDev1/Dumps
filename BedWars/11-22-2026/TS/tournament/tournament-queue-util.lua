-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ResetTime = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ResetTime
local RegionValues = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "lobby", "out").RegionValues
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local ConfigType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType
local getConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-util").getConfig
local t1 = {
    ActiveQueue = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType.TOURNAMENT,
    TotalMatchesForBracket = 3,
    PlayersOverMaxQueue = 3
}
local t2 = {
    [RegionValues.SEA] = {
        startResetTime = ResetTime.new(1727517600),
        endResetTime = ResetTime.new(1727524800)
    },
    [RegionValues.EU] = {
        startResetTime = ResetTime.new(1727528400),
        endResetTime = ResetTime.new(1727535600)
    },
    [RegionValues.NA] = {
        startResetTime = ResetTime.new(1727557200),
        endResetTime = ResetTime.new(1727564400)
    }
}
local v1

t1.isTournamentQueueOpen = function(p1) -- line: 38
    -- upvalues: t2 (copy), v1 (ref)
    if not v1() then
        local v2 = t2[p1]

        if v2 then
            return v2.startResetTime:getNextResetTime(1209600) > v2.endResetTime:getNextResetTime(1209600)
        end
    end

    return false
end

t1.getNextQueueOpenTime = function(p2) -- line: 55
    -- upvalues: t2 (copy), v1 (ref)
    if v1() then
        return 0
    end

    return t2[p2].startResetTime:getNextResetTime(1209600)
end

local function v3(p3) -- line: 63
    -- upvalues: t2 (copy), v1 (ref)
    if v1() then
        return nil
    end

    local v4 = t2[p3]

    if not v4 then
        return nil
    end

    local v5 = v4.startResetTime:getNextResetTime(1209600)
    local v6 = v4.endResetTime:getNextResetTime(1209600)

    if v6 < v5 then
        v5 -= 1209600
    end

    return { v5, v6 }
end

t1.getTournamentUTCTimeRange = v3

t1.getTournamentTimeRangesFormatted = function(p4) -- line: 80
    -- upvalues: v1 (ref), v3 (copy)
    if not v1() then
        local v7 = v3(p4)

        if v7 then
            return os.date("%x %I:%M %p %Z", v7[1]) .. " - " .. os.date("%x %I:%M %p %Z", v7[2])
        end
    end

    return ""
end

v1 = function() -- line: 93
    -- upvalues: ConfigType (copy), getConfig (copy)
    return getConfig(ConfigType.DisableTournaments)
end

t1.areTournamentsDisabled = v1

t1.convertRegionToText = function(p5) -- line: 97
    -- upvalues: RegionValues (copy)
    if p5 == RegionValues.SEA then
        return "SEA"
    end

    if p5 == RegionValues.EU then
        return "EU"
    end

    if p5 == RegionValues.NA then
        return "NA"
    end
end

t1.isTournamentQueueOverOneHour = function(p6) -- line: 112
    -- upvalues: Workspace (copy), t1 (copy), t2 (copy), v1 (ref)
    if t1.areTournamentsDisabled() then
        return true
    end

    if not v1() then
        local v8 = t2[p6]

        if v8 and v8.startResetTime:getNextResetTime(1209600) > v8.endResetTime:getNextResetTime(1209600) then
            return false
        end
    end

    local ServerTimeNow = Workspace:GetServerTimeNow()
    local v9 = t1.getTournamentUTCTimeRange(p6)

    if not v9 then
        return true
    end

    local _ = v9[1]

    return v9[2] - 1209600 + 3600 < ServerTimeNow
end

t1.getFormattedTournamentDate = function(p7) -- line: 136
    -- upvalues: t1 (copy)
    if t1.areTournamentsDisabled() then
        return ""
    end

    local v10 = t1.getTournamentUTCTimeRange(p7)

    if not v10 then
        return ""
    end

    local v11 = v10[1]

    return (os.date("%B %d, %Y", v11))
end

t1.getRewardExpirationTime = function() -- line: 150
    return os.time() + 1209600
end

return {
    TournamentQueueUtil = t1
}
