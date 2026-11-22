-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local EventCurrencyType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventCurrencyType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local EventMissionsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "event-missions-util").EventMissionsUtil
local t1 = {
    {
        metaId = "daily_win",
        name = "Win 1 game",
        rewardAmount = 3,
        layoutOrder = 1,
        stages = {
            {
                type = "GameWin",
                progress = 1
            }
        }
    },
    {
        metaId = "daily_bed_break",
        name = "Break 1 beds",
        rewardAmount = 4,
        layoutOrder = 2,
        stages = {
            {
                type = "BedBreak",
                progress = 1
            }
        }
    },
    {
        metaId = "daily_final_kill",
        name = "Perform 1 final kills",
        rewardAmount = 3,
        layoutOrder = 3,
        stages = {
            {
                type = "FinalKill",
                progress = 1
            }
        }
    },
    {
        metaId = "daily_player_kill",
        name = "Kill 4 other players",
        rewardAmount = 3,
        layoutOrder = 4,
        stages = {
            {
                type = "PlayerKill",
                progress = 4
            }
        }
    },
    {
        metaId = "daily_damage",
        name = "Deal 1,000 damage to other players",
        rewardAmount = 3,
        layoutOrder = 5,
        stages = {
            {
                type = "PlayerDamage",
                progress = 1000
            }
        }
    },
    {
        name = "Play 3 Games",
        rewardAmount = 3,
        layoutOrder = 6,
        stages = {
            {
                type = "GamePlay",
                progress = 3
            }
        }
    },
    {
        name = "Spend 12 Diamonds",
        rewardAmount = 3,
        layoutOrder = 7,
        stages = {
            {
                type = "SpendResource",
                progress = 12,
                resource = ItemType.DIAMOND
            }
        }
    }
}
local t2 = {}
local v1 = #t2

table.move(t1, 1, #t1, v1 + 1, t2)

return {
    Thanksgiving_2026_Missions = EventMissionsUtil.generateMissions(t2, EventCurrencyType.THANKSGIVING_2026_FOOD)
}
