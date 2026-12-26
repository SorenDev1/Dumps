-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local CrateType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward-crate", "crate-type").CrateType
local EventMissionsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "event-missions-util").EventMissionsUtil
local t1 = {
    {
        metaId = "marrows_madness",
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
        reward = {
            name = "Skeleton Slayer Title",
            rewards = {
                {
                    title = TitleType.SKELETON_SLAYER
                },
                {
                    kit = BedwarsKit.SKELETON
                },
                {
                    crate = CrateType.DIAMOND_LUCKY_CRATE
                }
            }
        }
    },
    {
        metaId = "arachne_lair",
        name = "Beat Arachne's Lair",
        rewardAmount = 1,
        layoutOrder = 2,
        stages = {
            {
                type = "GameWin",
                progress = 1,
                queueType = QueueType.HALLOWEEN_2025_EVENT_PVE
            }
        },
        reward = {
            name = "Spider Slayer Title",
            rewards = {
                {
                    title = TitleType.SPIDER_SLAYER
                },
                {
                    kit = BedwarsKit.SPIDER_QUEEN
                },
                {
                    crate = CrateType.DIAMOND_LUCKY_CRATE
                }
            }
        }
    }
}
local t2 = {}
local v1 = #t2

table.move(t1, 1, #t1, v1 + 1, t2)

return {
    Halloween_2026_Special_Missions = EventMissionsUtil.generateMissions(t2)
}
