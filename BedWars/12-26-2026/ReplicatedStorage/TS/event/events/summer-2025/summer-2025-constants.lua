-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata")
local EventCurrencyType, EventType = v1.EventCurrencyType, v1.EventType
local GlobalTeamEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-event-meta").GlobalTeamEvents
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "global-teams", "global-teams-types")
local GlobalTeamEventKey, GlobalTeamKey = v2.GlobalTeamEventKey, v2.GlobalTeamKey
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local Riddle = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "riddle", "riddles").Riddle
local t1 = {
    dailyEventCurrencyTreasureLimit = 3,
    possibleTreasureChestEventCurrencyValues = { 500, 750, 1000 },
    perMatchTreasureLimit = nil,
    inMatchRewards = {
        {
            minMatchTime = 600,
            rewards = {
                {
                    itemType = ItemType.EMERALD,
                    amountRange = { 2, 3 }
                },
                {
                    itemType = ItemType.IRON,
                    amountRange = { 100, 160 }
                }
            }
        },
        {
            minMatchTime = 300,
            rewards = {
                {
                    itemType = ItemType.EMERALD,
                    amountRange = { 1, 2 }
                },
                {
                    itemType = ItemType.IRON,
                    amountRange = { 100, 160 }
                }
            }
        },
        {
            minMatchTime = 0,
            rewards = {
                {
                    itemType = ItemType.IRON,
                    amountRange = { 100, 160 }
                }
            }
        }
    },
    disableBuyingTreasureMapAttribute = "Summer2025_DisableBuyingTreasureMap"
}
local SUMMER2025_RIDDLE_1 = Riddle.SUMMER2025_RIDDLE_1
local timedGoals = GlobalTeamEvents[GlobalTeamEventKey.SUMMER_2025].timedGoals

if timedGoals ~= nil then
    timedGoals = timedGoals[GlobalTeamKey.SUMMER_2025_TEAM]

    if timedGoals ~= nil then
        timedGoals = timedGoals[1].startTime
    end
end

if timedGoals == nil then
    timedGoals = 0
end

local t2 = {}

t2[SUMMER2025_RIDDLE_1] = {
    startDate = timedGoals,
    endDate = EventMeta[EventType.SUMMER_2025].endDate,
    order = 1,
    rewards = {
        {
            eventCurrency = {
                amount = 4000,
                currency = EventCurrencyType.SUMMER_2025_CURRENCY
            }
        },
        {
            bedCoins = 1000
        }
    }
}

local SUMMER2025_RIDDLE_2 = Riddle.SUMMER2025_RIDDLE_2
local timedGoals2 = GlobalTeamEvents[GlobalTeamEventKey.SUMMER_2025].timedGoals

if timedGoals2 ~= nil then
    timedGoals2 = timedGoals2[GlobalTeamKey.SUMMER_2025_TEAM]

    if timedGoals2 ~= nil then
        timedGoals2 = timedGoals2[2].startTime
    end
end

if timedGoals2 == nil then
    timedGoals2 = 0
end

t2[SUMMER2025_RIDDLE_2] = {
    startDate = timedGoals2,
    endDate = EventMeta[EventType.SUMMER_2025].endDate,
    order = 2,
    rewards = {
        {
            eventCurrency = {
                amount = 4000,
                currency = EventCurrencyType.SUMMER_2025_CURRENCY
            }
        },
        {
            consumable = {
                amount = 1,
                consumableType = ConsumableType.BATTLE_PASS_3X
            }
        }
    }
}

local SUMMER2025_RIDDLE_3 = Riddle.SUMMER2025_RIDDLE_3
local timedGoals3 = GlobalTeamEvents[GlobalTeamEventKey.SUMMER_2025].timedGoals

if timedGoals3 ~= nil then
    timedGoals3 = timedGoals3[GlobalTeamKey.SUMMER_2025_TEAM]

    if timedGoals3 ~= nil then
        timedGoals3 = timedGoals3[3].startTime
    end
end

if timedGoals3 == nil then
    timedGoals3 = 0
end

t2[SUMMER2025_RIDDLE_3] = {
    startDate = timedGoals3,
    endDate = EventMeta[EventType.SUMMER_2025].endDate,
    order = 3,
    rewards = {
        {
            eventCurrency = {
                amount = 4000,
                currency = EventCurrencyType.SUMMER_2025_CURRENCY
            }
        },
        {
            consumable = {
                amount = 1,
                consumableType = ConsumableType.AUTO_COMPLETE_WEEKLY_MISSION_TICKET
            }
        }
    }
}

local SUMMER2025_RIDDLE_4 = Riddle.SUMMER2025_RIDDLE_4
local timedGoals4 = GlobalTeamEvents[GlobalTeamEventKey.SUMMER_2025].timedGoals

if timedGoals4 ~= nil then
    timedGoals4 = timedGoals4[GlobalTeamKey.SUMMER_2025_TEAM]

    if timedGoals4 ~= nil then
        timedGoals4 = timedGoals4[4].startTime
    end
end

if timedGoals4 == nil then
    timedGoals4 = 0
end

t2[SUMMER2025_RIDDLE_4] = {
    startDate = timedGoals4,
    endDate = EventMeta[EventType.SUMMER_2025].endDate,
    order = 4,
    rewards = {
        {
            eventCurrency = {
                amount = 4000,
                currency = EventCurrencyType.SUMMER_2025_CURRENCY
            }
        },
        {
            bedCoins = 1000
        }
    }
}
t1.treasureRiddles = t2
t1.timedGoalToRiddle = {
    summer_2025_timed_goal_1 = Riddle.SUMMER2025_RIDDLE_1,
    summer_2025_timed_goal_2 = Riddle.SUMMER2025_RIDDLE_2,
    summer_2025_timed_goal_3 = Riddle.SUMMER2025_RIDDLE_3,
    summer_2025_timed_goal_4 = Riddle.SUMMER2025_RIDDLE_4
}

return {
    Summer2025Constants = t1
}
