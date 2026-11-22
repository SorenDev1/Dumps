-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local EventCurrencyType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventCurrencyType
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local EventMissionsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "event-missions-util").EventMissionsUtil
local t1 = {
    {
        metaId = "crypt_coven",
        name = "Beat Marrow's Madness",
        rewardAmount = 1,
        layoutOrder = 1,
        stages = {
            {
                type = "GameWin",
                progress = 1,
                queueType = QueueType.HALLOWEEN_EVENT
            }
        },
        currencyReward = EventCurrencyType.RARE_CANDY_2025,
        reward = {
            name = "Skeleton Slayer Title",
            rewards = {
                {
                    title = TitleType.SKELETON_SLAYER
                }
            }
        }
    },
    {
        metaId = "arachne_lair",
        name = "Beat Arachne's Lair",
        rewardAmount = 1,
        layoutOrder = 1,
        stages = {
            {
                type = "GameWin",
                progress = 1,
                queueType = QueueType.HALLOWEEN_2025_EVENT_PVE
            }
        },
        currencyReward = EventCurrencyType.RARE_CANDY_2025
    }
}
local t2 = {}
local v1 = #t2

table.move(t1, 1, #t1, v1 + 1, t2)

return {
    Halloween_2025_Special_Missions = EventMissionsUtil.generateMissions(t2, EventCurrencyType.RARE_CANDY_2025)
}
