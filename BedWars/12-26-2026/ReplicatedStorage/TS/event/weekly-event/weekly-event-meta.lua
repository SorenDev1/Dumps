-- https://lua.expert

local WeeklyTimedEvent = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "event", "weekly-event", "weekly-timed-event").WeeklyTimedEvent

return {
    WeeklyEventMeta = {
        [WeeklyTimedEvent.SKULL_DROP] = {
            name = "Skull Drop",
            setUpLobby = true,
            setUpGameServer = true
        },
        [WeeklyTimedEvent.ARMOR_TRIM_BOOST] = {
            name = "Armor Trim Boost",
            setUpLobby = false,
            setUpGameServer = false,
            startTime = 1760133600,
            endTime = 1760392800
        },
        [WeeklyTimedEvent.AFK_WEEKEND] = {
            name = "AFK Boost",
            setUpLobby = false,
            setUpGameServer = false
        },
        [WeeklyTimedEvent.RANDOM_LOBBY_EVENT_WEEKEND] = {
            name = "Random Event Lobby",
            setUpLobby = true
        },
        [WeeklyTimedEvent.LOGIN_REWARD_WEEKEND] = {
            name = "Login Reward",
            setUpLobby = true
        }
    }
}
