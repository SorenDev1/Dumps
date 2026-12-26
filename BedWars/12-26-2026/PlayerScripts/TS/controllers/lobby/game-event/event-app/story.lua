-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RandomUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").RandomUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local CheckInSystem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "checkin-system", "checkin-system").CheckInSystem
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventType
local EventMissionsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "event-missions-util").EventMissionsUtil
local EventShopItem = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-shop", "event-shop-item").EventShopItem
local EventUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-types")
local GlobalTeamEventKey, GlobalTeamKey = v1.GlobalTeamEventKey, v1.GlobalTeamKey
local EventApp = RuntimeLib.import(script, script.Parent, "event-app").EventApp

return function(p1) -- line: 17
    -- upvalues: RandomUtil (copy), src (copy), CreateRoduxApp (copy), ClientStore (copy), CheckInSystem (copy), EventMeta (copy), EventType (copy), EventMissionsUtil (copy), EventShopItem (copy), EventUtil (copy), GlobalTeamEventKey (copy), GlobalTeamKey (copy), EventApp (copy)
    local EGG_HUNT_2026 = EventType.EGG_HUNT_2026
    local v2 = EventMeta[EGG_HUNT_2026]
    local _ = v2.currencies[1]
    local v3 = CreateRoduxApp("EventApp", EventApp, {
        event = EGG_HUNT_2026
    }, {}, {
        Parent = p1
    })
    local t1 = {
        type = "SetEventDataAll"
    }
    local t2 = {}

    for v4, v5 in EventUtil.makeStarterEventData() do
        t2[v4] = v5
    end

    t2.events = {
        [EGG_HUNT_2026] = {
            totalGlobalTeamContribution = 1E+05,
            globalTeamKey = GlobalTeamKey.SUMMER_2025_TEAM,
            timedGoals = {
                [GlobalTeamKey.SUMMER_2025_TEAM] = {
                    summer_2025_timed_goal_1 = 50000,
                    summer_2025_timed_goal_2 = 1E+05,
                    summer_2025_timed_goal_3 = 5E+05,
                    summer_2025_timed_goal_4 = 1E+06
                }
            },
            claimedGlobalTeamRewards = { "summer_2025_timed_goal_1_reward_1", "summer_2025_timed_goal_2_reward_1" },
            itemsPurchased = {
                {
                    item = EventShopItem.HALLOWEEN_EMOTE,
                    time = os.time()
                }
            },
            missionsClaimed = {},
            totalEnvelopesCollected = {
                tier1 = 0,
                tier2 = 0,
                tier3 = 0
            },
            dailyEnvelopesCollected = {
                tier1 = 0,
                tier2 = 0,
                tier3 = 0
            }
        }
    }
    t1.eventData = t2
    ClientStore:dispatch(t1)

    local t3 = {}

    for v6, v7 in v2.missionGenerators do
        local _ = v6 - 1
        local v8 = EventMissionsUtil.convertMissionsToDataStore(EGG_HUNT_2026, v7.pool, v7.id)

        t3[v7.id] = RandomUtil.randomArraySelectN(v8, v7.selectAmount)
    end

    ClientStore:dispatch({
        type = "SetEventPartial",
        data = {
            activeMissions = {
                [EGG_HUNT_2026] = t3
            }
        }
    })
    ClientStore:dispatch({
        type = "SetEventGlobalTeamDataSingle",
        key = GlobalTeamEventKey.SUMMER_2025,
        data = {
            globalTeams = {
                [GlobalTeamKey.SUMMER_2025_TEAM] = {
                    score = 0,
                    memberCount = 2,
                    timedGoalsData = {
                        summer_2025_timed_goal_1 = 450000,
                        summer_2025_timed_goal_2 = 50000,
                        summer_2025_timed_goal_3 = 50000,
                        summer_2025_timed_goal_4 = 50000
                    }
                }
            }
        }
    })
    ClientStore:dispatch({
        type = "SetEventGlobalTeamKeySingle",
        key = GlobalTeamEventKey.SUMMER_2025,
        data = GlobalTeamKey.SUMMER_2025_TEAM
    })
    ClientStore:dispatch({
        type = "LobbySetCheckInData",
        system = CheckInSystem.LNY_2025,
        data = {
            checkIns = {
                {
                    time = 1737760854
                },
                {
                    time = 1737915635
                },
                {
                    time = 1737946041
                },
                {
                    time = 1738103400
                }
            }
        }
    })

    return function() -- line: 124
        -- upvalues: v3 (copy), src (copy)
        return src.unmount(v3)
    end
end
