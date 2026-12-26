-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BlitzRankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "blitz-rank", "blitz-rank-util").BlitzRankUtil
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local getLeaderboardMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-meta").getLeaderboardMeta
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local QueueStatsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stats", "queue-stats-util").QueueStatsUtil
local StatsBoard = RuntimeLib.import(script, script.Parent, "stats-board-app").StatsBoard

return function(p1) -- line: 13
    -- upvalues: v1 (copy), src (copy), CreateRoduxApp (copy), ClientStore (copy), BlitzRankUtil (copy), QueueType (copy), getLeaderboardMeta (copy), RankUtil (copy), QueueStatsUtil (copy), StatsBoard (copy)
    local t1 = {}

    for v2, v3 in QueueStatsUtil.makeStarterBedwarsQueueStats() do
        t1[v2] = v3
    end

    t1.firstPlayTime = 0
    t1.lastPlayTime = 0
    t1.wins = 162
    t1.losses = 72
    t1.ties = 0
    t1.earlyLeaves = 0
    t1.matches = 23
    t1.kills = 56532
    t1.deaths = 343
    t1.currentWinStreak = 3
    t1.highestWinStreak = 7
    t1.bedBreaks = 3
    t1.finalKills = 5
    t1.damage = 0
    t1.healing = 0
    t1.totalPlayTime = 0
    t1.damageTaken = 0
    t1.knockIntoVoid = 0
    t1.blockBreaks = 0
    t1.blocksPlaced = 0
    t1.projectilesUsed = 0
    t1.projectileDamage = 0
    t1.arrowDamage = 0
    t1.ironCollected = 0
    t1.diamondCollected = 0
    t1.emeraldCollected = 0
    t1.diamondGuardianKills = 0
    t1.titanKills = 0
    t1.telepearlsUsed = 0
    t1.telepearlBlocksTravelled = 0
    t1.enchants = 0
    t1.multiKills = 0
    t1.highestKillStreak = 0
    t1.highestMultiKillChain = 0

    local t2 = {}

    for v4, v5 in QueueStatsUtil.makeStarterBedwarsQueueStats() do
        t2[v4] = v5
    end

    t2.firstPlayTime = 0
    t2.lastPlayTime = 0
    t2.wins = 162
    t2.losses = 72
    t2.ties = 0
    t2.earlyLeaves = 0
    t2.matches = 23
    t2.kills = 5632
    t2.deaths = 343
    t2.currentWinStreak = 32
    t2.highestWinStreak = 734
    t2.bedBreaks = 333
    t2.finalKills = 533
    t2.damage = 0
    t2.healing = 0
    t2.totalPlayTime = 0
    t2.damageTaken = 0
    t2.knockIntoVoid = 0
    t2.blockBreaks = 0
    t2.blocksPlaced = 0
    t2.projectilesUsed = 0
    t2.projectileDamage = 0
    t2.arrowDamage = 0
    t2.ironCollected = 0
    t2.diamondCollected = 0
    t2.emeraldCollected = 0
    t2.diamondGuardianKills = 0
    t2.titanKills = 0
    t2.telepearlsUsed = 0
    t2.telepearlBlocksTravelled = 0
    t2.enchants = 0
    t2.multiKills = 0
    t2.highestKillStreak = 0
    t2.highestMultiKillChain = 0

    local v6 = v1.values(QueueType)

    local function v7(p2) -- line: 93
        -- upvalues: t2 (copy), RankUtil (copy)
        if p2 ~= RankUtil.activeRankMeta.queueType then
            return { p2, t2 }
        end

        local t3 = {}

        for v8, v9 in t2 do
            t3[v8] = v9
        end

        t3.lastPlayTime = os.time() - 172800

        return { p2, t3 }
    end

    local v11 = table.create(#v6)

    for v12, v13 in v6 do
        v11[v12] = v7(v13, v12 - 1, v6)
    end

    local t4 = {
        rankPoints = 3800,
        matchesPlayed = 6,
        leaderboardPosition = -1
    }

    ClientStore:dispatch({
        type = "SetStats",
        blitzRankRating = 675,
        globalStats = t1,
        queues = v1.fromEntries(v11),
        rankStats = t4
    })

    local t5 = {
        type = "UpdateLeaderboard",
        leaderboard = BlitzRankUtil.activeRankMeta.leaderboard
    }
    local t6 = {}

    for v14, v15 in getLeaderboardMeta(BlitzRankUtil.activeRankMeta.leaderboard) do
        t6[v14] = v15
    end

    t6.users = {}
    t6.lastRefresh = os.time()
    t6.leaderboardPosition = 250
    t6.localStatValue = 675
    t5.data = t6
    ClientStore:dispatch(t5)

    local function statsBoard(p3) -- line: 140
        -- upvalues: src (copy), StatsBoard (copy)
        local t7 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(437, 700)
        }
        local t8 = {}
        local v16 = #t8
        local t9 = {}

        for v17, v18 in p3 do
            t9[v17] = v18
        end

        t8[v16 + 1] = src.createElement(StatsBoard, t9)

        return src.createElement("Frame", t7, t8)
    end

    local v19 = CreateRoduxApp("stats-board", statsBoard, {}, {}, {
        Parent = p1
    })

    return function() -- line: 159
        -- upvalues: v19 (copy), src (copy)
        src.unmount(v19)
    end
end
