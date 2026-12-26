-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Consumable = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").Consumable
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata")
local EventCurrencyType, EventType = v1.EventCurrencyType, v1.EventType
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-types")
local GlobalTeamEventKey, GlobalTeamKey = v2.GlobalTeamEventKey, v2.GlobalTeamKey
local RobloxLeaderboardEnum = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "leaderboard", "roblox-leaderboards").RobloxLeaderboardEnum
local CrateType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-type").CrateType
local t1 = {
    EVENT_TYPE = EventType.THANKSGIVING_2026,
    CURRENCY = EventCurrencyType.THANKSGIVING_2026_FOOD,
    GLOBAL_TEAM_EVENT_KEY = GlobalTeamEventKey.THANKSGIVING_2026,
    GLOBAL_TEAM_KEY = GlobalTeamKey.THANKSGIVING_2026_TEAM,
    CORNUCOPIA_TAG = "Thanksgiving2026Cornucopia",
    LEADERBOARD = RobloxLeaderboardEnum.THANKSGIVING_2026_FOOD,
    LEADERBOARD_TAG = "thanksgiving-2026-Leaderboard",
    LOBBY_LEADERBOARD_FOLDER_NAME = "WeeklyEvent",
    LOBBY_LEADERBOARD_BOARD_NAME = "LeaderBoardPosition",
    LEADERBOARD_SUBMIT_DELAY = 3,
    LOBBY_FOLDER_NAME = "ThanksGiving",
    LOBBY_CORNUCOPIA_NAME = "Cornucopia",
    DONATE_MAX_TICKS = 10,
    DONATE_SESSION_TIMEOUT = 1.5,
    getDonationAmount = function(p1, p2) -- getDonationAmount | line: 84
        local v3 = math.floor(p2)

        if v3 <= 0 then
            return 0
        end

        return (math.clamp(math.floor(v3 / math.max(10 - math.max(p1, 0), 1)), 1, v3))
    end,
    DONATE_INTERVAL = 0.5,
    DONATE_COOLDOWN = 0.35
}
local t2 = {
    {
        minMatchSeconds = 0,
        food = 1
    },
    {
        minMatchSeconds = 180,
        food = 2
    },
    {
        minMatchSeconds = 480,
        food = 3
    },
    {
        minMatchSeconds = 1200,
        food = 4
    }
}

t1.WIN_FOOD_BY_MATCH_LENGTH = t2
t1.WIN_FOOD_HOURLY_CAP = 22
t1.WIN_FOOD_CAP_WINDOW = 3600

function t1.getWinFood(p3) -- line: 135
    -- upvalues: t2 (copy)
    local n1 = 0

    for _, v7 in t2 do
        if p3 < v7.minMatchSeconds then
            break
        end

        n1 = v7.food
    end

    return n1
end

t1.COMMUNITY_TOTAL_SHARDS = 20
t1.COMMUNITY_TOTAL_DATASTORE = "Thanksgiving2026_CommunityFood"
t1.GLOBAL_FLUSH_INTERVAL = 60
t1.CLAIM_COOLDOWN = 1
t1.COMMUNITY_TOTAL_REFRESH_INTERVAL = 120
t1.COMMUNITY_TOTAL_PUBLISH_INTERVAL = 1
t1.COMMUNITY_TOTAL_RETRY_INTERVAL = 20
t1.FINAL_COMMUNITY_TOTAL = 13898996

local t3 = {
    {
        foodRequired = 1,
        reward = {
            paid = false,
            crate = CrateType.LEVEL_UP_CRATE
        }
    },
    {
        foodRequired = 3,
        reward = {
            paid = false,
            bedCoins = 100
        }
    },
    {
        foodRequired = 5,
        reward = {
            paid = false,
            consumable = {
                amount = 2,
                consumableType = Consumable.KITSKIN_CRATE_FRAGMENT
            }
        }
    },
    {
        foodRequired = 8,
        reward = {
            paid = false,
            bedCoins = 200
        }
    },
    {
        foodRequired = 13,
        reward = {
            paid = false,
            consumable = {
                amount = 2,
                consumableType = Consumable.KITSKIN_CRATE_FRAGMENT
            }
        }
    },
    {
        foodRequired = 21,
        reward = {
            paid = false,
            bedCoins = 400
        }
    },
    {
        foodRequired = 34,
        reward = {
            paid = false,
            crate = CrateType.DIAMOND_LUCKY_CRATE
        }
    },
    {
        foodRequired = 55,
        reward = {
            paid = false,
            bedCoins = 800
        }
    },
    {
        foodRequired = 80,
        reward = {
            paid = false,
            bedCoins = 1600
        }
    },
    {
        foodRequired = 110,
        reward = {
            paid = false,
            consumable = {
                amount = 2,
                consumableType = Consumable.KITSKIN_CRATE_FRAGMENT
            }
        }
    },
    {
        foodRequired = 150,
        reward = {
            paid = false,
            bedCoins = 3200
        }
    },
    {
        foodRequired = 220,
        reward = {
            paid = false,
            consumable = {
                amount = 2,
                consumableType = Consumable.KITSKIN_CRATE_FRAGMENT
            }
        }
    },
    {
        foodRequired = 300,
        reward = {
            paid = false,
            consumable = {
                amount = 2,
                consumableType = Consumable.KITSKIN_CRATE_FRAGMENT
            }
        }
    }
}

t1.MILESTONES = t3

function t1.getReachedMilestoneCount(p4) -- line: 292
    -- upvalues: t3 (copy)
    local n2 = 0

    for _, v8 in t3 do
        if p4 < v8.foodRequired then
            break
        end

        n2 += 1
    end

    return n2
end

function t1.getMilestoneProgress(p5) -- line: 303
    -- upvalues: t3 (copy)
    local n3 = 0

    for _, v9 in t3 do
        if p5 < v9.foodRequired then
            break
        end

        n3 += 1
    end

    local v10 = t3[n3 + 1]
    local v11 = if n3 > 0 then t3[n3 - 1 + 1].foodRequired else 0

    if not v10 then
        local v12 = 1

        return {
            reachedCount = n3,
            nextMilestone = v10,
            prevRequired = v11,
            percent = v12
        }
    end

    local v14 = math.max(v10.foodRequired - v11, 1)

    return {
        reachedCount = n3,
        nextMilestone = v10,
        prevRequired = v11,
        percent = math.clamp((p5 - v11) / v14, 0, 1)
    }
end

return {
    Thanksgiving2026Constants = t1
}
