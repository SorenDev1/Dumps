-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local LobbyGadgetType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "lobby-gadget", "lobby-gadget-type").LobbyGadgetType
local TitleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "title", "title-type").TitleType
local EventMissionsUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-missions", "event-missions-util").EventMissionsUtil
local t1 = {
    {
        metaId = "minigame_mountain",
        name = "Beat Minigame Mountain",
        rewardAmount = 1,
        layoutOrder = 1,
        stages = {
            {
                type = "GameWin",
                progress = 1,
                queueType = QueueType.WINTER_EVENT
            }
        },
        reward = {
            name = "Rewards",
            rewards = {
                {
                    paid = false,
                    kit = BedwarsKit.FROSTY_HAMMER
                },
                {
                    paid = false,
                    title = TitleType.MOUNTAIN_CONQUEROR
                },
                {
                    paid = false,
                    emote = EmoteType.MOUNTAIN_COOL
                },
                {
                    lobbyGadget = LobbyGadgetType.SNOWBOARD_SPECIAL
                }
            }
        }
    },
    {
        metaId = "minigame_mountain2",
        name = "Beat Minigame Mountain",
        rewardAmount = 1,
        layoutOrder = 1,
        stages = {
            {
                type = "GameWin",
                progress = 5,
                queueType = QueueType.WINTER_EVENT
            }
        },
        reward = {
            name = "Rewards",
            rewards = {
                {
                    bedCoins = 1000
                }
            }
        }
    },
    {
        metaId = "minigame_mountain3",
        name = "Play Minigame Mountain",
        rewardAmount = 1,
        layoutOrder = 1,
        stages = {
            {
                type = "GamePlayTime",
                progress = 1800,
                queueType = QueueType.WINTER_EVENT
            }
        },
        reward = {
            name = "Rewards",
            rewards = {
                {
                    bedCoins = 1000
                }
            }
        }
    }
}
local t2 = {}
local v1 = #t2

table.move(t1, 1, #t1, v1 + 1, t2)

return {
    XMAS_2025_Special_Missions = EventMissionsUtil.generateMissions(t2)
}
