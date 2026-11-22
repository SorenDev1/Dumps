-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-meta")
local DEFAULT_LEADERBOARD_TO_DISPLAY, getLeaderboardMeta, getLeaderboardsToDisplay = v1.DEFAULT_LEADERBOARD_TO_DISPLAY, v1.getLeaderboardMeta, v1.getLeaderboardsToDisplay
local PlayfabLeaderboard = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "leaderboard-types").PlayfabLeaderboard
local RankDistribution = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-distribution").RankDistribution
local RankMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-meta").RankMeta
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local LeaderboardCore = RuntimeLib.import(script, script.Parent, "leaderboard-core").LeaderboardCore

return function(p1) -- line: 15
    -- upvalues: src (copy), CreateRoduxApp (copy), ClientStore (copy), DEFAULT_LEADERBOARD_TO_DISPLAY (copy), getLeaderboardMeta (copy), getLeaderboardsToDisplay (copy), PlayfabLeaderboard (copy), RankDistribution (copy), RankMeta (copy), RankUtil (copy), LeaderboardCore (copy)
    local v2 = table.create(100, "")

    local function v3(_, p3) -- line: 18
        return {
            userId = 1,
            username = "ExamplePlayer" .. tostring(p3),
            avatarImage = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(math.random(1E+08, 999999999)) .. "&w=60&h=60",
            statValue = math.random(1400, 3000)
        }
    end

    local v4 = table.create(#v2)

    for v5, v6 in v2 do
        v4[v5] = v3(v6, v5 - 1, v2)
    end

    local function v7(p4, p5) -- line: 33
        return p4.statValue > p5.statValue
    end

    table.sort(v4, v7)

    local t2 = {
        type = "UpdateLeaderboard",
        leaderboard = PlayfabLeaderboard.WinsMonthly
    }
    local t3 = {}

    for v8, v9 in getLeaderboardMeta(PlayfabLeaderboard.WinsMonthly) do
        t3[v8] = v9
    end

    t3.nextReset = os.time() + math.random(1E+05, 1E+06)
    t3.lastRefresh = os.time() - math.random(100, 1000)
    t3.users = v4
    t3.leaderboardPosition = 63735
    t3.localStatValue = 4667
    t2.data = t3
    ClientStore:dispatch(t2)

    local v10 = RankDistribution:getDisplayedRank(0, -1)
    local v11 = RankMeta[v10.division]
    local t4 = {
        rankStatValue = 25,
        image = v11.image,
        rankName = v11.name
    }
    local t5 = {
        type = "UpdateLeaderboard",
        leaderboard = RankUtil.activeRankMeta.leaderboard
    }
    local t6 = {}

    for v12, v13 in getLeaderboardMeta(RankUtil.activeRankMeta.leaderboard) do
        t6[v12] = v13
    end

    t6.lastRefresh = os.time() - math.random(100, 1000)

    local function v14(p6) -- line: 74
        -- upvalues: RankDistribution (copy), RankMeta (copy)
        local v15 = RankDistribution:getDisplayedRank(p6.statValue, -1)
        local v16 = RankMeta[v15.division]
        local t7 = {}

        for v17, v18 in p6 do
            t7[v17] = v18
        end

        t7.statRank = {
            rankStatValue = 75,
            image = v16.image,
            rankName = v16.name
        }
        t7.statValue = v15.rankPoints

        return t7
    end

    local v19 = table.create(#v4)

    for v20, v21 in v4 do
        v19[v20] = v14(v21, v20 - 1, v4)
    end

    t6.users = v19
    t6.leaderboardPosition = 63735
    t6.localStatRank = t4
    t6.localStatValue = v10.rankPoints
    t5.data = t6
    ClientStore:dispatch(t5)

    local function leaderboard(p7) -- line: 101
        -- upvalues: src (copy), DEFAULT_LEADERBOARD_TO_DISPLAY (copy), getLeaderboardsToDisplay (copy), LeaderboardCore (copy)
        local t8 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(437, 700)
        }
        local t9 = {}
        local v22 = #t9
        local t10 = {
            Leaderboards = getLeaderboardsToDisplay(),
            DefaultLeaderboard = DEFAULT_LEADERBOARD_TO_DISPLAY
        }

        for v23, v24 in p7 do
            t10[v23] = v24
        end

        t9[v22 + 1] = src.createElement(LeaderboardCore, t10)

        return src.createElement("Frame", t8, t9)
    end

    local v25 = CreateRoduxApp("LeaderboardApp", leaderboard, {
        LeaderboardName = RankUtil.activeRankMeta.leaderboard
    }, {}, {
        Parent = p1
    })

    return function() -- line: 125
        -- upvalues: v25 (copy), src (copy)
        src.unmount(v25)
    end
end
