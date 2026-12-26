-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-meta")
local DEFAULT_LEADERBOARD_TO_DISPLAY, getLeaderboardMeta, getLeaderboardsToDisplay = v1.DEFAULT_LEADERBOARD_TO_DISPLAY, v1.getLeaderboardMeta, v1.getLeaderboardsToDisplay
local EmmLeaderboard = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-types").EmmLeaderboard
local RankDistribution = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-distribution").RankDistribution
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local LeaderboardCore = RuntimeLib.import(script, script.Parent, "leaderboard-core").LeaderboardCore

return function(p1) -- line: 15
    -- upvalues: src (copy), CreateRoduxApp (copy), ClientStore (copy), DEFAULT_LEADERBOARD_TO_DISPLAY (copy), getLeaderboardMeta (copy), getLeaderboardsToDisplay (copy), EmmLeaderboard (copy), RankDistribution (copy), RankMeta (copy), RankUtil (copy), LeaderboardCore (copy)
    local v2 = table.create(100, "")

    local function v3(_, p3) -- line: 18
        return {
            userId = 1,
            username = "ExamplePlayer" .. tostring(p3),
            statValue = math.random(1400, 3000)
        }
    end

    local v5 = table.create(#v2)

    for v6, _ in v2 do
        v5[v6] = {
            userId = 1,
            username = "ExamplePlayer" .. tostring(v6 - 1),
            statValue = math.random(1400, 3000)
        }
    end

    local function v8(p4, p5) -- line: 32
        return p4.statValue > p5.statValue
    end

    table.sort(v5, v8)

    local t1 = {
        type = "UpdateLeaderboard",
        leaderboard = EmmLeaderboard.WinsMonthly
    }
    local t2 = {}

    for v9, v10 in getLeaderboardMeta(EmmLeaderboard.WinsMonthly) do
        t2[v9] = v10
    end

    t2.nextReset = os.time() + math.random(1E+05, 1E+06)
    t2.lastRefresh = os.time() - math.random(100, 1000)
    t2.users = v5
    t2.leaderboardPosition = 63735
    t2.localStatValue = 4667
    t1.data = t2
    ClientStore:dispatch(t1)

    local v11 = RankDistribution:getDisplayedRank(0, -1)
    local v12 = RankMeta[v11.division]
    local t3 = {
        rankStatValue = 25,
        image = v12.image,
        rankName = v12.name
    }
    local t4 = {
        type = "UpdateLeaderboard",
        leaderboard = RankUtil.activeRankMeta.leaderboard
    }
    local t5 = {}

    for v13, v14 in getLeaderboardMeta(RankUtil.activeRankMeta.leaderboard) do
        t5[v13] = v14
    end

    t5.lastRefresh = os.time() - math.random(100, 1000)

    local function v15(p6) -- line: 73
        -- upvalues: RankDistribution (copy), RankMeta (copy)
        local v16 = RankDistribution:getDisplayedRank(p6.statValue, -1)
        local v17 = RankMeta[v16.division]
        local t6 = {}

        for v18, v19 in p6 do
            t6[v18] = v19
        end

        t6.statRank = {
            rankStatValue = 75,
            image = v17.image,
            rankName = v17.name
        }
        t6.statValue = v16.rankPoints

        return t6
    end

    local v21 = table.create(#v5)

    for v22, v23 in v5 do
        v21[v22] = v15(v23, v22 - 1, v5)
    end

    t5.users = v21
    t5.leaderboardPosition = 63735
    t5.localStatRank = t3
    t5.localStatValue = v11.rankPoints
    t4.data = t5
    ClientStore:dispatch(t4)

    local function leaderboard(p7) -- line: 100
        -- upvalues: src (copy), DEFAULT_LEADERBOARD_TO_DISPLAY (copy), getLeaderboardsToDisplay (copy), LeaderboardCore (copy)
        local t7 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(437, 700)
        }
        local t8 = {}
        local v24 = #t8
        local t9 = {
            Leaderboards = getLeaderboardsToDisplay(),
            DefaultLeaderboard = DEFAULT_LEADERBOARD_TO_DISPLAY
        }

        for v25, v26 in p7 do
            t9[v25] = v26
        end

        t8[v24 + 1] = src.createElement(LeaderboardCore, t9)

        return src.createElement("Frame", t7, t8)
    end

    local v27 = CreateRoduxApp("LeaderboardApp", leaderboard, {
        LeaderboardName = RankUtil.activeRankMeta.leaderboard
    }, {}, {
        Parent = p1
    })

    return function() -- line: 124
        -- upvalues: v27 (copy), src (copy)
        src.unmount(v27)
    end
end
