-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local ResetTime = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ResetTime
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ConfigType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-type").ConfigType
local getConfig = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "_config", "config-util").getConfig
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war-medals")
local ClanWarMedal, getClanWarMedalMetadata = v2.ClanWarMedal, v2.getClanWarMedalMetadata
local ClanWarDivision = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "clan-war-profile-dto").ClanWarDivision
local t1 = {
    activeQueue = QueueType.BEDWARS_CLAN_WAR_TO4,
    CLAN_WAR_POINT_ICON = BedwarsImageId.TROPHY_ICON,
    CLAN_WAR_LOGO = BedwarsImageId.CLAN_CASTLE_ICON,
    maxMatchesPerClan = 3,
    maxClanWarsSaves = 7,
    firstClanWarEpochTime = 1716588000
}
local v3 = ResetTime.new(1716588000)

t1.clanWarResetTime = v3
t1.ignoreRewardsBeforeEndTime = 1752919260

local t2 = {
    {
        startHour = 22,
        durationMinutes = 90,
        daysOfTheWeek = { 7 }
    },
    {
        startHour = 16,
        durationMinutes = 90,
        daysOfTheWeek = { 7 }
    },
    {
        startHour = 7,
        durationMinutes = 90,
        daysOfTheWeek = { 7 }
    }
}

t1.validTimeRanges = t2

local v4, v5

t1.isClanWarsQueueLive = function() -- line: 63
    -- upvalues: v4 (ref), v5 (ref)
    if v4() then
        return false
    end

    local v6 = os.time()

    for v7, v8 in (v5()) do
        local _ = v7 - 1
        local v9 = v8[1]
        local v10 = v8[2]

        if v9 <= v6 and v6 <= v10 then
            return true
        end
    end

    return false
end

t1.getClanWarId = function(p1) -- line: 111
    return "CLAN_WAR_" .. p1
end

t1.getActiveClanWarId = function() -- line: 115
    -- upvalues: v3 (copy), v4 (ref)
    return if not v4() then "CLAN_WAR_" .. v3:getWeeklyResetId() else nil
end

t1.getPreviousClanWarId = function() -- line: 122
    -- upvalues: ResetTime (copy)
    return "CLAN_WAR_" .. ResetTime.new(1717192800):getWeeklyResetId()
end

t1.recalculateClanWarScore = function(p2) -- line: 127
    -- upvalues: MapUtil (copy), t1 (copy)
    local v11 = t1.getDivisionMultipliers(p2.division)
    local v12 = 0 + p2.stats.generic.wins * 150 * v11.matchScore + p2.stats.generic.losses * 30 * v11.matchScore

    if p2.missionsCompleted then
        local v13 = MapUtil.values(p2.missionsCompleted)

        local function v14(p3, p4) -- line: 136
            return p3 + p4
        end

        local n1 = 0

        for i = 1, #v13 do
            local v16 = v13[i]
            local _ = i - 1

            n1 += v16
        end

        v12 += n1
    end

    return v12
end

t1.getNextQueueOpenTime = function() -- line: 152
    -- upvalues: v4 (ref), v5 (ref)
    if v4() then
        return 0
    end

    local v17 = os.time()
    local v18 = v5()
    local t3 = {}
    local n2 = 0

    for v19, v20 in v18 do
        local _ = v19 - 1
        local v21 = if v17 < v20[1] then v20 else nil

        if v21 ~= nil then
            n2 += 1
            t3[n2] = v21
        end
    end

    local function v22(p5, p6) -- line: 175
        -- upvalues: v17 (copy)
        return p5[1] - v17 < p6[1] - v17
    end

    table.sort(t3, v22)

    return t3[1][1]
end

v5 = function() -- line: 190
    -- upvalues: t2 (copy), v4 (ref)
    if v4() then
        return {}
    end

    local t4 = {}

    local function v23(p7) -- line: 195
        -- upvalues: t4 (copy)
        local v24 = os.date("!*t", os.time())
        local daysOfTheWeek = p7.daysOfTheWeek

        local function v25(p8) -- line: 198
            -- upvalues: p7 (copy), v24 (copy), t4 (copy)
            local v26 = p8 - v24.wday

            if v26 < 0 then
                v26 += 7
            end

            local v27 = os.time({
                min = 0,
                sec = 0,
                year = v24.year,
                month = v24.month,
                day = v24.day + v26,
                hour = p7.startHour
            })

            table.insert(t4, {
                v27,
                v27 + p7.durationMinutes * 60
            })
        end

        for v28, v29 in daysOfTheWeek do
            v25(v29, v28 - 1, daysOfTheWeek)
        end
    end

    for v30, v31 in t2 do
        v23(v31, v30 - 1, t2)
    end

    return t4
end

t1.getClanWarUTCTimeRanges = v5

t1.getClanWarTimeRangesFormatted = function() -- line: 225
    -- upvalues: v4 (ref), v5 (ref)
    local t6 = {}

    if not v4() then
        for v32, v33 in (v5()) do
            local _ = v32 - 1

            table.insert(t6, os.date("%x %I:%M %p %Z", v33[1]) .. " - " .. os.date("%x %I:%M %p %Z", v33[2]))
        end
    end

    return t6
end

t1.createStarterClanWarStats = function() -- line: 243
    return {
        generic = {
            wins = 0,
            losses = 0,
            damageDealt = 0,
            damageTaken = 0,
            voidDeaths = 0
        },
        bedwars = {
            bedBreaks = 0,
            emeraldsCollected = 0,
            diamondsCollected = 0,
            ironCollected = 0,
            finalKills = 0
        }
    }
end

v4 = function() -- line: 262
    -- upvalues: ConfigType (copy), getConfig (copy)
    return getConfig(ConfigType.DisableClanWars)
end

t1.areClanWarsDisabled = v4

t1.getDivisionMultipliers = function(p9) -- line: 266
    -- upvalues: ClanWarDivision (copy)
    return {
        matchScore = 1,
        contribution = if p9 == ClanWarDivision.Division_I then 1.2 elseif p9 == ClanWarDivision.Division_II then 1.1 else 1,
        clanCoins = if p9 == ClanWarDivision.Division_I then 1.2 elseif p9 == ClanWarDivision.Division_II then 1.1 else 1
    }
end

t1.calculateMedalsScore = function(p10) -- line: 282
    -- upvalues: getClanWarMedalMetadata (copy)
    local n3 = 0

    for v35, v36 in p10 do
        n3 += v36 * getClanWarMedalMetadata(v35).points
    end

    return n3
end

t1.convertToMedalCount = function(p11) -- line: 295
    -- upvalues: v1 (copy)
    local v37 = v1.values(p11 or {})

    local function v38(p12, p13) -- line: 297
        local v39 = p12[p13]

        if v39 == nil then
            v39 = 0
        end

        p12[p13] = v39 + 1

        return p12
    end

    local t7 = {}

    for i = 1, #v37 do
        local v40 = v37[i]
        local _ = i - 1
        local v41 = t7[v40]

        if v41 == nil then
            v41 = 0
        end

        t7[v40] = v41 + 1
    end

    return t7
end

t1.calculateClanWarCoinsEarned = function(p14) -- line: 321
    return p14.score * 10
end

t1.isClanWarMedal = function(p15) -- line: 325
    -- upvalues: v1 (copy), ClanWarMedal (copy)
    local v42 = v1.values(ClanWarMedal)

    return table.find(v42, p15) ~= nil
end

return {
    ClanWarUtils = t1
}
