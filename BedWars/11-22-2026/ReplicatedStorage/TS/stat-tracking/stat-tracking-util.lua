-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueStatsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stats", "queue-stats-util").QueueStatsUtil
local TrackType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stat-tracking", "stat-tracking").TrackType
local t1 = {}

function t1.makeStatsStarter() -- line: 10
    return {
        damage = 0,
        healing = 0,
        kills = 0,
        damageTaken = 0,
        knockIntoVoid = 0,
        blockBreaks = 0,
        blocksPlaced = 0,
        bedBreaks = 0,
        projectilesUsed = 0,
        projectileDamage = 0,
        arrowDamage = 0,
        ironCollected = 0,
        diamondCollected = 0,
        emeraldCollected = 0,
        diamondGuardianKills = 0,
        titanKills = 0,
        telepearlsUsed = 0,
        telepearlBlocksTravelled = 0,
        enchants = 0,
        playTime = 0,
        finalKills = 0,
        multiKills = 0,
        highestKillStreak = 0,
        highestMultiKillChain = 0
    }
end

t1.DUMMY_TRACKED_STATS = {
    damage = 100,
    healing = 100,
    kills = 10,
    damageTaken = 0,
    knockIntoVoid = 0,
    blockBreaks = 0,
    blocksPlaced = 0,
    bedBreaks = 1,
    projectilesUsed = 0,
    projectileDamage = 0,
    arrowDamage = 0,
    ironCollected = 0,
    diamondCollected = 0,
    emeraldCollected = 0,
    diamondGuardianKills = 0,
    titanKills = 0,
    telepearlsUsed = 0,
    telepearlBlocksTravelled = 0,
    enchants = 0,
    playTime = 0,
    finalKills = 0,
    multiKills = 0,
    highestKillStreak = 0,
    highestMultiKillChain = 0,
    player = {
        displayName = "Player",
        name = "Player",
        userId = 0
    }
}
t1.HIGHLIGHT_TYPES = {
    TrackType.DAMAGE,
    TrackType.KILLS,
    TrackType.BEDBREAKS,
    TrackType.HEALING,
    TrackType.BLOCKBREAKS
}
t1.MATCH_TYPES = {
    TrackType.DAMAGE,
    TrackType.KILLS,
    TrackType.BEDBREAKS,
    TrackType.HEALING,
    TrackType.BLOCKBREAKS,
    TrackType.BLOCKSPLACED,
    TrackType.IRONCOLLECTED,
    TrackType.DIAMONDCOLLECTED,
    TrackType.EMERALDCOLLECTED,
    TrackType.ARROWDAMAGE
}

local t2 = {
    TrackType.HIGHESTKILLSTREAK,
    TrackType.HIGHESTMULTIKILLCHAIN,
    "finalKillsRecord",
    "playerKillsRecord",
    "totalDamageDealtRecord",
    "totalRangedDamageDealtRecord",
    "ironSpentRecord",
    "diamondsSpentRecord",
    "emeraldsSpentRecord"
}

t1.RECORD_STATS = t2
t1.PROFILE_EXCLUDE = {
    TrackType.DAMAGETAKEN,
    TrackType.HIGHESTMULTIKILLCHAIN
}

function t1.getAccumulatedQueueStats(p1, p2) -- line: 83
    -- upvalues: v1 (copy), getQueueMeta (copy), QueueStatsUtil (copy), t2 (copy)
    local v2

    if p2 then
        local function v3(p3) -- line: 86
            -- upvalues: p2 (copy), getQueueMeta (copy)
            local v4 = true

            if p2.games then
                local games = p2.games
                local v5 = getQueueMeta(p3[1])

                if v5 ~= nil then
                    v5 = v5.game
                end

                v4 = table.find(games, v5) ~= nil
            end

            local queues

            if p2.queues then
                queues = p2.queues

                if queues ~= nil then
                    local v6 = p3[1]

                    queues = table.find(queues, v6) ~= nil
                end
            else
                queues = true
            end

            return v4 and queues
        end

        v2 = {}

        local n1 = 0

        for v7, v8 in p1 do
            if v3(v8, v7 - 1, p1) == true then
                n1 += 1
                v2[n1] = v8
            end
        end
    else
        v2 = p1
    end

    local v9 = QueueStatsUtil.makeStarterBedwarsQueueStats()

    local function v10(p4) -- line: 127
        -- upvalues: v9 (copy), v1 (copy), t2 (copy)
        local v11 = p4[2]
        local v12 = v1.keys(v9)

        local function v13(p5) -- line: 130
            -- upvalues: v11 (copy), v9 (copy), v1 (copy), t2 (copy)
            if p5 == "obtainedAchievements" then
                return nil
            end

            if p5 == "extra" then
                local v14 = v11[p5]

                if not v14 then
                    return nil
                end

                local v15 = v1.keys(v14)

                local function v16(p6) -- line: 140
                    -- upvalues: p5 (copy), v14 (copy), v9 (copy)
                    if p6 == "blockHunt" then
                        local v17 = v14[p6]

                        if v17 ~= nil then
                            v17 = v17.currency
                        end

                        if v17 == nil then
                            v17 = 0
                        end

                        v9[p5][p6].currency += v17

                        local v18 = v14[p6]

                        if v18 ~= nil then
                            v18 = v18.accumulatedCurrency
                        end

                        if v18 == nil then
                            v18 = 0
                        end

                        v9[p5][p6].accumulatedCurrency += v18
                    elseif p6 == "skywars" then
                        local v19 = v14[p6]

                        if v19 ~= nil then
                            v19 = v19.chestsOpened
                        end

                        if v19 == nil then
                            v19 = 0
                        end

                        v9[p5][p6].chestsOpened += v19
                    elseif p6 == "pvpArena" then
                        local v20 = v14[p6]

                        if v20 ~= nil then
                            v20 = v20.goldEarned
                        end

                        if v20 == nil then
                            v20 = 0
                        end

                        v9[p5][p6].goldEarned += v20
                    elseif p6 == "allRandomKit" then
                        local v21 = v14[p6]

                        if v21 ~= nil then
                            v21 = v21.rerolls
                        end

                        if v21 == nil then
                            v21 = 0
                        end

                        v9[p5][p6].rerolls += v21
                    elseif p6 == "gunGame" then
                        if v9[p5][p6].topPlacement == -1 then
                            local v22 = v14[p6]

                            if v22 ~= nil then
                                v22 = v22.topPlacement
                            end

                            if v22 == nil then
                                v22 = -1
                            end

                            v9[p5][p6].topPlacement = v22
                        else
                            local v23 = v14[p6]

                            if v23 ~= nil then
                                v23 = v23.topPlacement
                            end

                            if v23 ~= -1 then
                                local _math = math
                                local v24 = v14[p6]

                                if v24 ~= nil then
                                    v24 = v24.topPlacement
                                end

                                if v24 == nil then
                                    v24 = -1
                                end

                                local v25 = v9[p5][p6]
                                local topPlacement = v9[p5][p6].topPlacement

                                v25.topPlacement = _math.min(v24, topPlacement)
                            end
                        end
                    elseif p6 == "survival" then
                        local _math = math
                        local v26 = v14[p6]

                        if v26 ~= nil then
                            v26 = v26.maxWaveReached
                        end

                        if v26 == nil then
                            v26 = 0
                        end

                        local v27 = v9[p5][p6]
                        local maxWaveReached = v9[p5][p6].maxWaveReached

                        v27.maxWaveReached = _math.max(v26, maxWaveReached)
                    elseif p6 == "halloween" then
                        local v28 = v14[p6]

                        if v28 ~= nil then
                            v28 = v28.bestCompletionTime
                        end

                        if v28 == nil then
                            v28 = v9[p5][p6].bestCompletionTime > 9999
                        end

                        if v28 ~= 0 and v28 == v28 and v28 then
                            local v29 = v14[p6]

                            if v29 ~= nil then
                                v29 = v29.bestCompletionTime
                            end

                            if v29 == nil then
                                v29 = 9999
                            end

                            v9[p5][p6].bestCompletionTime = v29
                        end

                        local v30 = v14[p6]

                        if v30 ~= nil then
                            v30 = v30.minPlayersCompleted
                        end

                        if v30 == nil then
                            v30 = v9[p5][p6].minPlayersCompleted > 9999
                        end

                        if v30 ~= 0 and v30 == v30 and v30 then
                            local v31 = v14[p6]

                            if v31 ~= nil then
                                v31 = v31.minPlayersCompleted
                            end

                            if v31 == nil then
                                v31 = 9999
                            end

                            v9[p5][p6].minPlayersCompleted = v31
                        end
                    end
                end

                for v32, v33 in v15 do
                    v16(v33, v32 - 1, v15)
                end

                return
            end

            local v34 = v11[p5]

            if v34 ~= 0 and v34 == v34 and v34 then
                if table.find(t2, p5) ~= nil then
                    if v9[p5] < v34 then
                        v9[p5] = v34
                    end

                    return nil
                end

                if v34 == nil then
                    v34 = 0
                end

                v9[p5] += v34

                return
            end

            return nil
        end

        for v35, v36 in v12 do
            v13(v36, v35 - 1, v12)
        end

        return 0
    end

    local v37 = table.create(#v2)

    for v38, v39 in v2 do
        v37[v38] = v10(v39, v38 - 1, v2)
    end

    return v9
end

return {
    StatTrackingUtil = t1
}
