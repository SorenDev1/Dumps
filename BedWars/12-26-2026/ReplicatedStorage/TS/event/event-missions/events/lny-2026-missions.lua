-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local EventCurrencyType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventCurrencyType
local EventMissionsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "event-missions-util").EventMissionsUtil
local t1 = {
    {
        metaId = "daily_collection",
        name = "Give / Receive Honor 1 time",
        rewardAmount = 3,
        layoutOrder = 1,
        guaranteedSelection = true,
        stages = {
            {
                type = "GiveOrReceiveHonor",
                progress = 1
            }
        },
        currencyReward = EventCurrencyType.LNY_2026_CURRENCY
    },
    {
        metaId = "daily_collection_2",
        name = "Give / Receive Honor 5 times",
        rewardAmount = 5,
        layoutOrder = 2,
        guaranteedSelection = true,
        stages = {
            {
                type = "GiveOrReceiveHonor",
                progress = 5
            }
        },
        currencyReward = EventCurrencyType.LNY_2026_CURRENCY
    },
    {
        metaId = "daily_collection_3",
        name = "Give / Receive Honor 10 times",
        rewardAmount = 10,
        layoutOrder = 3,
        guaranteedSelection = true,
        stages = {
            {
                type = "GiveOrReceiveHonor",
                progress = 10
            }
        },
        currencyReward = EventCurrencyType.LNY_2026_CURRENCY
    }
}
local t2 = {}
local v1 = #t2

table.move(t1, 1, #t1, v1 + 1, t2)

return {
    LNY_2026_Missions = EventMissionsUtil.generateMissions(t2)
}
